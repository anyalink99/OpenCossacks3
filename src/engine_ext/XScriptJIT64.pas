unit XScriptJIT64;

{===============================================================================
  Cossacks 3 Engine Extension: Native x86-64 JIT Compiler for TXScriptModule
  File: src/engine_ext/XScriptJIT64.pas

  Compatibility:
    - Free Pascal Compiler 3.2.2 (x86_64-win64, -Mdelphi): Full native x86-64 JIT
    - Borland Delphi 7.1 (DCC32.EXE, i386-win32): Clean no-op fallback stub

  Architecture (Win64 x86-64):
    - Allocates 256 KB RWX executable code slabs via VirtualAlloc(MEM_COMMIT or
      MEM_RESERVE, PAGE_EXECUTE_READWRITE), flushes icache via
      FlushInstructionCache, and releases all slabs via VirtualFree on Destroy.
    - Strict Microsoft x64 ABI compliance:
        * C-ABI entry preserves RBX, RBP, RDI, RSI, R12..R15 (only volatile
          XMM0..XMM2 used, so XMM6..XMM15 untouched)
        * 16-byte RSP alignment and 32-byte shadow space guaranteed before every
          CALL instruction
        * Zero unhandled exceptions crossing JIT frames (host callbacks wrapped
          in Pascal try..except inside C-ABI helper; div-by-zero, null-pointer,
          bounds-check, stack/call-depth, and instruction-limit traps checked
          explicitly in native code)
    - Pinned register allocation inside JIT code:
        * R12 = PJITContext (execution context)
        * R13 = CurLocalsPtr (@FLocals[LocalBase])
        * R14 = EvalSP (@FStack[SP])
        * R15 = GlobalsPtr (@FGlobals[0])
        * RDI = StackBasePtr (@FStack[0])
    - Two-entry design (CEntry + FastEntry):
        * Direct native JIT-to-JIT CALL for opCallScript (including direct
          rel32 self-recursion!) with zero Pascal bounce overhead
    - Peephole superinstruction fusion (strictly guarded by jump-target map)
      eliminating operand stack traffic in hot loops & comparisons
    - Native x86-64 + SSE2 codegen for all hot opcodes; lightweight C-ABI
      helpers for strings, host FFI callbacks, handle table, outer display
      frames, and cross-module calls so 100% of functions compile cleanly.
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

{$IFDEF CPUX86_64}
  {$IFDEF FPC}
    {$DEFINE XSCRIPT_JIT64_NATIVE}
  {$ENDIF}
{$ENDIF}

interface

uses
  Windows, SysUtils, XScriptBytecodeVM, XScriptHandleTable, XScriptWin64FFI;

const
  XSCRIPT_JIT64_VERSION = '1.0.0';

  {$IFDEF XSCRIPT_JIT64_NATIVE}
  XSCRIPT_JIT64_ARCH = 'x86_64-win64-jit';
  XSCRIPT_JIT64_SUPPORTED = True;
  {$ELSE}
  XSCRIPT_JIT64_ARCH = 'i386-win32-stub';
  XSCRIPT_JIT64_SUPPORTED = False;
  {$ENDIF}

type
  TXScriptJIT64Stats = record
    FunctionsCompiled: Int64;
    TotalCodeBytes: Int64;
    ExecutionsJIT: Int64;
    ExecutionsFallback: Int64;
    HelperCalls: Int64;
    CompileFailures: Int64;
    PeepholeFusions: Int64;
    MemoryAllocatedBytes: Int64;
    MemoryPageCount: Integer;
  end;

  TXScriptJIT64BenchmarkResult = record
    LoopVM_Ms: Double;
    LoopJIT_Ms: Double;
    LoopSpeedup: Double;
    BFSVM_Ms: Double;
    BFSJIT_Ms: Double;
    BFSSpeedup: Double;
    FibVM_Ms: Double;
    FibJIT_Ms: Double;
    FibSpeedup: Double;
    FloatVM_Ms: Double;
    FloatJIT_Ms: Double;
    FloatSpeedup: Double;
  end;

  {$IFDEF XSCRIPT_JIT64_NATIVE}
  TJITCodeSlab = record
    Base: PByte;
    Capacity: Integer;
    Used: Integer;
  end;

  TJITExtCacheEntry = record
    ExtAddr: Pointer;
    Module: TXScriptModule;
    ModIdx: Integer;
    FuncId: Integer;
    CEntry: Pointer;
    FuncDescPtr: PXScriptFuncDesc;
  end;

  TJITModuleCache = record
    Module: TXScriptModule;
    FuncCount: Integer;
    Analyzed: Boolean;
    HasOuterStrWrite: Boolean;
    CEntries: array of Pointer;     { Win64 C-ABI entry: function(Ctx): Int64 }
    FastEntries: array of Pointer;  { Internal JIT-to-JIT fast entry }
    CodeSizes: array of Integer;
    MayUseStrings: array of Boolean;
    NeedsFrameRecord: array of Boolean;
    NeedsDisplay: array of Boolean;
    UsesScratchFrame: array of Boolean;
    UsesActiveModule: array of Boolean;
    CompileAttempted: array of Boolean;
    HostFastKind: array of Byte;    { Precomputed direct typed float/mixed host dispatch kind }
  end;
  PJITModuleCache = ^TJITModuleCache;
  {$ENDIF}

  TXScriptJIT64 = class(TObject)
  private
    FEnabled: Boolean;
    FStats: TXScriptJIT64Stats;
    {$IFDEF XSCRIPT_JIT64_NATIVE}
    FSlabs: array of TJITCodeSlab;
    FSlabCount: Integer;
    FRFTables: array of Pointer;
    FRFTableCount: Integer;
    FModules: array of TJITModuleCache;
    FModuleCount: Integer;
    FLastModule: TXScriptModule;
    FLastModIdx: Integer;
    FExtCache: array[0..255] of TJITExtCacheEntry;
    function AllocExecMemEx(ByteCount: Integer; out SlabBase: PByte): PByte;
    procedure RegisterSEHFuncTable(SlabBase, FuncStart: PByte; FastEntryOff, TotalLen: Integer;
      RFTable: Pointer);
    function FindOrAddModuleCache(Module: TXScriptModule): Integer;
    procedure AnalyzeModuleOnce(ModCacheIdx: Integer);
    function CompileFunctionInternal(ModCacheIdx, FuncIdx: Integer): Boolean;
    function CompileFunctionByModIdx(ModCacheIdx, FuncIdx: Integer): Pointer;
    function UpgradeFuncToStrings(ModCacheIdx, FuncIdx: Integer): Pointer;
    procedure ClearExtCache;
    function ExecuteJITReentrantSameVM(VM: TXScriptVM; Module: TXScriptModule; FuncIdx: Integer;
      const Args: array of TXScriptValue; out ResultVal: TXScriptValue;
      OuterCtx: Pointer): Boolean;
    {$ENDIF}
  public
    constructor Create;
    destructor Destroy; override;

    { Returns True if the function can be natively JIT-compiled on this target }
    function CanJITFunction(Module: TXScriptModule; FuncIdx: Integer): Boolean;

    { Compile (or retrieve cached) native x86-64 entry point for FuncIdx }
    function CompileFunction(Module: TXScriptModule; FuncIdx: Integer): Pointer;

    { Pre-compile all functions in Module; returns number successfully compiled }
    function CompileModule(Module: TXScriptModule): Integer;

    { Drop cached JIT pointers for Module (call before freeing Module if reusing JIT) }
    procedure InvalidateModule(Module: TXScriptModule);

    { Execute FuncIdx via native JIT (auto-compiles; falls back to VM.Execute if needed) }
    function ExecuteJIT(VM: TXScriptVM; Module: TXScriptModule; FuncIdx: Integer;
      const Args: array of TXScriptValue; out ResultVal: TXScriptValue): Boolean;

    { Execute by function name via native JIT }
    function ExecuteJITByName(VM: TXScriptVM; Module: TXScriptModule;
      const FuncName: AnsiString; const Args: array of TXScriptValue;
      out ResultVal: TXScriptValue): Boolean;

    { Release all VirtualAlloc executable code pages and module caches }
    procedure FreeAll;

    { Snapshot of compiler and execution telemetry }
    function GetStats: TXScriptJIT64Stats;

    property Enabled: Boolean read FEnabled write FEnabled;
  end;

function GlobalScriptJIT64: TXScriptJIT64;
procedure ShutdownGlobalScriptJIT64;

function RunScriptJIT64SelfTest: Boolean; overload;
function RunScriptJIT64SelfTest(out SummaryReport: AnsiString): Boolean; overload;

{$IFDEF XSCRIPT_JIT64_NATIVE}
type
  TJITNativeAccelFn = function(Locals: PInt64; var OutResult: Int64): Int32; stdcall;
  TJITNativeAccelResolver = function(const FuncName: AnsiString;
    ParamCount: Integer; CodePtr: Pointer; CodeLen: Integer): TJITNativeAccelFn;

var
  gJITNativeAccelResolver: TJITNativeAccelResolver = nil;
{$ENDIF}
function RunScriptJIT64SelfTest(out SummaryReport: AnsiString;
  out BenchResult: TXScriptJIT64BenchmarkResult): Boolean; overload;

implementation

{$IFDEF XSCRIPT_JIT64_NATIVE}
uses
  XScriptPerfTelemetry;
{$ENDIF}

const
  cCRLF = #13#10;
  cSlotKindRaw    = Byte(0);
  cSlotKindString = Byte(1);

var
  gGlobalJIT64: TXScriptJIT64 = nil;

function GlobalScriptJIT64: TXScriptJIT64;
begin
  if gGlobalJIT64 = nil then
    gGlobalJIT64 := TXScriptJIT64.Create;
  Result := gGlobalJIT64;
end;

procedure ShutdownGlobalScriptJIT64;
begin
  if gGlobalJIT64 <> nil then
  begin
    gGlobalJIT64.Free;
    gGlobalJIT64 := nil;
  end;
end;

{===============================================================================
  NATIVE x86-64 JIT IMPLEMENTATION (FPC x86_64-win64)
===============================================================================}
{$IFDEF XSCRIPT_JIT64_NATIVE}

const
  cJITSlabDefaultSize = 256 * 1024; { 256 KB RWX slab per VirtualAlloc }
  cStackGuard         = 8;

  { x86-64 GPR encodings }
  REG_RAX = 0;
  REG_RCX = 1;
  REG_RDX = 2;
  REG_RBX = 3;
  REG_RSP = 4;
  REG_RBP = 5;
  REG_RSI = 6;
  REG_RDI = 7;
  REG_R8  = 8;
  REG_R9  = 9;
  REG_R10 = 10;
  REG_R11 = 11;
  REG_R12 = 12;
  REG_R13 = 13;
  REG_R14 = 14;
  REG_R15 = 15;

  { x86-64 Jcc / SETcc condition codes }
  CC_O  = $0;
  CC_NO = $1;
  CC_B  = $2;
  CC_AE = $3;
  CC_E  = $4;
  CC_NE = $5;
  CC_BE = $6;
  CC_A  = $7;
  CC_S  = $8;
  CC_NS = $9;
  CC_P  = $A;
  CC_NP = $B;
  CC_L  = $C;
  CC_GE = $D;
  CC_LE = $E;
  CC_G  = $F;

type
  PByteJIT       = ^Byte;
  PShortIntJIT   = ^ShortInt;
  PSmallIntJIT   = ^SmallInt;
  PWordJIT       = ^Word;
  PInt32JIT      = ^Int32;
  PUInt32JIT     = ^LongWord;
  PInt64JIT      = ^Int64;
  PSingleJIT     = ^Single;
  PBooleanJIT    = ^Boolean;
  PPointerJIT    = ^Pointer;
  PAnsiStringJIT = ^AnsiString;

  { Exact field mirrors of TXScriptModule & TXScriptVM (verified at runtime
    against public properties before any JIT compile or execute). }
  TXScriptModuleMirror = class(TObject)
  public
    FMagic: Int64;
    FName: AnsiString;
    FCode: TXScriptInstrArray;
    FFunctions: TXScriptFuncDescArray;
    FConstStrings: array of AnsiString;
    FHostFuncs: TXScriptHostFuncDescArray;
    FGlobalCount: Integer;
  end;

  TXScriptVMMirror = class(TObject)
  public
    FConfig: TXScriptVMConfig;
    FStats: TXScriptVMStats;
    FHandleTable: TScriptHandleTable;

    FStack: array of Int64;
    FStrStack: array of AnsiString;
    FStackKinds: array of Byte;

    FLocals: array of Int64;
    FLocalStrings: array of AnsiString;
    FLocalKinds: array of Byte;

    FGlobals: array of Int64;
    FGlobalStrings: array of AnsiString;
    FGlobalKinds: array of Byte;

    FFrames: array of TXScriptCallFrame;

    FScratchArena: array of Byte;
    FOverflowAllocs: array of Pointer;
    FOverflowCount: Integer;
  end;

  PJITContext = ^TXScriptJITContext;
  TXScriptJITContext = record
    JIT: TXScriptJIT64;
    VM: TXScriptVM;
    ActiveModule: TXScriptModule;
    ModuleFastTable: PPointer;
    ModuleCEntries: PPointer;
    ModuleFuncCount: Int32;
    ActiveModIdx: Int32;
    ActiveFuncId: Int32;

    StackBasePtr: PInt64;
    EvalSP: PInt64;
    StackLimitPtr: PInt64;
    StackKindsPtr: PByte;

    LocalsArenaStart: PInt64;
    LocalsArenaBytes: QWord;
    CurLocalsPtr: PInt64;
    LocalKindsPtr: PByte;
    CurLocalKindsPtr: PByte;

    GlobalsPtr: PInt64;
    GlobalsArenaBytes: QWord;
    GlobalKindsPtr: PByte;
    GlobalCount: Int32;

    FrameTop: Int32;
    MaxFrames: Int32;
    LocalBase: Int32;
    LocalTop: Int32;
    MaxLocals: Int32;
    ScratchTop: Int32;
    CurStackBasePtr: PInt64;
    FramesPtr: PByte;
    OverflowCountPtr: PInt32;

    Budget: Int64;
    InitialBudget: Int64;
    PeakSP: Int32;
    PeakLocalTop: Int32;
    PeakFrameTop: Int32;
    HostCalls: Int64;
    ScriptCalls: Int64;

    RootRetVal: Int64;
    RootRetStrPtr: PAnsiString;
    HasRootRet: Byte;
    RootRetIsStr: Byte;
    Halted: Byte;
    TouchedStrings: Byte;
    ErrCode: Int32;
    ErrPC: Int32;
    ActiveHostPC: Int32;
    ActiveHostIdx: Int32;
    PrevCtx: PJITContext;
  end;

  { Win64 SEH RUNTIME_FUNCTION for zero-overhead exception unwind through JIT frames }
  TWin64RuntimeFunction = packed record
    BeginAddress: LongWord;
    EndAddress: LongWord;
    UnwindData: LongWord;
  end;
  PWin64RuntimeFunction = ^TWin64RuntimeFunction;

  TRtlAddFunctionTableProc = function(FunctionTable: PWin64RuntimeFunction;
    EntryCount: LongWord; BaseAddress: QWord): ByteBool; stdcall;
  TRtlDeleteFunctionTableProc = function(FunctionTable: PWin64RuntimeFunction): ByteBool; stdcall;

  TJITEntryFunc = function(Ctx: PJITContext): Int64; stdcall;

  { Direct zero-FFI typed stdcall function pointers for scalar/ptr & float/mixed host callbacks }
  TJITHostScalarWord = Int64;
  TJITHostFastProc0 = procedure; stdcall;
  TJITHostFastProc1 = procedure(A0: TJITHostScalarWord); stdcall;
  TJITHostFastProc2 = procedure(A0, A1: TJITHostScalarWord); stdcall;
  TJITHostFastProc3 = procedure(A0, A1, A2: TJITHostScalarWord); stdcall;
  TJITHostFastProc4 = procedure(A0, A1, A2, A3: TJITHostScalarWord); stdcall;
  TJITHostFastFunc0 = function: TJITHostScalarWord; stdcall;
  TJITHostFastFunc1 = function(A0: TJITHostScalarWord): TJITHostScalarWord; stdcall;
  TJITHostFastFunc2 = function(A0, A1: TJITHostScalarWord): TJITHostScalarWord; stdcall;
  TJITHostFastFunc3 = function(A0, A1, A2: TJITHostScalarWord): TJITHostScalarWord; stdcall;
  TJITHostFastFunc4 = function(A0, A1, A2, A3: TJITHostScalarWord): TJITHostScalarWord; stdcall;

  { Direct zero-FFI typed stdcall pointers for hot float/mixed Win64 ABI signatures }
  TJITHostFastFuncF0 = function: Single; stdcall;
  TJITHostFastFuncF_F1 = function(A0: Single): Single; stdcall;
  TJITHostFastFuncF_F2 = function(A0, A1: Single): Single; stdcall;
  TJITHostFastFuncF_F6 = function(A0, A1, A2, A3, A4, A5: Single): Single; stdcall;
  TJITHostFastFuncF_I1 = function(A0: TJITHostScalarWord): Single; stdcall;
  TJITHostFastFuncF_I2 = function(A0, A1: TJITHostScalarWord): Single; stdcall;
  TJITHostFastFuncI_F1 = function(A0: Single): TJITHostScalarWord; stdcall;
  TJITHostFastFuncI_F2I1 = function(A0, A1: Single; A2: TJITHostScalarWord): TJITHostScalarWord; stdcall;
  TJITHostFastFuncI_F2I2 = function(A0, A1: Single; A2, A3: TJITHostScalarWord): TJITHostScalarWord; stdcall;
  TJITHostFastProc_I2F1 = procedure(A0, A1: TJITHostScalarWord; A2: Single); stdcall;
  TJITHostFastProc_I1F3 = procedure(A0: TJITHostScalarWord; A1, A2, A3: Single); stdcall;
  TJITHostFastProc_F2I1F1I1 = procedure(A0, A1: Single; A2: TJITHostScalarWord; A3: Single; A4: TJITHostScalarWord); stdcall;
  TJITHostFastProc_I3F4 = procedure(A0, A1, A2: TJITHostScalarWord; A3, A4, A5, A6: Single); stdcall;
  TJITHostFastProc_I3VarF4 = procedure(A0, A1, A2: TJITHostScalarWord; A3, A4, A5, A6: Pointer); stdcall;
  TJITHostFastProc_VarF3 = procedure(A0, A1, A2: Pointer); stdcall;

  { Context struct field offsets computed dynamically once }
  TJITCtxOffsets = record
    Initialized: Boolean;
    ActiveModule: Int32;
    ActiveModIdx: Int32;
    ModuleFastTable: Int32;
    ModuleCEntries: Int32;
    StackBasePtr: Int32;
    EvalSP: Int32;
    StackLimitPtr: Int32;
    StackKindsPtr: Int32;
    LocalsArenaStart: Int32;
    LocalsArenaBytes: Int32;
    CurLocalsPtr: Int32;
    LocalKindsPtr: Int32;
    CurLocalKindsPtr: Int32;
    GlobalsPtr: Int32;
    GlobalsArenaBytes: Int32;
    GlobalKindsPtr: Int32;
    GlobalCount: Int32;
    FrameTop: Int32;
    MaxFrames: Int32;
    LocalBase: Int32;
    LocalTop: Int32;
    MaxLocals: Int32;
    ScratchTop: Int32;
    CurStackBasePtr: Int32;
    FramesPtr: Int32;
    OverflowCountPtr: Int32;
    Budget: Int32;
    PeakSP: Int32;
    PeakLocalTop: Int32;
    PeakFrameTop: Int32;
    HostCalls: Int32;
    ScriptCalls: Int32;
    RootRetVal: Int32;
    HasRootRet: Int32;
    Halted: Int32;
    TouchedStrings: Int32;
    ErrCode: Int32;
    ErrPC: Int32;
    ActiveHostPC: Int32;
    ActiveHostIdx: Int32;
  end;

  TJITFrameOffsets = record
    FrameSize: Int32;
    LocalBase: Int32;
    LocalCount: Int32;
    DisplayFrame: Int32;
    ScratchMark: Int32;
    OverflowMark: Int32;
    HasStrings: Int32;
  end;

var
  gCtxOff: TJITCtxOffsets;
  gFrameOff: TJITFrameOffsets;
  gSEHResolved: Boolean = False;
  gSEHAvailable: Boolean = False;
  gRtlAddFunctionTable: TRtlAddFunctionTableProc = nil;
  gRtlDeleteFunctionTable: TRtlDeleteFunctionTableProc = nil;

threadvar
  gActiveJITCtx: PJITContext;

procedure ResolveWin64SEHAPIs;
var
  HMod: HMODULE;
begin
  if gSEHResolved then
    Exit;
  gSEHResolved := True;
  gSEHAvailable := False;
  HMod := GetModuleHandleA('kernel32.dll');
  if HMod = 0 then
    Exit;
  @gRtlAddFunctionTable := GetProcAddress(HMod, 'RtlAddFunctionTable');
  @gRtlDeleteFunctionTable := GetProcAddress(HMod, 'RtlDeleteFunctionTable');
  gSEHAvailable := Assigned(gRtlAddFunctionTable) and Assigned(gRtlDeleteFunctionTable);
end;

{ Write static UNWIND_INFO templates into the first 64 bytes of a new JIT RWX slab:
    Offset  0 (24 bytes): CEntry prologue (8 pushes + sub rsp, 40 = 16 bytes)
    Offset 32 (12 bytes): FastEntry prologue (push rbp; mov rbp, rsp; sub rsp, 112 = 8 bytes) }
procedure WriteSlabUnwindInfo(SlabBase: PByte);
const
  cCEntryUnwind: array[0..23] of Byte = (
    $01, $10, $09, $00, { Version=1, Flags=0, PrologSize=16, CodeCount=9, FrameReg=0 }
    $10, $42,           { off 16: UWOP_ALLOC_SMALL 40 bytes ((4+1)*8) }
    $0C, $F0,           { off 12: UWOP_PUSH_NONVOL R15 }
    $0A, $E0,           { off 10: UWOP_PUSH_NONVOL R14 }
    $08, $D0,           { off  8: UWOP_PUSH_NONVOL R13 }
    $06, $C0,           { off  6: UWOP_PUSH_NONVOL R12 }
    $04, $60,           { off  4: UWOP_PUSH_NONVOL RSI }
    $03, $70,           { off  3: UWOP_PUSH_NONVOL RDI }
    $02, $30,           { off  2: UWOP_PUSH_NONVOL RBX }
    $01, $50,           { off  1: UWOP_PUSH_NONVOL RBP }
    $00, $00            { 4-byte alignment padding }
  );
  cFastEntryUnwind: array[0..11] of Byte = (
    $01, $0B, $03, $05, { Version=1, Flags=0, PrologSize=11, CodeCount=3, FrameReg=RBP(5) }
    $0B, $F2,           { off 11: UWOP_ALLOC_SMALL 128 bytes ((15+1)*8) }
    $04, $03,           { off  4: UWOP_SET_FPREG (RBP) }
    $01, $50,           { off  1: UWOP_PUSH_NONVOL RBP }
    $00, $00            { 4-byte alignment padding }
  );
begin
  FillChar(SlabBase^, 64, 0);
  Move(cCEntryUnwind[0], SlabBase^, SizeOf(cCEntryUnwind));
  Move(cFastEntryUnwind[0], (SlabBase + 32)^, SizeOf(cFastEntryUnwind));
end;

procedure InitCtxOffsets;
var
  C: TXScriptJITContext;
  F: TXScriptCallFrame;
  Base, FBase: PtrUInt;
begin
  if gCtxOff.Initialized then
    Exit;
  Base := PtrUInt(@C);
  gCtxOff.ActiveModule      := Int32(PtrUInt(@C.ActiveModule) - Base);
  gCtxOff.ActiveModIdx      := Int32(PtrUInt(@C.ActiveModIdx) - Base);
  gCtxOff.ModuleFastTable   := Int32(PtrUInt(@C.ModuleFastTable) - Base);
  gCtxOff.ModuleCEntries    := Int32(PtrUInt(@C.ModuleCEntries) - Base);
  gCtxOff.StackBasePtr      := Int32(PtrUInt(@C.StackBasePtr) - Base);
  gCtxOff.EvalSP            := Int32(PtrUInt(@C.EvalSP) - Base);
  gCtxOff.StackLimitPtr     := Int32(PtrUInt(@C.StackLimitPtr) - Base);
  gCtxOff.StackKindsPtr     := Int32(PtrUInt(@C.StackKindsPtr) - Base);
  gCtxOff.LocalsArenaStart  := Int32(PtrUInt(@C.LocalsArenaStart) - Base);
  gCtxOff.LocalsArenaBytes  := Int32(PtrUInt(@C.LocalsArenaBytes) - Base);
  gCtxOff.CurLocalsPtr      := Int32(PtrUInt(@C.CurLocalsPtr) - Base);
  gCtxOff.LocalKindsPtr     := Int32(PtrUInt(@C.LocalKindsPtr) - Base);
  gCtxOff.CurLocalKindsPtr  := Int32(PtrUInt(@C.CurLocalKindsPtr) - Base);
  gCtxOff.GlobalsPtr        := Int32(PtrUInt(@C.GlobalsPtr) - Base);
  gCtxOff.GlobalsArenaBytes := Int32(PtrUInt(@C.GlobalsArenaBytes) - Base);
  gCtxOff.GlobalKindsPtr    := Int32(PtrUInt(@C.GlobalKindsPtr) - Base);
  gCtxOff.GlobalCount       := Int32(PtrUInt(@C.GlobalCount) - Base);
  gCtxOff.FrameTop          := Int32(PtrUInt(@C.FrameTop) - Base);
  gCtxOff.MaxFrames         := Int32(PtrUInt(@C.MaxFrames) - Base);
  gCtxOff.LocalBase         := Int32(PtrUInt(@C.LocalBase) - Base);
  gCtxOff.LocalTop          := Int32(PtrUInt(@C.LocalTop) - Base);
  gCtxOff.MaxLocals         := Int32(PtrUInt(@C.MaxLocals) - Base);
  gCtxOff.ScratchTop        := Int32(PtrUInt(@C.ScratchTop) - Base);
  gCtxOff.CurStackBasePtr   := Int32(PtrUInt(@C.CurStackBasePtr) - Base);
  gCtxOff.FramesPtr         := Int32(PtrUInt(@C.FramesPtr) - Base);
  gCtxOff.OverflowCountPtr  := Int32(PtrUInt(@C.OverflowCountPtr) - Base);
  gCtxOff.Budget            := Int32(PtrUInt(@C.Budget) - Base);
  gCtxOff.PeakSP            := Int32(PtrUInt(@C.PeakSP) - Base);
  gCtxOff.PeakLocalTop      := Int32(PtrUInt(@C.PeakLocalTop) - Base);
  gCtxOff.PeakFrameTop      := Int32(PtrUInt(@C.PeakFrameTop) - Base);
  gCtxOff.HostCalls         := Int32(PtrUInt(@C.HostCalls) - Base);
  gCtxOff.ScriptCalls       := Int32(PtrUInt(@C.ScriptCalls) - Base);
  gCtxOff.RootRetVal        := Int32(PtrUInt(@C.RootRetVal) - Base);
  gCtxOff.HasRootRet        := Int32(PtrUInt(@C.HasRootRet) - Base);
  gCtxOff.Halted            := Int32(PtrUInt(@C.Halted) - Base);
  gCtxOff.TouchedStrings    := Int32(PtrUInt(@C.TouchedStrings) - Base);
  gCtxOff.ErrCode           := Int32(PtrUInt(@C.ErrCode) - Base);
  gCtxOff.ErrPC             := Int32(PtrUInt(@C.ErrPC) - Base);
  gCtxOff.ActiveHostPC      := Int32(PtrUInt(@C.ActiveHostPC) - Base);
  gCtxOff.ActiveHostIdx     := Int32(PtrUInt(@C.ActiveHostIdx) - Base);
  FBase := PtrUInt(@F);
  gFrameOff.FrameSize       := SizeOf(TXScriptCallFrame);
  gFrameOff.LocalBase       := Int32(PtrUInt(@F.LocalBase) - FBase);
  gFrameOff.LocalCount      := Int32(PtrUInt(@F.LocalCount) - FBase);
  gFrameOff.DisplayFrame    := Int32(PtrUInt(@F.DisplayFrame) - FBase);
  gFrameOff.ScratchMark     := Int32(PtrUInt(@F.ScratchMark) - FBase);
  gFrameOff.OverflowMark    := Int32(PtrUInt(@F.OverflowMark) - FBase);
  gFrameOff.HasStrings      := Int32(PtrUInt(@F.HasStrings) - FBase);
  gCtxOff.Initialized       := True;
end;

function VerifyModuleMirror(Module: TXScriptModule): Boolean; inline;
var
  M: TXScriptModuleMirror;
begin
  Result := False;
  if Module = nil then
    Exit;
  M := TXScriptModuleMirror(Pointer(Module));
  Result :=
    (M.FMagic = Module.Magic) and
    (M.FMagic = XSCRIPT_BYTECODE_MAGIC) and
    (Length(M.FCode) = Module.CodeCount) and
    (Length(M.FFunctions) = Module.FunctionCount) and
    (Length(M.FConstStrings) = Module.ConstStringCount) and
    (Length(M.FHostFuncs) = Module.HostFuncCount) and
    (M.FGlobalCount = Module.GlobalCount);
end;

function VerifyVMMirror(VM: TXScriptVM): Boolean; inline;
var
  V: TXScriptVMMirror;
begin
  Result := False;
  if VM = nil then
    Exit;
  V := TXScriptVMMirror(Pointer(VM));
  Result :=
    (V.FConfig.MaxOperandStack = VM.Config.MaxOperandStack) and
    (V.FConfig.MaxCallDepth = VM.Config.MaxCallDepth) and
    (V.FConfig.MaxLocalSlots = VM.Config.MaxLocalSlots) and
    (V.FHandleTable = VM.HandleTable) and
    (Length(V.FStack) >= VM.Config.MaxOperandStack) and
    (Length(V.FLocals) >= VM.Config.MaxLocalSlots) and
    (Length(V.FFrames) >= VM.Config.MaxCallDepth);
end;

function SingleToSlotI64(Value: Single): Int64; inline;
var
  Bits: LongWord;
begin
  Bits := PUInt32JIT(@Value)^;
  Result := Int64(Bits);
end;

function SlotI64ToSingle(Slot: Int64): Single; inline;
var
  Bits: LongWord;
begin
  Bits := LongWord(Slot and $FFFFFFFF);
  Result := PSingleJIT(@Bits)^;
end;

{===============================================================================
  Win64 C-ABI Runtime Helpers (invoked from JIT for complex/rare opcodes)
===============================================================================}

function HelperGetSP(Ctx: PJITContext): Int32; inline;
begin
  Result := Int32((PtrUInt(Ctx^.EvalSP) - PtrUInt(Ctx^.StackBasePtr)) shr 3);
end;

procedure HelperSetSP(Ctx: PJITContext; SP: Int32); inline;
var
  V: TXScriptVMMirror;
begin
  V := TXScriptVMMirror(Pointer(Ctx^.VM));
  Ctx^.EvalSP := @V.FStack[SP];
  if SP > Ctx^.PeakSP then
    Ctx^.PeakSP := SP;
end;

function HelperGetLocalBase(Ctx: PJITContext): Int32; inline;
begin
  Result := Int32((PtrUInt(Ctx^.CurLocalsPtr) - PtrUInt(Ctx^.LocalsArenaStart)) shr 3);
end;

function HelperSetErr(Ctx: PJITContext; Err: TXScriptVMError; PC: Int32;
  const Msg: AnsiString): Int32;
begin
  Ctx^.ErrCode := Ord(Err);
  Ctx^.ErrPC := PC;
  TXScriptVMMirror(Pointer(Ctx^.VM)).FStats.LastErrorMessage := Msg;
  Result := Ord(Err);
end;

function HelperSetErrFmt(Ctx: PJITContext; Err: TXScriptVMError; PC: Int32;
  const Fmt: AnsiString; const Args: array of const): Int32;
begin
  Result := HelperSetErr(Ctx, Err, PC, Format(Fmt, Args));
end;

function HelperSetHostExcept(Ctx: PJITContext; PC: Int32;
  HostDescPtr: PXScriptHostFuncDesc; E: Exception): Int32;
begin
  Result := HelperSetErr(Ctx, vmErrHostException, PC,
    'Engine function "' + HostDescPtr^.Name + '" failed: ' + DescribeScriptException(E));
end;

function HelperGetHandleTable(V: TXScriptVMMirror): TScriptHandleTable; inline;
begin
  if V.FHandleTable <> nil then
    Result := V.FHandleTable
  else
    Result := GlobalScriptHandleTable;
end;

function HelperIsInVMArena(Ctx: PJITContext; Addr: Pointer): Boolean; inline;
var
  A: QWord;
begin
  Result := False;
  if Addr = nil then
    Exit;
  A := PtrUInt(Addr);
  if (A - PtrUInt(Ctx^.LocalsArenaStart)) < Ctx^.LocalsArenaBytes then
  begin
    Result := True;
    Exit;
  end;
  if (A - PtrUInt(Ctx^.GlobalsPtr)) < Ctx^.GlobalsArenaBytes then
    Result := True;
end;

procedure HelperNormalizeVarSlot(Ctx: PJITContext; Kind: TXScriptHostParamKind; Addr: Pointer);
begin
  if not HelperIsInVMArena(Ctx, Addr) then
    Exit;
  case Kind of
    hpkVarInt8:    PInt64JIT(Addr)^ := Int64(PShortIntJIT(Addr)^);
    hpkVarUInt8:   PInt64JIT(Addr)^ := Int64(PByteJIT(Addr)^);
    hpkVarInt16:   PInt64JIT(Addr)^ := Int64(PSmallIntJIT(Addr)^);
    hpkVarUInt16:  PInt64JIT(Addr)^ := Int64(PWordJIT(Addr)^);
    hpkVarInt32:   PInt64JIT(Addr)^ := Int64(PInt32JIT(Addr)^);
    hpkVarUInt32:  PInt64JIT(Addr)^ := Int64(PUInt32JIT(Addr)^);
    hpkVarBoolean:
      if PBooleanJIT(Addr)^ then PInt64JIT(Addr)^ := 1 else PInt64JIT(Addr)^ := 0;
    hpkVarSingle:  PInt64JIT(Addr)^ := Int64(PUInt32JIT(Addr)^);
    hpkVarPointer: PInt64JIT(Addr)^ := Int64(PtrUInt(PPointerJIT(Addr)^));
  else
    ;
  end;
end;

procedure HelperEnsureGlobals(Ctx: PJITContext; NeedIndex: Integer);
var
  V: TXScriptVMMirror;
  NewCap: Integer;
begin
  V := TXScriptVMMirror(Pointer(Ctx^.VM));
  if NeedIndex < Length(V.FGlobals) then
    Exit;
  NewCap := Length(V.FGlobals) * 2;
  if NewCap <= NeedIndex then
    NewCap := NeedIndex + 64;
  SetLength(V.FGlobals, NewCap);
  SetLength(V.FGlobalStrings, NewCap);
  SetLength(V.FGlobalKinds, NewCap);
  V.FConfig.MaxGlobals := NewCap;
  Ctx^.GlobalsPtr := @V.FGlobals[0];
  Ctx^.GlobalsArenaBytes := QWord(NewCap) * SizeOf(Int64);
  Ctx^.GlobalKindsPtr := @V.FGlobalKinds[0];
  Ctx^.GlobalCount := NewCap;
end;

function HelperResolveFrame(V: TXScriptVMMirror; FrameTop, Depth: Integer): Integer;
var
  FIdx, Steps: Integer;
begin
  FIdx := FrameTop;
  Steps := Depth;
  while (Steps > 0) and (FIdx >= 0) do
  begin
    FIdx := V.FFrames[FIdx].DisplayFrame;
    Dec(Steps);
  end;
  Result := FIdx;
end;

function JITHelper_PopStr(Ctx: PJITContext; PC: Int32): Int32; stdcall;
var
  V: TXScriptVMMirror;
  SP: Int32;
begin
  Inc(Ctx^.JIT.FStats.HelperCalls);
  V := TXScriptVMMirror(Pointer(Ctx^.VM));
  SP := HelperGetSP(Ctx);
  if SP < 1 then
  begin
    Result := HelperSetErr(Ctx, vmErrStackUnderflow, PC, 'opPop: operand stack underflow');
    Exit;
  end;
  Dec(SP);
  if V.FStackKinds[SP] = cSlotKindString then
  begin
    V.FStrStack[SP] := '';
    V.FStackKinds[SP] := cSlotKindRaw;
  end;
  HelperSetSP(Ctx, SP);
  Result := 0;
end;

function JITHelper_DupStr(Ctx: PJITContext; PC: Int32): Int32; stdcall;
var
  V: TXScriptVMMirror;
  SP: Int32;
begin
  Inc(Ctx^.JIT.FStats.HelperCalls);
  V := TXScriptVMMirror(Pointer(Ctx^.VM));
  SP := HelperGetSP(Ctx);
  if SP < 1 then
  begin
    Result := HelperSetErr(Ctx, vmErrStackUnderflow, PC, 'opDup: operand stack underflow');
    Exit;
  end;
  if SP >= V.FConfig.MaxOperandStack then
  begin
    Result := HelperSetErr(Ctx, vmErrStackOverflow, PC, 'opDup: operand stack overflow');
    Exit;
  end;
  V.FStack[SP] := V.FStack[SP - 1];
  if V.FStackKinds[SP - 1] = cSlotKindString then
  begin
    V.FStrStack[SP] := V.FStrStack[SP - 1];
    V.FStackKinds[SP] := cSlotKindString;
    Ctx^.TouchedStrings := 1;
  end
  else
    V.FStackKinds[SP] := cSlotKindRaw;
  HelperSetSP(Ctx, SP + 1);
  Result := 0;
end;

function JITHelper_SwapStr(Ctx: PJITContext; PC: Int32): Int32; stdcall;
var
  V: TXScriptVMMirror;
  SP: Int32;
  Tmp64: Int64;
  TmpS: AnsiString;
  TmpK: Byte;
begin
  Inc(Ctx^.JIT.FStats.HelperCalls);
  V := TXScriptVMMirror(Pointer(Ctx^.VM));
  SP := HelperGetSP(Ctx);
  if SP < 2 then
  begin
    Result := HelperSetErr(Ctx, vmErrStackUnderflow, PC, 'opSwap: operand stack underflow');
    Exit;
  end;
  Tmp64 := V.FStack[SP - 1];
  V.FStack[SP - 1] := V.FStack[SP - 2];
  V.FStack[SP - 2] := Tmp64;
  if (V.FStackKinds[SP - 1] <> cSlotKindRaw) or (V.FStackKinds[SP - 2] <> cSlotKindRaw) then
  begin
    TmpS := V.FStrStack[SP - 1];
    V.FStrStack[SP - 1] := V.FStrStack[SP - 2];
    V.FStrStack[SP - 2] := TmpS;
    TmpK := V.FStackKinds[SP - 1];
    V.FStackKinds[SP - 1] := V.FStackKinds[SP - 2];
    V.FStackKinds[SP - 2] := TmpK;
  end;
  Result := 0;
end;

function JITHelper_PushStr(Ctx: PJITContext; PC, StrIdx: Int32): Int32; stdcall;
var
  V: TXScriptVMMirror;
  M: TXScriptModuleMirror;
  SP: Int32;
begin
  Inc(Ctx^.JIT.FStats.HelperCalls);
  V := TXScriptVMMirror(Pointer(Ctx^.VM));
  M := TXScriptModuleMirror(Pointer(Ctx^.ActiveModule));
  SP := HelperGetSP(Ctx);
  if SP >= V.FConfig.MaxOperandStack then
  begin
    Result := HelperSetErr(Ctx, vmErrStackOverflow, PC, 'opPushStr: operand stack overflow');
    Exit;
  end;
  if (StrIdx >= 0) and (StrIdx < Length(M.FConstStrings)) then
    V.FStrStack[SP] := M.FConstStrings[StrIdx]
  else
    V.FStrStack[SP] := '';
  V.FStackKinds[SP] := cSlotKindString;
  V.FStack[SP] := 0;
  Ctx^.TouchedStrings := 1;
  HelperSetSP(Ctx, SP + 1);
  Result := 0;
end;

function JITHelper_LoadLocalSlow(Ctx: PJITContext; PC, ArgA, DepthDiff: Int32): Int32; stdcall;
var
  V: TXScriptVMMirror;
  SP, SlotIdx, TargetFrame: Int32;
begin
  Inc(Ctx^.JIT.FStats.HelperCalls);
  V := TXScriptVMMirror(Pointer(Ctx^.VM));
  SP := HelperGetSP(Ctx);
  if SP >= V.FConfig.MaxOperandStack then
  begin
    Result := HelperSetErr(Ctx, vmErrStackOverflow, PC, 'opLoadLocal: operand stack overflow');
    Exit;
  end;
  if DepthDiff = 0 then
    SlotIdx := HelperGetLocalBase(Ctx) + ArgA
  else
  begin
    TargetFrame := HelperResolveFrame(V, Ctx^.FrameTop, DepthDiff);
    if TargetFrame < 0 then
    begin
      Result := HelperSetErr(Ctx, vmErrInvalidLocal, PC, 'opLoadLocal: invalid outer display depth');
      Exit;
    end;
    SlotIdx := V.FFrames[TargetFrame].LocalBase + ArgA;
  end;
  if (SlotIdx < 0) or (SlotIdx >= Ctx^.MaxLocals) then
  begin
    Result := HelperSetErr(Ctx, vmErrInvalidLocal, PC, 'opLoadLocal: local index out of bounds');
    Exit;
  end;
  if V.FLocalKinds[SlotIdx] = cSlotKindString then
  begin
    V.FStrStack[SP] := V.FLocalStrings[SlotIdx];
    V.FStackKinds[SP] := cSlotKindString;
    V.FStack[SP] := 0;
    Ctx^.TouchedStrings := 1;
  end
  else
  begin
    V.FStack[SP] := V.FLocals[SlotIdx];
    V.FStackKinds[SP] := cSlotKindRaw;
  end;
  HelperSetSP(Ctx, SP + 1);
  Result := 0;
end;

function JITHelper_StoreLocalSlow(Ctx: PJITContext; PC, ArgA, DepthDiff: Int32): Int32; stdcall;
var
  V: TXScriptVMMirror;
  SP, SlotIdx, TargetFrame: Int32;
begin
  Inc(Ctx^.JIT.FStats.HelperCalls);
  V := TXScriptVMMirror(Pointer(Ctx^.VM));
  SP := HelperGetSP(Ctx);
  if SP < 1 then
  begin
    Result := HelperSetErr(Ctx, vmErrStackUnderflow, PC, 'opStoreLocal: operand stack underflow');
    Exit;
  end;
  if DepthDiff = 0 then
  begin
    TargetFrame := Ctx^.FrameTop;
    SlotIdx := HelperGetLocalBase(Ctx) + ArgA;
  end
  else
  begin
    TargetFrame := HelperResolveFrame(V, Ctx^.FrameTop, DepthDiff);
    if TargetFrame < 0 then
    begin
      Result := HelperSetErr(Ctx, vmErrInvalidLocal, PC, 'opStoreLocal: invalid outer display depth');
      Exit;
    end;
    SlotIdx := V.FFrames[TargetFrame].LocalBase + ArgA;
  end;
  if (SlotIdx < 0) or (SlotIdx >= Ctx^.MaxLocals) then
  begin
    Result := HelperSetErr(Ctx, vmErrInvalidLocal, PC, 'opStoreLocal: local index out of bounds');
    Exit;
  end;
  Dec(SP);
  if V.FStackKinds[SP] = cSlotKindString then
  begin
    V.FLocalStrings[SlotIdx] := V.FStrStack[SP];
    V.FLocalKinds[SlotIdx] := cSlotKindString;
    V.FFrames[TargetFrame].HasStrings := True;
    Ctx^.TouchedStrings := 1;
    V.FStrStack[SP] := '';
    V.FStackKinds[SP] := cSlotKindRaw;
  end
  else
  begin
    if V.FLocalKinds[SlotIdx] = cSlotKindString then
    begin
      V.FLocalStrings[SlotIdx] := '';
      V.FLocalKinds[SlotIdx] := cSlotKindRaw;
    end;
    V.FLocals[SlotIdx] := V.FStack[SP];
  end;
  HelperSetSP(Ctx, SP);
  Result := 0;
end;

function JITHelper_LoadGlobalSlow(Ctx: PJITContext; PC, GlobalIdx: Int32; ExtAddr: Pointer): Int32; stdcall;
var
  V: TXScriptVMMirror;
  SP: Int32;
begin
  Inc(Ctx^.JIT.FStats.HelperCalls);
  V := TXScriptVMMirror(Pointer(Ctx^.VM));
  SP := HelperGetSP(Ctx);
  if SP >= V.FConfig.MaxOperandStack then
  begin
    Result := HelperSetErr(Ctx, vmErrStackOverflow, PC, 'opLoadGlobal: operand stack overflow');
    Exit;
  end;
  if ExtAddr <> nil then
  begin
    V.FStrStack[SP] := PAnsiStringJIT(ExtAddr)^;
    V.FStackKinds[SP] := cSlotKindString;
    V.FStack[SP] := 0;
    Ctx^.TouchedStrings := 1;
  end
  else
  begin
    if (GlobalIdx < 0) or (GlobalIdx >= Length(V.FGlobals)) then
    begin
      Result := HelperSetErr(Ctx, vmErrInvalidGlobal, PC,
        Format('opLoadGlobal: invalid global index %d', [GlobalIdx]));
      Exit;
    end;
    if V.FGlobalKinds[GlobalIdx] = cSlotKindString then
    begin
      V.FStrStack[SP] := V.FGlobalStrings[GlobalIdx];
      V.FStackKinds[SP] := cSlotKindString;
      V.FStack[SP] := 0;
      Ctx^.TouchedStrings := 1;
    end
    else
    begin
      V.FStack[SP] := V.FGlobals[GlobalIdx];
      V.FStackKinds[SP] := cSlotKindRaw;
    end;
  end;
  HelperSetSP(Ctx, SP + 1);
  Result := 0;
end;

function JITHelper_StoreGlobalSlow(Ctx: PJITContext; PC, GlobalIdx: Int32; ExtAddr: Pointer): Int32; stdcall;
var
  V: TXScriptVMMirror;
  SP: Int32;
begin
  Inc(Ctx^.JIT.FStats.HelperCalls);
  V := TXScriptVMMirror(Pointer(Ctx^.VM));
  SP := HelperGetSP(Ctx);
  if SP < 1 then
  begin
    Result := HelperSetErr(Ctx, vmErrStackUnderflow, PC, 'opStoreGlobal: operand stack underflow');
    Exit;
  end;
  Dec(SP);
  if ExtAddr <> nil then
  begin
    PAnsiStringJIT(ExtAddr)^ := V.FStrStack[SP];
    V.FStrStack[SP] := '';
    V.FStackKinds[SP] := cSlotKindRaw;
  end
  else
  begin
    if (GlobalIdx < 0) or (GlobalIdx >= Length(V.FGlobals)) then
    begin
      Result := HelperSetErr(Ctx, vmErrInvalidGlobal, PC,
        Format('opStoreGlobal: invalid global index %d', [GlobalIdx]));
      Exit;
    end;
    if V.FStackKinds[SP] = cSlotKindString then
    begin
      V.FGlobalStrings[GlobalIdx] := V.FStrStack[SP];
      V.FGlobalKinds[GlobalIdx] := cSlotKindString;
      V.FStrStack[SP] := '';
      V.FStackKinds[SP] := cSlotKindRaw;
    end
    else
    begin
      if V.FGlobalKinds[GlobalIdx] = cSlotKindString then
      begin
        V.FGlobalStrings[GlobalIdx] := '';
        V.FGlobalKinds[GlobalIdx] := cSlotKindRaw;
      end;
      V.FGlobals[GlobalIdx] := V.FStack[SP];
    end;
  end;
  HelperSetSP(Ctx, SP);
  Result := 0;
end;

function JITHelper_LoadAddrSlow(Ctx: PJITContext; PC, ArgA, Imm32, SubOp: Int32): Int32; stdcall;
var
  V: TXScriptVMMirror;
  SP, SlotIdx, DepthDiff, TargetFrame: Int32;
  Addr: Pointer;
begin
  Inc(Ctx^.JIT.FStats.HelperCalls);
  V := TXScriptVMMirror(Pointer(Ctx^.VM));
  SP := HelperGetSP(Ctx);
  if SP >= V.FConfig.MaxOperandStack then
  begin
    Result := HelperSetErr(Ctx, vmErrStackOverflow, PC, 'opLoadAddr: operand stack overflow');
    Exit;
  end;
  if ArgA < 0 then
  begin
    SlotIdx := Imm32;
    if (SlotIdx < 0) or (SlotIdx >= Length(V.FGlobals)) then
    begin
      Result := HelperSetErr(Ctx, vmErrInvalidGlobal, PC, 'opLoadAddr: global index out of bounds');
      Exit;
    end;
    if (SubOp and 1) <> 0 then
    begin
      V.FGlobalKinds[SlotIdx] := cSlotKindString;
      Addr := @V.FGlobalStrings[SlotIdx];
    end
    else
      Addr := @V.FGlobals[SlotIdx];
  end
  else
  begin
    DepthDiff := SubOp shr 1;
    if DepthDiff = 0 then
    begin
      TargetFrame := Ctx^.FrameTop;
      SlotIdx := HelperGetLocalBase(Ctx) + ArgA;
    end
    else
    begin
      TargetFrame := HelperResolveFrame(V, Ctx^.FrameTop, DepthDiff);
      if TargetFrame < 0 then
      begin
        Result := HelperSetErr(Ctx, vmErrInvalidLocal, PC, 'opLoadAddr: invalid display depth');
        Exit;
      end;
      SlotIdx := V.FFrames[TargetFrame].LocalBase + ArgA;
    end;
    if (SlotIdx < 0) or (SlotIdx >= Ctx^.MaxLocals) then
    begin
      Result := HelperSetErr(Ctx, vmErrInvalidLocal, PC, 'opLoadAddr: local index out of bounds');
      Exit;
    end;
    if (SubOp and 1) <> 0 then
    begin
      V.FLocalKinds[SlotIdx] := cSlotKindString;
      V.FFrames[TargetFrame].HasStrings := True;
      Ctx^.TouchedStrings := 1;
      Addr := @V.FLocalStrings[SlotIdx];
    end
    else
      Addr := @V.FLocals[SlotIdx];
  end;
  V.FStack[SP] := Int64(PtrUInt(Addr));
  V.FStackKinds[SP] := cSlotKindRaw;
  HelperSetSP(Ctx, SP + 1);
  Result := 0;
end;

function JITHelper_LoadIndStr(Ctx: PJITContext; PC: Int32): Int32; stdcall;
var
  V: TXScriptVMMirror;
  SP: Int32;
  Addr: Pointer;
begin
  Inc(Ctx^.JIT.FStats.HelperCalls);
  V := TXScriptVMMirror(Pointer(Ctx^.VM));
  SP := HelperGetSP(Ctx);
  if SP < 1 then
  begin
    Result := HelperSetErr(Ctx, vmErrStackUnderflow, PC, 'opLoadInd: operand stack underflow');
    Exit;
  end;
  Addr := Pointer(PtrUInt(V.FStack[SP - 1]));
  if Addr = nil then
  begin
    Result := HelperSetErr(Ctx, vmErrNullPointer, PC, 'opLoadInd: null pointer dereference');
    Exit;
  end;
  V.FStrStack[SP - 1] := PAnsiStringJIT(Addr)^;
  V.FStackKinds[SP - 1] := cSlotKindString;
  V.FStack[SP - 1] := 0;
  Ctx^.TouchedStrings := 1;
  Result := 0;
end;

function JITHelper_StoreIndStr(Ctx: PJITContext; PC: Int32): Int32; stdcall;
var
  V: TXScriptVMMirror;
  SP: Int32;
  Addr: Pointer;
begin
  Inc(Ctx^.JIT.FStats.HelperCalls);
  V := TXScriptVMMirror(Pointer(Ctx^.VM));
  SP := HelperGetSP(Ctx);
  if SP < 2 then
  begin
    Result := HelperSetErr(Ctx, vmErrStackUnderflow, PC, 'opStoreInd: operand stack underflow');
    Exit;
  end;
  Addr := Pointer(PtrUInt(V.FStack[SP - 2]));
  if Addr = nil then
  begin
    Result := HelperSetErr(Ctx, vmErrNullPointer, PC, 'opStoreInd: null pointer dereference');
    Exit;
  end;
  PAnsiStringJIT(Addr)^ := V.FStrStack[SP - 1];
  V.FStrStack[SP - 1] := '';
  V.FStackKinds[SP - 1] := cSlotKindRaw;
  HelperSetSP(Ctx, SP - 2);
  Result := 0;
end;

function JITHelper_ClearSlotSlow(Ctx: PJITContext; PC, ArgA: Int32): Int32; stdcall;
var
  V: TXScriptVMMirror;
  SlotIdx: Int32;
begin
  Inc(Ctx^.JIT.FStats.HelperCalls);
  V := TXScriptVMMirror(Pointer(Ctx^.VM));
  SlotIdx := HelperGetLocalBase(Ctx) + ArgA;
  if (SlotIdx < 0) or (SlotIdx >= Ctx^.MaxLocals) then
  begin
    Result := HelperSetErr(Ctx, vmErrInvalidLocal, PC, 'opClearSlot: local index out of bounds');
    Exit;
  end;
  V.FLocals[SlotIdx] := 0;
  if V.FLocalKinds[SlotIdx] = cSlotKindString then
  begin
    V.FLocalStrings[SlotIdx] := '';
    V.FLocalKinds[SlotIdx] := cSlotKindRaw;
  end;
  Result := 0;
end;

function JITHelper_StrConcat(Ctx: PJITContext; PC: Int32): Int32; stdcall;
var
  V: TXScriptVMMirror;
  SP: Int32;
begin
  Inc(Ctx^.JIT.FStats.HelperCalls);
  V := TXScriptVMMirror(Pointer(Ctx^.VM));
  SP := HelperGetSP(Ctx);
  if SP < 2 then
  begin
    Result := HelperSetErr(Ctx, vmErrStackUnderflow, PC, 'opStrConcat: operand stack underflow');
    Exit;
  end;
  V.FStrStack[SP - 2] := V.FStrStack[SP - 2] + V.FStrStack[SP - 1];
  V.FStackKinds[SP - 2] := cSlotKindString;
  Ctx^.TouchedStrings := 1;
  V.FStrStack[SP - 1] := '';
  V.FStackKinds[SP - 1] := cSlotKindRaw;
  HelperSetSP(Ctx, SP - 1);
  Result := 0;
end;

function JITHelper_StrCopy(Ctx: PJITContext; PC, SubOp, ArgA, Imm32: Int32): Int32; stdcall;
var
  V: TXScriptVMMirror;
  SP, SlotIdx: Int32;
  Addr: Pointer;
begin
  Inc(Ctx^.JIT.FStats.HelperCalls);
  V := TXScriptVMMirror(Pointer(Ctx^.VM));
  SP := HelperGetSP(Ctx);
  case TXScriptStrCopyMode(SubOp) of
    scmToLocal:
      begin
        if SP < 1 then
        begin
          Result := HelperSetErr(Ctx, vmErrStackUnderflow, PC, 'opStrCopy(ToLocal): stack underflow');
          Exit;
        end;
        SlotIdx := HelperGetLocalBase(Ctx) + ArgA;
        if (SlotIdx < 0) or (SlotIdx >= Ctx^.MaxLocals) then
        begin
          Result := HelperSetErr(Ctx, vmErrInvalidLocal, PC, 'opStrCopy(ToLocal): invalid local');
          Exit;
        end;
        Dec(SP);
        V.FLocalStrings[SlotIdx] := V.FStrStack[SP];
        V.FLocalKinds[SlotIdx] := cSlotKindString;
        V.FFrames[Ctx^.FrameTop].HasStrings := True;
        Ctx^.TouchedStrings := 1;
        V.FStrStack[SP] := '';
        V.FStackKinds[SP] := cSlotKindRaw;
        HelperSetSP(Ctx, SP);
      end;
    scmDup:
      begin
        if SP < 1 then
        begin
          Result := HelperSetErr(Ctx, vmErrStackUnderflow, PC, 'opStrCopy(Dup): stack underflow');
          Exit;
        end;
        if SP >= V.FConfig.MaxOperandStack then
        begin
          Result := HelperSetErr(Ctx, vmErrStackOverflow, PC, 'opStrCopy(Dup): stack overflow');
          Exit;
        end;
        V.FStrStack[SP] := V.FStrStack[SP - 1];
        V.FStackKinds[SP] := cSlotKindString;
        V.FStack[SP] := 0;
        Ctx^.TouchedStrings := 1;
        HelperSetSP(Ctx, SP + 1);
      end;
    scmToPtr:
      begin
        if SP < 2 then
        begin
          Result := HelperSetErr(Ctx, vmErrStackUnderflow, PC, 'opStrCopy(ToPtr): stack underflow');
          Exit;
        end;
        Addr := Pointer(PtrUInt(V.FStack[SP - 2]));
        if Addr = nil then
        begin
          Result := HelperSetErr(Ctx, vmErrNullPointer, PC, 'opStrCopy(ToPtr): nil destination');
          Exit;
        end;
        PAnsiStringJIT(Addr)^ := V.FStrStack[SP - 1];
        V.FStrStack[SP - 1] := '';
        V.FStackKinds[SP - 1] := cSlotKindRaw;
        HelperSetSP(Ctx, SP - 2);
      end;
    scmToGlobal:
      begin
        if SP < 1 then
        begin
          Result := HelperSetErr(Ctx, vmErrStackUnderflow, PC, 'opStrCopy(ToGlobal): stack underflow');
          Exit;
        end;
        SlotIdx := Imm32;
        if (SlotIdx < 0) or (SlotIdx >= Length(V.FGlobals)) then
        begin
          Result := HelperSetErr(Ctx, vmErrInvalidGlobal, PC, 'opStrCopy(ToGlobal): invalid global');
          Exit;
        end;
        Dec(SP);
        V.FGlobalStrings[SlotIdx] := V.FStrStack[SP];
        V.FGlobalKinds[SlotIdx] := cSlotKindString;
        V.FStrStack[SP] := '';
        V.FStackKinds[SP] := cSlotKindRaw;
        HelperSetSP(Ctx, SP);
      end;
  else
    ;
  end;
  Result := 0;
end;

function JITHelper_StrCmp(Ctx: PJITContext; PC, SubOp: Int32): Int32; stdcall;
var
  V: TXScriptVMMirror;
  SP: Int32;
  CmpRes: Boolean;
begin
  Inc(Ctx^.JIT.FStats.HelperCalls);
  V := TXScriptVMMirror(Pointer(Ctx^.VM));
  SP := HelperGetSP(Ctx);
  if SP < 2 then
  begin
    Result := HelperSetErr(Ctx, vmErrStackUnderflow, PC, 'opStrCmp: operand stack underflow');
    Exit;
  end;
  { Direct binary Pascal comparison matching TXScriptVM (avoids LCL UTF8/Win32 CompareStringW!) }
  case TXScriptCmpOp(SubOp) of
    cmpEq: CmpRes := V.FStrStack[SP - 2] = V.FStrStack[SP - 1];
    cmpNe: CmpRes := V.FStrStack[SP - 2] <> V.FStrStack[SP - 1];
    cmpLt: CmpRes := V.FStrStack[SP - 2] < V.FStrStack[SP - 1];
    cmpLe: CmpRes := V.FStrStack[SP - 2] <= V.FStrStack[SP - 1];
    cmpGt: CmpRes := V.FStrStack[SP - 2] > V.FStrStack[SP - 1];
    cmpGe: CmpRes := V.FStrStack[SP - 2] >= V.FStrStack[SP - 1];
  else
    CmpRes := False;
  end;
  V.FStrStack[SP - 2] := '';
  V.FStackKinds[SP - 2] := cSlotKindRaw;
  V.FStrStack[SP - 1] := '';
  V.FStackKinds[SP - 1] := cSlotKindRaw;
  V.FStack[SP - 2] := Ord(CmpRes);
  HelperSetSP(Ctx, SP - 1);
  Result := 0;
end;

function JITHelper_StrClear(Ctx: PJITContext; PC, ArgA: Int32): Int32; stdcall;
var
  V: TXScriptVMMirror;
  SP, SlotIdx: Int32;
begin
  Inc(Ctx^.JIT.FStats.HelperCalls);
  V := TXScriptVMMirror(Pointer(Ctx^.VM));
  if ArgA < 0 then
  begin
    SP := HelperGetSP(Ctx);
    if SP < 1 then
    begin
      Result := HelperSetErr(Ctx, vmErrStackUnderflow, PC, 'opStrClear: stack underflow');
      Exit;
    end;
    V.FStrStack[SP - 1] := '';
    V.FStackKinds[SP - 1] := cSlotKindRaw;
    HelperSetSP(Ctx, SP - 1);
  end
  else
  begin
    SlotIdx := HelperGetLocalBase(Ctx) + ArgA;
    if (SlotIdx < 0) or (SlotIdx >= Ctx^.MaxLocals) then
    begin
      Result := HelperSetErr(Ctx, vmErrInvalidLocal, PC, 'opStrClear: local index out of bounds');
      Exit;
    end;
    V.FLocalStrings[SlotIdx] := '';
    V.FLocalKinds[SlotIdx] := cSlotKindRaw;
  end;
  Result := 0;
end;

function JITHelper_StrLen(Ctx: PJITContext; PC: Int32): Int32; stdcall;
var
  V: TXScriptVMMirror;
  SP, L: Int32;
begin
  Inc(Ctx^.JIT.FStats.HelperCalls);
  V := TXScriptVMMirror(Pointer(Ctx^.VM));
  SP := HelperGetSP(Ctx);
  if SP < 1 then
  begin
    Result := HelperSetErr(Ctx, vmErrStackUnderflow, PC, 'opStrLen: stack underflow');
    Exit;
  end;
  L := Length(V.FStrStack[SP - 1]);
  V.FStrStack[SP - 1] := '';
  V.FStackKinds[SP - 1] := cSlotKindRaw;
  V.FStack[SP - 1] := L;
  Result := 0;
end;

function JITHelper_StrSetChar(Ctx: PJITContext; PC: Int32): Int32; stdcall;
var
  V: TXScriptVMMirror;
  SP, K, Ch: Int32;
  Addr: Pointer;
begin
  Inc(Ctx^.JIT.FStats.HelperCalls);
  V := TXScriptVMMirror(Pointer(Ctx^.VM));
  SP := HelperGetSP(Ctx);
  if SP < 3 then
  begin
    Result := HelperSetErr(Ctx, vmErrStackUnderflow, PC, 'opStrSetChar: stack underflow');
    Exit;
  end;
  Addr := Pointer(PtrUInt(V.FStack[SP - 3]));
  K := Integer(V.FStack[SP - 2]);
  Ch := Integer(V.FStack[SP - 1]);
  HelperSetSP(Ctx, SP - 3);
  if Addr = nil then
  begin
    Result := HelperSetErr(Ctx, vmErrNullPointer, PC, 'opStrSetChar: nil string pointer');
    Exit;
  end;
  if (K >= 1) and (K <= Length(PAnsiStringJIT(Addr)^)) then
    PAnsiStringJIT(Addr)^[K] := AnsiChar(Byte(Ch));
  Result := 0;
end;

function JITHelper_StrAppendPtr(Ctx: PJITContext; PC: Int32): Int32; stdcall;
var
  V: TXScriptVMMirror;
  SP: Int32;
  Addr: Pointer;
begin
  Inc(Ctx^.JIT.FStats.HelperCalls);
  V := TXScriptVMMirror(Pointer(Ctx^.VM));
  SP := HelperGetSP(Ctx);
  if SP < 2 then
  begin
    Result := HelperSetErr(Ctx, vmErrStackUnderflow, PC, 'opStrAppendPtr: stack underflow');
    Exit;
  end;
  Addr := Pointer(PtrUInt(V.FStack[SP - 2]));
  if Addr = nil then
  begin
    Result := HelperSetErr(Ctx, vmErrNullPointer, PC, 'opStrAppendPtr: nil destination');
    Exit;
  end;
  if Length(V.FStrStack[SP - 1]) > 0 then
    PAnsiStringJIT(Addr)^ := PAnsiStringJIT(Addr)^ + V.FStrStack[SP - 1];
  V.FStrStack[SP - 1] := '';
  V.FStackKinds[SP - 1] := cSlotKindRaw;
  HelperSetSP(Ctx, SP - 2);
  Result := 0;
end;

function JITHelper_StrClearPtr(Ctx: PJITContext; PC: Int32): Int32; stdcall;
var
  V: TXScriptVMMirror;
  SP: Int32;
  Addr: Pointer;
begin
  Inc(Ctx^.JIT.FStats.HelperCalls);
  V := TXScriptVMMirror(Pointer(Ctx^.VM));
  SP := HelperGetSP(Ctx);
  if SP < 1 then
  begin
    Result := HelperSetErr(Ctx, vmErrStackUnderflow, PC, 'opStrClearPtr: stack underflow');
    Exit;
  end;
  Dec(SP);
  Addr := Pointer(PtrUInt(V.FStack[SP]));
  HelperSetSP(Ctx, SP);
  if (Addr <> nil) and (Pointer(PAnsiStringJIT(Addr)^) <> nil) then
    PAnsiStringJIT(Addr)^ := '';
  Result := 0;
end;

function JITHelper_StrPos(Ctx: PJITContext; PC: Int32): Int32; stdcall;
var
  V: TXScriptVMMirror;
  SP, K: Int32;
begin
  Inc(Ctx^.JIT.FStats.HelperCalls);
  V := TXScriptVMMirror(Pointer(Ctx^.VM));
  SP := HelperGetSP(Ctx);
  if SP < 2 then
  begin
    Result := HelperSetErr(Ctx, vmErrStackUnderflow, PC, 'opStrPos: stack underflow');
    Exit;
  end;
  K := Pos(V.FStrStack[SP - 1], V.FStrStack[SP - 2]);
  V.FStrStack[SP - 2] := '';
  V.FStackKinds[SP - 2] := cSlotKindRaw;
  V.FStrStack[SP - 1] := '';
  V.FStackKinds[SP - 1] := cSlotKindRaw;
  V.FStack[SP - 2] := K;
  HelperSetSP(Ctx, SP - 1);
  Result := 0;
end;

function JITHelper_StrCharAt(Ctx: PJITContext; PC: Int32): Int32; stdcall;
var
  V: TXScriptVMMirror;
  SP, K, ChVal: Int32;
begin
  Inc(Ctx^.JIT.FStats.HelperCalls);
  V := TXScriptVMMirror(Pointer(Ctx^.VM));
  SP := HelperGetSP(Ctx);
  if SP < 2 then
  begin
    Result := HelperSetErr(Ctx, vmErrStackUnderflow, PC, 'opStrCharAt: stack underflow');
    Exit;
  end;
  K := Integer(V.FStack[SP - 1]);
  if (K > 0) and (K < Length(V.FStrStack[SP - 2])) then
    ChVal := Ord(V.FStrStack[SP - 2][K])
  else
    ChVal := 0;
  V.FStrStack[SP - 2] := '';
  V.FStackKinds[SP - 2] := cSlotKindRaw;
  V.FStack[SP - 2] := ChVal;
  HelperSetSP(Ctx, SP - 1);
  Result := 0;
end;

procedure HelperFreeOverflowTo(V: TXScriptVMMirror; Mark: Integer);
begin
  while V.FOverflowCount > Mark do
  begin
    Dec(V.FOverflowCount);
    if V.FOverflowAllocs[V.FOverflowCount] <> nil then
    begin
      FreeMem(V.FOverflowAllocs[V.FOverflowCount]);
      V.FOverflowAllocs[V.FOverflowCount] := nil;
    end;
  end;
end;

function JITHelper_AllocFrame(Ctx: PJITContext; PC, ArgA, ByteSize: Int32): Int32; stdcall;
var
  V: TXScriptVMMirror;
  SlotIdx, NeedBytes, NewCap: Int32;
  Addr: Pointer;
begin
  Inc(Ctx^.JIT.FStats.HelperCalls);
  V := TXScriptVMMirror(Pointer(Ctx^.VM));
  SlotIdx := HelperGetLocalBase(Ctx) + ArgA;
  if (SlotIdx < 0) or (SlotIdx >= Ctx^.MaxLocals) then
  begin
    Result := HelperSetErr(Ctx, vmErrInvalidLocal, PC, 'opAllocFrame: local index out of bounds');
    Exit;
  end;
  NeedBytes := (ByteSize + 7) and not 7;
  if NeedBytes <= 0 then
    Addr := nil
  else if Ctx^.ScratchTop + NeedBytes <= Length(V.FScratchArena) then
  begin
    Addr := @V.FScratchArena[Ctx^.ScratchTop];
    FillChar(Addr^, NeedBytes, 0);
    Inc(Ctx^.ScratchTop, NeedBytes);
  end
  else
  begin
    GetMem(Addr, NeedBytes);
    FillChar(Addr^, NeedBytes, 0);
    if V.FOverflowCount >= Length(V.FOverflowAllocs) then
    begin
      NewCap := Length(V.FOverflowAllocs) * 2;
      if NewCap < 16 then NewCap := 16;
      SetLength(V.FOverflowAllocs, NewCap);
    end;
    V.FOverflowAllocs[V.FOverflowCount] := Addr;
    Inc(V.FOverflowCount);
  end;
  V.FLocals[SlotIdx] := Int64(PtrUInt(Addr));
  Result := 0;
end;

function JITHelper_FreeFrame(Ctx: PJITContext): Int32; stdcall;
var
  V: TXScriptVMMirror;
begin
  Inc(Ctx^.JIT.FStats.HelperCalls);
  V := TXScriptVMMirror(Pointer(Ctx^.VM));
  Ctx^.ScratchTop := V.FFrames[Ctx^.FrameTop].ScratchMark;
  if V.FOverflowCount > V.FFrames[Ctx^.FrameTop].OverflowMark then
    HelperFreeOverflowTo(V, V.FFrames[Ctx^.FrameTop].OverflowMark);
  Result := 0;
end;

function JITHelper_HandleFromObj(Ctx: PJITContext; PC, SubOp: Int32): Int32; stdcall;
var
  V: TXScriptVMMirror;
  SP: Int32;
  ObjPtr: Pointer;
  Hdl: TScriptHandle;
begin
  Inc(Ctx^.JIT.FStats.HelperCalls);
  V := TXScriptVMMirror(Pointer(Ctx^.VM));
  SP := HelperGetSP(Ctx);
  if SP < 1 then
  begin
    Result := HelperSetErr(Ctx, vmErrStackUnderflow, PC, 'opHandleFromObj: stack underflow');
    Exit;
  end;
  ObjPtr := Pointer(PtrUInt(V.FStack[SP - 1]));
  if SubOp <> 0 then
    Hdl := HelperGetHandleTable(V).RegisterObject(TObject(ObjPtr))
  else
    Hdl := HelperGetHandleTable(V).GetOrRegisterHandle(ObjPtr);
  V.FStack[SP - 1] := Int64(Hdl);
  Result := 0;
end;

function JITHelper_ObjFromHandle(Ctx: PJITContext; PC, SubOp: Int32): Int32; stdcall;
var
  V: TXScriptVMMirror;
  SP: Int32;
  Hdl: TScriptHandle;
  ObjPtr: Pointer;
begin
  Inc(Ctx^.JIT.FStats.HelperCalls);
  V := TXScriptVMMirror(Pointer(Ctx^.VM));
  SP := HelperGetSP(Ctx);
  if SP < 1 then
  begin
    Result := HelperSetErr(Ctx, vmErrStackUnderflow, PC, 'opObjFromHandle: stack underflow');
    Exit;
  end;
  Hdl := TScriptHandle(V.FStack[SP - 1]);
  if SubOp <> 0 then
    ObjPtr := Pointer(HelperGetHandleTable(V).ResolveObject(Hdl, nil))
  else
    ObjPtr := HelperGetHandleTable(V).ResolveHandle(Hdl);
  V.FStack[SP - 1] := Int64(PtrUInt(ObjPtr));
  Result := 0;
end;

function JITHelper_RetSlow(Ctx: PJITContext; PC, HasRet: Int32): Int32; stdcall;
var
  V: TXScriptVMMirror;
  SP, K, StepIdx, LocalBase: Int32;
begin
  Inc(Ctx^.JIT.FStats.HelperCalls);
  V := TXScriptVMMirror(Pointer(Ctx^.VM));
  SP := HelperGetSP(Ctx);
  LocalBase := HelperGetLocalBase(Ctx);

  if HasRet <> 0 then
  begin
    if SP < 1 then
    begin
      Result := HelperSetErr(Ctx, vmErrStackUnderflow, PC, 'opRet: missing return value on stack');
      Exit;
    end;
    if Ctx^.FrameTop = 0 then
    begin
      Dec(SP);
      Ctx^.HasRootRet := 1;
      if V.FStackKinds[SP] = cSlotKindString then
      begin
        if Ctx^.RootRetStrPtr <> nil then
          Ctx^.RootRetStrPtr^ := V.FStrStack[SP];
        Ctx^.RootRetIsStr := 1;
        Ctx^.RootRetVal := 0;
        V.FStrStack[SP] := '';
        V.FStackKinds[SP] := cSlotKindRaw;
      end
      else
      begin
        Ctx^.RootRetVal := V.FStack[SP];
        Ctx^.RootRetIsStr := 0;
      end;
      HelperSetSP(Ctx, SP);
    end
    else
    begin
      K := Int32((PtrUInt(Ctx^.CurStackBasePtr) - PtrUInt(Ctx^.StackBasePtr)) shr 3);
      if SP - 1 <> K then
      begin
        V.FStack[K] := V.FStack[SP - 1];
        if V.FStackKinds[SP - 1] = cSlotKindString then
        begin
          V.FStrStack[K] := V.FStrStack[SP - 1];
          V.FStackKinds[K] := cSlotKindString;
          Ctx^.TouchedStrings := 1;
          V.FStrStack[SP - 1] := '';
          V.FStackKinds[SP - 1] := cSlotKindRaw;
        end
        else if V.FStackKinds[K] = cSlotKindString then
        begin
          V.FStrStack[K] := '';
          V.FStackKinds[K] := cSlotKindRaw;
        end;
        for StepIdx := K + 1 to SP - 2 do
        begin
          if V.FStackKinds[StepIdx] = cSlotKindString then
          begin
            V.FStrStack[StepIdx] := '';
            V.FStackKinds[StepIdx] := cSlotKindRaw;
          end;
        end;
        HelperSetSP(Ctx, K + 1);
      end;
    end;
  end
  else if Ctx^.FrameTop > 0 then
  begin
    K := Int32((PtrUInt(Ctx^.CurStackBasePtr) - PtrUInt(Ctx^.StackBasePtr)) shr 3);
    for StepIdx := K to SP - 1 do
    begin
      if V.FStackKinds[StepIdx] = cSlotKindString then
      begin
        V.FStrStack[StepIdx] := '';
        V.FStackKinds[StepIdx] := cSlotKindRaw;
      end;
    end;
    HelperSetSP(Ctx, K);
  end;

  { Release any AnsiString locals owned by this frame }
  if V.FFrames[Ctx^.FrameTop].HasStrings then
  begin
    for K := LocalBase to LocalBase + V.FFrames[Ctx^.FrameTop].LocalCount - 1 do
    begin
      if V.FLocalKinds[K] = cSlotKindString then
      begin
        V.FLocalStrings[K] := '';
        V.FLocalKinds[K] := cSlotKindRaw;
      end;
    end;
    V.FFrames[Ctx^.FrameTop].HasStrings := False;
  end;

  { Restore scratch arena & overflow allocations (matches TXScriptVM opRet!) }
  Ctx^.ScratchTop := V.FFrames[Ctx^.FrameTop].ScratchMark;
  if V.FOverflowCount > V.FFrames[Ctx^.FrameTop].OverflowMark then
    HelperFreeOverflowTo(V, V.FFrames[Ctx^.FrameTop].OverflowMark);
  Result := 0;
end;

{ General host callback helper WITHOUT AnsiString locals (zero fpc_initialize_array overhead!) }
function JITHelper_CallHostGeneralNoStr(Ctx: PJITContext; PC: Int32;
  HostDescPtr: PXScriptHostFuncDesc; BaseArgSP: Int32): Int32;
var
  V: TXScriptVMMirror;
  ParamCount, K, SP: Int32;
  FFISlots: array[0..cScriptFFIMaxSlots - 1] of TFFISlot;
  VarAddrs: array[0..cScriptFFIMaxArgs - 1] of Pointer;
  RawInt, RawFloat64: TFFISlot;
  TmpDbl: Double;
  FA: Single;
  Addr, ObjPtr: Pointer;
  Hdl: TScriptHandle;
  Failed: Boolean;
begin
  V := TXScriptVMMirror(Pointer(Ctx^.VM));
  ParamCount := HostDescPtr^.ParamCount;
  SP := BaseArgSP;

  for K := 0 to ParamCount - 1 do
  begin
    case HostDescPtr^.Params[K] of
      hpkInt32:
        FFISlots[K] := TFFISlot(Int64(Int32(V.FStack[BaseArgSP + K])));
      hpkUInt32:
        FFISlots[K] := TFFISlot(LongWord(V.FStack[BaseArgSP + K] and $FFFFFFFF));
      hpkInt64:
        FFISlots[K] := TFFISlot(V.FStack[BaseArgSP + K]);
      hpkBoolean:
        FFISlots[K] := TFFISlot(Ord(V.FStack[BaseArgSP + K] <> 0));
      hpkPointer:
        FFISlots[K] := TFFISlot(PtrUInt(V.FStack[BaseArgSP + K]));
      hpkSingle:
        FFISlots[K] := TFFISlot(LongWord(V.FStack[BaseArgSP + K] and $FFFFFFFF));
      hpkDouble:
        begin
          TmpDbl := SlotI64ToSingle(V.FStack[BaseArgSP + K]);
          FFISlots[K] := PFFISlot(@TmpDbl)^;
        end;
      hpkVarInt8, hpkVarUInt8, hpkVarInt16, hpkVarUInt16,
      hpkVarInt32, hpkVarUInt32, hpkVarInt64, hpkVarBoolean,
      hpkVarPointer, hpkVarSingle, hpkVarAnsiString:
        begin
          Addr := Pointer(PtrUInt(V.FStack[BaseArgSP + K]));
          VarAddrs[K] := Addr;
          FFISlots[K] := TFFISlot(PtrUInt(Addr));
        end;
      hpkObjHandle:
        begin
          Hdl := TScriptHandle(V.FStack[BaseArgSP + K]);
          ObjPtr := HelperGetHandleTable(V).ResolveHandle(Hdl);
          FFISlots[K] := TFFISlot(PtrUInt(ObjPtr));
        end;
    else
      FFISlots[K] := TFFISlot(V.FStack[BaseArgSP + K]);
    end;
  end;

  RawInt := 0;
  RawFloat64 := 0;
  Failed := False;
  try
    if ParamCount > 0 then
      InvokeWin64HostCallbackRaw(
        HostDescPtr^.Address, @FFISlots[0], ParamCount,
        HostDescPtr^.FloatMask, @RawInt, @RawFloat64
      )
    else
      InvokeWin64HostCallbackRaw(
        HostDescPtr^.Address, nil, 0, 0, @RawInt, @RawFloat64
      );
  except
    on E: Exception do
    begin
      HelperSetHostExcept(Ctx, PC, HostDescPtr, E);
      Failed := True;
    end;
  end;

  if Failed then
  begin
    Result := Ctx^.ErrCode;
    Exit;
  end;

  Inc(Ctx^.HostCalls);

  if HostDescPtr^.HasVarParams then
  begin
    for K := 0 to ParamCount - 1 do
    begin
      if HostDescPtr^.Params[K] in [
        hpkVarInt8, hpkVarUInt8, hpkVarInt16, hpkVarUInt16,
        hpkVarInt32, hpkVarUInt32, hpkVarBoolean, hpkVarPointer, hpkVarSingle
      ] then
        HelperNormalizeVarSlot(Ctx, HostDescPtr^.Params[K], VarAddrs[K]);
    end;
  end;

  if HostDescPtr^.ReturnKind <> frkVoid then
  begin
    if SP >= V.FConfig.MaxOperandStack then
    begin
      Result := HelperSetErr(Ctx, vmErrStackOverflow, PC, 'opCallHost: stack overflow on return');
      Exit;
    end;
    case HostDescPtr^.ReturnKind of
      frkInt8:    V.FStack[SP] := Int64(ShortInt(Byte(RawInt and $FF)));
      frkUInt8:   V.FStack[SP] := Int64(Byte(RawInt and $FF));
      frkInt16:   V.FStack[SP] := Int64(SmallInt(Word(RawInt and $FFFF)));
      frkUInt16:  V.FStack[SP] := Int64(Word(RawInt and $FFFF));
      frkInt32:   V.FStack[SP] := Int64(Int32(LongWord(RawInt and $FFFFFFFF)));
      frkUInt32:  V.FStack[SP] := Int64(LongWord(RawInt and $FFFFFFFF));
      frkInt64:   V.FStack[SP] := Int64(RawInt);
      frkPtrInt:
        if HostDescPtr^.ReturnAsHandle then
          V.FStack[SP] := Int64(HelperGetHandleTable(V).GetOrRegisterHandle(Pointer(PtrUInt(RawInt))))
        else
          V.FStack[SP] := Int64(PtrUInt(RawInt));
      frkBoolean: V.FStack[SP] := Ord(Byte(RawInt and $FF) <> 0);
      frkSingle:  V.FStack[SP] := Int64(LongWord(RawFloat64 and $FFFFFFFF));
      frkDouble:
        begin
          FA := PDouble(@RawFloat64)^;
          V.FStack[SP] := SingleToSlotI64(FA);
        end;
    else
      V.FStack[SP] := 0;
    end;
    HelperSetSP(Ctx, SP + 1);
  end;
  Result := 0;
end;

{ General host callback helper WITH AnsiString params or AnsiString return }
function JITHelper_CallHostGeneralStr(Ctx: PJITContext; PC: Int32;
  HostDescPtr: PXScriptHostFuncDesc; BaseArgSP: Int32): Int32;
var
  V: TXScriptVMMirror;
  ParamCount, K, SP, SlotOff, SIdx: Int32;
  FFISlots: array[0..cScriptFFIMaxSlots - 1] of TFFISlot;
  PinnedStrings: array[0..cScriptFFIMaxArgs - 1] of AnsiString;
  VarAddrs: array[0..cScriptFFIMaxArgs - 1] of Pointer;
  FastRetStr: AnsiString;
  RawInt, RawFloat64: TFFISlot;
  TmpDbl: Double;
  FA: Single;
  Addr, ObjPtr: Pointer;
  Hdl: TScriptHandle;
  HasPinnedStr, Failed: Boolean;
begin
  V := TXScriptVMMirror(Pointer(Ctx^.VM));
  ParamCount := HostDescPtr^.ParamCount;
  SP := BaseArgSP;
  HasPinnedStr := HostDescPtr^.HasStrParams;

  if HostDescPtr^.ReturnKind = frkAnsiString then
  begin
    FastRetStr := '';
    FFISlots[0] := TFFISlot(PtrUInt(@FastRetStr));
    SlotOff := 1;
  end
  else
    SlotOff := 0;

  for K := 0 to ParamCount - 1 do
  begin
    SIdx := SlotOff + K;
    case HostDescPtr^.Params[K] of
      hpkInt32:
        FFISlots[SIdx] := TFFISlot(Int64(Int32(V.FStack[BaseArgSP + K])));
      hpkUInt32:
        FFISlots[SIdx] := TFFISlot(LongWord(V.FStack[BaseArgSP + K] and $FFFFFFFF));
      hpkInt64:
        FFISlots[SIdx] := TFFISlot(V.FStack[BaseArgSP + K]);
      hpkBoolean:
        FFISlots[SIdx] := TFFISlot(Ord(V.FStack[BaseArgSP + K] <> 0));
      hpkPointer:
        FFISlots[SIdx] := TFFISlot(PtrUInt(V.FStack[BaseArgSP + K]));
      hpkSingle:
        FFISlots[SIdx] := TFFISlot(LongWord(V.FStack[BaseArgSP + K] and $FFFFFFFF));
      hpkDouble:
        begin
          TmpDbl := SlotI64ToSingle(V.FStack[BaseArgSP + K]);
          FFISlots[SIdx] := PFFISlot(@TmpDbl)^;
        end;
      hpkAnsiString:
        begin
          PinnedStrings[K] := V.FStrStack[BaseArgSP + K];
          FFISlots[SIdx] := TFFISlot(PtrUInt(Pointer(PinnedStrings[K])));
          V.FStrStack[BaseArgSP + K] := '';
          V.FStackKinds[BaseArgSP + K] := cSlotKindRaw;
        end;
      hpkVarInt8, hpkVarUInt8, hpkVarInt16, hpkVarUInt16,
      hpkVarInt32, hpkVarUInt32, hpkVarInt64, hpkVarBoolean,
      hpkVarPointer, hpkVarSingle, hpkVarAnsiString:
        begin
          Addr := Pointer(PtrUInt(V.FStack[BaseArgSP + K]));
          VarAddrs[K] := Addr;
          FFISlots[SIdx] := TFFISlot(PtrUInt(Addr));
        end;
      hpkObjHandle:
        begin
          Hdl := TScriptHandle(V.FStack[BaseArgSP + K]);
          ObjPtr := HelperGetHandleTable(V).ResolveHandle(Hdl);
          FFISlots[SIdx] := TFFISlot(PtrUInt(ObjPtr));
        end;
    else
      FFISlots[SIdx] := TFFISlot(V.FStack[BaseArgSP + K]);
    end;
  end;

  RawInt := 0;
  RawFloat64 := 0;
  Failed := False;
  try
    try
      if SlotOff + ParamCount > 0 then
        InvokeWin64HostCallbackRaw(
          HostDescPtr^.Address, @FFISlots[0], SlotOff + ParamCount,
          HostDescPtr^.FloatMask, @RawInt, @RawFloat64
        )
      else
        InvokeWin64HostCallbackRaw(
          HostDescPtr^.Address, nil, 0, 0, @RawInt, @RawFloat64
        );
    except
      on E: Exception do
      begin
        HelperSetHostExcept(Ctx, PC, HostDescPtr, E);
        Failed := True;
      end;
    end;
  finally
    if HasPinnedStr then
    begin
      for K := 0 to ParamCount - 1 do
        if HostDescPtr^.Params[K] = hpkAnsiString then
          PinnedStrings[K] := '';
    end;
  end;

  if Failed then
  begin
    Result := Ctx^.ErrCode;
    Exit;
  end;

  Inc(Ctx^.HostCalls);

  if HostDescPtr^.HasVarParams then
  begin
    for K := 0 to ParamCount - 1 do
    begin
      if HostDescPtr^.Params[K] in [
        hpkVarInt8, hpkVarUInt8, hpkVarInt16, hpkVarUInt16,
        hpkVarInt32, hpkVarUInt32, hpkVarBoolean, hpkVarPointer, hpkVarSingle
      ] then
        HelperNormalizeVarSlot(Ctx, HostDescPtr^.Params[K], VarAddrs[K]);
    end;
  end;

  if HostDescPtr^.ReturnKind <> frkVoid then
  begin
    if SP >= V.FConfig.MaxOperandStack then
    begin
      Result := HelperSetErr(Ctx, vmErrStackOverflow, PC, 'opCallHost: stack overflow on return');
      Exit;
    end;
    case HostDescPtr^.ReturnKind of
      frkInt8:    V.FStack[SP] := Int64(ShortInt(Byte(RawInt and $FF)));
      frkUInt8:   V.FStack[SP] := Int64(Byte(RawInt and $FF));
      frkInt16:   V.FStack[SP] := Int64(SmallInt(Word(RawInt and $FFFF)));
      frkUInt16:  V.FStack[SP] := Int64(Word(RawInt and $FFFF));
      frkInt32:   V.FStack[SP] := Int64(Int32(LongWord(RawInt and $FFFFFFFF)));
      frkUInt32:  V.FStack[SP] := Int64(LongWord(RawInt and $FFFFFFFF));
      frkInt64:   V.FStack[SP] := Int64(RawInt);
      frkPtrInt:
        if HostDescPtr^.ReturnAsHandle then
          V.FStack[SP] := Int64(HelperGetHandleTable(V).GetOrRegisterHandle(Pointer(PtrUInt(RawInt))))
        else
          V.FStack[SP] := Int64(PtrUInt(RawInt));
      frkBoolean: V.FStack[SP] := Ord(Byte(RawInt and $FF) <> 0);
      frkSingle:  V.FStack[SP] := Int64(LongWord(RawFloat64 and $FFFFFFFF));
      frkDouble:
        begin
          FA := PDouble(@RawFloat64)^;
          V.FStack[SP] := SingleToSlotI64(FA);
        end;
      frkAnsiString:
        begin
          V.FStrStack[SP] := FastRetStr;
          V.FStackKinds[SP] := cSlotKindString;
          V.FStack[SP] := 0;
          Ctx^.TouchedStrings := 1;
          FastRetStr := '';
        end;
    else
      V.FStack[SP] := 0;
    end;
    HelperSetSP(Ctx, SP + 1);
  end;
  Result := 0;
end;

const
  hfkNone          = Byte(0);
  hfkRetF_0        = Byte(1);  { () -> Single: RandomExt, Random }
  hfkRetF_F1       = Byte(2);  { (Single) -> Single: Exp, Sin, Cos, Ln, Tan }
  hfkRetF_I2       = Byte(3);  { (Int, Int) -> Single: GetHeightData }
  hfkVoid_I2F1     = Byte(4);  { (Int, Int, Single) -> Void: SetHeightData }
  hfkRetI_F2I1     = Byte(5);  { (Single, Single, Int/Bool) -> Int: GetMapCollisionTag }
  hfkRetI_F2I2     = Byte(6);  { (Single, Single, Int, Bool) -> Int: GetMapCollisionTagInRadius }
  hfkVoid_F2I1F1I1 = Byte(7);  { (Single, Single, Int, Single, Bool) -> Void: MapDrawCollision }
  hfkVoid_I3F4     = Byte(8);  { (Int, Int, Int, 4xSingle) -> Void: SetBitmapPixel }
  hfkVoid_I3VarF4  = Byte(9);  { (Int, Int, Int, 4xVarSingle) -> Void: GetBitmapPixel }
  hfkVoid_VarF3    = Byte(10); { (3xVarSingle) -> Void: VectorNormalize }
  hfkRetF_F2       = Byte(11); { (Single, Single) -> Single: Pow }
  hfkRetF_F6       = Byte(12); { (6xSingle) -> Single: VectorAngle, VectorDot }
  hfkRetI_F1       = Byte(13); { (Single) -> Int/Bool }
  hfkRetF_I1       = Byte(14); { (Int) -> Single: GetGameObjectScaleXByHandle }
  hfkVoid_I1F3     = Byte(15); { (Int, 3xSingle) -> Void: SetGameObjectScale/Pos }

function IsFastIntScalarParam(K: TXScriptHostParamKind): Boolean; inline;
begin
  Result := K in [hpkInt32, hpkUInt32, hpkInt64, hpkBoolean, hpkPointer];
end;

function IsFastIntReturnKind(RK: TFFIReturnKind; RetAsHandle: Boolean): Boolean; inline;
begin
  Result := (RK in [frkInt8, frkUInt8, frkInt16, frkUInt16, frkInt32, frkUInt32, frkInt64, frkBoolean]) or
    ((RK = frkPtrInt) and (not RetAsHandle));
end;

function ClassifyHostFastKind(const D: TXScriptHostFuncDesc): Byte;
begin
  Result := hfkNone;
  if (D.FastScalarCall <> 0) or D.HasStrParams or (D.ReturnKind = frkAnsiString) then
    Exit;
  if D.ReturnKind = frkSingle then
  begin
    if D.HasVarParams then Exit;
    case D.ParamCount of
      0: Result := hfkRetF_0;
      1:
        if D.Params[0] = hpkSingle then Result := hfkRetF_F1
        else if IsFastIntScalarParam(D.Params[0]) then Result := hfkRetF_I1;
      2:
        if (D.Params[0] = hpkSingle) and (D.Params[1] = hpkSingle) then
          Result := hfkRetF_F2
        else if IsFastIntScalarParam(D.Params[0]) and IsFastIntScalarParam(D.Params[1]) then
          Result := hfkRetF_I2;
      6:
        if (D.Params[0] = hpkSingle) and (D.Params[1] = hpkSingle) and (D.Params[2] = hpkSingle) and
           (D.Params[3] = hpkSingle) and (D.Params[4] = hpkSingle) and (D.Params[5] = hpkSingle) then
          Result := hfkRetF_F6;
    end;
    Exit;
  end;
  if D.ReturnKind = frkVoid then
  begin
    case D.ParamCount of
      3:
        if (not D.HasVarParams) and IsFastIntScalarParam(D.Params[0]) and
           IsFastIntScalarParam(D.Params[1]) and (D.Params[2] = hpkSingle) then
          Result := hfkVoid_I2F1
        else if (D.Params[0] = hpkVarSingle) and (D.Params[1] = hpkVarSingle) and (D.Params[2] = hpkVarSingle) then
          Result := hfkVoid_VarF3;
      4:
        if (not D.HasVarParams) and IsFastIntScalarParam(D.Params[0]) and
           (D.Params[1] = hpkSingle) and (D.Params[2] = hpkSingle) and (D.Params[3] = hpkSingle) then
          Result := hfkVoid_I1F3;
      5:
        if (not D.HasVarParams) and (D.Params[0] = hpkSingle) and (D.Params[1] = hpkSingle) and
           IsFastIntScalarParam(D.Params[2]) and (D.Params[3] = hpkSingle) and IsFastIntScalarParam(D.Params[4]) then
          Result := hfkVoid_F2I1F1I1;
      7:
        if IsFastIntScalarParam(D.Params[0]) and IsFastIntScalarParam(D.Params[1]) and IsFastIntScalarParam(D.Params[2]) then
        begin
          if (not D.HasVarParams) and (D.Params[3] = hpkSingle) and (D.Params[4] = hpkSingle) and
             (D.Params[5] = hpkSingle) and (D.Params[6] = hpkSingle) then
            Result := hfkVoid_I3F4
          else if (D.Params[3] = hpkVarSingle) and (D.Params[4] = hpkVarSingle) and
                  (D.Params[5] = hpkVarSingle) and (D.Params[6] = hpkVarSingle) then
            Result := hfkVoid_I3VarF4;
        end;
    end;
    Exit;
  end;
  if (not D.HasVarParams) and IsFastIntReturnKind(D.ReturnKind, D.ReturnAsHandle) then
  begin
    case D.ParamCount of
      1:
        if D.Params[0] = hpkSingle then
          Result := hfkRetI_F1;
      3:
        if (D.Params[0] = hpkSingle) and (D.Params[1] = hpkSingle) and IsFastIntScalarParam(D.Params[2]) then
          Result := hfkRetI_F2I1;
      4:
        if (D.Params[0] = hpkSingle) and (D.Params[1] = hpkSingle) and
           IsFastIntScalarParam(D.Params[2]) and IsFastIntScalarParam(D.Params[3]) then
          Result := hfkRetI_F2I2;
    end;
  end;
end;

{ Hot-path host call helper: ZERO managed locals! Dispatches 0..4 scalar/ptr
  and hot float/mixed Win64 ABI callbacks directly via typed stdcall pointers
  (bypasses InvokeWin64HostCallbackRaw FFI trampoline completely). }
function JITHelper_CallHostImpl(Ctx: PJITContext; PC, HostIdx: Int32): Int32; stdcall;
var
  V: TXScriptVMMirror;
  M: TXScriptModuleMirror;
  HostDescPtr: PXScriptHostFuncDesc;
  SP, ParamCount, BaseArgSP, ModIdx: Int32;
  Addr, P0, P1, P2, P3: Pointer;
  BMask, FKind: Byte;
  A0, A1, A2, A3, RawRet: TJITHostScalarWord;
  F0, F1, F2, F3, F4, F5, RetF: Single;
begin
  Inc(Ctx^.JIT.FStats.HelperCalls);
  V := TXScriptVMMirror(Pointer(Ctx^.VM));
  M := TXScriptModuleMirror(Pointer(Ctx^.ActiveModule));

  if LongWord(HostIdx) >= LongWord(Length(M.FHostFuncs)) then
  begin
    Result := HelperSetErrFmt(Ctx, vmErrInvalidHostFunc, PC,
      'opCallHost: invalid HostFuncId %d', [HostIdx]);
    Exit;
  end;

  HostDescPtr := @M.FHostFuncs[HostIdx];
  SP := HelperGetSP(Ctx);
  ParamCount := HostDescPtr^.ParamCount;
  if SP < ParamCount then
  begin
    Result := HelperSetErrFmt(Ctx, vmErrStackUnderflow, PC,
      'opCallHost(%s): stack underflow (need %d args)',
      [HostDescPtr^.Name, ParamCount]);
    Exit;
  end;

  BaseArgSP := SP - ParamCount;
  HelperSetSP(Ctx, BaseArgSP);

  if HostDescPtr^.FastScalarCall <> 0 then
  begin
    Addr := HostDescPtr^.Address;
    BMask := HostDescPtr^.BoolArgMask;
    RawRet := 0;
    try
      if HostDescPtr^.ReturnKind = frkVoid then
      begin
        case ParamCount of
          0: TJITHostFastProc0(Addr)();
          1:
            begin
              A0 := V.FStack[BaseArgSP];
              if BMask <> 0 then A0 := Ord(A0 <> 0);
              TJITHostFastProc1(Addr)(A0);
            end;
          2:
            begin
              A0 := V.FStack[BaseArgSP];
              A1 := V.FStack[BaseArgSP + 1];
              if BMask <> 0 then
              begin
                if (BMask and 1) <> 0 then A0 := Ord(A0 <> 0);
                if (BMask and 2) <> 0 then A1 := Ord(A1 <> 0);
              end;
              TJITHostFastProc2(Addr)(A0, A1);
            end;
          3:
            begin
              A0 := V.FStack[BaseArgSP];
              A1 := V.FStack[BaseArgSP + 1];
              A2 := V.FStack[BaseArgSP + 2];
              if BMask <> 0 then
              begin
                if (BMask and 1) <> 0 then A0 := Ord(A0 <> 0);
                if (BMask and 2) <> 0 then A1 := Ord(A1 <> 0);
                if (BMask and 4) <> 0 then A2 := Ord(A2 <> 0);
              end;
              TJITHostFastProc3(Addr)(A0, A1, A2);
            end;
          4:
            begin
              A0 := V.FStack[BaseArgSP];
              A1 := V.FStack[BaseArgSP + 1];
              A2 := V.FStack[BaseArgSP + 2];
              A3 := V.FStack[BaseArgSP + 3];
              if BMask <> 0 then
              begin
                if (BMask and 1) <> 0 then A0 := Ord(A0 <> 0);
                if (BMask and 2) <> 0 then A1 := Ord(A1 <> 0);
                if (BMask and 4) <> 0 then A2 := Ord(A2 <> 0);
                if (BMask and 8) <> 0 then A3 := Ord(A3 <> 0);
              end;
              TJITHostFastProc4(Addr)(A0, A1, A2, A3);
            end;
        end;
        Inc(Ctx^.HostCalls);
        Result := 0;
        Exit;
      end
      else
      begin
        case ParamCount of
          0: RawRet := TJITHostFastFunc0(Addr)();
          1:
            begin
              A0 := V.FStack[BaseArgSP];
              if BMask <> 0 then A0 := Ord(A0 <> 0);
              RawRet := TJITHostFastFunc1(Addr)(A0);
            end;
          2:
            begin
              A0 := V.FStack[BaseArgSP];
              A1 := V.FStack[BaseArgSP + 1];
              if BMask <> 0 then
              begin
                if (BMask and 1) <> 0 then A0 := Ord(A0 <> 0);
                if (BMask and 2) <> 0 then A1 := Ord(A1 <> 0);
              end;
              RawRet := TJITHostFastFunc2(Addr)(A0, A1);
            end;
          3:
            begin
              A0 := V.FStack[BaseArgSP];
              A1 := V.FStack[BaseArgSP + 1];
              A2 := V.FStack[BaseArgSP + 2];
              if BMask <> 0 then
              begin
                if (BMask and 1) <> 0 then A0 := Ord(A0 <> 0);
                if (BMask and 2) <> 0 then A1 := Ord(A1 <> 0);
                if (BMask and 4) <> 0 then A2 := Ord(A2 <> 0);
              end;
              RawRet := TJITHostFastFunc3(Addr)(A0, A1, A2);
            end;
          4:
            begin
              A0 := V.FStack[BaseArgSP];
              A1 := V.FStack[BaseArgSP + 1];
              A2 := V.FStack[BaseArgSP + 2];
              A3 := V.FStack[BaseArgSP + 3];
              if BMask <> 0 then
              begin
                if (BMask and 1) <> 0 then A0 := Ord(A0 <> 0);
                if (BMask and 2) <> 0 then A1 := Ord(A1 <> 0);
                if (BMask and 4) <> 0 then A2 := Ord(A2 <> 0);
                if (BMask and 8) <> 0 then A3 := Ord(A3 <> 0);
              end;
              RawRet := TJITHostFastFunc4(Addr)(A0, A1, A2, A3);
            end;
        end;
      end;
    except
      on E: Exception do
      begin
        Result := HelperSetHostExcept(Ctx, PC, HostDescPtr, E);
        Exit;
      end;
    end;

    Inc(Ctx^.HostCalls);
    if BaseArgSP >= V.FConfig.MaxOperandStack then
    begin
      Result := HelperSetErr(Ctx, vmErrStackOverflow, PC, 'opCallHost: stack overflow on return');
      Exit;
    end;
    case HostDescPtr^.ReturnKind of
      frkInt32:   V.FStack[BaseArgSP] := Int64(Int32(LongWord(RawRet and $FFFFFFFF)));
      frkUInt32:  V.FStack[BaseArgSP] := Int64(LongWord(RawRet and $FFFFFFFF));
      frkBoolean: V.FStack[BaseArgSP] := Ord(Byte(RawRet and $FF) <> 0);
      frkPtrInt:
        if HostDescPtr^.ReturnAsHandle then
          V.FStack[BaseArgSP] := Int64(HelperGetHandleTable(V).GetOrRegisterHandle(Pointer(PtrUInt(RawRet))))
        else
          V.FStack[BaseArgSP] := Int64(PtrUInt(RawRet));
      frkInt8:    V.FStack[BaseArgSP] := Int64(ShortInt(Byte(RawRet and $FF)));
      frkUInt8:   V.FStack[BaseArgSP] := Int64(Byte(RawRet and $FF));
      frkInt16:   V.FStack[BaseArgSP] := Int64(SmallInt(Word(RawRet and $FFFF)));
      frkUInt16:  V.FStack[BaseArgSP] := Int64(Word(RawRet and $FFFF));
      frkInt64:   V.FStack[BaseArgSP] := Int64(RawRet);
    else
      V.FStack[BaseArgSP] := Int64(RawRet);
    end;
    HelperSetSP(Ctx, BaseArgSP + 1);
    Result := 0;
    Exit;
  end;

  { Fast zero-FFI typed dispatch for hot float/mixed/varSingle host signatures }
  FKind := hfkNone;
  ModIdx := Ctx^.ActiveModIdx;
  if (LongWord(ModIdx) < LongWord(Ctx^.JIT.FModuleCount)) and
     (LongWord(HostIdx) < LongWord(Length(Ctx^.JIT.FModules[ModIdx].HostFastKind))) then
    FKind := Ctx^.JIT.FModules[ModIdx].HostFastKind[HostIdx];

  if FKind <> hfkNone then
  begin
    Addr := HostDescPtr^.Address;
    BMask := HostDescPtr^.BoolArgMask;
    RawRet := 0;
    RetF := 0;
    P0 := nil; P1 := nil; P2 := nil; P3 := nil;
    try
      case FKind of
        hfkRetF_0:
          RetF := TJITHostFastFuncF0(Addr)();
        hfkRetF_F1:
          begin
            F0 := PSingleJIT(@V.FStack[BaseArgSP])^;
            RetF := TJITHostFastFuncF_F1(Addr)(F0);
          end;
        hfkRetF_I2:
          begin
            A0 := V.FStack[BaseArgSP];
            A1 := V.FStack[BaseArgSP + 1];
            if BMask <> 0 then
            begin
              if (BMask and 1) <> 0 then A0 := Ord(A0 <> 0);
              if (BMask and 2) <> 0 then A1 := Ord(A1 <> 0);
            end;
            RetF := TJITHostFastFuncF_I2(Addr)(A0, A1);
          end;
        hfkVoid_I2F1:
          begin
            A0 := V.FStack[BaseArgSP];
            A1 := V.FStack[BaseArgSP + 1];
            if BMask <> 0 then
            begin
              if (BMask and 1) <> 0 then A0 := Ord(A0 <> 0);
              if (BMask and 2) <> 0 then A1 := Ord(A1 <> 0);
            end;
            F0 := PSingleJIT(@V.FStack[BaseArgSP + 2])^;
            TJITHostFastProc_I2F1(Addr)(A0, A1, F0);
          end;
        hfkRetI_F2I1:
          begin
            F0 := PSingleJIT(@V.FStack[BaseArgSP])^;
            F1 := PSingleJIT(@V.FStack[BaseArgSP + 1])^;
            A2 := V.FStack[BaseArgSP + 2];
            if (BMask and 4) <> 0 then A2 := Ord(A2 <> 0);
            RawRet := TJITHostFastFuncI_F2I1(Addr)(F0, F1, A2);
          end;
        hfkRetI_F2I2:
          begin
            F0 := PSingleJIT(@V.FStack[BaseArgSP])^;
            F1 := PSingleJIT(@V.FStack[BaseArgSP + 1])^;
            A2 := V.FStack[BaseArgSP + 2];
            A3 := V.FStack[BaseArgSP + 3];
            if BMask <> 0 then
            begin
              if (BMask and 4) <> 0 then A2 := Ord(A2 <> 0);
              if (BMask and 8) <> 0 then A3 := Ord(A3 <> 0);
            end;
            RawRet := TJITHostFastFuncI_F2I2(Addr)(F0, F1, A2, A3);
          end;
        hfkVoid_F2I1F1I1:
          begin
            F0 := PSingleJIT(@V.FStack[BaseArgSP])^;
            F1 := PSingleJIT(@V.FStack[BaseArgSP + 1])^;
            A2 := V.FStack[BaseArgSP + 2];
            F2 := PSingleJIT(@V.FStack[BaseArgSP + 3])^;
            A3 := V.FStack[BaseArgSP + 4];
            if BMask <> 0 then
            begin
              if (BMask and 4) <> 0 then A2 := Ord(A2 <> 0);
              if (BMask and 16) <> 0 then A3 := Ord(A3 <> 0);
            end;
            TJITHostFastProc_F2I1F1I1(Addr)(F0, F1, A2, F2, A3);
          end;
        hfkVoid_I3F4:
          begin
            A0 := V.FStack[BaseArgSP];
            A1 := V.FStack[BaseArgSP + 1];
            A2 := V.FStack[BaseArgSP + 2];
            if BMask <> 0 then
            begin
              if (BMask and 1) <> 0 then A0 := Ord(A0 <> 0);
              if (BMask and 2) <> 0 then A1 := Ord(A1 <> 0);
              if (BMask and 4) <> 0 then A2 := Ord(A2 <> 0);
            end;
            F0 := PSingleJIT(@V.FStack[BaseArgSP + 3])^;
            F1 := PSingleJIT(@V.FStack[BaseArgSP + 4])^;
            F2 := PSingleJIT(@V.FStack[BaseArgSP + 5])^;
            F3 := PSingleJIT(@V.FStack[BaseArgSP + 6])^;
            TJITHostFastProc_I3F4(Addr)(A0, A1, A2, F0, F1, F2, F3);
          end;
        hfkVoid_I3VarF4:
          begin
            A0 := V.FStack[BaseArgSP];
            A1 := V.FStack[BaseArgSP + 1];
            A2 := V.FStack[BaseArgSP + 2];
            if BMask <> 0 then
            begin
              if (BMask and 1) <> 0 then A0 := Ord(A0 <> 0);
              if (BMask and 2) <> 0 then A1 := Ord(A1 <> 0);
              if (BMask and 4) <> 0 then A2 := Ord(A2 <> 0);
            end;
            P0 := Pointer(PtrUInt(V.FStack[BaseArgSP + 3]));
            P1 := Pointer(PtrUInt(V.FStack[BaseArgSP + 4]));
            P2 := Pointer(PtrUInt(V.FStack[BaseArgSP + 5]));
            P3 := Pointer(PtrUInt(V.FStack[BaseArgSP + 6]));
            TJITHostFastProc_I3VarF4(Addr)(A0, A1, A2, P0, P1, P2, P3);
          end;
        hfkVoid_VarF3:
          begin
            P0 := Pointer(PtrUInt(V.FStack[BaseArgSP]));
            P1 := Pointer(PtrUInt(V.FStack[BaseArgSP + 1]));
            P2 := Pointer(PtrUInt(V.FStack[BaseArgSP + 2]));
            TJITHostFastProc_VarF3(Addr)(P0, P1, P2);
          end;
        hfkRetF_F2:
          begin
            F0 := PSingleJIT(@V.FStack[BaseArgSP])^;
            F1 := PSingleJIT(@V.FStack[BaseArgSP + 1])^;
            RetF := TJITHostFastFuncF_F2(Addr)(F0, F1);
          end;
        hfkRetF_F6:
          begin
            F0 := PSingleJIT(@V.FStack[BaseArgSP])^;
            F1 := PSingleJIT(@V.FStack[BaseArgSP + 1])^;
            F2 := PSingleJIT(@V.FStack[BaseArgSP + 2])^;
            F3 := PSingleJIT(@V.FStack[BaseArgSP + 3])^;
            F4 := PSingleJIT(@V.FStack[BaseArgSP + 4])^;
            F5 := PSingleJIT(@V.FStack[BaseArgSP + 5])^;
            RetF := TJITHostFastFuncF_F6(Addr)(F0, F1, F2, F3, F4, F5);
          end;
        hfkRetI_F1:
          begin
            F0 := PSingleJIT(@V.FStack[BaseArgSP])^;
            RawRet := TJITHostFastFuncI_F1(Addr)(F0);
          end;
        hfkRetF_I1:
          begin
            A0 := V.FStack[BaseArgSP];
            if (BMask and 1) <> 0 then A0 := Ord(A0 <> 0);
            RetF := TJITHostFastFuncF_I1(Addr)(A0);
          end;
        hfkVoid_I1F3:
          begin
            A0 := V.FStack[BaseArgSP];
            if (BMask and 1) <> 0 then A0 := Ord(A0 <> 0);
            F0 := PSingleJIT(@V.FStack[BaseArgSP + 1])^;
            F1 := PSingleJIT(@V.FStack[BaseArgSP + 2])^;
            F2 := PSingleJIT(@V.FStack[BaseArgSP + 3])^;
            TJITHostFastProc_I1F3(Addr)(A0, F0, F1, F2);
          end;
      end;
    except
      on E: Exception do
      begin
        Result := HelperSetHostExcept(Ctx, PC, HostDescPtr, E);
        Exit;
      end;
    end;

    Inc(Ctx^.HostCalls);
    if FKind = hfkVoid_I3VarF4 then
    begin
      HelperNormalizeVarSlot(Ctx, hpkVarSingle, P0);
      HelperNormalizeVarSlot(Ctx, hpkVarSingle, P1);
      HelperNormalizeVarSlot(Ctx, hpkVarSingle, P2);
      HelperNormalizeVarSlot(Ctx, hpkVarSingle, P3);
      Result := 0;
      Exit;
    end;
    if FKind = hfkVoid_VarF3 then
    begin
      HelperNormalizeVarSlot(Ctx, hpkVarSingle, P0);
      HelperNormalizeVarSlot(Ctx, hpkVarSingle, P1);
      HelperNormalizeVarSlot(Ctx, hpkVarSingle, P2);
      Result := 0;
      Exit;
    end;
    if HostDescPtr^.ReturnKind = frkVoid then
    begin
      Result := 0;
      Exit;
    end;
    if BaseArgSP >= V.FConfig.MaxOperandStack then
    begin
      Result := HelperSetErr(Ctx, vmErrStackOverflow, PC, 'opCallHost: stack overflow on return');
      Exit;
    end;
    if HostDescPtr^.ReturnKind = frkSingle then
      V.FStack[BaseArgSP] := Int64(PUInt32JIT(@RetF)^)
    else
      case HostDescPtr^.ReturnKind of
        frkInt32:   V.FStack[BaseArgSP] := Int64(Int32(LongWord(RawRet and $FFFFFFFF)));
        frkUInt32:  V.FStack[BaseArgSP] := Int64(LongWord(RawRet and $FFFFFFFF));
        frkBoolean: V.FStack[BaseArgSP] := Ord(Byte(RawRet and $FF) <> 0);
        frkPtrInt:  V.FStack[BaseArgSP] := Int64(PtrUInt(RawRet));
        frkInt8:    V.FStack[BaseArgSP] := Int64(ShortInt(Byte(RawRet and $FF)));
        frkUInt8:   V.FStack[BaseArgSP] := Int64(Byte(RawRet and $FF));
        frkInt16:   V.FStack[BaseArgSP] := Int64(SmallInt(Word(RawRet and $FFFF)));
        frkUInt16:  V.FStack[BaseArgSP] := Int64(Word(RawRet and $FFFF));
        frkInt64:   V.FStack[BaseArgSP] := Int64(RawRet);
      else
        V.FStack[BaseArgSP] := Int64(RawRet);
      end;
    HelperSetSP(Ctx, BaseArgSP + 1);
    Result := 0;
    Exit;
  end;

  if HostDescPtr^.HasStrParams or (HostDescPtr^.ReturnKind = frkAnsiString) then
    Result := JITHelper_CallHostGeneralStr(Ctx, PC, HostDescPtr, BaseArgSP)
  else
    Result := JITHelper_CallHostGeneralNoStr(Ctx, PC, HostDescPtr, BaseArgSP);
end;

function JITHelper_CallHost(Ctx: PJITContext; PC, HostIdx: Int32): Int32; stdcall;
var
  T0, T1: Int64;
  M: TXScriptModuleMirror;
  HostDescPtr: PXScriptHostFuncDesc;
begin
  if not gScriptPerfCaptureActive then
  begin
    Result := JITHelper_CallHostImpl(Ctx, PC, HostIdx);
    Exit;
  end;
  T0 := ScriptPerfNowTicks;
  Result := JITHelper_CallHostImpl(Ctx, PC, HostIdx);
  T1 := ScriptPerfNowTicks;
  M := TXScriptModuleMirror(Pointer(Ctx^.ActiveModule));
  if (M <> nil) and (LongWord(HostIdx) < LongWord(Length(M.FHostFuncs))) then
  begin
    HostDescPtr := @M.FHostFuncs[HostIdx];
    ScriptPerfRecordSlowJitHelper(HostDescPtr^.Address, HostDescPtr^.Name, False, T1 - T0);
  end;
end;

function JITHelper_CallScriptSlow(Ctx: PJITContext; PC, CalleeId, ArgCount, SubOp: Int32): Int32; stdcall;
var
  V: TXScriptVMMirror;
  M: TXScriptModuleMirror;
  FuncDescPtr: PXScriptFuncDesc;
  SP, BaseArgSP, DepthDiff, TargetFrame, StepIdx, K, SlotIdx: Int32;
  OldLocalBase, OldLocalTop, OldFrameTop, OldFuncId, ModIdx: Int32;
  OldLocalsPtr, OldStackBasePtr: PInt64;
  OldLocalKindsPtr: PByte;
  EntryPtr: Pointer;
  CallFn: TJITEntryFunc;
  RetCode: Int64;
  HasStrArg: Boolean;
begin
  Inc(Ctx^.JIT.FStats.HelperCalls);
  V := TXScriptVMMirror(Pointer(Ctx^.VM));
  M := TXScriptModuleMirror(Pointer(Ctx^.ActiveModule));

  if LongWord(CalleeId) >= LongWord(Length(M.FFunctions)) then
  begin
    Result := HelperSetErrFmt(Ctx, vmErrInvalidFunction, PC,
      'opCallScript: invalid callee FuncId %d', [CalleeId]);
    Exit;
  end;

  if Ctx^.FrameTop + 1 >= Ctx^.MaxFrames then
  begin
    Result := HelperSetErrFmt(Ctx, vmErrCallStackOverflow, PC,
      'Call stack overflow (MaxCallDepth=%d)', [Ctx^.MaxFrames]);
    Exit;
  end;

  SP := HelperGetSP(Ctx);
  if SP < ArgCount then
  begin
    Result := HelperSetErr(Ctx, vmErrStackUnderflow, PC,
      'opCallScript: insufficient arguments on stack');
    Exit;
  end;

  FuncDescPtr := @M.FFunctions[CalleeId];
  if Ctx^.LocalTop + FuncDescPtr^.LocalCount > Ctx^.MaxLocals then
  begin
    Result := HelperSetErr(Ctx, vmErrLocalOverflow, PC,
      'opCallScript: local frame arena overflow');
    Exit;
  end;

  { O(1) direct CEntry table lookup (NEVER calls CompileFunction if already compiled!) }
  ModIdx := Ctx^.ActiveModIdx;
  if Ctx^.ModuleCEntries <> nil then
    EntryPtr := PPointer(PtrUInt(Ctx^.ModuleCEntries) + PtrUInt(CalleeId) * SizeOf(Pointer))^
  else
    EntryPtr := nil;
  if EntryPtr = nil then
  begin
    EntryPtr := Ctx^.JIT.CompileFunctionByModIdx(ModIdx, CalleeId);
    if EntryPtr = nil then
    begin
      Result := HelperSetErrFmt(Ctx, vmErrInvalidFunction, PC,
        'opCallScript: failed to JIT-compile FuncId %d', [CalleeId]);
      Exit;
    end;
  end;

  { Display chain calculation (exact parity with TXScriptVM.RunLoop) }
  DepthDiff := SubOp shr 1;
  if DepthDiff = 0 then
    TargetFrame := Ctx^.FrameTop
  else
  begin
    TargetFrame := Ctx^.FrameTop;
    StepIdx := DepthDiff - 1;
    while (StepIdx > 0) and (TargetFrame >= 0) do
    begin
      TargetFrame := V.FFrames[TargetFrame].DisplayFrame;
      Dec(StepIdx);
    end;
  end;

  BaseArgSP := SP - ArgCount;
  OldFrameTop := Ctx^.FrameTop;
  OldLocalTop := Ctx^.LocalTop;
  OldLocalBase := HelperGetLocalBase(Ctx);
  OldLocalsPtr := Ctx^.CurLocalsPtr;
  OldLocalKindsPtr := Ctx^.CurLocalKindsPtr;
  OldStackBasePtr := Ctx^.CurStackBasePtr;
  OldFuncId := Ctx^.ActiveFuncId;

  { Keep caller frame's LocalBase synced for nested display resolution }
  V.FFrames[OldFrameTop].LocalBase := OldLocalBase;

  Inc(Ctx^.FrameTop);
  if Ctx^.FrameTop + 1 > Ctx^.PeakFrameTop then
    Ctx^.PeakFrameTop := Ctx^.FrameTop + 1;

  V.FFrames[Ctx^.FrameTop].Module := Ctx^.ActiveModule;
  V.FFrames[Ctx^.FrameTop].FuncId := CalleeId;
  V.FFrames[Ctx^.FrameTop].ReturnPC := PC + 1;
  V.FFrames[Ctx^.FrameTop].LocalBase := OldLocalTop;
  V.FFrames[Ctx^.FrameTop].LocalCount := FuncDescPtr^.LocalCount;
  V.FFrames[Ctx^.FrameTop].StackBase := BaseArgSP;
  V.FFrames[Ctx^.FrameTop].DisplayFrame := TargetFrame;
  V.FFrames[Ctx^.FrameTop].ScratchMark := Ctx^.ScratchTop;
  V.FFrames[Ctx^.FrameTop].OverflowMark := V.FOverflowCount;
  V.FFrames[Ctx^.FrameTop].HasReturnVal := (SubOp and 1) <> 0;
  V.FFrames[Ctx^.FrameTop].HasStrings := False;

  { Transfer arguments into callee local slots 0..ArgCount-1 }
  HasStrArg := False;
  for K := 0 to ArgCount - 1 do
  begin
    SlotIdx := OldLocalTop + K;
    if V.FStackKinds[BaseArgSP + K] = cSlotKindString then
    begin
      V.FLocalStrings[SlotIdx] := V.FStrStack[BaseArgSP + K];
      V.FLocalKinds[SlotIdx] := cSlotKindString;
      V.FFrames[Ctx^.FrameTop].HasStrings := True;
      Ctx^.TouchedStrings := 1;
      HasStrArg := True;
      V.FStrStack[BaseArgSP + K] := '';
      V.FStackKinds[BaseArgSP + K] := cSlotKindRaw;
      V.FLocals[SlotIdx] := 0;
    end
    else
    begin
      V.FLocals[SlotIdx] := V.FStack[BaseArgSP + K];
      V.FLocalKinds[SlotIdx] := cSlotKindRaw;
    end;
  end;

  { Runtime safety guard: if a string arg is passed to a pure-numeric callee
    (e.g. Identity(const s: String): String), upgrade it once to string-safe codegen! }
  if HasStrArg and (not Ctx^.JIT.FModules[ModIdx].MayUseStrings[CalleeId]) then
  begin
    EntryPtr := Ctx^.JIT.UpgradeFuncToStrings(ModIdx, CalleeId);
    if EntryPtr = nil then
    begin
      Ctx^.FrameTop := OldFrameTop;
      Result := HelperSetErrFmt(Ctx, vmErrInvalidFunction, PC,
        'opCallScript: failed to upgrade FuncId %d for strings', [CalleeId]);
      Exit;
    end;
  end;

  K := FuncDescPtr^.LocalCount - ArgCount;
  if K > 0 then
  begin
    FillChar(V.FLocals[OldLocalTop + ArgCount], K * SizeOf(Int64), 0);
    FillChar(V.FLocalKinds[OldLocalTop + ArgCount], K, 0);
  end;

  HelperSetSP(Ctx, BaseArgSP);
  Ctx^.LocalBase := OldLocalTop;
  Ctx^.CurLocalsPtr := @V.FLocals[OldLocalTop];
  Ctx^.CurLocalKindsPtr := @V.FLocalKinds[OldLocalTop];
  Ctx^.LocalTop := OldLocalTop + FuncDescPtr^.LocalCount;
  if Ctx^.LocalTop > Ctx^.PeakLocalTop then
    Ctx^.PeakLocalTop := Ctx^.LocalTop;
  Ctx^.CurStackBasePtr := @V.FStack[BaseArgSP];
  Ctx^.ActiveFuncId := CalleeId;
  Inc(Ctx^.ScriptCalls);

  CallFn := TJITEntryFunc(EntryPtr);
  RetCode := CallFn(Ctx);

  { Ensure any string locals in exiting callee frame are released }
  if V.FFrames[Ctx^.FrameTop].HasStrings then
  begin
    for K := OldLocalTop to OldLocalTop + FuncDescPtr^.LocalCount - 1 do
    begin
      if V.FLocalKinds[K] = cSlotKindString then
      begin
        V.FLocalStrings[K] := '';
        V.FLocalKinds[K] := cSlotKindRaw;
      end;
    end;
    V.FFrames[Ctx^.FrameTop].HasStrings := False;
  end;

  { Restore scratch arena & overflow allocations (exact parity with TXScriptVM opRet!) }
  Ctx^.ScratchTop := V.FFrames[Ctx^.FrameTop].ScratchMark;
  if V.FOverflowCount > V.FFrames[Ctx^.FrameTop].OverflowMark then
    HelperFreeOverflowTo(V, V.FFrames[Ctx^.FrameTop].OverflowMark);

  Ctx^.LocalTop := OldLocalTop;
  Ctx^.FrameTop := OldFrameTop;
  Ctx^.LocalBase := OldLocalBase;
  Ctx^.CurLocalsPtr := OldLocalsPtr;
  Ctx^.CurLocalKindsPtr := OldLocalKindsPtr;
  Ctx^.CurStackBasePtr := OldStackBasePtr;
  Ctx^.ActiveFuncId := OldFuncId;

  Result := Int32(RetCode);
end;

function JITHelper_CallExternalImpl(Ctx: PJITContext; PC: Int32; ExtAddr: Pointer;
  ArgCount, SubOp: Int32): Int32; stdcall;
var
  V: TXScriptVMMirror;
  JITInst: TXScriptJIT64;
  ExtEntry: PXScriptEntryPoint;
  ExtMod: TXScriptModule;
  ExtModMirror: TXScriptModuleMirror;
  FuncDescPtr: PXScriptFuncDesc;
  SP, BaseArgSP, K, SlotIdx, ModIdx, TargetFuncId, CacheSlot: Int32;
  OldFrameTop, OldLocalTop, OldLocalBase, OldFuncId, OldModFuncCount, OldModIdx: Int32;
  OldLocalsPtr, OldStackBasePtr: PInt64;
  OldLocalKindsPtr: PByte;
  OldModule: TXScriptModule;
  OldFastTable, OldCEntries: PPointer;
  EntryPtr: Pointer;
  CallFn: TJITEntryFunc;
  RetCode: Int64;
  HasStrArg: Boolean;
begin
  JITInst := Ctx^.JIT;
  Inc(JITInst.FStats.HelperCalls);
  V := TXScriptVMMirror(Pointer(Ctx^.VM));

  { O(1) direct-mapped external target cache: skips hash lookup, mirror verify & module scan! }
  CacheSlot := Int32((PtrUInt(ExtAddr) shr 4) and 255);
  if (ExtAddr <> nil) and (JITInst.FExtCache[CacheSlot].ExtAddr = ExtAddr) then
  begin
    ExtMod := JITInst.FExtCache[CacheSlot].Module;
    ModIdx := JITInst.FExtCache[CacheSlot].ModIdx;
    TargetFuncId := JITInst.FExtCache[CacheSlot].FuncId;
    EntryPtr := JITInst.FExtCache[CacheSlot].CEntry;
    FuncDescPtr := JITInst.FExtCache[CacheSlot].FuncDescPtr;
  end
  else
  begin
    if not IsBytecodeEntryPoint(ExtAddr) then
    begin
      Result := HelperSetErrFmt(Ctx, vmErrInvalidFunction, PC,
        'opCallExternal: target 0x%s is not a valid bytecode entry point',
        [IntToHex(PtrUInt(ExtAddr), 16)]);
      Exit;
    end;

    ExtEntry := PXScriptEntryPoint(ExtAddr);
    ExtMod := ExtEntry^.Module;
    TargetFuncId := ExtEntry^.FuncId;
    if not VerifyModuleMirror(ExtMod) then
    begin
      Result := HelperSetErrFmt(Ctx, vmErrInvalidFunction, PC,
        'opCallExternal: invalid module or FuncId %d', [TargetFuncId]);
      Exit;
    end;

    ExtModMirror := TXScriptModuleMirror(Pointer(ExtMod));
    if (Length(ExtModMirror.FCode) = 0) or
       (LongWord(TargetFuncId) >= LongWord(Length(ExtModMirror.FFunctions))) then
    begin
      Result := HelperSetErrFmt(Ctx, vmErrInvalidFunction, PC,
        'opCallExternal: invalid module or FuncId %d', [TargetFuncId]);
      Exit;
    end;

    if ExtModMirror.FGlobalCount > Length(V.FGlobals) then
      HelperEnsureGlobals(Ctx, ExtModMirror.FGlobalCount - 1);

    ModIdx := JITInst.FindOrAddModuleCache(ExtMod);
    EntryPtr := JITInst.CompileFunctionByModIdx(ModIdx, TargetFuncId);
    if EntryPtr = nil then
    begin
      Result := HelperSetErr(Ctx, vmErrInvalidFunction, PC,
        'opCallExternal: failed to JIT-compile external target');
      Exit;
    end;
    FuncDescPtr := @ExtModMirror.FFunctions[TargetFuncId];

    JITInst.FExtCache[CacheSlot].ExtAddr := ExtAddr;
    JITInst.FExtCache[CacheSlot].Module := ExtMod;
    JITInst.FExtCache[CacheSlot].ModIdx := ModIdx;
    JITInst.FExtCache[CacheSlot].FuncId := TargetFuncId;
    JITInst.FExtCache[CacheSlot].CEntry := EntryPtr;
    JITInst.FExtCache[CacheSlot].FuncDescPtr := FuncDescPtr;
  end;

  if Ctx^.FrameTop + 1 >= Ctx^.MaxFrames then
  begin
    Result := HelperSetErrFmt(Ctx, vmErrCallStackOverflow, PC,
      'Call stack overflow in opCallExternal (MaxCallDepth=%d)', [Ctx^.MaxFrames]);
    Exit;
  end;

  SP := HelperGetSP(Ctx);
  if SP < ArgCount then
  begin
    Result := HelperSetErrFmt(Ctx, vmErrStackUnderflow, PC,
      'opCallExternal(%s): stack underflow (need %d args)',
      [FuncDescPtr^.Name, ArgCount]);
    Exit;
  end;

  if Ctx^.LocalTop + FuncDescPtr^.LocalCount > Ctx^.MaxLocals then
  begin
    Result := HelperSetErr(Ctx, vmErrLocalOverflow, PC,
      'opCallExternal: local frame arena overflow');
    Exit;
  end;

  BaseArgSP := SP - ArgCount;
  OldFrameTop := Ctx^.FrameTop;
  OldLocalTop := Ctx^.LocalTop;
  OldLocalBase := HelperGetLocalBase(Ctx);
  OldLocalsPtr := Ctx^.CurLocalsPtr;
  OldLocalKindsPtr := Ctx^.CurLocalKindsPtr;
  OldStackBasePtr := Ctx^.CurStackBasePtr;
  OldModule := Ctx^.ActiveModule;
  OldModIdx := Ctx^.ActiveModIdx;
  OldFastTable := Ctx^.ModuleFastTable;
  OldCEntries := Ctx^.ModuleCEntries;
  OldModFuncCount := Ctx^.ModuleFuncCount;
  OldFuncId := Ctx^.ActiveFuncId;

  V.FFrames[OldFrameTop].LocalBase := OldLocalBase;

  Inc(Ctx^.FrameTop);
  if Ctx^.FrameTop + 1 > Ctx^.PeakFrameTop then
    Ctx^.PeakFrameTop := Ctx^.FrameTop + 1;

  V.FFrames[Ctx^.FrameTop].Module := ExtMod;
  V.FFrames[Ctx^.FrameTop].FuncId := TargetFuncId;
  V.FFrames[Ctx^.FrameTop].ReturnPC := PC + 1;
  V.FFrames[Ctx^.FrameTop].LocalBase := OldLocalTop;
  V.FFrames[Ctx^.FrameTop].LocalCount := FuncDescPtr^.LocalCount;
  V.FFrames[Ctx^.FrameTop].StackBase := BaseArgSP;
  V.FFrames[Ctx^.FrameTop].DisplayFrame := -1;
  V.FFrames[Ctx^.FrameTop].ScratchMark := Ctx^.ScratchTop;
  V.FFrames[Ctx^.FrameTop].OverflowMark := V.FOverflowCount;
  V.FFrames[Ctx^.FrameTop].HasReturnVal := (SubOp and 1) <> 0;
  V.FFrames[Ctx^.FrameTop].HasStrings := False;

  HasStrArg := False;
  for K := 0 to ArgCount - 1 do
  begin
    SlotIdx := OldLocalTop + K;
    if V.FStackKinds[BaseArgSP + K] = cSlotKindString then
    begin
      V.FLocalStrings[SlotIdx] := V.FStrStack[BaseArgSP + K];
      V.FLocalKinds[SlotIdx] := cSlotKindString;
      V.FFrames[Ctx^.FrameTop].HasStrings := True;
      Ctx^.TouchedStrings := 1;
      HasStrArg := True;
      V.FStrStack[BaseArgSP + K] := '';
      V.FStackKinds[BaseArgSP + K] := cSlotKindRaw;
      V.FLocals[SlotIdx] := 0;
    end
    else
    begin
      V.FLocals[SlotIdx] := V.FStack[BaseArgSP + K];
      V.FLocalKinds[SlotIdx] := cSlotKindRaw;
    end;
  end;

  if HasStrArg and (not JITInst.FModules[ModIdx].MayUseStrings[TargetFuncId]) then
  begin
    EntryPtr := JITInst.UpgradeFuncToStrings(ModIdx, TargetFuncId);
    if EntryPtr = nil then
    begin
      Ctx^.FrameTop := OldFrameTop;
      Result := HelperSetErr(Ctx, vmErrInvalidFunction, PC,
        'opCallExternal: failed to upgrade external target for strings');
      Exit;
    end;
  end;

  K := FuncDescPtr^.LocalCount - ArgCount;
  if K > 0 then
  begin
    FillChar(V.FLocals[OldLocalTop + ArgCount], K * SizeOf(Int64), 0);
    FillChar(V.FLocalKinds[OldLocalTop + ArgCount], K, 0);
  end;

  HelperSetSP(Ctx, BaseArgSP);
  Ctx^.LocalBase := OldLocalTop;
  Ctx^.CurLocalsPtr := @V.FLocals[OldLocalTop];
  Ctx^.CurLocalKindsPtr := @V.FLocalKinds[OldLocalTop];
  Ctx^.LocalTop := OldLocalTop + FuncDescPtr^.LocalCount;
  if Ctx^.LocalTop > Ctx^.PeakLocalTop then
    Ctx^.PeakLocalTop := Ctx^.LocalTop;
  Ctx^.CurStackBasePtr := @V.FStack[BaseArgSP];
  Ctx^.ActiveModule := ExtMod;
  Ctx^.ActiveModIdx := ModIdx;
  if Length(JITInst.FModules[ModIdx].FastEntries) > 0 then
  begin
    Ctx^.ModuleFastTable := @JITInst.FModules[ModIdx].FastEntries[0];
    Ctx^.ModuleCEntries := @JITInst.FModules[ModIdx].CEntries[0];
  end
  else
  begin
    Ctx^.ModuleFastTable := nil;
    Ctx^.ModuleCEntries := nil;
  end;
  Ctx^.ModuleFuncCount := JITInst.FModules[ModIdx].FuncCount;
  Ctx^.ActiveFuncId := TargetFuncId;
  Inc(Ctx^.ScriptCalls);

  CallFn := TJITEntryFunc(EntryPtr);
  RetCode := CallFn(Ctx);

  if V.FFrames[Ctx^.FrameTop].HasStrings then
  begin
    for K := OldLocalTop to OldLocalTop + FuncDescPtr^.LocalCount - 1 do
    begin
      if V.FLocalKinds[K] = cSlotKindString then
      begin
        V.FLocalStrings[K] := '';
        V.FLocalKinds[K] := cSlotKindRaw;
      end;
    end;
    V.FFrames[Ctx^.FrameTop].HasStrings := False;
  end;

  Ctx^.ScratchTop := V.FFrames[Ctx^.FrameTop].ScratchMark;
  if V.FOverflowCount > V.FFrames[Ctx^.FrameTop].OverflowMark then
    HelperFreeOverflowTo(V, V.FFrames[Ctx^.FrameTop].OverflowMark);

  Ctx^.LocalTop := OldLocalTop;
  Ctx^.FrameTop := OldFrameTop;
  Ctx^.LocalBase := OldLocalBase;
  Ctx^.CurLocalsPtr := OldLocalsPtr;
  Ctx^.CurLocalKindsPtr := OldLocalKindsPtr;
  Ctx^.CurStackBasePtr := OldStackBasePtr;
  Ctx^.ActiveModule := OldModule;
  Ctx^.ActiveModIdx := OldModIdx;
  Ctx^.ModuleFastTable := OldFastTable;
  Ctx^.ModuleCEntries := OldCEntries;
  Ctx^.ModuleFuncCount := OldModFuncCount;
  Ctx^.ActiveFuncId := OldFuncId;

  Result := Int32(RetCode);
end;

function JITHelper_CallExternal(Ctx: PJITContext; PC: Int32; ExtAddr: Pointer;
  ArgCount, SubOp: Int32): Int32; stdcall;
var
  T0, T1: Int64;
  CacheSlot: Int32;
  FuncDescPtr: PXScriptFuncDesc;
begin
  if not gScriptPerfCaptureActive then
  begin
    Result := JITHelper_CallExternalImpl(Ctx, PC, ExtAddr, ArgCount, SubOp);
    Exit;
  end;
  T0 := ScriptPerfNowTicks;
  Result := JITHelper_CallExternalImpl(Ctx, PC, ExtAddr, ArgCount, SubOp);
  T1 := ScriptPerfNowTicks;
  CacheSlot := Int32((PtrUInt(ExtAddr) shr 4) and 255);
  if (ExtAddr <> nil) and (Ctx^.JIT.FExtCache[CacheSlot].ExtAddr = ExtAddr) then
  begin
    FuncDescPtr := Ctx^.JIT.FExtCache[CacheSlot].FuncDescPtr;
    if FuncDescPtr <> nil then
      ScriptPerfRecordSlowJitHelper(ExtAddr, FuncDescPtr^.Name, True, T1 - T0);
  end;
end;

{===============================================================================
  x86-64 Machine Code Assembler (TX64Emitter) with 2-Pass Label Patching
===============================================================================}
type
  TJITLabelPatch = record
    PatchPos: Integer;  { Offset of rel32 immediate to patch }
    LabelId: Integer;
  end;

  TJITColdTrap = record
    LabelId: Integer;
    ErrCode: TXScriptVMError;
    FaultPC: Int32;
  end;

  TJITColdHelper = record
    LabelId: Integer;
    ResumeLabelId: Integer;
    HelperAddr: Pointer;
    ArgCount: Byte;
    Arg2: Int64;
    Arg3: Int64;
    Arg4: Int64;
    Arg5: Int64;
  end;

  TX64Emitter = record
    Buf: array of Byte;
    Len: Integer;
    LabelOffsets: array of Integer; { -1 = unbound }
    LabelCount: Integer;
    Patches: array of TJITLabelPatch;
    PatchCount: Integer;
    Traps: array of TJITColdTrap;
    TrapCount: Integer;
    ColdHelpers: array of TJITColdHelper;
    ColdHelperCount: Integer;
    LblEpilogue: Integer;
  end;

procedure EmitInit(var E: TX64Emitter; EstCodeBytes: Integer = 1024;
  EstLabels: Integer = 64; EstPatches: Integer = 64);
begin
  if EstCodeBytes < 1024 then EstCodeBytes := 1024;
  if EstLabels < 64 then EstLabels := 64;
  if EstPatches < 64 then EstPatches := 64;
  E.Len := 0;
  SetLength(E.Buf, EstCodeBytes);
  E.LabelCount := 0;
  SetLength(E.LabelOffsets, EstLabels);
  E.PatchCount := 0;
  SetLength(E.Patches, EstPatches);
  E.TrapCount := 0;
  SetLength(E.Traps, 32);
  E.ColdHelperCount := 0;
  SetLength(E.ColdHelpers, 32);
  E.LblEpilogue := -1;
end;

procedure EmitReserve(var E: TX64Emitter; Extra: Integer); inline;
var
  NewCap: Integer;
begin
  if E.Len + Extra <= Length(E.Buf) then
    Exit;
  NewCap := Length(E.Buf) * 2;
  while NewCap < E.Len + Extra do
    NewCap := NewCap * 2;
  SetLength(E.Buf, NewCap);
end;

procedure EmitB(var E: TX64Emitter; B: Byte); inline;
begin
  if E.Len >= Length(E.Buf) then
    EmitReserve(E, 64);
  E.Buf[E.Len] := B;
  Inc(E.Len);
end;

procedure EmitD(var E: TX64Emitter; D: Int32); inline;
begin
  EmitReserve(E, 4);
  PInt32JIT(@E.Buf[E.Len])^ := D;
  Inc(E.Len, 4);
end;

procedure EmitQ(var E: TX64Emitter; Q: Int64); inline;
begin
  EmitReserve(E, 8);
  PInt64JIT(@E.Buf[E.Len])^ := Q;
  Inc(E.Len, 8);
end;

function EmitAllocLabel(var E: TX64Emitter): Integer;
var
  NewCap: Integer;
begin
  if E.LabelCount >= Length(E.LabelOffsets) then
  begin
    NewCap := Length(E.LabelOffsets) * 2;
    if NewCap < 64 then NewCap := 64;
    SetLength(E.LabelOffsets, NewCap);
  end;
  Result := E.LabelCount;
  E.LabelOffsets[Result] := -1;
  Inc(E.LabelCount);
end;

procedure EmitBindLabel(var E: TX64Emitter; LblId: Integer); inline;
begin
  E.LabelOffsets[LblId] := E.Len;
end;

procedure EmitAddPatch(var E: TX64Emitter; LblId: Integer);
var
  NewCap: Integer;
begin
  if E.PatchCount >= Length(E.Patches) then
  begin
    NewCap := Length(E.Patches) * 2;
    if NewCap < 64 then NewCap := 64;
    SetLength(E.Patches, NewCap);
  end;
  E.Patches[E.PatchCount].PatchPos := E.Len;
  E.Patches[E.PatchCount].LabelId := LblId;
  Inc(E.PatchCount);
  EmitD(E, 0);
end;

function EmitAllocTrap(var E: TX64Emitter; Err: TXScriptVMError; FaultPC: Int32): Integer;
var
  NewCap: Integer;
begin
  Result := EmitAllocLabel(E);
  if E.TrapCount >= Length(E.Traps) then
  begin
    NewCap := Length(E.Traps) * 2;
    if NewCap < 16 then NewCap := 16;
    SetLength(E.Traps, NewCap);
  end;
  E.Traps[E.TrapCount].LabelId := Result;
  E.Traps[E.TrapCount].ErrCode := Err;
  E.Traps[E.TrapCount].FaultPC := FaultPC;
  Inc(E.TrapCount);
end;

function EmitAllocColdHelper(var E: TX64Emitter; HelperAddr: Pointer;
  ArgCount: Byte; Arg2, Arg3, Arg4, Arg5: Int64; ResumeLabelId: Integer): Integer;
var
  NewCap: Integer;
begin
  Result := EmitAllocLabel(E);
  if E.ColdHelperCount >= Length(E.ColdHelpers) then
  begin
    NewCap := Length(E.ColdHelpers) * 2;
    if NewCap < 32 then NewCap := 32;
    SetLength(E.ColdHelpers, NewCap);
  end;
  E.ColdHelpers[E.ColdHelperCount].LabelId := Result;
  E.ColdHelpers[E.ColdHelperCount].ResumeLabelId := ResumeLabelId;
  E.ColdHelpers[E.ColdHelperCount].HelperAddr := HelperAddr;
  E.ColdHelpers[E.ColdHelperCount].ArgCount := ArgCount;
  E.ColdHelpers[E.ColdHelperCount].Arg2 := Arg2;
  E.ColdHelpers[E.ColdHelperCount].Arg3 := Arg3;
  E.ColdHelpers[E.ColdHelperCount].Arg4 := Arg4;
  E.ColdHelpers[E.ColdHelperCount].Arg5 := Arg5;
  Inc(E.ColdHelperCount);
end;

function EmitPatchAll(var E: TX64Emitter): Boolean;
var
  I, TargetOff, PatchPos, Rel32: Integer;
begin
  Result := True;
  for I := 0 to E.PatchCount - 1 do
  begin
    TargetOff := E.LabelOffsets[E.Patches[I].LabelId];
    if TargetOff < 0 then
    begin
      Result := False;
      Exit;
    end;
    PatchPos := E.Patches[I].PatchPos;
    Rel32 := TargetOff - (PatchPos + 4);
    PInt32JIT(@E.Buf[PatchPos])^ := Rel32;
  end;
end;

procedure EmitREX(var E: TX64Emitter; W: Boolean; R, X, B: Integer;
  Force: Boolean = False); inline;
var
  Prefix: Byte;
begin
  Prefix := $40;
  if W then Prefix := Prefix or $08;
  if R >= 8 then Prefix := Prefix or $04;
  if X >= 8 then Prefix := Prefix or $02;
  if B >= 8 then Prefix := Prefix or $01;
  if Force or (Prefix <> $40) then
    EmitB(E, Prefix);
end;

procedure EmitModRM_RR(var E: TX64Emitter; Reg, Rm: Integer); inline;
begin
  EmitB(E, Byte($C0 or ((Reg and 7) shl 3) or (Rm and 7)));
end;

{ Emits ModRM + mandatory SIB (for RSP/R12) + disp8/disp32 (handles RBP/R13 disp0!) }
procedure EmitModRM_Disp(var E: TX64Emitter; Reg, Base: Integer; Disp: Int32);
var
  BaseLow, RegLow, ModBits: Byte;
begin
  BaseLow := Byte(Base and 7);
  RegLow := Byte(Reg and 7);

  if (Disp = 0) and (BaseLow <> 5) then
    ModBits := $00
  else if (Disp >= -128) and (Disp <= 127) then
    ModBits := $40
  else
    ModBits := $80;

  EmitB(E, ModBits or (RegLow shl 3) or BaseLow);
  if BaseLow = 4 then
    EmitB(E, $24); { SIB: scale=1, index=none(4), base=RSP/R12(4) }

  if ModBits = $40 then
    EmitB(E, Byte(ShortInt(Disp)))
  else if ModBits = $80 then
    EmitD(E, Disp);
end;

{--- Core x86-64 Instruction Emitters ---}

procedure X64_Push(var E: TX64Emitter; Reg: Integer); inline;
begin
  if Reg >= 8 then EmitB(E, $41);
  EmitB(E, Byte($50 + (Reg and 7)));
end;

procedure X64_Pop(var E: TX64Emitter; Reg: Integer); inline;
begin
  if Reg >= 8 then EmitB(E, $41);
  EmitB(E, Byte($58 + (Reg and 7)));
end;

procedure X64_Ret(var E: TX64Emitter); inline;
begin
  EmitB(E, $C3);
end;

procedure X64_MovRR64(var E: TX64Emitter; Dst, Src: Integer); inline;
begin
  EmitREX(E, True, Src, 0, Dst);
  EmitB(E, $89);
  EmitModRM_RR(E, Src, Dst);
end;

procedure X64_MovRI64(var E: TX64Emitter; Dst: Integer; Imm: Int64);
begin
  if (Imm >= 0) and (Imm <= $7FFFFFFF) then
  begin
    { mov r32, imm32 (zero-extends to 64-bit, 5-6 bytes!) }
    if Dst >= 8 then EmitB(E, $41);
    EmitB(E, Byte($B8 + (Dst and 7)));
    EmitD(E, Int32(Imm));
  end
  else if (Imm >= Low(Int32)) and (Imm <= High(Int32)) then
  begin
    { mov r64, sign-extended imm32 (7 bytes) }
    EmitREX(E, True, 0, 0, Dst);
    EmitB(E, $C7);
    EmitModRM_RR(E, 0, Dst);
    EmitD(E, Int32(Imm));
  end
  else
  begin
    { movabs r64, imm64 (10 bytes) }
    EmitREX(E, True, 0, 0, Dst);
    EmitB(E, Byte($B8 + (Dst and 7)));
    EmitQ(E, Imm);
  end;
end;

{ mov r32, imm32 (zero-extends 32-bit unsigned value into 64-bit reg!) }
procedure X64_MovRI32_ZExt(var E: TX64Emitter; Dst: Integer; Imm: Int32); inline;
begin
  if Dst >= 8 then EmitB(E, $41);
  EmitB(E, Byte($B8 + (Dst and 7)));
  EmitD(E, Imm);
end;

{ mov dst64, [base + disp] }
procedure X64_MovRM64(var E: TX64Emitter; Dst, Base: Integer; Disp: Int32); inline;
begin
  EmitREX(E, True, Dst, 0, Base);
  EmitB(E, $8B);
  EmitModRM_Disp(E, Dst, Base, Disp);
end;

{ mov [base + disp], src64 }
procedure X64_MovMR64(var E: TX64Emitter; Base: Integer; Disp: Int32; Src: Integer); inline;
begin
  EmitREX(E, True, Src, 0, Base);
  EmitB(E, $89);
  EmitModRM_Disp(E, Src, Base, Disp);
end;

{ mov dst32, [base + disp] (zero-extends into 64-bit dst) }
procedure X64_MovRM32(var E: TX64Emitter; Dst, Base: Integer; Disp: Int32); inline;
begin
  EmitREX(E, False, Dst, 0, Base);
  EmitB(E, $8B);
  EmitModRM_Disp(E, Dst, Base, Disp);
end;

{ mov [base + disp], src32 }
procedure X64_MovMR32(var E: TX64Emitter; Base: Integer; Disp: Int32; Src: Integer); inline;
begin
  EmitREX(E, False, Src, 0, Base);
  EmitB(E, $89);
  EmitModRM_Disp(E, Src, Base, Disp);
end;

{ mov [base + disp], src16 }
procedure X64_MovMR16(var E: TX64Emitter; Base: Integer; Disp: Int32; Src: Integer); inline;
begin
  EmitB(E, $66);
  EmitREX(E, False, Src, 0, Base);
  EmitB(E, $89);
  EmitModRM_Disp(E, Src, Base, Disp);
end;

{ mov [base + disp], src8 (use low 4 regs RAX..RBX to avoid REX byte-reg issues) }
procedure X64_MovMR8(var E: TX64Emitter; Base: Integer; Disp: Int32; Src: Integer); inline;
begin
  EmitREX(E, False, Src, 0, Base, (Src >= 4));
  EmitB(E, $88);
  EmitModRM_Disp(E, Src, Base, Disp);
end;

{ mov qword ptr [base + disp], imm32 (sign-extended to 64 bits!) }
procedure X64_MovMI32_64(var E: TX64Emitter; Base: Integer; Disp: Int32; Imm: Int32); inline;
begin
  EmitREX(E, True, 0, 0, Base);
  EmitB(E, $C7);
  EmitModRM_Disp(E, 0, Base, Disp);
  EmitD(E, Imm);
end;

{ mov dword ptr [base + disp], imm32 }
procedure X64_MovMI32_32(var E: TX64Emitter; Base: Integer; Disp: Int32; Imm: Int32); inline;
begin
  EmitREX(E, False, 0, 0, Base);
  EmitB(E, $C7);
  EmitModRM_Disp(E, 0, Base, Disp);
  EmitD(E, Imm);
end;

{ mov byte ptr [base + disp], imm8 }
procedure X64_MovMI8(var E: TX64Emitter; Base: Integer; Disp: Int32; Imm: Byte); inline;
begin
  EmitREX(E, False, 0, 0, Base);
  EmitB(E, $C6);
  EmitModRM_Disp(E, 0, Base, Disp);
  EmitB(E, Imm);
end;

{ movzx dst32 (zero-ext to 64), byte ptr [base + disp] }
procedure X64_MovZX_M8(var E: TX64Emitter; Dst, Base: Integer; Disp: Int32); inline;
begin
  EmitREX(E, False, Dst, 0, Base);
  EmitB(E, $0F);
  EmitB(E, $B6);
  EmitModRM_Disp(E, Dst, Base, Disp);
end;

{ movsx dst64, byte ptr [base + disp] }
procedure X64_MovSX_M8(var E: TX64Emitter; Dst, Base: Integer; Disp: Int32); inline;
begin
  EmitREX(E, True, Dst, 0, Base);
  EmitB(E, $0F);
  EmitB(E, $BE);
  EmitModRM_Disp(E, Dst, Base, Disp);
end;

{ movzx dst32 (zero-ext to 64), word ptr [base + disp] }
procedure X64_MovZX_M16(var E: TX64Emitter; Dst, Base: Integer; Disp: Int32); inline;
begin
  EmitREX(E, False, Dst, 0, Base);
  EmitB(E, $0F);
  EmitB(E, $B7);
  EmitModRM_Disp(E, Dst, Base, Disp);
end;

{ movsx dst64, word ptr [base + disp] }
procedure X64_MovSX_M16(var E: TX64Emitter; Dst, Base: Integer; Disp: Int32); inline;
begin
  EmitREX(E, True, Dst, 0, Base);
  EmitB(E, $0F);
  EmitB(E, $BF);
  EmitModRM_Disp(E, Dst, Base, Disp);
end;

{ movsxd dst64, dword ptr [base + disp] }
procedure X64_MovSXD_M32(var E: TX64Emitter; Dst, Base: Integer; Disp: Int32); inline;
begin
  EmitREX(E, True, Dst, 0, Base);
  EmitB(E, $63);
  EmitModRM_Disp(E, Dst, Base, Disp);
end;

{ movsx dst64, reg8 }
procedure X64_MovSX_R8(var E: TX64Emitter; Dst, Src: Integer); inline;
begin
  EmitREX(E, True, Dst, 0, Src);
  EmitB(E, $0F);
  EmitB(E, $BE);
  EmitModRM_RR(E, Dst, Src);
end;

{ movzx dst32, reg8 (for low regs AL/CL/DL/BL and R8B..R15B) }
procedure X64_MovZX_R8(var E: TX64Emitter; Dst, Src: Integer); inline;
begin
  EmitREX(E, False, Dst, 0, Src, (Src >= 4));
  EmitB(E, $0F);
  EmitB(E, $B6);
  EmitModRM_RR(E, Dst, Src);
end;

{ movzx dst32, reg16 }
procedure X64_MovZX_R16(var E: TX64Emitter; Dst, Src: Integer); inline;
begin
  EmitREX(E, False, Dst, 0, Src);
  EmitB(E, $0F);
  EmitB(E, $B7);
  EmitModRM_RR(E, Dst, Src);
end;

{ movsx dst64, reg16 }
procedure X64_MovSX_R16(var E: TX64Emitter; Dst, Src: Integer); inline;
begin
  EmitREX(E, True, Dst, 0, Src);
  EmitB(E, $0F);
  EmitB(E, $BF);
  EmitModRM_RR(E, Dst, Src);
end;

{ movsxd dst64, reg32 }
procedure X64_MovSXD_R32(var E: TX64Emitter; Dst, Src: Integer); inline;
begin
  EmitREX(E, True, Dst, 0, Src);
  EmitB(E, $63);
  EmitModRM_RR(E, Dst, Src);
end;

{ mov dst32, src32 (zero-extends low 32 bits to 64) }
procedure X64_MovRR32(var E: TX64Emitter; Dst, Src: Integer); inline;
begin
  EmitREX(E, False, Src, 0, Dst);
  EmitB(E, $89);
  EmitModRM_RR(E, Src, Dst);
end;

{ lea dst64, [base + disp] }
procedure X64_LeaRM64(var E: TX64Emitter; Dst, Base: Integer; Disp: Int32); inline;
begin
  EmitREX(E, True, Dst, 0, Base);
  EmitB(E, $8D);
  EmitModRM_Disp(E, Dst, Base, Disp);
end;

{ ALU imm helper: opCodeExt (0=add, 4=and, 5=sub, 6=xor, 7=cmp) }
procedure X64_AluRI_64(var E: TX64Emitter; Ext: Byte; Dst: Integer; Imm: Int32);
begin
  EmitREX(E, True, 0, 0, Dst);
  if (Imm >= -128) and (Imm <= 127) then
  begin
    EmitB(E, $83);
    EmitModRM_RR(E, Ext, Dst);
    EmitB(E, Byte(ShortInt(Imm)));
  end
  else
  begin
    EmitB(E, $81);
    EmitModRM_RR(E, Ext, Dst);
    EmitD(E, Imm);
  end;
end;

procedure X64_AluMI_64(var E: TX64Emitter; Ext: Byte; Base: Integer; Disp, Imm: Int32);
begin
  EmitREX(E, True, 0, 0, Base);
  if (Imm >= -128) and (Imm <= 127) then
  begin
    EmitB(E, $83);
    EmitModRM_Disp(E, Ext, Base, Disp);
    EmitB(E, Byte(ShortInt(Imm)));
  end
  else
  begin
    EmitB(E, $81);
    EmitModRM_Disp(E, Ext, Base, Disp);
    EmitD(E, Imm);
  end;
end;

procedure X64_AluMI_32(var E: TX64Emitter; Ext: Byte; Base: Integer; Disp, Imm: Int32);
begin
  EmitREX(E, False, 0, 0, Base);
  if (Imm >= -128) and (Imm <= 127) then
  begin
    EmitB(E, $83);
    EmitModRM_Disp(E, Ext, Base, Disp);
    EmitB(E, Byte(ShortInt(Imm)));
  end
  else
  begin
    EmitB(E, $81);
    EmitModRM_Disp(E, Ext, Base, Disp);
    EmitD(E, Imm);
  end;
end;

procedure X64_AddRI64(var E: TX64Emitter; Dst: Integer; Imm: Int32); inline;
begin
  X64_AluRI_64(E, 0, Dst, Imm);
end;

procedure X64_SubRI64(var E: TX64Emitter; Dst: Integer; Imm: Int32); inline;
begin
  X64_AluRI_64(E, 5, Dst, Imm);
end;

procedure X64_CmpRI64(var E: TX64Emitter; Dst: Integer; Imm: Int32); inline;
begin
  X64_AluRI_64(E, 7, Dst, Imm);
end;

procedure X64_AddMI64(var E: TX64Emitter; Base: Integer; Disp, Imm: Int32); inline;
begin
  X64_AluMI_64(E, 0, Base, Disp, Imm);
end;

procedure X64_SubMI64(var E: TX64Emitter; Base: Integer; Disp, Imm: Int32); inline;
begin
  X64_AluMI_64(E, 5, Base, Disp, Imm);
end;

procedure X64_CmpMI64(var E: TX64Emitter; Base: Integer; Disp, Imm: Int32); inline;
begin
  X64_AluMI_64(E, 7, Base, Disp, Imm);
end;

procedure X64_CmpMI32(var E: TX64Emitter; Base: Integer; Disp, Imm: Int32); inline;
begin
  X64_AluMI_32(E, 7, Base, Disp, Imm);
end;

procedure X64_CmpMI8(var E: TX64Emitter; Base: Integer; Disp: Int32; Imm: Byte); inline;
begin
  EmitREX(E, False, 0, 0, Base);
  EmitB(E, $80);
  EmitModRM_Disp(E, 7, Base, Disp);
  EmitB(E, Imm);
end;

{ Generic R/M64 ALU: OpCode $01=add m,r; $03=add r,m; $29=sub m,r; $2B=sub r,m;
  $21=and m,r; $09=or m,r; $31=xor m,r; $3B=cmp r,m }
procedure X64_AluMR64(var E: TX64Emitter; OpCode: Byte; Base: Integer; Disp, Src: Integer); inline;
begin
  EmitREX(E, True, Src, 0, Base);
  EmitB(E, OpCode);
  EmitModRM_Disp(E, Src, Base, Disp);
end;

procedure X64_AluRM64(var E: TX64Emitter; OpCode: Byte; Dst, Base: Integer; Disp: Int32); inline;
begin
  EmitREX(E, True, Dst, 0, Base);
  EmitB(E, OpCode);
  EmitModRM_Disp(E, Dst, Base, Disp);
end;

procedure X64_AluRM32(var E: TX64Emitter; OpCode: Byte; Dst, Base: Integer; Disp: Int32); inline;
begin
  EmitREX(E, False, Dst, 0, Base);
  EmitB(E, OpCode);
  EmitModRM_Disp(E, Dst, Base, Disp);
end;

procedure X64_AluRR64(var E: TX64Emitter; OpCode: Byte; Dst, Src: Integer); inline;
begin
  EmitREX(E, True, Src, 0, Dst);
  EmitB(E, OpCode);
  EmitModRM_RR(E, Src, Dst);
end;

procedure X64_TestRR64(var E: TX64Emitter; A, B: Integer); inline;
begin
  EmitREX(E, True, B, 0, A);
  EmitB(E, $85);
  EmitModRM_RR(E, B, A);
end;

procedure X64_TestRR32(var E: TX64Emitter; A, B: Integer); inline;
begin
  EmitREX(E, False, B, 0, A);
  EmitB(E, $85);
  EmitModRM_RR(E, B, A);
end;

procedure X64_TestRR8(var E: TX64Emitter; A, B: Integer); inline;
begin
  EmitREX(E, False, B, 0, A, (A >= 4) or (B >= 4));
  EmitB(E, $84);
  EmitModRM_RR(E, B, A);
end;

procedure X64_XorRR32(var E: TX64Emitter; Dst, Src: Integer); inline;
begin
  EmitREX(E, False, Src, 0, Dst);
  EmitB(E, $31);
  EmitModRM_RR(E, Src, Dst);
end;

procedure X64_IncM64(var E: TX64Emitter; Base: Integer; Disp: Int32); inline;
begin
  EmitREX(E, True, 0, 0, Base);
  EmitB(E, $FF);
  EmitModRM_Disp(E, 0, Base, Disp);
end;

procedure X64_DecM32(var E: TX64Emitter; Base: Integer; Disp: Int32); inline;
begin
  EmitREX(E, False, 0, 0, Base);
  EmitB(E, $FF);
  EmitModRM_Disp(E, 1, Base, Disp);
end;

procedure X64_IncR32(var E: TX64Emitter; Reg: Integer); inline;
begin
  EmitREX(E, False, 0, 0, Reg);
  EmitB(E, $FF);
  EmitModRM_RR(E, 0, Reg);
end;

procedure X64_DecR32(var E: TX64Emitter; Reg: Integer); inline;
begin
  EmitREX(E, False, 0, 0, Reg);
  EmitB(E, $FF);
  EmitModRM_RR(E, 1, Reg);
end;

procedure X64_CmpRR32(var E: TX64Emitter; A, B: Integer); inline;
begin
  EmitREX(E, False, B, 0, A);
  EmitB(E, $39);
  EmitModRM_RR(E, B, A);
end;

procedure X64_CMovCC_RR32(var E: TX64Emitter; CC: Byte; Dst, Src: Integer); inline;
begin
  EmitREX(E, False, Dst, 0, Src);
  EmitB(E, $0F);
  EmitB(E, Byte($40 + (CC and $F)));
  EmitModRM_RR(E, Dst, Src);
end;

procedure X64_AndEaxImm32(var E: TX64Emitter; Imm: Int32); inline;
begin
  EmitB(E, $25);
  EmitD(E, Imm);
end;

procedure X64_ShlR64_Imm(var E: TX64Emitter; Dst: Integer; Shift: Byte); inline;
begin
  EmitREX(E, True, 0, 0, Dst);
  EmitB(E, $C1);
  EmitModRM_RR(E, 4, Dst);
  EmitB(E, Shift);
end;

procedure X64_ShrR64_Imm(var E: TX64Emitter; Dst: Integer; Shift: Byte); inline;
begin
  EmitREX(E, True, 0, 0, Dst);
  EmitB(E, $C1);
  EmitModRM_RR(E, 5, Dst);
  EmitB(E, Shift);
end;

procedure X64_ImulRM64(var E: TX64Emitter; Dst, Base: Integer; Disp: Int32); inline;
begin
  EmitREX(E, True, Dst, 0, Base);
  EmitB(E, $0F);
  EmitB(E, $AF);
  EmitModRM_Disp(E, Dst, Base, Disp);
end;

procedure X64_ImulRMI64(var E: TX64Emitter; Dst, Base: Integer; Disp, Imm: Int32);
begin
  EmitREX(E, True, Dst, 0, Base);
  if (Imm >= -128) and (Imm <= 127) then
  begin
    EmitB(E, $6B);
    EmitModRM_Disp(E, Dst, Base, Disp);
    EmitB(E, Byte(ShortInt(Imm)));
  end
  else
  begin
    EmitB(E, $69);
    EmitModRM_Disp(E, Dst, Base, Disp);
    EmitD(E, Imm);
  end;
end;

procedure X64_ImulRRI64(var E: TX64Emitter; Dst, Src: Integer; Imm: Int32);
begin
  EmitREX(E, True, Dst, 0, Src);
  if (Imm >= -128) and (Imm <= 127) then
  begin
    EmitB(E, $6B);
    EmitModRM_RR(E, Dst, Src);
    EmitB(E, Byte(ShortInt(Imm)));
  end
  else
  begin
    EmitB(E, $69);
    EmitModRM_RR(E, Dst, Src);
    EmitD(E, Imm);
  end;
end;

procedure X64_TestEaxImm32(var E: TX64Emitter; Imm: Int32); inline;
begin
  EmitB(E, $A9);
  EmitD(E, Imm);
end;

procedure X64_TestRaxImm32(var E: TX64Emitter; Imm: Int32); inline;
begin
  EmitB(E, $48);
  EmitB(E, $A9);
  EmitD(E, Imm);
end;

procedure X64_NegM64(var E: TX64Emitter; Base: Integer; Disp: Int32); inline;
begin
  EmitREX(E, True, 0, 0, Base);
  EmitB(E, $F7);
  EmitModRM_Disp(E, 3, Base, Disp);
end;

procedure X64_NotM64(var E: TX64Emitter; Base: Integer; Disp: Int32); inline;
begin
  EmitREX(E, True, 0, 0, Base);
  EmitB(E, $F7);
  EmitModRM_Disp(E, 2, Base, Disp);
end;

procedure X64_Cqo(var E: TX64Emitter); inline;
begin
  EmitB(E, $48);
  EmitB(E, $99);
end;

procedure X64_IdivR64(var E: TX64Emitter; Reg: Integer); inline;
begin
  EmitREX(E, True, 0, 0, Reg);
  EmitB(E, $F7);
  EmitModRM_RR(E, 7, Reg);
end;

{ Shift qword ptr [base+disp] by CL: Ext=4(SHL), 5(SHR), 7(SAR) }
procedure X64_ShiftM64_CL(var E: TX64Emitter; Ext: Byte; Base: Integer; Disp: Int32); inline;
begin
  EmitREX(E, True, 0, 0, Base);
  EmitB(E, $D3);
  EmitModRM_Disp(E, Ext, Base, Disp);
end;

{ Shift qword ptr [base+disp] by imm8: Ext=4(SHL), 5(SHR), 7(SAR) }
procedure X64_ShiftM64_Imm(var E: TX64Emitter; Ext: Byte; Base: Integer; Disp: Int32; Shift: Byte); inline;
begin
  EmitREX(E, True, 0, 0, Base);
  EmitB(E, $C1);
  EmitModRM_Disp(E, Ext, Base, Disp);
  EmitB(E, Shift and 63);
end;

{ Shift r64 by imm8: Ext=4(SHL), 5(SHR), 7(SAR) }
procedure X64_ShiftR64_Imm(var E: TX64Emitter; Ext: Byte; Dst: Integer; Shift: Byte); inline;
begin
  EmitREX(E, True, 0, 0, Dst);
  EmitB(E, $C1);
  EmitModRM_RR(E, Ext, Dst);
  EmitB(E, Shift and 63);
end;

procedure X64_SetCC_R8(var E: TX64Emitter; CC: Byte; Reg: Integer); inline;
begin
  EmitREX(E, False, 0, 0, Reg, (Reg >= 4));
  EmitB(E, $0F);
  EmitB(E, Byte($90 + (CC and $F)));
  EmitModRM_RR(E, 0, Reg);
end;

procedure X64_JmpLabel(var E: TX64Emitter; LblId: Integer); inline;
begin
  EmitB(E, $E9);
  EmitAddPatch(E, LblId);
end;

procedure X64_JccLabel(var E: TX64Emitter; CC: Byte; LblId: Integer); inline;
begin
  EmitB(E, $0F);
  EmitB(E, Byte($80 + (CC and $F)));
  EmitAddPatch(E, LblId);
end;

procedure X64_CallLabel(var E: TX64Emitter; LblId: Integer); inline;
begin
  EmitB(E, $E8);
  EmitAddPatch(E, LblId);
end;

procedure X64_CallReg(var E: TX64Emitter; Reg: Integer); inline;
begin
  EmitREX(E, False, 0, 0, Reg);
  EmitB(E, $FF);
  EmitModRM_RR(E, 2, Reg);
end;

{--- SSE2 Scalar Single Emitters ---}

procedure X64_MovSS_XmmM(var E: TX64Emitter; Xmm, Base: Integer; Disp: Int32); inline;
begin
  EmitB(E, $F3);
  EmitREX(E, False, Xmm, 0, Base);
  EmitB(E, $0F);
  EmitB(E, $10);
  EmitModRM_Disp(E, Xmm, Base, Disp);
end;

procedure X64_MovSS_MXmm(var E: TX64Emitter; Base: Integer; Disp: Int32; Xmm: Integer); inline;
begin
  EmitB(E, $F3);
  EmitREX(E, False, Xmm, 0, Base);
  EmitB(E, $0F);
  EmitB(E, $11);
  EmitModRM_Disp(E, Xmm, Base, Disp);
end;

procedure X64_SSE_OpM(var E: TX64Emitter; OpByte: Byte; Xmm, Base: Integer; Disp: Int32); inline;
begin
  EmitB(E, $F3);
  EmitREX(E, False, Xmm, 0, Base);
  EmitB(E, $0F);
  EmitB(E, OpByte);
  EmitModRM_Disp(E, Xmm, Base, Disp);
end;

procedure X64_SSE_OpRR(var E: TX64Emitter; OpByte: Byte; XmmDst, XmmSrc: Integer); inline;
begin
  EmitB(E, $F3);
  EmitB(E, $0F);
  EmitB(E, OpByte);
  EmitModRM_RR(E, XmmDst, XmmSrc);
end;

procedure X64_MovD_Xmm1_Eax(var E: TX64Emitter); inline;
begin
  EmitB(E, $66); EmitB(E, $0F); EmitB(E, $6E); EmitB(E, $C8);
end;

procedure X64_DivSS_01(var E: TX64Emitter); inline;
begin
  EmitB(E, $F3); EmitB(E, $0F); EmitB(E, $5E); EmitB(E, $C1);
end;

procedure X64_XorPS_00(var E: TX64Emitter); inline;
begin
  EmitB(E, $0F); EmitB(E, $57); EmitB(E, $C0);
end;

procedure X64_XorPS_22(var E: TX64Emitter); inline;
begin
  EmitB(E, $0F); EmitB(E, $57); EmitB(E, $D2);
end;

procedure X64_MovUPS_MXmm(var E: TX64Emitter; Base: Integer; Disp: Int32; Xmm: Integer); inline;
begin
  EmitREX(E, False, Xmm, 0, Base);
  EmitB(E, $0F);
  EmitB(E, $11);
  EmitModRM_Disp(E, Xmm, Base, Disp);
end;

{ Fast SSE2 zeroing of Count 64-bit slots starting at [BaseReg + StartSlot * 8].
  Uses R10, R11, XMM0 (volatile). }
procedure EmitZeroQwordsFast(var E: TX64Emitter; BaseReg, StartSlot, Count: Integer);
var
  K, VecCount, TailStart, LblLoop: Integer;
begin
  if Count <= 0 then
    Exit;
  if Count <= 8 then
  begin
    for K := 0 to Count - 1 do
      X64_MovMI32_64(E, BaseReg, (StartSlot + K) * 8, 0);
    Exit;
  end;
  X64_XorPS_00(E);
  VecCount := (Count div 4) * 4;
  TailStart := StartSlot + VecCount;
  if VecCount <= 12 then
  begin
    K := 0;
    while K < VecCount do
    begin
      X64_MovUPS_MXmm(E, BaseReg, (StartSlot + K) * 8, 0);
      Inc(K, 2);
    end;
  end
  else
  begin
    X64_LeaRM64(E, REG_R10, BaseReg, StartSlot * 8);
    X64_LeaRM64(E, REG_R11, BaseReg, TailStart * 8);
    LblLoop := EmitAllocLabel(E);
    EmitBindLabel(E, LblLoop);
    X64_MovUPS_MXmm(E, REG_R10, 0, 0);
    X64_MovUPS_MXmm(E, REG_R10, 16, 0);
    X64_AddRI64(E, REG_R10, 32);
    X64_AluRR64(E, $39, REG_R10, REG_R11); { cmp r10, r11 }
    X64_JccLabel(E, CC_B, LblLoop);
  end;
  for K := TailStart to StartSlot + Count - 1 do
    X64_MovMI32_64(E, BaseReg, K * 8, 0);
end;

{ Fast SSE2 zeroing of ByteCount bytes starting at [BaseReg] (preserves BaseReg if <= 64,
  may clobber R10/R11/XMM0). Caller must have already saved BaseReg if needed. }
procedure EmitZeroBytesFast(var E: TX64Emitter; BaseReg, ByteCount: Integer);
var
  Pos, VecBytes, LblLoop: Integer;
begin
  if ByteCount <= 0 then
    Exit;
  Pos := 0;
  if ByteCount >= 16 then
  begin
    X64_XorPS_00(E);
    VecBytes := ByteCount and not 15;
    if VecBytes <= 64 then
    begin
      while Pos < VecBytes do
      begin
        X64_MovUPS_MXmm(E, BaseReg, Pos, 0);
        Inc(Pos, 16);
      end;
    end
    else
    begin
      if BaseReg <> REG_R10 then
        X64_MovRR64(E, REG_R10, BaseReg);
      X64_LeaRM64(E, REG_R11, REG_R10, VecBytes);
      LblLoop := EmitAllocLabel(E);
      EmitBindLabel(E, LblLoop);
      X64_MovUPS_MXmm(E, REG_R10, 0, 0);
      X64_AddRI64(E, REG_R10, 16);
      X64_AluRR64(E, $39, REG_R10, REG_R11);
      X64_JccLabel(E, CC_B, LblLoop);
      BaseReg := REG_R10;
      ByteCount := ByteCount - VecBytes;
      Pos := 0;
    end;
  end;
  if ByteCount - Pos >= 8 then
  begin
    X64_MovMI32_64(E, BaseReg, Pos, 0);
    Inc(Pos, 8);
  end;
  if ByteCount - Pos >= 4 then
  begin
    X64_MovMI32_32(E, BaseReg, Pos, 0);
    Inc(Pos, 4);
  end;
  while Pos < ByteCount do
  begin
    X64_MovMI8(E, BaseReg, Pos, 0);
    Inc(Pos);
  end;
end;

procedure X64_UcomiSS_RR(var E: TX64Emitter; XmmA, XmmB: Integer); inline;
begin
  EmitB(E, $0F);
  EmitB(E, $2E);
  EmitModRM_RR(E, XmmA, XmmB);
end;

procedure X64_MovD_Eax_Xmm0(var E: TX64Emitter); inline;
begin
  EmitB(E, $66); EmitB(E, $0F); EmitB(E, $7E); EmitB(E, $C0);
end;

procedure X64_CvtSI2SS_Xmm0_M64(var E: TX64Emitter; Base: Integer; Disp: Int32); inline;
begin
  EmitB(E, $F3);
  EmitREX(E, True, 0, 0, Base);
  EmitB(E, $0F);
  EmitB(E, $2A);
  EmitModRM_Disp(E, 0, Base, Disp);
end;

procedure X64_CvtTTSS2SI_Rax_M32(var E: TX64Emitter; Base: Integer; Disp: Int32); inline;
begin
  EmitB(E, $F3);
  EmitREX(E, True, 0, 0, Base);
  EmitB(E, $0F);
  EmitB(E, $2C);
  EmitModRM_Disp(E, 0, Base, Disp);
end;

procedure X64_CvtTTSS2SI_Eax_M32(var E: TX64Emitter; Base: Integer; Disp: Int32); inline;
begin
  EmitB(E, $F3);
  EmitREX(E, False, 0, 0, Base);
  EmitB(E, $0F);
  EmitB(E, $2C);
  EmitModRM_Disp(E, 0, Base, Disp);
end;

procedure X64_CvtTTSS2SI_Eax_Xmm0(var E: TX64Emitter); inline;
begin
  EmitB(E, $F3);
  EmitB(E, $0F);
  EmitB(E, $2C);
  EmitB(E, $C0);
end;

procedure X64_CvtSS2SI_Eax_M32(var E: TX64Emitter; Base: Integer; Disp: Int32); inline;
begin
  EmitB(E, $F3);
  EmitREX(E, False, 0, 0, Base);
  EmitB(E, $0F);
  EmitB(E, $2D);
  EmitModRM_Disp(E, 0, Base, Disp);
end;

procedure X64_CvtSI2SS_Xmm1_Eax(var E: TX64Emitter); inline;
begin
  EmitB(E, $F3);
  EmitB(E, $0F);
  EmitB(E, $2A);
  EmitB(E, $C8);
end;

{ Pure native x86-64/SSE2 inline intrinsics for hot math host callbacks.
  Verifies BOTH exact case-insensitive name AND exact parameter/return signature.
  Zero Pascal helper calls, zero try..except, zero FFI trampoline overhead! }
function EmitTryInlineMathHost(var E: TX64Emitter; M: TXScriptModuleMirror;
  HostIdx: Int32): Boolean;
var
  D: PXScriptHostFuncDesc;
  LblSkip, LblDone: Integer;
begin
  Result := False;
  if LongWord(HostIdx) >= LongWord(Length(M.FHostFuncs)) then
    Exit;
  D := @M.FHostFuncs[HostIdx];
  if (D^.Address = nil) or D^.HasStrParams or D^.HasVarParams then
    Exit;

  { 1-arg Float -> Float: Abs, Sqr, Sqrt }
  if (D^.ParamCount = 1) and (D^.Params[0] = hpkSingle) and (D^.ReturnKind = frkSingle) then
  begin
    if SameText(D^.Name, 'Abs') then
    begin
      X64_MovRM32(E, REG_RAX, REG_R14, -8);
      X64_AndEaxImm32(E, Int32($7FFFFFFF));
      X64_MovMR64(E, REG_R14, -8, REG_RAX);
      Result := True;
      Exit;
    end;
    if SameText(D^.Name, 'Sqr') then
    begin
      X64_MovSS_XmmM(E, 0, REG_R14, -8);
      X64_SSE_OpRR(E, $59, 0, 0); { mulss xmm0, xmm0 }
      X64_MovD_Eax_Xmm0(E);
      X64_MovMR64(E, REG_R14, -8, REG_RAX);
      Result := True;
      Exit;
    end;
    if SameText(D^.Name, 'Sqrt') then
    begin
      X64_SSE_OpM(E, $51, 0, REG_R14, -8); { sqrtss xmm0, [r14-8] }
      X64_MovD_Eax_Xmm0(E);
      X64_MovMR64(E, REG_R14, -8, REG_RAX);
      Result := True;
      Exit;
    end;
    Exit;
  end;

  { 1-arg Float -> Int32: Floor, Round, Trunc, Ceil }
  if (D^.ParamCount = 1) and (D^.Params[0] = hpkSingle) and (D^.ReturnKind = frkInt32) then
  begin
    if SameText(D^.Name, 'Trunc') then
    begin
      X64_CvtTTSS2SI_Eax_M32(E, REG_R14, -8);
      X64_MovSXD_R32(E, REG_RAX, REG_RAX);
      X64_MovMR64(E, REG_R14, -8, REG_RAX);
      Result := True;
      Exit;
    end;
    if SameText(D^.Name, 'Round') then
    begin
      X64_CvtSS2SI_Eax_M32(E, REG_R14, -8);
      X64_MovSXD_R32(E, REG_RAX, REG_RAX);
      X64_MovMR64(E, REG_R14, -8, REG_RAX);
      Result := True;
      Exit;
    end;
    if SameText(D^.Name, 'Floor') then
    begin
      LblSkip := EmitAllocLabel(E);
      X64_MovSS_XmmM(E, 0, REG_R14, -8);
      X64_CvtTTSS2SI_Eax_Xmm0(E);
      X64_CvtSI2SS_Xmm1_Eax(E);
      X64_UcomiSS_RR(E, 1, 0); { trunc(val) > val ? }
      X64_JccLabel(E, CC_BE, LblSkip);
      X64_DecR32(E, REG_RAX);
      EmitBindLabel(E, LblSkip);
      X64_MovSXD_R32(E, REG_RAX, REG_RAX);
      X64_MovMR64(E, REG_R14, -8, REG_RAX);
      Result := True;
      Exit;
    end;
    if SameText(D^.Name, 'Ceil') then
    begin
      LblSkip := EmitAllocLabel(E);
      X64_MovSS_XmmM(E, 0, REG_R14, -8);
      X64_CvtTTSS2SI_Eax_Xmm0(E);
      X64_CvtSI2SS_Xmm1_Eax(E);
      X64_UcomiSS_RR(E, 0, 1); { val > trunc(val) ? }
      X64_JccLabel(E, CC_BE, LblSkip);
      X64_IncR32(E, REG_RAX);
      EmitBindLabel(E, LblSkip);
      X64_MovSXD_R32(E, REG_RAX, REG_RAX);
      X64_MovMR64(E, REG_R14, -8, REG_RAX);
      Result := True;
      Exit;
    end;
    Exit;
  end;

  { 2-arg Int32 -> Int32: Min, Max }
  if (D^.ParamCount = 2) and (D^.Params[0] = hpkInt32) and (D^.Params[1] = hpkInt32) and
     (D^.ReturnKind = frkInt32) then
  begin
    if SameText(D^.Name, 'Min') then
    begin
      X64_SubRI64(E, REG_R14, 8);
      X64_MovRM32(E, REG_RAX, REG_R14, -8);
      X64_MovRM32(E, REG_RCX, REG_R14, 0);
      X64_CmpRR32(E, REG_RAX, REG_RCX);
      X64_CMovCC_RR32(E, CC_G, REG_RAX, REG_RCX);
      X64_MovSXD_R32(E, REG_RAX, REG_RAX);
      X64_MovMR64(E, REG_R14, -8, REG_RAX);
      Result := True;
      Exit;
    end;
    if SameText(D^.Name, 'Max') then
    begin
      X64_SubRI64(E, REG_R14, 8);
      X64_MovRM32(E, REG_RAX, REG_R14, -8);
      X64_MovRM32(E, REG_RCX, REG_R14, 0);
      X64_CmpRR32(E, REG_RAX, REG_RCX);
      X64_CMovCC_RR32(E, CC_L, REG_RAX, REG_RCX);
      X64_MovSXD_R32(E, REG_RAX, REG_RAX);
      X64_MovMR64(E, REG_R14, -8, REG_RAX);
      Result := True;
      Exit;
    end;
    Exit;
  end;

  { 2-arg Float -> Float: MinFloat, MaxFloat }
  if (D^.ParamCount = 2) and (D^.Params[0] = hpkSingle) and (D^.Params[1] = hpkSingle) and
     (D^.ReturnKind = frkSingle) then
  begin
    if SameText(D^.Name, 'MinFloat') then
    begin
      LblSkip := EmitAllocLabel(E);
      X64_SubRI64(E, REG_R14, 8);
      X64_MovSS_XmmM(E, 0, REG_R14, -8);
      X64_MovSS_XmmM(E, 1, REG_R14, 0);
      X64_UcomiSS_RR(E, 1, 0); { b > a (i.e. a < b) }
      X64_JccLabel(E, CC_A, LblSkip);
      X64_SSE_OpRR(E, $10, 0, 1); { movss xmm0, xmm1 }
      EmitBindLabel(E, LblSkip);
      X64_MovD_Eax_Xmm0(E);
      X64_MovMR64(E, REG_R14, -8, REG_RAX);
      Result := True;
      Exit;
    end;
    if SameText(D^.Name, 'MaxFloat') then
    begin
      LblSkip := EmitAllocLabel(E);
      X64_SubRI64(E, REG_R14, 8);
      X64_MovSS_XmmM(E, 0, REG_R14, -8);
      X64_MovSS_XmmM(E, 1, REG_R14, 0);
      X64_UcomiSS_RR(E, 0, 1); { a > b }
      X64_JccLabel(E, CC_A, LblSkip);
      X64_SSE_OpRR(E, $10, 0, 1); { movss xmm0, xmm1 }
      EmitBindLabel(E, LblSkip);
      X64_MovD_Eax_Xmm0(E);
      X64_MovMR64(E, REG_R14, -8, REG_RAX);
      Result := True;
      Exit;
    end;
    Exit;
  end;

  { 3-arg Int32 -> Int32/Boolean: ClampInt, IsInRangeInt }
  if (D^.ParamCount = 3) and (D^.Params[0] = hpkInt32) and (D^.Params[1] = hpkInt32) and
     (D^.Params[2] = hpkInt32) then
  begin
    if (D^.ReturnKind = frkInt32) and SameText(D^.Name, 'ClampInt') then
    begin
      LblSkip := EmitAllocLabel(E);
      LblDone := EmitAllocLabel(E);
      X64_SubRI64(E, REG_R14, 16);
      X64_MovRM32(E, REG_RAX, REG_R14, -8); { val }
      X64_MovRM32(E, REG_RCX, REG_R14, 0);  { min }
      X64_MovRM32(E, REG_RDX, REG_R14, 8);  { max }
      X64_CmpRR32(E, REG_RAX, REG_RCX);
      X64_JccLabel(E, CC_GE, LblSkip);
      X64_MovRR32(E, REG_RAX, REG_RCX);
      X64_JmpLabel(E, LblDone);
      EmitBindLabel(E, LblSkip);
      X64_CmpRR32(E, REG_RAX, REG_RDX);
      X64_CMovCC_RR32(E, CC_G, REG_RAX, REG_RDX);
      EmitBindLabel(E, LblDone);
      X64_MovSXD_R32(E, REG_RAX, REG_RAX);
      X64_MovMR64(E, REG_R14, -8, REG_RAX);
      Result := True;
      Exit;
    end;
    if (D^.ReturnKind = frkBoolean) and SameText(D^.Name, 'IsInRangeInt') then
    begin
      LblSkip := EmitAllocLabel(E);
      LblDone := EmitAllocLabel(E);
      X64_SubRI64(E, REG_R14, 16);
      X64_MovRM32(E, REG_RAX, REG_R14, -8);
      X64_MovRM32(E, REG_RCX, REG_R14, 0);
      X64_MovRM32(E, REG_RDX, REG_R14, 8);
      X64_CmpRR32(E, REG_RAX, REG_RCX);
      X64_JccLabel(E, CC_L, LblSkip);
      X64_CmpRR32(E, REG_RAX, REG_RDX);
      X64_SetCC_R8(E, CC_LE, REG_RAX);
      X64_MovZX_R8(E, REG_RAX, REG_RAX);
      X64_JmpLabel(E, LblDone);
      EmitBindLabel(E, LblSkip);
      X64_XorRR32(E, REG_RAX, REG_RAX);
      EmitBindLabel(E, LblDone);
      X64_MovMR64(E, REG_R14, -8, REG_RAX);
      Result := True;
      Exit;
    end;
    Exit;
  end;

  { 3-arg Float -> Float: Clamp, Lerp, VectorLength }
  if (D^.ParamCount = 3) and (D^.Params[0] = hpkSingle) and (D^.Params[1] = hpkSingle) and
     (D^.Params[2] = hpkSingle) and (D^.ReturnKind = frkSingle) then
  begin
    if SameText(D^.Name, 'Clamp') then
    begin
      LblSkip := EmitAllocLabel(E);
      LblDone := EmitAllocLabel(E);
      X64_SubRI64(E, REG_R14, 16);
      X64_MovSS_XmmM(E, 0, REG_R14, -8); { val }
      X64_MovSS_XmmM(E, 1, REG_R14, 0);  { min }
      X64_MovSS_XmmM(E, 2, REG_R14, 8);  { max }
      X64_UcomiSS_RR(E, 1, 0); { min > val }
      X64_JccLabel(E, CC_BE, LblSkip);
      X64_SSE_OpRR(E, $10, 0, 1);
      X64_JmpLabel(E, LblDone);
      EmitBindLabel(E, LblSkip);
      X64_UcomiSS_RR(E, 0, 2); { val > max }
      X64_JccLabel(E, CC_BE, LblDone);
      X64_SSE_OpRR(E, $10, 0, 2);
      EmitBindLabel(E, LblDone);
      X64_MovD_Eax_Xmm0(E);
      X64_MovMR64(E, REG_R14, -8, REG_RAX);
      Result := True;
      Exit;
    end;
    if SameText(D^.Name, 'Lerp') then
    begin
      X64_SubRI64(E, REG_R14, 16);
      X64_MovSS_XmmM(E, 0, REG_R14, 0);   { b }
      X64_SSE_OpM(E, $5C, 0, REG_R14, -8); { b - a }
      X64_SSE_OpM(E, $59, 0, REG_R14, 8);  { (b - a) * t }
      X64_SSE_OpM(E, $58, 0, REG_R14, -8); { (b - a) * t + a }
      X64_MovD_Eax_Xmm0(E);
      X64_MovMR64(E, REG_R14, -8, REG_RAX);
      Result := True;
      Exit;
    end;
    if SameText(D^.Name, 'VectorLength') then
    begin
      X64_SubRI64(E, REG_R14, 16);
      X64_MovSS_XmmM(E, 0, REG_R14, -8);
      X64_SSE_OpRR(E, $59, 0, 0);
      X64_MovSS_XmmM(E, 1, REG_R14, 0);
      X64_SSE_OpRR(E, $59, 1, 1);
      X64_SSE_OpRR(E, $58, 0, 1);
      X64_MovSS_XmmM(E, 1, REG_R14, 8);
      X64_SSE_OpRR(E, $59, 1, 1);
      X64_SSE_OpRR(E, $58, 0, 1);
      X64_SSE_OpRR(E, $51, 0, 0); { sqrtss xmm0, xmm0 }
      X64_MovD_Eax_Xmm0(E);
      X64_MovMR64(E, REG_R14, -8, REG_RAX);
      Result := True;
      Exit;
    end;
    Exit;
  end;

  { 6-arg Float -> Float: VectorDistance }
  if (D^.ParamCount = 6) and (D^.ReturnKind = frkSingle) and
     (D^.Params[0] = hpkSingle) and (D^.Params[1] = hpkSingle) and (D^.Params[2] = hpkSingle) and
     (D^.Params[3] = hpkSingle) and (D^.Params[4] = hpkSingle) and (D^.Params[5] = hpkSingle) and
     SameText(D^.Name, 'VectorDistance') then
  begin
    X64_SubRI64(E, REG_R14, 40);
    X64_MovSS_XmmM(E, 0, REG_R14, -8);
    X64_SSE_OpM(E, $5C, 0, REG_R14, 16);
    X64_SSE_OpRR(E, $59, 0, 0);
    X64_MovSS_XmmM(E, 1, REG_R14, 0);
    X64_SSE_OpM(E, $5C, 1, REG_R14, 24);
    X64_SSE_OpRR(E, $59, 1, 1);
    X64_SSE_OpRR(E, $58, 0, 1);
    X64_MovSS_XmmM(E, 1, REG_R14, 8);
    X64_SSE_OpM(E, $5C, 1, REG_R14, 32);
    X64_SSE_OpRR(E, $59, 1, 1);
    X64_SSE_OpRR(E, $58, 0, 1);
    X64_SSE_OpRR(E, $51, 0, 0);
    X64_MovD_Eax_Xmm0(E);
    X64_MovMR64(E, REG_R14, -8, REG_RAX);
    Result := True;
    Exit;
  end;
end;

{ Direct native x86-64 stdcall host call emission (zero Pascal helper, zero FFI).
  Handles ALL 0..8-arg scalar/pointer/boolean/single/var-scalar host callbacks
  returning void, integer (8/16/32/64 signed/unsigned), boolean, non-handle
  pointer, or single. Post-call VM-arena normalization for var params runs inline
  in native x64 (matching HelperNormalizeVarSlot identically).
  Relies on Win64 SEH unwind tables registered via RtlAddFunctionTable so any
  Pascal exception raised inside the host callback unwinds cleanly to ExecuteJIT. }
function EmitTryDirectNativeHostCall(var E: TX64Emitter; M: TXScriptModuleMirror;
  HostIdx, OrigPC: Int32; StoreToLocalDisp: Int32 = -1): Boolean;
const
  cIntArgRegs: array[0..3] of Integer = (REG_RCX, REG_RDX, REG_R8, REG_R9);
var
  D: PXScriptHostFuncDesc;
  K, V, ParamCnt, RegParamCnt, ArgDisp, StackDisp, VarNormCount: Integer;
  VarNormKinds: array[0..7] of TXScriptHostParamKind;
  HasRet: Boolean;
  LblTrap, LblNorm, LblSkip: Integer;
begin
  Result := False;
  if not gSEHAvailable then
    Exit;
  if LongWord(HostIdx) >= LongWord(Length(M.FHostFuncs)) then
    Exit;
  D := @M.FHostFuncs[HostIdx];
  if (D^.Address = nil) or D^.HasStrParams or (D^.ParamCount > 8) then
    Exit;

  { Validate return kind }
  case D^.ReturnKind of
    frkVoid,
    frkInt8, frkUInt8, frkInt16, frkUInt16,
    frkInt32, frkUInt32, frkInt64,
    frkBoolean, frkSingle:
      ;
    frkPtrInt:
      if D^.ReturnAsHandle then
        Exit;
  else
    Exit;
  end;

  HasRet := (D^.ReturnKind <> frkVoid);
  if (StoreToLocalDisp >= 0) and (not HasRet) then
    Exit;

  { Validate all parameter kinds (0..8 Microsoft x64 register + stack args, including non-string var params) }
  ParamCnt := D^.ParamCount;
  for K := 0 to ParamCnt - 1 do
  begin
    if not (D^.Params[K] in [
      hpkInt32, hpkUInt32, hpkInt64, hpkBoolean, hpkPointer, hpkSingle,
      hpkVarInt8, hpkVarUInt8, hpkVarInt16, hpkVarUInt16,
      hpkVarInt32, hpkVarUInt32, hpkVarInt64, hpkVarBoolean, hpkVarPointer, hpkVarSingle
    ]) then
      Exit;
  end;

  { 1. Operand stack underflow / overflow checks }
  if ParamCnt > 0 then
  begin
    LblTrap := EmitAllocTrap(E, vmErrStackUnderflow, OrigPC);
    X64_LeaRM64(E, REG_RAX, REG_RDI, ParamCnt * 8);
    X64_AluRR64(E, $39, REG_R14, REG_RAX); { cmp r14, rax }
    X64_JccLabel(E, CC_B, LblTrap);
  end
  else if HasRet and (StoreToLocalDisp < 0) then
  begin
    LblTrap := EmitAllocTrap(E, vmErrStackOverflow, OrigPC);
    X64_AluRM64(E, $3B, REG_R14, REG_R12, gCtxOff.StackLimitPtr); { cmp r14, [r12+StackLimitPtr] }
    X64_JccLabel(E, CC_AE, LblTrap);
  end;

  VarNormCount := 0;

  { 2a. Store stack arguments 4..ParamCnt-1 into [RSP + 32 + (K-4)*8] BEFORE loading arg regs }
  for K := 4 to ParamCnt - 1 do
  begin
    ArgDisp := -(ParamCnt - K) * 8;
    StackDisp := 32 + (K - 4) * 8;
    case D^.Params[K] of
      hpkSingle, hpkUInt32:
        begin
          X64_MovRM32(E, REG_RAX, REG_R14, ArgDisp);
          X64_MovMR64(E, REG_RSP, StackDisp, REG_RAX);
        end;
      hpkInt32:
        begin
          X64_MovSXD_M32(E, REG_RAX, REG_R14, ArgDisp);
          X64_MovMR64(E, REG_RSP, StackDisp, REG_RAX);
        end;
      hpkBoolean:
        begin
          X64_CmpMI64(E, REG_R14, ArgDisp, 0);
          X64_SetCC_R8(E, CC_NE, REG_RAX);
          X64_MovZX_R8(E, REG_RAX, REG_RAX);
          X64_MovMR64(E, REG_RSP, StackDisp, REG_RAX);
        end;
      hpkVarInt8, hpkVarUInt8, hpkVarInt16, hpkVarUInt16,
      hpkVarInt32, hpkVarUInt32, hpkVarBoolean, hpkVarSingle:
        begin
          X64_MovRM64(E, REG_RAX, REG_R14, ArgDisp);
          X64_MovMR64(E, REG_RSP, StackDisp, REG_RAX);
          X64_MovMR64(E, REG_RBP, -(VarNormCount + 1) * 8, REG_RAX);
          VarNormKinds[VarNormCount] := D^.Params[K];
          Inc(VarNormCount);
        end;
    else
      begin
        { hpkInt64, hpkPointer, hpkVarInt64, hpkVarPointer }
        X64_MovRM64(E, REG_RAX, REG_R14, ArgDisp);
        X64_MovMR64(E, REG_RSP, StackDisp, REG_RAX);
      end;
    end;
  end;

  { 2b. Load 0..3 positional Win64 ABI register arguments directly from eval stack [R14 - ...] }
  RegParamCnt := ParamCnt;
  if RegParamCnt > 4 then
    RegParamCnt := 4;
  for K := 0 to RegParamCnt - 1 do
  begin
    ArgDisp := -(ParamCnt - K) * 8;
    case D^.Params[K] of
      hpkSingle:
        X64_MovSS_XmmM(E, K, REG_R14, ArgDisp);
      hpkInt32:
        X64_MovSXD_M32(E, cIntArgRegs[K], REG_R14, ArgDisp);
      hpkUInt32:
        X64_MovRM32(E, cIntArgRegs[K], REG_R14, ArgDisp);
      hpkBoolean:
        begin
          X64_CmpMI64(E, REG_R14, ArgDisp, 0);
          X64_SetCC_R8(E, CC_NE, cIntArgRegs[K]);
          X64_MovZX_R8(E, cIntArgRegs[K], cIntArgRegs[K]);
        end;
      hpkVarInt8, hpkVarUInt8, hpkVarInt16, hpkVarUInt16,
      hpkVarInt32, hpkVarUInt32, hpkVarBoolean, hpkVarSingle:
        begin
          X64_MovRM64(E, cIntArgRegs[K], REG_R14, ArgDisp);
          X64_MovMR64(E, REG_RBP, -(VarNormCount + 1) * 8, cIntArgRegs[K]);
          VarNormKinds[VarNormCount] := D^.Params[K];
          Inc(VarNormCount);
        end;
    else
      X64_MovRM64(E, cIntArgRegs[K], REG_R14, ArgDisp);
    end;
  end;

  { 3. Adjust EvalSP (R14) before call so stack state is clean even on host exception }
  if StoreToLocalDisp >= 0 then
  begin
    if ParamCnt > 0 then
      X64_SubRI64(E, REG_R14, ParamCnt * 8);
  end
  else if HasRet then
  begin
    if ParamCnt > 1 then
      X64_SubRI64(E, REG_R14, (ParamCnt - 1) * 8);
    { ParamCnt = 1: in-place overwrite at [R14 - 8] (zero R14 adjustment!) }
    { ParamCnt = 0: push at [R14] and add R14, 8 after call }
  end
  else if ParamCnt > 0 then
    X64_SubRI64(E, REG_R14, ParamCnt * 8);

  { 4. Sync EvalSP/CurLocalsPtr/Budget and active host PC/Idx into L1-hot Ctx so
    Win64 SEH unwind and re-entrant ExecuteJIT calls observe exact VM state }
  X64_MovMR64(E, REG_R12, gCtxOff.EvalSP, REG_R14);
  X64_MovMR64(E, REG_R12, gCtxOff.CurLocalsPtr, REG_R13);
  X64_MovMR64(E, REG_R12, gCtxOff.Budget, REG_RBX);
  X64_MovMI32_32(E, REG_R12, gCtxOff.ActiveHostPC, OrigPC);
  X64_MovMI32_32(E, REG_R12, gCtxOff.ActiveHostIdx, HostIdx);
  X64_MovRI64(E, REG_RAX, Int64(PtrUInt(D^.Address)));
  X64_CallReg(E, REG_RAX);
  { Reload GlobalsPtr (R15) in case a re-entrant call grew V.FGlobals; preserves RAX & XMM0 }
  X64_MovRM64(E, REG_R15, REG_R12, gCtxOff.GlobalsPtr);
  X64_MovMI32_32(E, REG_R12, gCtxOff.ActiveHostIdx, -1);
  X64_IncM64(E, REG_R12, gCtxOff.HostCalls);

  { 5. Normalize return value per Win64 ABI }
  if HasRet then
  begin
    case D^.ReturnKind of
      frkInt8:   X64_MovSX_R8(E, REG_RAX, REG_RAX);
      frkUInt8:  X64_MovZX_R8(E, REG_RAX, REG_RAX);
      frkInt16:  X64_MovSX_R16(E, REG_RAX, REG_RAX);
      frkUInt16: X64_MovZX_R16(E, REG_RAX, REG_RAX);
      frkInt32:  X64_MovSXD_R32(E, REG_RAX, REG_RAX);
      frkUInt32: X64_MovRR32(E, REG_RAX, REG_RAX);
      frkBoolean:
        begin
          X64_TestRR8(E, REG_RAX, REG_RAX);
          X64_SetCC_R8(E, CC_NE, REG_RAX);
          X64_MovZX_R8(E, REG_RAX, REG_RAX);
        end;
      frkSingle:
        X64_MovD_Eax_Xmm0(E);
    else
      ; { frkInt64, frkPtrInt: full 64-bit value already in RAX }
    end;
  end;

  { 5b. Inline VM-arena normalization for var params (matches HelperNormalizeVarSlot identically) }
  if VarNormCount > 0 then
  begin
    if HasRet then
      X64_MovRR64(E, REG_R11, REG_RAX);
    for V := 0 to VarNormCount - 1 do
    begin
      LblNorm := EmitAllocLabel(E);
      LblSkip := EmitAllocLabel(E);
      X64_MovRM64(E, REG_RAX, REG_RBP, -(V + 1) * 8);

      X64_MovRR64(E, REG_RDX, REG_RAX);
      X64_AluRM64(E, $2B, REG_RDX, REG_R12, gCtxOff.LocalsArenaStart);
      X64_AluRM64(E, $3B, REG_RDX, REG_R12, gCtxOff.LocalsArenaBytes);
      X64_JccLabel(E, CC_B, LblNorm);

      X64_MovRR64(E, REG_RDX, REG_RAX);
      X64_AluRM64(E, $2B, REG_RDX, REG_R12, gCtxOff.GlobalsPtr);
      X64_AluRM64(E, $3B, REG_RDX, REG_R12, gCtxOff.GlobalsArenaBytes);
      X64_JccLabel(E, CC_AE, LblSkip);

      EmitBindLabel(E, LblNorm);
      case VarNormKinds[V] of
        hpkVarInt8:    X64_MovSX_M8(E, REG_RCX, REG_RAX, 0);
        hpkVarUInt8:   X64_MovZX_M8(E, REG_RCX, REG_RAX, 0);
        hpkVarInt16:   X64_MovSX_M16(E, REG_RCX, REG_RAX, 0);
        hpkVarUInt16:  X64_MovZX_M16(E, REG_RCX, REG_RAX, 0);
        hpkVarInt32:   X64_MovSXD_M32(E, REG_RCX, REG_RAX, 0);
        hpkVarUInt32,
        hpkVarSingle:  X64_MovRM32(E, REG_RCX, REG_RAX, 0);
        hpkVarBoolean:
          begin
            X64_CmpMI8(E, REG_RAX, 0, 0);
            X64_SetCC_R8(E, CC_NE, REG_RCX);
            X64_MovZX_R8(E, REG_RCX, REG_RCX);
          end;
      end;
      X64_MovMR64(E, REG_RAX, 0, REG_RCX);
      EmitBindLabel(E, LblSkip);
    end;
    if HasRet then
      X64_MovRR64(E, REG_RAX, REG_R11);
  end;

  { 6. Write normalized return value to local or eval stack }
  if HasRet then
  begin
    if StoreToLocalDisp >= 0 then
      X64_MovMR64(E, REG_R13, StoreToLocalDisp, REG_RAX)
    else if ParamCnt = 0 then
    begin
      X64_MovMR64(E, REG_R14, 0, REG_RAX);
      X64_AddRI64(E, REG_R14, 8);
    end
    else
      X64_MovMR64(E, REG_R14, -8, REG_RAX);
  end;

  Result := True;
end;

{===============================================================================
  Helper Call & Codegen Utilities
===============================================================================}

function CmpOpToCC(Cmp: Byte; out IsUnsigned32: Boolean): Byte;
begin
  IsUnsigned32 := False;
  case TXScriptCmpOp(Cmp) of
    cmpEq:  Result := CC_E;
    cmpNe:  Result := CC_NE;
    cmpLt:  Result := CC_L;
    cmpLe:  Result := CC_LE;
    cmpGt:  Result := CC_G;
    cmpGe:  Result := CC_GE;
    cmpULt: begin Result := CC_B;  IsUnsigned32 := True; end;
    cmpULe: begin Result := CC_BE; IsUnsigned32 := True; end;
    cmpUGt: begin Result := CC_A;  IsUnsigned32 := True; end;
    cmpUGe: begin Result := CC_AE; IsUnsigned32 := True; end;
  else
    Result := CC_E;
  end;
end;

{ Emit call to a Pascal stdcall helper with RCX=Ctx, optional RDX/R8/R9/[rsp+32];
  syncs EvalSP/CurLocalsPtr before call and reloads R14/R13/R15/RDI after call.
  If helper returns EAX <> 0, branches immediately to LblEpilogue. }
procedure EmitCallHelper(var E: TX64Emitter; HelperAddr: Pointer;
  ArgCount: Integer; Arg2: Int64 = 0; Arg3: Int64 = 0; Arg4: Int64 = 0; Arg5: Int64 = 0);
begin
  X64_MovMR64(E, REG_R12, gCtxOff.EvalSP, REG_R14);
  X64_MovMR64(E, REG_R12, gCtxOff.CurLocalsPtr, REG_R13);
  X64_MovMR64(E, REG_R12, gCtxOff.Budget, REG_RBX);

  X64_MovRR64(E, REG_RCX, REG_R12);
  if ArgCount >= 2 then X64_MovRI64(E, REG_RDX, Arg2);
  if ArgCount >= 3 then X64_MovRI64(E, REG_R8, Arg3);
  if ArgCount >= 4 then X64_MovRI64(E, REG_R9, Arg4);
  if ArgCount >= 5 then
  begin
    X64_MovRI64(E, REG_RAX, Arg5);
    X64_MovMR64(E, REG_RSP, 32, REG_RAX);
  end;

  X64_MovRI64(E, REG_RAX, Int64(PtrUInt(HelperAddr)));
  X64_CallReg(E, REG_RAX);

  X64_MovRM64(E, REG_R14, REG_R12, gCtxOff.EvalSP);
  X64_MovRM64(E, REG_R13, REG_R12, gCtxOff.CurLocalsPtr);
  X64_MovRM64(E, REG_R15, REG_R12, gCtxOff.GlobalsPtr);
  X64_MovRM64(E, REG_RDI, REG_R12, gCtxOff.StackBasePtr);
  X64_MovRM64(E, REG_RBX, REG_R12, gCtxOff.Budget);

  { Zero-label check: test eax, eax; jz short +5; jmp rel32 LblEpilogue (5 bytes) }
  X64_TestRR32(E, REG_RAX, REG_RAX);
  EmitB(E, $74);
  EmitB(E, $05);
  X64_JmpLabel(E, E.LblEpilogue);
end;

{ Emit budget deduction in pinned register RBX (1-cycle register op, zero L1 RMW stall!) }
procedure EmitFlushBudget(var E: TX64Emitter; var BlockOps: Int32; FaultPC: Int32);
var
  LblTrap: Integer;
begin
  if BlockOps <= 0 then
    Exit;
  LblTrap := EmitAllocTrap(E, vmErrInstructionLimit, FaultPC);
  X64_SubRI64(E, REG_RBX, BlockOps);
  X64_JccLabel(E, CC_S, LblTrap);
  BlockOps := 0;
end;

{ Emit load of value from pointer in RAX according to TXScriptIndKind -> result in RAX }
procedure EmitNativeLoadFromRax(var E: TX64Emitter; Kind: TXScriptIndKind);
begin
  case Kind of
    indInt8:    X64_MovZX_M8(E, REG_RAX, REG_RAX, 0);
    indInt16:   X64_MovSX_M16(E, REG_RAX, REG_RAX, 0);
    indUInt16:  X64_MovZX_M16(E, REG_RAX, REG_RAX, 0);
    indInt32:   X64_MovSXD_M32(E, REG_RAX, REG_RAX, 0);
    indUInt32,
    indFloat:   X64_MovRM32(E, REG_RAX, REG_RAX, 0);
    indInt64,
    indPointer: X64_MovRM64(E, REG_RAX, REG_RAX, 0);
    indBoolean:
      begin
        X64_CmpMI8(E, REG_RAX, 0, 0);
        X64_SetCC_R8(E, CC_NE, REG_RAX);
        X64_MovZX_R8(E, REG_RAX, REG_RAX);
      end;
  else
    X64_MovRM64(E, REG_RAX, REG_RAX, 0);
  end;
end;

{ Emit store of RCX into pointer in RAX with VM-arena normalization for sub-64-bit widths }
procedure EmitNativeStoreRcxToRax(var E: TX64Emitter; Kind: TXScriptIndKind; CheckVMArena: Boolean);
var
  LblInArena, LblDone: Integer;
begin
  if (Kind = indInt64) or (Kind = indPointer) then
  begin
    X64_MovMR64(E, REG_RAX, 0, REG_RCX);
    Exit;
  end;

  if not CheckVMArena then
  begin
    case Kind of
      indInt8:   X64_MovMR8(E, REG_RAX, 0, REG_RCX);
      indInt16,
      indUInt16: X64_MovMR16(E, REG_RAX, 0, REG_RCX);
      indInt32,
      indUInt32,
      indFloat:  X64_MovMR32(E, REG_RAX, 0, REG_RCX);
      indBoolean:
        begin
          X64_TestRR64(E, REG_RCX, REG_RCX);
          X64_SetCC_R8(E, CC_NE, REG_RCX);
          X64_MovMR8(E, REG_RAX, 0, REG_RCX);
        end;
    else
      X64_MovMR64(E, REG_RAX, 0, REG_RCX);
    end;
    Exit;
  end;

  { Check if RAX lies inside FLocals or FGlobals arena (unsigned range trick) }
  LblInArena := EmitAllocLabel(E);
  LblDone := EmitAllocLabel(E);

  X64_MovRR64(E, REG_RDX, REG_RAX);
  X64_AluRM64(E, $2B, REG_RDX, REG_R12, gCtxOff.LocalsArenaStart); { sub rdx, [r12+off] }
  X64_AluRM64(E, $3B, REG_RDX, REG_R12, gCtxOff.LocalsArenaBytes); { cmp rdx, [r12+off] }
  X64_JccLabel(E, CC_B, LblInArena);

  X64_MovRR64(E, REG_RDX, REG_RAX);
  X64_AluRM64(E, $2B, REG_RDX, REG_R12, gCtxOff.GlobalsPtr);
  X64_AluRM64(E, $3B, REG_RDX, REG_R12, gCtxOff.GlobalsArenaBytes);
  X64_JccLabel(E, CC_B, LblInArena);

  { External memory (array / struct): exact width store }
  case Kind of
    indInt8:   X64_MovMR8(E, REG_RAX, 0, REG_RCX);
    indInt16,
    indUInt16: X64_MovMR16(E, REG_RAX, 0, REG_RCX);
    indInt32,
    indUInt32,
    indFloat:  X64_MovMR32(E, REG_RAX, 0, REG_RCX);
    indBoolean:
      begin
        X64_TestRR64(E, REG_RCX, REG_RCX);
        X64_SetCC_R8(E, CC_NE, REG_RCX);
        X64_MovMR8(E, REG_RAX, 0, REG_RCX);
      end;
  else
    X64_MovMR64(E, REG_RAX, 0, REG_RCX);
  end;
  X64_JmpLabel(E, LblDone);

  { Inside VM arena: write full 64-bit sign/zero-extended value }
  EmitBindLabel(E, LblInArena);
  case Kind of
    indInt8:   X64_MovZX_R8(E, REG_RCX, REG_RCX);
    indInt16:  X64_MovSX_R16(E, REG_RCX, REG_RCX);
    indUInt16: X64_MovZX_R16(E, REG_RCX, REG_RCX);
    indInt32:  X64_MovSXD_R32(E, REG_RCX, REG_RCX);
    indUInt32,
    indFloat:  X64_MovRR32(E, REG_RCX, REG_RCX);
    indBoolean:
      begin
        X64_TestRR64(E, REG_RCX, REG_RCX);
        X64_SetCC_R8(E, CC_NE, REG_RCX);
        X64_MovZX_R8(E, REG_RCX, REG_RCX);
      end;
  else
    ;
  end;
  X64_MovMR64(E, REG_RAX, 0, REG_RCX);

  EmitBindLabel(E, LblDone);
end;

{===============================================================================
  TXScriptJIT64 Core Compiler & Executor (Native Win64)
===============================================================================}

constructor TXScriptJIT64.Create;
begin
  inherited Create;
  InitCtxOffsets;
  ResolveWin64SEHAPIs;
  FEnabled := True;
  FillChar(FStats, SizeOf(FStats), 0);
  FSlabCount := 0;
  FRFTableCount := 0;
  FModuleCount := 0;
  FLastModule := nil;
  FLastModIdx := -1;
  ClearExtCache;
end;

destructor TXScriptJIT64.Destroy;
begin
  FreeAll;
  inherited Destroy;
end;

procedure TXScriptJIT64.ClearExtCache;
begin
  FillChar(FExtCache, SizeOf(FExtCache), 0);
end;

procedure TXScriptJIT64.FreeAll;
var
  I: Integer;
begin
  if gSEHAvailable then
  begin
    for I := 0 to FRFTableCount - 1 do
    begin
      if FRFTables[I] <> nil then
        gRtlDeleteFunctionTable(PWin64RuntimeFunction(FRFTables[I]));
    end;
  end;
  FRFTables := nil;
  FRFTableCount := 0;

  for I := 0 to FSlabCount - 1 do
  begin
    if FSlabs[I].Base <> nil then
      VirtualFree(FSlabs[I].Base, 0, MEM_RELEASE);
    FSlabs[I].Base := nil;
  end;
  FSlabs := nil;
  FSlabCount := 0;
  FModules := nil;
  FModuleCount := 0;
  FLastModule := nil;
  FLastModIdx := -1;
  ClearExtCache;
  FStats.MemoryAllocatedBytes := 0;
  FStats.MemoryPageCount := 0;
end;

function TXScriptJIT64.AllocExecMemEx(ByteCount: Integer; out SlabBase: PByte): PByte;
var
  Aligned, SlabSize, I, NewCap: Integer;
  BasePtr: PByte;
begin
  Result := nil;
  SlabBase := nil;
  if ByteCount <= 0 then
    Exit;
  Aligned := (ByteCount + 15) and not 15;

  { Try existing slab with sufficient remaining space }
  for I := FSlabCount - 1 downto 0 do
  begin
    if FSlabs[I].Used + Aligned <= FSlabs[I].Capacity then
    begin
      SlabBase := FSlabs[I].Base;
      Result := SlabBase + FSlabs[I].Used;
      Inc(FSlabs[I].Used, Aligned);
      Exit;
    end;
  end;

  { Allocate a new RWX slab (reserve first 64 bytes for shared CEntry + FastEntry UNWIND_INFO) }
  SlabSize := cJITSlabDefaultSize;
  if Aligned + 64 > SlabSize then
    SlabSize := (Aligned + 64 + 65535) and not 65535;

  BasePtr := PByte(VirtualAlloc(nil, SlabSize, MEM_COMMIT or MEM_RESERVE, PAGE_EXECUTE_READWRITE));
  if BasePtr = nil then
    Exit;

  WriteSlabUnwindInfo(BasePtr);

  if FSlabCount >= Length(FSlabs) then
  begin
    NewCap := Length(FSlabs) * 2;
    if NewCap < 4 then NewCap := 4;
    SetLength(FSlabs, NewCap);
  end;
  FSlabs[FSlabCount].Base := BasePtr;
  FSlabs[FSlabCount].Capacity := SlabSize;
  FSlabs[FSlabCount].Used := 64 + Aligned;
  Inc(FSlabCount);

  Inc(FStats.MemoryAllocatedBytes, SlabSize);
  Inc(FStats.MemoryPageCount);
  SlabBase := BasePtr;
  Result := BasePtr + 64;
end;

procedure TXScriptJIT64.RegisterSEHFuncTable(SlabBase, FuncStart: PByte;
  FastEntryOff, TotalLen: Integer; RFTable: Pointer);
var
  RF: PWin64RuntimeFunction;
  StartRVA: LongWord;
  NewCap: Integer;
begin
  if (not gSEHAvailable) or (SlabBase = nil) or (RFTable = nil) then
    Exit;
  StartRVA := LongWord(PtrUInt(FuncStart) - PtrUInt(SlabBase));
  RF := PWin64RuntimeFunction(RFTable);
  { Entry 0: CEntry [StartRVA .. StartRVA + FastEntryOff) -> UNWIND_INFO at slab offset 0 }
  RF^.BeginAddress := StartRVA;
  RF^.EndAddress := StartRVA + LongWord(FastEntryOff);
  RF^.UnwindData := 0;
  { Entry 1: FastEntry [StartRVA + FastEntryOff .. StartRVA + TotalLen) -> UNWIND_INFO at slab offset 32 }
  Inc(RF);
  RF^.BeginAddress := StartRVA + LongWord(FastEntryOff);
  RF^.EndAddress := StartRVA + LongWord(TotalLen);
  RF^.UnwindData := 32;

  if gRtlAddFunctionTable(PWin64RuntimeFunction(RFTable), 2, QWord(PtrUInt(SlabBase))) then
  begin
    if FRFTableCount >= Length(FRFTables) then
    begin
      NewCap := Length(FRFTables) * 2;
      if NewCap < 64 then NewCap := 64;
      SetLength(FRFTables, NewCap);
    end;
    FRFTables[FRFTableCount] := RFTable;
    Inc(FRFTableCount);
  end;
end;

function TXScriptJIT64.FindOrAddModuleCache(Module: TXScriptModule): Integer;
var
  I, FreeSlot, NewCap, FnCount: Integer;
begin
  { O(1) MRU cache hit }
  if (Module <> nil) and (Module = FLastModule) and (FLastModIdx >= 0) and
     (FLastModIdx < FModuleCount) and (FModules[FLastModIdx].Module = Module) then
  begin
    Result := FLastModIdx;
    Exit;
  end;

  FreeSlot := -1;
  for I := 0 to FModuleCount - 1 do
  begin
    if FModules[I].Module = Module then
    begin
      FLastModule := Module;
      FLastModIdx := I;
      Result := I;
      Exit;
    end;
    if (FreeSlot < 0) and (FModules[I].Module = nil) then
      FreeSlot := I;
  end;

  if FreeSlot >= 0 then
    Result := FreeSlot
  else
  begin
    if FModuleCount >= Length(FModules) then
    begin
      NewCap := Length(FModules) * 2;
      if NewCap < 16 then NewCap := 16;
      SetLength(FModules, NewCap);
    end;
    Result := FModuleCount;
    Inc(FModuleCount);
  end;

  FnCount := Module.FunctionCount;
  FModules[Result].Module := Module;
  FModules[Result].FuncCount := FnCount;
  FModules[Result].Analyzed := False;
  FModules[Result].HasOuterStrWrite := False;
  FModules[Result].HostFastKind := nil;
  SetLength(FModules[Result].CEntries, FnCount);
  SetLength(FModules[Result].FastEntries, FnCount);
  SetLength(FModules[Result].CodeSizes, FnCount);
  SetLength(FModules[Result].MayUseStrings, FnCount);
  SetLength(FModules[Result].NeedsFrameRecord, FnCount);
  SetLength(FModules[Result].NeedsDisplay, FnCount);
  SetLength(FModules[Result].UsesScratchFrame, FnCount);
  SetLength(FModules[Result].UsesActiveModule, FnCount);
  SetLength(FModules[Result].CompileAttempted, FnCount);
  for I := 0 to FnCount - 1 do
  begin
    FModules[Result].CEntries[I] := nil;
    FModules[Result].FastEntries[I] := nil;
    FModules[Result].CodeSizes[I] := 0;
    FModules[Result].MayUseStrings[I] := False;
    FModules[Result].NeedsFrameRecord[I] := False;
    FModules[Result].NeedsDisplay[I] := False;
    FModules[Result].UsesScratchFrame[I] := False;
    FModules[Result].UsesActiveModule[I] := False;
    FModules[Result].CompileAttempted[I] := False;
  end;
  FLastModule := Module;
  FLastModIdx := Result;
end;

procedure TXScriptJIT64.InvalidateModule(Module: TXScriptModule);
var
  I: Integer;
begin
  if Module = FLastModule then
  begin
    FLastModule := nil;
    FLastModIdx := -1;
  end;
  ClearExtCache;
  for I := 0 to FModuleCount - 1 do
  begin
    if FModules[I].Module = Module then
    begin
      FModules[I].Module := nil;
      FModules[I].Analyzed := False;
      FModules[I].HasOuterStrWrite := False;
      FModules[I].CEntries := nil;
      FModules[I].FastEntries := nil;
      FModules[I].CodeSizes := nil;
      FModules[I].MayUseStrings := nil;
      FModules[I].NeedsFrameRecord := nil;
      FModules[I].NeedsDisplay := nil;
      FModules[I].UsesScratchFrame := nil;
      FModules[I].UsesActiveModule := nil;
      FModules[I].CompileAttempted := nil;
      FModules[I].HostFastKind := nil;
      FModules[I].FuncCount := 0;
      Exit;
    end;
  end;
end;

{ Strictly O(TotalCodeLen + TotalEdges) whole-module analysis run ONCE per module:
  - Discovers direct string usage, outer display usage, scratch-frame usage,
    and intra-module call graph edges in a single linear pass.
  - Propagates MayUseStrings and NeedsFrameRecord upward along reverse call
    edges via O(V+E) BFS so wrapper/forwarding functions (e.g.
    _country_IsCountryUpgrade, SetUpgStructFoodGoldIron) and nested display
    callers (e.g. InitMap -> CreatePlayers) are 100% accurate while pure
    numeric leaf helpers stay at full native peephole speed! }
function IsProvablyRawInstr(P: PXScriptInstr; M: TXScriptModuleMirror): Boolean; inline;
begin
  case P^.Op of
    opPushInt32, opPushInt64, opPushPtr, opPushFloat,
    opAddI, opSubI, opMulI, opDivI, opModI, opNegI,
    opAnd, opOr, opXor, opNot, opShl, opShr, opCastInt,
    opAddF, opSubF, opMulF, opDivF, opNegF, opIntToFloat, opFloatToInt,
    opCmpI, opCmpF, opStrCmp, opStrLen, opStrPos, opStrCharAt,
    opAddPtrOffset, opBoundsCheck, opHandleFromObj, opObjFromHandle,
    opLoadAddr:
      Result := True;
    opLoadInd:
      Result := TXScriptIndKind(P^.SubOp) <> indAnsiString;
    opLoadGlobal:
      Result := (P^.ArgA = 1) and (TXScriptIndKind(P^.SubOp) <> indAnsiString);
    opCallHost:
      Result := (LongWord(P^.Imm32) < LongWord(Length(M.FHostFuncs))) and
                (M.FHostFuncs[P^.Imm32].ReturnKind <> frkVoid) and
                (M.FHostFuncs[P^.Imm32].ReturnKind <> frkAnsiString);
  else
    Result := False;
  end;
end;

procedure TXScriptJIT64.AnalyzeModuleOnce(ModCacheIdx: Integer);
var
  M: TXScriptModuleMirror;
  FnCount, CodeLen, HostCount, F, I, EndPC, HostIdx, K, CalleeId: Integer;
  Instr: PXScriptInstr;
  FD: PXScriptFuncDesc;
  HostDesc: PXScriptHostFuncDesc;
  RevHead: array of Integer;
  RevCaller: array of Integer;
  RevNext: array of Integer;
  EdgeCount, EdgeCap: Integer;
  Queue: array of Integer;
  QHead, QTail, CurFn, EdgeIdx, CallerFn: Integer;
begin
  if FModules[ModCacheIdx].Analyzed then
    Exit;
  FModules[ModCacheIdx].Analyzed := True;

  M := TXScriptModuleMirror(Pointer(FModules[ModCacheIdx].Module));
  FnCount := Length(M.FFunctions);
  CodeLen := Length(M.FCode);

  { Pre-classify all host callbacks for zero-FFI typed float/mixed dispatch }
  HostCount := Length(M.FHostFuncs);
  SetLength(FModules[ModCacheIdx].HostFastKind, HostCount);
  for I := 0 to HostCount - 1 do
    FModules[ModCacheIdx].HostFastKind[I] := ClassifyHostFastKind(M.FHostFuncs[I]);
  FModules[ModCacheIdx].HasOuterStrWrite := False;

  if FnCount = 0 then
    Exit;

  SetLength(RevHead, FnCount);
  for F := 0 to FnCount - 1 do
    RevHead[F] := -1;
  EdgeCount := 0;
  EdgeCap := FnCount * 2;
  if EdgeCap < 64 then EdgeCap := 64;
  SetLength(RevCaller, EdgeCap);
  SetLength(RevNext, EdgeCap);

  { Pass 1: Single linear scan over every function's instructions }
  for F := 0 to FnCount - 1 do
  begin
    FD := @M.FFunctions[F];
    if (FD^.EntryPC < 0) or (FD^.CodeLength <= 0) then
      Continue;
    EndPC := FD^.EntryPC + FD^.CodeLength - 1;
    if EndPC >= CodeLen then
      EndPC := CodeLen - 1;

    for I := FD^.EntryPC to EndPC do
    begin
      Instr := @M.FCode[I];
      case Instr^.Op of
        opPushStr:
          begin
            FModules[ModCacheIdx].MayUseStrings[F] := True;
            FModules[ModCacheIdx].UsesActiveModule[F] := True;
          end;

        opStrConcat, opStrCopy, opStrCmp, opStrClear, opStrLen, opStrSetChar,
        opStrAppendPtr, opStrClearPtr, opStrPos, opStrCharAt:
          FModules[ModCacheIdx].MayUseStrings[F] := True;

        opLoadLocal, opStoreLocal:
          if Instr^.SubOp <> 0 then
          begin
            FModules[ModCacheIdx].NeedsFrameRecord[F] := True;
            FModules[ModCacheIdx].NeedsDisplay[F] := True;
            FModules[ModCacheIdx].MayUseStrings[F] := True;
            if (Instr^.Op = opStoreLocal) and
               ((I = FD^.EntryPC) or (not IsProvablyRawInstr(@M.FCode[I - 1], M))) then
              FModules[ModCacheIdx].HasOuterStrWrite := True;
          end;

        opLoadAddr:
          begin
            if (Instr^.SubOp and 1) <> 0 then
              FModules[ModCacheIdx].MayUseStrings[F] := True;
            if (Instr^.ArgA >= 0) and ((Instr^.SubOp shr 1) <> 0) then
            begin
              FModules[ModCacheIdx].NeedsFrameRecord[F] := True;
              FModules[ModCacheIdx].NeedsDisplay[F] := True;
              if (Instr^.SubOp and 1) <> 0 then
                FModules[ModCacheIdx].HasOuterStrWrite := True;
            end;
          end;

        opLoadInd, opStoreInd:
          if TXScriptIndKind(Instr^.SubOp) = indAnsiString then
            FModules[ModCacheIdx].MayUseStrings[F] := True;

        opLoadGlobal, opStoreGlobal:
          if (Instr^.ArgA = 0) or (TXScriptIndKind(Instr^.SubOp) = indAnsiString) then
            FModules[ModCacheIdx].MayUseStrings[F] := True;

        opAllocFrame, opFreeFrame:
          begin
            FModules[ModCacheIdx].UsesScratchFrame[F] := True;
            FModules[ModCacheIdx].NeedsFrameRecord[F] := True;
          end;

        opCallHost:
          begin
            FModules[ModCacheIdx].UsesActiveModule[F] := True;
            HostIdx := Instr^.Imm32;
            if LongWord(HostIdx) < LongWord(Length(M.FHostFuncs)) then
            begin
              HostDesc := @M.FHostFuncs[HostIdx];
              if (HostDesc^.ReturnKind = frkAnsiString) or HostDesc^.HasStrParams then
                FModules[ModCacheIdx].MayUseStrings[F] := True
              else if HostDesc^.HasVarParams then
              begin
                for K := 0 to Length(HostDesc^.Params) - 1 do
                  if HostDesc^.Params[K] = hpkVarAnsiString then
                  begin
                    FModules[ModCacheIdx].MayUseStrings[F] := True;
                    Break;
                  end;
              end;
            end;
          end;

        opCallExternal:
          begin
            FModules[ModCacheIdx].MayUseStrings[F] := True;
            FModules[ModCacheIdx].UsesActiveModule[F] := True;
          end;

        opCallScript:
          begin
            FModules[ModCacheIdx].UsesActiveModule[F] := True;
            if (Instr^.SubOp shr 1) <> 0 then
            begin
              FModules[ModCacheIdx].NeedsFrameRecord[F] := True;
              FModules[ModCacheIdx].NeedsDisplay[F] := True;
            end;
            CalleeId := Instr^.Imm32;
            if (CalleeId >= 0) and (CalleeId < FnCount) and (CalleeId <> F) then
            begin
              if EdgeCount >= EdgeCap then
              begin
                EdgeCap := EdgeCap * 2;
                SetLength(RevCaller, EdgeCap);
                SetLength(RevNext, EdgeCap);
              end;
              RevCaller[EdgeCount] := F;
              RevNext[EdgeCount] := RevHead[CalleeId];
              RevHead[CalleeId] := EdgeCount;
              Inc(EdgeCount);
            end;
          end;
      else
        ;
      end;
    end;
  end;

  { Pass 2: O(V + E) upward BFS propagation for MayUseStrings }
  SetLength(Queue, FnCount);
  QHead := 0;
  QTail := 0;
  for F := 0 to FnCount - 1 do
    if FModules[ModCacheIdx].MayUseStrings[F] then
    begin
      Queue[QTail] := F;
      Inc(QTail);
    end;
  while QHead < QTail do
  begin
    CurFn := Queue[QHead];
    Inc(QHead);
    EdgeIdx := RevHead[CurFn];
    while EdgeIdx >= 0 do
    begin
      CallerFn := RevCaller[EdgeIdx];
      if not FModules[ModCacheIdx].MayUseStrings[CallerFn] then
      begin
        FModules[ModCacheIdx].MayUseStrings[CallerFn] := True;
        Queue[QTail] := CallerFn;
        Inc(QTail);
      end;
      EdgeIdx := RevNext[EdgeIdx];
    end;
  end;

  { Pass 3: O(V + E) upward BFS propagation for NeedsFrameRecord }
  QHead := 0;
  QTail := 0;
  for F := 0 to FnCount - 1 do
    if FModules[ModCacheIdx].NeedsFrameRecord[F] then
    begin
      Queue[QTail] := F;
      Inc(QTail);
    end;
  while QHead < QTail do
  begin
    CurFn := Queue[QHead];
    Inc(QHead);
    EdgeIdx := RevHead[CurFn];
    while EdgeIdx >= 0 do
    begin
      CallerFn := RevCaller[EdgeIdx];
      if not FModules[ModCacheIdx].NeedsFrameRecord[CallerFn] then
      begin
        FModules[ModCacheIdx].NeedsFrameRecord[CallerFn] := True;
        Queue[QTail] := CallerFn;
        Inc(QTail);
      end;
      EdgeIdx := RevNext[EdgeIdx];
    end;
  end;

  { Pass 4: O(V + E) upward BFS propagation for NeedsDisplay }
  QHead := 0;
  QTail := 0;
  for F := 0 to FnCount - 1 do
    if FModules[ModCacheIdx].NeedsDisplay[F] then
    begin
      Queue[QTail] := F;
      Inc(QTail);
    end;
  while QHead < QTail do
  begin
    CurFn := Queue[QHead];
    Inc(QHead);
    EdgeIdx := RevHead[CurFn];
    while EdgeIdx >= 0 do
    begin
      CallerFn := RevCaller[EdgeIdx];
      if not FModules[ModCacheIdx].NeedsDisplay[CallerFn] then
      begin
        FModules[ModCacheIdx].NeedsDisplay[CallerFn] := True;
        Queue[QTail] := CallerFn;
        Inc(QTail);
      end;
      EdgeIdx := RevNext[EdgeIdx];
    end;
  end;
end;

function TXScriptJIT64.CanJITFunction(Module: TXScriptModule; FuncIdx: Integer): Boolean;
var
  M: TXScriptModuleMirror;
  FD: PXScriptFuncDesc;
begin
  Result := False;
  if not FEnabled then
    Exit;
  if not VerifyModuleMirror(Module) then
    Exit;
  M := TXScriptModuleMirror(Pointer(Module));
  if LongWord(FuncIdx) >= LongWord(Length(M.FFunctions)) then
    Exit;
  FD := @M.FFunctions[FuncIdx];
  if (FD^.EntryPC < 0) or (FD^.CodeLength <= 0) or
     (FD^.EntryPC + FD^.CodeLength > Length(M.FCode)) then
    Exit;
  Result := True;
end;

function TXScriptJIT64.CompileFunctionByModIdx(ModCacheIdx, FuncIdx: Integer): Pointer;
begin
  Result := nil;
  if (not FEnabled) or (ModCacheIdx < 0) or (ModCacheIdx >= FModuleCount) then
    Exit;
  if LongWord(FuncIdx) >= LongWord(FModules[ModCacheIdx].FuncCount) then
    Exit;
  if FModules[ModCacheIdx].CEntries[FuncIdx] <> nil then
  begin
    Result := FModules[ModCacheIdx].CEntries[FuncIdx];
    Exit;
  end;
  if FModules[ModCacheIdx].CompileAttempted[FuncIdx] then
    Exit;
  if CompileFunctionInternal(ModCacheIdx, FuncIdx) then
    Result := FModules[ModCacheIdx].CEntries[FuncIdx];
end;

function TXScriptJIT64.UpgradeFuncToStrings(ModCacheIdx, FuncIdx: Integer): Pointer;
begin
  Result := nil;
  if (not FEnabled) or (ModCacheIdx < 0) or (ModCacheIdx >= FModuleCount) then
    Exit;
  if LongWord(FuncIdx) >= LongWord(FModules[ModCacheIdx].FuncCount) then
    Exit;
  if not FModules[ModCacheIdx].Analyzed then
    AnalyzeModuleOnce(ModCacheIdx);
  if FModules[ModCacheIdx].MayUseStrings[FuncIdx] and
     (FModules[ModCacheIdx].CEntries[FuncIdx] <> nil) then
  begin
    Result := FModules[ModCacheIdx].CEntries[FuncIdx];
    Exit;
  end;
  FModules[ModCacheIdx].MayUseStrings[FuncIdx] := True;
  FModules[ModCacheIdx].CEntries[FuncIdx] := nil;
  FModules[ModCacheIdx].FastEntries[FuncIdx] := nil;
  FModules[ModCacheIdx].CompileAttempted[FuncIdx] := False;
  ClearExtCache;
  if CompileFunctionInternal(ModCacheIdx, FuncIdx) then
    Result := FModules[ModCacheIdx].CEntries[FuncIdx];
end;

function TXScriptJIT64.CompileFunction(Module: TXScriptModule; FuncIdx: Integer): Pointer;
var
  ModIdx: Integer;
begin
  Result := nil;
  if (not FEnabled) or (Module = nil) then
    Exit;
  { Fast O(1) MRU cache hit without VerifyModuleMirror or TXScriptFuncDesc copy }
  if (Module = FLastModule) and (FLastModIdx >= 0) and (FLastModIdx < FModuleCount) and
     (FModules[FLastModIdx].Module = Module) then
  begin
    if LongWord(FuncIdx) < LongWord(FModules[FLastModIdx].FuncCount) then
    begin
      Result := FModules[FLastModIdx].CEntries[FuncIdx];
      if Result <> nil then
        Exit;
      if FModules[FLastModIdx].CompileAttempted[FuncIdx] then
        Exit;
      if CompileFunctionInternal(FLastModIdx, FuncIdx) then
        Result := FModules[FLastModIdx].CEntries[FuncIdx];
      Exit;
    end;
  end;

  if not CanJITFunction(Module, FuncIdx) then
    Exit;
  ModIdx := FindOrAddModuleCache(Module);
  Result := CompileFunctionByModIdx(ModIdx, FuncIdx);
end;

function TXScriptJIT64.CompileModule(Module: TXScriptModule): Integer;
var
  I, ModIdx: Integer;
begin
  Result := 0;
  if (not FEnabled) or (not VerifyModuleMirror(Module)) then
    Exit;
  ModIdx := FindOrAddModuleCache(Module);
  AnalyzeModuleOnce(ModIdx);
  for I := 0 to FModules[ModIdx].FuncCount - 1 do
  begin
    if CompileFunctionByModIdx(ModIdx, I) <> nil then
      Inc(Result);
  end;
end;

function TXScriptJIT64.CompileFunctionInternal(ModCacheIdx, FuncIdx: Integer): Boolean;
var
  Module: TXScriptModule;
  M: TXScriptModuleMirror;
  FD, CalleeFD: PXScriptFuncDesc;
  EntryPC, CodeLen, FuncLocalCount, LocalPC, OrigPC, JumpTargetCount: Integer;
  E: TX64Emitter;
  PCLabels: array of Integer;
  IsJumpTarget: array of Boolean;
  LocalMayBeStr: array of Boolean;
  ParamHasRawUse, ParamHasNonRawUse: array of Boolean;
  MayUseStrings, UsesScratchFrame, Propagated, IsJz: Boolean;
  LblFastEntry, LblNormalRet, LblTrap, LblSkip, LblSlow, LblAlt, LblDone, LblResume: Integer;
  FastEntryOff: Integer;
  I, K, ParamLim, TargetLocalPC, TargetLbl, BlockOps, LocalDisp, LocalDisp2, LocalDisp3: Integer;
  Instr, PrevInstr, Next1, Next2, Next3, Next4, Next5, Next6: PXScriptInstr;
  CC, SSEOp1, SSEOp2, ShiftPow: Byte;
  IsU32, CanFuse1, CanFuse2, CanFuse3, CanFuse4, CanFuse5, CanFuse6, ExtDirectOk: Boolean;
  CalleeMayUseStrings, CalleeNeedsFrame, CalleeUsesMod, NeedFrameInit, NeedModSwitch, NeedSlowGuard: Boolean;
  ExecBuf, SlabBase, ExtAddr, ExtFastEntry: PByte;
  AlignedCodeLen: Integer;
  CalleeId, ArgCount, CalleeLocalCount, RemLocals, ExtModIdx, ExtFuncId, HostIdxCheck: Integer;
  ImmOff, ImmVal2, FloatBits: Int32;
  ConstAddr64: Int64;
  TmpSingle: Single;
  ExtEntry: PXScriptEntryPoint;
  ExtMod: TXScriptModule;
  ExtModMirror: TXScriptModuleMirror;
  AccelFn: TJITNativeAccelFn;
  LblAccelFallback, LblAccelRootRet: Integer;

  function FloatOpToSSE(Op: TXScriptOpCode): Byte; inline;
  begin
    case Op of
      opAddF: Result := $58;
      opSubF: Result := $5C;
      opMulF: Result := $59;
    else
      Result := 0;
    end;
  end;

  function IsIntConst32(P: PXScriptInstr; out Val: Int32): Boolean; inline;
  begin
    if P^.Op = opPushInt32 then
    begin
      Val := P^.Imm32;
      Result := True;
    end
    else if (P^.Op = opPushInt64) and
            (P^.Imm64 >= Low(Int32)) and (P^.Imm64 <= High(Int32)) then
    begin
      Val := Int32(P^.Imm64);
      Result := True;
    end
    else
    begin
      Val := 0;
      Result := False;
    end;
  end;

  function IsPowerOf2Imm(Val: Int32; out Shift: Byte): Boolean; inline;
  var
    U: LongWord;
  begin
    Result := False;
    Shift := 0;
    if (Val <= 0) or ((Val and (Val - 1)) <> 0) then
      Exit;
    U := LongWord(Val);
    while U > 1 do
    begin
      U := U shr 1;
      Inc(Shift);
    end;
    Result := True;
  end;

  function IsProvablyRawInstrEx(P: PXScriptInstr): Boolean;
  var
    EA: Pointer;
    EP: PXScriptEntryPoint;
    EM: TXScriptModule;
    EMI: Integer;
  begin
    if IsProvablyRawInstr(P, M) then
    begin
      Result := True;
      Exit;
    end;
    Result := False;
    if (P^.Op = opCallExternal) and ((P^.SubOp and 1) <> 0) then
    begin
      EA := Pointer(PtrUInt(P^.Imm64));
      if IsBytecodeEntryPoint(EA) then
      begin
        EP := PXScriptEntryPoint(EA);
        EM := EP^.Module;
        if (EM <> nil) and VerifyModuleMirror(EM) then
        begin
          EMI := FindOrAddModuleCache(EM);
          if not FModules[EMI].Analyzed then
            AnalyzeModuleOnce(EMI);
          if (LongWord(EP^.FuncId) < LongWord(FModules[EMI].FuncCount)) and
             (not FModules[EMI].MayUseStrings[EP^.FuncId]) then
            Result := True;
        end;
      end;
    end;
  end;

  { Guard that none of the top ArgCount operand-stack arguments is an AnsiString.
    When Ctx^.TouchedStrings = 0 (common case), costs 1 compare + predicted jump.
    When Ctx^.TouchedStrings <> 0, checks ONLY the ArgCount bytes in StackKinds so
    all numeric/pointer calls still take the native FastEntry path instead of Slow! }
  procedure EmitGuardNoStringArgs(ArgCnt, LblSlowId: Integer);
  var
    ArgI, LblRaw: Integer;
  begin
    if ArgCnt <= 0 then
      Exit;
    LblRaw := EmitAllocLabel(E);
    X64_CmpMI8(E, REG_R12, gCtxOff.TouchedStrings, 0);
    X64_JccLabel(E, CC_E, LblRaw);
    X64_MovRR64(E, REG_RAX, REG_R14);
    X64_AluRR64(E, $29, REG_RAX, REG_RDI);
    X64_ShrR64_Imm(E, REG_RAX, 3);
    X64_SubRI64(E, REG_RAX, ArgCnt);
    X64_AluRM64(E, $03, REG_RAX, REG_R12, gCtxOff.StackKindsPtr);
    for ArgI := 0 to ArgCnt - 1 do
    begin
      X64_CmpMI8(E, REG_RAX, ArgI, 0);
      X64_JccLabel(E, CC_NE, LblSlowId);
    end;
    EmitBindLabel(E, LblRaw);
  end;

  { Emit SSE2 float comparison + conditional branch on XMM0 (left) vs XMM1 (right)
    with exact IEEE-754 NaN semantics }
  procedure EmitFloatCmpBranch(CmpByte: Byte; IsJzFlag: Boolean; TargetLblId: Integer);
  var
    LblSkipNaN: Integer;
  begin
    case TXScriptCmpOp(CmpByte) of
      cmpGt:
        begin
          X64_UcomiSS_RR(E, 0, 1);
          if IsJzFlag then X64_JccLabel(E, CC_BE, TargetLblId)
          else X64_JccLabel(E, CC_A, TargetLblId);
        end;
      cmpGe:
        begin
          X64_UcomiSS_RR(E, 0, 1);
          if IsJzFlag then X64_JccLabel(E, CC_B, TargetLblId)
          else X64_JccLabel(E, CC_AE, TargetLblId);
        end;
      cmpLt:
        begin
          X64_UcomiSS_RR(E, 1, 0);
          if IsJzFlag then X64_JccLabel(E, CC_BE, TargetLblId)
          else X64_JccLabel(E, CC_A, TargetLblId);
        end;
      cmpLe:
        begin
          X64_UcomiSS_RR(E, 1, 0);
          if IsJzFlag then X64_JccLabel(E, CC_B, TargetLblId)
          else X64_JccLabel(E, CC_AE, TargetLblId);
        end;
      cmpEq:
        begin
          X64_UcomiSS_RR(E, 0, 1);
          if IsJzFlag then
          begin
            X64_JccLabel(E, CC_P, TargetLblId);
            X64_JccLabel(E, CC_NE, TargetLblId);
          end
          else
          begin
            LblSkipNaN := EmitAllocLabel(E);
            X64_JccLabel(E, CC_P, LblSkipNaN);
            X64_JccLabel(E, CC_E, TargetLblId);
            EmitBindLabel(E, LblSkipNaN);
          end;
        end;
      cmpNe:
        begin
          X64_UcomiSS_RR(E, 0, 1);
          if IsJzFlag then
          begin
            LblSkipNaN := EmitAllocLabel(E);
            X64_JccLabel(E, CC_P, LblSkipNaN);
            X64_JccLabel(E, CC_E, TargetLblId);
            EmitBindLabel(E, LblSkipNaN);
          end
          else
          begin
            X64_JccLabel(E, CC_P, TargetLblId);
            X64_JccLabel(E, CC_NE, TargetLblId);
          end;
        end;
    else
      if IsJzFlag then
        X64_JmpLabel(E, TargetLblId);
    end;
  end;

  function TargetLabelFor(TargetPC: Int32; FaultPC: Int32): Integer;
  var
    Rel: Integer;
  begin
    Rel := TargetPC - EntryPC;
    if (Rel >= 0) and (Rel < CodeLen) and (PCLabels[Rel] >= 0) then
      Result := PCLabels[Rel]
    else
      Result := EmitAllocTrap(E, vmErrInvalidJump, FaultPC);
  end;

  function IsSimpleLocalSlot(P: PXScriptInstr; MaxLocalCnt: Integer): Boolean; inline;
  begin
    Result := (P^.SubOp = 0) and (P^.ArgA >= 0) and (P^.ArgA < MaxLocalCnt);
  end;

  function IsRawLocalSlot(P: PXScriptInstr): Boolean; inline;
  begin
    Result := (P^.SubOp = 0) and (P^.ArgA >= 0) and (P^.ArgA < FuncLocalCount) and
      (not LocalMayBeStr[P^.ArgA]);
  end;

  procedure EmitBranchByCmp(CmpByte: Byte; Invert: Boolean; TargetLbl: Integer;
    LoadRegFromLocal: Boolean; DispA, DispB: Int32; UseImm: Boolean; ImmVal: Int32);
  var
    CondCC: Byte;
    U32: Boolean;
  begin
    CondCC := CmpOpToCC(CmpByte, U32);
    if Invert then
      CondCC := CondCC xor 1;
    if LoadRegFromLocal then
    begin
      if UseImm then
      begin
        if U32 then
          X64_CmpMI32(E, REG_R13, DispA, ImmVal)
        else
          X64_CmpMI64(E, REG_R13, DispA, ImmVal);
      end
      else
      begin
        if U32 then
        begin
          X64_MovRM32(E, REG_RAX, REG_R13, DispA);
          X64_AluRM32(E, $3B, REG_RAX, REG_R13, DispB); { cmp eax, dword [r13+DispB] }
        end
        else
        begin
          X64_MovRM64(E, REG_RAX, REG_R13, DispA);
          X64_AluRM64(E, $3B, REG_RAX, REG_R13, DispB); { cmp rax, qword [r13+DispB] }
        end;
      end;
    end
    else
    begin
      X64_SubRI64(E, REG_R14, 16);
      if U32 then
      begin
        X64_MovRM32(E, REG_RAX, REG_R14, 0);
        X64_AluRM32(E, $3B, REG_RAX, REG_R14, 8);
      end
      else
      begin
        X64_MovRM64(E, REG_RAX, REG_R14, 0);
        X64_AluRM64(E, $3B, REG_RAX, REG_R14, 8);
      end;
    end;
    X64_JccLabel(E, CondCC, TargetLbl);
  end;

begin
  Result := False;
  FModules[ModCacheIdx].CompileAttempted[FuncIdx] := True;

  if not FModules[ModCacheIdx].Analyzed then
    AnalyzeModuleOnce(ModCacheIdx);

  Module := FModules[ModCacheIdx].Module;
  M := TXScriptModuleMirror(Pointer(Module));
  FD := @M.FFunctions[FuncIdx];
  EntryPC := FD^.EntryPC;
  CodeLen := FD^.CodeLength;
  FuncLocalCount := FD^.LocalCount;
  if (EntryPC < 0) or (CodeLen <= 0) or (EntryPC + CodeLen > Length(M.FCode)) then
    Exit;

  MayUseStrings := FModules[ModCacheIdx].MayUseStrings[FuncIdx];
  UsesScratchFrame := FModules[ModCacheIdx].UsesScratchFrame[FuncIdx];

  { Pass 0: Discover all jump targets inside function (O(N), allocates labels ONLY for jump targets!) }
  SetLength(IsJumpTarget, CodeLen);
  FillChar(IsJumpTarget[0], CodeLen, 0);
  JumpTargetCount := 0;

  for LocalPC := 0 to CodeLen - 1 do
  begin
    Instr := @M.FCode[EntryPC + LocalPC];
    case Instr^.Op of
      opJmp, opJz, opJnz, opJmpIfCmpI:
        begin
          TargetLocalPC := Instr^.Imm32 - EntryPC;
          if (TargetLocalPC >= 0) and (TargetLocalPC < CodeLen) and
             (not IsJumpTarget[TargetLocalPC]) then
          begin
            IsJumpTarget[TargetLocalPC] := True;
            Inc(JumpTargetCount);
          end;
        end;
    else
      ;
    end;
  end;

  { Pass 0b: Sound per-local-slot rawness analysis so numeric loop locals inside
    string-using functions (DoGenerate, GenerateMap, PostProcess, TextureMap,
    BitmapGaussBlur, etc.) unlock ALL 18 peephole superinstructions & 3-instr
    opLoadLocal without runtime CurLocalKindsPtr checks! }
  SetLength(LocalMayBeStr, FuncLocalCount);
  if FuncLocalCount > 0 then
  begin
    if not MayUseStrings then
      FillChar(LocalMayBeStr[0], FuncLocalCount, 0)
    else if FModules[ModCacheIdx].HasOuterStrWrite and FModules[ModCacheIdx].NeedsFrameRecord[FuncIdx] then
      FillChar(LocalMayBeStr[0], FuncLocalCount, 1)
    else
    begin
      FillChar(LocalMayBeStr[0], FuncLocalCount, 0);
      { Prove pointer/numeric parameters raw when every load feeds a raw-only consumer;
        otherwise conservatively mark incoming parameter slots as LocalMayBeStr }
      ParamLim := FD^.ParamCount;
      if ParamLim > FuncLocalCount then ParamLim := FuncLocalCount;
      SetLength(ParamHasRawUse, ParamLim);
      SetLength(ParamHasNonRawUse, ParamLim);
      if ParamLim > 0 then
      begin
        FillChar(ParamHasRawUse[0], ParamLim, 0);
        FillChar(ParamHasNonRawUse[0], ParamLim, 0);
      end;
      for LocalPC := 0 to CodeLen - 1 do
      begin
        Instr := @M.FCode[EntryPC + LocalPC];
        case Instr^.Op of
          opLoadLocal:
            if (ParamLim > 0) and IsSimpleLocalSlot(Instr, ParamLim) then
            begin
              if (LocalPC + 1 < CodeLen) and (not IsJumpTarget[LocalPC + 1]) then
              begin
                Next1 := @M.FCode[EntryPC + LocalPC + 1];
                case Next1^.Op of
                  opAddPtrOffset, opLoadInd, opBoundsCheck, opCastInt,
                  opIntToFloat, opFloatToInt, opNegI, opNegF, opNot,
                  opJz, opJnz, opAddI, opSubI, opMulI, opDivI, opModI,
                  opAnd, opOr, opXor, opShl, opShr,
                  opAddF, opSubF, opMulF, opDivF, opCmpI, opCmpF, opJmpIfCmpI:
                    ParamHasRawUse[Instr^.ArgA] := True;
                  opPushInt32, opPushInt64:
                    if (LocalPC + 2 < CodeLen) and (not IsJumpTarget[LocalPC + 2]) and
                       (M.FCode[EntryPC + LocalPC + 2].Op in [
                         opAddPtrOffset, opAddI, opSubI, opMulI, opDivI, opModI,
                         opAnd, opOr, opXor, opShl, opShr, opCmpI, opJmpIfCmpI]) then
                      ParamHasRawUse[Instr^.ArgA] := True
                    else
                      ParamHasNonRawUse[Instr^.ArgA] := True;
                  opPushPtr:
                    if (LocalPC + 2 < CodeLen) and (not IsJumpTarget[LocalPC + 2]) and
                       (M.FCode[EntryPC + LocalPC + 2].Op in [opCmpI, opJmpIfCmpI]) then
                      ParamHasRawUse[Instr^.ArgA] := True
                    else
                      ParamHasNonRawUse[Instr^.ArgA] := True;
                  opPushFloat:
                    if (LocalPC + 2 < CodeLen) and (not IsJumpTarget[LocalPC + 2]) and
                       (M.FCode[EntryPC + LocalPC + 2].Op in [
                         opAddF, opSubF, opMulF, opDivF, opCmpF]) then
                      ParamHasRawUse[Instr^.ArgA] := True
                    else
                      ParamHasNonRawUse[Instr^.ArgA] := True;
                  opSwap:
                    if (LocalPC + 2 < CodeLen) and (not IsJumpTarget[LocalPC + 2]) and
                       (M.FCode[EntryPC + LocalPC + 2].Op = opStoreInd) and
                       (TXScriptIndKind(M.FCode[EntryPC + LocalPC + 2].SubOp) <> indAnsiString) then
                      ParamHasRawUse[Instr^.ArgA] := True
                    else
                      ParamHasNonRawUse[Instr^.ArgA] := True;
                  opCallHost:
                    begin
                      HostIdxCheck := Next1^.Imm32;
                      if (LongWord(HostIdxCheck) < LongWord(Length(M.FHostFuncs))) and
                         (M.FHostFuncs[HostIdxCheck].ParamCount = 1) and
                         (M.FHostFuncs[HostIdxCheck].Params[0] <> hpkAnsiString) then
                        ParamHasRawUse[Instr^.ArgA] := True
                      else
                        ParamHasNonRawUse[Instr^.ArgA] := True;
                    end;
                  opLoadLocal:
                    if (LocalPC + 2 < CodeLen) and (not IsJumpTarget[LocalPC + 2]) and
                       (M.FCode[EntryPC + LocalPC + 2].Op = opCallHost) then
                    begin
                      HostIdxCheck := M.FCode[EntryPC + LocalPC + 2].Imm32;
                      if (LongWord(HostIdxCheck) < LongWord(Length(M.FHostFuncs))) and
                         (M.FHostFuncs[HostIdxCheck].ParamCount = 2) and
                         (M.FHostFuncs[HostIdxCheck].Params[0] <> hpkAnsiString) then
                        ParamHasRawUse[Instr^.ArgA] := True
                      else
                        ParamHasNonRawUse[Instr^.ArgA] := True;
                    end
                    else
                      ParamHasNonRawUse[Instr^.ArgA] := True;
                else
                  ParamHasNonRawUse[Instr^.ArgA] := True;
                end;
              end
              else
                ParamHasNonRawUse[Instr^.ArgA] := True;
            end;
          opStrCopy:
            if (TXScriptStrCopyMode(Instr^.SubOp) = scmToLocal) and
               (Instr^.ArgA >= 0) and (Instr^.ArgA < FuncLocalCount) then
              LocalMayBeStr[Instr^.ArgA] := True;
          opLoadAddr:
            if (Instr^.ArgA >= 0) and (Instr^.ArgA < FuncLocalCount) and
               ((Instr^.SubOp and 1) <> 0) and ((Instr^.SubOp shr 1) = 0) then
              LocalMayBeStr[Instr^.ArgA] := True;
          opStoreLocal:
            if IsSimpleLocalSlot(Instr, FuncLocalCount) then
            begin
              if (LocalPC = 0) or IsJumpTarget[LocalPC] then
                LocalMayBeStr[Instr^.ArgA] := True
              else
              begin
                PrevInstr := @M.FCode[EntryPC + LocalPC - 1];
                if (not IsProvablyRawInstrEx(PrevInstr)) and
                   (not ((PrevInstr^.Op = opLoadLocal) and IsSimpleLocalSlot(PrevInstr, FuncLocalCount))) then
                  LocalMayBeStr[Instr^.ArgA] := True;
              end;
            end;
        else
          ;
        end;
      end;
      for I := 0 to ParamLim - 1 do
      begin
        if (not ParamHasRawUse[I]) or ParamHasNonRawUse[I] then
          LocalMayBeStr[I] := True;
      end;
      { Fixed-point propagation for LoadLocal Src; StoreLocal Dst }
      repeat
        Propagated := False;
        for LocalPC := 1 to CodeLen - 1 do
        begin
          if IsJumpTarget[LocalPC] then Continue;
          Instr := @M.FCode[EntryPC + LocalPC];
          if (Instr^.Op = opStoreLocal) and IsSimpleLocalSlot(Instr, FuncLocalCount) and
             (not LocalMayBeStr[Instr^.ArgA]) then
          begin
            PrevInstr := @M.FCode[EntryPC + LocalPC - 1];
            if (PrevInstr^.Op = opLoadLocal) and IsSimpleLocalSlot(PrevInstr, FuncLocalCount) and
               LocalMayBeStr[PrevInstr^.ArgA] then
            begin
              LocalMayBeStr[Instr^.ArgA] := True;
              Propagated := True;
            end;
          end;
        end;
      until not Propagated;
    end;
  end;

  ShiftPow := 0;
  EmitInit(E, CodeLen * 16 + 256, JumpTargetCount * 2 + 128, JumpTargetCount * 2 + 128);
  SetLength(PCLabels, CodeLen);
  for I := 0 to CodeLen - 1 do
  begin
    if IsJumpTarget[I] then
      PCLabels[I] := EmitAllocLabel(E)
    else
      PCLabels[I] := -1;
  end;

  LblFastEntry := EmitAllocLabel(E);
  LblNormalRet := EmitAllocLabel(E);
  E.LblEpilogue := EmitAllocLabel(E);

  {=============================================================================
    1. Win64 C-ABI Entry Stub (CEntry): function(RCX: PJITContext): Int64
       - Preserves RBX, RBP, RDI, RSI, R12..R15 (8 pushes -> RSP mod 16 = 8)
       - Allocates 40 bytes (32B shadow space + 8B alignment -> RSP mod 16 = 0!)
       - Loads pinned registers R12..R15, RDI from Ctx
       - Calls FastEntry, stores back EvalSP, restores regs, returns RAX
  =============================================================================}
  X64_Push(E, REG_RBP);
  X64_Push(E, REG_RBX);
  X64_Push(E, REG_RDI);
  X64_Push(E, REG_RSI);
  X64_Push(E, REG_R12);
  X64_Push(E, REG_R13);
  X64_Push(E, REG_R14);
  X64_Push(E, REG_R15);
  X64_SubRI64(E, REG_RSP, 40);

  X64_MovRR64(E, REG_R12, REG_RCX);
  X64_MovRM64(E, REG_R13, REG_R12, gCtxOff.CurLocalsPtr);
  X64_MovRM64(E, REG_R14, REG_R12, gCtxOff.EvalSP);
  X64_MovRM64(E, REG_R15, REG_R12, gCtxOff.GlobalsPtr);
  X64_MovRM64(E, REG_RDI, REG_R12, gCtxOff.StackBasePtr);
  X64_MovRM64(E, REG_RBX, REG_R12, gCtxOff.Budget);

  X64_CallLabel(E, LblFastEntry);

  X64_MovMR64(E, REG_R12, gCtxOff.EvalSP, REG_R14);
  X64_MovMR64(E, REG_R12, gCtxOff.Budget, REG_RBX);
  X64_AddRI64(E, REG_RSP, 40);
  X64_Pop(E, REG_R15);
  X64_Pop(E, REG_R14);
  X64_Pop(E, REG_R13);
  X64_Pop(E, REG_R12);
  X64_Pop(E, REG_RSI);
  X64_Pop(E, REG_RDI);
  X64_Pop(E, REG_RBX);
  X64_Pop(E, REG_RBP);
  X64_Ret(E);

  { Align FastEntry on 16-byte boundary with NOPs }
  while (E.Len and 15) <> 0 do
    EmitB(E, $90);

  {=============================================================================
    2. Internal JIT-to-JIT Fast Entry (FastEntry)
       - Entry contract: RSP mod 16 = 8; R12=Ctx, R13=Locals, R14=EvalSP,
         R15=Globals, RDI=StackBase
       - push rbp; mov rbp, rsp; sub rsp, 112 -> RSP mod 16 = 0!
         [rsp+0..31]  = 32B Win64 shadow space
         [rsp+32..47] = 5th/6th helper stack arg slots
         [rbp-56]     = saved OldModuleCEntries (fast opCallExternal)
         [rbp-48]     = saved OldModuleFastTable (fast opCallExternal)
         [rbp-40]     = saved OldActiveModule (fast opCallExternal)
         [rbp-32]     = saved OldLocalTop (lo32) + OldActiveModIdx (hi32 at [rbp-28])
         [rbp-24]     = saved OldCurStackBasePtr
         [rbp-16]     = saved OldR13
         [rbp-8]      = saved OldCurLocalKindsPtr (when callee MayUseStrings)
  =============================================================================}
  FastEntryOff := E.Len;
  EmitBindLabel(E, LblFastEntry);
  X64_Push(E, REG_RBP);
  X64_MovRR64(E, REG_RBP, REG_RSP);
  X64_SubRI64(E, REG_RSP, 128);

  { Optional native Pascal accelerator hook (e.g. XEnemySearchAccel):
    Calls AccelFn(R13=Locals, [RBP-8]=@OutResult): Int32.
    Returns 1 -> write OutResult (if HasReturnVal) and return immediately; 0 -> fall through to JIT64. }
  if Assigned(gJITNativeAccelResolver) and (not UsesScratchFrame) then
  begin
    AccelFn := gJITNativeAccelResolver(FD^.Name, FD^.ParamCount, @M.FCode[EntryPC], CodeLen);
    if Assigned(AccelFn) then
    begin
      LblAccelFallback := EmitAllocLabel(E);
      X64_MovRR64(E, REG_RCX, REG_R13);
      X64_LeaRM64(E, REG_RDX, REG_RBP, -8);
      X64_MovRI64(E, REG_RAX, Int64(PtrUInt(@AccelFn)));
      X64_CallReg(E, REG_RAX);
      X64_TestRR32(E, REG_RAX, REG_RAX);
      X64_JccLabel(E, CC_E, LblAccelFallback);
      if FD^.HasReturnVal then
      begin
        LblAccelRootRet := EmitAllocLabel(E);
        X64_MovRM64(E, REG_RAX, REG_RBP, -8);
        X64_CmpMI32(E, REG_R12, gCtxOff.FrameTop, 0);
        X64_JccLabel(E, CC_E, LblAccelRootRet);
        X64_MovRM64(E, REG_RCX, REG_R12, gCtxOff.CurStackBasePtr);
        X64_MovMR64(E, REG_RCX, 0, REG_RAX);
        X64_LeaRM64(E, REG_R14, REG_RCX, 8);
        X64_JmpLabel(E, LblNormalRet);
        EmitBindLabel(E, LblAccelRootRet);
        X64_MovMR64(E, REG_R12, gCtxOff.RootRetVal, REG_RAX);
        X64_MovMI8(E, REG_R12, gCtxOff.HasRootRet, 1);
        X64_JmpLabel(E, LblNormalRet);
      end
      else
      begin
        { Void procedure fast return: match opRet(SubOp=0) stack contract }
        X64_CmpMI32(E, REG_R12, gCtxOff.FrameTop, 0);
        X64_JccLabel(E, CC_E, LblNormalRet);
        X64_MovRM64(E, REG_R14, REG_R12, gCtxOff.CurStackBasePtr);
        X64_JmpLabel(E, LblNormalRet);
      end;
      EmitBindLabel(E, LblAccelFallback);
    end;
  end;

  {=============================================================================
    3. Main Bytecode-to-x86-64 Translation Loop with Peephole Superinstructions
  =============================================================================}
  BlockOps := 0;
  LocalPC := 0;
  while LocalPC < CodeLen do
  begin
    OrigPC := EntryPC + LocalPC;

    { Close previous straight-line basic block's budget before any jump target }
    if IsJumpTarget[LocalPC] then
    begin
      EmitFlushBudget(E, BlockOps, OrigPC);
      EmitBindLabel(E, PCLabels[LocalPC]);
    end;

    Instr := @M.FCode[OrigPC];
    CanFuse1 := (LocalPC + 1 < CodeLen) and (not IsJumpTarget[LocalPC + 1]);
    CanFuse2 := CanFuse1 and (LocalPC + 2 < CodeLen) and (not IsJumpTarget[LocalPC + 2]);
    CanFuse3 := CanFuse2 and (LocalPC + 3 < CodeLen) and (not IsJumpTarget[LocalPC + 3]);
    CanFuse4 := CanFuse3 and (LocalPC + 4 < CodeLen) and (not IsJumpTarget[LocalPC + 4]);
    CanFuse5 := CanFuse4 and (LocalPC + 5 < CodeLen) and (not IsJumpTarget[LocalPC + 5]);
    CanFuse6 := CanFuse5 and (LocalPC + 6 < CodeLen) and (not IsJumpTarget[LocalPC + 6]);

    if CanFuse1 then Next1 := @M.FCode[OrigPC + 1] else Next1 := nil;
    if CanFuse2 then Next2 := @M.FCode[OrigPC + 2] else Next2 := nil;
    if CanFuse3 then Next3 := @M.FCode[OrigPC + 3] else Next3 := nil;
    if CanFuse4 then Next4 := @M.FCode[OrigPC + 4] else Next4 := nil;
    if CanFuse5 then Next5 := @M.FCode[OrigPC + 5] else Next5 := nil;
    if CanFuse6 then Next6 := @M.FCode[OrigPC + 6] else Next6 := nil;

    {---------------------------------------------------------------------------
      Peephole Superinstructions (Per-Local Proven Raw Fast Path)
    ---------------------------------------------------------------------------}
    begin
      { P_PathFieldLoadStore (7 ops): dsCompiler vmoBeginPath+vmoContinuePath+vmoEndPath+EmitLoadValue+StoreLocal
        LoadLocal Base + IntConst32 Off + AddPtrOffset + StoreLocal TmpPtr + LoadLocal TmpPtr + LoadInd + StoreLocal Dst }
      if CanFuse6 and (Instr^.Op = opLoadLocal) and IsRawLocalSlot(Instr) and
         IsIntConst32(Next1, ImmOff) and
         (Next2^.Op = opAddPtrOffset) and
         (Next3^.Op = opStoreLocal) and IsRawLocalSlot(Next3) and
         (Next4^.Op = opLoadLocal) and IsRawLocalSlot(Next4) and (Next4^.ArgA = Next3^.ArgA) and
         (Next5^.Op = opLoadInd) and (TXScriptIndKind(Next5^.SubOp) <> indAnsiString) and
         (Next6^.Op = opStoreLocal) and IsRawLocalSlot(Next6) then
      begin
        LblTrap := EmitAllocTrap(E, vmErrNullPointer, OrigPC + 5);
        X64_MovRM64(E, REG_RAX, REG_R13, Instr^.ArgA * 8);
        if ImmOff <> 0 then
          X64_AddRI64(E, REG_RAX, ImmOff);
        X64_MovMR64(E, REG_R13, Next3^.ArgA * 8, REG_RAX);
        X64_TestRR64(E, REG_RAX, REG_RAX);
        X64_JccLabel(E, CC_E, LblTrap);
        EmitNativeLoadFromRax(E, TXScriptIndKind(Next5^.SubOp));
        X64_MovMR64(E, REG_R13, Next6^.ArgA * 8, REG_RAX);
        Inc(BlockOps, 7);
        Inc(FStats.PeepholeFusions);
        Inc(LocalPC, 7);
        Continue;
      end;

      { P_PathFieldLoadBranch (7 ops): dsCompiler field path + LoadInd + Jz/Jnz }
      if CanFuse6 and (Instr^.Op = opLoadLocal) and IsRawLocalSlot(Instr) and
         IsIntConst32(Next1, ImmOff) and
         (Next2^.Op = opAddPtrOffset) and
         (Next3^.Op = opStoreLocal) and IsRawLocalSlot(Next3) and
         (Next4^.Op = opLoadLocal) and IsRawLocalSlot(Next4) and (Next4^.ArgA = Next3^.ArgA) and
         (Next5^.Op = opLoadInd) and (TXScriptIndKind(Next5^.SubOp) <> indAnsiString) and
         ((Next6^.Op = opJz) or (Next6^.Op = opJnz)) then
      begin
        LblTrap := EmitAllocTrap(E, vmErrNullPointer, OrigPC + 5);
        X64_MovRM64(E, REG_RAX, REG_R13, Instr^.ArgA * 8);
        if ImmOff <> 0 then
          X64_AddRI64(E, REG_RAX, ImmOff);
        X64_MovMR64(E, REG_R13, Next3^.ArgA * 8, REG_RAX);
        X64_TestRR64(E, REG_RAX, REG_RAX);
        X64_JccLabel(E, CC_E, LblTrap);
        EmitNativeLoadFromRax(E, TXScriptIndKind(Next5^.SubOp));
        Inc(BlockOps, 7);
        EmitFlushBudget(E, BlockOps, OrigPC + 6);
        X64_TestRR64(E, REG_RAX, REG_RAX);
        if Next6^.Op = opJz then
          X64_JccLabel(E, CC_E, TargetLabelFor(Next6^.Imm32, OrigPC + 6))
        else
          X64_JccLabel(E, CC_NE, TargetLabelFor(Next6^.Imm32, OrigPC + 6));
        Inc(FStats.PeepholeFusions);
        Inc(LocalPC, 7);
        Continue;
      end;

      { P_PathFieldLoad (6 ops): LoadLocal Base + IntConst32 Off + AddPtrOffset + StoreLocal TmpPtr + LoadLocal TmpPtr + LoadInd }
      if CanFuse5 and (Instr^.Op = opLoadLocal) and IsRawLocalSlot(Instr) and
         IsIntConst32(Next1, ImmOff) and
         (Next2^.Op = opAddPtrOffset) and
         (Next3^.Op = opStoreLocal) and IsRawLocalSlot(Next3) and
         (Next4^.Op = opLoadLocal) and IsRawLocalSlot(Next4) and (Next4^.ArgA = Next3^.ArgA) and
         (Next5^.Op = opLoadInd) and (TXScriptIndKind(Next5^.SubOp) <> indAnsiString) then
      begin
        LblTrap := EmitAllocTrap(E, vmErrNullPointer, OrigPC + 5);
        X64_MovRM64(E, REG_RAX, REG_R13, Instr^.ArgA * 8);
        if ImmOff <> 0 then
          X64_AddRI64(E, REG_RAX, ImmOff);
        X64_MovMR64(E, REG_R13, Next3^.ArgA * 8, REG_RAX);
        X64_TestRR64(E, REG_RAX, REG_RAX);
        X64_JccLabel(E, CC_E, LblTrap);
        EmitNativeLoadFromRax(E, TXScriptIndKind(Next5^.SubOp));
        X64_MovMR64(E, REG_R14, 0, REG_RAX);
        X64_AddRI64(E, REG_R14, 8);
        Inc(BlockOps, 6);
        Inc(FStats.PeepholeFusions);
        Inc(LocalPC, 6);
        Continue;
      end;

      { P_ConstPtrFieldLoadBranch (7 ops): Global struct bool/int field + Jz/Jnz }
      if CanFuse6 and (Instr^.Op = opPushPtr) and
         IsIntConst32(Next1, ImmOff) and
         (Next2^.Op = opAddPtrOffset) and
         (Next3^.Op = opStoreLocal) and IsRawLocalSlot(Next3) and
         (Next4^.Op = opLoadLocal) and IsRawLocalSlot(Next4) and (Next4^.ArgA = Next3^.ArgA) and
         (Next5^.Op = opLoadInd) and (TXScriptIndKind(Next5^.SubOp) <> indAnsiString) and
         ((Next6^.Op = opJz) or (Next6^.Op = opJnz)) then
      begin
        ConstAddr64 := Int64(QWord(Instr^.Imm64) + QWord(Int64(ImmOff)));
        X64_MovRI64(E, REG_RAX, ConstAddr64);
        X64_MovMR64(E, REG_R13, Next3^.ArgA * 8, REG_RAX);
        if ConstAddr64 = 0 then
        begin
          Inc(BlockOps, 6);
          EmitFlushBudget(E, BlockOps, OrigPC + 5);
          LblTrap := EmitAllocTrap(E, vmErrNullPointer, OrigPC + 5);
          X64_JmpLabel(E, LblTrap);
        end
        else
        begin
          EmitNativeLoadFromRax(E, TXScriptIndKind(Next5^.SubOp));
          Inc(BlockOps, 7);
          EmitFlushBudget(E, BlockOps, OrigPC + 6);
          X64_TestRR64(E, REG_RAX, REG_RAX);
          if Next6^.Op = opJz then
            X64_JccLabel(E, CC_E, TargetLabelFor(Next6^.Imm32, OrigPC + 6))
          else
            X64_JccLabel(E, CC_NE, TargetLabelFor(Next6^.Imm32, OrigPC + 6));
        end;
        Inc(FStats.PeepholeFusions);
        Inc(LocalPC, 7);
        Continue;
      end;

      { P_ConstPtrFieldLoad (6 ops): Global struct field path (gMovie.blockunits, gSoundManager.bprocess, gProfile.*)
        PushPtr Base + IntConst32 Off + AddPtrOffset + StoreLocal TmpPtr + LoadLocal TmpPtr + LoadInd }
      if CanFuse5 and (Instr^.Op = opPushPtr) and
         IsIntConst32(Next1, ImmOff) and
         (Next2^.Op = opAddPtrOffset) and
         (Next3^.Op = opStoreLocal) and IsRawLocalSlot(Next3) and
         (Next4^.Op = opLoadLocal) and IsRawLocalSlot(Next4) and (Next4^.ArgA = Next3^.ArgA) and
         (Next5^.Op = opLoadInd) and (TXScriptIndKind(Next5^.SubOp) <> indAnsiString) then
      begin
        ConstAddr64 := Int64(QWord(Instr^.Imm64) + QWord(Int64(ImmOff)));
        X64_MovRI64(E, REG_RAX, ConstAddr64);
        X64_MovMR64(E, REG_R13, Next3^.ArgA * 8, REG_RAX);
        if ConstAddr64 = 0 then
        begin
          Inc(BlockOps, 6);
          EmitFlushBudget(E, BlockOps, OrigPC + 5);
          LblTrap := EmitAllocTrap(E, vmErrNullPointer, OrigPC + 5);
          X64_JmpLabel(E, LblTrap);
        end
        else
        begin
          EmitNativeLoadFromRax(E, TXScriptIndKind(Next5^.SubOp));
          X64_MovMR64(E, REG_R14, 0, REG_RAX);
          X64_AddRI64(E, REG_R14, 8);
          Inc(BlockOps, 6);
        end;
        Inc(FStats.PeepholeFusions);
        Inc(LocalPC, 6);
        Continue;
      end;

      { P_LoadLocalBitTestJmp (6 ops): LoadLocal A + PushInt32 Mask + And + CastInt(indInt32) + PushInt32 0 + JmpIfCmpI(Eq/Ne) }
      if CanFuse5 and (Instr^.Op = opLoadLocal) and IsRawLocalSlot(Instr) and
         (Next1^.Op = opPushInt32) and
         (Next2^.Op = opAnd) and
         (Next3^.Op = opCastInt) and (TXScriptIndKind(Next3^.SubOp) = indInt32) and
         (Next4^.Op = opPushInt32) and (Next4^.Imm32 = 0) and
         (Next5^.Op = opJmpIfCmpI) and
         ((TXScriptCmpOp(Next5^.SubOp) = cmpEq) or (TXScriptCmpOp(Next5^.SubOp) = cmpNe)) then
      begin
        Inc(BlockOps, 6);
        EmitFlushBudget(E, BlockOps, OrigPC + 5);
        X64_MovRM32(E, REG_RAX, REG_R13, Instr^.ArgA * 8);
        X64_TestEaxImm32(E, Next1^.Imm32);
        if TXScriptCmpOp(Next5^.SubOp) = cmpEq then
          X64_JccLabel(E, CC_E, TargetLabelFor(Next5^.Imm32, OrigPC + 5))
        else
          X64_JccLabel(E, CC_NE, TargetLabelFor(Next5^.Imm32, OrigPC + 5));
        Inc(FStats.PeepholeFusions);
        Inc(LocalPC, 6);
        Continue;
      end;

      { P_FieldLoadLocalCmpJmp: LoadLocal Base + IntConst32 Off + AddPtrOffset + LoadInd + PushInt32 K + JmpIfCmpI
        (6 ops -> direct native struct-field test & branch, zero eval stack traffic!) }
      if CanFuse5 and (Instr^.Op = opLoadLocal) and IsRawLocalSlot(Instr) and
         IsIntConst32(Next1, ImmOff) and
         (Next2^.Op = opAddPtrOffset) and
         (Next3^.Op = opLoadInd) and (TXScriptIndKind(Next3^.SubOp) <> indAnsiString) and
         (Next4^.Op = opPushInt32) and (Next5^.Op = opJmpIfCmpI) then
      begin
        LblTrap := EmitAllocTrap(E, vmErrNullPointer, OrigPC + 3);
        X64_MovRM64(E, REG_RAX, REG_R13, Instr^.ArgA * 8);
        if ImmOff <> 0 then
          X64_AddRI64(E, REG_RAX, ImmOff);
        X64_TestRR64(E, REG_RAX, REG_RAX);
        X64_JccLabel(E, CC_E, LblTrap);
        EmitNativeLoadFromRax(E, TXScriptIndKind(Next3^.SubOp));
        Inc(BlockOps, 6);
        EmitFlushBudget(E, BlockOps, OrigPC + 5);
        CC := CmpOpToCC(Next5^.SubOp, IsU32);
        if IsU32 then
        begin
          EmitB(E, $3D);
          EmitD(E, Next4^.Imm32);
        end
        else
          X64_CmpRI64(E, REG_RAX, Next4^.Imm32);
        X64_JccLabel(E, CC, TargetLabelFor(Next5^.Imm32, OrigPC + 5));
        Inc(FStats.PeepholeFusions);
        Inc(LocalPC, 6);
        Continue;
      end;

      { P_FieldLoadLocalStore: LoadLocal Base + IntConst32 Off + AddPtrOffset + LoadInd + StoreLocal Dst
        (5 ops -> direct struct-field load to local, zero eval stack traffic!) }
      if CanFuse4 and (Instr^.Op = opLoadLocal) and IsRawLocalSlot(Instr) and
         IsIntConst32(Next1, ImmOff) and
         (Next2^.Op = opAddPtrOffset) and
         (Next3^.Op = opLoadInd) and (TXScriptIndKind(Next3^.SubOp) <> indAnsiString) and
         (Next4^.Op = opStoreLocal) and IsRawLocalSlot(Next4) then
      begin
        LblTrap := EmitAllocTrap(E, vmErrNullPointer, OrigPC + 3);
        X64_MovRM64(E, REG_RAX, REG_R13, Instr^.ArgA * 8);
        if ImmOff <> 0 then
          X64_AddRI64(E, REG_RAX, ImmOff);
        X64_TestRR64(E, REG_RAX, REG_RAX);
        X64_JccLabel(E, CC_E, LblTrap);
        EmitNativeLoadFromRax(E, TXScriptIndKind(Next3^.SubOp));
        X64_MovMR64(E, REG_R13, Next4^.ArgA * 8, REG_RAX);
        Inc(BlockOps, 5);
        Inc(FStats.PeepholeFusions);
        Inc(LocalPC, 5);
        Continue;
      end;

      { P_FieldLoadLocalBranch: LoadLocal Base + IntConst32 Off + AddPtrOffset + LoadInd + Jz/Jnz
        (5 ops -> direct struct-field bool/int branch, zero eval stack traffic!) }
      if CanFuse4 and (Instr^.Op = opLoadLocal) and IsRawLocalSlot(Instr) and
         IsIntConst32(Next1, ImmOff) and
         (Next2^.Op = opAddPtrOffset) and
         (Next3^.Op = opLoadInd) and (TXScriptIndKind(Next3^.SubOp) <> indAnsiString) and
         ((Next4^.Op = opJz) or (Next4^.Op = opJnz)) then
      begin
        LblTrap := EmitAllocTrap(E, vmErrNullPointer, OrigPC + 3);
        X64_MovRM64(E, REG_RAX, REG_R13, Instr^.ArgA * 8);
        if ImmOff <> 0 then
          X64_AddRI64(E, REG_RAX, ImmOff);
        X64_TestRR64(E, REG_RAX, REG_RAX);
        X64_JccLabel(E, CC_E, LblTrap);
        EmitNativeLoadFromRax(E, TXScriptIndKind(Next3^.SubOp));
        Inc(BlockOps, 5);
        EmitFlushBudget(E, BlockOps, OrigPC + 4);
        X64_TestRR64(E, REG_RAX, REG_RAX);
        if Next4^.Op = opJz then
          X64_JccLabel(E, CC_E, TargetLabelFor(Next4^.Imm32, OrigPC + 4))
        else
          X64_JccLabel(E, CC_NE, TargetLabelFor(Next4^.Imm32, OrigPC + 4));
        Inc(FStats.PeepholeFusions);
        Inc(LocalPC, 5);
        Continue;
      end;

      { P_BitImmCastStore (5 ops): LoadLocal A + PushInt32 K + (And/Or/Xor/AddI/SubI) + CastInt(indInt32) + StoreLocal B
        Matches dsCompiler EmitNarrowForType on 32-bit Integer ALU & bitmask temps! }
      if CanFuse4 and (Instr^.Op = opLoadLocal) and IsRawLocalSlot(Instr) and
         (Next1^.Op = opPushInt32) and
         ((Next2^.Op = opAnd) or (Next2^.Op = opOr) or (Next2^.Op = opXor) or
          (Next2^.Op = opAddI) or (Next2^.Op = opSubI)) and
         (Next3^.Op = opCastInt) and (TXScriptIndKind(Next3^.SubOp) = indInt32) and
         (Next4^.Op = opStoreLocal) and IsRawLocalSlot(Next4) then
      begin
        X64_MovRM64(E, REG_RAX, REG_R13, Instr^.ArgA * 8);
        case Next2^.Op of
          opAnd:  X64_AluRI_64(E, 4, REG_RAX, Next1^.Imm32);
          opOr:   X64_AluRI_64(E, 1, REG_RAX, Next1^.Imm32);
          opXor:  X64_AluRI_64(E, 6, REG_RAX, Next1^.Imm32);
          opAddI: X64_AddRI64(E, REG_RAX, Next1^.Imm32);
          opSubI: X64_SubRI64(E, REG_RAX, Next1^.Imm32);
        end;
        X64_MovSXD_R32(E, REG_RAX, REG_RAX);
        X64_MovMR64(E, REG_R13, Next4^.ArgA * 8, REG_RAX);
        Inc(BlockOps, 5);
        Inc(FStats.PeepholeFusions);
        Inc(LocalPC, 5);
        Continue;
      end;

      { P_FieldLoadLocal: LoadLocal Base + IntConst32 Off + AddPtrOffset + LoadInd
        (4 ops -> direct struct-field push, eliminates intermediate eval stack stalls!) }
      if CanFuse3 and (Instr^.Op = opLoadLocal) and IsRawLocalSlot(Instr) and
         IsIntConst32(Next1, ImmOff) and
         (Next2^.Op = opAddPtrOffset) and
         (Next3^.Op = opLoadInd) and (TXScriptIndKind(Next3^.SubOp) <> indAnsiString) then
      begin
        LblTrap := EmitAllocTrap(E, vmErrNullPointer, OrigPC + 3);
        X64_MovRM64(E, REG_RAX, REG_R13, Instr^.ArgA * 8);
        if ImmOff <> 0 then
          X64_AddRI64(E, REG_RAX, ImmOff);
        X64_TestRR64(E, REG_RAX, REG_RAX);
        X64_JccLabel(E, CC_E, LblTrap);
        EmitNativeLoadFromRax(E, TXScriptIndKind(Next3^.SubOp));
        X64_MovMR64(E, REG_R14, 0, REG_RAX);
        X64_AddRI64(E, REG_R14, 8);
        Inc(BlockOps, 4);
        Inc(FStats.PeepholeFusions);
        Inc(LocalPC, 4);
        Continue;
      end;

      { P_PathStoreTmp (4 ops): LoadLocal Base + IntConst32 Off + AddPtrOffset + StoreLocal TmpPtr
        (dsCompiler vmoBeginPath+vmoContinuePath+vmoEndPath for field write targets & chained paths!) }
      if CanFuse3 and (Instr^.Op = opLoadLocal) and IsRawLocalSlot(Instr) and
         IsIntConst32(Next1, ImmOff) and
         (Next2^.Op = opAddPtrOffset) and
         (Next3^.Op = opStoreLocal) and IsRawLocalSlot(Next3) then
      begin
        X64_MovRM64(E, REG_RAX, REG_R13, Instr^.ArgA * 8);
        if ImmOff <> 0 then
          X64_AddRI64(E, REG_RAX, ImmOff);
        X64_MovMR64(E, REG_R13, Next3^.ArgA * 8, REG_RAX);
        Inc(BlockOps, 4);
        Inc(FStats.PeepholeFusions);
        Inc(LocalPC, 4);
        Continue;
      end;

      { P_StoreLocalValToPtrInd (4 ops): LoadLocal Val + LoadLocal Ptr + Swap + StoreInd
        (dsCompiler EmitStoreValue for struct field writes: arg_obj.lastprogresstime := gametime!) }
      if CanFuse3 and (Instr^.Op = opLoadLocal) and IsRawLocalSlot(Instr) and
         (Next1^.Op = opLoadLocal) and IsRawLocalSlot(Next1) and
         (Next2^.Op = opSwap) and
         (Next3^.Op = opStoreInd) and (TXScriptIndKind(Next3^.SubOp) <> indAnsiString) then
      begin
        LblTrap := EmitAllocTrap(E, vmErrNullPointer, OrigPC + 3);
        X64_MovRM64(E, REG_RAX, REG_R13, Next1^.ArgA * 8);
        X64_TestRR64(E, REG_RAX, REG_RAX);
        X64_JccLabel(E, CC_E, LblTrap);
        X64_MovRM64(E, REG_RCX, REG_R13, Instr^.ArgA * 8);
        EmitNativeStoreRcxToRax(E, TXScriptIndKind(Next3^.SubOp), True);
        Inc(BlockOps, 4);
        Inc(FStats.PeepholeFusions);
        Inc(LocalPC, 4);
        Continue;
      end;

      { P_LoadLocalBitAndJcc (4 ops): LoadLocal A + PushInt32 Mask + And + Jz/Jnz }
      if CanFuse3 and (Instr^.Op = opLoadLocal) and IsRawLocalSlot(Instr) and
         (Next1^.Op = opPushInt32) and
         (Next2^.Op = opAnd) and
         ((Next3^.Op = opJz) or (Next3^.Op = opJnz)) then
      begin
        Inc(BlockOps, 4);
        EmitFlushBudget(E, BlockOps, OrigPC + 3);
        X64_MovRM64(E, REG_RAX, REG_R13, Instr^.ArgA * 8);
        X64_TestRaxImm32(E, Next1^.Imm32);
        if Next3^.Op = opJz then
          X64_JccLabel(E, CC_E, TargetLabelFor(Next3^.Imm32, OrigPC + 3))
        else
          X64_JccLabel(E, CC_NE, TargetLabelFor(Next3^.Imm32, OrigPC + 3));
        Inc(FStats.PeepholeFusions);
        Inc(LocalPC, 4);
        Continue;
      end;

      { P_LoadLocalCmpFJcc (4 ops): LoadLocal A + LoadLocal B + CmpF + Jz/Jnz }
      if CanFuse3 and (Instr^.Op = opLoadLocal) and IsRawLocalSlot(Instr) and
         (Next1^.Op = opLoadLocal) and IsRawLocalSlot(Next1) and
         (Next2^.Op = opCmpF) and
         ((Next3^.Op = opJz) or (Next3^.Op = opJnz)) then
      begin
        Inc(BlockOps, 4);
        EmitFlushBudget(E, BlockOps, OrigPC + 3);
        X64_MovSS_XmmM(E, 0, REG_R13, Instr^.ArgA * 8);
        X64_MovSS_XmmM(E, 1, REG_R13, Next1^.ArgA * 8);
        EmitFloatCmpBranch(Next2^.SubOp, Next3^.Op = opJz,
          TargetLabelFor(Next3^.Imm32, OrigPC + 3));
        Inc(FStats.PeepholeFusions);
        Inc(LocalPC, 4);
        Continue;
      end;

      { P_LoadLocalConstCmpFJcc (4 ops): LoadLocal A + PushFloat F + CmpF + Jz/Jnz }
      if CanFuse3 and (Instr^.Op = opLoadLocal) and IsRawLocalSlot(Instr) and
         (Next1^.Op = opPushFloat) and
         (Next2^.Op = opCmpF) and
         ((Next3^.Op = opJz) or (Next3^.Op = opJnz)) then
      begin
        Inc(BlockOps, 4);
        EmitFlushBudget(E, BlockOps, OrigPC + 3);
        X64_MovSS_XmmM(E, 0, REG_R13, Instr^.ArgA * 8);
        X64_MovRI32_ZExt(E, REG_RAX, Next1^.Imm32);
        X64_MovD_Xmm1_Eax(E);
        EmitFloatCmpBranch(Next2^.SubOp, Next3^.Op = opJz,
          TargetLabelFor(Next3^.Imm32, OrigPC + 3));
        Inc(FStats.PeepholeFusions);
        Inc(LocalPC, 4);
        Continue;
      end;

      { P_ArrLoadCmpJmp: LoadLocal Base + LoadLocal Idx + AddPtrOffset + LoadInd + PushInt32 K + JmpIfCmpI
        (6 ops -> direct native array-element test & branch, zero eval stack traffic!) }
      if CanFuse5 and (Instr^.Op = opLoadLocal) and IsRawLocalSlot(Instr) and
         (Next1^.Op = opLoadLocal) and IsRawLocalSlot(Next1) and
         (Next2^.Op = opAddPtrOffset) and
         (Next3^.Op = opLoadInd) and (TXScriptIndKind(Next3^.SubOp) <> indAnsiString) and
         (Next4^.Op = opPushInt32) and (Next5^.Op = opJmpIfCmpI) then
      begin
        LblTrap := EmitAllocTrap(E, vmErrNullPointer, OrigPC + 3);
        X64_MovRM64(E, REG_RAX, REG_R13, Instr^.ArgA * 8);
        X64_AluRM64(E, $03, REG_RAX, REG_R13, Next1^.ArgA * 8); { add rax, [r13+Idx*8] }
        X64_TestRR64(E, REG_RAX, REG_RAX);
        X64_JccLabel(E, CC_E, LblTrap);
        EmitNativeLoadFromRax(E, TXScriptIndKind(Next3^.SubOp));
        Inc(BlockOps, 6);
        EmitFlushBudget(E, BlockOps, OrigPC + 5);
        CC := CmpOpToCC(Next5^.SubOp, IsU32);
        if IsU32 then
        begin
          { cmp eax, imm32 }
          EmitB(E, $3D);
          EmitD(E, Next4^.Imm32);
        end
        else
          X64_CmpRI64(E, REG_RAX, Next4^.Imm32);
        X64_JccLabel(E, CC, TargetLabelFor(Next5^.Imm32, OrigPC + 5));
        Inc(FStats.PeepholeFusions);
        Inc(LocalPC, 6);
        Continue;
      end;

      { P_ArrIdxShiftLoad: LoadLocal Base + LoadLocal Idx + PushInt32 Sh + Shl + AddPtrOffset + LoadInd
        (6 ops -> direct scaled array load, e.g. Queue[qHead] in BFS!) }
      if CanFuse5 and (Instr^.Op = opLoadLocal) and IsRawLocalSlot(Instr) and
         (Next1^.Op = opLoadLocal) and IsRawLocalSlot(Next1) and
         (Next2^.Op = opPushInt32) and (Next3^.Op = opShl) and
         (Next4^.Op = opAddPtrOffset) and
         (Next5^.Op = opLoadInd) and (TXScriptIndKind(Next5^.SubOp) <> indAnsiString) then
      begin
        LblTrap := EmitAllocTrap(E, vmErrNullPointer, OrigPC + 5);
        X64_MovRM64(E, REG_RCX, REG_R13, Next1^.ArgA * 8);
        if (Next2^.Imm32 and 63) <> 0 then
          X64_ShiftR64_Imm(E, 4, REG_RCX, Byte(Next2^.Imm32 and 63));
        X64_MovRM64(E, REG_RAX, REG_R13, Instr^.ArgA * 8);
        X64_AluRR64(E, $01, REG_RAX, REG_RCX); { add rax, rcx }
        X64_TestRR64(E, REG_RAX, REG_RAX);
        X64_JccLabel(E, CC_E, LblTrap);
        EmitNativeLoadFromRax(E, TXScriptIndKind(Next5^.SubOp));
        X64_MovMR64(E, REG_R14, 0, REG_RAX);
        X64_AddRI64(E, REG_R14, 8);
        Inc(BlockOps, 6);
        Inc(FStats.PeepholeFusions);
        Inc(LocalPC, 6);
        Continue;
      end;

      { P_FMA: LoadLocal A + LoadLocal B + (AddF/SubF/MulF) + PushFloat F + (AddF/SubF/MulF) + StoreLocal C
        (6 ops -> 7 SSE2 instrs, ZERO eval stack traffic & ZERO store-to-load stalls!) }
      if CanFuse5 and (Instr^.Op = opLoadLocal) and IsRawLocalSlot(Instr) and
         (Next1^.Op = opLoadLocal) and IsRawLocalSlot(Next1) and
         (FloatOpToSSE(Next2^.Op) <> 0) and
         (Next3^.Op = opPushFloat) and
         (FloatOpToSSE(Next4^.Op) <> 0) and
         (Next5^.Op = opStoreLocal) and IsRawLocalSlot(Next5) then
      begin
        SSEOp1 := FloatOpToSSE(Next2^.Op);
        SSEOp2 := FloatOpToSSE(Next4^.Op);
        X64_MovSS_XmmM(E, 0, REG_R13, Instr^.ArgA * 8);
        X64_SSE_OpM(E, SSEOp1, 0, REG_R13, Next1^.ArgA * 8);
        X64_MovRI32_ZExt(E, REG_RAX, Next3^.Imm32);
        X64_MovD_Xmm1_Eax(E);
        X64_SSE_OpRR(E, SSEOp2, 0, 1);
        X64_MovSS_MXmm(E, REG_R13, Next5^.ArgA * 8, 0);
        X64_MovMI32_32(E, REG_R13, Next5^.ArgA * 8 + 4, 0);
        Inc(BlockOps, 6);
        Inc(FStats.PeepholeFusions);
        Inc(LocalPC, 6);
        Continue;
      end;

      { P_ArrStore: LoadLocal Base + LoadLocal Idx + AddPtrOffset + LoadLocal Val + StoreInd
        (5 ops -> direct native array store, zero eval stack traffic!) }
      if CanFuse4 and (Instr^.Op = opLoadLocal) and IsRawLocalSlot(Instr) and
         (Next1^.Op = opLoadLocal) and IsRawLocalSlot(Next1) and
         (Next2^.Op = opAddPtrOffset) and
         (Next3^.Op = opLoadLocal) and IsRawLocalSlot(Next3) and
         (Next4^.Op = opStoreInd) and (TXScriptIndKind(Next4^.SubOp) <> indAnsiString) then
      begin
        LblTrap := EmitAllocTrap(E, vmErrNullPointer, OrigPC + 4);
        X64_MovRM64(E, REG_RAX, REG_R13, Instr^.ArgA * 8);
        X64_AluRM64(E, $03, REG_RAX, REG_R13, Next1^.ArgA * 8);
        X64_TestRR64(E, REG_RAX, REG_RAX);
        X64_JccLabel(E, CC_E, LblTrap);
        X64_MovRM64(E, REG_RCX, REG_R13, Next3^.ArgA * 8);
        EmitNativeStoreRcxToRax(E, TXScriptIndKind(Next4^.SubOp), True);
        Inc(BlockOps, 5);
        Inc(FStats.PeepholeFusions);
        Inc(LocalPC, 5);
        Continue;
      end;

      { P_ArrLoadStore: LoadLocal Base + LoadLocal Idx + AddPtrOffset + LoadInd + StoreLocal Dst }
      if CanFuse4 and (Instr^.Op = opLoadLocal) and IsRawLocalSlot(Instr) and
         (Next1^.Op = opLoadLocal) and IsRawLocalSlot(Next1) and
         (Next2^.Op = opAddPtrOffset) and
         (Next3^.Op = opLoadInd) and (TXScriptIndKind(Next3^.SubOp) <> indAnsiString) and
         (Next4^.Op = opStoreLocal) and IsRawLocalSlot(Next4) then
      begin
        LblTrap := EmitAllocTrap(E, vmErrNullPointer, OrigPC + 3);
        X64_MovRM64(E, REG_RAX, REG_R13, Instr^.ArgA * 8);
        X64_AluRM64(E, $03, REG_RAX, REG_R13, Next1^.ArgA * 8);
        X64_TestRR64(E, REG_RAX, REG_RAX);
        X64_JccLabel(E, CC_E, LblTrap);
        EmitNativeLoadFromRax(E, TXScriptIndKind(Next3^.SubOp));
        X64_MovMR64(E, REG_R13, Next4^.ArgA * 8, REG_RAX);
        Inc(BlockOps, 5);
        Inc(FStats.PeepholeFusions);
        Inc(LocalPC, 5);
        Continue;
      end;

      { P_F1: LoadLocal A + LoadLocal B + (AddF/SubF/MulF) + StoreLocal C }
      if CanFuse3 and (Instr^.Op = opLoadLocal) and IsRawLocalSlot(Instr) and
         (Next1^.Op = opLoadLocal) and IsRawLocalSlot(Next1) and
         (FloatOpToSSE(Next2^.Op) <> 0) and
         (Next3^.Op = opStoreLocal) and IsRawLocalSlot(Next3) then
      begin
        X64_MovSS_XmmM(E, 0, REG_R13, Instr^.ArgA * 8);
        X64_SSE_OpM(E, FloatOpToSSE(Next2^.Op), 0, REG_R13, Next1^.ArgA * 8);
        X64_MovD_Eax_Xmm0(E);
        X64_MovMR64(E, REG_R13, Next3^.ArgA * 8, REG_RAX);
        Inc(BlockOps, 4);
        Inc(FStats.PeepholeFusions);
        Inc(LocalPC, 4);
        Continue;
      end;

      { P_F2: LoadLocal A + PushFloat F + (AddF/SubF/MulF) + StoreLocal C }
      if CanFuse3 and (Instr^.Op = opLoadLocal) and IsRawLocalSlot(Instr) and
         (Next1^.Op = opPushFloat) and (FloatOpToSSE(Next2^.Op) <> 0) and
         (Next3^.Op = opStoreLocal) and IsRawLocalSlot(Next3) then
      begin
        X64_MovSS_XmmM(E, 0, REG_R13, Instr^.ArgA * 8);
        X64_MovRI32_ZExt(E, REG_RAX, Next1^.Imm32);
        X64_MovD_Xmm1_Eax(E);
        X64_SSE_OpRR(E, FloatOpToSSE(Next2^.Op), 0, 1);
        X64_MovD_Eax_Xmm0(E);
        X64_MovMR64(E, REG_R13, Next3^.ArgA * 8, REG_RAX);
        Inc(BlockOps, 4);
        Inc(FStats.PeepholeFusions);
        Inc(LocalPC, 4);
        Continue;
      end;

      { P_BitImmStore: LoadLocal A + PushInt32 K + (And/Or/Xor/Shl/Shr) + StoreLocal B
        (4 ops -> 3 x64 instrs! Hits cx := cur and 255; cy := cur shr 8 in BFS!) }
      if CanFuse3 and (Instr^.Op = opLoadLocal) and IsRawLocalSlot(Instr) and
         (Next1^.Op = opPushInt32) and
         ((Next2^.Op = opAnd) or (Next2^.Op = opOr) or (Next2^.Op = opXor) or
          (Next2^.Op = opShl) or (Next2^.Op = opShr)) and
         (Next3^.Op = opStoreLocal) and IsRawLocalSlot(Next3) then
      begin
        X64_MovRM64(E, REG_RAX, REG_R13, Instr^.ArgA * 8);
        case Next2^.Op of
          opAnd: X64_AluRI_64(E, 4, REG_RAX, Next1^.Imm32);
          opOr:  X64_AluRI_64(E, 1, REG_RAX, Next1^.Imm32);
          opXor: X64_AluRI_64(E, 6, REG_RAX, Next1^.Imm32);
          opShl:
            if (Next1^.Imm32 and 63) <> 0 then
              X64_ShiftR64_Imm(E, 4, REG_RAX, Byte(Next1^.Imm32 and 63));
          opShr:
            if (Next1^.Imm32 and 63) <> 0 then
            begin
              if Next2^.SubOp = 0 then
                X64_ShiftR64_Imm(E, 5, REG_RAX, Byte(Next1^.Imm32 and 63))
              else
                X64_ShiftR64_Imm(E, 7, REG_RAX, Byte(Next1^.Imm32 and 63));
            end;
        end;
        X64_MovMR64(E, REG_R13, Next3^.ArgA * 8, REG_RAX);
        Inc(BlockOps, 4);
        Inc(FStats.PeepholeFusions);
        Inc(LocalPC, 4);
        Continue;
      end;

      { P_ArrLoad: LoadLocal Base + LoadLocal Idx + AddPtrOffset + LoadInd }
      if CanFuse3 and (Instr^.Op = opLoadLocal) and IsRawLocalSlot(Instr) and
         (Next1^.Op = opLoadLocal) and IsRawLocalSlot(Next1) and
         (Next2^.Op = opAddPtrOffset) and
         (Next3^.Op = opLoadInd) and (TXScriptIndKind(Next3^.SubOp) <> indAnsiString) then
      begin
        LblTrap := EmitAllocTrap(E, vmErrNullPointer, OrigPC + 3);
        X64_MovRM64(E, REG_RAX, REG_R13, Instr^.ArgA * 8);
        X64_AluRM64(E, $03, REG_RAX, REG_R13, Next1^.ArgA * 8);
        X64_TestRR64(E, REG_RAX, REG_RAX);
        X64_JccLabel(E, CC_E, LblTrap);
        EmitNativeLoadFromRax(E, TXScriptIndKind(Next3^.SubOp));
        X64_MovMR64(E, REG_R14, 0, REG_RAX);
        X64_AddRI64(E, REG_R14, 8);
        Inc(BlockOps, 4);
        Inc(FStats.PeepholeFusions);
        Inc(LocalPC, 4);
        Continue;
      end;

      { P1: LoadLocal A + PushInt32 K + CmpI cmp + Jz/Jnz target (4 ops -> 2 x64 instrs!) }
      if CanFuse3 and (Instr^.Op = opLoadLocal) and IsRawLocalSlot(Instr) and
         (Next1^.Op = opPushInt32) and (Next2^.Op = opCmpI) and
         ((Next3^.Op = opJz) or (Next3^.Op = opJnz)) then
      begin
        Inc(BlockOps, 4);
        EmitFlushBudget(E, BlockOps, OrigPC + 3);
        EmitBranchByCmp(Next2^.SubOp, Next3^.Op = opJz,
          TargetLabelFor(Next3^.Imm32, OrigPC + 3),
          True, Instr^.ArgA * 8, 0, True, Next1^.Imm32);
        Inc(FStats.PeepholeFusions);
        Inc(LocalPC, 4);
        Continue;
      end;

      { P2: LoadLocal A + LoadLocal B + CmpI cmp + Jz/Jnz target (4 ops -> 3 x64 instrs!) }
      if CanFuse3 and (Instr^.Op = opLoadLocal) and IsRawLocalSlot(Instr) and
         (Next1^.Op = opLoadLocal) and IsRawLocalSlot(Next1) and
         (Next2^.Op = opCmpI) and ((Next3^.Op = opJz) or (Next3^.Op = opJnz)) then
      begin
        Inc(BlockOps, 4);
        EmitFlushBudget(E, BlockOps, OrigPC + 3);
        EmitBranchByCmp(Next2^.SubOp, Next3^.Op = opJz,
          TargetLabelFor(Next3^.Imm32, OrigPC + 3),
          True, Instr^.ArgA * 8, Next1^.ArgA * 8, False, 0);
        Inc(FStats.PeepholeFusions);
        Inc(LocalPC, 4);
        Continue;
      end;

      { P3: LoadLocal A + PushInt32 K + AddI/SubI + StoreLocal B (4 ops -> 1..3 x64 instrs!) }
      if CanFuse3 and (Instr^.Op = opLoadLocal) and IsRawLocalSlot(Instr) and
         (Next1^.Op = opPushInt32) and
         ((Next2^.Op = opAddI) or (Next2^.Op = opSubI)) and
         (Next3^.Op = opStoreLocal) and IsRawLocalSlot(Next3) then
      begin
        LocalDisp := Instr^.ArgA * 8;
        LocalDisp2 := Next3^.ArgA * 8;
        if LocalDisp = LocalDisp2 then
        begin
          if Next2^.Op = opAddI then
            X64_AddMI64(E, REG_R13, LocalDisp, Next1^.Imm32)
          else
            X64_SubMI64(E, REG_R13, LocalDisp, Next1^.Imm32);
        end
        else
        begin
          X64_MovRM64(E, REG_RAX, REG_R13, LocalDisp);
          if Next2^.Op = opAddI then
            X64_AddRI64(E, REG_RAX, Next1^.Imm32)
          else
            X64_SubRI64(E, REG_RAX, Next1^.Imm32);
          X64_MovMR64(E, REG_R13, LocalDisp2, REG_RAX);
        end;
        Inc(BlockOps, 4);
        Inc(FStats.PeepholeFusions);
        Inc(LocalPC, 4);
        Continue;
      end;

      { P4: LoadLocal A + LoadLocal B + AddI/SubI + StoreLocal C (4 ops -> 3 x64 instrs!) }
      if CanFuse3 and (Instr^.Op = opLoadLocal) and IsRawLocalSlot(Instr) and
         (Next1^.Op = opLoadLocal) and IsRawLocalSlot(Next1) and
         ((Next2^.Op = opAddI) or (Next2^.Op = opSubI)) and
         (Next3^.Op = opStoreLocal) and IsRawLocalSlot(Next3) then
      begin
        LocalDisp := Instr^.ArgA * 8;
        LocalDisp2 := Next1^.ArgA * 8;
        LocalDisp3 := Next3^.ArgA * 8;
        X64_MovRM64(E, REG_RAX, REG_R13, LocalDisp);
        if Next2^.Op = opAddI then
          X64_AluRM64(E, $03, REG_RAX, REG_R13, LocalDisp2) { add rax, [r13+Disp2] }
        else
          X64_AluRM64(E, $2B, REG_RAX, REG_R13, LocalDisp2); { sub rax, [r13+Disp2] }
        X64_MovMR64(E, REG_R13, LocalDisp3, REG_RAX);
        Inc(BlockOps, 4);
        Inc(FStats.PeepholeFusions);
        Inc(LocalPC, 4);
        Continue;
      end;

      { P5: LoadLocal A + PushInt32 K + JmpIfCmpI (3 ops -> 2 x64 instrs!) }
      if CanFuse2 and (Instr^.Op = opLoadLocal) and IsRawLocalSlot(Instr) and
         (Next1^.Op = opPushInt32) and (Next2^.Op = opJmpIfCmpI) then
      begin
        Inc(BlockOps, 3);
        EmitFlushBudget(E, BlockOps, OrigPC + 2);
        EmitBranchByCmp(Next2^.SubOp, False,
          TargetLabelFor(Next2^.Imm32, OrigPC + 2),
          True, Instr^.ArgA * 8, 0, True, Next1^.Imm32);
        Inc(FStats.PeepholeFusions);
        Inc(LocalPC, 3);
        Continue;
      end;

      { P6: LoadLocal A + LoadLocal B + JmpIfCmpI (3 ops -> 3 x64 instrs!) }
      if CanFuse2 and (Instr^.Op = opLoadLocal) and IsRawLocalSlot(Instr) and
         (Next1^.Op = opLoadLocal) and IsRawLocalSlot(Next1) and
         (Next2^.Op = opJmpIfCmpI) then
      begin
        Inc(BlockOps, 3);
        EmitFlushBudget(E, BlockOps, OrigPC + 2);
        EmitBranchByCmp(Next2^.SubOp, False,
          TargetLabelFor(Next2^.Imm32, OrigPC + 2),
          True, Instr^.ArgA * 8, Next1^.ArgA * 8, False, 0);
        Inc(FStats.PeepholeFusions);
        Inc(LocalPC, 3);
        Continue;
      end;

      { P7: PushInt32 K + StoreLocal A (2 ops -> 1 x64 instr!) }
      if CanFuse1 and (Instr^.Op = opPushInt32) and
         (Next1^.Op = opStoreLocal) and IsRawLocalSlot(Next1) then
      begin
        X64_MovMI32_64(E, REG_R13, Next1^.ArgA * 8, Instr^.Imm32);
        Inc(BlockOps, 2);
        Inc(FStats.PeepholeFusions);
        Inc(LocalPC, 2);
        Continue;
      end;

      { P8: LoadLocal A + StoreLocal B (2 ops -> 2 x64 instrs!) }
      if CanFuse1 and (Instr^.Op = opLoadLocal) and IsRawLocalSlot(Instr) and
         (Next1^.Op = opStoreLocal) and IsRawLocalSlot(Next1) then
      begin
        if Instr^.ArgA <> Next1^.ArgA then
        begin
          X64_MovRM64(E, REG_RAX, REG_R13, Instr^.ArgA * 8);
          X64_MovMR64(E, REG_R13, Next1^.ArgA * 8, REG_RAX);
        end;
        Inc(BlockOps, 2);
        Inc(FStats.PeepholeFusions);
        Inc(LocalPC, 2);
        Continue;
      end;

      { P_LoadLocalIndCmpJmp (4 ops): LoadLocal Ptr + LoadInd + IntConst32 K + JmpIfCmpI }
      if CanFuse3 and (Instr^.Op = opLoadLocal) and IsRawLocalSlot(Instr) and
         (Next1^.Op = opLoadInd) and (TXScriptIndKind(Next1^.SubOp) <> indAnsiString) and
         IsIntConst32(Next2, ImmVal2) and (Next3^.Op = opJmpIfCmpI) then
      begin
        LblTrap := EmitAllocTrap(E, vmErrNullPointer, OrigPC + 1);
        X64_MovRM64(E, REG_RAX, REG_R13, Instr^.ArgA * 8);
        X64_TestRR64(E, REG_RAX, REG_RAX);
        X64_JccLabel(E, CC_E, LblTrap);
        EmitNativeLoadFromRax(E, TXScriptIndKind(Next1^.SubOp));
        Inc(BlockOps, 4);
        EmitFlushBudget(E, BlockOps, OrigPC + 3);
        CC := CmpOpToCC(Next3^.SubOp, IsU32);
        if IsU32 then
        begin
          EmitB(E, $3D);
          EmitD(E, ImmVal2);
        end
        else
          X64_CmpRI64(E, REG_RAX, ImmVal2);
        X64_JccLabel(E, CC, TargetLabelFor(Next3^.Imm32, OrigPC + 3));
        Inc(FStats.PeepholeFusions);
        Inc(LocalPC, 4);
        Continue;
      end;

      { P_LoadLocalIndStore (3 ops): LoadLocal Ptr + LoadInd + StoreLocal Dst }
      if CanFuse2 and (Instr^.Op = opLoadLocal) and IsRawLocalSlot(Instr) and
         (Next1^.Op = opLoadInd) and (TXScriptIndKind(Next1^.SubOp) <> indAnsiString) and
         (Next2^.Op = opStoreLocal) and IsRawLocalSlot(Next2) then
      begin
        LblTrap := EmitAllocTrap(E, vmErrNullPointer, OrigPC + 1);
        X64_MovRM64(E, REG_RAX, REG_R13, Instr^.ArgA * 8);
        X64_TestRR64(E, REG_RAX, REG_RAX);
        X64_JccLabel(E, CC_E, LblTrap);
        EmitNativeLoadFromRax(E, TXScriptIndKind(Next1^.SubOp));
        X64_MovMR64(E, REG_R13, Next2^.ArgA * 8, REG_RAX);
        Inc(BlockOps, 3);
        Inc(FStats.PeepholeFusions);
        Inc(LocalPC, 3);
        Continue;
      end;

      { P_LoadLocalIndBranch (3 ops): LoadLocal Ptr + LoadInd + Jz/Jnz }
      if CanFuse2 and (Instr^.Op = opLoadLocal) and IsRawLocalSlot(Instr) and
         (Next1^.Op = opLoadInd) and (TXScriptIndKind(Next1^.SubOp) <> indAnsiString) and
         ((Next2^.Op = opJz) or (Next2^.Op = opJnz)) then
      begin
        LblTrap := EmitAllocTrap(E, vmErrNullPointer, OrigPC + 1);
        X64_MovRM64(E, REG_RAX, REG_R13, Instr^.ArgA * 8);
        X64_TestRR64(E, REG_RAX, REG_RAX);
        X64_JccLabel(E, CC_E, LblTrap);
        EmitNativeLoadFromRax(E, TXScriptIndKind(Next1^.SubOp));
        Inc(BlockOps, 3);
        EmitFlushBudget(E, BlockOps, OrigPC + 2);
        X64_TestRR64(E, REG_RAX, REG_RAX);
        if Next2^.Op = opJz then
          X64_JccLabel(E, CC_E, TargetLabelFor(Next2^.Imm32, OrigPC + 2))
        else
          X64_JccLabel(E, CC_NE, TargetLabelFor(Next2^.Imm32, OrigPC + 2));
        Inc(FStats.PeepholeFusions);
        Inc(LocalPC, 3);
        Continue;
      end;

      { P_StoreLocalPtrInd (3 ops): LoadLocal Ptr + Swap + StoreInd
        Eliminates opSwap + StackKindsPtr check on struct field writes with computed RHS! }
      if CanFuse2 and (Instr^.Op = opLoadLocal) and IsRawLocalSlot(Instr) and
         (Next1^.Op = opSwap) and
         (Next2^.Op = opStoreInd) and (TXScriptIndKind(Next2^.SubOp) <> indAnsiString) then
      begin
        LblTrap := EmitAllocTrap(E, vmErrNullPointer, OrigPC + 2);
        X64_MovRM64(E, REG_RAX, REG_R13, Instr^.ArgA * 8);
        X64_TestRR64(E, REG_RAX, REG_RAX);
        X64_JccLabel(E, CC_E, LblTrap);
        X64_SubRI64(E, REG_R14, 8);
        X64_MovRM64(E, REG_RCX, REG_R14, 0);
        EmitNativeStoreRcxToRax(E, TXScriptIndKind(Next2^.SubOp), True);
        Inc(BlockOps, 3);
        Inc(FStats.PeepholeFusions);
        Inc(LocalPC, 3);
        Continue;
      end;

      { P_LoadLocalInd (2 ops): LoadLocal Ptr + LoadInd (eliminates intermediate eval stack write/read!) }
      if CanFuse1 and (Instr^.Op = opLoadLocal) and IsRawLocalSlot(Instr) and
         (Next1^.Op = opLoadInd) and (TXScriptIndKind(Next1^.SubOp) <> indAnsiString) then
      begin
        LblTrap := EmitAllocTrap(E, vmErrNullPointer, OrigPC + 1);
        X64_MovRM64(E, REG_RAX, REG_R13, Instr^.ArgA * 8);
        X64_TestRR64(E, REG_RAX, REG_RAX);
        X64_JccLabel(E, CC_E, LblTrap);
        EmitNativeLoadFromRax(E, TXScriptIndKind(Next1^.SubOp));
        X64_MovMR64(E, REG_R14, 0, REG_RAX);
        X64_AddRI64(E, REG_R14, 8);
        Inc(BlockOps, 2);
        Inc(FStats.PeepholeFusions);
        Inc(LocalPC, 2);
        Continue;
      end;

      { P_LoadLocalFloatOp (2 ops): LoadLocal A + AddF/SubF/MulF (direct SSE2 mem operand!) }
      if CanFuse1 and (Instr^.Op = opLoadLocal) and IsRawLocalSlot(Instr) and
         (FloatOpToSSE(Next1^.Op) <> 0) then
      begin
        X64_MovSS_XmmM(E, 0, REG_R14, -8);
        X64_SSE_OpM(E, FloatOpToSSE(Next1^.Op), 0, REG_R13, Instr^.ArgA * 8);
        X64_MovD_Eax_Xmm0(E);
        X64_MovMR64(E, REG_R14, -8, REG_RAX);
        Inc(BlockOps, 2);
        Inc(FStats.PeepholeFusions);
        Inc(LocalPC, 2);
        Continue;
      end;

      { P10: LoadLocal A + AddI/SubI/AddPtrOffset (2 ops -> 2 x64 instrs!) }
      if CanFuse1 and (Instr^.Op = opLoadLocal) and IsRawLocalSlot(Instr) and
         ((Next1^.Op = opAddI) or (Next1^.Op = opSubI) or (Next1^.Op = opAddPtrOffset)) then
      begin
        X64_MovRM64(E, REG_RAX, REG_R13, Instr^.ArgA * 8);
        if Next1^.Op = opSubI then
          X64_AluMR64(E, $29, REG_R14, -8, REG_RAX) { sub [r14-8], rax }
        else
          X64_AluMR64(E, $01, REG_R14, -8, REG_RAX); { add [r14-8], rax }
        Inc(BlockOps, 2);
        Inc(FStats.PeepholeFusions);
        Inc(LocalPC, 2);
        Continue;
      end;
    end;

    { Stack-only numeric peepholes: 100% safe EVEN when MayUseStrings = True! }
    { P_IntConstToFloatCmpJcc (4 ops): PushInt32 K + IntToFloat + CmpF + Jz/Jnz
      (e.g. arg_obj.attackdelay > 0, arg_obj.hp <= 0, searchdeltatime >= 0!) }
    if CanFuse3 and (Instr^.Op = opPushInt32) and (Next1^.Op = opIntToFloat) and
       (Next2^.Op = opCmpF) and ((Next3^.Op = opJz) or (Next3^.Op = opJnz)) then
    begin
      TmpSingle := Instr^.Imm32;
      FloatBits := PInt32JIT(@TmpSingle)^;
      Inc(BlockOps, 4);
      EmitFlushBudget(E, BlockOps, OrigPC + 3);
      X64_SubRI64(E, REG_R14, 8);
      X64_MovSS_XmmM(E, 0, REG_R14, 0);
      X64_MovRI32_ZExt(E, REG_RAX, FloatBits);
      X64_MovD_Xmm1_Eax(E);
      EmitFloatCmpBranch(Next2^.SubOp, Next3^.Op = opJz,
        TargetLabelFor(Next3^.Imm32, OrigPC + 3));
      Inc(FStats.PeepholeFusions);
      Inc(LocalPC, 4);
      Continue;
    end;

    { P_PushFloatCmpJcc (3 ops): PushFloat F + CmpF + Jz/Jnz (e.g. standtime > 0.002, delta < -0.45!) }
    if CanFuse2 and (Instr^.Op = opPushFloat) and (Next1^.Op = opCmpF) and
       ((Next2^.Op = opJz) or (Next2^.Op = opJnz)) then
    begin
      Inc(BlockOps, 3);
      EmitFlushBudget(E, BlockOps, OrigPC + 2);
      X64_SubRI64(E, REG_R14, 8);
      X64_MovSS_XmmM(E, 0, REG_R14, 0);
      X64_MovRI32_ZExt(E, REG_RAX, Instr^.Imm32);
      X64_MovD_Xmm1_Eax(E);
      EmitFloatCmpBranch(Next1^.SubOp, Next2^.Op = opJz,
        TargetLabelFor(Next2^.Imm32, OrigPC + 2));
      Inc(FStats.PeepholeFusions);
      Inc(LocalPC, 3);
      Continue;
    end;

    { P_ConstPtrOff (3 ops): PushPtr Base + IntConst32 Off + AddPtrOffset (compile-time folded!) }
    if CanFuse2 and (Instr^.Op = opPushPtr) and IsIntConst32(Next1, ImmOff) and
       (Next2^.Op = opAddPtrOffset) then
    begin
      ConstAddr64 := Int64(QWord(Instr^.Imm64) + QWord(Int64(ImmOff)));
      if (ConstAddr64 >= Low(Int32)) and (ConstAddr64 <= High(Int32)) then
        X64_MovMI32_64(E, REG_R14, 0, Int32(ConstAddr64))
      else
      begin
        X64_MovRI64(E, REG_RAX, ConstAddr64);
        X64_MovMR64(E, REG_R14, 0, REG_RAX);
      end;
      X64_AddRI64(E, REG_R14, 8);
      Inc(BlockOps, 3);
      Inc(FStats.PeepholeFusions);
      Inc(LocalPC, 3);
      Continue;
    end;

    { P_MulAddPtrOffset (3 ops): IntConst32 Stride + MulI + AddPtrOffset (array stride indexing!) }
    if CanFuse2 and IsIntConst32(Instr, ImmVal2) and (Next1^.Op = opMulI) and
       (Next2^.Op = opAddPtrOffset) then
    begin
      X64_SubRI64(E, REG_R14, 8);
      if ImmVal2 <> 0 then
      begin
        if ImmVal2 = 1 then
          X64_MovRM64(E, REG_RAX, REG_R14, 0)
        else if IsPowerOf2Imm(ImmVal2, ShiftPow) then
        begin
          X64_MovRM64(E, REG_RAX, REG_R14, 0);
          X64_ShiftR64_Imm(E, 4, REG_RAX, ShiftPow);
        end
        else
          X64_ImulRMI64(E, REG_RAX, REG_R14, 0, ImmVal2);
        X64_AluMR64(E, $01, REG_R14, -8, REG_RAX); { add [r14-8], rax }
      end;
      Inc(BlockOps, 3);
      Inc(FStats.PeepholeFusions);
      Inc(LocalPC, 3);
      Continue;
    end;

    { P_PtrOffLoad: IntConst32 Off + AddPtrOffset + LoadInd (3 ops -> 5 x64 instrs, zero extra stack traffic!) }
    if CanFuse2 and IsIntConst32(Instr, ImmOff) and (Next1^.Op = opAddPtrOffset) and
       (Next2^.Op = opLoadInd) and (TXScriptIndKind(Next2^.SubOp) <> indAnsiString) then
    begin
      LblTrap := EmitAllocTrap(E, vmErrNullPointer, OrigPC + 2);
      X64_MovRM64(E, REG_RAX, REG_R14, -8);
      if ImmOff <> 0 then
        X64_AddRI64(E, REG_RAX, ImmOff);
      X64_TestRR64(E, REG_RAX, REG_RAX);
      X64_JccLabel(E, CC_E, LblTrap);
      EmitNativeLoadFromRax(E, TXScriptIndKind(Next2^.SubOp));
      X64_MovMR64(E, REG_R14, -8, REG_RAX);
      Inc(BlockOps, 3);
      Inc(FStats.PeepholeFusions);
      Inc(LocalPC, 3);
      Continue;
    end;

    { P_PushIntJmpIfCmpI (2 ops): (IntConst32 K or PushPtr 0) + JmpIfCmpI
      (hits dsCompiler boolean if-tests: PushInt32 0 + JmpIfCmpI and nil pointer tests!) }
    if CanFuse1 and (Next1^.Op = opJmpIfCmpI) and
       (IsIntConst32(Instr, ImmVal2) or ((Instr^.Op = opPushPtr) and (Instr^.Imm64 = 0))) then
    begin
      if Instr^.Op = opPushPtr then
        ImmVal2 := 0;
      Inc(BlockOps, 2);
      EmitFlushBudget(E, BlockOps, OrigPC + 1);
      CC := CmpOpToCC(Next1^.SubOp, IsU32);
      X64_SubRI64(E, REG_R14, 8);
      if IsU32 then
        X64_CmpMI32(E, REG_R14, 0, ImmVal2)
      else
        X64_CmpMI64(E, REG_R14, 0, ImmVal2);
      X64_JccLabel(E, CC, TargetLabelFor(Next1^.Imm32, OrigPC + 1));
      Inc(FStats.PeepholeFusions);
      Inc(LocalPC, 2);
      Continue;
    end;

    { P_IntConstToFloat (2 ops): PushInt32 K + IntToFloat -> compile-time Single constant! }
    if CanFuse1 and (Instr^.Op = opPushInt32) and (Next1^.Op = opIntToFloat) then
    begin
      TmpSingle := Instr^.Imm32;
      FloatBits := PInt32JIT(@TmpSingle)^;
      X64_MovRI32_ZExt(E, REG_RAX, FloatBits);
      X64_MovMR64(E, REG_R14, 0, REG_RAX);
      X64_AddRI64(E, REG_R14, 8);
      Inc(BlockOps, 2);
      Inc(FStats.PeepholeFusions);
      Inc(LocalPC, 2);
      Continue;
    end;

    { P9: IntConst32 K + AddI/SubI/MulI/Shl/Shr/AddPtrOffset/And/Or/Xor (2 ops -> 0..2 x64 instrs!) }
    if CanFuse1 and IsIntConst32(Instr, ImmVal2) and
       ((Next1^.Op = opAddI) or (Next1^.Op = opSubI) or (Next1^.Op = opMulI) or
        (Next1^.Op = opShl) or (Next1^.Op = opShr) or (Next1^.Op = opAddPtrOffset) or
        (Next1^.Op = opAnd) or (Next1^.Op = opOr) or (Next1^.Op = opXor)) then
    begin
      case Next1^.Op of
        opAddI, opAddPtrOffset:
          if ImmVal2 <> 0 then
            X64_AddMI64(E, REG_R14, -8, ImmVal2);
        opSubI:
          if ImmVal2 <> 0 then
            X64_SubMI64(E, REG_R14, -8, ImmVal2);
        opAnd: X64_AluMI_64(E, 4, REG_R14, -8, ImmVal2);
        opOr:  X64_AluMI_64(E, 1, REG_R14, -8, ImmVal2);
        opXor: X64_AluMI_64(E, 6, REG_R14, -8, ImmVal2);
        opMulI:
          if ImmVal2 = 0 then
            X64_MovMI32_64(E, REG_R14, -8, 0)
          else if ImmVal2 <> 1 then
          begin
            if IsPowerOf2Imm(ImmVal2, ShiftPow) then
              X64_ShiftM64_Imm(E, 4, REG_R14, -8, ShiftPow)
            else
            begin
              X64_ImulRMI64(E, REG_RAX, REG_R14, -8, ImmVal2);
              X64_MovMR64(E, REG_R14, -8, REG_RAX);
            end;
          end;
        opShl:
          if (ImmVal2 and 63) <> 0 then
            X64_ShiftM64_Imm(E, 4, REG_R14, -8, Byte(ImmVal2 and 63));
        opShr:
          if (ImmVal2 and 63) <> 0 then
          begin
            if Next1^.SubOp = 0 then
              X64_ShiftM64_Imm(E, 5, REG_R14, -8, Byte(ImmVal2 and 63))
            else
              X64_ShiftM64_Imm(E, 7, REG_R14, -8, Byte(ImmVal2 and 63));
          end;
      end;
      Inc(BlockOps, 2);
      Inc(FStats.PeepholeFusions);
      Inc(LocalPC, 2);
      Continue;
    end;

    { P_CmpFJcc: CmpF + Jz/Jnz (2 ops -> direct SSE2 ucomiss + jcc with exact IEEE-754 NaN semantics!) }
    if CanFuse1 and (Instr^.Op = opCmpF) and
       ((Next1^.Op = opJz) or (Next1^.Op = opJnz)) then
    begin
      Inc(BlockOps, 2);
      EmitFlushBudget(E, BlockOps, OrigPC + 1);
      X64_SubRI64(E, REG_R14, 16);
      X64_MovSS_XmmM(E, 0, REG_R14, 0);
      X64_MovSS_XmmM(E, 1, REG_R14, 8);
      EmitFloatCmpBranch(Instr^.SubOp, Next1^.Op = opJz,
        TargetLabelFor(Next1^.Imm32, OrigPC + 1));
      Inc(FStats.PeepholeFusions);
      Inc(LocalPC, 2);
      Continue;
    end;

    { P_F5: PushFloat F + AddF/SubF/MulF }
    if CanFuse1 and (Instr^.Op = opPushFloat) and (FloatOpToSSE(Next1^.Op) <> 0) then
    begin
      X64_MovSS_XmmM(E, 0, REG_R14, -8);
      X64_MovRI32_ZExt(E, REG_RAX, Instr^.Imm32);
      X64_MovD_Xmm1_Eax(E);
      X64_SSE_OpRR(E, FloatOpToSSE(Next1^.Op), 0, 1);
      X64_MovD_Eax_Xmm0(E);
      X64_MovMR64(E, REG_R14, -8, REG_RAX);
      Inc(BlockOps, 2);
      Inc(FStats.PeepholeFusions);
      Inc(LocalPC, 2);
      Continue;
    end;

    { P11: CmpI + Jz/Jnz (2 ops -> 4 x64 instrs!) }
    if CanFuse1 and (Instr^.Op = opCmpI) and
       ((Next1^.Op = opJz) or (Next1^.Op = opJnz)) then
    begin
      Inc(BlockOps, 2);
      EmitFlushBudget(E, BlockOps, OrigPC + 1);
      EmitBranchByCmp(Instr^.SubOp, Next1^.Op = opJz,
        TargetLabelFor(Next1^.Imm32, OrigPC + 1),
        False, 0, 0, False, 0);
      Inc(FStats.PeepholeFusions);
      Inc(LocalPC, 2);
      Continue;
    end;

    {---------------------------------------------------------------------------
      Standard Single-Opcode Native Codegen (All 57 Opcodes)
    ---------------------------------------------------------------------------}
    Inc(BlockOps);

    case Instr^.Op of
      {--- Control & Stack Maintenance ---}
      opNop:
        ;

      opHalt:
        begin
          EmitFlushBudget(E, BlockOps, OrigPC);
          X64_MovMI8(E, REG_R12, gCtxOff.Halted, 1);
          X64_JmpLabel(E, LblNormalRet);
        end;

      opPop:
        begin
          if not MayUseStrings then
            X64_SubRI64(E, REG_R14, 8)
          else
          begin
            { Inline fast path for raw stack slots; out-of-line cold stub for AnsiStrings! }
            LblResume := EmitAllocLabel(E);
            LblSlow := EmitAllocColdHelper(E, @JITHelper_PopStr, 2, OrigPC, 0, 0, 0, LblResume);
            X64_MovRR64(E, REG_RDX, REG_R14);
            X64_AluRR64(E, $29, REG_RDX, REG_RDI); { sub rdx, rdi }
            X64_JccLabel(E, CC_E, LblSlow);        { underflow -> cold helper }
            X64_ShrR64_Imm(E, REG_RDX, 3);
            X64_AluRM64(E, $03, REG_RDX, REG_R12, gCtxOff.StackKindsPtr);
            X64_CmpMI8(E, REG_RDX, -1, 0);
            X64_JccLabel(E, CC_NE, LblSlow);
            X64_SubRI64(E, REG_R14, 8);
            EmitBindLabel(E, LblResume);
          end;
        end;

      opDup:
        begin
          if not MayUseStrings then
          begin
            X64_MovRM64(E, REG_RAX, REG_R14, -8);
            X64_MovMR64(E, REG_R14, 0, REG_RAX);
            X64_AddRI64(E, REG_R14, 8);
          end
          else
          begin
            LblResume := EmitAllocLabel(E);
            LblSlow := EmitAllocColdHelper(E, @JITHelper_DupStr, 2, OrigPC, 0, 0, 0, LblResume);
            X64_MovRR64(E, REG_RDX, REG_R14);
            X64_AluRR64(E, $29, REG_RDX, REG_RDI);
            X64_JccLabel(E, CC_E, LblSlow);
            X64_ShrR64_Imm(E, REG_RDX, 3);
            X64_AluRM64(E, $03, REG_RDX, REG_R12, gCtxOff.StackKindsPtr);
            X64_CmpMI8(E, REG_RDX, -1, 0);
            X64_JccLabel(E, CC_NE, LblSlow);
            X64_MovRM64(E, REG_RAX, REG_R14, -8);
            X64_MovMR64(E, REG_R14, 0, REG_RAX);
            X64_AddRI64(E, REG_R14, 8);
            EmitBindLabel(E, LblResume);
          end;
        end;

      opSwap:
        begin
          if not MayUseStrings then
          begin
            X64_MovRM64(E, REG_RAX, REG_R14, -8);
            X64_MovRM64(E, REG_RCX, REG_R14, -16);
            X64_MovMR64(E, REG_R14, -8, REG_RCX);
            X64_MovMR64(E, REG_R14, -16, REG_RAX);
          end
          else
          begin
            { Hot for indirect array/field stores (EmitLoadAddress + opSwap + opStoreInd)
              inside string-using functions like DoGenerate/texturemap! }
            LblResume := EmitAllocLabel(E);
            LblSlow := EmitAllocColdHelper(E, @JITHelper_SwapStr, 2, OrigPC, 0, 0, 0, LblResume);
            X64_MovRR64(E, REG_RDX, REG_R14);
            X64_AluRR64(E, $29, REG_RDX, REG_RDI);
            X64_CmpRI64(E, REG_RDX, 16);
            X64_JccLabel(E, CC_B, LblSlow);
            X64_ShrR64_Imm(E, REG_RDX, 3);
            X64_AluRM64(E, $03, REG_RDX, REG_R12, gCtxOff.StackKindsPtr);
            X64_MovZX_M16(E, REG_RAX, REG_RDX, -2);
            X64_TestRR32(E, REG_RAX, REG_RAX);
            X64_JccLabel(E, CC_NE, LblSlow);
            X64_MovRM64(E, REG_RAX, REG_R14, -8);
            X64_MovRM64(E, REG_RCX, REG_R14, -16);
            X64_MovMR64(E, REG_R14, -8, REG_RCX);
            X64_MovMR64(E, REG_R14, -16, REG_RAX);
            EmitBindLabel(E, LblResume);
          end;
        end;

      {--- Constants ---}
      opPushInt32:
        begin
          X64_MovMI32_64(E, REG_R14, 0, Instr^.Imm32);
          X64_AddRI64(E, REG_R14, 8);
        end;

      opPushInt64, opPushPtr:
        begin
          if (Instr^.Imm64 >= Low(Int32)) and (Instr^.Imm64 <= High(Int32)) then
            X64_MovMI32_64(E, REG_R14, 0, Int32(Instr^.Imm64))
          else
          begin
            X64_MovRI64(E, REG_RAX, Instr^.Imm64);
            X64_MovMR64(E, REG_R14, 0, REG_RAX);
          end;
          X64_AddRI64(E, REG_R14, 8);
        end;

      opPushFloat:
        begin
          { CRITICAL: zero-extend IEEE-754 Single 32-bit pattern into 64-bit slot! }
          X64_MovRI32_ZExt(E, REG_RAX, Instr^.Imm32);
          X64_MovMR64(E, REG_R14, 0, REG_RAX);
          X64_AddRI64(E, REG_R14, 8);
        end;

      opPushStr:
        EmitCallHelper(E, @JITHelper_PushStr, 3, OrigPC, Instr^.Imm32);

      {--- Locals, Globals, Indirect & Var-Params ---}
      opLoadLocal:
        begin
          if IsSimpleLocalSlot(Instr, FuncLocalCount) then
          begin
            if not LocalMayBeStr[Instr^.ArgA] then
            begin
              X64_MovRM64(E, REG_RAX, REG_R13, Instr^.ArgA * 8);
              X64_MovMR64(E, REG_R14, 0, REG_RAX);
              X64_AddRI64(E, REG_R14, 8);
            end
            else
            begin
              { Inline 6-instr fast path for raw locals inside string-using functions!
                Out-of-line cold stub handles AnsiString locals with zero hot icache bloat. }
              LblResume := EmitAllocLabel(E);
              LblSlow := EmitAllocColdHelper(E, @JITHelper_LoadLocalSlow, 4,
                OrigPC, Instr^.ArgA, 0, 0, LblResume);
              X64_MovRM64(E, REG_RCX, REG_R12, gCtxOff.CurLocalKindsPtr);
              X64_CmpMI8(E, REG_RCX, Instr^.ArgA, 0);
              X64_JccLabel(E, CC_NE, LblSlow);
              X64_MovRM64(E, REG_RAX, REG_R13, Instr^.ArgA * 8);
              X64_MovMR64(E, REG_R14, 0, REG_RAX);
              X64_AddRI64(E, REG_R14, 8);
              EmitBindLabel(E, LblResume);
            end;
          end
          else
            EmitCallHelper(E, @JITHelper_LoadLocalSlow, 4, OrigPC, Instr^.ArgA, Instr^.SubOp);
        end;

      opStoreLocal:
        begin
          if IsSimpleLocalSlot(Instr, FuncLocalCount) then
          begin
            if (not MayUseStrings) or
               ((not LocalMayBeStr[Instr^.ArgA]) and (LocalPC > 0) and
                (not IsJumpTarget[LocalPC]) and
                (IsProvablyRawInstrEx(@M.FCode[OrigPC - 1]) or
                 ((M.FCode[OrigPC - 1].Op = opLoadLocal) and IsRawLocalSlot(@M.FCode[OrigPC - 1])))) then
            begin
              X64_SubRI64(E, REG_R14, 8);
              X64_MovRM64(E, REG_RAX, REG_R14, 0);
              X64_MovMR64(E, REG_R13, Instr^.ArgA * 8, REG_RAX);
            end
            else
            begin
              { Inline fast path when BOTH stack top and target local are raw (non-string)! }
              LblResume := EmitAllocLabel(E);
              LblSlow := EmitAllocColdHelper(E, @JITHelper_StoreLocalSlow, 4,
                OrigPC, Instr^.ArgA, 0, 0, LblResume);
              X64_MovRR64(E, REG_RDX, REG_R14);
              X64_AluRR64(E, $29, REG_RDX, REG_RDI);
              X64_JccLabel(E, CC_E, LblSlow);
              X64_ShrR64_Imm(E, REG_RDX, 3);
              X64_AluRM64(E, $03, REG_RDX, REG_R12, gCtxOff.StackKindsPtr);
              X64_CmpMI8(E, REG_RDX, -1, 0);
              X64_JccLabel(E, CC_NE, LblSlow);
              if LocalMayBeStr[Instr^.ArgA] then
              begin
                X64_MovRM64(E, REG_RCX, REG_R12, gCtxOff.CurLocalKindsPtr);
                X64_CmpMI8(E, REG_RCX, Instr^.ArgA, 0);
                X64_JccLabel(E, CC_NE, LblSlow);
              end;
              X64_SubRI64(E, REG_R14, 8);
              X64_MovRM64(E, REG_RAX, REG_R14, 0);
              X64_MovMR64(E, REG_R13, Instr^.ArgA * 8, REG_RAX);
              EmitBindLabel(E, LblResume);
            end;
          end
          else
            EmitCallHelper(E, @JITHelper_StoreLocalSlow, 4, OrigPC, Instr^.ArgA, Instr^.SubOp);
        end;

      opLoadGlobal:
        begin
          if Instr^.ArgA = 1 then
          begin
            { Direct external host global pointer read }
            if Instr^.Imm64 = 0 then
            begin
              EmitFlushBudget(E, BlockOps, OrigPC);
              LblTrap := EmitAllocTrap(E, vmErrNullPointer, OrigPC);
              X64_JmpLabel(E, LblTrap);
            end
            else if TXScriptIndKind(Instr^.SubOp) = indAnsiString then
              EmitCallHelper(E, @JITHelper_LoadGlobalSlow, 4, OrigPC, -1, Instr^.Imm64)
            else
            begin
              X64_MovRI64(E, REG_RAX, Instr^.Imm64);
              EmitNativeLoadFromRax(E, TXScriptIndKind(Instr^.SubOp));
              X64_MovMR64(E, REG_R14, 0, REG_RAX);
              X64_AddRI64(E, REG_R14, 8);
            end;
          end
          else
          begin
            { VM Global[Imm32] }
            if (Instr^.Imm32 < 0) then
            begin
              EmitFlushBudget(E, BlockOps, OrigPC);
              LblTrap := EmitAllocTrap(E, vmErrInvalidGlobal, OrigPC);
              X64_JmpLabel(E, LblTrap);
            end
            else
            begin
              { Fast native load when GlobalKinds[idx] = 0; out-of-line cold helper for strings }
              LblResume := EmitAllocLabel(E);
              LblSlow := EmitAllocColdHelper(E, @JITHelper_LoadGlobalSlow, 4,
                OrigPC, Instr^.Imm32, 0, 0, LblResume);
              X64_MovRM64(E, REG_RCX, REG_R12, gCtxOff.GlobalKindsPtr);
              X64_CmpMI8(E, REG_RCX, Instr^.Imm32, 0);
              X64_JccLabel(E, CC_NE, LblSlow);
              X64_MovRM64(E, REG_RAX, REG_R15, Instr^.Imm32 * 8);
              X64_MovMR64(E, REG_R14, 0, REG_RAX);
              X64_AddRI64(E, REG_R14, 8);
              EmitBindLabel(E, LblResume);
            end;
          end;
        end;

      opStoreGlobal:
        begin
          if Instr^.ArgA = 1 then
          begin
            if Instr^.Imm64 = 0 then
            begin
              EmitFlushBudget(E, BlockOps, OrigPC);
              LblTrap := EmitAllocTrap(E, vmErrNullPointer, OrigPC);
              X64_JmpLabel(E, LblTrap);
            end
            else if TXScriptIndKind(Instr^.SubOp) = indAnsiString then
              EmitCallHelper(E, @JITHelper_StoreGlobalSlow, 4, OrigPC, -1, Instr^.Imm64)
            else
            begin
              X64_SubRI64(E, REG_R14, 8);
              X64_MovRM64(E, REG_RCX, REG_R14, 0);
              X64_MovRI64(E, REG_RAX, Instr^.Imm64);
              EmitNativeStoreRcxToRax(E, TXScriptIndKind(Instr^.SubOp), False);
            end;
          end
          else
          begin
            if Instr^.Imm32 < 0 then
            begin
              EmitFlushBudget(E, BlockOps, OrigPC);
              LblTrap := EmitAllocTrap(E, vmErrInvalidGlobal, OrigPC);
              X64_JmpLabel(E, LblTrap);
            end
            else if not MayUseStrings then
            begin
              LblResume := EmitAllocLabel(E);
              LblSlow := EmitAllocColdHelper(E, @JITHelper_StoreGlobalSlow, 4,
                OrigPC, Instr^.Imm32, 0, 0, LblResume);
              X64_MovRM64(E, REG_RCX, REG_R12, gCtxOff.GlobalKindsPtr);
              X64_CmpMI8(E, REG_RCX, Instr^.Imm32, 0);
              X64_JccLabel(E, CC_NE, LblSlow);
              X64_SubRI64(E, REG_R14, 8);
              X64_MovRM64(E, REG_RAX, REG_R14, 0);
              X64_MovMR64(E, REG_R15, Instr^.Imm32 * 8, REG_RAX);
              EmitBindLabel(E, LblResume);
            end
            else
            begin
              { Inline fast path for raw global stores even inside string-using functions! }
              LblResume := EmitAllocLabel(E);
              LblSlow := EmitAllocColdHelper(E, @JITHelper_StoreGlobalSlow, 4,
                OrigPC, Instr^.Imm32, 0, 0, LblResume);
              X64_MovRR64(E, REG_RDX, REG_R14);
              X64_AluRR64(E, $29, REG_RDX, REG_RDI);
              X64_JccLabel(E, CC_E, LblSlow);
              X64_ShrR64_Imm(E, REG_RDX, 3);
              X64_AluRM64(E, $03, REG_RDX, REG_R12, gCtxOff.StackKindsPtr);
              X64_CmpMI8(E, REG_RDX, -1, 0);
              X64_JccLabel(E, CC_NE, LblSlow);
              X64_MovRM64(E, REG_RCX, REG_R12, gCtxOff.GlobalKindsPtr);
              X64_CmpMI8(E, REG_RCX, Instr^.Imm32, 0);
              X64_JccLabel(E, CC_NE, LblSlow);
              X64_SubRI64(E, REG_R14, 8);
              X64_MovRM64(E, REG_RAX, REG_R14, 0);
              X64_MovMR64(E, REG_R15, Instr^.Imm32 * 8, REG_RAX);
              EmitBindLabel(E, LblResume);
            end;
          end;
        end;

      opLoadAddr:
        begin
          if (Instr^.ArgA >= 0) and (Instr^.SubOp = 0) and (Instr^.ArgA < FuncLocalCount) then
          begin
            X64_LeaRM64(E, REG_RAX, REG_R13, Instr^.ArgA * 8);
            X64_MovMR64(E, REG_R14, 0, REG_RAX);
            X64_AddRI64(E, REG_R14, 8);
          end
          else if (Instr^.ArgA < 0) and (Instr^.SubOp = 0) and (Instr^.Imm32 >= 0) then
          begin
            X64_LeaRM64(E, REG_RAX, REG_R15, Instr^.Imm32 * 8);
            X64_MovMR64(E, REG_R14, 0, REG_RAX);
            X64_AddRI64(E, REG_R14, 8);
          end
          else
            EmitCallHelper(E, @JITHelper_LoadAddrSlow, 5, OrigPC, Instr^.ArgA, Instr^.Imm32, Instr^.SubOp);
        end;

      opLoadInd:
        begin
          if TXScriptIndKind(Instr^.SubOp) = indAnsiString then
            EmitCallHelper(E, @JITHelper_LoadIndStr, 2, OrigPC)
          else
          begin
            LblTrap := EmitAllocTrap(E, vmErrNullPointer, OrigPC);
            X64_MovRM64(E, REG_RAX, REG_R14, -8);
            X64_TestRR64(E, REG_RAX, REG_RAX);
            X64_JccLabel(E, CC_E, LblTrap);
            EmitNativeLoadFromRax(E, TXScriptIndKind(Instr^.SubOp));
            X64_MovMR64(E, REG_R14, -8, REG_RAX);
          end;
        end;

      opStoreInd:
        begin
          if TXScriptIndKind(Instr^.SubOp) = indAnsiString then
            EmitCallHelper(E, @JITHelper_StoreIndStr, 2, OrigPC)
          else
          begin
            LblTrap := EmitAllocTrap(E, vmErrNullPointer, OrigPC);
            X64_MovRM64(E, REG_RAX, REG_R14, -16);
            X64_TestRR64(E, REG_RAX, REG_RAX);
            X64_JccLabel(E, CC_E, LblTrap);
            X64_MovRM64(E, REG_RCX, REG_R14, -8);
            X64_SubRI64(E, REG_R14, 16);
            EmitNativeStoreRcxToRax(E, TXScriptIndKind(Instr^.SubOp), True);
          end;
        end;

      opAddPtrOffset:
        begin
          X64_SubRI64(E, REG_R14, 8);
          X64_MovRM64(E, REG_RAX, REG_R14, 0);
          X64_AluMR64(E, $01, REG_R14, -8, REG_RAX); { add [r14-8], rax }
        end;

      opBoundsCheck:
        begin
          LblTrap := EmitAllocTrap(E, vmErrBoundsCheck, OrigPC);
          X64_MovRM64(E, REG_RAX, REG_R14, -8);
          X64_CmpRI64(E, REG_RAX, Instr^.Imm32);
          X64_JccLabel(E, CC_L, LblTrap);
          if (Instr^.Imm64 >= Low(Int32)) and (Instr^.Imm64 <= High(Int32)) then
            X64_CmpRI64(E, REG_RAX, Int32(Instr^.Imm64))
          else
          begin
            X64_MovRI64(E, REG_RCX, Instr^.Imm64);
            X64_AluRR64(E, $39, REG_RAX, REG_RCX); { cmp rax, rcx }
          end;
          X64_JccLabel(E, CC_G, LblTrap);
        end;

      opClearSlot:
        begin
          if (Instr^.ArgA >= 0) and (Instr^.ArgA < FuncLocalCount) then
          begin
            if not LocalMayBeStr[Instr^.ArgA] then
              X64_MovMI32_64(E, REG_R13, Instr^.ArgA * 8, 0)
            else
            begin
              LblResume := EmitAllocLabel(E);
              LblSlow := EmitAllocColdHelper(E, @JITHelper_ClearSlotSlow, 3,
                OrigPC, Instr^.ArgA, 0, 0, LblResume);
              X64_MovRM64(E, REG_RCX, REG_R12, gCtxOff.CurLocalKindsPtr);
              X64_CmpMI8(E, REG_RCX, Instr^.ArgA, 0);
              X64_JccLabel(E, CC_NE, LblSlow);
              X64_MovMI32_64(E, REG_R13, Instr^.ArgA * 8, 0);
              EmitBindLabel(E, LblResume);
            end;
          end
          else
            EmitCallHelper(E, @JITHelper_ClearSlotSlow, 3, OrigPC, Instr^.ArgA);
        end;

      opIncLocal:
        begin
          if (Instr^.ArgA >= 0) and (Instr^.ArgA < FuncLocalCount) then
          begin
            if Instr^.SubOp = 0 then
              X64_AddMI64(E, REG_R13, Instr^.ArgA * 8, Instr^.Imm32)
            else
            begin
              { WrapInt32: 32-bit wrap + sign-extend to 64-bit }
              X64_MovRM32(E, REG_RAX, REG_R13, Instr^.ArgA * 8);
              EmitB(E, $05); { add eax, imm32 }
              EmitD(E, Instr^.Imm32);
              X64_MovSXD_R32(E, REG_RAX, REG_RAX);
              X64_MovMR64(E, REG_R13, Instr^.ArgA * 8, REG_RAX);
            end;
          end
          else
          begin
            EmitFlushBudget(E, BlockOps, OrigPC);
            LblTrap := EmitAllocTrap(E, vmErrInvalidLocal, OrigPC);
            X64_JmpLabel(E, LblTrap);
          end;
        end;

      {--- Integer & Bitwise ALU ---}
      opAddI:
        begin
          X64_SubRI64(E, REG_R14, 8);
          X64_MovRM64(E, REG_RAX, REG_R14, 0);
          X64_AluMR64(E, $01, REG_R14, -8, REG_RAX);
        end;

      opSubI:
        begin
          X64_SubRI64(E, REG_R14, 8);
          X64_MovRM64(E, REG_RAX, REG_R14, 0);
          X64_AluMR64(E, $29, REG_R14, -8, REG_RAX);
        end;

      opMulI:
        begin
          X64_SubRI64(E, REG_R14, 8);
          X64_MovRM64(E, REG_RAX, REG_R14, -8);
          X64_ImulRM64(E, REG_RAX, REG_R14, 0);
          X64_MovMR64(E, REG_R14, -8, REG_RAX);
        end;

      opDivI, opModI:
        begin
          LblTrap := EmitAllocTrap(E, vmErrDivByZero, OrigPC);
          LblAlt := EmitAllocLabel(E);
          LblDone := EmitAllocLabel(E);
          X64_MovRM64(E, REG_RCX, REG_R14, -8);
          X64_TestRR64(E, REG_RCX, REG_RCX);
          X64_JccLabel(E, CC_E, LblTrap);
          X64_MovRM64(E, REG_RAX, REG_R14, -16);
          { Guard Low(Int64) div/mod -1 against CPU #DE overflow }
          X64_CmpRI64(E, REG_RCX, -1);
          X64_JccLabel(E, CC_NE, LblAlt);
          X64_MovRI64(E, REG_RDX, Low(Int64));
          X64_AluRR64(E, $39, REG_RAX, REG_RDX); { cmp rax, Low(Int64) }
          X64_JccLabel(E, CC_NE, LblAlt);
          if Instr^.Op = opModI then
            X64_XorRR32(E, REG_RDX, REG_RDX); { Low(Int64) mod -1 = 0 }
          { For opDivI, RAX already holds Low(Int64) }
          X64_JmpLabel(E, LblDone);

          EmitBindLabel(E, LblAlt);
          X64_Cqo(E);
          X64_IdivR64(E, REG_RCX);

          EmitBindLabel(E, LblDone);
          X64_SubRI64(E, REG_R14, 8);
          if Instr^.Op = opDivI then
            X64_MovMR64(E, REG_R14, -8, REG_RAX)
          else
            X64_MovMR64(E, REG_R14, -8, REG_RDX);
        end;

      opNegI:
        X64_NegM64(E, REG_R14, -8);

      opAnd:
        begin
          X64_SubRI64(E, REG_R14, 8);
          X64_MovRM64(E, REG_RAX, REG_R14, 0);
          X64_AluMR64(E, $21, REG_R14, -8, REG_RAX);
        end;

      opOr:
        begin
          X64_SubRI64(E, REG_R14, 8);
          X64_MovRM64(E, REG_RAX, REG_R14, 0);
          X64_AluMR64(E, $09, REG_R14, -8, REG_RAX);
        end;

      opXor:
        begin
          X64_SubRI64(E, REG_R14, 8);
          X64_MovRM64(E, REG_RAX, REG_R14, 0);
          X64_AluMR64(E, $31, REG_R14, -8, REG_RAX);
        end;

      opNot:
        begin
          if Instr^.SubOp = 0 then
            X64_NotM64(E, REG_R14, -8)
          else
          begin
            X64_CmpMI64(E, REG_R14, -8, 0);
            X64_SetCC_R8(E, CC_E, REG_RAX);
            X64_MovZX_R8(E, REG_RAX, REG_RAX);
            X64_MovMR64(E, REG_R14, -8, REG_RAX);
          end;
        end;

      opShl:
        begin
          X64_SubRI64(E, REG_R14, 8);
          X64_MovRM64(E, REG_RCX, REG_R14, 0);
          X64_ShiftM64_CL(E, 4, REG_R14, -8); { shl qword [r14-8], cl (masks cl & 63 in hw!) }
        end;

      opShr:
        begin
          X64_SubRI64(E, REG_R14, 8);
          X64_MovRM64(E, REG_RCX, REG_R14, 0);
          if Instr^.SubOp = 0 then
            X64_ShiftM64_CL(E, 5, REG_R14, -8)  { logical shr }
          else
            X64_ShiftM64_CL(E, 7, REG_R14, -8); { arithmetic sar }
        end;

      opCastInt:
        begin
          case TXScriptIndKind(Instr^.SubOp) of
            indInt8:
              begin
                X64_MovZX_M8(E, REG_RAX, REG_R14, -8);
                X64_MovMR64(E, REG_R14, -8, REG_RAX);
              end;
            indInt16:
              begin
                X64_MovSX_M16(E, REG_RAX, REG_R14, -8);
                X64_MovMR64(E, REG_R14, -8, REG_RAX);
              end;
            indUInt16:
              begin
                X64_MovZX_M16(E, REG_RAX, REG_R14, -8);
                X64_MovMR64(E, REG_R14, -8, REG_RAX);
              end;
            indInt32:
              begin
                X64_MovSXD_M32(E, REG_RAX, REG_R14, -8);
                X64_MovMR64(E, REG_R14, -8, REG_RAX);
              end;
            indUInt32:
              begin
                X64_MovRM32(E, REG_RAX, REG_R14, -8);
                X64_MovMR64(E, REG_R14, -8, REG_RAX);
              end;
            indBoolean:
              begin
                X64_CmpMI64(E, REG_R14, -8, 0);
                X64_SetCC_R8(E, CC_NE, REG_RAX);
                X64_MovZX_R8(E, REG_RAX, REG_RAX);
                X64_MovMR64(E, REG_R14, -8, REG_RAX);
              end;
          else
            ;
          end;
        end;

      {--- Floating-Point (Single) SSE2 ALU & Conversions ---}
      opAddF:
        begin
          X64_SubRI64(E, REG_R14, 8);
          X64_MovSS_XmmM(E, 0, REG_R14, -8);
          X64_SSE_OpM(E, $58, 0, REG_R14, 0); { addss xmm0, [r14] }
          X64_MovD_Eax_Xmm0(E);
          X64_MovMR64(E, REG_R14, -8, REG_RAX);
        end;

      opSubF:
        begin
          X64_SubRI64(E, REG_R14, 8);
          X64_MovSS_XmmM(E, 0, REG_R14, -8);
          X64_SSE_OpM(E, $5C, 0, REG_R14, 0); { subss xmm0, [r14] }
          X64_MovD_Eax_Xmm0(E);
          X64_MovMR64(E, REG_R14, -8, REG_RAX);
        end;

      opMulF:
        begin
          X64_SubRI64(E, REG_R14, 8);
          X64_MovSS_XmmM(E, 0, REG_R14, -8);
          X64_SSE_OpM(E, $59, 0, REG_R14, 0); { mulss xmm0, [r14] }
          X64_MovD_Eax_Xmm0(E);
          X64_MovMR64(E, REG_R14, -8, REG_RAX);
        end;

      opDivF:
        begin
          { Match XScriptBytecodeVM Win32 masked IEEE-754 semantics:
            FA / 0.0 -> +Inf ($7F800000) if FA > 0, -Inf ($FF800000) if FA < 0, else NaN ($7FC00000) }
          LblAlt := EmitAllocLabel(E);   { @div_by_zero }
          LblSkip := EmitAllocLabel(E);  { @do_div }
          LblSlow := EmitAllocLabel(E);  { @pos_inf }
          LblTrap := EmitAllocLabel(E);  { @neg_inf }
          LblDone := EmitAllocLabel(E);  { @store }
          X64_SubRI64(E, REG_R14, 8);
          X64_MovSS_XmmM(E, 0, REG_R14, -8);
          X64_MovSS_XmmM(E, 1, REG_R14, 0);
          X64_XorPS_22(E);
          X64_UcomiSS_RR(E, 1, 2);
          X64_JccLabel(E, CC_P, LblSkip); { NaN != 0.0 -> divss }
          X64_JccLabel(E, CC_E, LblAlt);  { +0.0 or -0.0 -> masked IEEE-754 Inf/NaN }

          EmitBindLabel(E, LblSkip);
          X64_DivSS_01(E);
          X64_MovD_Eax_Xmm0(E);
          X64_JmpLabel(E, LblDone);

          EmitBindLabel(E, LblAlt);
          X64_UcomiSS_RR(E, 0, 2);
          X64_JccLabel(E, CC_A, LblSlow); { FA > 0.0 -> +Inf }
          X64_UcomiSS_RR(E, 2, 0);
          X64_JccLabel(E, CC_A, LblTrap); { FA < 0.0 -> -Inf }
          X64_MovRI32_ZExt(E, REG_RAX, Int32($7FC00000)); { NaN }
          X64_JmpLabel(E, LblDone);

          EmitBindLabel(E, LblSlow);
          X64_MovRI32_ZExt(E, REG_RAX, Int32($7F800000)); { +Inf }
          X64_JmpLabel(E, LblDone);

          EmitBindLabel(E, LblTrap);
          X64_MovRI32_ZExt(E, REG_RAX, Int32($FF800000)); { -Inf }

          EmitBindLabel(E, LblDone);
          X64_MovMR64(E, REG_R14, -8, REG_RAX);
        end;

      opNegF:
        begin
          X64_MovRM32(E, REG_RAX, REG_R14, -8);
          EmitB(E, $35); { xor eax, imm32 (zero-extends to rax!) }
          EmitD(E, Int32($80000000));
          X64_MovMR64(E, REG_R14, -8, REG_RAX);
        end;

      opIntToFloat:
        begin
          X64_CvtSI2SS_Xmm0_M64(E, REG_R14, -8);
          X64_MovD_Eax_Xmm0(E);
          X64_MovMR64(E, REG_R14, -8, REG_RAX);
        end;

      opFloatToInt:
        begin
          X64_CvtTTSS2SI_Rax_M32(E, REG_R14, -8);
          X64_MovMR64(E, REG_R14, -8, REG_RAX);
        end;

      {--- Comparisons & Control Flow ---}
      opCmpI:
        begin
          CC := CmpOpToCC(Instr^.SubOp, IsU32);
          X64_SubRI64(E, REG_R14, 8);
          if IsU32 then
          begin
            X64_MovRM32(E, REG_RAX, REG_R14, -8);
            X64_AluRM32(E, $3B, REG_RAX, REG_R14, 0);
          end
          else
          begin
            X64_MovRM64(E, REG_RAX, REG_R14, -8);
            X64_AluRM64(E, $3B, REG_RAX, REG_R14, 0);
          end;
          X64_SetCC_R8(E, CC, REG_RAX);
          X64_MovZX_R8(E, REG_RAX, REG_RAX);
          X64_MovMR64(E, REG_R14, -8, REG_RAX);
        end;

      opCmpF:
        begin
          X64_SubRI64(E, REG_R14, 8);
          X64_MovSS_XmmM(E, 0, REG_R14, -8);
          X64_MovSS_XmmM(E, 1, REG_R14, 0);
          case TXScriptCmpOp(Instr^.SubOp) of
            cmpEq:
              begin
                X64_UcomiSS_RR(E, 0, 1);
                X64_SetCC_R8(E, CC_E, REG_RAX);
                X64_SetCC_R8(E, CC_NP, REG_RCX);
                EmitB(E, $20); EmitB(E, $C8); { and al, cl }
                X64_MovZX_R8(E, REG_RAX, REG_RAX);
              end;
            cmpNe:
              begin
                X64_UcomiSS_RR(E, 0, 1);
                X64_SetCC_R8(E, CC_NE, REG_RAX);
                X64_SetCC_R8(E, CC_P, REG_RCX);
                EmitB(E, $08); EmitB(E, $C8); { or al, cl }
                X64_MovZX_R8(E, REG_RAX, REG_RAX);
              end;
            cmpGt:
              begin
                X64_UcomiSS_RR(E, 0, 1);
                X64_SetCC_R8(E, CC_A, REG_RAX);
                X64_MovZX_R8(E, REG_RAX, REG_RAX);
              end;
            cmpGe:
              begin
                X64_UcomiSS_RR(E, 0, 1);
                X64_SetCC_R8(E, CC_AE, REG_RAX);
                X64_MovZX_R8(E, REG_RAX, REG_RAX);
              end;
            cmpLt:
              begin
                X64_UcomiSS_RR(E, 1, 0); { swap operands so NaN -> False! }
                X64_SetCC_R8(E, CC_A, REG_RAX);
                X64_MovZX_R8(E, REG_RAX, REG_RAX);
              end;
            cmpLe:
              begin
                X64_UcomiSS_RR(E, 1, 0); { swap operands so NaN -> False! }
                X64_SetCC_R8(E, CC_AE, REG_RAX);
                X64_MovZX_R8(E, REG_RAX, REG_RAX);
              end;
          else
            X64_XorRR32(E, REG_RAX, REG_RAX);
          end;
          X64_MovMR64(E, REG_R14, -8, REG_RAX);
        end;

      opJmp:
        begin
          EmitFlushBudget(E, BlockOps, OrigPC);
          X64_JmpLabel(E, TargetLabelFor(Instr^.Imm32, OrigPC));
        end;

      opJz:
        begin
          EmitFlushBudget(E, BlockOps, OrigPC);
          X64_SubRI64(E, REG_R14, 8);
          X64_CmpMI64(E, REG_R14, 0, 0);
          X64_JccLabel(E, CC_E, TargetLabelFor(Instr^.Imm32, OrigPC));
        end;

      opJnz:
        begin
          EmitFlushBudget(E, BlockOps, OrigPC);
          X64_SubRI64(E, REG_R14, 8);
          X64_CmpMI64(E, REG_R14, 0, 0);
          X64_JccLabel(E, CC_NE, TargetLabelFor(Instr^.Imm32, OrigPC));
        end;

      opJmpIfCmpI:
        begin
          EmitFlushBudget(E, BlockOps, OrigPC);
          EmitBranchByCmp(Instr^.SubOp, False,
            TargetLabelFor(Instr^.Imm32, OrigPC), False, 0, 0, False, 0);
        end;

      opCallScript:
        begin
          EmitFlushBudget(E, BlockOps, OrigPC);
          CalleeId := Instr^.Imm32;
          ArgCount := Instr^.ArgA;

          { Use direct native JIT-to-JIT FastEntry call whenever DepthDiff=0 and callee does
            not require outer-scope display chain (supports MayUseStrings and UsesScratchFrame
            natively in x86-64, and inspects StackKinds so TouchedStrings=1 never forces
            integer/float/pointer calls onto JITHelper_CallScriptSlow!). }
          if (Instr^.SubOp shr 1 = 0) and
             (CalleeId >= 0) and (CalleeId < Length(M.FFunctions)) and
             (not FModules[ModCacheIdx].NeedsDisplay[CalleeId]) and
             (ArgCount >= 0) and (ArgCount <= M.FFunctions[CalleeId].LocalCount) then
          begin
            CalleeFD := @M.FFunctions[CalleeId];
            CalleeLocalCount := CalleeFD^.LocalCount;
            RemLocals := CalleeLocalCount - ArgCount;
            CalleeMayUseStrings := FModules[ModCacheIdx].MayUseStrings[CalleeId];
            CalleeNeedsFrame := FModules[ModCacheIdx].NeedsFrameRecord[CalleeId];
            NeedFrameInit := CalleeMayUseStrings or CalleeNeedsFrame;

            LblDone := EmitAllocLabel(E);
            LblSlow := EmitAllocColdHelper(E, @JITHelper_CallScriptSlow, 5,
              OrigPC, CalleeId, ArgCount, Instr^.SubOp, LblDone);

            if ArgCount > 0 then
            begin
              LblTrap := EmitAllocTrap(E, vmErrStackUnderflow, OrigPC);
              X64_LeaRM64(E, REG_RAX, REG_RDI, ArgCount * 8);
              X64_AluRR64(E, $39, REG_R14, REG_RAX);
              X64_JccLabel(E, CC_B, LblTrap);
              EmitGuardNoStringArgs(ArgCount, LblSlow);
            end;

            if CalleeId <> FuncIdx then
            begin
              { Load callee's FastEntry pointer from ModuleFastTable }
              X64_MovRM64(E, REG_RAX, REG_R12, gCtxOff.ModuleFastTable);
              X64_TestRR64(E, REG_RAX, REG_RAX);
              X64_JccLabel(E, CC_E, LblSlow);
              X64_MovRM64(E, REG_RAX, REG_RAX, CalleeId * 8);
              X64_TestRR64(E, REG_RAX, REG_RAX);
              X64_JccLabel(E, CC_E, LblSlow);
            end;

            { Check FrameTop + 1 < MaxFrames (RCX = NewFrameTop) }
            LblTrap := EmitAllocTrap(E, vmErrCallStackOverflow, OrigPC);
            X64_MovRM32(E, REG_RCX, REG_R12, gCtxOff.FrameTop);
            X64_IncR32(E, REG_RCX);
            X64_AluRM32(E, $3B, REG_RCX, REG_R12, gCtxOff.MaxFrames); { cmp ecx, MaxFrames }
            X64_JccLabel(E, CC_GE, LblTrap);

            if CalleeLocalCount > 0 then
            begin
              { Check LocalTop + CalleeLocalCount <= MaxLocals (RDX=OldLocalTop, R8=NewLocalTop) }
              LblTrap := EmitAllocTrap(E, vmErrLocalOverflow, OrigPC);
              X64_MovRM32(E, REG_RDX, REG_R12, gCtxOff.LocalTop);
              X64_MovRR32(E, REG_R8, REG_RDX);
              X64_AddRI64(E, REG_R8, CalleeLocalCount);
              X64_AluRM32(E, $3B, REG_R8, REG_R12, gCtxOff.MaxLocals); { cmp r8d, MaxLocals }
              X64_JccLabel(E, CC_G, LblTrap);

              { Compute NewLocalsPtr in R9 = LocalsArenaStart + OldLocalTop * 8 }
              X64_MovRM64(E, REG_R9, REG_R12, gCtxOff.LocalsArenaStart);
              X64_MovRR32(E, REG_R10, REG_RDX);
              X64_ShlR64_Imm(E, REG_R10, 3);
              X64_AluRR64(E, $01, REG_R9, REG_R10); { add r9, r10 }

              { Transfer ArgCount arguments from eval stack to callee locals 0..ArgCount-1 }
              if ArgCount > 0 then
              begin
                X64_SubRI64(E, REG_R14, ArgCount * 8);
                for K := 0 to ArgCount - 1 do
                begin
                  X64_MovRM64(E, REG_R10, REG_R14, K * 8);
                  X64_MovMR64(E, REG_R9, K * 8, REG_R10);
                end;
              end;

              { Zero remaining non-param locals with SSE2 fast path }
              EmitZeroQwordsFast(E, REG_R9, ArgCount, RemLocals);

              if CalleeMayUseStrings then
              begin
                X64_MovRM64(E, REG_R10, REG_R12, gCtxOff.CurLocalKindsPtr);
                X64_MovMR64(E, REG_RBP, -8, REG_R10);
                X64_MovRM64(E, REG_R10, REG_R12, gCtxOff.LocalKindsPtr);
                X64_AluRR64(E, $01, REG_R10, REG_RDX); { add r10, rdx }
                X64_MovMR64(E, REG_R12, gCtxOff.CurLocalKindsPtr, REG_R10);
                EmitZeroBytesFast(E, REG_R10, CalleeLocalCount);
                X64_AluRM32(E, $3B, REG_R8, REG_R12, gCtxOff.PeakLocalTop);
                LblSkip := EmitAllocLabel(E);
                X64_JccLabel(E, CC_LE, LblSkip);
                X64_MovMR32(E, REG_R12, gCtxOff.PeakLocalTop, REG_R8);
                EmitBindLabel(E, LblSkip);
              end;

              X64_MovMR64(E, REG_RBP, -16, REG_R13);
              X64_MovMR32(E, REG_RBP, -32, REG_RDX); { OldLocalTop }
              X64_MovMR32(E, REG_R12, gCtxOff.LocalTop, REG_R8);
              X64_MovRR64(E, REG_R13, REG_R9);
            end;

            if NeedFrameInit then
            begin
              if CalleeLocalCount = 0 then
                X64_MovRM32(E, REG_RDX, REG_R12, gCtxOff.LocalTop);
              X64_ImulRRI64(E, REG_R10, REG_RCX, gFrameOff.FrameSize);
              X64_AluRM64(E, $03, REG_R10, REG_R12, gCtxOff.FramesPtr);
              X64_MovMR32(E, REG_R10, gFrameOff.LocalBase, REG_RDX);
              X64_MovMI32_32(E, REG_R10, gFrameOff.LocalCount, CalleeLocalCount);
              X64_MovMI32_32(E, REG_R10, gFrameOff.DisplayFrame, -1);
              X64_MovRM32(E, REG_R11, REG_R12, gCtxOff.ScratchTop);
              X64_MovMR32(E, REG_R10, gFrameOff.ScratchMark, REG_R11);
              X64_MovRM64(E, REG_R11, REG_R12, gCtxOff.OverflowCountPtr);
              X64_MovRM32(E, REG_R11, REG_R11, 0);
              X64_MovMR32(E, REG_R10, gFrameOff.OverflowMark, REG_R11);
              X64_MovMI8(E, REG_R10, gFrameOff.HasStrings, 0);
            end;

            { Save caller CurStackBasePtr & activate callee frame (RAX holds FastEntry if CalleeId <> FuncIdx!) }
            X64_MovRM64(E, REG_R10, REG_R12, gCtxOff.CurStackBasePtr);
            X64_MovMR64(E, REG_RBP, -24, REG_R10);

            X64_MovMR32(E, REG_R12, gCtxOff.FrameTop, REG_RCX);
            X64_IncR32(E, REG_RCX);
            X64_AluRM32(E, $3B, REG_RCX, REG_R12, gCtxOff.PeakFrameTop);
            LblSkip := EmitAllocLabel(E);
            X64_JccLabel(E, CC_LE, LblSkip);
            X64_MovMR32(E, REG_R12, gCtxOff.PeakFrameTop, REG_RCX);
            EmitBindLabel(E, LblSkip);

            X64_MovMR64(E, REG_R12, gCtxOff.CurStackBasePtr, REG_R14);
            X64_IncM64(E, REG_R12, gCtxOff.ScriptCalls);

            { Direct native CALL into callee's FastEntry! }
            if CalleeId = FuncIdx then
              X64_CallLabel(E, LblFastEntry)
            else
              X64_CallReg(E, REG_RAX);

            { Restore caller state (MUST preserve RAX = callee error code!) }
            if CalleeMayUseStrings and (CalleeLocalCount > 0) then
            begin
              X64_MovRM64(E, REG_R10, REG_RBP, -8);
              X64_MovMR64(E, REG_R12, gCtxOff.CurLocalKindsPtr, REG_R10);
            end;
            if CalleeLocalCount > 0 then
            begin
              X64_MovRM64(E, REG_R13, REG_RBP, -16);
              X64_MovRM32(E, REG_RDX, REG_RBP, -32);
              X64_MovMR32(E, REG_R12, gCtxOff.LocalTop, REG_RDX);
            end;
            X64_MovRM64(E, REG_R10, REG_RBP, -24);
            X64_MovMR64(E, REG_R12, gCtxOff.CurStackBasePtr, REG_R10);
            X64_DecM32(E, REG_R12, gCtxOff.FrameTop);

            { Propagate callee error or Halt immediately }
            X64_TestRR32(E, REG_RAX, REG_RAX);
            X64_JccLabel(E, CC_NE, E.LblEpilogue);
            EmitBindLabel(E, LblDone);
            X64_CmpMI8(E, REG_R12, gCtxOff.Halted, 0);
            X64_JccLabel(E, CC_NE, LblNormalRet);
          end
          else
          begin
            EmitCallHelper(E, @JITHelper_CallScriptSlow, 5, OrigPC, CalleeId, ArgCount, Instr^.SubOp);
            X64_CmpMI8(E, REG_R12, gCtxOff.Halted, 0);
            X64_JccLabel(E, CC_NE, LblNormalRet);
          end;
        end;

      opRet:
        begin
          EmitFlushBudget(E, BlockOps, OrigPC);
          if not UsesScratchFrame then
          begin
            if MayUseStrings then
            begin
              LblSlow := EmitAllocColdHelper(E, @JITHelper_RetSlow, 3,
                OrigPC, Instr^.SubOp, 0, 0, LblNormalRet);
              LblSkip := EmitAllocLabel(E);
              X64_CmpMI8(E, REG_R12, gCtxOff.TouchedStrings, 0);
              X64_JccLabel(E, CC_E, LblSkip);
              { TouchedStrings <> 0: fast return for nested clean frames (HasStrings=0 and
                exact return stack depth) without touching JITHelper_RetSlow! }
              X64_MovRM32(E, REG_RCX, REG_R12, gCtxOff.FrameTop);
              X64_TestRR32(E, REG_RCX, REG_RCX);
              X64_JccLabel(E, CC_E, LblSlow);
              X64_ImulRRI64(E, REG_R10, REG_RCX, gFrameOff.FrameSize);
              X64_AluRM64(E, $03, REG_R10, REG_R12, gCtxOff.FramesPtr);
              X64_CmpMI8(E, REG_R10, gFrameOff.HasStrings, 0);
              X64_JccLabel(E, CC_NE, LblSlow);
              X64_MovRM64(E, REG_RAX, REG_R12, gCtxOff.CurStackBasePtr);
              if Instr^.SubOp <> 0 then
                X64_AddRI64(E, REG_RAX, 8);
              X64_AluRR64(E, $39, REG_R14, REG_RAX);
              X64_JccLabel(E, CC_NE, LblSlow);
              X64_JmpLabel(E, LblNormalRet);
              EmitBindLabel(E, LblSkip);
            end;
            if Instr^.SubOp <> 0 then
            begin
              { Returning with value }
              LblAlt := EmitAllocLabel(E);
              X64_CmpMI32(E, REG_R12, gCtxOff.FrameTop, 0);
              X64_JccLabel(E, CC_E, LblAlt);

              { Nested frame return: move top value to CurStackBasePtr and set R14 = Base + 8 }
              X64_MovRM64(E, REG_RAX, REG_R14, -8);
              X64_MovRM64(E, REG_RCX, REG_R12, gCtxOff.CurStackBasePtr);
              X64_MovMR64(E, REG_RCX, 0, REG_RAX);
              X64_LeaRM64(E, REG_R14, REG_RCX, 8);
              X64_JmpLabel(E, LblNormalRet);

              { Root frame return: pop top value into Ctx^.RootRetVal }
              EmitBindLabel(E, LblAlt);
              X64_SubRI64(E, REG_R14, 8);
              X64_MovRM64(E, REG_RAX, REG_R14, 0);
              X64_MovMR64(E, REG_R12, gCtxOff.RootRetVal, REG_RAX);
              X64_MovMI8(E, REG_R12, gCtxOff.HasRootRet, 1);
              X64_JmpLabel(E, LblNormalRet);
            end
            else
            begin
              { Void return }
              X64_CmpMI32(E, REG_R12, gCtxOff.FrameTop, 0);
              X64_JccLabel(E, CC_E, LblNormalRet);
              X64_MovRM64(E, REG_R14, REG_R12, gCtxOff.CurStackBasePtr);
              X64_JmpLabel(E, LblNormalRet);
            end;
          end
          else
          begin
            EmitCallHelper(E, @JITHelper_RetSlow, 3, OrigPC, Instr^.SubOp);
            X64_JmpLabel(E, LblNormalRet);
          end;
        end;

      {--- Refcounted AnsiString Operations ---}
      opStrConcat:
        EmitCallHelper(E, @JITHelper_StrConcat, 2, OrigPC);

      opStrCopy:
        EmitCallHelper(E, @JITHelper_StrCopy, 5, OrigPC, Instr^.SubOp, Instr^.ArgA, Instr^.Imm32);

      opStrCmp:
        EmitCallHelper(E, @JITHelper_StrCmp, 3, OrigPC, Instr^.SubOp);

      opStrClear:
        EmitCallHelper(E, @JITHelper_StrClear, 3, OrigPC, Instr^.ArgA);

      opStrLen:
        EmitCallHelper(E, @JITHelper_StrLen, 2, OrigPC);

      opStrSetChar:
        EmitCallHelper(E, @JITHelper_StrSetChar, 2, OrigPC);

      opStrAppendPtr:
        EmitCallHelper(E, @JITHelper_StrAppendPtr, 2, OrigPC);

      opStrClearPtr:
        EmitCallHelper(E, @JITHelper_StrClearPtr, 2, OrigPC);

      opStrPos:
        EmitCallHelper(E, @JITHelper_StrPos, 2, OrigPC);

      opStrCharAt:
        EmitCallHelper(E, @JITHelper_StrCharAt, 2, OrigPC);

      {--- Bump-Pointer Scratch Frame Allocation ---}
      opAllocFrame:
        EmitCallHelper(E, @JITHelper_AllocFrame, 4, OrigPC, Instr^.ArgA, Instr^.Imm32);

      opFreeFrame:
        EmitCallHelper(E, @JITHelper_FreeFrame, 1);

      {--- Object Handle Table ---}
      opHandleFromObj:
        EmitCallHelper(E, @JITHelper_HandleFromObj, 3, OrigPC, Instr^.SubOp);

      opObjFromHandle:
        EmitCallHelper(E, @JITHelper_ObjFromHandle, 3, OrigPC, Instr^.SubOp);

      {--- Host Callback & Cross-Module Calls ---}
      opCallHost:
        begin
          if not EmitTryInlineMathHost(E, M, Instr^.Imm32) then
          begin
            EmitFlushBudget(E, BlockOps, OrigPC);
            if CanFuse1 and (Next1^.Op = opStoreLocal) and IsRawLocalSlot(Next1) and
               EmitTryDirectNativeHostCall(E, M, Instr^.Imm32, OrigPC, Next1^.ArgA * 8) then
            begin
              Inc(BlockOps);
              Inc(FStats.PeepholeFusions);
              Inc(LocalPC, 2);
              Continue;
            end;
            if not EmitTryDirectNativeHostCall(E, M, Instr^.Imm32, OrigPC, -1) then
              EmitCallHelper(E, @JITHelper_CallHost, 3, OrigPC, Instr^.Imm32);
          end;
        end;

      opCallExternal:
        begin
          EmitFlushBudget(E, BlockOps, OrigPC);
          ArgCount := Instr^.ArgA;
          ExtAddr := Pointer(PtrUInt(Instr^.Imm64));
          ExtDirectOk := False;
          ExtFastEntry := nil;
          CalleeFD := nil;
          ExtMod := nil;
          ExtModMirror := nil;
          ExtModIdx := -1;
          ExtFuncId := -1;
          CalleeMayUseStrings := False;
          CalleeNeedsFrame := False;
          CalleeUsesMod := False;

          { General direct native FastEntry dispatch for cross-module bytecode calls
            (supports UsesActiveModule, MayUseStrings, and NeedsFrameRecord in native x86-64:
             eliminates JITHelper_CallExternal + CEntry overhead on _net_IsClient, _net_IsReplay,
             _misc_DoProgressOrders, _unit_GetTObj, _misc_GetObjectArgData, etc.!) }
          if (ArgCount >= 0) and IsBytecodeEntryPoint(ExtAddr) then
          begin
            ExtEntry := PXScriptEntryPoint(ExtAddr);
            ExtMod := ExtEntry^.Module;
            ExtFuncId := ExtEntry^.FuncId;
            if (ExtMod <> nil) and VerifyModuleMirror(ExtMod) then
            begin
              ExtModMirror := TXScriptModuleMirror(Pointer(ExtMod));
              if (LongWord(ExtFuncId) < LongWord(Length(ExtModMirror.FFunctions))) and
                 (ArgCount <= ExtModMirror.FFunctions[ExtFuncId].LocalCount) then
              begin
                ExtModIdx := FindOrAddModuleCache(ExtMod);
                if not FModules[ExtModIdx].Analyzed then
                  AnalyzeModuleOnce(ExtModIdx);
                if (FModules[ExtModIdx].FastEntries[ExtFuncId] = nil) and
                   (not FModules[ExtModIdx].CompileAttempted[ExtFuncId]) then
                  CompileFunctionByModIdx(ExtModIdx, ExtFuncId);
                ExtFastEntry := FModules[ExtModIdx].FastEntries[ExtFuncId];
                if ExtFastEntry <> nil then
                begin
                  CalleeFD := @ExtModMirror.FFunctions[ExtFuncId];
                  CalleeMayUseStrings := FModules[ExtModIdx].MayUseStrings[ExtFuncId];
                  CalleeNeedsFrame := FModules[ExtModIdx].NeedsFrameRecord[ExtFuncId];
                  CalleeUsesMod := FModules[ExtModIdx].UsesActiveModule[ExtFuncId];
                  ExtDirectOk := True;
                end;
              end;
            end;
          end;

          if ExtDirectOk then
          begin
            CalleeLocalCount := CalleeFD^.LocalCount;
            RemLocals := CalleeLocalCount - ArgCount;
            NeedFrameInit := CalleeMayUseStrings or CalleeNeedsFrame;
            NeedModSwitch := CalleeUsesMod and (ExtMod <> Module);
            NeedSlowGuard := (ArgCount > 0) or (ExtModMirror.FGlobalCount > M.FGlobalCount);
            LblDone := EmitAllocLabel(E);

            if ArgCount > 0 then
            begin
              LblTrap := EmitAllocTrap(E, vmErrStackUnderflow, OrigPC);
              X64_LeaRM64(E, REG_RAX, REG_RDI, ArgCount * 8);
              X64_AluRR64(E, $39, REG_R14, REG_RAX);
              X64_JccLabel(E, CC_B, LblTrap);
            end;

            if NeedSlowGuard then
            begin
              LblSlow := EmitAllocColdHelper(E, @JITHelper_CallExternal, 5,
                OrigPC, Instr^.Imm64, ArgCount, Instr^.SubOp, LblDone);
              if ExtModMirror.FGlobalCount > M.FGlobalCount then
              begin
                X64_CmpMI32(E, REG_R12, gCtxOff.GlobalCount, ExtModMirror.FGlobalCount);
                X64_JccLabel(E, CC_B, LblSlow);
              end;
              if ArgCount > 0 then
                EmitGuardNoStringArgs(ArgCount, LblSlow);
            end;

            { Check FrameTop + 1 < MaxFrames (RCX = NewFrameTop) }
            LblTrap := EmitAllocTrap(E, vmErrCallStackOverflow, OrigPC);
            X64_MovRM32(E, REG_RCX, REG_R12, gCtxOff.FrameTop);
            X64_IncR32(E, REG_RCX);
            X64_AluRM32(E, $3B, REG_RCX, REG_R12, gCtxOff.MaxFrames);
            X64_JccLabel(E, CC_GE, LblTrap);

            if CalleeLocalCount > 0 then
            begin
              { Check LocalTop + CalleeLocalCount <= MaxLocals (RDX=OldLocalTop, R8=NewLocalTop) }
              LblTrap := EmitAllocTrap(E, vmErrLocalOverflow, OrigPC);
              X64_MovRM32(E, REG_RDX, REG_R12, gCtxOff.LocalTop);
              X64_MovRR32(E, REG_R8, REG_RDX);
              X64_AddRI64(E, REG_R8, CalleeLocalCount);
              X64_AluRM32(E, $3B, REG_R8, REG_R12, gCtxOff.MaxLocals);
              X64_JccLabel(E, CC_G, LblTrap);

              { Compute NewLocalsPtr in R9 = LocalsArenaStart + OldLocalTop * 8 }
              X64_MovRM64(E, REG_R9, REG_R12, gCtxOff.LocalsArenaStart);
              X64_MovRR32(E, REG_R10, REG_RDX);
              X64_ShlR64_Imm(E, REG_R10, 3);
              X64_AluRR64(E, $01, REG_R9, REG_R10);

              if ArgCount > 0 then
              begin
                X64_SubRI64(E, REG_R14, ArgCount * 8);
                for K := 0 to ArgCount - 1 do
                begin
                  X64_MovRM64(E, REG_R10, REG_R14, K * 8);
                  X64_MovMR64(E, REG_R9, K * 8, REG_R10);
                end;
              end;

              EmitZeroQwordsFast(E, REG_R9, ArgCount, RemLocals);

              if CalleeMayUseStrings then
              begin
                X64_MovRM64(E, REG_R10, REG_R12, gCtxOff.CurLocalKindsPtr);
                X64_MovMR64(E, REG_RBP, -8, REG_R10);
                X64_MovRM64(E, REG_R10, REG_R12, gCtxOff.LocalKindsPtr);
                X64_AluRR64(E, $01, REG_R10, REG_RDX); { add r10, rdx }
                X64_MovMR64(E, REG_R12, gCtxOff.CurLocalKindsPtr, REG_R10);
                EmitZeroBytesFast(E, REG_R10, CalleeLocalCount);
                { Keep PeakLocalTop accurate for CleanupJITStringsSlow if callee touches strings }
                X64_AluRM32(E, $3B, REG_R8, REG_R12, gCtxOff.PeakLocalTop);
                LblSkip := EmitAllocLabel(E);
                X64_JccLabel(E, CC_LE, LblSkip);
                X64_MovMR32(E, REG_R12, gCtxOff.PeakLocalTop, REG_R8);
                EmitBindLabel(E, LblSkip);
              end;

              X64_MovMR64(E, REG_RBP, -16, REG_R13);
              X64_MovMR32(E, REG_RBP, -32, REG_RDX);
              X64_MovMR32(E, REG_R12, gCtxOff.LocalTop, REG_R8);
              X64_MovRR64(E, REG_R13, REG_R9);
            end;

            if NeedFrameInit then
            begin
              if CalleeLocalCount = 0 then
                X64_MovRM32(E, REG_RDX, REG_R12, gCtxOff.LocalTop);
              X64_ImulRRI64(E, REG_R10, REG_RCX, gFrameOff.FrameSize);
              X64_AluRM64(E, $03, REG_R10, REG_R12, gCtxOff.FramesPtr);
              X64_MovMR32(E, REG_R10, gFrameOff.LocalBase, REG_RDX);
              X64_MovMI32_32(E, REG_R10, gFrameOff.LocalCount, CalleeLocalCount);
              X64_MovMI32_32(E, REG_R10, gFrameOff.DisplayFrame, -1);
              X64_MovRM32(E, REG_RAX, REG_R12, gCtxOff.ScratchTop);
              X64_MovMR32(E, REG_R10, gFrameOff.ScratchMark, REG_RAX);
              X64_MovRM64(E, REG_R11, REG_R12, gCtxOff.OverflowCountPtr);
              X64_MovRM32(E, REG_RAX, REG_R11, 0);
              X64_MovMR32(E, REG_R10, gFrameOff.OverflowMark, REG_RAX);
              X64_MovMI8(E, REG_R10, gFrameOff.HasStrings, 0);
            end;

            if NeedModSwitch then
            begin
              X64_MovRM64(E, REG_RAX, REG_R12, gCtxOff.ActiveModule);
              X64_MovMR64(E, REG_RBP, -40, REG_RAX);
              X64_MovRI64(E, REG_RAX, Int64(PtrUInt(Pointer(ExtMod))));
              X64_MovMR64(E, REG_R12, gCtxOff.ActiveModule, REG_RAX);

              X64_MovRM32(E, REG_RAX, REG_R12, gCtxOff.ActiveModIdx);
              X64_MovMR32(E, REG_RBP, -28, REG_RAX);
              X64_MovMI32_32(E, REG_R12, gCtxOff.ActiveModIdx, ExtModIdx);

              X64_MovRM64(E, REG_RAX, REG_R12, gCtxOff.ModuleFastTable);
              X64_MovMR64(E, REG_RBP, -48, REG_RAX);
              X64_MovRI64(E, REG_RAX, Int64(PtrUInt(@FModules[ExtModIdx].FastEntries[0])));
              X64_MovMR64(E, REG_R12, gCtxOff.ModuleFastTable, REG_RAX);

              X64_MovRM64(E, REG_RAX, REG_R12, gCtxOff.ModuleCEntries);
              X64_MovMR64(E, REG_RBP, -56, REG_RAX);
              X64_MovRI64(E, REG_RAX, Int64(PtrUInt(@FModules[ExtModIdx].CEntries[0])));
              X64_MovMR64(E, REG_R12, gCtxOff.ModuleCEntries, REG_RAX);
            end;

            X64_MovRM64(E, REG_R10, REG_R12, gCtxOff.CurStackBasePtr);
            X64_MovMR64(E, REG_RBP, -24, REG_R10);

            X64_MovMR32(E, REG_R12, gCtxOff.FrameTop, REG_RCX);
            X64_IncR32(E, REG_RCX);
            X64_AluRM32(E, $3B, REG_RCX, REG_R12, gCtxOff.PeakFrameTop);
            LblSkip := EmitAllocLabel(E);
            X64_JccLabel(E, CC_LE, LblSkip);
            X64_MovMR32(E, REG_R12, gCtxOff.PeakFrameTop, REG_RCX);
            EmitBindLabel(E, LblSkip);

            X64_MovMR64(E, REG_R12, gCtxOff.CurStackBasePtr, REG_R14);
            X64_IncM64(E, REG_R12, gCtxOff.ScriptCalls);

            X64_MovRI64(E, REG_RAX, Int64(PtrUInt(ExtFastEntry)));
            X64_CallReg(E, REG_RAX);

            { Restore caller state (MUST preserve RAX = callee error code!) }
            if NeedModSwitch then
            begin
              X64_MovRM64(E, REG_R10, REG_RBP, -40);
              X64_MovMR64(E, REG_R12, gCtxOff.ActiveModule, REG_R10);
              X64_MovRM32(E, REG_RDX, REG_RBP, -28);
              X64_MovMR32(E, REG_R12, gCtxOff.ActiveModIdx, REG_RDX);
              X64_MovRM64(E, REG_R10, REG_RBP, -48);
              X64_MovMR64(E, REG_R12, gCtxOff.ModuleFastTable, REG_R10);
              X64_MovRM64(E, REG_R10, REG_RBP, -56);
              X64_MovMR64(E, REG_R12, gCtxOff.ModuleCEntries, REG_R10);
            end;
            if CalleeMayUseStrings and (CalleeLocalCount > 0) then
            begin
              X64_MovRM64(E, REG_R10, REG_RBP, -8);
              X64_MovMR64(E, REG_R12, gCtxOff.CurLocalKindsPtr, REG_R10);
            end;
            if CalleeLocalCount > 0 then
            begin
              X64_MovRM64(E, REG_R13, REG_RBP, -16);
              X64_MovRM32(E, REG_RDX, REG_RBP, -32);
              X64_MovMR32(E, REG_R12, gCtxOff.LocalTop, REG_RDX);
            end;
            X64_MovRM64(E, REG_R10, REG_RBP, -24);
            X64_MovMR64(E, REG_R12, gCtxOff.CurStackBasePtr, REG_R10);
            X64_DecM32(E, REG_R12, gCtxOff.FrameTop);

            X64_TestRR32(E, REG_RAX, REG_RAX);
            X64_JccLabel(E, CC_NE, E.LblEpilogue);
            EmitBindLabel(E, LblDone);
            X64_CmpMI8(E, REG_R12, gCtxOff.Halted, 0);
            X64_JccLabel(E, CC_NE, LblNormalRet);
          end
          else
          begin
            EmitCallHelper(E, @JITHelper_CallExternal, 5, OrigPC, Instr^.Imm64,
              Instr^.ArgA, Instr^.SubOp);
            X64_CmpMI8(E, REG_R12, gCtxOff.Halted, 0);
            X64_JccLabel(E, CC_NE, LblNormalRet);
          end;
        end;
    else
      begin
        EmitFlushBudget(E, BlockOps, OrigPC);
        LblTrap := EmitAllocTrap(E, vmErrInvalidOpcode, OrigPC);
        X64_JmpLabel(E, LblTrap);
      end;
    end;

    Inc(LocalPC);
  end;

  { Fall-off-end guard (matches VM PC >= CodeLen trap) }
  EmitFlushBudget(E, BlockOps, EntryPC + CodeLen);
  LblTrap := EmitAllocTrap(E, vmErrInvalidJump, EntryPC + CodeLen);
  X64_JmpLabel(E, LblTrap);

  {=============================================================================
    4. FastEntry Shared Epilogue
  =============================================================================}
  EmitBindLabel(E, LblNormalRet);
  X64_XorRR32(E, REG_RAX, REG_RAX);

  EmitBindLabel(E, E.LblEpilogue);
  X64_AddRI64(E, REG_RSP, 128);
  X64_Pop(E, REG_RBP);
  X64_Ret(E);

  {=============================================================================
    5. Out-of-Line Cold Helper Stubs & Error Trap Stubs (keeps hot loop compact!)
  =============================================================================}
  for I := 0 to E.ColdHelperCount - 1 do
  begin
    EmitBindLabel(E, E.ColdHelpers[I].LabelId);
    EmitCallHelper(E, E.ColdHelpers[I].HelperAddr, E.ColdHelpers[I].ArgCount,
      E.ColdHelpers[I].Arg2, E.ColdHelpers[I].Arg3, E.ColdHelpers[I].Arg4,
      E.ColdHelpers[I].Arg5);
    X64_JmpLabel(E, E.ColdHelpers[I].ResumeLabelId);
  end;

  for I := 0 to E.TrapCount - 1 do
  begin
    EmitBindLabel(E, E.Traps[I].LabelId);
    X64_MovMI32_32(E, REG_R12, gCtxOff.ErrCode, Ord(E.Traps[I].ErrCode));
    X64_MovMI32_32(E, REG_R12, gCtxOff.ErrPC, E.Traps[I].FaultPC);
    X64_MovRI32_ZExt(E, REG_RAX, Ord(E.Traps[I].ErrCode));
    X64_JmpLabel(E, E.LblEpilogue);
  end;

  { Resolve all forward & backward rel32 branch targets }
  if not EmitPatchAll(E) then
  begin
    Inc(FStats.CompileFailures);
    Exit;
  end;

  { Copy into VirtualAlloc RWX slab (+ 2 Win64 RUNTIME_FUNCTION entries) & flush icache }
  AlignedCodeLen := (E.Len + 15) and not 15;
  ExecBuf := AllocExecMemEx(AlignedCodeLen + 2 * SizeOf(TWin64RuntimeFunction), SlabBase);
  if ExecBuf = nil then
  begin
    Inc(FStats.CompileFailures);
    Exit;
  end;

  Move(E.Buf[0], ExecBuf^, E.Len);
  RegisterSEHFuncTable(SlabBase, ExecBuf, FastEntryOff, E.Len, ExecBuf + AlignedCodeLen);
  FlushInstructionCache(GetCurrentProcess, ExecBuf, E.Len);

  FModules[ModCacheIdx].CEntries[FuncIdx] := ExecBuf;
  FModules[ModCacheIdx].FastEntries[FuncIdx] := ExecBuf + FastEntryOff;
  FModules[ModCacheIdx].CodeSizes[FuncIdx] := E.Len;

  Inc(FStats.FunctionsCompiled);
  Inc(FStats.TotalCodeBytes, E.Len);
  Result := True;
end;

{ Out-of-line SEH wrapper so ExecuteJIT itself has ZERO try..except/try..finally
  and stays 100% register-allocated with zero managed locals. }
function InvokeJITEntrySafe(EntryPtr: Pointer; Ctx: PJITContext;
  V: TXScriptVMMirror): Int64;
var
  ActiveM: TXScriptModuleMirror;
begin
  try
    Result := TJITEntryFunc(EntryPtr)(Ctx);
  except
    on E: Exception do
    begin
      Ctx^.ErrPC := Ctx^.ActiveHostPC;
      ActiveM := TXScriptModuleMirror(Pointer(Ctx^.ActiveModule));
      if (ActiveM <> nil) and (Ctx^.ActiveHostIdx >= 0) and
         (Ctx^.ActiveHostIdx < Length(ActiveM.FHostFuncs)) then
        V.FStats.LastErrorMessage := 'Engine function "' +
          ActiveM.FHostFuncs[Ctx^.ActiveHostIdx].Name + '" failed: ' + DescribeScriptException(E)
      else
        V.FStats.LastErrorMessage := 'Engine function failed: ' + DescribeScriptException(E);
      V.FStats.LastErrorModule := Ctx^.ActiveModule;
      Result := Ord(vmErrHostException);
    end;
  end;
end;

procedure CleanupJITStringsSlow(V: TXScriptVMMirror; Ctx: PJITContext; SP: Integer);
var
  K, PeakLoc: Integer;
begin
  if SP > Length(V.FStackKinds) then SP := Length(V.FStackKinds);
  for K := 0 to SP - 1 do
  begin
    if V.FStackKinds[K] = cSlotKindString then
    begin
      V.FStrStack[K] := '';
      V.FStackKinds[K] := cSlotKindRaw;
    end;
  end;

  PeakLoc := Ctx^.PeakLocalTop;
  if Ctx^.LocalTop > PeakLoc then PeakLoc := Ctx^.LocalTop;
  if PeakLoc > Length(V.FLocalKinds) then PeakLoc := Length(V.FLocalKinds);
  for K := 0 to PeakLoc - 1 do
  begin
    if V.FLocalKinds[K] = cSlotKindString then
    begin
      V.FLocalStrings[K] := '';
      V.FLocalKinds[K] := cSlotKindRaw;
    end;
  end;
end;

procedure SetJITTrapErrorSlow(V: TXScriptVMMirror; Ctx: PJITContext; RetCode: Int64);
var
  Err: TXScriptVMError;
begin
  Err := TXScriptVMError(RetCode);
  V.FStats.LastError := Err;
  V.FStats.LastErrorPC := Ctx^.ErrPC;
  if V.FStats.LastErrorModule = nil then
    V.FStats.LastErrorModule := Ctx^.ActiveModule;
  if Pointer(V.FStats.LastErrorMessage) = nil then
    V.FStats.LastErrorMessage := Format('JIT runtime trap: %s at PC %d',
      [ScriptVMErrorName(Err), Ctx^.ErrPC]);
end;

function FindActiveCtxForVM(Head: PJITContext; VM: TXScriptVM): PJITContext; inline;
begin
  while Head <> nil do
  begin
    if Head^.VM = VM then
    begin
      Result := Head;
      Exit;
    end;
    Head := Head^.PrevCtx;
  end;
  Result := nil;
end;

{ Out-of-line re-entrancy isolation for nested ExecuteJIT calls on the SAME TXScriptVM.
  Kept out-of-line so normal ExecuteJIT has zero managed arrays and zero try..finally overhead. }
function TXScriptJIT64.ExecuteJITReentrantSameVM(VM: TXScriptVM; Module: TXScriptModule;
  FuncIdx: Integer; const Args: array of TXScriptValue; out ResultVal: TXScriptValue;
  OuterCtx: Pointer): Boolean;
var
  V: TXScriptVMMirror;
  OCtx, SavedActive, Walk: PJITContext;
  OuterSP, OuterLocalTop, OuterFrameCount, OuterScratchTop, K: Integer;
  SavedStack: array of Int64;
  SavedStackKinds: array of Byte;
  SavedStrStack: array of AnsiString;
  SavedLocals: array of Int64;
  SavedLocalKinds: array of Byte;
  SavedLocalStrings: array of AnsiString;
  SavedFrames: array of TXScriptCallFrame;
  SavedScratch: array of Byte;
  SavedStats: TXScriptVMStats;
begin
  V := TXScriptVMMirror(Pointer(VM));
  OCtx := PJITContext(OuterCtx);

  OuterSP := HelperGetSP(OCtx);
  if OuterSP < 0 then OuterSP := 0;
  if OuterSP > Length(V.FStack) then OuterSP := Length(V.FStack);

  OuterLocalTop := OCtx^.LocalTop;
  if OuterLocalTop < 0 then OuterLocalTop := 0;
  if OuterLocalTop > Length(V.FLocals) then OuterLocalTop := Length(V.FLocals);

  OuterFrameCount := OCtx^.FrameTop + 1;
  if OuterFrameCount < 0 then OuterFrameCount := 0;
  if OuterFrameCount > Length(V.FFrames) then OuterFrameCount := Length(V.FFrames);

  OuterScratchTop := OCtx^.ScratchTop;
  if OuterScratchTop < 0 then OuterScratchTop := 0;
  if OuterScratchTop > Length(V.FScratchArena) then OuterScratchTop := Length(V.FScratchArena);

  if OuterSP > 0 then
  begin
    SetLength(SavedStack, OuterSP);
    SetLength(SavedStackKinds, OuterSP);
    Move(V.FStack[0], SavedStack[0], OuterSP * SizeOf(Int64));
    Move(V.FStackKinds[0], SavedStackKinds[0], OuterSP);
    if OCtx^.TouchedStrings <> 0 then
    begin
      SetLength(SavedStrStack, OuterSP);
      for K := 0 to OuterSP - 1 do
      begin
        if SavedStackKinds[K] = cSlotKindString then
        begin
          SavedStrStack[K] := V.FStrStack[K];
          V.FStrStack[K] := '';
          V.FStackKinds[K] := cSlotKindRaw;
        end;
      end;
    end;
  end;

  if OuterLocalTop > 0 then
  begin
    SetLength(SavedLocals, OuterLocalTop);
    SetLength(SavedLocalKinds, OuterLocalTop);
    Move(V.FLocals[0], SavedLocals[0], OuterLocalTop * SizeOf(Int64));
    Move(V.FLocalKinds[0], SavedLocalKinds[0], OuterLocalTop);
    if OCtx^.TouchedStrings <> 0 then
    begin
      SetLength(SavedLocalStrings, OuterLocalTop);
      for K := 0 to OuterLocalTop - 1 do
      begin
        if SavedLocalKinds[K] = cSlotKindString then
        begin
          SavedLocalStrings[K] := V.FLocalStrings[K];
          V.FLocalStrings[K] := '';
          V.FLocalKinds[K] := cSlotKindRaw;
        end;
      end;
    end;
  end;

  if OuterFrameCount > 0 then
  begin
    SetLength(SavedFrames, OuterFrameCount);
    Move(V.FFrames[0], SavedFrames[0], OuterFrameCount * SizeOf(TXScriptCallFrame));
  end;

  if OuterScratchTop > 0 then
  begin
    SetLength(SavedScratch, OuterScratchTop);
    Move(V.FScratchArena[0], SavedScratch[0], OuterScratchTop);
  end;

  SavedStats := V.FStats;
  SavedActive := gActiveJITCtx;
  gActiveJITCtx := nil;
  try
    Result := ExecuteJIT(VM, Module, FuncIdx, Args, ResultVal);
  finally
    gActiveJITCtx := SavedActive;

    { Propagate any V.FGlobals reallocation to all outer active frames sharing this VM }
    if Length(V.FGlobals) > 0 then
    begin
      Walk := SavedActive;
      while Walk <> nil do
      begin
        if Walk^.VM = VM then
        begin
          Walk^.GlobalsPtr := @V.FGlobals[0];
          Walk^.GlobalsArenaBytes := QWord(Length(V.FGlobals)) * SizeOf(Int64);
          Walk^.GlobalKindsPtr := @V.FGlobalKinds[0];
          Walk^.GlobalCount := Length(V.FGlobals);
        end;
        Walk := Walk^.PrevCtx;
      end;
    end;

    if OuterScratchTop > 0 then
      Move(SavedScratch[0], V.FScratchArena[0], OuterScratchTop);
    if OuterFrameCount > 0 then
      Move(SavedFrames[0], V.FFrames[0], OuterFrameCount * SizeOf(TXScriptCallFrame));
    if OuterLocalTop > 0 then
    begin
      Move(SavedLocals[0], V.FLocals[0], OuterLocalTop * SizeOf(Int64));
      Move(SavedLocalKinds[0], V.FLocalKinds[0], OuterLocalTop);
      if Length(SavedLocalStrings) > 0 then
      begin
        for K := 0 to OuterLocalTop - 1 do
          if SavedLocalKinds[K] = cSlotKindString then
            V.FLocalStrings[K] := SavedLocalStrings[K];
      end;
    end;
    if OuterSP > 0 then
    begin
      Move(SavedStack[0], V.FStack[0], OuterSP * SizeOf(Int64));
      Move(SavedStackKinds[0], V.FStackKinds[0], OuterSP);
      if Length(SavedStrStack) > 0 then
      begin
        for K := 0 to OuterSP - 1 do
          if SavedStackKinds[K] = cSlotKindString then
            V.FStrStack[K] := SavedStrStack[K];
      end;
    end;
    V.FStats := SavedStats;
  end;
end;

function TXScriptJIT64.ExecuteJIT(VM: TXScriptVM; Module: TXScriptModule; FuncIdx: Integer;
  const Args: array of TXScriptValue; out ResultVal: TXScriptValue): Boolean;
var
  EntryPtr: Pointer;
  ModIdx, K, ArgCount, SP, FinalSP: Integer;
  V: TXScriptVMMirror;
  M: TXScriptModuleMirror;
  FD: PXScriptFuncDesc;
  Ctx: TXScriptJITContext;
  PrevCtx, OuterCtx: PJITContext;
  RetCode: Int64;
  HasStrArg, FuncMayUseStrings: Boolean;
begin
  ResultVal.Kind := xvkNone;
  ResultVal.IntVal := 0;
  ResultVal.FloatVal := 0.0;
  ResultVal.PtrVal := nil;
  if Pointer(ResultVal.StrVal) <> nil then
    ResultVal.StrVal := '';

  if (not FEnabled) or (VM = nil) or (Module = nil) then
  begin
    Inc(FStats.ExecutionsFallback);
    if VM <> nil then
      Result := VM.Execute(Module, FuncIdx, Args, ResultVal)
    else
      Result := False;
    Exit;
  end;

  { Re-entrancy guard: if an outer ExecuteJIT is already active on this exact VM,
    isolate outer stack/locals/frames out-of-line (zero overhead on normal path!) }
  PrevCtx := gActiveJITCtx;
  if PrevCtx <> nil then
  begin
    OuterCtx := FindActiveCtxForVM(PrevCtx, VM);
    if OuterCtx <> nil then
    begin
      Result := ExecuteJITReentrantSameVM(VM, Module, FuncIdx, Args, ResultVal, OuterCtx);
      Exit;
    end;
  end;

  { O(1) MRU hot path: skip VerifyModuleMirror/CanJITFunction when Module+FuncIdx already compiled }
  EntryPtr := nil;
  ModIdx := -1;
  if (Module = FLastModule) and (FLastModIdx >= 0) and (FLastModIdx < FModuleCount) and
     (FModules[FLastModIdx].Module = Module) and
     (LongWord(FuncIdx) < LongWord(FModules[FLastModIdx].FuncCount)) then
  begin
    ModIdx := FLastModIdx;
    EntryPtr := FModules[ModIdx].CEntries[FuncIdx];
  end;

  if EntryPtr = nil then
  begin
    if (not VerifyVMMirror(VM)) or (not CanJITFunction(Module, FuncIdx)) then
    begin
      Inc(FStats.ExecutionsFallback);
      Result := VM.Execute(Module, FuncIdx, Args, ResultVal);
      Exit;
    end;

    { Pre-compile entry function (and module if small, so intra-module calls are immediately fast) }
    ModIdx := FindOrAddModuleCache(Module);
    if not FModules[ModIdx].Analyzed then
      AnalyzeModuleOnce(ModIdx);

    EntryPtr := FModules[ModIdx].CEntries[FuncIdx];
    if EntryPtr = nil then
    begin
      if FModules[ModIdx].FuncCount <= 64 then
        CompileModule(Module);
      EntryPtr := CompileFunctionByModIdx(ModIdx, FuncIdx);
    end;

    if EntryPtr = nil then
    begin
      Inc(FStats.ExecutionsFallback);
      Result := VM.Execute(Module, FuncIdx, Args, ResultVal);
      Exit;
    end;
  end;

  V := TXScriptVMMirror(Pointer(VM));
  M := TXScriptModuleMirror(Pointer(Module));
  FD := @M.FFunctions[FuncIdx];
  FuncMayUseStrings := FModules[ModIdx].MayUseStrings[FuncIdx];

  { Reset VM stats }
  V.FStats.LastError := vmOk;
  V.FStats.LastErrorPC := -1;
  if Pointer(V.FStats.LastErrorMessage) <> nil then
    V.FStats.LastErrorMessage := '';
  V.FStats.LastErrorModule := nil;

  { Ensure globals capacity matches module }
  if M.FGlobalCount > Length(V.FGlobals) then
  begin
    SetLength(V.FGlobals, M.FGlobalCount + 64);
    SetLength(V.FGlobalStrings, M.FGlobalCount + 64);
    SetLength(V.FGlobalKinds, M.FGlobalCount + 64);
    V.FConfig.MaxGlobals := Length(V.FGlobals);
  end;

  if FD^.LocalCount > V.FConfig.MaxLocalSlots then
  begin
    V.FStats.LastError := vmErrLocalOverflow;
    V.FStats.LastErrorPC := FD^.EntryPC;
    V.FStats.LastErrorMessage := 'Entry function locals exceed MaxLocalSlots';
    Result := False;
    Exit;
  end;

  { Initialize root call frame }
  V.FFrames[0].Module := Module;
  V.FFrames[0].FuncId := FuncIdx;
  V.FFrames[0].ReturnPC := -1;
  V.FFrames[0].LocalBase := 0;
  V.FFrames[0].LocalCount := FD^.LocalCount;
  V.FFrames[0].StackBase := 0;
  V.FFrames[0].DisplayFrame := -1;
  V.FFrames[0].ScratchMark := 0;
  V.FFrames[0].OverflowMark := V.FOverflowCount;
  V.FFrames[0].HasReturnVal := FD^.HasReturnVal;
  V.FFrames[0].HasStrings := False;

  { Zero-initialize entry frame locals and bind Args }
  if FD^.LocalCount > 0 then
  begin
    if FD^.LocalCount <= 8 then
    begin
      for K := 0 to FD^.LocalCount - 1 do
        V.FLocals[K] := 0;
    end
    else
      FillChar(V.FLocals[0], FD^.LocalCount * SizeOf(Int64), 0);
    if FuncMayUseStrings then
      FillChar(V.FLocalKinds[0], FD^.LocalCount, 0);
  end;

  ArgCount := Length(Args);
  HasStrArg := False;
  if ArgCount > 0 then
  begin
    if ArgCount > FD^.LocalCount then
      ArgCount := FD^.LocalCount;
    for K := 0 to ArgCount - 1 do
    begin
      case Args[K].Kind of
        xvkInt:   V.FLocals[K] := Args[K].IntVal;
        xvkFloat: V.FLocals[K] := SingleToSlotI64(Args[K].FloatVal);
        xvkPtr:   V.FLocals[K] := Int64(PtrUInt(Args[K].PtrVal));
        xvkString:
          begin
            if (not FuncMayUseStrings) and (not HasStrArg) and (FD^.LocalCount > 0) then
              FillChar(V.FLocalKinds[0], FD^.LocalCount, 0);
            V.FLocalStrings[K] := Args[K].StrVal;
            V.FLocalKinds[K] := cSlotKindString;
            V.FFrames[0].HasStrings := True;
            HasStrArg := True;
          end;
      else
        V.FLocals[K] := 0;
      end;
    end;
  end;

  { Runtime safety guard: if root entry receives a string arg but had MayUseStrings=False }
  if HasStrArg and (not FuncMayUseStrings) then
  begin
    FuncMayUseStrings := True;
    EntryPtr := UpgradeFuncToStrings(ModIdx, FuncIdx);
    if EntryPtr = nil then
    begin
      Inc(FStats.ExecutionsFallback);
      Result := VM.Execute(Module, FuncIdx, Args, ResultVal);
      Exit;
    end;
  end;

  { Populate pure-POD JIT execution context (ZERO managed fields, ZERO fpc_initialize/finalize!) }
  Ctx.JIT := Self;
  Ctx.VM := VM;
  Ctx.ActiveModule := Module;
  Ctx.ActiveModIdx := ModIdx;
  if Length(FModules[ModIdx].FastEntries) > 0 then
  begin
    Ctx.ModuleFastTable := @FModules[ModIdx].FastEntries[0];
    Ctx.ModuleCEntries := @FModules[ModIdx].CEntries[0];
  end
  else
  begin
    Ctx.ModuleFastTable := nil;
    Ctx.ModuleCEntries := nil;
  end;
  Ctx.ModuleFuncCount := FModules[ModIdx].FuncCount;
  Ctx.ActiveFuncId := FuncIdx;

  Ctx.StackBasePtr := @V.FStack[0];
  Ctx.EvalSP := @V.FStack[0];
  Ctx.StackLimitPtr := @V.FStack[V.FConfig.MaxOperandStack];
  Ctx.StackKindsPtr := @V.FStackKinds[0];

  Ctx.LocalsArenaStart := @V.FLocals[0];
  Ctx.LocalsArenaBytes := QWord(Length(V.FLocals)) * SizeOf(Int64);
  Ctx.CurLocalsPtr := @V.FLocals[0];
  Ctx.LocalKindsPtr := @V.FLocalKinds[0];
  Ctx.CurLocalKindsPtr := @V.FLocalKinds[0];

  Ctx.GlobalsPtr := @V.FGlobals[0];
  Ctx.GlobalsArenaBytes := QWord(Length(V.FGlobals)) * SizeOf(Int64);
  Ctx.GlobalKindsPtr := @V.FGlobalKinds[0];
  Ctx.GlobalCount := Length(V.FGlobals);

  Ctx.FrameTop := 0;
  Ctx.MaxFrames := V.FConfig.MaxCallDepth;
  Ctx.LocalBase := 0;
  Ctx.LocalTop := FD^.LocalCount;
  Ctx.MaxLocals := V.FConfig.MaxLocalSlots;
  Ctx.ScratchTop := 0;
  Ctx.CurStackBasePtr := @V.FStack[0];
  Ctx.FramesPtr := @V.FFrames[0];
  Ctx.OverflowCountPtr := @V.FOverflowCount;

  if V.FConfig.MaxInstructions > 0 then
    Ctx.InitialBudget := V.FConfig.MaxInstructions
  else
    Ctx.InitialBudget := High(Int64);
  Ctx.Budget := Ctx.InitialBudget;
  Ctx.PeakSP := 0;
  Ctx.PeakLocalTop := FD^.LocalCount;
  Ctx.PeakFrameTop := 1;
  Ctx.HostCalls := 0;
  Ctx.ScriptCalls := 1;
  Ctx.RootRetVal := 0;
  Ctx.RootRetStrPtr := @ResultVal.StrVal;
  Ctx.HasRootRet := 0;
  Ctx.RootRetIsStr := 0;
  Ctx.Halted := 0;
  Ctx.TouchedStrings := Ord(HasStrArg);
  Ctx.ErrCode := Ord(vmOk);
  Ctx.ErrPC := -1;
  Ctx.ActiveHostPC := -1;
  Ctx.ActiveHostIdx := -1;
  Ctx.PrevCtx := PrevCtx;

  Inc(FStats.ExecutionsJIT);
  gActiveJITCtx := @Ctx;
  RetCode := InvokeJITEntrySafe(EntryPtr, @Ctx, V);
  gActiveJITCtx := PrevCtx;

  if RetCode = 0 then
  begin
    if Ctx.HasRootRet <> 0 then
    begin
      if Ctx.RootRetIsStr <> 0 then
        ResultVal.Kind := xvkString
      else
      begin
        ResultVal.Kind := xvkInt;
        ResultVal.IntVal := Ctx.RootRetVal;
        ResultVal.FloatVal := SlotI64ToSingle(Ctx.RootRetVal);
        ResultVal.PtrVal := Pointer(PtrUInt(Ctx.RootRetVal));
      end;
    end
    else
    begin
      { opHalt without opRet: capture top-of-stack if HasReturnVal }
      FinalSP := HelperGetSP(@Ctx);
      if (FinalSP > 0) and FD^.HasReturnVal then
      begin
        Dec(FinalSP);
        if FuncMayUseStrings and (V.FStackKinds[FinalSP] = cSlotKindString) then
        begin
          ResultVal := XValStr(V.FStrStack[FinalSP]);
          V.FStrStack[FinalSP] := '';
          V.FStackKinds[FinalSP] := cSlotKindRaw;
        end
        else
        begin
          ResultVal.Kind := xvkInt;
          ResultVal.IntVal := V.FStack[FinalSP];
          ResultVal.FloatVal := SlotI64ToSingle(V.FStack[FinalSP]);
          ResultVal.PtrVal := Pointer(PtrUInt(V.FStack[FinalSP]));
        end;
      end;
    end;
    Result := True;
  end
  else
  begin
    SetJITTrapErrorSlow(V, @Ctx, RetCode);
    Result := False;
  end;

  SP := Ctx.PeakSP;
  FinalSP := HelperGetSP(@Ctx);
  if FinalSP > SP then SP := FinalSP;
  if Ctx.TouchedStrings <> 0 then
    CleanupJITStringsSlow(V, @Ctx, SP);

  if V.FOverflowCount > V.FFrames[0].OverflowMark then
    HelperFreeOverflowTo(V, V.FFrames[0].OverflowMark);

  if Ctx.Budget < 0 then
    V.FStats.InstructionsExecuted := Ctx.InitialBudget
  else
    V.FStats.InstructionsExecuted := Ctx.InitialBudget - Ctx.Budget;
  V.FStats.PeakOperandStack := SP;
  V.FStats.PeakCallDepth := Ctx.PeakFrameTop;
  V.FStats.HostCallsExecuted := Ctx.HostCalls;
  V.FStats.ScriptCallsExecuted := Ctx.ScriptCalls;
end;

function TXScriptJIT64.ExecuteJITByName(VM: TXScriptVM; Module: TXScriptModule;
  const FuncName: AnsiString; const Args: array of TXScriptValue;
  out ResultVal: TXScriptValue): Boolean;
var
  FuncId: Integer;
begin
  ResultVal := XValNone;
  if (Module = nil) or (VM = nil) then
  begin
    Result := False;
    Exit;
  end;
  FuncId := Module.FindFunction(FuncName);
  if FuncId < 0 then
  begin
    Result := VM.ExecuteByName(Module, FuncName, Args, ResultVal);
    Exit;
  end;
  Result := ExecuteJIT(VM, Module, FuncId, Args, ResultVal);
end;

function TXScriptJIT64.GetStats: TXScriptJIT64Stats;
begin
  Result := FStats;
end;

{$ELSE}
{===============================================================================
  WIN32 / DELPHI 7 CLEAN NO-OP FALLBACK STUB
===============================================================================}

constructor TXScriptJIT64.Create;
begin
  inherited Create;
  FEnabled := False;
  FillChar(FStats, SizeOf(FStats), 0);
end;

destructor TXScriptJIT64.Destroy;
begin
  FreeAll;
  inherited Destroy;
end;

function TXScriptJIT64.CanJITFunction(Module: TXScriptModule; FuncIdx: Integer): Boolean;
begin
  Result := False;
end;

function TXScriptJIT64.CompileFunction(Module: TXScriptModule; FuncIdx: Integer): Pointer;
begin
  Result := nil;
end;

function TXScriptJIT64.CompileModule(Module: TXScriptModule): Integer;
begin
  Result := 0;
end;

procedure TXScriptJIT64.InvalidateModule(Module: TXScriptModule);
begin
end;

function TXScriptJIT64.ExecuteJIT(VM: TXScriptVM; Module: TXScriptModule; FuncIdx: Integer;
  const Args: array of TXScriptValue; out ResultVal: TXScriptValue): Boolean;
begin
  Inc(FStats.ExecutionsFallback);
  if VM <> nil then
    Result := VM.Execute(Module, FuncIdx, Args, ResultVal)
  else
  begin
    ResultVal := XValNone;
    Result := False;
  end;
end;

function TXScriptJIT64.ExecuteJITByName(VM: TXScriptVM; Module: TXScriptModule;
  const FuncName: AnsiString; const Args: array of TXScriptValue;
  out ResultVal: TXScriptValue): Boolean;
begin
  Inc(FStats.ExecutionsFallback);
  if VM <> nil then
    Result := VM.ExecuteByName(Module, FuncName, Args, ResultVal)
  else
  begin
    ResultVal := XValNone;
    Result := False;
  end;
end;

procedure TXScriptJIT64.FreeAll;
begin
end;

function TXScriptJIT64.GetStats: TXScriptJIT64Stats;
begin
  Result := FStats;
end;

{$ENDIF}

{===============================================================================
  RIGOROUS 23-TEST VERIFICATION SUITE & PERFORMANCE BENCHMARK
===============================================================================}

type
  TTestJITPackedStruct = packed record
    BVal: Byte;         { +0  (1B) }
    S16Val: SmallInt;   { +1  (2B) }
    U16Val: Word;       { +3  (2B) }
    I32Val: Int32;      { +5  (4B) }
    U32Val: LongWord;   { +9  (4B) }
    I64Val: Int64;      { +13 (8B) }
    F32Val: Single;     { +21 (4B) }
    BoolVal: Boolean;   { +25 (1B) }
    PtrVal: Pointer;    { +26 (8B on Win64, 4B on Win32) }
  end;

  TTestJITEntity = class(TObject)
  public
    Tag: Integer;
  end;

function JITTestHost_Mixed(A: Integer; B: Single; const S: AnsiString;
  var OutInt: Integer; var OutF: Single; var OutStr: AnsiString): AnsiString; stdcall;
begin
  OutInt := -A * 3 - 7;
  OutF := B * 1.5 + 2.25;
  OutStr := OutStr + ':' + S;
  Result := S + '#' + IntToStr(OutInt);
end;

procedure JITTestHost_RaiseErr(Code: Integer); stdcall;
begin
  raise Exception.CreateFmt('JITHostTrap(%d)', [Code]);
end;

var
  gJITTestHostAcc: Integer = 0;

function JITTestHost_GetZero: Integer; stdcall;
begin
  Result := 12345;
end;

function JITTestHost_GetBool: Boolean; stdcall;
begin
  Result := True;
end;

function JITTestHost_GetFloat: Single; stdcall;
begin
  Result := 2.5;
end;

function JITTestHost_Inc1(A: Integer): Integer; stdcall;
begin
  Result := A + 7;
end;

function JITTestHost_Bool1(Flag: Boolean): Integer; stdcall;
begin
  if Flag then
    Result := 111
  else
    Result := -222;
end;

function JITTestHost_Add2(A, B: Integer): Integer; stdcall;
begin
  Result := A * 3 - B;
end;

function JITTestHost_Mix3(X, Y: Single; Flag: Boolean): Integer; stdcall;
begin
  if Flag then
    Result := Round(X * 10.0 + Y)
  else
    Result := Round(X - Y);
end;

function JITTestHost_Mix4F(A: Integer; X: Single; Flag: Boolean; Y: Single): Single; stdcall;
begin
  if Flag then
    Result := A + X * Y
  else
    Result := A - X - Y;
end;

procedure JITTestHost_VoidAcc(Delta: Integer); stdcall;
begin
  Inc(gJITTestHostAcc, Delta);
end;

var
  gT28_JIT: TXScriptJIT64 = nil;
  gT28_VM: TXScriptVM = nil;
  gT28_Mod: TXScriptModule = nil;
  gT28_InnerFuncId: Integer = -1;
  gT28_InnerResult: Int64 = 0;
  gT28_InnerOk: Boolean = False;

function JITTestHost_Reentrant2(A, B: Integer): Integer; stdcall;
var
  InnerRes: TXScriptValue;
begin
  gT28_InnerOk := gT28_JIT.ExecuteJIT(gT28_VM, gT28_Mod, gT28_InnerFuncId,
    [XValInt(A), XValInt(B)], InnerRes);
  gT28_InnerResult := InnerRes.IntVal;
  Result := Integer(InnerRes.IntVal) + 7;
end;

type
  TTestNothingUnitObj = packed record
    BBuilt: Byte;             { +0 }
    BDead: Byte;              { +1 }
    SndWalkProc: Byte;        { +2 }
    Pad0: Byte;               { +3 }
    Id: Int32;                { +4 }
    HP: Int32;                { +8 }
    ProgressTick: Int32;      { +12 }
    SndWalkType: Int32;       { +16 }
    Pl: Int32;                { +20 }
    UniqRnd: Single;          { +24 }
    LastProgressTime: Single; { +28 }
    AttackDelay: Single;      { +32 }
    LastTimeTopology: Single; { +36 }
    LastTimeScanGrid: Single; { +40 }
    LastTimeIdleGrid: Single; { +44 }
    StandTime: Single;        { +48 }
    ExitDelay: Single;        { +52 }
    LastSearchEnemy: Single;  { +56 }
  end;

var
  gT28_GameTime: Single = 10.5;
  gT28_IsClient: Byte = 0;
  gT28_IsReplay: Byte = 0;
  gT29_LanMode: Integer = 0;
  gT29_RecMode: Integer = 0;
  gT29_MovieBlock: Byte = 0;
  gT29_ObjPtr: Pointer = nil;
  gT29_NestedHits: Integer = 0;

function JITTestHost_NothingGameTime: Single; stdcall;
begin
  Result := gT28_GameTime;
end;

function JITTestHost_NothingMyHandle: Integer; stdcall;
begin
  Result := 1001;
end;

function JITTestHost_NothingStatesTag: Integer; stdcall;
begin
  Result := $00000105;
end;

function JITTestHost_NothingPlayable: Boolean; stdcall;
begin
  Result := True;
end;

function JITTestHost_NothingPlayerHnd(MyHnd: Integer): Integer; stdcall;
begin
  Result := MyHnd + 50;
end;

function JITTestHost_T29LanMode: Integer; stdcall;
begin
  Result := gT29_LanMode;
end;

function JITTestHost_T29RecMode: Integer; stdcall;
begin
  Result := gT29_RecMode;
end;

function JITTestHost_T29PlayerHndByIdx(PlIdx: Integer): Integer; stdcall;
begin
  Result := PlIdx + 100;
end;

function JITTestHost_T29StatesTagByHnd(Hnd: Integer): Integer; stdcall;
begin
  if Hnd <> 0 then
    Result := $00000105
  else
    Result := 0;
end;

function JITTestHost_T29GetSMHandle(GoHnd: Integer): Integer; stdcall;
begin
  if GoHnd <> 0 then
    Result := GoHnd * 2
  else
    Result := 0;
end;

function JITTestHost_T29SMArgData(SmHnd, ArgInd: Integer): Pointer; stdcall;
begin
  if (SmHnd <> 0) and (ArgInd = 0) then
    Result := gT29_ObjPtr
  else
    Result := nil;
end;

procedure JITTestHost_T29RecordNested(Val: Integer); stdcall;
begin
  Inc(gT29_NestedHits, Val);
end;

procedure JITTestHost_NothingColdStr(const S: AnsiString); stdcall;
begin
  if Length(S) > 0 then
    Inc(gJITTestHostAcc);
end;

function RunScriptJIT64SelfTest: Boolean;
var
  Report: AnsiString;
begin
  Result := RunScriptJIT64SelfTest(Report);
end;

function RunScriptJIT64SelfTest(out SummaryReport: AnsiString): Boolean;
var
  Bench: TXScriptJIT64BenchmarkResult;
begin
  Result := RunScriptJIT64SelfTest(SummaryReport, Bench);
end;

function RunScriptJIT64SelfTest(out SummaryReport: AnsiString;
  out BenchResult: TXScriptJIT64BenchmarkResult): Boolean;
var
  B: TXScriptBytecodeBuilder;
  VM: TXScriptVM;
  JIT: TXScriptJIT64;
  Passed, Failed: Integer;
  Report: AnsiString;
  QFreq, T0, T1: Int64;

  function NowMs(StartTick, EndTick: Int64): Double;
  begin
    if QFreq > 0 then
      Result := ((EndTick - StartTick) * 1000.0) / QFreq
    else
      Result := 0.0;
  end;

  procedure Check(Cond: Boolean; const TestName, Detail: AnsiString);
  begin
    if Cond then
    begin
      Inc(Passed);
      Report := Report + '  [PASS] ' + TestName + ' - ' + Detail + cCRLF;
    end
    else
    begin
      Inc(Failed);
      Report := Report + '  [FAIL] ' + TestName + ' - ' + Detail + cCRLF;
    end;
  end;

  { Compare VM.Execute vs JIT.ExecuteJIT bit-for-bit on same Module + Func + Args }
  function RunParity(M: TXScriptModule; const FuncName: AnsiString;
    const Args: array of TXScriptValue; out VMRes, JITRes: TXScriptValue;
    out VMOk, JITOk: Boolean; out VMErr, JITErr: TXScriptVMError;
    out VMErrPC, JITErrPC: Integer): Boolean;
  begin
    VMOk := VM.ExecuteByName(M, FuncName, Args, VMRes);
    VMErr := VM.Stats.LastError;
    VMErrPC := VM.Stats.LastErrorPC;

    JITOk := JIT.ExecuteJITByName(VM, M, FuncName, Args, JITRes);
    JITErr := VM.Stats.LastError;
    JITErrPC := VM.Stats.LastErrorPC;

    Result :=
      (VMOk = JITOk) and
      (VMErr = JITErr) and
      (VMRes.Kind = JITRes.Kind) and
      (VMRes.IntVal = JITRes.IntVal) and
      (VMRes.StrVal = JITRes.StrVal);
  end;

  procedure RunTest01_TightSumLoop;
  var
    M: TXScriptModule;
    LblLoop, LblDone: Integer;
    VRes, JRes: TXScriptValue;
    VOk, JOk, Par: Boolean;
    VE, JE: TXScriptVMError;
    VPC, JPC: Integer;
  begin
    B.Reset('T01_SumLoop');
    { func SumLoop(N): sum := 0; i := 0; while i < N do begin sum += i; i += 1; end; return sum; }
    B.BeginFunction('SumLoop', 1, 3, True);
    LblLoop := B.AllocLabel;
    LblDone := B.AllocLabel;
    B.EmitPushInt32(0); B.EmitStoreLocal(1); { sum }
    B.EmitPushInt32(0); B.EmitStoreLocal(2); { i }
    B.MarkLabel(LblLoop);
    B.EmitLoadLocal(2); B.EmitLoadLocal(0); B.EmitJmpIfCmpI(cmpGe, LblDone);
    B.EmitLoadLocal(1); B.EmitLoadLocal(2); B.EmitAddI; B.EmitStoreLocal(1);
    B.EmitIncLocal(2, 1);
    B.EmitJmp(LblLoop);
    B.MarkLabel(LblDone);
    B.EmitLoadLocal(1);
    B.EmitRet(True);
    B.EndFunction;
    M := B.Build;
    try
      VM.Config := DefaultScriptVMConfig;
      Par := RunParity(M, 'SumLoop', [XValInt(100000)], VRes, JRes, VOk, JOk, VE, JE, VPC, JPC);
      Check(Par and JOk and (JRes.IntVal = Int64(4999950000)),
        'Test01_TightSumLoop', Format('VM=%d JIT=%d', [VRes.IntVal, JRes.IntVal]));
    finally
      JIT.InvalidateModule(M);
      M.Free;
    end;
  end;

  procedure RunTest02_NestedLoops;
  var
    M: TXScriptModule;
    LblY, LblX, LblEndX, LblEndY: Integer;
    VRes, JRes: TXScriptValue;
    VOk, JOk, Par: Boolean;
    VE, JE: TXScriptVMError;
    VPC, JPC: Integer;
  begin
    B.Reset('T02_Nested');
    { locals: 0=W, 1=H, 2=y, 3=x, 4=acc }
    B.BeginFunction('Nested2D', 2, 5, True);
    LblY := B.AllocLabel; LblX := B.AllocLabel;
    LblEndX := B.AllocLabel; LblEndY := B.AllocLabel;
    B.EmitPushInt32(0); B.EmitStoreLocal(4);
    B.EmitPushInt32(0); B.EmitStoreLocal(2);
    B.MarkLabel(LblY);
    B.EmitLoadLocal(2); B.EmitLoadLocal(1); B.EmitJmpIfCmpI(cmpGe, LblEndY);
    B.EmitPushInt32(0); B.EmitStoreLocal(3);
    B.MarkLabel(LblX);
    B.EmitLoadLocal(3); B.EmitLoadLocal(0); B.EmitJmpIfCmpI(cmpGe, LblEndX);
    { acc := acc + (y * 13 + x * 7) }
    B.EmitLoadLocal(4);
    B.EmitLoadLocal(2); B.EmitPushInt32(13); B.EmitMulI;
    B.EmitLoadLocal(3); B.EmitPushInt32(7); B.EmitMulI;
    B.EmitAddI; B.EmitAddI; B.EmitStoreLocal(4);
    B.EmitIncLocal(3, 1);
    B.EmitJmp(LblX);
    B.MarkLabel(LblEndX);
    B.EmitIncLocal(2, 1);
    B.EmitJmp(LblY);
    B.MarkLabel(LblEndY);
    B.EmitLoadLocal(4);
    B.EmitRet(True);
    B.EndFunction;
    M := B.Build;
    try
      Par := RunParity(M, 'Nested2D', [XValInt(80), XValInt(60)], VRes, JRes, VOk, JOk, VE, JE, VPC, JPC);
      Check(Par and JOk, 'Test02_NestedLoops', Format('VM=%d JIT=%d', [VRes.IntVal, JRes.IntVal]));
    finally
      JIT.InvalidateModule(M);
      M.Free;
    end;
  end;

  procedure RunTest03_IntBitwiseALU;
  var
    M: TXScriptModule;
    VRes, JRes: TXScriptValue;
    VOk, JOk, Par: Boolean;
    VE, JE: TXScriptVMError;
    VPC, JPC: Integer;
  begin
    B.Reset('T03_ALU');
    B.BeginFunction('ALU', 0, 4, True);
    { ((100 + 50) * 3 - 10) div 4 + (29 mod 6) = 115 }
    B.EmitPushInt32(100); B.EmitPushInt32(50); B.EmitAddI;
    B.EmitPushInt32(3); B.EmitMulI; B.EmitPushInt32(10); B.EmitSubI;
    B.EmitPushInt32(4); B.EmitDivI;
    B.EmitPushInt32(29); B.EmitPushInt32(6); B.EmitModI; B.EmitAddI;
    B.EmitStoreLocal(0);
    { Negative div/mod + neg }
    B.EmitPushInt32(-123); B.EmitPushInt32(10); B.EmitDivI;
    B.EmitPushInt32(-123); B.EmitPushInt32(10); B.EmitModI; B.EmitAddI;
    B.EmitNegI;
    B.EmitStoreLocal(1);
    { Bitwise & shifts including shift >= 64 (and 63), logical shr vs arith sar }
    B.EmitPushInt64(Int64(-256));
    B.EmitPushInt32(4); B.EmitShr(True);  { arith sar -> -16 }
    B.EmitPushInt64(Int64(-256));
    B.EmitPushInt32(60); B.EmitShr(False); { logical shr -> 15 }
    B.EmitAddI;
    B.EmitPushInt32($F0); B.EmitPushInt32($3C); B.EmitAnd;
    B.EmitPushInt32($03); B.EmitOr;
    B.EmitPushInt32($05); B.EmitXor;
    B.EmitPushInt32(66); B.EmitShl; { 66 and 63 = 2 }
    B.EmitAddI;
    B.EmitPushInt32(0); B.EmitNot(True);  { logical not 0 -> 1 }
    B.EmitPushInt32(42); B.EmitNot(True); { logical not 42 -> 0 }
    B.EmitSubI;
    B.EmitPushInt32(5); B.EmitNot(False); { bitwise not 5 -> -6 }
    B.EmitAddI;
    B.EmitAddI;
    B.EmitStoreLocal(2);
    { Combine }
    B.EmitLoadLocal(0); B.EmitLoadLocal(1); B.EmitAddI;
    B.EmitLoadLocal(2); B.EmitAddI;
    B.EmitRet(True);
    B.EndFunction;
    M := B.Build;
    try
      Par := RunParity(M, 'ALU', [], VRes, JRes, VOk, JOk, VE, JE, VPC, JPC);
      Check(Par and JOk, 'Test03_IntBitwiseALU', Format('VM=%d JIT=%d', [VRes.IntVal, JRes.IntVal]));
    finally
      JIT.InvalidateModule(M);
      M.Free;
    end;
  end;

  procedure RunTest04_DivModEdgeCases;
  var
    M: TXScriptModule;
    VRes, JRes: TXScriptValue;
    VOk, JOk, Par: Boolean;
    VE, JE: TXScriptVMError;
    VPC, JPC: Integer;
  begin
    B.Reset('T04_DivEdge');
    B.BeginFunction('DivEdge', 0, 2, True);
    B.EmitPushInt64(Low(Int64)); B.EmitPushInt32(-1); B.EmitDivI; B.EmitStoreLocal(0);
    B.EmitPushInt64(Low(Int64)); B.EmitPushInt32(-1); B.EmitModI; B.EmitStoreLocal(1);
    B.EmitLoadLocal(0); B.EmitLoadLocal(1); B.EmitXor;
    B.EmitRet(True);
    B.EndFunction;
    M := B.Build;
    try
      Par := RunParity(M, 'DivEdge', [], VRes, JRes, VOk, JOk, VE, JE, VPC, JPC);
      Check(Par and JOk and (JRes.IntVal = Low(Int64)),
        'Test04_DivModEdgeCases', Format('VM=%d JIT=%d', [VRes.IntVal, JRes.IntVal]));
    finally
      JIT.InvalidateModule(M);
      M.Free;
    end;
  end;

  procedure RunTest05_CastIntWidths;
  var
    M: TXScriptModule;
    VRes, JRes: TXScriptValue;
    VOk, JOk, Par: Boolean;
    VE, JE: TXScriptVMError;
    VPC, JPC: Integer;
  begin
    B.Reset('T05_Cast');
    B.BeginFunction('CastWidths', 0, 1, True);
    { Test every opCastInt kind }
    B.EmitPushInt64($123456789ABCDEF5); B.EmitCastInt(indInt8);   { $F5 = 245 }
    B.EmitPushInt64($0000FFFF);         B.EmitCastInt(indInt16);  { -1 }
    B.EmitAddI;
    B.EmitPushInt64(-1);                B.EmitCastInt(indUInt16); { 65535 }
    B.EmitAddI;
    B.EmitPushInt64($00000000FFFFFFF0); B.EmitCastInt(indInt32);  { -16 }
    B.EmitAddI;
    B.EmitPushInt64(-5);                B.EmitCastInt(indUInt32); { $FFFFFFFB }
    B.EmitAddI;
    B.EmitPushInt32(99);                B.EmitCastInt(indBoolean);{ 1 }
    B.EmitAddI;
    B.EmitPushInt32(0);                 B.EmitCastInt(indBoolean);{ 0 }
    B.EmitAddI;
    B.EmitRet(True);
    B.EndFunction;
    M := B.Build;
    try
      Par := RunParity(M, 'CastWidths', [], VRes, JRes, VOk, JOk, VE, JE, VPC, JPC);
      Check(Par and JOk, 'Test05_CastIntWidths', Format('VM=%d JIT=%d', [VRes.IntVal, JRes.IntVal]));
    finally
      JIT.InvalidateModule(M);
      M.Free;
    end;
  end;

  procedure RunTest06_SignedUnsignedCmp;
  var
    M: TXScriptModule;
    Cmp: TXScriptCmpOp;
    VRes, JRes: TXScriptValue;
    VOk, JOk, Par: Boolean;
    VE, JE: TXScriptVMError;
    VPC, JPC: Integer;
  begin
    B.Reset('T06_CmpI');
    B.BeginFunction('CmpAll', 2, 3, True);
    B.EmitPushInt32(0); B.EmitStoreLocal(2);
    for Cmp := Low(TXScriptCmpOp) to High(TXScriptCmpOp) do
    begin
      B.EmitLoadLocal(2); B.EmitPushInt32(1); B.EmitShl;
      B.EmitLoadLocal(0); B.EmitLoadLocal(1); B.EmitCmpI(Cmp);
      B.EmitOr;
      B.EmitStoreLocal(2);
    end;
    B.EmitLoadLocal(2);
    B.EmitRet(True);
    B.EndFunction;
    M := B.Build;
    try
      { Compare -1 ($FFFFFFFFFFFFFFFF) vs 5: signed -1 < 5, unsigned32 $FFFFFFFF > 5! }
      Par := RunParity(M, 'CmpAll', [XValInt(-1), XValInt(5)], VRes, JRes, VOk, JOk, VE, JE, VPC, JPC);
      Check(Par and JOk, 'Test06_SignedUnsignedCmp',
        Format('bitmask(-1 vs 5) VM=0x%x JIT=0x%x', [VRes.IntVal, JRes.IntVal]));
    finally
      JIT.InvalidateModule(M);
      M.Free;
    end;
  end;

  procedure RunTest07_FloatMathSSE2;
  var
    M: TXScriptModule;
    Cmp: TXScriptCmpOp;
    VRes, JRes: TXScriptValue;
    VOk, JOk, Par: Boolean;
    VE, JE: TXScriptVMError;
    VPC, JPC: Integer;
    NegZero, NaNVal: Single;
  begin
    NegZero := Int32BitsToSingle(Int32($80000000));
    NaNVal := Int32BitsToSingle(Int32($7FC00000));

    B.Reset('T07_Float');
    B.BeginFunction('FloatTest', 2, 4, True);
    { (((a + b) * -2.5) - 1.25) / 0.5 -> float, plus int<->float + all 6 CmpF predicates }
    B.EmitLoadLocal(0); B.EmitLoadLocal(1); B.EmitAddF;
    B.EmitPushFloat(-2.5); B.EmitMulF;
    B.EmitPushFloat(1.25); B.EmitSubF;
    B.EmitPushFloat(0.5);  B.EmitDivF;
    B.EmitNegF;
    B.EmitFloatToInt;
    B.EmitIntToFloat;
    B.EmitPushFloat(0.5); B.EmitAddF;
    B.EmitStoreLocal(2);

    { Pack all 6 CmpF results for (1.5 vs 2.5), (2.5 vs 2.5), (-3.5 vs -1.5), (-0.0 vs +0.0) }
    B.EmitPushInt32(0); B.EmitStoreLocal(3);
    for Cmp := cmpEq to cmpGe do
    begin
      B.EmitLoadLocal(3); B.EmitPushInt32(1); B.EmitShl;
      B.EmitPushFloat(1.5); B.EmitPushFloat(2.5); B.EmitCmpF(Cmp);
      B.EmitOr; B.EmitStoreLocal(3);
    end;
    for Cmp := cmpEq to cmpGe do
    begin
      B.EmitLoadLocal(3); B.EmitPushInt32(1); B.EmitShl;
      B.EmitPushFloat(2.5); B.EmitPushFloat(2.5); B.EmitCmpF(Cmp);
      B.EmitOr; B.EmitStoreLocal(3);
    end;
    for Cmp := cmpEq to cmpGe do
    begin
      B.EmitLoadLocal(3); B.EmitPushInt32(1); B.EmitShl;
      B.EmitPushFloat(-3.5); B.EmitPushFloat(-1.5); B.EmitCmpF(Cmp);
      B.EmitOr; B.EmitStoreLocal(3);
    end;
    for Cmp := cmpEq to cmpGe do
    begin
      B.EmitLoadLocal(3); B.EmitPushInt32(1); B.EmitShl;
      B.EmitPushFloat(NegZero); B.EmitPushFloat(0.0); B.EmitCmpF(Cmp);
      B.EmitOr; B.EmitStoreLocal(3);
    end;
    { Return (SingleBits(local2) shl 24) xor local3 }
    B.EmitLoadLocal(2); B.EmitPushInt32(24); B.EmitShl;
    B.EmitLoadLocal(3); B.EmitXor;
    B.EmitRet(True);
    B.EndFunction;

    { IEEE-754 QNaN safety test (JIT ucomiss never raises #IA on QNaN: Eq/Lt/Le/Gt/Ge=0, Ne=1 -> bitmask $10) }
    B.BeginFunction('NaNTest', 0, 1, True);
    B.EmitPushInt32(0); B.EmitStoreLocal(0);
    for Cmp := cmpEq to cmpGe do
    begin
      B.EmitLoadLocal(0); B.EmitPushInt32(1); B.EmitShl;
      B.EmitPushFloat(NaNVal); B.EmitPushFloat(1.0); B.EmitCmpF(Cmp);
      B.EmitOr; B.EmitStoreLocal(0);
    end;
    B.EmitLoadLocal(0);
    B.EmitRet(True);
    B.EndFunction;

    M := B.Build;
    try
      Par := RunParity(M, 'FloatTest', [XValFloat(3.75), XValFloat(-1.25)],
        VRes, JRes, VOk, JOk, VE, JE, VPC, JPC);
      Check(Par and JOk, 'Test07_FloatMathSSE2',
        Format('VM=0x%x JIT=0x%x', [VRes.IntVal, JRes.IntVal]));

      {$IFDEF XSCRIPT_JIT64_NATIVE}
      JOk := JIT.ExecuteJITByName(VM, M, 'NaNTest', [], JRes);
      Check(JOk and (JRes.IntVal = $10), 'Test07b_FloatNaNSafeJIT',
        Format('QNaN CmpF bitmask=0x%x (expected 0x10)', [JRes.IntVal]));
      {$ENDIF}
    finally
      JIT.InvalidateModule(M);
      M.Free;
    end;
  end;

  procedure RunTest08_StackOpsAndConst64;
  var
    M: TXScriptModule;
    VRes, JRes: TXScriptValue;
    VOk, JOk, Par: Boolean;
    VE, JE: TXScriptVMError;
    VPC, JPC: Integer;
  begin
    B.Reset('T08_Stack');
    B.BeginFunction('StackOps', 0, 1, True);
    B.EmitNop;
    B.EmitPushInt64($1122334455667788);
    B.EmitDup;
    B.EmitPushPtr(Pointer($0000123456789ABC));
    B.EmitSwap;
    B.EmitPop;
    B.EmitXor;
    B.EmitHalt;
    B.EndFunction;
    M := B.Build;
    try
      Par := RunParity(M, 'StackOps', [], VRes, JRes, VOk, JOk, VE, JE, VPC, JPC);
      Check(Par and JOk, 'Test08_StackOpsAndConst64',
        Format('VM=0x%x JIT=0x%x', [VRes.IntVal, JRes.IntVal]));
    finally
      JIT.InvalidateModule(M);
      M.Free;
    end;
  end;

  procedure RunTest09_GlobalsVMAndExternalPtr;
  var
    M: TXScriptModule;
    ExtI32: Int32;
    ExtByte: Byte;
    ExtF: Single;
    ExtBool: Boolean;
    VRes, JRes: TXScriptValue;
    VOk, JOk, Par: Boolean;
    G0: Integer;
    ExtI32_V, ExtI32_J: Int32;
    ExtByte_V, ExtByte_J: Byte;
  begin
    ExtI32 := 1000;
    ExtByte := 200;
    ExtF := 4.5;
    ExtBool := False;

    B.Reset('T09_Globals');
    G0 := B.AllocGlobal;
    B.BeginFunction('GlobalsTest', 0, 1, True);
    { Mutate VM global + external host pointers }
    B.EmitLoadGlobal(G0); B.EmitPushInt32(17); B.EmitAddI; B.EmitStoreGlobal(G0);
    B.EmitLoadGlobalPtr(@ExtI32, indInt32); B.EmitPushInt32(-2500); B.EmitAddI;
    B.EmitStoreGlobalPtr(@ExtI32, indInt32);
    B.EmitLoadGlobalPtr(@ExtByte, indInt8); B.EmitPushInt32(10); B.EmitAddI;
    B.EmitStoreGlobalPtr(@ExtByte, indInt8);
    B.EmitLoadGlobalPtr(@ExtF, indFloat); B.EmitPushFloat(2.0); B.EmitMulF;
    B.EmitStoreGlobalPtr(@ExtF, indFloat);
    B.EmitPushInt32(1); B.EmitStoreGlobalPtr(@ExtBool, indBoolean);
    { Return sum }
    B.EmitLoadGlobal(G0);
    B.EmitLoadGlobalPtr(@ExtI32, indInt32); B.EmitAddI;
    B.EmitLoadGlobalPtr(@ExtByte, indInt8); B.EmitAddI;
    B.EmitLoadGlobalPtr(@ExtF, indFloat); B.EmitFloatToInt; B.EmitAddI;
    B.EmitLoadGlobalPtr(@ExtBool, indBoolean); B.EmitAddI;
    B.EmitRet(True);
    B.EndFunction;
    M := B.Build;
    try
      VM.ResetGlobals;
      VM.SetGlobalInt(G0, 50);
      ExtI32 := 1000; ExtByte := 200; ExtF := 4.5; ExtBool := False;
      VOk := VM.ExecuteByName(M, 'GlobalsTest', [], VRes);
      ExtI32_V := ExtI32; ExtByte_V := ExtByte;

      VM.ResetGlobals;
      VM.SetGlobalInt(G0, 50);
      ExtI32 := 1000; ExtByte := 200; ExtF := 4.5; ExtBool := False;
      JOk := JIT.ExecuteJITByName(VM, M, 'GlobalsTest', [], JRes);
      ExtI32_J := ExtI32; ExtByte_J := ExtByte;

      Par := VOk and JOk and (VRes.IntVal = JRes.IntVal) and
             (ExtI32_V = ExtI32_J) and (ExtByte_V = ExtByte_J) and ExtBool;
      Check(Par, 'Test09_GlobalsVMAndExternalPtr',
        Format('VM=%d JIT=%d ExtI32=%d ExtByte=%d', [VRes.IntVal, JRes.IntVal, ExtI32_J, ExtByte_J]));
    finally
      JIT.InvalidateModule(M);
      M.Free;
    end;
  end;

  procedure RunTest10_IndirectAllWidths;
  var
    M: TXScriptModule;
    S_VM, S_JIT: TTestJITPackedStruct;
    VRes, JRes: TXScriptValue;
    VOk, JOk, Par: Boolean;
    OffS16, OffU16, OffI32, OffU32, OffI64, OffF32, OffBool, OffPtr: Int32;
  begin
    OffS16  := Int32(PtrUInt(@S_VM.S16Val)  - PtrUInt(@S_VM));
    OffU16  := Int32(PtrUInt(@S_VM.U16Val)  - PtrUInt(@S_VM));
    OffI32  := Int32(PtrUInt(@S_VM.I32Val)  - PtrUInt(@S_VM));
    OffU32  := Int32(PtrUInt(@S_VM.U32Val)  - PtrUInt(@S_VM));
    OffI64  := Int32(PtrUInt(@S_VM.I64Val)  - PtrUInt(@S_VM));
    OffF32  := Int32(PtrUInt(@S_VM.F32Val)  - PtrUInt(@S_VM));
    OffBool := Int32(PtrUInt(@S_VM.BoolVal) - PtrUInt(@S_VM));
    OffPtr  := Int32(PtrUInt(@S_VM.PtrVal)  - PtrUInt(@S_VM));

    B.Reset('T10_IndStruct');
    B.BeginFunction('MutateStruct', 1, 2, True);
    { Write every field width via opAddPtrOffset + opStoreInd }
    B.EmitLoadLocal(0); B.EmitPushInt32(251); B.EmitStoreInd(indInt8);
    B.EmitLoadLocal(0); B.EmitPushInt32(OffS16); B.EmitAddPtrOffset; B.EmitPushInt32(-12345); B.EmitStoreInd(indInt16);
    B.EmitLoadLocal(0); B.EmitPushInt32(OffU16); B.EmitAddPtrOffset; B.EmitPushInt32(55000); B.EmitStoreInd(indUInt16);
    B.EmitLoadLocal(0); B.EmitPushInt32(OffI32); B.EmitAddPtrOffset; B.EmitPushInt32(-987654); B.EmitStoreInd(indInt32);
    B.EmitLoadLocal(0); B.EmitPushInt32(OffU32); B.EmitAddPtrOffset; B.EmitPushInt64($DEADBEEF); B.EmitStoreInd(indUInt32);
    B.EmitLoadLocal(0); B.EmitPushInt32(OffI64); B.EmitAddPtrOffset; B.EmitPushInt64($0102030405060708); B.EmitStoreInd(indInt64);
    B.EmitLoadLocal(0); B.EmitPushInt32(OffF32); B.EmitAddPtrOffset; B.EmitPushFloat(-3.25); B.EmitStoreInd(indFloat);
    B.EmitLoadLocal(0); B.EmitPushInt32(OffBool); B.EmitAddPtrOffset; B.EmitPushInt32(77); B.EmitStoreInd(indBoolean);
    B.EmitLoadLocal(0); B.EmitPushInt32(OffPtr); B.EmitAddPtrOffset; B.EmitPushPtr(Pointer($00123450)); B.EmitStoreInd(indPointer);

    { Read back every field via opLoadInd and sum }
    B.EmitLoadLocal(0); B.EmitLoadInd(indInt8);
    B.EmitLoadLocal(0); B.EmitPushInt32(OffS16); B.EmitAddPtrOffset; B.EmitLoadInd(indInt16); B.EmitAddI;
    B.EmitLoadLocal(0); B.EmitPushInt32(OffU16); B.EmitAddPtrOffset; B.EmitLoadInd(indUInt16); B.EmitAddI;
    B.EmitLoadLocal(0); B.EmitPushInt32(OffI32); B.EmitAddPtrOffset; B.EmitLoadInd(indInt32); B.EmitAddI;
    B.EmitLoadLocal(0); B.EmitPushInt32(OffU32); B.EmitAddPtrOffset; B.EmitLoadInd(indUInt32); B.EmitAddI;
    B.EmitLoadLocal(0); B.EmitPushInt32(OffI64); B.EmitAddPtrOffset; B.EmitLoadInd(indInt64); B.EmitAddI;
    B.EmitLoadLocal(0); B.EmitPushInt32(OffF32); B.EmitAddPtrOffset; B.EmitLoadInd(indFloat); B.EmitFloatToInt; B.EmitAddI;
    B.EmitLoadLocal(0); B.EmitPushInt32(OffBool); B.EmitAddPtrOffset; B.EmitLoadInd(indBoolean); B.EmitAddI;
    B.EmitLoadLocal(0); B.EmitPushInt32(OffPtr); B.EmitAddPtrOffset; B.EmitLoadInd(indPointer); B.EmitAddI;
    B.EmitRet(True);
    B.EndFunction;
    M := B.Build;
    try
      FillChar(S_VM, SizeOf(S_VM), $AA);
      FillChar(S_JIT, SizeOf(S_JIT), $AA);
      VOk := VM.ExecuteByName(M, 'MutateStruct', [XValPtr(@S_VM)], VRes);
      JOk := JIT.ExecuteJITByName(VM, M, 'MutateStruct', [XValPtr(@S_JIT)], JRes);
      Par := VOk and JOk and (VRes.IntVal = JRes.IntVal) and
             CompareMem(@S_VM, @S_JIT, SizeOf(TTestJITPackedStruct));
      Check(Par, 'Test10_IndirectAllWidths',
        Format('VM=%d JIT=%d StructMemEq=%d', [VRes.IntVal, JRes.IntVal, Ord(CompareMem(@S_VM, @S_JIT, SizeOf(S_VM)))]));
    finally
      JIT.InvalidateModule(M);
      M.Free;
    end;
  end;

  procedure RunTest11_VarParamMutation;
  var
    M: TXScriptModule;
    VRes, JRes: TXScriptValue;
    VOk, JOk, Par: Boolean;
    VE, JE: TXScriptVMError;
    VPC, JPC: Integer;
  begin
    B.Reset('T11_VarParam');
    B.BeginFunction('VarMut', 0, 3, True);
    { Put dirty high bits in local 0, then store negative Int32 via @local0 -> must sign-extend! }
    B.EmitPushInt64($5555555511111111); B.EmitStoreLocal(0);
    B.EmitLoadLocalAddr(0); B.EmitPushInt32(-42); B.EmitStoreInd(indInt32);
    { Same for SmallInt into local 1 }
    B.EmitPushInt64($7777777722222222); B.EmitStoreLocal(1);
    B.EmitLoadLocalAddr(1); B.EmitPushInt32(-1000); B.EmitStoreInd(indInt16);
    { Same for Byte into local 2 }
    B.EmitPushInt64($8888888833333333); B.EmitStoreLocal(2);
    B.EmitLoadLocalAddr(2); B.EmitPushInt32($FF); B.EmitStoreInd(indInt8);
    { Sum: -42 + -1000 + 255 = -787 }
    B.EmitLoadLocal(0); B.EmitLoadLocal(1); B.EmitAddI;
    B.EmitLoadLocal(2); B.EmitAddI;
    B.EmitRet(True);
    B.EndFunction;
    M := B.Build;
    try
      Par := RunParity(M, 'VarMut', [], VRes, JRes, VOk, JOk, VE, JE, VPC, JPC);
      Check(Par and JOk and (JRes.IntVal = -787),
        'Test11_VarParamMutation', Format('VM=%d JIT=%d', [VRes.IntVal, JRes.IntVal]));
    finally
      JIT.InvalidateModule(M);
      M.Free;
    end;
  end;

  procedure RunTest12_FibRecursion;
  var
    M: TXScriptModule;
    FibFn, LblBase: Integer;
    VRes, JRes: TXScriptValue;
    VOk, JOk, Par: Boolean;
    VE, JE: TXScriptVMError;
    VPC, JPC: Integer;
  begin
    B.Reset('T12_Fib');
    FibFn := B.BeginFunction('Fib', 1, 1, True);
    LblBase := B.AllocLabel;
    B.EmitLoadLocal(0); B.EmitPushInt32(1); B.EmitJmpIfCmpI(cmpLe, LblBase);
    B.EmitLoadLocal(0); B.EmitPushInt32(1); B.EmitSubI; B.EmitCallScript(FibFn, 1, True);
    B.EmitLoadLocal(0); B.EmitPushInt32(2); B.EmitSubI; B.EmitCallScript(FibFn, 1, True);
    B.EmitAddI; B.EmitRet(True);
    B.MarkLabel(LblBase);
    B.EmitLoadLocal(0); B.EmitRet(True);
    B.EndFunction;
    M := B.Build;
    try
      Par := RunParity(M, 'Fib', [XValInt(20)], VRes, JRes, VOk, JOk, VE, JE, VPC, JPC);
      Check(Par and JOk and (JRes.IntVal = 6765),
        'Test12_FibRecursion', Format('Fib(20) VM=%d JIT=%d', [VRes.IntVal, JRes.IntVal]));
    finally
      JIT.InvalidateModule(M);
      M.Free;
    end;
  end;

  procedure RunTest13_MultiFuncCalls;
  var
    M: TXScriptModule;
    FnAdd3, FnScale: Integer;
    VRes, JRes: TXScriptValue;
    VOk, JOk, Par: Boolean;
    VE, JE: TXScriptVMError;
    VPC, JPC: Integer;
  begin
    B.Reset('T13_MultiFn');
    FnAdd3 := B.BeginFunction('Add3', 3, 4, True);
    B.EmitLoadLocal(0); B.EmitLoadLocal(1); B.EmitAddI;
    B.EmitLoadLocal(2); B.EmitAddI;
    B.EmitStoreLocal(3);
    B.EmitLoadLocal(3);
    B.EmitRet(True);
    B.EndFunction;

    FnScale := B.BeginFunction('ScaleVoid', 2, 2, False);
    { local 0 = ptr to Int64, local 1 = factor }
    B.EmitLoadLocal(0);
    B.EmitLoadLocal(0); B.EmitLoadInd(indInt64);
    B.EmitLoadLocal(1); B.EmitMulI;
    B.EmitStoreInd(indInt64);
    B.EmitRet(False);
    B.EndFunction;

    B.BeginFunction('Main', 1, 2, True);
    B.EmitLoadLocal(0); B.EmitPushInt32(10); B.EmitPushInt32(20);
    B.EmitCallScript(FnAdd3, 3, True);
    B.EmitStoreLocal(1);
    B.EmitLoadLocalAddr(1); B.EmitPushInt32(5);
    B.EmitCallScript(FnScale, 2, False);
    B.EmitLoadLocal(1);
    B.EmitRet(True);
    B.EndFunction;
    M := B.Build;
    try
      Par := RunParity(M, 'Main', [XValInt(7)], VRes, JRes, VOk, JOk, VE, JE, VPC, JPC);
      Check(Par and JOk and (JRes.IntVal = 185),
        'Test13_MultiFuncCalls', Format('VM=%d JIT=%d', [VRes.IntVal, JRes.IntVal]));
    finally
      JIT.InvalidateModule(M);
      M.Free;
    end;
  end;

  procedure RunTest14_NestedDisplayFrames;
  var
    M: TXScriptModule;
    FnInner: Integer;
    VRes, JRes: TXScriptValue;
    VOk, JOk, Par: Boolean;
    VE, JE: TXScriptVMError;
    VPC, JPC: Integer;
  begin
    B.Reset('T14_NestedDisplay');
    FnInner := B.BeginFunction('Inner', 1, 1, False, 1);
    { OuterLocal[1] := OuterLocal[1] + OuterLocal[0] * arg0 }
    B.EmitLoadLocal(1, 1);
    B.EmitLoadLocal(0, 1);
    B.EmitLoadLocal(0, 0);
    B.EmitMulI;
    B.EmitAddI;
    B.EmitStoreLocal(1, 1);
    B.EmitRet(False);
    B.EndFunction;

    B.BeginFunction('Outer', 1, 2, True, 0);
    B.EmitPushInt32(100); B.EmitStoreLocal(1);
    B.EmitPushInt32(3); B.EmitCallScript(FnInner, 1, False, 0);
    B.EmitPushInt32(4); B.EmitCallScript(FnInner, 1, False, 0);
    B.EmitLoadLocal(1);
    B.EmitRet(True);
    B.EndFunction;
    M := B.Build;
    try
      { 100 + 10*3 + 10*4 = 170 }
      Par := RunParity(M, 'Outer', [XValInt(10)], VRes, JRes, VOk, JOk, VE, JE, VPC, JPC);
      Check(Par and JOk and (JRes.IntVal = 170),
        'Test14_NestedDisplayFrames', Format('VM=%d JIT=%d', [VRes.IntVal, JRes.IntVal]));
    finally
      JIT.InvalidateModule(M);
      M.Free;
    end;
  end;

  procedure RunTest15_HostCallbacksMixedFFI;
  var
    M: TXScriptModule;
    HostId: Integer;
    VRes, JRes: TXScriptValue;
    VOk, JOk, Par: Boolean;
    VE, JE: TXScriptVMError;
    VPC, JPC: Integer;
  begin
    B.Reset('T15_HostFFI');
    HostId := B.RegisterHostFunc('Mixed', @JITTestHost_Mixed,
      [hpkInt32, hpkSingle, hpkAnsiString, hpkVarInt32, hpkVarSingle, hpkVarAnsiString],
      frkAnsiString);
    B.BeginFunction('TestHost', 0, 4, True);
    B.EmitPushInt32(5); B.EmitStoreLocal(0);       { var OutInt }
    B.EmitPushFloat(2.0); B.EmitStoreLocal(1);     { var OutF }
    B.EmitPushStr('Init'); B.EmitStrCopyToLocal(2);{ var OutStr }

    B.EmitPushInt32(11);
    B.EmitPushFloat(4.0);
    B.EmitPushStr('Cossacks');
    B.EmitLoadLocalAddr(0, False);
    B.EmitLoadLocalAddr(1, False);
    B.EmitLoadLocalAddr(2, True);
    B.EmitCallHost(HostId);
    B.EmitPushStr('|'); B.EmitStrConcat;
    B.EmitLoadLocal(2); B.EmitStrConcat;
    B.EmitRet(True);
    B.EndFunction;
    M := B.Build;
    try
      Par := RunParity(M, 'TestHost', [], VRes, JRes, VOk, JOk, VE, JE, VPC, JPC);
      Check(Par and JOk and (JRes.StrVal = 'Cossacks#-40|Init:Cossacks'),
        'Test15_HostCallbacksMixedFFI', 'JIT="' + JRes.StrVal + '"');
    finally
      JIT.InvalidateModule(M);
      M.Free;
    end;
  end;

  procedure RunTest16_StringsZeroLeak;
  var
    M: TXScriptModule;
    GStr: Integer;
    VRes, JRes: TXScriptValue;
    VOk, JOk, Par: Boolean;
    VE, JE: TXScriptVMError;
    VPC, JPC: Integer;
  begin
    B.Reset('T16_Strings');
    GStr := B.AllocGlobal;
    B.BeginFunction('StrOps', 1, 3, True);
    B.EmitLoadLocal(0); B.EmitPushStr('_World'); B.EmitStrConcat;
    B.EmitStrCopyDup;
    B.EmitStrCopyToGlobal(GStr);
    B.EmitStrCopyToLocal(1);
    { Replace char 1 with 'X' via opStrSetChar }
    B.EmitLoadLocalAddr(1, True);
    B.EmitPushInt32(1);
    B.EmitPushInt32(Ord('X'));
    B.EmitStrSetChar;
    { Check length & cmp }
    B.EmitLoadLocal(1); B.EmitStrLen; B.EmitStoreLocal(2);
    B.EmitLoadLocal(1); B.EmitLoadGlobal(GStr); B.EmitStrCmp(cmpNe);
    B.EmitPop;
    B.EmitLoadLocal(1);
    B.EmitRet(True);
    B.EndFunction;
    M := B.Build;
    try
      Par := RunParity(M, 'StrOps', [XValStr('Hello')], VRes, JRes, VOk, JOk, VE, JE, VPC, JPC);
      Check(Par and JOk and (JRes.StrVal = 'Xello_World') and (VM.GetGlobalStr(GStr) = 'Hello_World'),
        'Test16_StringsZeroLeak', 'JIT="' + JRes.StrVal + '" Global="' + VM.GetGlobalStr(GStr) + '"');
    finally
      JIT.InvalidateModule(M);
      M.Free;
    end;
  end;

  procedure RunTest17_HandleTable;
  var
    M: TXScriptModule;
    Ent: TTestJITEntity;
    VRes, JRes: TXScriptValue;
    VOk, JOk, Par: Boolean;
    VE, JE: TXScriptVMError;
    VPC, JPC: Integer;
  begin
    Ent := TTestJITEntity.Create;
    Ent.Tag := 777;
    B.Reset('T17_Handles');
    B.BeginFunction('Roundtrip', 1, 1, True);
    B.EmitLoadLocal(0);
    B.EmitHandleFromObj(True);
    B.EmitObjFromHandle(True);
    B.EmitRet(True);
    B.EndFunction;
    M := B.Build;
    try
      Par := RunParity(M, 'Roundtrip', [XValPtr(Ent)], VRes, JRes, VOk, JOk, VE, JE, VPC, JPC);
      Check(Par and JOk and (JRes.PtrVal = Pointer(Ent)),
        'Test17_HandleTable', Format('PtrMatch=%d', [Ord(JRes.PtrVal = Pointer(Ent))]));
    finally
      JIT.InvalidateModule(M);
      M.Free;
      Ent.Free;
    end;
  end;

  procedure RunTest18_CrossModuleExternalCall;
  var
    ModA, ModB: TXScriptModule;
    EntryB: PXScriptEntryPoint;
    FnB: Integer;
    VRes, JRes: TXScriptValue;
    VOk, JOk, Par: Boolean;
    VE, JE: TXScriptVMError;
    VPC, JPC: Integer;
  begin
    B.Reset('T18_ModB');
    FnB := B.BeginFunction('SquarePlus', 2, 2, True);
    B.EmitLoadLocal(0); B.EmitLoadLocal(0); B.EmitMulI;
    B.EmitLoadLocal(1); B.EmitAddI;
    B.EmitRet(True);
    B.EndFunction;
    ModB := B.Build;
    EntryB := CreateBytecodeEntryPoint(ModB, FnB, 0);

    B.Reset('T18_ModA');
    B.BeginFunction('CallExt', 1, 1, True);
    B.EmitLoadLocal(0);
    B.EmitPushInt32(13);
    B.EmitCallExternal(EntryB, 2, True);
    B.EmitRet(True);
    B.EndFunction;
    ModA := B.Build;
    try
      { 9*9 + 13 = 94 }
      Par := RunParity(ModA, 'CallExt', [XValInt(9)], VRes, JRes, VOk, JOk, VE, JE, VPC, JPC);
      Check(Par and JOk and (JRes.IntVal = 94),
        'Test18_CrossModuleExternalCall', Format('VM=%d JIT=%d', [VRes.IntVal, JRes.IntVal]));
    finally
      JIT.InvalidateModule(ModA);
      JIT.InvalidateModule(ModB);
      DestroyBytecodeEntryPoint(EntryB);
      ModA.Free;
      ModB.Free;
    end;
  end;

  { Builds a realistic 256x256 _misc_BuildIslandsGrid-style 4-neighbor BFS flood-fill module }
  function BuildIslandsBFSModule: TXScriptModule;
  var
    LblScan, LblScanEnd, LblSkipCell, LblBFS, LblBFSEnd: Integer;
    LblSkipLeft, LblSkipRight, LblSkipUp, LblSkipDown: Integer;
  begin
    { Args/Locals:
        0 = GridPtr (PByte, 65536 bytes: 0=water, 1=unvisited land, >=2=island id)
        1 = QueuePtr (PInt32, 65536 Int32s)
        2 = i (0..65535)
        3 = islandId (starts at 1, increments per island -> 2, 3, ...)
        4 = qHead
        5 = qTail
        6 = cur
        7 = cx
        8 = cy
        9 = nb
       10 = totalCellsVisited }
    B.Reset('IslandsBFS_256x256');
    B.BeginFunction('BuildIslandsBFS', 2, 11, True);

    LblScan := B.AllocLabel; LblScanEnd := B.AllocLabel; LblSkipCell := B.AllocLabel;
    LblBFS := B.AllocLabel; LblBFSEnd := B.AllocLabel;
    LblSkipLeft := B.AllocLabel; LblSkipRight := B.AllocLabel;
    LblSkipUp := B.AllocLabel; LblSkipDown := B.AllocLabel;

    B.EmitPushInt32(1); B.EmitStoreLocal(3);  { islandId = 1 }
    B.EmitPushInt32(0); B.EmitStoreLocal(10); { totalCells = 0 }
    B.EmitPushInt32(0); B.EmitStoreLocal(2);  { i = 0 }

    B.MarkLabel(LblScan);
    B.EmitLoadLocal(2); B.EmitPushInt32(65536); B.EmitJmpIfCmpI(cmpGe, LblScanEnd);
    { if Grid[i] <> 1 then continue }
    B.EmitLoadLocal(0); B.EmitLoadLocal(2); B.EmitAddPtrOffset; B.EmitLoadInd(indInt8);
    B.EmitPushInt32(1); B.EmitJmpIfCmpI(cmpNe, LblSkipCell);

    { New island! }
    B.EmitIncLocal(3, 1); { islandId++ }
    { Grid[i] := Byte(islandId) }
    B.EmitLoadLocal(0); B.EmitLoadLocal(2); B.EmitAddPtrOffset;
    B.EmitLoadLocal(3); B.EmitStoreInd(indInt8);
    { Queue[0] := i; qHead := 0; qTail := 1 }
    B.EmitLoadLocal(1); B.EmitLoadLocal(2); B.EmitStoreInd(indInt32);
    B.EmitPushInt32(0); B.EmitStoreLocal(4);
    B.EmitPushInt32(1); B.EmitStoreLocal(5);

    B.MarkLabel(LblBFS);
    B.EmitLoadLocal(4); B.EmitLoadLocal(5); B.EmitJmpIfCmpI(cmpGe, LblBFSEnd);
    { cur := Queue[qHead]; qHead++; totalCells++ }
    B.EmitLoadLocal(1); B.EmitLoadLocal(4); B.EmitPushInt32(2); B.EmitShl;
    B.EmitAddPtrOffset; B.EmitLoadInd(indInt32); B.EmitStoreLocal(6);
    B.EmitIncLocal(4, 1);
    B.EmitIncLocal(10, 1);
    { cx := cur and 255; cy := cur shr 8 }
    B.EmitLoadLocal(6); B.EmitPushInt32(255); B.EmitAnd; B.EmitStoreLocal(7);
    B.EmitLoadLocal(6); B.EmitPushInt32(8); B.EmitShr(False); B.EmitStoreLocal(8);

    { Left: if cx > 0 }
    B.EmitLoadLocal(7); B.EmitPushInt32(0); B.EmitJmpIfCmpI(cmpLe, LblSkipLeft);
    B.EmitLoadLocal(6); B.EmitPushInt32(1); B.EmitSubI; B.EmitStoreLocal(9);
    B.EmitLoadLocal(0); B.EmitLoadLocal(9); B.EmitAddPtrOffset; B.EmitLoadInd(indInt8);
    B.EmitPushInt32(1); B.EmitJmpIfCmpI(cmpNe, LblSkipLeft);
    B.EmitLoadLocal(0); B.EmitLoadLocal(9); B.EmitAddPtrOffset; B.EmitLoadLocal(3); B.EmitStoreInd(indInt8);
    B.EmitLoadLocal(1); B.EmitLoadLocal(5); B.EmitPushInt32(2); B.EmitShl;
    B.EmitAddPtrOffset; B.EmitLoadLocal(9); B.EmitStoreInd(indInt32);
    B.EmitIncLocal(5, 1);
    B.MarkLabel(LblSkipLeft);

    { Right: if cx < 255 }
    B.EmitLoadLocal(7); B.EmitPushInt32(255); B.EmitJmpIfCmpI(cmpGe, LblSkipRight);
    B.EmitLoadLocal(6); B.EmitPushInt32(1); B.EmitAddI; B.EmitStoreLocal(9);
    B.EmitLoadLocal(0); B.EmitLoadLocal(9); B.EmitAddPtrOffset; B.EmitLoadInd(indInt8);
    B.EmitPushInt32(1); B.EmitJmpIfCmpI(cmpNe, LblSkipRight);
    B.EmitLoadLocal(0); B.EmitLoadLocal(9); B.EmitAddPtrOffset; B.EmitLoadLocal(3); B.EmitStoreInd(indInt8);
    B.EmitLoadLocal(1); B.EmitLoadLocal(5); B.EmitPushInt32(2); B.EmitShl;
    B.EmitAddPtrOffset; B.EmitLoadLocal(9); B.EmitStoreInd(indInt32);
    B.EmitIncLocal(5, 1);
    B.MarkLabel(LblSkipRight);

    { Up: if cy > 0 }
    B.EmitLoadLocal(8); B.EmitPushInt32(0); B.EmitJmpIfCmpI(cmpLe, LblSkipUp);
    B.EmitLoadLocal(6); B.EmitPushInt32(256); B.EmitSubI; B.EmitStoreLocal(9);
    B.EmitLoadLocal(0); B.EmitLoadLocal(9); B.EmitAddPtrOffset; B.EmitLoadInd(indInt8);
    B.EmitPushInt32(1); B.EmitJmpIfCmpI(cmpNe, LblSkipUp);
    B.EmitLoadLocal(0); B.EmitLoadLocal(9); B.EmitAddPtrOffset; B.EmitLoadLocal(3); B.EmitStoreInd(indInt8);
    B.EmitLoadLocal(1); B.EmitLoadLocal(5); B.EmitPushInt32(2); B.EmitShl;
    B.EmitAddPtrOffset; B.EmitLoadLocal(9); B.EmitStoreInd(indInt32);
    B.EmitIncLocal(5, 1);
    B.MarkLabel(LblSkipUp);

    { Down: if cy < 255 }
    B.EmitLoadLocal(8); B.EmitPushInt32(255); B.EmitJmpIfCmpI(cmpGe, LblSkipDown);
    B.EmitLoadLocal(6); B.EmitPushInt32(256); B.EmitAddI; B.EmitStoreLocal(9);
    B.EmitLoadLocal(0); B.EmitLoadLocal(9); B.EmitAddPtrOffset; B.EmitLoadInd(indInt8);
    B.EmitPushInt32(1); B.EmitJmpIfCmpI(cmpNe, LblSkipDown);
    B.EmitLoadLocal(0); B.EmitLoadLocal(9); B.EmitAddPtrOffset; B.EmitLoadLocal(3); B.EmitStoreInd(indInt8);
    B.EmitLoadLocal(1); B.EmitLoadLocal(5); B.EmitPushInt32(2); B.EmitShl;
    B.EmitAddPtrOffset; B.EmitLoadLocal(9); B.EmitStoreInd(indInt32);
    B.EmitIncLocal(5, 1);
    B.MarkLabel(LblSkipDown);

    B.EmitJmp(LblBFS);
    B.MarkLabel(LblBFSEnd);

    B.MarkLabel(LblSkipCell);
    B.EmitIncLocal(2, 1);
    B.EmitJmp(LblScan);

    B.MarkLabel(LblScanEnd);
    { Return ((islandId - 1) shl 20) or totalCellsVisited }
    B.EmitLoadLocal(3); B.EmitPushInt32(1); B.EmitSubI;
    B.EmitPushInt32(20); B.EmitShl;
    B.EmitLoadLocal(10); B.EmitOr;
    B.EmitRet(True);
    B.EndFunction;
    Result := B.Build;
  end;

  procedure InitIslandsGridPattern(var Grid: array of Byte);
  var
    X, Y, Idx: Integer;
  begin
    for Y := 0 to 255 do
      for X := 0 to 255 do
      begin
        Idx := Y * 256 + X;
        { Create 16 distinct archipelagos separated by water channels }
        if ((X mod 64) >= 6) and ((X mod 64) <= 57) and
           ((Y mod 64) >= 6) and ((Y mod 64) <= 57) and
           (((X * 17 + Y * 31) and 15) <> 0) then
          Grid[Idx] := 1
        else
          Grid[Idx] := 0;
      end;
  end;

  procedure RunTest19_IslandsGridBFS_256x256;
  var
    M: TXScriptModule;
    GridVM, GridJIT: array of Byte;
    QueueVM, QueueJIT: array of Int32;
    VRes, JRes: TXScriptValue;
    VOk, JOk, GridsEq: Boolean;
    Islands, Visited: Int64;
  begin
    SetLength(GridVM, 65536);
    SetLength(GridJIT, 65536);
    SetLength(QueueVM, 65536);
    SetLength(QueueJIT, 65536);
    InitIslandsGridPattern(GridVM);
    Move(GridVM[0], GridJIT[0], 65536);

    M := BuildIslandsBFSModule;
    try
      VOk := VM.ExecuteByName(M, 'BuildIslandsBFS', [XValPtr(@GridVM[0]), XValPtr(@QueueVM[0])], VRes);
      JOk := JIT.ExecuteJITByName(VM, M, 'BuildIslandsBFS', [XValPtr(@GridJIT[0]), XValPtr(@QueueJIT[0])], JRes);
      GridsEq := CompareMem(@GridVM[0], @GridJIT[0], 65536);
      Islands := JRes.IntVal shr 20;
      Visited := JRes.IntVal and $FFFFF;
      Check(VOk and JOk and (VRes.IntVal = JRes.IntVal) and GridsEq and (Islands > 10),
        'Test19_IslandsGridBFS_256x256',
        Format('Islands=%d Visited=%d 64KB_BitExact=%d', [Islands, Visited, Ord(GridsEq)]));
    finally
      JIT.InvalidateModule(M);
      M.Free;
    end;
  end;

  procedure RunTest20_TrapNullPointer;
  var
    M: TXScriptModule;
    VRes, JRes: TXScriptValue;
    VOk, JOk, Par1, Par2: Boolean;
    VE, JE: TXScriptVMError;
    VPC, JPC: Integer;
  begin
    B.Reset('T20_NullPtr');
    B.BeginFunction('NullRead', 0, 0, True);
    B.EmitPushPtr(nil);
    B.EmitLoadInd(indInt32);
    B.EmitRet(True);
    B.EndFunction;
    B.BeginFunction('NullWrite', 0, 0, False);
    B.EmitPushPtr(nil);
    B.EmitPushInt32(99);
    B.EmitStoreInd(indInt32);
    B.EmitRet(False);
    B.EndFunction;
    M := B.Build;
    try
      Par1 := RunParity(M, 'NullRead', [], VRes, JRes, VOk, JOk, VE, JE, VPC, JPC) and
              (not JOk) and (JE = vmErrNullPointer) and (VPC = JPC);
      Par2 := RunParity(M, 'NullWrite', [], VRes, JRes, VOk, JOk, VE, JE, VPC, JPC) and
              (not JOk) and (JE = vmErrNullPointer) and (VPC = JPC);
      Check(Par1 and Par2, 'Test20_TrapNullPointer',
        Format('NullRead & NullWrite trapped vmErrNullPointer (PC VM=%d JIT=%d)', [VPC, JPC]));
    finally
      JIT.InvalidateModule(M);
      M.Free;
    end;
  end;

  procedure RunTest21_TrapDivByZero;
  var
    M: TXScriptModule;
    VRes, JRes: TXScriptValue;
    VOk, JOk, P1, P2, P3, P4, P5: Boolean;
    VE, JE: TXScriptVMError;
    VPC, JPC: Integer;
    NegZero: Single;
  begin
    NegZero := Int32BitsToSingle(Int32($80000000));
    B.Reset('T21_DivZero');
    B.BeginFunction('DivI0', 0, 0, True);
    B.EmitPushInt32(10); B.EmitPushInt32(0); B.EmitDivI; B.EmitRet(True);
    B.EndFunction;
    B.BeginFunction('ModI0', 0, 0, True);
    B.EmitPushInt32(10); B.EmitPushInt32(0); B.EmitModI; B.EmitRet(True);
    B.EndFunction;
    B.BeginFunction('DivFPos0', 0, 0, True);
    B.EmitPushFloat(5.0); B.EmitPushFloat(0.0); B.EmitDivF; B.EmitRet(True);
    B.EndFunction;
    B.BeginFunction('DivFNeg0', 0, 0, True);
    B.EmitPushFloat(-5.0); B.EmitPushFloat(NegZero); B.EmitDivF; B.EmitRet(True);
    B.EndFunction;
    B.BeginFunction('DivFZero0', 0, 0, True);
    B.EmitPushFloat(0.0); B.EmitPushFloat(0.0); B.EmitDivF; B.EmitRet(True);
    B.EndFunction;
    M := B.Build;
    try
      P1 := RunParity(M, 'DivI0', [], VRes, JRes, VOk, JOk, VE, JE, VPC, JPC) and (not JOk) and (JE = vmErrDivByZero);
      P2 := RunParity(M, 'ModI0', [], VRes, JRes, VOk, JOk, VE, JE, VPC, JPC) and (not JOk) and (JE = vmErrDivByZero);
      P3 := RunParity(M, 'DivFPos0', [], VRes, JRes, VOk, JOk, VE, JE, VPC, JPC) and JOk and (JRes.IntVal = Int64($7F800000));
      P4 := RunParity(M, 'DivFNeg0', [], VRes, JRes, VOk, JOk, VE, JE, VPC, JPC) and JOk and (JRes.IntVal = Int64($FF800000));
      P5 := RunParity(M, 'DivFZero0', [], VRes, JRes, VOk, JOk, VE, JE, VPC, JPC) and JOk and (JRes.IntVal = Int64($7FC00000));
      Check(P1 and P2 and P3 and P4 and P5, 'Test21_TrapDivByZero',
        'DivI0/ModI0 trapped vmErrDivByZero; DivF(/0.0) matched IEEE-754 +Inf/-Inf/NaN');
    finally
      JIT.InvalidateModule(M);
      M.Free;
    end;
  end;

  procedure RunTest22_TrapBoundsAndWatchdog;
  var
    M: TXScriptModule;
    Cfg: TXScriptVMConfig;
    LblInf, FnInfRec: Integer;
    VRes, JRes: TXScriptValue;
    VOk, JOk, P1, P2, P3: Boolean;
    VE, JE: TXScriptVMError;
    VPC, JPC: Integer;
  begin
    B.Reset('T22_Safety');
    B.BeginFunction('BoundsBad', 1, 1, True);
    B.EmitLoadLocal(0); B.EmitBoundsCheck(0, 99); B.EmitRet(True);
    B.EndFunction;
    B.BeginFunction('InfLoop', 0, 0, False);
    LblInf := B.AllocLabel;
    B.MarkLabel(LblInf);
    B.EmitNop;
    B.EmitJmp(LblInf);
    B.EndFunction;
    FnInfRec := B.BeginFunction('InfRec', 0, 1, False);
    B.EmitCallScript(FnInfRec, 0, False);
    B.EmitRet(False);
    B.EndFunction;
    M := B.Build;
    try
      VM.Config := DefaultScriptVMConfig;
      P1 := RunParity(M, 'BoundsBad', [XValInt(100)], VRes, JRes, VOk, JOk, VE, JE, VPC, JPC) and
            (not JOk) and (JE = vmErrBoundsCheck);

      Cfg := DefaultScriptVMConfig;
      Cfg.MaxInstructions := 500;
      VM.Config := Cfg;
      P2 := RunParity(M, 'InfLoop', [], VRes, JRes, VOk, JOk, VE, JE, VPC, JPC) and
            (not JOk) and (JE = vmErrInstructionLimit);

      Cfg := DefaultScriptVMConfig;
      Cfg.MaxCallDepth := 32;
      VM.Config := Cfg;
      P3 := RunParity(M, 'InfRec', [], VRes, JRes, VOk, JOk, VE, JE, VPC, JPC) and
            (not JOk) and (JE = vmErrCallStackOverflow);

      VM.Config := DefaultScriptVMConfig;
      Check(P1 and P2 and P3, 'Test22_TrapBoundsAndWatchdog',
        'BoundsCheck, InstructionLimit(500), CallStackOverflow(32) all matched');
    finally
      JIT.InvalidateModule(M);
      M.Free;
    end;
  end;

  procedure RunTest23_TrapHostException;
  var
    M: TXScriptModule;
    HostId: Integer;
    VRes, JRes: TXScriptValue;
    VOk, JOk, Par: Boolean;
    VE, JE: TXScriptVMError;
    VPC, JPC: Integer;
  begin
    B.Reset('T23_HostExcept');
    HostId := B.RegisterHostFunc('RaiseErr', @JITTestHost_RaiseErr, [hpkInt32], frkVoid);
    B.BeginFunction('CallTrap', 0, 0, False);
    B.EmitPushInt32(404);
    B.EmitCallHost(HostId);
    B.EmitRet(False);
    B.EndFunction;
    M := B.Build;
    try
      Par := RunParity(M, 'CallTrap', [], VRes, JRes, VOk, JOk, VE, JE, VPC, JPC) and
             (not JOk) and (JE = vmErrHostException);
      Check(Par, 'Test23_TrapHostException',
        'Host Pascal exception caught safely inside JIT without SEH crash');
    finally
      JIT.InvalidateModule(M);
      M.Free;
    end;
  end;

  procedure RunTest24_NewStringAndFrameOpcodes;
  var
    M: TXScriptModule;
    VRes, JRes: TXScriptValue;
    VOk, JOk, Par: Boolean;
    VE, JE: TXScriptVMError;
    VPC, JPC: Integer;
  begin
    B.Reset('T24_NewOps');
    B.BeginFunction('NewOps', 0, 5, True);
    { Test opAllocFrame / opFreeFrame + opIncLocal(WrapInt32=True) + opStrAppendPtr/Pos/CharAt/ClearPtr }
    B.EmitAllocFrame(0, 64);
    B.EmitLoadLocal(0); B.EmitPushInt32(16); B.EmitAddPtrOffset;
    B.EmitPushInt32(12345); B.EmitStoreInd(indInt32);
    B.EmitLoadLocal(0); B.EmitPushInt32(16); B.EmitAddPtrOffset;
    B.EmitLoadInd(indInt32); B.EmitStoreLocal(1);
    B.EmitFreeFrame;

    { WrapInt32 overflow test: $7FFFFFFF + 1 -> -$80000000 }
    B.EmitPushInt32($7FFFFFFF); B.EmitStoreLocal(2);
    B.EmitIncLocal(2, 1, True);

    { String append/pos/charAt/clearPtr }
    B.EmitPushStr('Cossacks'); B.EmitStrCopyToLocal(3);
    B.EmitLoadLocalAddr(3, True); B.EmitPushStr('_JIT64'); B.EmitStrAppendPtr;
    B.EmitLoadLocal(3); B.EmitPushStr('JIT'); B.EmitStrPos; { 10 }
    B.EmitLoadLocal(3); B.EmitPushInt32(10); B.EmitStrCharAt; { Ord('J') = 74 }
    B.EmitAddI;
    B.EmitLoadLocalAddr(3, True); B.EmitStrClearPtr;
    B.EmitLoadLocal(3); B.EmitStrLen; { 0 }
    B.EmitAddI;
    B.EmitLoadLocal(1); B.EmitAddI;
    B.EmitLoadLocal(2); B.EmitXor;
    B.EmitRet(True);
    B.EndFunction;
    M := B.Build;
    try
      Par := RunParity(M, 'NewOps', [], VRes, JRes, VOk, JOk, VE, JE, VPC, JPC);
      Check(Par and JOk, 'Test24_NewStringAndFrameOpcodes',
        Format('VM=%d JIT=%d', [VRes.IntVal, JRes.IntVal]));
    finally
      JIT.InvalidateModule(M);
      M.Free;
    end;
  end;

  procedure RunBenchmarks;
  var
    M: TXScriptModule;
    LblLoop, LblDone, FibFn, LblBase, R: Integer;
    VRes, JRes: TXScriptValue;
    GridBuf: array of Byte;
    QueueBuf: array of Int32;
  begin
    VM.Config := DefaultScriptVMConfig;

    { Benchmark 1: 5,000,000-iteration tight integer loop }
    B.Reset('Bench_Loop');
    B.BeginFunction('SumBench', 1, 3, True);
    LblLoop := B.AllocLabel; LblDone := B.AllocLabel;
    B.EmitPushInt32(0); B.EmitStoreLocal(1);
    B.EmitPushInt32(0); B.EmitStoreLocal(2);
    B.MarkLabel(LblLoop);
    B.EmitLoadLocal(2); B.EmitLoadLocal(0); B.EmitJmpIfCmpI(cmpGe, LblDone);
    B.EmitLoadLocal(1); B.EmitLoadLocal(2); B.EmitAddI; B.EmitStoreLocal(1);
    B.EmitIncLocal(2, 1);
    B.EmitJmp(LblLoop);
    B.MarkLabel(LblDone);
    B.EmitLoadLocal(1); B.EmitRet(True);
    B.EndFunction;
    M := B.Build;
    try
      JIT.CompileModule(M);
      QueryPerformanceCounter(T0);
      VM.ExecuteByName(M, 'SumBench', [XValInt(5000000)], VRes);
      QueryPerformanceCounter(T1);
      BenchResult.LoopVM_Ms := NowMs(T0, T1);

      QueryPerformanceCounter(T0);
      JIT.ExecuteJITByName(VM, M, 'SumBench', [XValInt(5000000)], JRes);
      QueryPerformanceCounter(T1);
      BenchResult.LoopJIT_Ms := NowMs(T0, T1);
      if BenchResult.LoopJIT_Ms > 0.001 then
        BenchResult.LoopSpeedup := BenchResult.LoopVM_Ms / BenchResult.LoopJIT_Ms;
      Check(VRes.IntVal = JRes.IntVal, 'Bench01_Loop5M',
        Format('VM=%.2f ms, JIT=%.2f ms, Speedup=%.1fx',
          [BenchResult.LoopVM_Ms, BenchResult.LoopJIT_Ms, BenchResult.LoopSpeedup]));
    finally
      JIT.InvalidateModule(M);
      M.Free;
    end;

    { Benchmark 2: 256x256 _misc_BuildIslandsGrid BFS (5 runs each) }
    SetLength(GridBuf, 65536);
    SetLength(QueueBuf, 65536);
    M := BuildIslandsBFSModule;
    try
      JIT.CompileModule(M);
      BenchResult.BFSVM_Ms := 0.0;
      for R := 1 to 5 do
      begin
        InitIslandsGridPattern(GridBuf);
        QueryPerformanceCounter(T0);
        VM.ExecuteByName(M, 'BuildIslandsBFS', [XValPtr(@GridBuf[0]), XValPtr(@QueueBuf[0])], VRes);
        QueryPerformanceCounter(T1);
        BenchResult.BFSVM_Ms := BenchResult.BFSVM_Ms + NowMs(T0, T1);
      end;

      BenchResult.BFSJIT_Ms := 0.0;
      for R := 1 to 5 do
      begin
        InitIslandsGridPattern(GridBuf);
        QueryPerformanceCounter(T0);
        JIT.ExecuteJITByName(VM, M, 'BuildIslandsBFS', [XValPtr(@GridBuf[0]), XValPtr(@QueueBuf[0])], JRes);
        QueryPerformanceCounter(T1);
        BenchResult.BFSJIT_Ms := BenchResult.BFSJIT_Ms + NowMs(T0, T1);
      end;

      if BenchResult.BFSJIT_Ms > 0.001 then
        BenchResult.BFSSpeedup := BenchResult.BFSVM_Ms / BenchResult.BFSJIT_Ms;
      Check(VRes.IntVal = JRes.IntVal, 'Bench02_IslandsBFS256x256_x5',
        Format('VM=%.2f ms, JIT=%.2f ms, Speedup=%.1fx',
          [BenchResult.BFSVM_Ms, BenchResult.BFSJIT_Ms, BenchResult.BFSSpeedup]));
    finally
      JIT.InvalidateModule(M);
      M.Free;
    end;

    { Benchmark 3: Recursive Fib(24) }
    B.Reset('Bench_Fib');
    FibFn := B.BeginFunction('Fib', 1, 1, True);
    LblBase := B.AllocLabel;
    B.EmitLoadLocal(0); B.EmitPushInt32(1); B.EmitJmpIfCmpI(cmpLe, LblBase);
    B.EmitLoadLocal(0); B.EmitPushInt32(1); B.EmitSubI; B.EmitCallScript(FibFn, 1, True);
    B.EmitLoadLocal(0); B.EmitPushInt32(2); B.EmitSubI; B.EmitCallScript(FibFn, 1, True);
    B.EmitAddI; B.EmitRet(True);
    B.MarkLabel(LblBase);
    B.EmitLoadLocal(0); B.EmitRet(True);
    B.EndFunction;
    M := B.Build;
    try
      JIT.CompileModule(M);
      QueryPerformanceCounter(T0);
      VM.ExecuteByName(M, 'Fib', [XValInt(24)], VRes);
      QueryPerformanceCounter(T1);
      BenchResult.FibVM_Ms := NowMs(T0, T1);

      QueryPerformanceCounter(T0);
      JIT.ExecuteJITByName(VM, M, 'Fib', [XValInt(24)], JRes);
      QueryPerformanceCounter(T1);
      BenchResult.FibJIT_Ms := NowMs(T0, T1);
      if BenchResult.FibJIT_Ms > 0.001 then
        BenchResult.FibSpeedup := BenchResult.FibVM_Ms / BenchResult.FibJIT_Ms;
      Check((VRes.IntVal = 46368) and (JRes.IntVal = 46368), 'Bench03_Fib24',
        Format('VM=%.2f ms, JIT=%.2f ms, Speedup=%.1fx',
          [BenchResult.FibVM_Ms, BenchResult.FibJIT_Ms, BenchResult.FibSpeedup]));
    finally
      JIT.InvalidateModule(M);
      M.Free;
    end;

    { Benchmark 4: 2,000,000-iteration SSE2 Float loop }
    B.Reset('Bench_Float');
    B.BeginFunction('FloatBench', 1, 4, True);
    LblLoop := B.AllocLabel; LblDone := B.AllocLabel;
    B.EmitPushFloat(1.0); B.EmitStoreLocal(1);     { acc = 1.0 }
    B.EmitPushFloat(1.000001); B.EmitStoreLocal(2);{ k }
    B.EmitPushInt32(0); B.EmitStoreLocal(3);       { i }
    B.MarkLabel(LblLoop);
    B.EmitLoadLocal(3); B.EmitLoadLocal(0); B.EmitJmpIfCmpI(cmpGe, LblDone);
    B.EmitLoadLocal(1); B.EmitLoadLocal(2); B.EmitMulF;
    B.EmitPushFloat(0.0001); B.EmitAddF;
    B.EmitStoreLocal(1);
    B.EmitIncLocal(3, 1);
    B.EmitJmp(LblLoop);
    B.MarkLabel(LblDone);
    B.EmitLoadLocal(1); B.EmitRet(True);
    B.EndFunction;
    M := B.Build;
    try
      JIT.CompileModule(M);
      QueryPerformanceCounter(T0);
      VM.ExecuteByName(M, 'FloatBench', [XValInt(2000000)], VRes);
      QueryPerformanceCounter(T1);
      BenchResult.FloatVM_Ms := NowMs(T0, T1);

      QueryPerformanceCounter(T0);
      JIT.ExecuteJITByName(VM, M, 'FloatBench', [XValInt(2000000)], JRes);
      QueryPerformanceCounter(T1);
      BenchResult.FloatJIT_Ms := NowMs(T0, T1);
      if BenchResult.FloatJIT_Ms > 0.001 then
        BenchResult.FloatSpeedup := BenchResult.FloatVM_Ms / BenchResult.FloatJIT_Ms;
      Check(VRes.IntVal = JRes.IntVal, 'Bench04_FloatSSE2_2M',
        Format('VM=%.2f ms, JIT=%.2f ms, Speedup=%.1fx',
          [BenchResult.FloatVM_Ms, BenchResult.FloatJIT_Ms, BenchResult.FloatSpeedup]));
    finally
      JIT.InvalidateModule(M);
      M.Free;
    end;
  end;

  procedure RunTest25_StringForwardingAnd40Args;
  var
    M: TXScriptModule;
    FnGetIdx, FnIsUpg, FnIdentity, FnAdd40, FnMain: Integer;
    LblEmpty, LblDone, K: Integer;
    VRes, JRes: TXScriptValue;
    VOk, JOk, Par: Boolean;
    VE, JE: TXScriptVMError;
    VPC, JPC: Integer;
  begin
    B.Reset('T25_CountryStr');
    FnGetIdx := B.BeginFunction('GetUpgIdx', 3, 4, True);
    LblEmpty := B.AllocLabel;
    LblDone := B.AllocLabel;
    B.EmitLoadLocal(1);
    B.EmitPushStr('');
    B.EmitStrCmp(cmpNe);
    B.EmitJz(LblEmpty);
    B.EmitLoadLocal(1); B.EmitStrLen;
    B.EmitPushInt32(100); B.EmitMulI;
    B.EmitLoadLocal(0); B.EmitAddI;
    B.EmitLoadLocal(2); B.EmitAddI;
    B.EmitJmp(LblDone);
    B.MarkLabel(LblEmpty);
    B.EmitPushInt32(-999);
    B.MarkLabel(LblDone);
    B.EmitRet(True);
    B.EndFunction;

    { Wrapper with ZERO string opcodes (like _country_IsCountryUpgrade) }
    FnIsUpg := B.BeginFunction('IsCountryUpg', 2, 2, True);
    B.EmitLoadLocal(0);
    B.EmitLoadLocal(1);
    B.EmitPushInt32(0);
    B.EmitCallScript(FnGetIdx, 3, True, 0);
    B.EmitPushInt32(0);
    B.EmitCmpI(cmpGt);
    B.EmitRet(True);
    B.EndFunction;

    { Zero-string, zero-callee identity (tests runtime UpgradeFuncToStrings) }
    FnIdentity := B.BeginFunction('StrIdentity', 1, 1, True);
    B.EmitLoadLocal(0);
    B.EmitRet(True);
    B.EndFunction;

    { 40-argument procedure mixing var pointer + const Strings }
    FnAdd40 := B.BeginFunction('AddUpg40', 40, 42, True);
    B.EmitLoadLocal(10);
    B.EmitLoadLocal(10); B.EmitLoadInd(indInt32);
    B.EmitPushInt32(1); B.EmitAddI;
    B.EmitStoreInd(indInt32);
    B.EmitLoadLocal(0); B.EmitLoadLocal(1);
    B.EmitCallScript(FnIsUpg, 2, True, 0);
    B.EmitStoreLocal(40);
    B.EmitLoadLocal(32);
    B.EmitCallScript(FnIdentity, 1, True, 0);
    B.EmitPushStr('ausbla'); B.EmitStrCmp(cmpEq);
    B.EmitLoadLocal(40); B.EmitPushInt32(10); B.EmitMulI; B.EmitAddI;
    B.EmitLoadLocal(39); B.EmitPushStr('req7'); B.EmitStrCmp(cmpEq);
    B.EmitPushInt32(100); B.EmitMulI; B.EmitAddI;
    B.EmitRet(True);
    B.EndFunction;

    FnMain := B.BeginFunction('Main40', 0, 2, True);
    B.EmitPushInt32(41); B.EmitStoreLocal(0);
    for K := 0 to 39 do
    begin
      if K = 0 then B.EmitPushInt32(3)
      else if K = 1 then B.EmitPushStr('ausbar.pikeman.1.1')
      else if K = 10 then B.EmitLoadLocalAddr(0, False, 0)
      else if (K >= 21) and (K <= 30) then B.EmitPushStr('s')
      else if K = 32 then B.EmitPushStr('ausbla')
      else if K = 39 then B.EmitPushStr('req7')
      else B.EmitPushInt32(K);
    end;
    B.EmitCallScript(FnAdd40, 40, True, 0);
    B.EmitPushInt32(1000); B.EmitMulI;
    B.EmitLoadLocal(0); B.EmitAddI;
    B.EmitRet(True);
    B.EndFunction;

    M := B.Build;
    try
      Par := RunParity(M, 'Main40', [], VRes, JRes, VOk, JOk, VE, JE, VPC, JPC);
      Check(Par and JOk and (JRes.IntVal = 111042),
        'Test25_StringForwardingAnd40Args', Format('VM=%d JIT=%d', [VRes.IntVal, JRes.IntVal]));
    finally
      JIT.InvalidateModule(M);
      M.Free;
    end;
  end;

  procedure RunTest26_ExternalThenNestedDisplay;
  var
    BExt: TXScriptBytecodeBuilder;
    MExt, MMap: TXScriptModule;
    ExtEP: PXScriptEntryPoint;
    FnExt: Integer;
    VRes, JRes: TXScriptValue;
    VOk, JOk, Par: Boolean;
    VE, JE: TXScriptVMError;
    VPC, JPC: Integer;
  begin
    BExt := TXScriptBytecodeBuilder.Create('T26_Ext');
    try
      FnExt := BExt.BeginFunction('ExtInc', 1, 1, True);
      BExt.EmitLoadLocal(0); BExt.EmitPushInt32(1); BExt.EmitAddI; BExt.EmitRet(True);
      BExt.EndFunction;
      MExt := BExt.Build;
      ExtEP := CreateBytecodeEntryPoint(MExt, FnExt, 0);
      try
        B.Reset('T26_InitMap');
        { Func 0: InitMap -> calls ExtInc (sets Frames[1].DisplayFrame=-1), then calls nested CreatePlayers }
        B.BeginFunction('InitMap', 0, 2, True, 0);
        B.EmitPushInt32(50); B.EmitStoreLocal(0);
        B.EmitLoadLocal(0); B.EmitCallExternal(ExtEP, 1, True); B.EmitStoreLocal(1);
        B.EmitPushInt32(7); B.EmitCallScript(1, 1, True, 0);
        B.EmitLoadLocal(1); B.EmitAddI;
        B.EmitRet(True);
        B.EndFunction;
        { Func 1: CreatePlayers (level 1, DepthDiff=0 call from InitMap, reads DepthDiff=1!) }
        B.BeginFunction('CreatePlayers', 1, 2, True, 1);
        B.EmitLoadLocal(0, 1); B.EmitLoadLocal(0, 0); B.EmitAddI; B.EmitStoreLocal(1);
        B.EmitCallScript(2, 0, True, 0);
        B.EmitLoadLocal(1); B.EmitAddI;
        B.EmitRet(True);
        B.EndFunction;
        { Func 2: NestedChild (level 2, reads DepthDiff=2 and DepthDiff=1) }
        B.BeginFunction('NestedChild', 0, 1, True, 2);
        B.EmitLoadLocal(0, 2); B.EmitLoadLocal(1, 1); B.EmitAddI;
        B.EmitRet(True);
        B.EndFunction;
        MMap := B.Build;
        try
          Par := RunParity(MMap, 'InitMap', [], VRes, JRes, VOk, JOk, VE, JE, VPC, JPC);
          Check(Par and JOk and (JRes.IntVal = 215),
            'Test26_ExternalThenNestedDisplay', Format('VM=%d JIT=%d', [VRes.IntVal, JRes.IntVal]));
        finally
          JIT.InvalidateModule(MMap);
          MMap.Free;
        end;
      finally
        DestroyBytecodeEntryPoint(ExtEP);
        JIT.InvalidateModule(MExt);
        MExt.Free;
      end;
    finally
      BExt.Free;
    end;
  end;

  procedure RunTest27_DirectNativeHostCalls;
  var
    M: TXScriptModule;
    HZero, HBool, HFloat, HInc1, HBool1, HAdd2, HMix3, HMix4F, HVoid, HRaise: Integer;
    FnMix, FnRec, FnBench, LblLoop, LblDone, LblBase: Integer;
    VRes, JRes: TXScriptValue;
    VOk, JOk, Par, RecTrapOk, ZeroHelperOk: Boolean;
    VE, JE: TXScriptVMError;
    VPC, JPC: Integer;
    HelpersBefore, HelpersAfter: Int64;
    T0, T1: Int64;
    VMMs, JITMs, Speedup: Double;
    I: Integer;
  begin
    B.Reset('T27_DirectHost');
    HZero  := B.RegisterHostFunc('GetZero',  @JITTestHost_GetZero,  [], frkInt32);
    HBool  := B.RegisterHostFunc('GetBool',  @JITTestHost_GetBool,  [], frkBoolean);
    HFloat := B.RegisterHostFunc('GetFloat', @JITTestHost_GetFloat, [], frkSingle);
    HInc1  := B.RegisterHostFunc('Inc1',     @JITTestHost_Inc1,     [hpkInt32], frkInt32);
    HBool1 := B.RegisterHostFunc('Bool1',    @JITTestHost_Bool1,    [hpkBoolean], frkInt32);
    HAdd2  := B.RegisterHostFunc('Add2',     @JITTestHost_Add2,     [hpkInt32, hpkInt32], frkInt32);
    HMix3  := B.RegisterHostFunc('Mix3',     @JITTestHost_Mix3,     [hpkSingle, hpkSingle, hpkBoolean], frkInt32);
    HMix4F := B.RegisterHostFunc('Mix4F',    @JITTestHost_Mix4F,    [hpkInt32, hpkSingle, hpkBoolean, hpkSingle], frkSingle);
    HVoid  := B.RegisterHostFunc('VoidAcc',  @JITTestHost_VoidAcc,  [hpkInt32], frkVoid);
    HRaise := B.RegisterHostFunc('RaiseErr', @JITTestHost_RaiseErr, [hpkInt32], frkVoid);

    { Func 0: Exercise 0..4 arg int/bool/float/void direct native host calls }
    FnMix := B.BeginFunction('DirectMix', 0, 2, True);
    B.EmitCallHost(HZero);           { 12345 }
    B.EmitCallHost(HInc1);           { 12352 }
    B.EmitCallHost(HBool);           { 1 }
    B.EmitCallHost(HAdd2);           { 12352*3 - 1 = 37055 }
    B.EmitPushInt32(42);             { non-0/1 truthy boolean }
    B.EmitCallHost(HBool1);          { 111 }
    B.EmitAddI;                      { 37166 }
    B.EmitCallHost(HFloat);          { 2.5 }
    B.EmitPushFloat(3.0);            { 3.0 }
    B.EmitPushInt32(9);              { True }
    B.EmitCallHost(HMix3);           { Round(2.5*10 + 3) = 28 }
    B.EmitAddI;                      { 37194 }
    B.EmitPushInt32(10);             { A=10 }
    B.EmitPushFloat(2.0);            { X=2.0 }
    B.EmitPushInt32(7);              { Flag=True }
    B.EmitPushFloat(4.5);            { Y=4.5 }
    B.EmitCallHost(HMix4F);          { 10 + 9.0 = 19.0 }
    B.EmitFloatToInt;                { 19 }
    B.EmitAddI;                      { 37213 }
    B.EmitPushInt32(5);
    B.EmitCallHost(HVoid);           { gJITTestHostAcc += 5 }
    B.EmitRet(True);
    B.EndFunction;

    { Func 1: Recursive JIT-to-JIT (depth 4) calling direct host exception to prove SEH unwind }
    FnRec := B.BeginFunction('RecTrap', 1, 1, False);
    LblBase := B.AllocLabel;
    B.EmitLoadLocal(0);
    B.EmitPushInt32(0);
    B.EmitJmpIfCmpI(cmpLe, LblBase);
    B.EmitLoadLocal(0);
    B.EmitPushInt32(1);
    B.EmitSubI;
    B.EmitCallScript(FnRec, 1, False, 0);
    B.EmitRet(False);
    B.MarkLabel(LblBase);
    B.EmitPushInt32(500);
    B.EmitCallHost(HRaise);
    B.EmitRet(False);
    B.EndFunction;

    { Func 2: Simulated nothing.inc hot body (7 direct scalar/bool host calls per unit tick) }
    FnBench := B.BeginFunction('NothingTick', 0, 2, True);
    LblLoop := B.AllocLabel;
    LblDone := B.AllocLabel;
    B.EmitPushInt32(0); B.EmitStoreLocal(0);
    B.EmitPushInt32(0); B.EmitStoreLocal(1);
    B.MarkLabel(LblLoop);
    B.EmitLoadLocal(0); B.EmitPushInt32(1); B.EmitJmpIfCmpI(cmpGe, LblDone);
    B.EmitCallHost(HZero);
    B.EmitCallHost(HInc1);
    B.EmitCallHost(HBool);
    B.EmitCallHost(HAdd2);
    B.EmitCallHost(HBool1);
    B.EmitLoadLocal(1); B.EmitAddI; B.EmitStoreLocal(1);
    B.EmitLoadLocal(0); B.EmitPushInt32(1); B.EmitAddI; B.EmitStoreLocal(0);
    B.EmitJmp(LblLoop);
    B.MarkLabel(LblDone);
    B.EmitLoadLocal(1);
    B.EmitRet(True);
    B.EndFunction;

    M := B.Build;
    try
      gJITTestHostAcc := 0;
      HelpersBefore := JIT.GetStats.HelperCalls;
      Par := RunParity(M, 'DirectMix', [], VRes, JRes, VOk, JOk, VE, JE, VPC, JPC);
      HelpersAfter := JIT.GetStats.HelperCalls;
      {$IFDEF XSCRIPT_JIT64_NATIVE}
      ZeroHelperOk := (HelpersAfter = HelpersBefore);
      {$ELSE}
      ZeroHelperOk := True;
      {$ENDIF}
      Check(Par and JOk and (JRes.IntVal = 37213) and (gJITTestHostAcc = 10) and ZeroHelperOk,
        'Test27a_DirectNativeHostCalls',
        Format('VM=%d JIT=%d Acc=%d HelpersDelta=%d',
          [VRes.IntVal, JRes.IntVal, gJITTestHostAcc, HelpersAfter - HelpersBefore]));

      RecTrapOk := RunParity(M, 'RecTrap', [XValInt(4)], VRes, JRes, VOk, JOk, VE, JE, VPC, JPC) and
                   (not JOk) and (JE = vmErrHostException);
      Check(RecTrapOk, 'Test27b_RecursiveSEHHostUnwind',
        Format('Depth=4 FastEntry->Host SEH unwind caught vmErrHostException at PC=%d', [JPC]));

      { Benchmark 9,327-unit tick (5 direct host calls x 9,327 = 46,635 calls) }
      JIT.CompileModule(M);
      QueryPerformanceCounter(T0);
      for I := 1 to 9327 do
        VM.Execute(M, FnBench, [], VRes);
      QueryPerformanceCounter(T1);
      VMMs := ((T1 - T0) * 1000.0) / QFreq;

      HelpersBefore := JIT.GetStats.HelperCalls;
      QueryPerformanceCounter(T0);
      for I := 1 to 9327 do
        JIT.ExecuteJIT(VM, M, FnBench, [], JRes);
      QueryPerformanceCounter(T1);
      JITMs := ((T1 - T0) * 1000.0) / QFreq;
      HelpersAfter := JIT.GetStats.HelperCalls;
      if JITMs > 0.0001 then Speedup := VMMs / JITMs else Speedup := 0.0;
      Check((JRes.IntVal = VRes.IntVal) and (HelpersAfter = HelpersBefore),
        'Bench05_DirectHost9327Units',
        Format('VM=%.2f ms, JIT=%.2f ms, Speedup=%.1fx, HelpersDelta=%d',
          [VMMs, JITMs, Speedup, HelpersAfter - HelpersBefore]));
    finally
      JIT.InvalidateModule(M);
      M.Free;
    end;
  end;

  procedure RunTest28_ReentrantDirectHostCall;
  var
    BInner, BExtNet: TXScriptBytecodeBuilder;
    MOuter, MInner, MExtNet: TXScriptModule;
    EPClient, EPReplay: PXScriptEntryPoint;
    HReent, HTime, HMyHnd, HStateTag, HPlayable, HPlayerHnd, HColdStr: Integer;
    FnOuter, FnInner, FnIsClient, FnIsReplay, FnNothing: Integer;
    LblSkipDead, LblSkipClient, LblSkipTopo, LblSkipScan, LblSkipIdle, LblSkipStand, LblExit: Integer;
    JRes, VRes: TXScriptValue;
    JOk, VOk, ZeroHelperOk, NothingParityOk: Boolean;
    HelpersBefore, HelpersAfter: Int64;
    UnitObjVM, UnitObjJIT: TTestNothingUnitObj;
    T0, T1: Int64;
    VMMs, JITMs, UsPerCall: Double;
    I: Integer;
  begin
    { 28a: Direct 2-arg native host callback that re-entrantly invokes ExecuteJIT on the SAME VM,
      clobbering inner locals/stack and growing V.FGlobals (forcing R15 GlobalsPtr reload!). }
    BInner := TXScriptBytecodeBuilder.Create('T28_Inner');
    try
      for I := 0 to 1199 do
        BInner.AllocGlobal;
      FnInner := BInner.BeginFunction('InnerWork', 2, 4, True);
      { loc2 := loc0 * 10 + loc1 (11*10 + 22 = 132) }
      BInner.EmitLoadLocal(0);
      BInner.EmitPushInt32(10);
      BInner.EmitMulI;
      BInner.EmitLoadLocal(1);
      BInner.EmitAddI;
      BInner.EmitStoreLocal(2);
      { Global[0] := Global[0] + loc2 (50 + 132 = 182) }
      BInner.EmitLoadGlobal(0);
      BInner.EmitLoadLocal(2);
      BInner.EmitAddI;
      BInner.EmitStoreGlobal(0);
      { Global[1150] := loc2 * 2 (264; forces V.FGlobals growth past default 1024!) }
      BInner.EmitLoadLocal(2);
      BInner.EmitPushInt32(2);
      BInner.EmitMulI;
      BInner.EmitStoreGlobal(1150);
      { Exercise eval stack depth and return loc2 + 100 (232) }
      BInner.EmitLoadLocal(0);
      BInner.EmitPushInt32(1);
      BInner.EmitAddI;
      BInner.EmitLoadLocal(1);
      BInner.EmitPushInt32(2);
      BInner.EmitAddI;
      BInner.EmitAddI;
      BInner.EmitPop;
      BInner.EmitLoadLocal(2);
      BInner.EmitPushInt32(100);
      BInner.EmitAddI;
      BInner.EmitRet(True);
      BInner.EndFunction;
      MInner := BInner.Build;
    finally
      BInner.Free;
    end;

    B.Reset('T28_Outer');
    for I := 0 to 3 do
      B.AllocGlobal;
    HReent := B.RegisterHostFunc('Reentrant2', @JITTestHost_Reentrant2, [hpkInt32, hpkInt32], frkInt32);
    FnOuter := B.BeginFunction('OuterWork', 2, 4, True);
    { loc2 := 999; loc3 := 777; Global[0] := 50 }
    B.EmitPushInt32(999); B.EmitStoreLocal(2);
    B.EmitPushInt32(777); B.EmitStoreLocal(3);
    B.EmitPushInt32(50);  B.EmitStoreGlobal(0);
    { Push live operand 1000 onto eval stack BEFORE direct native host call }
    B.EmitPushInt32(1000);
    B.EmitLoadLocal(0);
    B.EmitLoadLocal(1);
    B.EmitCallHost(HReent);          { Direct native call -> re-entrant ExecuteJIT -> returns 239 }
    B.EmitAddI;                      { 1000 + 239 = 1239 }
    B.EmitLoadLocal(2);              { + 999 = 2238 }
    B.EmitAddI;
    B.EmitLoadLocal(3);              { + 777 = 3015 }
    B.EmitAddI;
    B.EmitLoadGlobal(0);             { + 182 (reloaded R15 after V.FGlobals growth!) = 3197 }
    B.EmitAddI;
    B.EmitRet(True);
    B.EndFunction;
    MOuter := B.Build;

    try
      VM.ResetGlobals;
      JIT.CompileModule(MOuter);
      JIT.CompileModule(MInner);

      gT28_JIT := JIT;
      gT28_VM := VM;
      gT28_Mod := MInner;
      gT28_InnerFuncId := FnInner;
      gT28_InnerResult := 0;
      gT28_InnerOk := False;

      HelpersBefore := JIT.GetStats.HelperCalls;
      JOk := JIT.ExecuteJIT(VM, MOuter, FnOuter, [XValInt(11), XValInt(22)], JRes);
      HelpersAfter := JIT.GetStats.HelperCalls;
      {$IFDEF XSCRIPT_JIT64_NATIVE}
      ZeroHelperOk := (HelpersAfter = HelpersBefore);
      {$ELSE}
      ZeroHelperOk := True;
      {$ENDIF}

      Check(JOk and gT28_InnerOk and (gT28_InnerResult = 232) and
            (JRes.IntVal = 3197) and (VM.GetGlobalInt(1150) = 264) and ZeroHelperOk,
        'Test28a_ReentrantDirectHostCall',
        Format('Outer=%d Inner=%d G1150=%d HelpersDelta=%d',
          [JRes.IntVal, gT28_InnerResult, VM.GetGlobalInt(1150), HelpersAfter - HelpersBefore]));
    finally
      gT28_JIT := nil;
      gT28_VM := nil;
      gT28_Mod := nil;
      JIT.InvalidateModule(MOuter);
      JIT.InvalidateModule(MInner);
      MOuter.Free;
      MInner.Free;
    end;

    { 28b: Realistic unit.inc\nothing.inc hot path (cold string branch -> MayUseStrings=True,
      struct pointer arg_obj, external leaf calls _net_IsClient/_net_IsReplay,
      float comparisons, bitflag checks, 6 direct host calls) }
    BExtNet := TXScriptBytecodeBuilder.Create('T28_NetExt');
    try
      FnIsClient := BExtNet.BeginFunction('_net_IsClient', 0, 0, True);
      BExtNet.EmitLoadGlobalPtr(@gT28_IsClient, indBoolean);
      BExtNet.EmitRet(True);
      BExtNet.EndFunction;

      FnIsReplay := BExtNet.BeginFunction('_net_IsReplay', 0, 0, True);
      BExtNet.EmitLoadGlobalPtr(@gT28_IsReplay, indBoolean);
      BExtNet.EmitRet(True);
      BExtNet.EndFunction;

      MExtNet := BExtNet.Build;
    finally
      BExtNet.Free;
    end;
    EPClient := CreateBytecodeEntryPoint(MExtNet, FnIsClient, 0);
    EPReplay := CreateBytecodeEntryPoint(MExtNet, FnIsReplay, 0);

    B.Reset('T28_NothingSim');
    HTime      := B.RegisterHostFunc('GetGameTime', @JITTestHost_NothingGameTime, [], frkSingle);
    HMyHnd     := B.RegisterHostFunc('GetGameObjectMyHandle', @JITTestHost_NothingMyHandle, [], frkInt32);
    HStateTag  := B.RegisterHostFunc('GetGameObjectMyStatesTag', @JITTestHost_NothingStatesTag, [], frkInt32);
    HPlayable  := B.RegisterHostFunc('GetGameObjectMyPlayableObject', @JITTestHost_NothingPlayable, [], frkBoolean);
    HPlayerHnd := B.RegisterHostFunc('GetGameObjectPlayerHandleByHandle', @JITTestHost_NothingPlayerHnd, [hpkInt32], frkInt32);
    HColdStr   := B.RegisterHostFunc('ErrorLog', @JITTestHost_NothingColdStr, [hpkAnsiString], frkVoid);

    { Locals: 0=arg_obj, 1=gametime, 2=deltatime, 3=progresstick, 4=myHnd, 5=statetag, 6=bplayable, 7=plHnd }
    FnNothing := B.BeginFunction('NothingSim', 1, 8, False);
    LblExit := B.AllocLabel;
    LblSkipDead := B.AllocLabel;
    LblSkipClient := B.AllocLabel;
    LblSkipTopo := B.AllocLabel;
    LblSkipScan := B.AllocLabel;
    LblSkipIdle := B.AllocLabel;
    LblSkipStand := B.AllocLabel;

    { if not arg_obj.BBuilt then exit }
    B.EmitLoadLocal(0); B.EmitPushInt32(0); B.EmitAddPtrOffset; B.EmitLoadInd(indBoolean);
    B.EmitJz(LblExit);

    { gametime := GetGameTime; deltatime := gametime - arg_obj.LastProgressTime }
    B.EmitCallHost(HTime); B.EmitStoreLocal(1);
    B.EmitLoadLocal(1);
    B.EmitLoadLocal(0); B.EmitPushInt32(28); B.EmitAddPtrOffset; B.EmitLoadInd(indFloat);
    B.EmitSubF; B.EmitStoreLocal(2);

    { progresstick := arg_obj.ProgressTick; myHnd := GetGameObjectMyHandle; statetag := GetGameObjectMyStatesTag }
    B.EmitLoadLocal(0); B.EmitPushInt32(12); B.EmitAddPtrOffset; B.EmitLoadInd(indInt32); B.EmitStoreLocal(3);
    B.EmitCallHost(HMyHnd); B.EmitStoreLocal(4);
    B.EmitCallHost(HStateTag); B.EmitStoreLocal(5);

    { if not arg_obj.BDead then }
    B.EmitLoadLocal(0); B.EmitPushInt32(1); B.EmitAddPtrOffset; B.EmitLoadInd(indBoolean);
    B.EmitJnz(LblSkipDead);
    B.EmitCallHost(HPlayable); B.EmitStoreLocal(6);
    { if arg_obj.AttackDelay > 0 then arg_obj.AttackDelay := 0 }
    B.EmitLoadLocal(0); B.EmitPushInt32(32); B.EmitAddPtrOffset; B.EmitLoadInd(indFloat);
    B.EmitPushFloat(0.0); B.EmitCmpF(cmpGt); B.EmitJz(LblSkipDead);
    B.EmitLoadLocal(0); B.EmitPushInt32(32); B.EmitAddPtrOffset; B.EmitPushFloat(0.0); B.EmitStoreInd(indFloat);
    B.MarkLabel(LblSkipDead);

    { if _net_IsClient or _net_IsReplay then cold string log (forces MayUseStrings=True!) }
    B.EmitCallExternal(EPClient, 0, True);
    B.EmitCallExternal(EPReplay, 0, True);
    B.EmitOr;
    B.EmitJz(LblSkipClient);
    B.EmitPushStr('cold:nothing:replay');
    B.EmitCallHost(HColdStr);
    B.EmitJmp(LblExit);
    B.MarkLabel(LblSkipClient);

    { plHnd := GetGameObjectPlayerHandleByHandle(myHnd); bplayable := GetGameObjectMyPlayableObject }
    B.EmitLoadLocal(4); B.EmitCallHost(HPlayerHnd); B.EmitStoreLocal(7);
    B.EmitCallHost(HPlayable); B.EmitStoreLocal(6);

    { if gametime > arg_obj.LastTimeTopology then ... }
    B.EmitLoadLocal(1); B.EmitLoadLocal(0); B.EmitPushInt32(36); B.EmitAddPtrOffset; B.EmitLoadInd(indFloat);
    B.EmitCmpF(cmpGt); B.EmitJz(LblSkipTopo);
    B.EmitLoadLocal(0); B.EmitPushInt32(36); B.EmitAddPtrOffset; B.EmitLoadLocal(1); B.EmitStoreInd(indFloat);
    B.MarkLabel(LblSkipTopo);

    { if gametime > arg_obj.LastTimeScanGrid then ... }
    B.EmitLoadLocal(1); B.EmitLoadLocal(0); B.EmitPushInt32(40); B.EmitAddPtrOffset; B.EmitLoadInd(indFloat);
    B.EmitCmpF(cmpGt); B.EmitJz(LblSkipScan);
    B.EmitLoadLocal(0); B.EmitPushInt32(40); B.EmitAddPtrOffset; B.EmitLoadLocal(1); B.EmitStoreInd(indFloat);
    B.MarkLabel(LblSkipScan);

    { if gametime > arg_obj.LastTimeIdleGrid then ... }
    B.EmitLoadLocal(1); B.EmitLoadLocal(0); B.EmitPushInt32(44); B.EmitAddPtrOffset; B.EmitLoadInd(indFloat);
    B.EmitCmpF(cmpGt); B.EmitJz(LblSkipIdle);
    B.EmitLoadLocal(0); B.EmitPushInt32(44); B.EmitAddPtrOffset; B.EmitLoadLocal(1); B.EmitStoreInd(indFloat);
    B.MarkLabel(LblSkipIdle);

    { if ((statetag and $01) <> 0) and ((statetag and $04) <> 0) then arg_obj.StandTime := arg_obj.StandTime + deltatime }
    B.EmitLoadLocal(5); B.EmitPushInt32($01); B.EmitAnd; B.EmitJz(LblSkipStand);
    B.EmitLoadLocal(5); B.EmitPushInt32($04); B.EmitAnd; B.EmitJz(LblSkipStand);
    B.EmitLoadLocal(0); B.EmitPushInt32(48); B.EmitAddPtrOffset;
    B.EmitLoadLocal(0); B.EmitPushInt32(48); B.EmitAddPtrOffset; B.EmitLoadInd(indFloat);
    B.EmitLoadLocal(2); B.EmitAddF;
    B.EmitStoreInd(indFloat);
    B.MarkLabel(LblSkipStand);

    { arg_obj.LastProgressTime := gametime; arg_obj.ProgressTick := progresstick + 1 }
    B.EmitLoadLocal(0); B.EmitPushInt32(28); B.EmitAddPtrOffset; B.EmitLoadLocal(1); B.EmitStoreInd(indFloat);
    B.EmitLoadLocal(0); B.EmitPushInt32(12); B.EmitAddPtrOffset;
    B.EmitLoadLocal(3); B.EmitPushInt32(1); B.EmitAddI;
    B.EmitStoreInd(indInt32);

    B.MarkLabel(LblExit);
    B.EmitRet(False);
    B.EndFunction;
    MOuter := B.Build;

    try
      FillChar(UnitObjVM, SizeOf(UnitObjVM), 0);
      UnitObjVM.BBuilt := 1;
      UnitObjVM.Id := 12;
      UnitObjVM.HP := 100;
      UnitObjVM.LastProgressTime := 10.25;
      UnitObjVM.LastTimeTopology := 20.0;
      UnitObjVM.LastTimeScanGrid := 20.0;
      UnitObjVM.LastTimeIdleGrid := 20.0;
      UnitObjVM.StandTime := 1.0;
      UnitObjJIT := UnitObjVM;

      VOk := VM.Execute(MOuter, FnNothing, [XValPtr(@UnitObjVM)], VRes);
      JIT.CompileModule(MOuter);
      HelpersBefore := JIT.GetStats.HelperCalls;
      JOk := JIT.ExecuteJIT(VM, MOuter, FnNothing, [XValPtr(@UnitObjJIT)], JRes);
      HelpersAfter := JIT.GetStats.HelperCalls;
      NothingParityOk := VOk and JOk and
        (UnitObjVM.ProgressTick = UnitObjJIT.ProgressTick) and
        (UnitObjJIT.ProgressTick = 1) and
        (Abs(UnitObjVM.StandTime - UnitObjJIT.StandTime) < 1e-5) and
        (Abs(UnitObjJIT.StandTime - 1.25) < 1e-5);
      {$IFDEF XSCRIPT_JIT64_NATIVE}
      ZeroHelperOk := (HelpersAfter = HelpersBefore);
      {$ELSE}
      ZeroHelperOk := True;
      {$ENDIF}

      { Benchmark 50,000 unit ticks }
      QueryPerformanceCounter(T0);
      for I := 1 to 50000 do
        VM.Execute(MOuter, FnNothing, [XValPtr(@UnitObjVM)], VRes);
      QueryPerformanceCounter(T1);
      VMMs := NowMs(T0, T1);

      QueryPerformanceCounter(T0);
      for I := 1 to 50000 do
        JIT.ExecuteJIT(VM, MOuter, FnNothing, [XValPtr(@UnitObjJIT)], JRes);
      QueryPerformanceCounter(T1);
      JITMs := NowMs(T0, T1);
      UsPerCall := (JITMs * 1000.0) / 50000.0;

      Check(NothingParityOk and ZeroHelperOk,
        'Test28b_NothingSimZeroHelpers',
        Format('VM=%.2f ms, JIT=%.2f ms (%.3f us/call), HelpersDelta=%d',
          [VMMs, JITMs, UsPerCall, HelpersAfter - HelpersBefore]));

      { Also exercise cold string branch (TouchedStrings=1 -> RetSlow + CleanupJITStringsSlow) }
      gJITTestHostAcc := 0;
      gT28_IsClient := 1;
      JOk := JIT.ExecuteJIT(VM, MOuter, FnNothing, [XValPtr(@UnitObjJIT)], JRes);
      gT28_IsClient := 0;
      Check(JOk and (gJITTestHostAcc = 1),
        'Test28c_NothingSimColdStringBranch',
        Format('Ok=%d ColdStrCalls=%d', [Ord(JOk), gJITTestHostAcc]));
    finally
      DestroyBytecodeEntryPoint(EPClient);
      DestroyBytecodeEntryPoint(EPReplay);
      JIT.InvalidateModule(MOuter);
      JIT.InvalidateModule(MExtNet);
      MOuter.Free;
      MExtNet.Free;
    end;
  end;

  procedure RunTest29_RealNothingCallChain;
  var
    BNet, BMisc, BUnit, BMiscExt: TXScriptBytecodeBuilder;
    MNet, MMisc, MUnit, MMiscExt, MNothing: TXScriptModule;
    EPClient, EPReplay, EPArgData, EPGetTObj, EPDoOrders: PXScriptEntryPoint;
    FnIsClient, FnIsReplay, FnArgData, FnGetTObj, FnDoOrders, FnNested, FnNothing: Integer;
    HLan, HRec, HSM, HArgData, HPlByIdx, HTagByHnd, HRecNested, HColdErr: Integer;
    HTime, HMyHnd, HStateTag, HPlayable, HPlayerHnd: Integer;
    Lbl0, Lbl1, Lbl2, Lbl3, Lbl4, Lbl5, Lbl6, LblExit: Integer;
    UnitObjVM, UnitObjJIT: TTestNothingUnitObj;
    VRes, JRes: TXScriptValue;
    VOk, JOk, ParityOk, ZeroHelperOk: Boolean;
    HelpersBefore, HelpersAfter: Int64;
    T0, T1: Int64;
    VMMs, JITMs, UsPerCall: Double;
    I: Integer;
  begin
    { Module 1 (net.script): _net_IsClient & _net_IsReplay calling host funcs (UsesActiveModule=True!) }
    BNet := TXScriptBytecodeBuilder.Create('T29_Net');
    try
      HLan := BNet.RegisterHostFunc('GetLanMode', @JITTestHost_T29LanMode, [], frkInt32);
      HRec := BNet.RegisterHostFunc('GetRecordManagerGameMode', @JITTestHost_T29RecMode, [], frkInt32);

      FnIsClient := BNet.BeginFunction('_net_IsClient', 0, 1, True);
      BNet.EmitCallHost(HLan);
      BNet.EmitPushInt32(2);
      BNet.EmitCmpI(cmpEq);
      BNet.EmitStoreLocal(0);
      BNet.EmitLoadLocal(0);
      BNet.EmitRet(True);
      BNet.EndFunction;

      FnIsReplay := BNet.BeginFunction('_net_IsReplay', 0, 1, True);
      BNet.EmitCallHost(HRec);
      BNet.EmitPushInt32(1);
      BNet.EmitCmpI(cmpEq);
      BNet.EmitStoreLocal(0);
      BNet.EmitLoadLocal(0);
      BNet.EmitRet(True);
      BNet.EndFunction;

      MNet := BNet.Build;
    finally
      BNet.Free;
    end;
    EPClient := CreateBytecodeEntryPoint(MNet, FnIsClient, 0);
    EPReplay := CreateBytecodeEntryPoint(MNet, FnIsReplay, 0);

    { Module 2 (misc.script): _misc_GetObjectArgData(goHnd, argInd) -> Pointer }
    BMisc := TXScriptBytecodeBuilder.Create('T29_Misc');
    try
      HSM := BMisc.RegisterHostFunc('GetGameObjectStateMachineHandle', @JITTestHost_T29GetSMHandle, [hpkInt32], frkInt32);
      HArgData := BMisc.RegisterHostFunc('StateMachineGetArgDataByInd', @JITTestHost_T29SMArgData, [hpkInt32, hpkInt32], frkPtrInt);

      FnArgData := BMisc.BeginFunction('_misc_GetObjectArgData', 2, 4, True);
      Lbl0 := BMisc.AllocLabel;
      BMisc.EmitLoadLocal(0); BMisc.EmitPushInt32(0); BMisc.EmitJmpIfCmpI(cmpEq, Lbl0);
      BMisc.EmitLoadLocal(0); BMisc.EmitCallHost(HSM); BMisc.EmitStoreLocal(2);
      BMisc.EmitLoadLocal(2); BMisc.EmitPushInt32(0); BMisc.EmitJmpIfCmpI(cmpEq, Lbl0);
      BMisc.EmitLoadLocal(2); BMisc.EmitLoadLocal(1); BMisc.EmitCallHost(HArgData); BMisc.EmitStoreLocal(3);
      BMisc.EmitLoadLocal(3); BMisc.EmitRet(True);
      BMisc.MarkLabel(Lbl0);
      BMisc.EmitPushPtr(nil); BMisc.EmitRet(True);
      BMisc.EndFunction;

      MMisc := BMisc.Build;
    finally
      BMisc.Free;
    end;
    EPArgData := CreateBytecodeEntryPoint(MMisc, FnArgData, 2);

    { Module 3 (unit.script): _unit_GetTObj(hnd) -> calls _misc_GetObjectArgData + cold ErrorLog (MayUseStrings=True!) }
    BUnit := TXScriptBytecodeBuilder.Create('T29_Unit');
    try
      HColdErr := BUnit.RegisterHostFunc('ErrorLog', @JITTestHost_NothingColdStr, [hpkAnsiString], frkVoid);

      FnGetTObj := BUnit.BeginFunction('_unit_GetTObj', 1, 6, True);
      Lbl0 := BUnit.AllocLabel;
      BUnit.EmitLoadLocal(0);
      BUnit.EmitPushInt32(0);
      BUnit.EmitCallExternal(EPArgData, 2, True);
      BUnit.EmitStoreLocal(1);
      BUnit.EmitLoadLocal(1); BUnit.EmitPushPtr(nil); BUnit.EmitJmpIfCmpI(cmpNe, Lbl0);
      BUnit.EmitPushStr('T29:_unit_GetTObj:nil');
      BUnit.EmitCallHost(HColdErr);
      BUnit.MarkLabel(Lbl0);
      BUnit.EmitLoadLocal(1);
      BUnit.EmitRet(True);
      BUnit.EndFunction;

      MUnit := BUnit.Build;
    finally
      BUnit.Free;
    end;
    EPGetTObj := CreateBytecodeEntryPoint(MUnit, FnGetTObj, 1);

    { Module 4 (miscext.script): _misc_DoProgressOrders(hnd, b31passed) with 64 locals,
      cold ErrorLog (MayUseStrings=True), cold nested display child (NeedsFrameRecord=True),
      and opCallExternal to _unit_GetTObj! }
    BMiscExt := TXScriptBytecodeBuilder.Create('T29_MiscExt');
    try
      HPlByIdx := BMiscExt.RegisterHostFunc('GetPlayerHandleByIndex', @JITTestHost_T29PlayerHndByIdx, [hpkInt32], frkInt32);
      HTagByHnd := BMiscExt.RegisterHostFunc('GetGameObjectStatesTagByHandle', @JITTestHost_T29StatesTagByHnd, [hpkInt32], frkInt32);
      HRecNested := BMiscExt.RegisterHostFunc('RecordNested', @JITTestHost_T29RecordNested, [hpkInt32], frkVoid);
      HColdErr := BMiscExt.RegisterHostFunc('ErrorLog', @JITTestHost_NothingColdStr, [hpkAnsiString], frkVoid);

      { Func 0: _misc_DoProgressOrders(0=hnd, 1=b31passed; 2=pobj, 3=plInd, 4=plHnd, 5=oldstate, 6=tmpPtr; 64 locals total) }
      FnDoOrders := BMiscExt.BeginFunction('_misc_DoProgressOrders', 2, 64, False, 0);
      Lbl0 := BMiscExt.AllocLabel;
      Lbl1 := BMiscExt.AllocLabel;
      LblExit := BMiscExt.AllocLabel;
      BMiscExt.EmitLoadLocal(0);
      BMiscExt.EmitCallExternal(EPGetTObj, 1, True);
      BMiscExt.EmitStoreLocal(2);
      BMiscExt.EmitLoadLocal(2); BMiscExt.EmitPushPtr(nil); BMiscExt.EmitJmpIfCmpI(cmpNe, Lbl0);
      BMiscExt.EmitPushStr('T29:_misc_DoProgressOrders:pobj=nil');
      BMiscExt.EmitCallHost(HColdErr);
      BMiscExt.EmitJmp(LblExit);
      BMiscExt.MarkLabel(Lbl0);
      { plInd := TObj(pobj).Pl (offset 20 via dsCompiler opPushInt64 + StoreLocal TmpPtr + LoadLocal TmpPtr + LoadInd!) }
      BMiscExt.EmitLoadLocal(2); BMiscExt.EmitPushInt64(20); BMiscExt.EmitAddPtrOffset; BMiscExt.EmitStoreLocal(6);
      BMiscExt.EmitLoadLocal(6); BMiscExt.EmitLoadInd(indInt32); BMiscExt.EmitStoreLocal(3);
      { plHnd := GetPlayerHandleByIndex(plInd) }
      BMiscExt.EmitLoadLocal(3); BMiscExt.EmitCallHost(HPlByIdx); BMiscExt.EmitStoreLocal(4);
      { oldstate := GetGameObjectStatesTagByHandle(hnd) }
      BMiscExt.EmitLoadLocal(0); BMiscExt.EmitCallHost(HTagByHnd); BMiscExt.EmitStoreLocal(5);
      { if (oldstate and $01) = 0 then ... (with CastInt indInt32 like dsCompiler!) }
      BMiscExt.EmitLoadLocal(5); BMiscExt.EmitPushInt32($01); BMiscExt.EmitAnd; BMiscExt.EmitCastInt(indInt32);
      BMiscExt.EmitPushInt32(0); BMiscExt.EmitJmpIfCmpI(cmpNe, Lbl1);
      BMiscExt.EmitPushInt32(1); BMiscExt.EmitCallHost(HRecNested);
      BMiscExt.MarkLabel(Lbl1);
      { if b31passed then call nested display child (reads outer plHnd via DepthDiff=1!) }
      BMiscExt.EmitLoadLocal(1); BMiscExt.EmitPushInt32(0); BMiscExt.EmitJmpIfCmpI(cmpEq, LblExit);
      BMiscExt.EmitCallScript(1, 0, False, 0);
      BMiscExt.MarkLabel(LblExit);
      BMiscExt.EmitRet(False);
      BMiscExt.EndFunction;

      { Func 1: Nested display child reading outer plHnd (slot 4, DepthDiff=1) }
      FnNested := BMiscExt.BeginFunction('NestedBestPos', 0, 2, False, 1);
      BMiscExt.EmitLoadLocal(4, 1);
      BMiscExt.EmitCallHost(HRecNested);
      BMiscExt.EmitRet(False);
      BMiscExt.EndFunction;

      MMiscExt := BMiscExt.Build;
    finally
      BMiscExt.Free;
    end;
    EPDoOrders := CreateBytecodeEntryPoint(MMiscExt, FnDoOrders, 2);

    { Module 5 (unit.inc\nothing.inc): dsCompiler-faithful bytecode with opPushInt64 paths,
      vmoEndPath temp ptrs, Swap+StoreInd, Int32->Float cmps, CastInt bitflag tests,
      5 cross-module calls (_net_IsClient, _net_IsReplay, _misc_DoProgressOrders -> _unit_GetTObj -> _misc_GetObjectArgData) }
    B.Reset('T29_NothingReal');
    HTime      := B.RegisterHostFunc('GetGameTime', @JITTestHost_NothingGameTime, [], frkSingle);
    HMyHnd     := B.RegisterHostFunc('GetGameObjectMyHandle', @JITTestHost_NothingMyHandle, [], frkInt32);
    HStateTag  := B.RegisterHostFunc('GetGameObjectMyStatesTag', @JITTestHost_NothingStatesTag, [], frkInt32);
    HPlayable  := B.RegisterHostFunc('GetGameObjectMyPlayableObject', @JITTestHost_NothingPlayable, [], frkBoolean);
    HPlayerHnd := B.RegisterHostFunc('GetGameObjectPlayerHandleByHandle', @JITTestHost_NothingPlayerHnd, [hpkInt32], frkInt32);
    HColdErr   := B.RegisterHostFunc('ErrorLog', @JITTestHost_NothingColdStr, [hpkAnsiString], frkVoid);

    { Locals: 0=arg_obj, 1=gametime, 2=deltatime, 3=progresstick, 4=myHnd, 5=statetag, 6=bplayable,
      7=plHnd, 8=bfindbestpos, 9=tmpPtr, 10=tmpBool; 32 locals total }
    FnNothing := B.BeginFunction('NothingReal', 1, 32, False);
    LblExit := B.AllocLabel;
    Lbl0 := B.AllocLabel;
    Lbl1 := B.AllocLabel;
    Lbl2 := B.AllocLabel;
    Lbl3 := B.AllocLabel;
    Lbl4 := B.AllocLabel;
    Lbl5 := B.AllocLabel;
    Lbl6 := B.AllocLabel;

    { if gMovie.blockunits then exit (PushPtr + PushInt64 0 + AddPtrOffset + StoreLocal + LoadLocal + LoadInd + PushInt32 0 + JmpIfCmpI) }
    B.EmitPushPtr(@gT29_MovieBlock); B.EmitPushInt64(0); B.EmitAddPtrOffset; B.EmitStoreLocal(9);
    B.EmitLoadLocal(9); B.EmitLoadInd(indBoolean); B.EmitPushInt32(0); B.EmitJmpIfCmpI(cmpNe, LblExit);

    { if not arg_obj.BBuilt then exit }
    B.EmitLoadLocal(0); B.EmitPushInt64(0); B.EmitAddPtrOffset; B.EmitStoreLocal(9);
    B.EmitLoadLocal(9); B.EmitLoadInd(indBoolean); B.EmitPushInt32(0); B.EmitJmpIfCmpI(cmpEq, LblExit);

    { gametime := GetGameTime; deltatime := gametime - arg_obj.LastProgressTime }
    B.EmitCallHost(HTime); B.EmitStoreLocal(1);
    B.EmitLoadLocal(1);
    B.EmitLoadLocal(0); B.EmitPushInt64(28); B.EmitAddPtrOffset; B.EmitStoreLocal(9);
    B.EmitLoadLocal(9); B.EmitLoadInd(indFloat);
    B.EmitSubF; B.EmitStoreLocal(2);

    { progresstick := arg_obj.ProgressTick; myHnd := GetGameObjectMyHandle; statetag := GetGameObjectMyStatesTag }
    B.EmitLoadLocal(0); B.EmitPushInt64(12); B.EmitAddPtrOffset; B.EmitStoreLocal(9);
    B.EmitLoadLocal(9); B.EmitLoadInd(indInt32); B.EmitStoreLocal(3);
    B.EmitCallHost(HMyHnd); B.EmitStoreLocal(4);
    B.EmitCallHost(HStateTag); B.EmitStoreLocal(5);

    { if not arg_obj.BDead then }
    B.EmitLoadLocal(0); B.EmitPushInt64(1); B.EmitAddPtrOffset; B.EmitStoreLocal(9);
    B.EmitLoadLocal(9); B.EmitLoadInd(indBoolean); B.EmitPushInt32(0); B.EmitJmpIfCmpI(cmpNe, Lbl0);
    B.EmitCallHost(HPlayable); B.EmitStoreLocal(6);
    { if arg_obj.AttackDelay > 0 (Int32 0 + IntToFloat + CmpF + Jz) }
    B.EmitLoadLocal(0); B.EmitPushInt64(32); B.EmitAddPtrOffset; B.EmitStoreLocal(9);
    B.EmitLoadLocal(9); B.EmitLoadInd(indFloat);
    B.EmitPushInt32(0); B.EmitIntToFloat; B.EmitCmpF(cmpGt); B.EmitJz(Lbl0);
    B.EmitPushFloat(0.0); B.EmitLoadLocal(9); B.EmitSwap; B.EmitStoreInd(indFloat);
    B.MarkLabel(Lbl0);

    { if _net_IsClient or _net_IsReplay then cold ErrorLog }
    B.EmitCallExternal(EPClient, 0, True);
    B.EmitStoreLocal(10);
    B.EmitLoadLocal(10); B.EmitPushInt32(0); B.EmitJmpIfCmpI(cmpNe, Lbl1);
    B.EmitCallExternal(EPReplay, 0, True);
    B.EmitStoreLocal(10);
    B.EmitLoadLocal(10); B.EmitPushInt32(0); B.EmitJmpIfCmpI(cmpEq, Lbl2);
    B.MarkLabel(Lbl1);
    B.EmitPushStr('T29:cold:client');
    B.EmitCallHost(HColdErr);
    B.EmitJmp(LblExit);
    B.MarkLabel(Lbl2);

    { plHnd := GetGameObjectPlayerHandleByHandle(myHnd); bplayable := GetGameObjectMyPlayableObject }
    B.EmitLoadLocal(4); B.EmitCallHost(HPlayerHnd); B.EmitStoreLocal(7);
    B.EmitCallHost(HPlayable); B.EmitStoreLocal(6);

    { if gametime > arg_obj.LastTimeTopology then ... }
    B.EmitLoadLocal(1);
    B.EmitLoadLocal(0); B.EmitPushInt64(36); B.EmitAddPtrOffset; B.EmitStoreLocal(9);
    B.EmitLoadLocal(9); B.EmitLoadInd(indFloat);
    B.EmitCmpF(cmpGt); B.EmitJz(Lbl3);
    B.EmitLoadLocal(1); B.EmitLoadLocal(9); B.EmitSwap; B.EmitStoreInd(indFloat);
    B.MarkLabel(Lbl3);

    { if gametime > arg_obj.LastTimeScanGrid then ... }
    B.EmitLoadLocal(1);
    B.EmitLoadLocal(0); B.EmitPushInt64(40); B.EmitAddPtrOffset; B.EmitStoreLocal(9);
    B.EmitLoadLocal(9); B.EmitLoadInd(indFloat);
    B.EmitCmpF(cmpGt); B.EmitJz(Lbl4);
    B.EmitLoadLocal(1); B.EmitLoadLocal(9); B.EmitSwap; B.EmitStoreInd(indFloat);
    B.MarkLabel(Lbl4);

    { if ((statetag and $01) <> 0) and ((statetag and $04) <> 0) then arg_obj.StandTime := arg_obj.StandTime + deltatime }
    B.EmitLoadLocal(5); B.EmitPushInt32($01); B.EmitAnd; B.EmitCastInt(indInt32); B.EmitPushInt32(0); B.EmitJmpIfCmpI(cmpEq, Lbl5);
    B.EmitLoadLocal(5); B.EmitPushInt32($04); B.EmitAnd; B.EmitCastInt(indInt32); B.EmitPushInt32(0); B.EmitJmpIfCmpI(cmpEq, Lbl5);
    B.EmitLoadLocal(0); B.EmitPushInt64(48); B.EmitAddPtrOffset; B.EmitStoreLocal(9);
    B.EmitLoadLocal(9); B.EmitLoadInd(indFloat);
    B.EmitLoadLocal(2); B.EmitAddF;
    B.EmitLoadLocal(9); B.EmitSwap; B.EmitStoreInd(indFloat);
    B.MarkLabel(Lbl5);

    { if gametime > arg_obj.LastTimeIdleGrid then bfindbestpos := True (used to test nested display child!) }
    B.EmitLoadLocal(1);
    B.EmitLoadLocal(0); B.EmitPushInt64(44); B.EmitAddPtrOffset; B.EmitStoreLocal(9);
    B.EmitLoadLocal(9); B.EmitLoadInd(indFloat);
    B.EmitCmpF(cmpGt); B.EmitJz(Lbl6);
    B.EmitPushInt32(1); B.EmitStoreLocal(8);
    B.MarkLabel(Lbl6);

    { _misc_DoProgressOrders(myHnd, bfindbestpos) -> _unit_GetTObj -> _misc_GetObjectArgData }
    B.EmitLoadLocal(4);
    B.EmitLoadLocal(8);
    B.EmitCallExternal(EPDoOrders, 2, False);

    { arg_obj.LastProgressTime := gametime; arg_obj.ProgressTick := progresstick + 1 }
    B.EmitLoadLocal(0); B.EmitPushInt64(28); B.EmitAddPtrOffset; B.EmitStoreLocal(9);
    B.EmitLoadLocal(1); B.EmitLoadLocal(9); B.EmitSwap; B.EmitStoreInd(indFloat);
    B.EmitLoadLocal(0); B.EmitPushInt64(12); B.EmitAddPtrOffset; B.EmitStoreLocal(9);
    B.EmitLoadLocal(3); B.EmitPushInt32(1); B.EmitAddI; B.EmitCastInt(indInt32);
    B.EmitLoadLocal(9); B.EmitSwap; B.EmitStoreInd(indInt32);

    B.MarkLabel(LblExit);
    B.EmitRet(False);
    B.EndFunction;
    MNothing := B.Build;

    try
      gT29_LanMode := 0;
      gT29_RecMode := 0;
      gT29_MovieBlock := 0;
      gT29_NestedHits := 0;
      gJITTestHostAcc := 0;

      FillChar(UnitObjVM, SizeOf(UnitObjVM), 0);
      UnitObjVM.BBuilt := 1;
      UnitObjVM.Id := 12;
      UnitObjVM.HP := 100;
      UnitObjVM.Pl := 3;
      UnitObjVM.LastProgressTime := 10.25;
      UnitObjVM.LastTimeTopology := 20.0;
      UnitObjVM.LastTimeScanGrid := 20.0;
      UnitObjVM.LastTimeIdleGrid := 20.0;
      UnitObjVM.StandTime := 1.0;
      UnitObjJIT := UnitObjVM;

      gT29_ObjPtr := @UnitObjVM;
      VOk := VM.Execute(MNothing, FnNothing, [XValPtr(@UnitObjVM)], VRes);

      JIT.CompileModule(MNet);
      JIT.CompileModule(MMisc);
      JIT.CompileModule(MUnit);
      JIT.CompileModule(MMiscExt);
      JIT.CompileModule(MNothing);

      gT29_ObjPtr := @UnitObjJIT;
      HelpersBefore := JIT.GetStats.HelperCalls;
      JOk := JIT.ExecuteJIT(VM, MNothing, FnNothing, [XValPtr(@UnitObjJIT)], JRes);
      HelpersAfter := JIT.GetStats.HelperCalls;

      ParityOk := VOk and JOk and
        (UnitObjVM.ProgressTick = UnitObjJIT.ProgressTick) and
        (UnitObjJIT.ProgressTick = 1) and
        (Abs(UnitObjVM.StandTime - UnitObjJIT.StandTime) < 1e-5) and
        (Abs(UnitObjJIT.StandTime - 1.25) < 1e-5) and
        (gT29_NestedHits = 0) and (gJITTestHostAcc = 0);
      {$IFDEF XSCRIPT_JIT64_NATIVE}
      ZeroHelperOk := (HelpersAfter = HelpersBefore);
      {$ELSE}
      ZeroHelperOk := True;
      {$ENDIF}

      { Benchmark 50,000 full 5-module real nothing.inc ticks }
      gT29_ObjPtr := @UnitObjVM;
      QueryPerformanceCounter(T0);
      for I := 1 to 50000 do
        VM.Execute(MNothing, FnNothing, [XValPtr(@UnitObjVM)], VRes);
      QueryPerformanceCounter(T1);
      VMMs := NowMs(T0, T1);

      gT29_ObjPtr := @UnitObjJIT;
      HelpersBefore := JIT.GetStats.HelperCalls;
      QueryPerformanceCounter(T0);
      for I := 1 to 50000 do
        JIT.ExecuteJIT(VM, MNothing, FnNothing, [XValPtr(@UnitObjJIT)], JRes);
      QueryPerformanceCounter(T1);
      JITMs := NowMs(T0, T1);
      HelpersAfter := JIT.GetStats.HelperCalls;
      UsPerCall := (JITMs * 1000.0) / 50000.0;

      Check(ParityOk and ZeroHelperOk and (HelpersAfter = HelpersBefore),
        'Test29a_RealNothing5ModZeroHelpers',
        Format('VM=%.2f ms, JIT=%.2f ms (%.3f us/call), HelpersDelta=%d',
          [VMMs, JITMs, UsPerCall, HelpersAfter - HelpersBefore]));

      { 29b: Cold nested display child inside native opCallExternal callee (_misc_DoProgressOrders -> NestedBestPos) }
      gT29_NestedHits := 0;
      UnitObjJIT.LastTimeIdleGrid := 5.0; { triggers bfindbestpos := True -> calls NestedBestPos (plHnd = 3 + 100 = 103) }
      JOk := JIT.ExecuteJIT(VM, MNothing, FnNothing, [XValPtr(@UnitObjJIT)], JRes);
      UnitObjJIT.LastTimeIdleGrid := 20.0;
      Check(JOk and (gT29_NestedHits = 103),
        'Test29b_NativeExtNestedDisplayChild',
        Format('Ok=%d NestedHits=%d (expected 103)', [Ord(JOk), gT29_NestedHits]));

      { 29c: Cold string branch deep inside native opCallExternal chain (pobj=nil -> ErrorLog in _unit_GetTObj & _misc_DoProgressOrders) }
      gJITTestHostAcc := 0;
      gT29_ObjPtr := nil;
      JOk := JIT.ExecuteJIT(VM, MNothing, FnNothing, [XValPtr(@UnitObjJIT)], JRes);
      gT29_ObjPtr := @UnitObjJIT;
      Check(JOk and (gJITTestHostAcc = 2),
        'Test29c_NativeExtDeepColdStrings',
        Format('Ok=%d ColdErrCalls=%d (expected 2)', [Ord(JOk), gJITTestHostAcc]));
    finally
      DestroyBytecodeEntryPoint(EPDoOrders);
      DestroyBytecodeEntryPoint(EPGetTObj);
      DestroyBytecodeEntryPoint(EPArgData);
      DestroyBytecodeEntryPoint(EPReplay);
      DestroyBytecodeEntryPoint(EPClient);
      JIT.InvalidateModule(MNothing);
      JIT.InvalidateModule(MMiscExt);
      JIT.InvalidateModule(MUnit);
      JIT.InvalidateModule(MMisc);
      JIT.InvalidateModule(MNet);
      MNothing.Free;
      MMiscExt.Free;
      MUnit.Free;
      MMisc.Free;
      MNet.Free;
    end;
  end;

var
  St: TXScriptJIT64Stats;
begin
  FillChar(BenchResult, SizeOf(BenchResult), 0);
  QueryPerformanceFrequency(QFreq);
  Passed := 0;
  Failed := 0;
  Report := Format('XScriptJIT64 v%s (%s) Self-Test:' + cCRLF,
    [XSCRIPT_JIT64_VERSION, XSCRIPT_JIT64_ARCH]);

  B := TXScriptBytecodeBuilder.Create;
  VM := TXScriptVM.Create;
  JIT := TXScriptJIT64.Create;
  try
    RunTest01_TightSumLoop;
    RunTest02_NestedLoops;
    RunTest03_IntBitwiseALU;
    RunTest04_DivModEdgeCases;
    RunTest05_CastIntWidths;
    RunTest06_SignedUnsignedCmp;
    RunTest07_FloatMathSSE2;
    RunTest08_StackOpsAndConst64;
    RunTest09_GlobalsVMAndExternalPtr;
    RunTest10_IndirectAllWidths;
    RunTest11_VarParamMutation;
    RunTest12_FibRecursion;
    RunTest13_MultiFuncCalls;
    RunTest14_NestedDisplayFrames;
    RunTest15_HostCallbacksMixedFFI;
    RunTest16_StringsZeroLeak;
    RunTest17_HandleTable;
    RunTest18_CrossModuleExternalCall;
    RunTest19_IslandsGridBFS_256x256;
    RunTest20_TrapNullPointer;
    RunTest21_TrapDivByZero;
    RunTest22_TrapBoundsAndWatchdog;
    RunTest23_TrapHostException;
    RunTest24_NewStringAndFrameOpcodes;
    RunTest25_StringForwardingAnd40Args;
    RunTest26_ExternalThenNestedDisplay;
    RunTest27_DirectNativeHostCalls;
    RunTest28_ReentrantDirectHostCall;
    RunTest29_RealNothingCallChain;
    RunBenchmarks;

    St := JIT.GetStats;
    Report := Report + Format(
      'Stats: compiled=%d, codeBytes=%d, jitRuns=%d, fallbackRuns=%d, helpers=%d, peepholes=%d, pages=%d (%d KB)' + cCRLF,
      [St.FunctionsCompiled, St.TotalCodeBytes, St.ExecutionsJIT, St.ExecutionsFallback,
       St.HelperCalls, St.PeepholeFusions, St.MemoryPageCount, St.MemoryAllocatedBytes div 1024]);
    Report := Report + Format('Summary: %d/%d passed (%d failed)' + cCRLF,
      [Passed, Passed + Failed, Failed]);
  finally
    JIT.Free;
    VM.Free;
    B.Free;
  end;

  SummaryReport := Report;
  Result := (Failed = 0);
end;

initialization
finalization
  ShutdownGlobalScriptJIT64;
end.
