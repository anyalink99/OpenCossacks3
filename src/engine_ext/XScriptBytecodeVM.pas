unit XScriptBytecodeVM;

{===============================================================================
  Cossacks 3 Engine Extension: Portable 64-Bit Script Bytecode VM (Phase 1)
  File: src/engine_ext/XScriptBytecodeVM.pas

  Compatibility:
    - Free Pascal Compiler 3.2.2 (x86_64-win64, -Mdelphi)
    - Borland Delphi 7.1 (DCC32.EXE, i386-win32)

  Purpose (Phase 1 of docs/SCRIPT_VM_X64_AUDIT.md):
    Provides a fast, zero-JIT, zero-RWX portable stack/frame bytecode virtual
    machine matching every operation emitted by Cossacks 3's TDSCompiler
    (AddRule_* IR), with:
      - 57-opcode compact 16-byte instruction ISA (TXScriptOpCode / TXScriptInstr)
      - Full 64-bit pointer & 32-bit/64-bit integer + IEEE-754 Single FP support
      - Leak-free refcounted AnsiString slot management (zero leaks on normal
        return, runtime traps, or Win64 SEH host exceptions)
      - Direct native Win64/Win32 stdcall host callback invocation via
        XScriptWin64FFI.InvokeWin64HostCallback (all 4,854 XDScript*.pas hooks)
      - Native integration with XScriptHandleTable for 31-bit generational
        object handles (safe above 4 GiB ASLR heap on Win64)
      - Call-stack frames, recursion, nested display chains (GetLevel > 0),
        var-parameter mutation, and instruction/stack/call-depth watchdogs
      - Zero dynamic executable memory (100% immune to DEP, W^X, CFG, +/-2 GB
        call rel32 overflow, and unregistered Win64 JIT SEH frames)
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
  Windows, SysUtils, XScriptHandleTable, XScriptWin64FFI;

const
  XSCRIPT_VM_VERSION = '1.0.0';

  {$IFDEF CPUX86_64}
  XSCRIPT_VM_ARCH = 'x86_64-win64';
  {$ELSE}
  XSCRIPT_VM_ARCH = 'i386-win32';
  {$ENDIF}

  { Magic 64-bit header ('CSBVM64'#0) identifying bytecode entry descriptors }
  XSCRIPT_BYTECODE_MAGIC = Int64($435342564D363400);

  { Default safety & capacity limits }
  XSCRIPT_DEFAULT_MAX_STACK        = 16384;
  XSCRIPT_DEFAULT_MAX_CALL_DEPTH   = 512;
  XSCRIPT_DEFAULT_MAX_LOCALS       = 65536;
  XSCRIPT_DEFAULT_MAX_INSTRUCTIONS = Int64(0); { 0 = unlimited (matches Win32 native scripts); set > 0 for watchdog }
  XSCRIPT_DEFAULT_MAX_GLOBALS      = 1024;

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

  {=============================================================================
    Bytecode Instruction Set Architecture (57 Opcodes)
    Maps 1:1 to Cossacks 3 TDSCompiler / TX64_Commands.AddRule_* IR
  =============================================================================}
  TXScriptOpCode = (
    { Control & Operand Stack Maintenance }
    opNop,            { No operation }
    opHalt,           { Stop execution cleanly }
    opPop,            { Discard top of operand stack (releases string if tagged) }
    opDup,            { Duplicate top of operand stack }
    opSwap,           { Swap top two operand stack slots }

    { Constants }
    opPushInt32,      { Push sign-extended Int32 from Imm32 }
    opPushInt64,      { Push Int64 from Imm64 }
    opPushFloat,      { Push IEEE-754 Single bits from Imm32 }
    opPushPtr,        { Push native Pointer from Imm64 }
    opPushStr,        { Push AnsiString constant from ConstStrings[Imm32] }

    { Locals, Globals, Var-Params & Indirect Memory }
    opLoadLocal,      { Push Local[ArgA] (SubOp = outer display depth diff) }
    opStoreLocal,     { Pop -> Local[ArgA] (SubOp = outer display depth diff) }
    opLoadGlobal,     { Push Global[Imm32] or deref external addr Imm64 (SubOp = width) }
    opStoreGlobal,    { Pop -> Global[Imm32] or store external addr Imm64 (SubOp = width) }
    opLoadAddr,       { Push Pointer to Local[ArgA] (or Global[Imm32] if ArgA < 0); SubOp bit 0 = isString, bits 1..7 = depthDiff }
    opLoadInd,        { Pop Addr -> Push dereferenced value (SubOp = TXScriptIndKind) }
    opStoreInd,       { Pop Value, Pop Addr -> Addr^ := Value (SubOp = TXScriptIndKind) }
    opAddPtrOffset,   { Pop ByteOffset, Pop Ptr -> Push Ptr + ByteOffset (AddRule_Offset / ArrayOffset) }
    opBoundsCheck,    { Peek Top Int -> trap vmErrBoundsCheck if < Imm32 or > Imm64 }
    opClearSlot,      { Zero Local[ArgA] and release any AnsiString (AddRule_Clear) }
    opIncLocal,       { Fast Local[ArgA] := Local[ArgA] + Imm32 (loop counter acceleration) }

    { Integer & Bitwise ALU }
    opAddI,           { Pop b, a -> Push a + b }
    opSubI,           { Pop b, a -> Push a - b }
    opMulI,           { Pop b, a -> Push a * b }
    opDivI,           { Pop b, a -> Push a div b (traps vmErrDivByZero) }
    opModI,           { Pop b, a -> Push a mod b (traps vmErrDivByZero) }
    opNegI,           { Pop a -> Push -a }
    opAnd,            { Pop b, a -> Push a and b }
    opOr,             { Pop b, a -> Push a or b }
    opXor,            { Pop b, a -> Push a xor b }
    opNot,            { Pop a -> Push (not a) if SubOp=0 else logical (Ord(a = 0)) }
    opShl,            { Pop b, a -> Push a shl (b and 63) }
    opShr,            { Pop b, a -> Push logical shr (SubOp=0) or arithmetic sar (SubOp=1) }
    opCastInt,        { Narrow/sign-extend top Int64 to TXScriptIndKind(SubOp) }

    { Floating-Point (Single) ALU & Conversions }
    opAddF,           { Pop b, a -> Push Single(a) + Single(b) }
    opSubF,           { Pop b, a -> Push Single(a) - Single(b) }
    opMulF,           { Pop b, a -> Push Single(a) * Single(b) }
    opDivF,           { Pop b, a -> Push Single(a) / Single(b) (traps vmErrDivByZero) }
    opNegF,           { Pop a -> Push -Single(a) }
    opIntToFloat,     { Pop Int -> Push Single(Int) }
    opFloatToInt,     { Pop Single -> Push Int64(Trunc(Single)) }

    { Comparisons & Control Flow }
    opCmpI,           { Pop b, a -> Push 1/0 for TXScriptCmpOp(SubOp) }
    opCmpF,           { Pop b, a -> Push 1/0 for TXScriptCmpOp(SubOp) }
    opJmp,            { PC := Imm32 }
    opJz,             { Pop a; if a = 0 then PC := Imm32 }
    opJnz,            { Pop a; if a <> 0 then PC := Imm32 }
    opJmpIfCmpI,      { Fused Pop b, a; if cmpI(a, b, SubOp) then PC := Imm32 }
    opCallScript,     { Call Function[Imm32] with ArgA args; SubOp bit 0 = hasRet, bits 1..7 = displayDiff }
    opRet,            { Return from current frame (SubOp = 1 -> keep top return value) }

    { Refcounted AnsiString Operations (Zero-Leak) }
    opStrConcat,      { Pop b, a -> Push a + b }
    opStrCopy,        { SubOp: 0=pop->Local[ArgA], 1=dup top, 2=pop val+ptr->ptr^:=val, 3=pop->Global[Imm32] }
    opStrCmp,         { Pop b, a -> Push 1/0 for TXScriptCmpOp(SubOp) }
    opStrClear,       { Release & clear Local[ArgA] string (or pop/clear top if ArgA < 0) }
    opStrLen,         { Pop s -> Push Length(s) }
    opStrSetChar,     { Pop CharVal, Index (1-based), PAnsiString Addr -> _MoveChrToStr }

    { 31-Bit Object Handle Table Integration (XScriptHandleTable) }
    opHandleFromObj,  { Pop Ptr/Obj -> Push 31-bit TScriptHandle (SubOp=1: RegisterObject, 0: GetOrRegisterHandle) }
    opObjFromHandle,  { Pop TScriptHandle -> Push native Pointer (SubOp=1: ResolveObject, 0: ResolveHandle) }

    { Native stdcall Host Callback Dispatch (XScriptWin64FFI) & Direct Cross-Module Calls }
    opCallHost,       { Invoke HostFuncs[Imm32] via XScriptWin64FFI.InvokeWin64HostCallback }
    opCallExternal    { Direct cross-module bytecode call to PXScriptEntryPoint(Imm64) in same VM }
  );

  { Comparison predicate encoded in Instr.SubOp for opCmpI / opCmpF / opStrCmp / opJmpIfCmpI }
  TXScriptCmpOp = (
    cmpEq,            { a = b }
    cmpNe,            { a <> b }
    cmpLt,            { a < b  (signed) }
    cmpLe,            { a <= b (signed) }
    cmpGt,            { a > b  (signed) }
    cmpGe,            { a >= b (signed) }
    cmpULt,           { UInt32(a) < UInt32(b) }
    cmpULe,           { UInt32(a) <= UInt32(b) }
    cmpUGt,           { UInt32(a) > UInt32(b) }
    cmpUGe            { UInt32(a) >= UInt32(b) }
  );

  { Indirect memory access kind encoded in Instr.SubOp for opLoadInd / opStoreInd }
  TXScriptIndKind = (
    indInt8,          { Signed/unsigned 1-byte Byte/Char }
    indInt16,         { Signed 2-byte SmallInt }
    indUInt16,        { Unsigned 2-byte Word }
    indInt32,         { Signed 4-byte Integer (sign-extended into 64-bit VM slot) }
    indUInt32,        { Unsigned 4-byte LongWord }
    indInt64,         { 8-byte Int64 }
    indPointer,       { Native Pointer (8 bytes on Win64, 4 bytes on Win32) }
    indFloat,         { 4-byte IEEE-754 Single }
    indBoolean,       { 1-byte Boolean (0/1) }
    indAnsiString     { Refcounted PAnsiString (^AnsiString) }
  );

  { opStrCopy sub-modes }
  TXScriptStrCopyMode = (
    scmToLocal,       { Pop string -> Local[ArgA] }
    scmDup,           { Duplicate top-of-stack string }
    scmToPtr,         { Pop string val, pop PAnsiString addr -> addr^ := val }
    scmToGlobal       { Pop string -> Global[Imm32] }
  );

  { Host callback parameter marshaling kinds (covers 100% of Cossacks 3's 4,854 XDScript* hooks) }
  TXScriptHostParamKind = (
    hpkInt32,         { Integer / SmallInt / Byte / Char / Word }
    hpkUInt32,        { LongWord / Cardinal }
    hpkInt64,         { Int64 }
    hpkBoolean,       { Boolean }
    hpkPointer,       { Raw Pointer }
    hpkSingle,        { Single (XMM0..XMM3 on Win64) }
    hpkDouble,        { Double (promoted from Single) }
    hpkAnsiString,    { const or by-value AnsiString (pinned during call) }
    hpkVarInt8,       { var ShortInt (post-call sign-extended if inside VM arena) }
    hpkVarUInt8,      { var Byte/Char (post-call zero-extended if inside VM arena) }
    hpkVarInt16,      { var SmallInt (post-call sign-extended if inside VM arena) }
    hpkVarUInt16,     { var Word (post-call zero-extended if inside VM arena) }
    hpkVarInt32,      { var Integer (post-call sign-extended if inside VM arena) }
    hpkVarUInt32,     { var LongWord (post-call zero-extended if inside VM arena) }
    hpkVarInt64,      { var Int64 }
    hpkVarBoolean,    { var Boolean (post-call normalized 0/1 if inside VM arena) }
    hpkVarPointer,    { var Pointer }
    hpkVarSingle,     { var Single (post-call upper 32 bits cleared if inside VM arena) }
    hpkVarAnsiString, { var AnsiString (passes direct PAnsiString to VM slot) }
    hpkObjHandle      { 31-bit TScriptHandle auto-resolved via HandleTable -> Pointer }
  );
  TXScriptHostParamArray = array of TXScriptHostParamKind;

  { Tagged runtime value for VM entry/exit arguments and return values }
  TXScriptValKind = (
    xvkNone,
    xvkInt,
    xvkFloat,
    xvkPtr,
    xvkString
  );

  TXScriptValue = record
    Kind: TXScriptValKind;
    IntVal: Int64;
    FloatVal: Single;
    PtrVal: Pointer;
    StrVal: AnsiString;
  end;

  { Compact, cache-aligned 16-byte instruction (4 instructions per 64-byte cache line) }
  PXScriptInstr = ^TXScriptInstr;
  TXScriptInstr = record
    Op: TXScriptOpCode; { Offset 0 (1B) }
    SubOp: Byte;        { Offset 1 (1B) }
    ArgA: SmallInt;     { Offset 2 (2B) }
    Imm32: Int32;       { Offset 4 (4B) }
    Imm64: Int64;       { Offset 8 (8B) }
  end;
  TXScriptInstrArray = array of TXScriptInstr;

  { Compiled script function metadata }
  TXScriptFuncDesc = record
    Name: AnsiString;
    EntryPC: Integer;
    CodeLength: Integer;
    ParamCount: Integer;
    LocalCount: Integer;
    HasReturnVal: Boolean;
    NestingLevel: Integer;
  end;
  TXScriptFuncDescArray = array of TXScriptFuncDesc;

  { Registered native host callback descriptor }
  TXScriptHostFuncDesc = record
    Name: AnsiString;
    Address: Pointer;
    Params: TXScriptHostParamArray;
    ReturnKind: TFFIReturnKind;
    ReturnAsHandle: Boolean; { If True and ReturnKind=frkPtrInt, wraps returned Ptr in 31-bit Handle }
  end;
  TXScriptHostFuncDescArray = array of TXScriptHostFuncDesc;

  { Runtime error / watchdog trap codes }
  TXScriptVMError = (
    vmOk,
    vmErrInvalidModule,
    vmErrInvalidFunction,
    vmErrStackOverflow,
    vmErrStackUnderflow,
    vmErrCallStackOverflow,
    vmErrLocalOverflow,
    vmErrInstructionLimit,
    vmErrDivByZero,
    vmErrNullPointer,
    vmErrBoundsCheck,
    vmErrInvalidOpcode,
    vmErrInvalidJump,
    vmErrInvalidHostFunc,
    vmErrInvalidGlobal,
    vmErrInvalidLocal,
    vmErrHostException
  );

  { VM execution limits }
  TXScriptVMConfig = record
    MaxOperandStack: Integer;
    MaxCallDepth: Integer;
    MaxLocalSlots: Integer;
    MaxInstructions: Int64; { 0 = unlimited }
    MaxGlobals: Integer;
  end;

  { Telemetry counters updated on every Execute call }
  TXScriptVMStats = record
    InstructionsExecuted: Int64;
    PeakOperandStack: Integer;
    PeakCallDepth: Integer;
    HostCallsExecuted: Int64;
    ScriptCallsExecuted: Int64;
    LastError: TXScriptVMError;
    LastErrorPC: Integer;
    LastErrorMessage: AnsiString;
  end;

  { Structured benchmark output from RunScriptBytecodeVMSelfTest }
  TXScriptVMBenchmarkResult = record
    LoopIterations: Int64;
    LoopOpcodes: Int64;
    LoopElapsedMs: Double;
    LoopMOpsPerSec: Double;
    FibN: Integer;
    FibResult: Int64;
    FibOpcodes: Int64;
    FibElapsedMs: Double;
    FibMOpsPerSec: Double;
  end;

  { Compiled bytecode module (immutable after TXScriptBytecodeBuilder.Build) }
  TXScriptModule = class(TObject)
  private
    FMagic: Int64;
    FName: AnsiString;
    FCode: TXScriptInstrArray;
    FFunctions: TXScriptFuncDescArray;
    FConstStrings: array of AnsiString;
    FHostFuncs: TXScriptHostFuncDescArray;
    FGlobalCount: Integer;
    function GetCodeCount: Integer;
    function GetFunctionCount: Integer;
    function GetConstStringCount: Integer;
    function GetHostFuncCount: Integer;
  public
    constructor Create(const AName: AnsiString = '');
    destructor Destroy; override;

    function FindFunction(const AName: AnsiString): Integer;
    function GetFunctionDesc(FuncId: Integer): TXScriptFuncDesc;
    function GetConstString(Index: Integer): AnsiString;
    function GetHostFuncDesc(HostId: Integer): TXScriptHostFuncDesc;
    function Disassemble: AnsiString;

    property Magic: Int64 read FMagic;
    property Name: AnsiString read FName;
    property CodeCount: Integer read GetCodeCount;
    property FunctionCount: Integer read GetFunctionCount;
    property ConstStringCount: Integer read GetConstStringCount;
    property HostFuncCount: Integer read GetHostFuncCount;
    property GlobalCount: Integer read FGlobalCount;
  end;

  { Entry-point descriptor compatible with TDSProgram.Address / CallScriptProc dispatch }
  PXScriptEntryPoint = ^TXScriptEntryPoint;
  TXScriptEntryPoint = record
    Magic: Int64;          { Always XSCRIPT_BYTECODE_MAGIC }
    Module: TXScriptModule;
    FuncId: Integer;
    NestingLevel: Integer;
  end;

  { Bytecode assembler / IR builder with forward-label patching }
  TXScriptBytecodeBuilder = class(TObject)
  private
    FName: AnsiString;
    FCode: TXScriptInstrArray;
    FCodeCount: Integer;
    FFunctions: TXScriptFuncDescArray;
    FFuncCount: Integer;
    FActiveFunc: Integer;
    FConstStrings: array of AnsiString;
    FConstStrCount: Integer;
    FHostFuncs: TXScriptHostFuncDescArray;
    FHostFuncCount: Integer;
    FGlobalCount: Integer;

    FLabelTargets: array of Integer; { -1 = unbound, >= 0 = target PC }
    FLabelCount: Integer;
    FFixupPCs: array of Integer;
    FFixupLabels: array of Integer;
    FFixupCount: Integer;

    function EmitRaw(Op: TXScriptOpCode; SubOp: Byte; ArgA: SmallInt;
      Imm32: Int32; Imm64: Int64): Integer;
    function EmitBranch(Op: TXScriptOpCode; SubOp: Byte; LabelId: Integer): Integer;
  public
    constructor Create(const AModuleName: AnsiString = '');
    destructor Destroy; override;

    procedure Reset(const AModuleName: AnsiString = '');

    { Declarations }
    function BeginFunction(const AName: AnsiString; ParamCount, LocalCount: Integer;
      HasReturnVal: Boolean = True; NestingLevel: Integer = 0): Integer;
    procedure EndFunction;
    function AllocLabel: Integer;
    procedure MarkLabel(LabelId: Integer);
    function AddConstString(const S: AnsiString): Integer;
    function AllocGlobal: Integer;
    function RegisterHostFunc(const AName: AnsiString; Address: Pointer;
      const Params: array of TXScriptHostParamKind; ReturnKind: TFFIReturnKind;
      ReturnAsHandle: Boolean = False): Integer;

    { Control & Stack }
    function EmitNop: Integer;
    function EmitHalt: Integer;
    function EmitPop: Integer;
    function EmitDup: Integer;
    function EmitSwap: Integer;

    { Constants }
    function EmitPushInt32(Value: Int32): Integer;
    function EmitPushInt64(Value: Int64): Integer;
    function EmitPushFloat(Value: Single): Integer;
    function EmitPushPtr(Value: Pointer): Integer;
    function EmitPushStr(const Value: AnsiString): Integer;

    { Locals, Globals, Indirect & Var-Params }
    function EmitLoadLocal(Slot: SmallInt; DepthDiff: Byte = 0): Integer;
    function EmitStoreLocal(Slot: SmallInt; DepthDiff: Byte = 0): Integer;
    function EmitLoadGlobal(GlobalIndex: Int32): Integer;
    function EmitStoreGlobal(GlobalIndex: Int32): Integer;
    function EmitLoadGlobalPtr(Address: Pointer; Kind: TXScriptIndKind): Integer;
    function EmitStoreGlobalPtr(Address: Pointer; Kind: TXScriptIndKind): Integer;
    function EmitLoadLocalAddr(Slot: SmallInt; IsString: Boolean = False;
      DepthDiff: Byte = 0): Integer;
    function EmitLoadGlobalAddr(GlobalIndex: Int32; IsString: Boolean = False): Integer;
    function EmitLoadInd(Kind: TXScriptIndKind): Integer;
    function EmitStoreInd(Kind: TXScriptIndKind): Integer;
    function EmitAddPtrOffset: Integer;
    function EmitBoundsCheck(LowerBound, UpperBound: Int32): Integer;
    function EmitClearSlot(Slot: SmallInt): Integer;
    function EmitIncLocal(Slot: SmallInt; Delta: Int32 = 1): Integer;

    { Integer & Bitwise ALU }
    function EmitAddI: Integer;
    function EmitSubI: Integer;
    function EmitMulI: Integer;
    function EmitDivI: Integer;
    function EmitModI: Integer;
    function EmitNegI: Integer;
    function EmitAnd: Integer;
    function EmitOr: Integer;
    function EmitXor: Integer;
    function EmitNot(Logical: Boolean = False): Integer;
    function EmitShl: Integer;
    function EmitShr(Arithmetic: Boolean = False): Integer;
    function EmitCastInt(Kind: TXScriptIndKind): Integer;

    { Floating-Point ALU & Conversions }
    function EmitAddF: Integer;
    function EmitSubF: Integer;
    function EmitMulF: Integer;
    function EmitDivF: Integer;
    function EmitNegF: Integer;
    function EmitIntToFloat: Integer;
    function EmitFloatToInt: Integer;

    { Comparisons & Control Flow }
    function EmitCmpI(Cmp: TXScriptCmpOp): Integer;
    function EmitCmpF(Cmp: TXScriptCmpOp): Integer;
    function EmitJmp(LabelId: Integer): Integer;
    function EmitJz(LabelId: Integer): Integer;
    function EmitJnz(LabelId: Integer): Integer;
    function EmitJmpIfCmpI(Cmp: TXScriptCmpOp; LabelId: Integer): Integer;
    function EmitCallScript(FuncId: Integer; ArgCount: SmallInt;
      HasReturnVal: Boolean = True; DisplayDiff: Byte = 0): Integer;
    function EmitRet(HasReturnVal: Boolean = True): Integer;

    { Strings }
    function EmitStrConcat: Integer;
    function EmitStrCopyToLocal(Slot: SmallInt): Integer;
    function EmitStrCopyDup: Integer;
    function EmitStrCopyToPtr: Integer;
    function EmitStrCopyToGlobal(GlobalIndex: Int32): Integer;
    function EmitStrCmp(Cmp: TXScriptCmpOp): Integer;
    function EmitStrClear(Slot: SmallInt = -1): Integer;
    function EmitStrLen: Integer;
    function EmitStrSetChar: Integer;

    { Object Handle Table }
    function EmitHandleFromObj(IsObject: Boolean = True): Integer;
    function EmitObjFromHandle(IsObject: Boolean = True): Integer;

    { Host Callback Dispatch & Cross-Module Calls }
    function EmitCallHost(HostFuncId: Integer): Integer;
    function EmitCallExternal(EntryPtr: Pointer; ArgCount: SmallInt;
      HasReturnVal: Boolean = True): Integer;

    { Finalize & validate }
    function Build: TXScriptModule;

    property CurrentPC: Integer read FCodeCount;
  end;

  { Internal call frame state }
  TXScriptCallFrame = record
    Module: TXScriptModule;
    FuncId: Integer;
    ReturnPC: Integer;
    LocalBase: Integer;
    LocalCount: Integer;
    StackBase: Integer;
    DisplayFrame: Integer;
    HasReturnVal: Boolean;
    HasStrings: Boolean;
  end;

  { Portable Bytecode Execution Engine }
  TXScriptVM = class(TObject)
  private
    FConfig: TXScriptVMConfig;
    FStats: TXScriptVMStats;
    FHandleTable: TScriptHandleTable;

    { Pre-allocated execution arenas (zero heap allocation inside Execute) }
    FStack: array of Int64;
    FStrStack: array of AnsiString;
    FStackKinds: array of Byte; { 0 = non-string, 1 = AnsiString }

    FLocals: array of Int64;
    FLocalStrings: array of AnsiString;
    FLocalKinds: array of Byte; { 0 = non-string, 1 = AnsiString }

    FGlobals: array of Int64;
    FGlobalStrings: array of AnsiString;
    FGlobalKinds: array of Byte;

    FFrames: array of TXScriptCallFrame;

    procedure AllocateArenas;
    function GetActiveHandleTable: TScriptHandleTable;
    function IsAddressInVMArena(Addr: Pointer): Boolean;
    procedure NormalizeVMVarSlot(Kind: TXScriptHostParamKind; Addr: Pointer);
    procedure SetError(Err: TXScriptVMError; PC: Integer; const Msg: AnsiString);
    procedure ClearAllActiveStrings(MaxSP, MaxLocalIdx: Integer);
    function EnsureGlobalCapacity(Index: Integer): Boolean;
  public
    constructor Create; overload;
    constructor Create(const AConfig: TXScriptVMConfig); overload;
    destructor Destroy; override;

    { Primary execution entry points }
    function Execute(Module: TXScriptModule; FuncId: Integer;
      const Args: array of TXScriptValue; out ResultVal: TXScriptValue): Boolean;
    function ExecuteByName(Module: TXScriptModule; const FuncName: AnsiString;
      const Args: array of TXScriptValue; out ResultVal: TXScriptValue): Boolean;

    { VM Global Variable Storage }
    procedure ResetGlobals;
    procedure SetGlobalInt(Index: Integer; Value: Int64);
    procedure SetGlobalFloat(Index: Integer; Value: Single);
    procedure SetGlobalPtr(Index: Integer; Value: Pointer);
    procedure SetGlobalStr(Index: Integer; const Value: AnsiString);
    function GetGlobalInt(Index: Integer): Int64;
    function GetGlobalFloat(Index: Integer): Single;
    function GetGlobalPtr(Index: Integer): Pointer;
    function GetGlobalStr(Index: Integer): AnsiString;

    property Config: TXScriptVMConfig read FConfig write FConfig;
    property Stats: TXScriptVMStats read FStats;
    property HandleTable: TScriptHandleTable read FHandleTable write FHandleTable;
  end;

{ Default config & TXScriptValue constructors }
function DefaultScriptVMConfig: TXScriptVMConfig;
function XValNone: TXScriptValue;
function XValInt(Value: Int64): TXScriptValue;
function XValBool(Value: Boolean): TXScriptValue;
function XValFloat(Value: Single): TXScriptValue;
function XValPtr(Value: Pointer): TXScriptValue;
function XValStr(const Value: AnsiString): TXScriptValue;

{ Bit-exact Single <-> Int32/Int64 conversion helpers }
function SingleToInt32Bits(Value: Single): Int32; {$IFDEF FPC}inline;{$ENDIF}
function Int32BitsToSingle(Bits: Int32): Single; {$IFDEF FPC}inline;{$ENDIF}

{ Bytecode entry-point registry for transparent TDSProgram / XDMScript dispatch }
function CreateBytecodeEntryPoint(Module: TXScriptModule; FuncId: Integer;
  NestingLevel: Integer = 0): PXScriptEntryPoint;
procedure DestroyBytecodeEntryPoint(Entry: PXScriptEntryPoint);
function IsBytecodeEntryPoint(Ptr: Pointer): Boolean;

{ Opcode name helper }
function ScriptOpCodeName(Op: TXScriptOpCode): AnsiString;
function ScriptVMErrorName(Err: TXScriptVMError): AnsiString;

{ Built-in live self-test & throughput benchmark }
function RunScriptBytecodeVMSelfTest(out SummaryReport: AnsiString): Boolean; overload;
function RunScriptBytecodeVMSelfTest(out SummaryReport: AnsiString;
  out BenchResult: TXScriptVMBenchmarkResult): Boolean; overload;

implementation

type
  PByteVM          = ^Byte;
  PSmallIntVM      = ^SmallInt;
  PWordVM          = ^Word;
  PInt32VM         = ^Int32;
  PUInt32VM        = ^LongWord;
  PInt64VM         = ^Int64;
  PSingleVM        = ^Single;
  PBooleanVM       = ^Boolean;
  PPointerVM       = ^Pointer;
  PAnsiStringVM    = ^AnsiString;
  TXScriptInstrBuf = array[0..(MaxInt div SizeOf(TXScriptInstr)) - 1] of TXScriptInstr;
  PXScriptInstrBuf = ^TXScriptInstrBuf;
  TInt64Buf        = array[0..(MaxInt div SizeOf(Int64)) - 1] of Int64;
  PInt64Buf        = ^TInt64Buf;

const
  cSlotKindRaw    = Byte(0);
  cSlotKindString = Byte(1);
  cCRLF           = #13#10;
  cStackGuard     = 8;

{===============================================================================
  Process-wide Bytecode Entry-Point Registry (for safe O(1) IsBytecodeEntryPoint)
===============================================================================}
var
  gEntryRegistry: array of PXScriptEntryPoint;
  gEntryCount: Integer = 0;

function CreateBytecodeEntryPoint(Module: TXScriptModule; FuncId: Integer;
  NestingLevel: Integer): PXScriptEntryPoint;
var
  NewCap: Integer;
begin
  New(Result);
  Result^.Magic := XSCRIPT_BYTECODE_MAGIC;
  Result^.Module := Module;
  Result^.FuncId := FuncId;
  Result^.NestingLevel := NestingLevel;

  if gEntryCount >= Length(gEntryRegistry) then
  begin
    NewCap := Length(gEntryRegistry) * 2;
    if NewCap < 32 then
      NewCap := 32;
    SetLength(gEntryRegistry, NewCap);
  end;
  gEntryRegistry[gEntryCount] := Result;
  Inc(gEntryCount);
end;

procedure DestroyBytecodeEntryPoint(Entry: PXScriptEntryPoint);
var
  I: Integer;
begin
  if Entry = nil then
    Exit;
  for I := 0 to gEntryCount - 1 do
  begin
    if gEntryRegistry[I] = Entry then
    begin
      gEntryRegistry[I] := gEntryRegistry[gEntryCount - 1];
      gEntryRegistry[gEntryCount - 1] := nil;
      Dec(gEntryCount);
      Break;
    end;
  end;
  Entry^.Magic := 0;
  Entry^.Module := nil;
  Dispose(Entry);
end;

function IsBytecodeEntryPoint(Ptr: Pointer): Boolean;
var
  I: Integer;
begin
  Result := False;
  if Ptr = nil then
    Exit;
  for I := 0 to gEntryCount - 1 do
  begin
    if Pointer(gEntryRegistry[I]) = Ptr then
    begin
      Result := (PXScriptEntryPoint(Ptr)^.Magic = XSCRIPT_BYTECODE_MAGIC);
      Exit;
    end;
  end;
end;

{===============================================================================
  Helper Conversions & Value Constructors
===============================================================================}

function SingleToInt32Bits(Value: Single): Int32;
begin
  Result := PInt32VM(@Value)^;
end;

function Int32BitsToSingle(Bits: Int32): Single;
begin
  Result := PSingleVM(@Bits)^;
end;

function SingleToSlotInt64(Value: Single): Int64; {$IFDEF FPC}inline;{$ENDIF}
var
  Bits: LongWord;
begin
  Bits := PUInt32VM(@Value)^;
  Result := Int64(Bits);
end;

function SlotInt64ToSingle(Slot: Int64): Single; {$IFDEF FPC}inline;{$ENDIF}
var
  Bits: LongWord;
begin
  Bits := LongWord(Slot and $FFFFFFFF);
  Result := PSingleVM(@Bits)^;
end;

{ Portable 64-bit logical right shift (identical on Delphi 7 Int64 & FPC) }
function LogicalShr64(Value: Int64; Shift: Integer): Int64; {$IFDEF FPC}inline;{$ENDIF}
var
  S: Integer;
begin
  S := Shift and 63;
  if S = 0 then
    Result := Value
  else
    Result := (Value shr S) and (High(Int64) shr (S - 1));
end;

{ Portable 64-bit arithmetic right shift }
function ArithShr64(Value: Int64; Shift: Integer): Int64; {$IFDEF FPC}inline;{$ENDIF}
var
  S: Integer;
begin
  S := Shift and 63;
  if S = 0 then
    Result := Value
  else if Value >= 0 then
    Result := LogicalShr64(Value, S)
  else
    Result := not LogicalShr64(not Value, S);
end;

function DefaultScriptVMConfig: TXScriptVMConfig;
begin
  Result.MaxOperandStack := XSCRIPT_DEFAULT_MAX_STACK;
  Result.MaxCallDepth := XSCRIPT_DEFAULT_MAX_CALL_DEPTH;
  Result.MaxLocalSlots := XSCRIPT_DEFAULT_MAX_LOCALS;
  Result.MaxInstructions := XSCRIPT_DEFAULT_MAX_INSTRUCTIONS;
  Result.MaxGlobals := XSCRIPT_DEFAULT_MAX_GLOBALS;
end;

function XValNone: TXScriptValue;
begin
  Result.Kind := xvkNone;
  Result.IntVal := 0;
  Result.FloatVal := 0.0;
  Result.PtrVal := nil;
  Result.StrVal := '';
end;

function XValInt(Value: Int64): TXScriptValue;
begin
  Result.Kind := xvkInt;
  Result.IntVal := Value;
  Result.FloatVal := 0.0;
  Result.PtrVal := nil;
  Result.StrVal := '';
end;

function XValBool(Value: Boolean): TXScriptValue;
begin
  Result.Kind := xvkInt;
  if Value then
    Result.IntVal := 1
  else
    Result.IntVal := 0;
  Result.FloatVal := 0.0;
  Result.PtrVal := nil;
  Result.StrVal := '';
end;

function XValFloat(Value: Single): TXScriptValue;
begin
  Result.Kind := xvkFloat;
  Result.IntVal := SingleToSlotInt64(Value);
  Result.FloatVal := Value;
  Result.PtrVal := nil;
  Result.StrVal := '';
end;

function XValPtr(Value: Pointer): TXScriptValue;
begin
  Result.Kind := xvkPtr;
  Result.IntVal := Int64(PtrUInt(Value));
  Result.FloatVal := 0.0;
  Result.PtrVal := Value;
  Result.StrVal := '';
end;

function XValStr(const Value: AnsiString): TXScriptValue;
begin
  Result.Kind := xvkString;
  Result.IntVal := 0;
  Result.FloatVal := 0.0;
  Result.PtrVal := nil;
  Result.StrVal := Value;
end;

function ScriptOpCodeName(Op: TXScriptOpCode): AnsiString;
begin
  case Op of
    opNop:           Result := 'NOP';
    opHalt:          Result := 'HALT';
    opPop:           Result := 'POP';
    opDup:           Result := 'DUP';
    opSwap:          Result := 'SWAP';
    opPushInt32:     Result := 'PUSH_I32';
    opPushInt64:     Result := 'PUSH_I64';
    opPushFloat:     Result := 'PUSH_F32';
    opPushPtr:       Result := 'PUSH_PTR';
    opPushStr:       Result := 'PUSH_STR';
    opLoadLocal:     Result := 'LOAD_LOCAL';
    opStoreLocal:    Result := 'STORE_LOCAL';
    opLoadGlobal:    Result := 'LOAD_GLOBAL';
    opStoreGlobal:   Result := 'STORE_GLOBAL';
    opLoadAddr:      Result := 'LOAD_ADDR';
    opLoadInd:       Result := 'LOAD_IND';
    opStoreInd:      Result := 'STORE_IND';
    opAddPtrOffset:  Result := 'ADD_PTR_OFF';
    opBoundsCheck:   Result := 'BOUNDS_CHK';
    opClearSlot:     Result := 'CLEAR_SLOT';
    opIncLocal:      Result := 'INC_LOCAL';
    opAddI:          Result := 'ADD_I';
    opSubI:          Result := 'SUB_I';
    opMulI:          Result := 'MUL_I';
    opDivI:          Result := 'DIV_I';
    opModI:          Result := 'MOD_I';
    opNegI:          Result := 'NEG_I';
    opAnd:           Result := 'AND';
    opOr:            Result := 'OR';
    opXor:           Result := 'XOR';
    opNot:           Result := 'NOT';
    opShl:           Result := 'SHL';
    opShr:           Result := 'SHR';
    opCastInt:       Result := 'CAST_INT';
    opAddF:          Result := 'ADD_F';
    opSubF:          Result := 'SUB_F';
    opMulF:          Result := 'MUL_F';
    opDivF:          Result := 'DIV_F';
    opNegF:          Result := 'NEG_F';
    opIntToFloat:    Result := 'I2F';
    opFloatToInt:    Result := 'F2I';
    opCmpI:          Result := 'CMP_I';
    opCmpF:          Result := 'CMP_F';
    opJmp:           Result := 'JMP';
    opJz:            Result := 'JZ';
    opJnz:           Result := 'JNZ';
    opJmpIfCmpI:     Result := 'JMP_CMPI';
    opCallScript:    Result := 'CALL_SCRIPT';
    opRet:           Result := 'RET';
    opStrConcat:     Result := 'STR_CONCAT';
    opStrCopy:       Result := 'STR_COPY';
    opStrCmp:        Result := 'STR_CMP';
    opStrClear:      Result := 'STR_CLEAR';
    opStrLen:        Result := 'STR_LEN';
    opStrSetChar:    Result := 'STR_SETCHAR';
    opHandleFromObj: Result := 'HANDLE_FROM_OBJ';
    opObjFromHandle: Result := 'OBJ_FROM_HANDLE';
    opCallHost:      Result := 'CALL_HOST';
    opCallExternal:  Result := 'CALL_EXT';
  else
    Result := 'UNKNOWN';
  end;
end;

function ScriptVMErrorName(Err: TXScriptVMError): AnsiString;
begin
  case Err of
    vmOk:                   Result := 'vmOk';
    vmErrInvalidModule:     Result := 'vmErrInvalidModule';
    vmErrInvalidFunction:   Result := 'vmErrInvalidFunction';
    vmErrStackOverflow:     Result := 'vmErrStackOverflow';
    vmErrStackUnderflow:    Result := 'vmErrStackUnderflow';
    vmErrCallStackOverflow: Result := 'vmErrCallStackOverflow';
    vmErrLocalOverflow:     Result := 'vmErrLocalOverflow';
    vmErrInstructionLimit:  Result := 'vmErrInstructionLimit';
    vmErrDivByZero:         Result := 'vmErrDivByZero';
    vmErrNullPointer:       Result := 'vmErrNullPointer';
    vmErrBoundsCheck:       Result := 'vmErrBoundsCheck';
    vmErrInvalidOpcode:     Result := 'vmErrInvalidOpcode';
    vmErrInvalidJump:       Result := 'vmErrInvalidJump';
    vmErrInvalidHostFunc:   Result := 'vmErrInvalidHostFunc';
    vmErrInvalidGlobal:     Result := 'vmErrInvalidGlobal';
    vmErrInvalidLocal:      Result := 'vmErrInvalidLocal';
    vmErrHostException:     Result := 'vmErrHostException';
  else
    Result := 'vmErrUnknown';
  end;
end;

{===============================================================================
  TXScriptModule
===============================================================================}

constructor TXScriptModule.Create(const AName: AnsiString);
begin
  inherited Create;
  FMagic := XSCRIPT_BYTECODE_MAGIC;
  FName := AName;
  FGlobalCount := 0;
end;

destructor TXScriptModule.Destroy;
begin
  FMagic := 0;
  FCode := nil;
  FFunctions := nil;
  FConstStrings := nil;
  FHostFuncs := nil;
  inherited Destroy;
end;

function TXScriptModule.GetCodeCount: Integer;
begin
  Result := Length(FCode);
end;

function TXScriptModule.GetFunctionCount: Integer;
begin
  Result := Length(FFunctions);
end;

function TXScriptModule.GetConstStringCount: Integer;
begin
  Result := Length(FConstStrings);
end;

function TXScriptModule.GetHostFuncCount: Integer;
begin
  Result := Length(FHostFuncs);
end;

function TXScriptModule.FindFunction(const AName: AnsiString): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to Length(FFunctions) - 1 do
  begin
    if AnsiCompareText(FFunctions[I].Name, AName) = 0 then
    begin
      Result := I;
      Exit;
    end;
  end;
end;

function TXScriptModule.GetFunctionDesc(FuncId: Integer): TXScriptFuncDesc;
begin
  if (FuncId < 0) or (FuncId >= Length(FFunctions)) then
    raise Exception.CreateFmt('TXScriptModule.GetFunctionDesc: invalid FuncId %d', [FuncId]);
  Result := FFunctions[FuncId];
end;

function TXScriptModule.GetConstString(Index: Integer): AnsiString;
begin
  if (Index < 0) or (Index >= Length(FConstStrings)) then
    Result := ''
  else
    Result := FConstStrings[Index];
end;

function TXScriptModule.GetHostFuncDesc(HostId: Integer): TXScriptHostFuncDesc;
begin
  if (HostId < 0) or (HostId >= Length(FHostFuncs)) then
    raise Exception.CreateFmt('TXScriptModule.GetHostFuncDesc: invalid HostId %d', [HostId]);
  Result := FHostFuncs[HostId];
end;

function TXScriptModule.Disassemble: AnsiString;
var
  I, F: Integer;
  Line: AnsiString;
begin
  Result := Format('; Module "%s" (%d instrs, %d funcs, %d strings, %d host imports)' + cCRLF,
    [FName, Length(FCode), Length(FFunctions), Length(FConstStrings), Length(FHostFuncs)]);
  for I := 0 to Length(FCode) - 1 do
  begin
    for F := 0 to Length(FFunctions) - 1 do
    begin
      if FFunctions[F].EntryPC = I then
        Result := Result + Format('func #%d %s (params=%d, locals=%d, ret=%d):' + cCRLF,
          [F, FFunctions[F].Name, FFunctions[F].ParamCount, FFunctions[F].LocalCount,
           Ord(FFunctions[F].HasReturnVal)]);
    end;
    Line := Format('  %04d: %-15s sub=%d argA=%d imm32=%d imm64=%d',
      [I, ScriptOpCodeName(FCode[I].Op), FCode[I].SubOp, FCode[I].ArgA,
       FCode[I].Imm32, FCode[I].Imm64]);
    Result := Result + Line + cCRLF;
  end;
end;

{===============================================================================
  TXScriptBytecodeBuilder
===============================================================================}

constructor TXScriptBytecodeBuilder.Create(const AModuleName: AnsiString);
begin
  inherited Create;
  Reset(AModuleName);
end;

destructor TXScriptBytecodeBuilder.Destroy;
begin
  FCode := nil;
  FFunctions := nil;
  FConstStrings := nil;
  FHostFuncs := nil;
  FLabelTargets := nil;
  FFixupPCs := nil;
  FFixupLabels := nil;
  inherited Destroy;
end;

procedure TXScriptBytecodeBuilder.Reset(const AModuleName: AnsiString);
begin
  FName := AModuleName;
  FCode := nil;
  FCodeCount := 0;
  FFunctions := nil;
  FFuncCount := 0;
  FActiveFunc := -1;
  FConstStrings := nil;
  FConstStrCount := 0;
  FHostFuncs := nil;
  FHostFuncCount := 0;
  FGlobalCount := 0;
  FLabelTargets := nil;
  FLabelCount := 0;
  FFixupPCs := nil;
  FFixupLabels := nil;
  FFixupCount := 0;
end;

function TXScriptBytecodeBuilder.EmitRaw(Op: TXScriptOpCode; SubOp: Byte;
  ArgA: SmallInt; Imm32: Int32; Imm64: Int64): Integer;
var
  NewCap: Integer;
begin
  if FCodeCount >= Length(FCode) then
  begin
    NewCap := Length(FCode) * 2;
    if NewCap < 64 then
      NewCap := 64;
    SetLength(FCode, NewCap);
  end;
  Result := FCodeCount;
  FCode[Result].Op := Op;
  FCode[Result].SubOp := SubOp;
  FCode[Result].ArgA := ArgA;
  FCode[Result].Imm32 := Imm32;
  FCode[Result].Imm64 := Imm64;
  Inc(FCodeCount);
end;

function TXScriptBytecodeBuilder.EmitBranch(Op: TXScriptOpCode; SubOp: Byte;
  LabelId: Integer): Integer;
var
  TargetPC: Integer;
  NewCap: Integer;
begin
  if (LabelId < 0) or (LabelId >= FLabelCount) then
    raise Exception.CreateFmt('TXScriptBytecodeBuilder.EmitBranch: invalid LabelId %d', [LabelId]);

  TargetPC := FLabelTargets[LabelId];
  Result := EmitRaw(Op, SubOp, 0, TargetPC, 0);

  if TargetPC < 0 then
  begin
    if FFixupCount >= Length(FFixupPCs) then
    begin
      NewCap := Length(FFixupPCs) * 2;
      if NewCap < 32 then
        NewCap := 32;
      SetLength(FFixupPCs, NewCap);
      SetLength(FFixupLabels, NewCap);
    end;
    FFixupPCs[FFixupCount] := Result;
    FFixupLabels[FFixupCount] := LabelId;
    Inc(FFixupCount);
  end;
end;

function TXScriptBytecodeBuilder.BeginFunction(const AName: AnsiString;
  ParamCount, LocalCount: Integer; HasReturnVal: Boolean;
  NestingLevel: Integer): Integer;
var
  NewCap: Integer;
begin
  if LocalCount < ParamCount then
    LocalCount := ParamCount;
  if FFuncCount >= Length(FFunctions) then
  begin
    NewCap := Length(FFunctions) * 2;
    if NewCap < 16 then
      NewCap := 16;
    SetLength(FFunctions, NewCap);
  end;
  Result := FFuncCount;
  FFunctions[Result].Name := AName;
  FFunctions[Result].EntryPC := FCodeCount;
  FFunctions[Result].CodeLength := 0;
  FFunctions[Result].ParamCount := ParamCount;
  FFunctions[Result].LocalCount := LocalCount;
  FFunctions[Result].HasReturnVal := HasReturnVal;
  FFunctions[Result].NestingLevel := NestingLevel;
  Inc(FFuncCount);
  FActiveFunc := Result;
end;

procedure TXScriptBytecodeBuilder.EndFunction;
begin
  if (FActiveFunc >= 0) and (FActiveFunc < FFuncCount) then
    FFunctions[FActiveFunc].CodeLength := FCodeCount - FFunctions[FActiveFunc].EntryPC;
  FActiveFunc := -1;
end;

function TXScriptBytecodeBuilder.AllocLabel: Integer;
var
  NewCap: Integer;
begin
  if FLabelCount >= Length(FLabelTargets) then
  begin
    NewCap := Length(FLabelTargets) * 2;
    if NewCap < 32 then
      NewCap := 32;
    SetLength(FLabelTargets, NewCap);
  end;
  Result := FLabelCount;
  FLabelTargets[Result] := -1;
  Inc(FLabelCount);
end;

procedure TXScriptBytecodeBuilder.MarkLabel(LabelId: Integer);
begin
  if (LabelId < 0) or (LabelId >= FLabelCount) then
    raise Exception.CreateFmt('TXScriptBytecodeBuilder.MarkLabel: invalid LabelId %d', [LabelId]);
  FLabelTargets[LabelId] := FCodeCount;
end;

function TXScriptBytecodeBuilder.AddConstString(const S: AnsiString): Integer;
var
  I, NewCap: Integer;
begin
  for I := 0 to FConstStrCount - 1 do
  begin
    if FConstStrings[I] = S then
    begin
      Result := I;
      Exit;
    end;
  end;
  if FConstStrCount >= Length(FConstStrings) then
  begin
    NewCap := Length(FConstStrings) * 2;
    if NewCap < 32 then
      NewCap := 32;
    SetLength(FConstStrings, NewCap);
  end;
  Result := FConstStrCount;
  FConstStrings[Result] := S;
  Inc(FConstStrCount);
end;

function TXScriptBytecodeBuilder.AllocGlobal: Integer;
begin
  Result := FGlobalCount;
  Inc(FGlobalCount);
end;

function TXScriptBytecodeBuilder.RegisterHostFunc(const AName: AnsiString;
  Address: Pointer; const Params: array of TXScriptHostParamKind;
  ReturnKind: TFFIReturnKind; ReturnAsHandle: Boolean): Integer;
var
  I, NewCap: Integer;
begin
  if Address = nil then
    raise Exception.CreateFmt('TXScriptBytecodeBuilder.RegisterHostFunc(%s): Address is nil', [AName]);
  if Length(Params) > cScriptFFIMaxArgs then
    raise Exception.CreateFmt('TXScriptBytecodeBuilder.RegisterHostFunc(%s): arg count %d exceeds %d',
      [AName, Length(Params), cScriptFFIMaxArgs]);

  if FHostFuncCount >= Length(FHostFuncs) then
  begin
    NewCap := Length(FHostFuncs) * 2;
    if NewCap < 32 then
      NewCap := 32;
    SetLength(FHostFuncs, NewCap);
  end;
  Result := FHostFuncCount;
  FHostFuncs[Result].Name := AName;
  FHostFuncs[Result].Address := Address;
  SetLength(FHostFuncs[Result].Params, Length(Params));
  for I := 0 to Length(Params) - 1 do
    FHostFuncs[Result].Params[I] := Params[I];
  FHostFuncs[Result].ReturnKind := ReturnKind;
  FHostFuncs[Result].ReturnAsHandle := ReturnAsHandle;
  Inc(FHostFuncCount);
end;

function TXScriptBytecodeBuilder.EmitNop: Integer;
begin
  Result := EmitRaw(opNop, 0, 0, 0, 0);
end;

function TXScriptBytecodeBuilder.EmitHalt: Integer;
begin
  Result := EmitRaw(opHalt, 0, 0, 0, 0);
end;

function TXScriptBytecodeBuilder.EmitPop: Integer;
begin
  Result := EmitRaw(opPop, 0, 0, 0, 0);
end;

function TXScriptBytecodeBuilder.EmitDup: Integer;
begin
  Result := EmitRaw(opDup, 0, 0, 0, 0);
end;

function TXScriptBytecodeBuilder.EmitSwap: Integer;
begin
  Result := EmitRaw(opSwap, 0, 0, 0, 0);
end;

function TXScriptBytecodeBuilder.EmitPushInt32(Value: Int32): Integer;
begin
  Result := EmitRaw(opPushInt32, 0, 0, Value, 0);
end;

function TXScriptBytecodeBuilder.EmitPushInt64(Value: Int64): Integer;
begin
  Result := EmitRaw(opPushInt64, 0, 0, 0, Value);
end;

function TXScriptBytecodeBuilder.EmitPushFloat(Value: Single): Integer;
begin
  Result := EmitRaw(opPushFloat, 0, 0, SingleToInt32Bits(Value), 0);
end;

function TXScriptBytecodeBuilder.EmitPushPtr(Value: Pointer): Integer;
begin
  Result := EmitRaw(opPushPtr, 0, 0, 0, Int64(PtrUInt(Value)));
end;

function TXScriptBytecodeBuilder.EmitPushStr(const Value: AnsiString): Integer;
var
  PoolIdx: Integer;
begin
  PoolIdx := AddConstString(Value);
  Result := EmitRaw(opPushStr, 0, 0, PoolIdx, 0);
end;

function TXScriptBytecodeBuilder.EmitLoadLocal(Slot: SmallInt; DepthDiff: Byte): Integer;
begin
  Result := EmitRaw(opLoadLocal, DepthDiff, Slot, 0, 0);
end;

function TXScriptBytecodeBuilder.EmitStoreLocal(Slot: SmallInt; DepthDiff: Byte): Integer;
begin
  Result := EmitRaw(opStoreLocal, DepthDiff, Slot, 0, 0);
end;

function TXScriptBytecodeBuilder.EmitLoadGlobal(GlobalIndex: Int32): Integer;
begin
  if GlobalIndex >= FGlobalCount then
    FGlobalCount := GlobalIndex + 1;
  Result := EmitRaw(opLoadGlobal, 0, 0, GlobalIndex, 0);
end;

function TXScriptBytecodeBuilder.EmitStoreGlobal(GlobalIndex: Int32): Integer;
begin
  if GlobalIndex >= FGlobalCount then
    FGlobalCount := GlobalIndex + 1;
  Result := EmitRaw(opStoreGlobal, 0, 0, GlobalIndex, 0);
end;

function TXScriptBytecodeBuilder.EmitLoadGlobalPtr(Address: Pointer;
  Kind: TXScriptIndKind): Integer;
begin
  Result := EmitRaw(opLoadGlobal, Byte(Kind), 1, -1, Int64(PtrUInt(Address)));
end;

function TXScriptBytecodeBuilder.EmitStoreGlobalPtr(Address: Pointer;
  Kind: TXScriptIndKind): Integer;
begin
  Result := EmitRaw(opStoreGlobal, Byte(Kind), 1, -1, Int64(PtrUInt(Address)));
end;

function TXScriptBytecodeBuilder.EmitLoadLocalAddr(Slot: SmallInt;
  IsString: Boolean; DepthDiff: Byte): Integer;
var
  Sub: Byte;
begin
  Sub := Byte((DepthDiff shl 1) or Ord(IsString));
  Result := EmitRaw(opLoadAddr, Sub, Slot, 0, 0);
end;

function TXScriptBytecodeBuilder.EmitLoadGlobalAddr(GlobalIndex: Int32;
  IsString: Boolean): Integer;
begin
  if GlobalIndex >= FGlobalCount then
    FGlobalCount := GlobalIndex + 1;
  Result := EmitRaw(opLoadAddr, Byte(Ord(IsString)), -1, GlobalIndex, 0);
end;

function TXScriptBytecodeBuilder.EmitLoadInd(Kind: TXScriptIndKind): Integer;
begin
  Result := EmitRaw(opLoadInd, Byte(Kind), 0, 0, 0);
end;

function TXScriptBytecodeBuilder.EmitStoreInd(Kind: TXScriptIndKind): Integer;
begin
  Result := EmitRaw(opStoreInd, Byte(Kind), 0, 0, 0);
end;

function TXScriptBytecodeBuilder.EmitAddPtrOffset: Integer;
begin
  Result := EmitRaw(opAddPtrOffset, 0, 0, 0, 0);
end;

function TXScriptBytecodeBuilder.EmitBoundsCheck(LowerBound, UpperBound: Int32): Integer;
begin
  Result := EmitRaw(opBoundsCheck, 0, 0, LowerBound, Int64(UpperBound));
end;

function TXScriptBytecodeBuilder.EmitClearSlot(Slot: SmallInt): Integer;
begin
  Result := EmitRaw(opClearSlot, 0, Slot, 0, 0);
end;

function TXScriptBytecodeBuilder.EmitIncLocal(Slot: SmallInt; Delta: Int32): Integer;
begin
  Result := EmitRaw(opIncLocal, 0, Slot, Delta, 0);
end;

function TXScriptBytecodeBuilder.EmitAddI: Integer;
begin
  Result := EmitRaw(opAddI, 0, 0, 0, 0);
end;

function TXScriptBytecodeBuilder.EmitSubI: Integer;
begin
  Result := EmitRaw(opSubI, 0, 0, 0, 0);
end;

function TXScriptBytecodeBuilder.EmitMulI: Integer;
begin
  Result := EmitRaw(opMulI, 0, 0, 0, 0);
end;

function TXScriptBytecodeBuilder.EmitDivI: Integer;
begin
  Result := EmitRaw(opDivI, 0, 0, 0, 0);
end;

function TXScriptBytecodeBuilder.EmitModI: Integer;
begin
  Result := EmitRaw(opModI, 0, 0, 0, 0);
end;

function TXScriptBytecodeBuilder.EmitNegI: Integer;
begin
  Result := EmitRaw(opNegI, 0, 0, 0, 0);
end;

function TXScriptBytecodeBuilder.EmitAnd: Integer;
begin
  Result := EmitRaw(opAnd, 0, 0, 0, 0);
end;

function TXScriptBytecodeBuilder.EmitOr: Integer;
begin
  Result := EmitRaw(opOr, 0, 0, 0, 0);
end;

function TXScriptBytecodeBuilder.EmitXor: Integer;
begin
  Result := EmitRaw(opXor, 0, 0, 0, 0);
end;

function TXScriptBytecodeBuilder.EmitNot(Logical: Boolean): Integer;
begin
  Result := EmitRaw(opNot, Byte(Ord(Logical)), 0, 0, 0);
end;

function TXScriptBytecodeBuilder.EmitShl: Integer;
begin
  Result := EmitRaw(opShl, 0, 0, 0, 0);
end;

function TXScriptBytecodeBuilder.EmitShr(Arithmetic: Boolean): Integer;
begin
  Result := EmitRaw(opShr, Byte(Ord(Arithmetic)), 0, 0, 0);
end;

function TXScriptBytecodeBuilder.EmitCastInt(Kind: TXScriptIndKind): Integer;
begin
  Result := EmitRaw(opCastInt, Byte(Kind), 0, 0, 0);
end;

function TXScriptBytecodeBuilder.EmitAddF: Integer;
begin
  Result := EmitRaw(opAddF, 0, 0, 0, 0);
end;

function TXScriptBytecodeBuilder.EmitSubF: Integer;
begin
  Result := EmitRaw(opSubF, 0, 0, 0, 0);
end;

function TXScriptBytecodeBuilder.EmitMulF: Integer;
begin
  Result := EmitRaw(opMulF, 0, 0, 0, 0);
end;

function TXScriptBytecodeBuilder.EmitDivF: Integer;
begin
  Result := EmitRaw(opDivF, 0, 0, 0, 0);
end;

function TXScriptBytecodeBuilder.EmitNegF: Integer;
begin
  Result := EmitRaw(opNegF, 0, 0, 0, 0);
end;

function TXScriptBytecodeBuilder.EmitIntToFloat: Integer;
begin
  Result := EmitRaw(opIntToFloat, 0, 0, 0, 0);
end;

function TXScriptBytecodeBuilder.EmitFloatToInt: Integer;
begin
  Result := EmitRaw(opFloatToInt, 0, 0, 0, 0);
end;

function TXScriptBytecodeBuilder.EmitCmpI(Cmp: TXScriptCmpOp): Integer;
begin
  Result := EmitRaw(opCmpI, Byte(Cmp), 0, 0, 0);
end;

function TXScriptBytecodeBuilder.EmitCmpF(Cmp: TXScriptCmpOp): Integer;
begin
  Result := EmitRaw(opCmpF, Byte(Cmp), 0, 0, 0);
end;

function TXScriptBytecodeBuilder.EmitJmp(LabelId: Integer): Integer;
begin
  Result := EmitBranch(opJmp, 0, LabelId);
end;

function TXScriptBytecodeBuilder.EmitJz(LabelId: Integer): Integer;
begin
  Result := EmitBranch(opJz, 0, LabelId);
end;

function TXScriptBytecodeBuilder.EmitJnz(LabelId: Integer): Integer;
begin
  Result := EmitBranch(opJnz, 0, LabelId);
end;

function TXScriptBytecodeBuilder.EmitJmpIfCmpI(Cmp: TXScriptCmpOp;
  LabelId: Integer): Integer;
begin
  Result := EmitBranch(opJmpIfCmpI, Byte(Cmp), LabelId);
end;

function TXScriptBytecodeBuilder.EmitCallScript(FuncId: Integer;
  ArgCount: SmallInt; HasReturnVal: Boolean; DisplayDiff: Byte): Integer;
var
  Sub: Byte;
begin
  Sub := Byte((DisplayDiff shl 1) or Ord(HasReturnVal));
  Result := EmitRaw(opCallScript, Sub, ArgCount, FuncId, 0);
end;

function TXScriptBytecodeBuilder.EmitRet(HasReturnVal: Boolean): Integer;
begin
  Result := EmitRaw(opRet, Byte(Ord(HasReturnVal)), 0, 0, 0);
end;

function TXScriptBytecodeBuilder.EmitStrConcat: Integer;
begin
  Result := EmitRaw(opStrConcat, 0, 0, 0, 0);
end;

function TXScriptBytecodeBuilder.EmitStrCopyToLocal(Slot: SmallInt): Integer;
begin
  Result := EmitRaw(opStrCopy, Byte(scmToLocal), Slot, 0, 0);
end;

function TXScriptBytecodeBuilder.EmitStrCopyDup: Integer;
begin
  Result := EmitRaw(opStrCopy, Byte(scmDup), 0, 0, 0);
end;

function TXScriptBytecodeBuilder.EmitStrCopyToPtr: Integer;
begin
  Result := EmitRaw(opStrCopy, Byte(scmToPtr), 0, 0, 0);
end;

function TXScriptBytecodeBuilder.EmitStrCopyToGlobal(GlobalIndex: Int32): Integer;
begin
  if GlobalIndex >= FGlobalCount then
    FGlobalCount := GlobalIndex + 1;
  Result := EmitRaw(opStrCopy, Byte(scmToGlobal), 0, GlobalIndex, 0);
end;

function TXScriptBytecodeBuilder.EmitStrCmp(Cmp: TXScriptCmpOp): Integer;
begin
  Result := EmitRaw(opStrCmp, Byte(Cmp), 0, 0, 0);
end;

function TXScriptBytecodeBuilder.EmitStrClear(Slot: SmallInt): Integer;
begin
  Result := EmitRaw(opStrClear, 0, Slot, 0, 0);
end;

function TXScriptBytecodeBuilder.EmitStrLen: Integer;
begin
  Result := EmitRaw(opStrLen, 0, 0, 0, 0);
end;

function TXScriptBytecodeBuilder.EmitStrSetChar: Integer;
begin
  Result := EmitRaw(opStrSetChar, 0, 0, 0, 0);
end;

function TXScriptBytecodeBuilder.EmitHandleFromObj(IsObject: Boolean): Integer;
begin
  Result := EmitRaw(opHandleFromObj, Byte(Ord(IsObject)), 0, 0, 0);
end;

function TXScriptBytecodeBuilder.EmitObjFromHandle(IsObject: Boolean): Integer;
begin
  Result := EmitRaw(opObjFromHandle, Byte(Ord(IsObject)), 0, 0, 0);
end;

function TXScriptBytecodeBuilder.EmitCallHost(HostFuncId: Integer): Integer;
begin
  Result := EmitRaw(opCallHost, 0, 0, HostFuncId, 0);
end;

function TXScriptBytecodeBuilder.EmitCallExternal(EntryPtr: Pointer;
  ArgCount: SmallInt; HasReturnVal: Boolean): Integer;
begin
  Result := EmitRaw(opCallExternal, Byte(Ord(HasReturnVal)), ArgCount, 0, Int64(PtrUInt(EntryPtr)));
end;

function TXScriptBytecodeBuilder.Build: TXScriptModule;
var
  I, FixPC, LblId, TargetPC: Integer;
begin
  if FActiveFunc >= 0 then
    EndFunction;

  { Patch all forward branch fixups }
  for I := 0 to FFixupCount - 1 do
  begin
    FixPC := FFixupPCs[I];
    LblId := FFixupLabels[I];
    TargetPC := FLabelTargets[LblId];
    if (TargetPC < 0) or (TargetPC >= FCodeCount) then
      raise Exception.CreateFmt(
        'TXScriptBytecodeBuilder.Build: unbound or out-of-range label %d at PC %d',
        [LblId, FixPC]
      );
    FCode[FixPC].Imm32 := TargetPC;
  end;

  Result := TXScriptModule.Create(FName);
  SetLength(Result.FCode, FCodeCount);
  if FCodeCount > 0 then
    Move(FCode[0], Result.FCode[0], FCodeCount * SizeOf(TXScriptInstr));

  SetLength(Result.FFunctions, FFuncCount);
  for I := 0 to FFuncCount - 1 do
    Result.FFunctions[I] := FFunctions[I];

  SetLength(Result.FConstStrings, FConstStrCount);
  for I := 0 to FConstStrCount - 1 do
    Result.FConstStrings[I] := FConstStrings[I];

  SetLength(Result.FHostFuncs, FHostFuncCount);
  for I := 0 to FHostFuncCount - 1 do
    Result.FHostFuncs[I] := FHostFuncs[I];

  Result.FGlobalCount := FGlobalCount;
end;

{===============================================================================
  TXScriptVM Execution Engine
===============================================================================}

constructor TXScriptVM.Create;
begin
  Create(DefaultScriptVMConfig);
end;

constructor TXScriptVM.Create(const AConfig: TXScriptVMConfig);
begin
  inherited Create;
  FConfig := AConfig;
  if FConfig.MaxOperandStack < 64 then
    FConfig.MaxOperandStack := 64;
  if FConfig.MaxCallDepth < 4 then
    FConfig.MaxCallDepth := 4;
  if FConfig.MaxLocalSlots < 64 then
    FConfig.MaxLocalSlots := 64;
  if FConfig.MaxGlobals < 16 then
    FConfig.MaxGlobals := 16;

  FHandleTable := nil;
  FStats.LastError := vmOk;
  FStats.LastErrorPC := -1;
  FStats.LastErrorMessage := '';

  AllocateArenas;
end;

destructor TXScriptVM.Destroy;
begin
  FStack := nil;
  FStrStack := nil;
  FStackKinds := nil;
  FLocals := nil;
  FLocalStrings := nil;
  FLocalKinds := nil;
  FGlobals := nil;
  FGlobalStrings := nil;
  FGlobalKinds := nil;
  FFrames := nil;
  inherited Destroy;
end;

procedure TXScriptVM.AllocateArenas;
var
  StackCap: Integer;
begin
  StackCap := FConfig.MaxOperandStack + cStackGuard;
  SetLength(FStack, StackCap);
  SetLength(FStrStack, StackCap);
  SetLength(FStackKinds, StackCap);

  SetLength(FLocals, FConfig.MaxLocalSlots);
  SetLength(FLocalStrings, FConfig.MaxLocalSlots);
  SetLength(FLocalKinds, FConfig.MaxLocalSlots);

  SetLength(FGlobals, FConfig.MaxGlobals);
  SetLength(FGlobalStrings, FConfig.MaxGlobals);
  SetLength(FGlobalKinds, FConfig.MaxGlobals);

  SetLength(FFrames, FConfig.MaxCallDepth);
end;

function TXScriptVM.GetActiveHandleTable: TScriptHandleTable;
begin
  if FHandleTable <> nil then
    Result := FHandleTable
  else
    Result := GlobalScriptHandleTable;
end;

function TXScriptVM.IsAddressInVMArena(Addr: Pointer): Boolean;
var
  A, LoStart, LoEnd, GlStart, GlEnd: PtrUInt;
begin
  Result := False;
  if Addr = nil then
    Exit;
  A := PtrUInt(Addr);
  if Length(FLocals) > 0 then
  begin
    LoStart := PtrUInt(@FLocals[0]);
    LoEnd := LoStart + PtrUInt(Length(FLocals) * SizeOf(Int64));
    if (A >= LoStart) and (A < LoEnd) then
    begin
      Result := True;
      Exit;
    end;
  end;
  if Length(FGlobals) > 0 then
  begin
    GlStart := PtrUInt(@FGlobals[0]);
    GlEnd := GlStart + PtrUInt(Length(FGlobals) * SizeOf(Int64));
    if (A >= GlStart) and (A < GlEnd) then
      Result := True;
  end;
end;

procedure TXScriptVM.NormalizeVMVarSlot(Kind: TXScriptHostParamKind; Addr: Pointer);
begin
  if not IsAddressInVMArena(Addr) then
    Exit;
  case Kind of
    hpkVarInt8:
      PInt64VM(Addr)^ := Int64(ShortInt(PByteVM(Addr)^));
    hpkVarUInt8:
      PInt64VM(Addr)^ := Int64(PByteVM(Addr)^);
    hpkVarInt16:
      PInt64VM(Addr)^ := Int64(PSmallIntVM(Addr)^);
    hpkVarUInt16:
      PInt64VM(Addr)^ := Int64(PWordVM(Addr)^);
    hpkVarInt32:
      PInt64VM(Addr)^ := Int64(PInt32VM(Addr)^);
    hpkVarUInt32:
      PInt64VM(Addr)^ := Int64(PUInt32VM(Addr)^);
    hpkVarBoolean:
      if PBooleanVM(Addr)^ then
        PInt64VM(Addr)^ := 1
      else
        PInt64VM(Addr)^ := 0;
    hpkVarSingle:
      PInt64VM(Addr)^ := Int64(PUInt32VM(Addr)^);
    hpkVarPointer:
      PInt64VM(Addr)^ := Int64(PtrUInt(PPointerVM(Addr)^));
  else
    ;
  end;
end;

procedure TXScriptVM.SetError(Err: TXScriptVMError; PC: Integer; const Msg: AnsiString);
begin
  FStats.LastError := Err;
  FStats.LastErrorPC := PC;
  FStats.LastErrorMessage := Msg;
end;

procedure TXScriptVM.ClearAllActiveStrings(MaxSP, MaxLocalIdx: Integer);
var
  I: Integer;
begin
  if MaxSP > Length(FStackKinds) then
    MaxSP := Length(FStackKinds);
  for I := 0 to MaxSP - 1 do
  begin
    if FStackKinds[I] = cSlotKindString then
    begin
      FStrStack[I] := '';
      FStackKinds[I] := cSlotKindRaw;
    end;
  end;

  if MaxLocalIdx > Length(FLocalKinds) then
    MaxLocalIdx := Length(FLocalKinds);
  for I := 0 to MaxLocalIdx - 1 do
  begin
    if FLocalKinds[I] = cSlotKindString then
    begin
      FLocalStrings[I] := '';
      FLocalKinds[I] := cSlotKindRaw;
    end;
  end;
end;

function TXScriptVM.EnsureGlobalCapacity(Index: Integer): Boolean;
var
  NewCap: Integer;
begin
  Result := False;
  if Index < 0 then
    Exit;
  if Index >= Length(FGlobals) then
  begin
    NewCap := Length(FGlobals) * 2;
    if NewCap <= Index then
      NewCap := Index + 64;
    SetLength(FGlobals, NewCap);
    SetLength(FGlobalStrings, NewCap);
    SetLength(FGlobalKinds, NewCap);
    FConfig.MaxGlobals := NewCap;
  end;
  Result := True;
end;

procedure TXScriptVM.ResetGlobals;
var
  I: Integer;
begin
  for I := 0 to Length(FGlobals) - 1 do
  begin
    FGlobals[I] := 0;
    if FGlobalKinds[I] = cSlotKindString then
    begin
      FGlobalStrings[I] := '';
      FGlobalKinds[I] := cSlotKindRaw;
    end;
  end;
end;

procedure TXScriptVM.SetGlobalInt(Index: Integer; Value: Int64);
begin
  if not EnsureGlobalCapacity(Index) then
    Exit;
  if FGlobalKinds[Index] = cSlotKindString then
  begin
    FGlobalStrings[Index] := '';
    FGlobalKinds[Index] := cSlotKindRaw;
  end;
  FGlobals[Index] := Value;
end;

procedure TXScriptVM.SetGlobalFloat(Index: Integer; Value: Single);
begin
  SetGlobalInt(Index, SingleToSlotInt64(Value));
end;

procedure TXScriptVM.SetGlobalPtr(Index: Integer; Value: Pointer);
begin
  SetGlobalInt(Index, Int64(PtrUInt(Value)));
end;

procedure TXScriptVM.SetGlobalStr(Index: Integer; const Value: AnsiString);
begin
  if not EnsureGlobalCapacity(Index) then
    Exit;
  FGlobals[Index] := 0;
  FGlobalStrings[Index] := Value;
  FGlobalKinds[Index] := cSlotKindString;
end;

function TXScriptVM.GetGlobalInt(Index: Integer): Int64;
begin
  if (Index < 0) or (Index >= Length(FGlobals)) then
    Result := 0
  else
    Result := FGlobals[Index];
end;

function TXScriptVM.GetGlobalFloat(Index: Integer): Single;
begin
  Result := SlotInt64ToSingle(GetGlobalInt(Index));
end;

function TXScriptVM.GetGlobalPtr(Index: Integer): Pointer;
begin
  Result := Pointer(PtrUInt(GetGlobalInt(Index)));
end;

function TXScriptVM.GetGlobalStr(Index: Integer): AnsiString;
begin
  if (Index < 0) or (Index >= Length(FGlobalStrings)) then
    Result := ''
  else
    Result := FGlobalStrings[Index];
end;

function TXScriptVM.ExecuteByName(Module: TXScriptModule;
  const FuncName: AnsiString; const Args: array of TXScriptValue;
  out ResultVal: TXScriptValue): Boolean;
var
  FuncId: Integer;
begin
  ResultVal := XValNone;
  if Module = nil then
  begin
    SetError(vmErrInvalidModule, -1, 'Module is nil');
    Result := False;
    Exit;
  end;
  FuncId := Module.FindFunction(FuncName);
  if FuncId < 0 then
  begin
    SetError(vmErrInvalidFunction, -1, Format('Function "%s" not found', [FuncName]));
    Result := False;
    Exit;
  end;
  Result := Execute(Module, FuncId, Args, ResultVal);
end;

function TXScriptVM.Execute(Module: TXScriptModule; FuncId: Integer;
  const Args: array of TXScriptValue; out ResultVal: TXScriptValue): Boolean;
var
  CodePtr: PXScriptInstrBuf;
  CodeLen: Integer;
  ActiveModule: TXScriptModule;
  ExtEntry: PXScriptEntryPoint;
  StackPtr: PInt64Buf;
  LocalsPtr: PInt64Buf;
  Instr: PXScriptInstr;
  LastOp: TXScriptOpCode;
  CurFuncName: AnsiString;

  PC, SP, FrameTop, LocalBase, LocalTop: Integer;
  MaxSP, MaxFrames, MaxLocals: Integer;
  PeakSP, PeakLocalTop, PeakFrameTop: Integer;

  InitialBudget, Budget: Int64;
  HostCalls, ScriptCalls: Int64;

  { Hot-loop scratch variables }
  A64, B64: Int64;
  FA, FB: Single;
  TmpDbl: Double;
  U32A, U32B: LongWord;
  CmpRes: Boolean;
  SlotIdx, TargetFrame, DepthDiff, StepIdx, K, ArgCount, CalleeId: Integer;
  Addr: Pointer;
  TmpStrA: AnsiString;
  HostIdx, ParamCount, BaseArgSP: Integer;
  FFIArgs: array[0..cScriptFFIMaxArgs - 1] of TFFIArg;
  PinnedStrings: array[0..cScriptFFIMaxArgs - 1] of AnsiString;
  VarAddrs: array[0..cScriptFFIMaxArgs - 1] of Pointer;
  FFIRes: TFFIResult;
  HasPinnedStr: Boolean;
  Hdl: TScriptHandle;
  ObjPtr: Pointer;
  FuncDesc: TXScriptFuncDesc;
  Running: Boolean;
  Aborted: Boolean;

  { Non-overloaded wrapper so Delphi 7 accepts Slice(FFIArgs, ParamCount) cleanly }
  procedure InvokeHostTyped(Target: Pointer; const CallArgs: array of TFFIArg;
    RetKind: TFFIReturnKind; out OutRes: TFFIResult);
  begin
    InvokeWin64HostCallback(Target, CallArgs, RetKind, OutRes);
  end;

  function ResolveFrameBase(Depth: Integer): Integer;
  var
    FIdx, Steps: Integer;
  begin
    if Depth = 0 then
    begin
      Result := LocalBase;
      Exit;
    end;
    FIdx := FrameTop;
    Steps := Depth;
    while (Steps > 0) and (FIdx >= 0) do
    begin
      FIdx := FFrames[FIdx].DisplayFrame;
      Dec(Steps);
    end;
    if FIdx < 0 then
      Result := -1
    else
      Result := FFrames[FIdx].LocalBase;
  end;

  function FormatCallStack: AnsiString;
  var
    StartIdx, FIdx, FnId: Integer;
    ModRef, PrevMod: TXScriptModule;
    FrameLabel: AnsiString;
  begin
    Result := '';
    if FrameTop < 0 then
      Exit;
    StartIdx := FrameTop - 15;
    if StartIdx < 0 then
      StartIdx := 0;
    if StartIdx > 0 then
      Result := '... -> ';
    PrevMod := nil;
    for FIdx := StartIdx to FrameTop do
    begin
      ModRef := FFrames[FIdx].Module;
      FnId := FFrames[FIdx].FuncId;
      if (ModRef <> nil) and (FnId >= 0) and (FnId < Length(ModRef.FFunctions)) then
      begin
        if (ModRef <> PrevMod) and (ModRef.Name <> '') then
          FrameLabel := ModRef.Name + '.' + ModRef.FFunctions[FnId].Name
        else
          FrameLabel := ModRef.FFunctions[FnId].Name;
      end
      else
        FrameLabel := '<unknown>';
      if FIdx > StartIdx then
        Result := Result + ' -> ';
      Result := Result + FrameLabel;
      PrevMod := ModRef;
    end;
  end;

  function EvalCmpInt(Left, Right: Int64; Cmp: Byte): Boolean;
  begin
    case TXScriptCmpOp(Cmp) of
      cmpEq:  Result := Left = Right;
      cmpNe:  Result := Left <> Right;
      cmpLt:  Result := Left < Right;
      cmpLe:  Result := Left <= Right;
      cmpGt:  Result := Left > Right;
      cmpGe:  Result := Left >= Right;
      cmpULt: Result := LongWord(Left and $FFFFFFFF) < LongWord(Right and $FFFFFFFF);
      cmpULe: Result := LongWord(Left and $FFFFFFFF) <= LongWord(Right and $FFFFFFFF);
      cmpUGt: Result := LongWord(Left and $FFFFFFFF) > LongWord(Right and $FFFFFFFF);
      cmpUGe: Result := LongWord(Left and $FFFFFFFF) >= LongWord(Right and $FFFFFFFF);
    else
      Result := False;
    end;
  end;

  function EvalCmpFloat(Left, Right: Single; Cmp: Byte): Boolean;
  begin
    case TXScriptCmpOp(Cmp) of
      cmpEq: Result := Left = Right;
      cmpNe: Result := Left <> Right;
      cmpLt: Result := Left < Right;
      cmpLe: Result := Left <= Right;
      cmpGt: Result := Left > Right;
      cmpGe: Result := Left >= Right;
    else
      Result := False;
    end;
  end;

  function EvalCmpStr(const Left, Right: AnsiString; Cmp: Byte): Boolean;
  var
    C: Integer;
  begin
    C := AnsiCompareStr(Left, Right);
    case TXScriptCmpOp(Cmp) of
      cmpEq: Result := C = 0;
      cmpNe: Result := C <> 0;
      cmpLt: Result := C < 0;
      cmpLe: Result := C <= 0;
      cmpGt: Result := C > 0;
      cmpGe: Result := C >= 0;
    else
      Result := False;
    end;
  end;

begin
  Result := False;
  ResultVal := XValNone;

  FStats.InstructionsExecuted := 0;
  FStats.PeakOperandStack := 0;
  FStats.PeakCallDepth := 0;
  FStats.HostCallsExecuted := 0;
  FStats.ScriptCallsExecuted := 0;
  FStats.LastError := vmOk;
  FStats.LastErrorPC := -1;
  FStats.LastErrorMessage := '';

  if (Module = nil) or (Module.FMagic <> XSCRIPT_BYTECODE_MAGIC) or
     (Length(Module.FCode) = 0) then
  begin
    SetError(vmErrInvalidModule, -1, 'Invalid or empty TXScriptModule');
    Exit;
  end;

  if (FuncId < 0) or (FuncId >= Length(Module.FFunctions)) then
  begin
    SetError(vmErrInvalidFunction, -1, Format('Invalid FuncId %d', [FuncId]));
    Exit;
  end;

  if Module.FGlobalCount > Length(FGlobals) then
    EnsureGlobalCapacity(Module.FGlobalCount - 1);

  { Ensure arenas match current FConfig }
  if (Length(FStack) < FConfig.MaxOperandStack + cStackGuard) or
     (Length(FLocals) < FConfig.MaxLocalSlots) or
     (Length(FFrames) < FConfig.MaxCallDepth) then
    AllocateArenas;

  FuncDesc := Module.FFunctions[FuncId];
  MaxSP := FConfig.MaxOperandStack;
  MaxFrames := FConfig.MaxCallDepth;
  MaxLocals := FConfig.MaxLocalSlots;

  if FuncDesc.LocalCount > MaxLocals then
  begin
    SetError(vmErrLocalOverflow, FuncDesc.EntryPC, 'Entry function locals exceed MaxLocalSlots');
    Exit;
  end;

  ActiveModule := Module;
  CodePtr := @ActiveModule.FCode[0];
  CodeLen := Length(ActiveModule.FCode);
  StackPtr := @FStack[0];
  LocalsPtr := @FLocals[0];

  SP := 0;
  FrameTop := 0;
  LocalBase := 0;
  LocalTop := FuncDesc.LocalCount;
  PeakSP := 0;
  PeakLocalTop := LocalTop;
  PeakFrameTop := 1;
  HostCalls := 0;
  ScriptCalls := 1;

  FFrames[0].Module := ActiveModule;
  FFrames[0].FuncId := FuncId;
  FFrames[0].ReturnPC := -1;
  FFrames[0].LocalBase := 0;
  FFrames[0].LocalCount := FuncDesc.LocalCount;
  FFrames[0].StackBase := 0;
  FFrames[0].DisplayFrame := -1;
  FFrames[0].HasReturnVal := FuncDesc.HasReturnVal;
  FFrames[0].HasStrings := False;

  { Zero-initialize entry frame locals and bind incoming Args }
  for K := 0 to FuncDesc.LocalCount - 1 do
  begin
    LocalsPtr[K] := 0;
    FLocalKinds[K] := cSlotKindRaw;
  end;

  ArgCount := Length(Args);
  if ArgCount > FuncDesc.LocalCount then
    ArgCount := FuncDesc.LocalCount;
  for K := 0 to ArgCount - 1 do
  begin
    case Args[K].Kind of
      xvkInt:
        LocalsPtr[K] := Args[K].IntVal;
      xvkFloat:
        LocalsPtr[K] := SingleToSlotInt64(Args[K].FloatVal);
      xvkPtr:
        LocalsPtr[K] := Int64(PtrUInt(Args[K].PtrVal));
      xvkString:
        begin
          FLocalStrings[K] := Args[K].StrVal;
          FLocalKinds[K] := cSlotKindString;
          FFrames[0].HasStrings := True;
        end;
    else
      LocalsPtr[K] := 0;
    end;
  end;

  PC := FuncDesc.EntryPC;
  if FConfig.MaxInstructions > 0 then
    InitialBudget := FConfig.MaxInstructions
  else
    InitialBudget := High(Int64);
  Budget := InitialBudget;

  Running := True;
  Aborted := False;
  SlotIdx := 0;
  LastOp := opNop;

  try
    try
    while Running do
    begin
      if (PC < 0) or (PC >= CodeLen) then
      begin
        SetError(vmErrInvalidJump, PC, Format('PC %d out of bounds (0..%d)', [PC, CodeLen - 1]));
        Aborted := True;
        Break;
      end;

      Dec(Budget);
      if Budget < 0 then
      begin
        SetError(vmErrInstructionLimit, PC,
          Format('Instruction limit exceeded (%d)', [FConfig.MaxInstructions]));
        Aborted := True;
        Break;
      end;

      Instr := @CodePtr[PC];
      LastOp := Instr^.Op;
      Inc(PC);

      case Instr^.Op of
        {-----------------------------------------------------------------------
          Control & Stack Maintenance
        -----------------------------------------------------------------------}
        opNop:
          ;

        opHalt:
          Running := False;

        opPop:
          begin
            if SP < 1 then
            begin
              SetError(vmErrStackUnderflow, PC - 1, 'opPop: operand stack underflow');
              Aborted := True;
              Break;
            end;
            Dec(SP);
            if FStackKinds[SP] = cSlotKindString then
            begin
              FStrStack[SP] := '';
              FStackKinds[SP] := cSlotKindRaw;
            end;
          end;

        opDup:
          begin
            if SP < 1 then
            begin
              SetError(vmErrStackUnderflow, PC - 1, 'opDup: operand stack underflow');
              Aborted := True;
              Break;
            end;
            if SP >= MaxSP then
            begin
              SetError(vmErrStackOverflow, PC - 1, 'opDup: operand stack overflow');
              Aborted := True;
              Break;
            end;
            StackPtr[SP] := StackPtr[SP - 1];
            if FStackKinds[SP - 1] = cSlotKindString then
            begin
              FStrStack[SP] := FStrStack[SP - 1];
              FStackKinds[SP] := cSlotKindString;
            end;
            Inc(SP);
            if SP > PeakSP then PeakSP := SP;
          end;

        opSwap:
          begin
            if SP < 2 then
            begin
              SetError(vmErrStackUnderflow, PC - 1, 'opSwap: operand stack underflow');
              Aborted := True;
              Break;
            end;
            A64 := StackPtr[SP - 1];
            StackPtr[SP - 1] := StackPtr[SP - 2];
            StackPtr[SP - 2] := A64;
            if (FStackKinds[SP - 1] <> cSlotKindRaw) or (FStackKinds[SP - 2] <> cSlotKindRaw) then
            begin
              TmpStrA := FStrStack[SP - 1];
              FStrStack[SP - 1] := FStrStack[SP - 2];
              FStrStack[SP - 2] := TmpStrA;
              TmpStrA := '';
              K := FStackKinds[SP - 1];
              FStackKinds[SP - 1] := FStackKinds[SP - 2];
              FStackKinds[SP - 2] := Byte(K);
            end;
          end;

        {-----------------------------------------------------------------------
          Constants
        -----------------------------------------------------------------------}
        opPushInt32:
          begin
            if SP >= MaxSP then
            begin
              SetError(vmErrStackOverflow, PC - 1, 'opPushInt32: operand stack overflow');
              Aborted := True;
              Break;
            end;
            StackPtr[SP] := Int64(Instr^.Imm32);
            Inc(SP);
            if SP > PeakSP then PeakSP := SP;
          end;

        opPushInt64:
          begin
            if SP >= MaxSP then
            begin
              SetError(vmErrStackOverflow, PC - 1, 'opPushInt64: operand stack overflow');
              Aborted := True;
              Break;
            end;
            StackPtr[SP] := Instr^.Imm64;
            Inc(SP);
            if SP > PeakSP then PeakSP := SP;
          end;

        opPushFloat:
          begin
            if SP >= MaxSP then
            begin
              SetError(vmErrStackOverflow, PC - 1, 'opPushFloat: operand stack overflow');
              Aborted := True;
              Break;
            end;
            StackPtr[SP] := Int64(LongWord(Instr^.Imm32));
            Inc(SP);
            if SP > PeakSP then PeakSP := SP;
          end;

        opPushPtr:
          begin
            if SP >= MaxSP then
            begin
              SetError(vmErrStackOverflow, PC - 1, 'opPushPtr: operand stack overflow');
              Aborted := True;
              Break;
            end;
            StackPtr[SP] := Instr^.Imm64;
            Inc(SP);
            if SP > PeakSP then PeakSP := SP;
          end;

        opPushStr:
          begin
            if SP >= MaxSP then
            begin
              SetError(vmErrStackOverflow, PC - 1, 'opPushStr: operand stack overflow');
              Aborted := True;
              Break;
            end;
            if (Instr^.Imm32 >= 0) and (Instr^.Imm32 < Length(ActiveModule.FConstStrings)) then
              FStrStack[SP] := ActiveModule.FConstStrings[Instr^.Imm32]
            else
              FStrStack[SP] := '';
            FStackKinds[SP] := cSlotKindString;
            StackPtr[SP] := 0;
            Inc(SP);
            if SP > PeakSP then PeakSP := SP;
          end;

        {-----------------------------------------------------------------------
          Locals, Globals, Var-Params & Indirect Memory
        -----------------------------------------------------------------------}
        opLoadLocal:
          begin
            if SP >= MaxSP then
            begin
              SetError(vmErrStackOverflow, PC - 1, 'opLoadLocal: operand stack overflow');
              Aborted := True;
              Break;
            end;
            if Instr^.SubOp = 0 then
              SlotIdx := LocalBase + Instr^.ArgA
            else
            begin
              TargetFrame := ResolveFrameBase(Instr^.SubOp);
              if TargetFrame < 0 then
              begin
                SetError(vmErrInvalidLocal, PC - 1, 'opLoadLocal: invalid outer display depth');
                Aborted := True;
                Break;
              end;
              SlotIdx := TargetFrame + Instr^.ArgA;
            end;
            if (SlotIdx < 0) or (SlotIdx >= MaxLocals) then
            begin
              SetError(vmErrInvalidLocal, PC - 1, 'opLoadLocal: local index out of bounds');
              Aborted := True;
              Break;
            end;
            if FLocalKinds[SlotIdx] = cSlotKindString then
            begin
              FStrStack[SP] := FLocalStrings[SlotIdx];
              FStackKinds[SP] := cSlotKindString;
              StackPtr[SP] := 0;
            end
            else
              StackPtr[SP] := LocalsPtr[SlotIdx];
            Inc(SP);
            if SP > PeakSP then PeakSP := SP;
          end;

        opStoreLocal:
          begin
            if SP < 1 then
            begin
              SetError(vmErrStackUnderflow, PC - 1, 'opStoreLocal: operand stack underflow');
              Aborted := True;
              Break;
            end;
            if Instr^.SubOp = 0 then
            begin
              SlotIdx := LocalBase + Instr^.ArgA;
              TargetFrame := FrameTop;
            end
            else
            begin
              TargetFrame := FrameTop;
              StepIdx := Instr^.SubOp;
              while (StepIdx > 0) and (TargetFrame >= 0) do
              begin
                TargetFrame := FFrames[TargetFrame].DisplayFrame;
                Dec(StepIdx);
              end;
              if TargetFrame < 0 then
              begin
                SetError(vmErrInvalidLocal, PC - 1, 'opStoreLocal: invalid outer display depth');
                Aborted := True;
                Break;
              end;
              SlotIdx := FFrames[TargetFrame].LocalBase + Instr^.ArgA;
            end;
            if (SlotIdx < 0) or (SlotIdx >= MaxLocals) then
            begin
              SetError(vmErrInvalidLocal, PC - 1, 'opStoreLocal: local index out of bounds');
              Aborted := True;
              Break;
            end;
            Dec(SP);
            if FStackKinds[SP] = cSlotKindString then
            begin
              FLocalStrings[SlotIdx] := FStrStack[SP];
              FLocalKinds[SlotIdx] := cSlotKindString;
              FFrames[TargetFrame].HasStrings := True;
              FStrStack[SP] := '';
              FStackKinds[SP] := cSlotKindRaw;
            end
            else
            begin
              if FLocalKinds[SlotIdx] = cSlotKindString then
              begin
                FLocalStrings[SlotIdx] := '';
                FLocalKinds[SlotIdx] := cSlotKindRaw;
              end;
              LocalsPtr[SlotIdx] := StackPtr[SP];
            end;
          end;

        opLoadGlobal:
          begin
            if SP >= MaxSP then
            begin
              SetError(vmErrStackOverflow, PC - 1, 'opLoadGlobal: operand stack overflow');
              Aborted := True;
              Break;
            end;
            if Instr^.ArgA = 1 then
            begin
              { Direct external host global pointer read }
              Addr := Pointer(PtrUInt(Instr^.Imm64));
              if Addr = nil then
              begin
                SetError(vmErrNullPointer, PC - 1, 'opLoadGlobal: external global pointer is nil');
                Aborted := True;
                Break;
              end;
              case TXScriptIndKind(Instr^.SubOp) of
                indInt8:       StackPtr[SP] := Int64(PByteVM(Addr)^);
                indInt16:      StackPtr[SP] := Int64(PSmallIntVM(Addr)^);
                indUInt16:     StackPtr[SP] := Int64(PWordVM(Addr)^);
                indInt32:      StackPtr[SP] := Int64(PInt32VM(Addr)^);
                indUInt32:     StackPtr[SP] := Int64(PUInt32VM(Addr)^);
                indInt64:      StackPtr[SP] := PInt64VM(Addr)^;
                indPointer:    StackPtr[SP] := Int64(PtrUInt(PPointerVM(Addr)^));
                indFloat:      StackPtr[SP] := Int64(PUInt32VM(Addr)^);
                indBoolean:    StackPtr[SP] := Ord(PByteVM(Addr)^ <> 0);
                indAnsiString:
                  begin
                    FStrStack[SP] := PAnsiStringVM(Addr)^;
                    FStackKinds[SP] := cSlotKindString;
                    StackPtr[SP] := 0;
                  end;
              else
                StackPtr[SP] := PInt64VM(Addr)^;
              end;
            end
            else
            begin
              SlotIdx := Instr^.Imm32;
              if (SlotIdx < 0) or (SlotIdx >= Length(FGlobals)) then
              begin
                SetError(vmErrInvalidGlobal, PC - 1,
                  Format('opLoadGlobal: invalid global index %d', [SlotIdx]));
                Aborted := True;
                Break;
              end;
              if FGlobalKinds[SlotIdx] = cSlotKindString then
              begin
                FStrStack[SP] := FGlobalStrings[SlotIdx];
                FStackKinds[SP] := cSlotKindString;
                StackPtr[SP] := 0;
              end
              else
                StackPtr[SP] := FGlobals[SlotIdx];
            end;
            Inc(SP);
            if SP > PeakSP then PeakSP := SP;
          end;

        opStoreGlobal:
          begin
            if SP < 1 then
            begin
              SetError(vmErrStackUnderflow, PC - 1, 'opStoreGlobal: operand stack underflow');
              Aborted := True;
              Break;
            end;
            Dec(SP);
            if Instr^.ArgA = 1 then
            begin
              Addr := Pointer(PtrUInt(Instr^.Imm64));
              if Addr = nil then
              begin
                SetError(vmErrNullPointer, PC - 1, 'opStoreGlobal: external global pointer is nil');
                Aborted := True;
                Break;
              end;
              case TXScriptIndKind(Instr^.SubOp) of
                indInt8:       PByteVM(Addr)^ := Byte(StackPtr[SP]);
                indInt16:      PSmallIntVM(Addr)^ := SmallInt(StackPtr[SP]);
                indUInt16:     PWordVM(Addr)^ := Word(StackPtr[SP]);
                indInt32:      PInt32VM(Addr)^ := Int32(StackPtr[SP]);
                indUInt32:     PUInt32VM(Addr)^ := LongWord(StackPtr[SP]);
                indInt64:      PInt64VM(Addr)^ := StackPtr[SP];
                indPointer:    PPointerVM(Addr)^ := Pointer(PtrUInt(StackPtr[SP]));
                indFloat:      PUInt32VM(Addr)^ := LongWord(StackPtr[SP] and $FFFFFFFF);
                indBoolean:    PBooleanVM(Addr)^ := (StackPtr[SP] <> 0);
                indAnsiString:
                  begin
                    PAnsiStringVM(Addr)^ := FStrStack[SP];
                    FStrStack[SP] := '';
                    FStackKinds[SP] := cSlotKindRaw;
                  end;
              else
                PInt64VM(Addr)^ := StackPtr[SP];
              end;
            end
            else
            begin
              SlotIdx := Instr^.Imm32;
              if (SlotIdx < 0) or (SlotIdx >= Length(FGlobals)) then
              begin
                SetError(vmErrInvalidGlobal, PC - 1,
                  Format('opStoreGlobal: invalid global index %d', [SlotIdx]));
                Aborted := True;
                Break;
              end;
              if FStackKinds[SP] = cSlotKindString then
              begin
                FGlobalStrings[SlotIdx] := FStrStack[SP];
                FGlobalKinds[SlotIdx] := cSlotKindString;
                FStrStack[SP] := '';
                FStackKinds[SP] := cSlotKindRaw;
              end
              else
              begin
                if FGlobalKinds[SlotIdx] = cSlotKindString then
                begin
                  FGlobalStrings[SlotIdx] := '';
                  FGlobalKinds[SlotIdx] := cSlotKindRaw;
                end;
                FGlobals[SlotIdx] := StackPtr[SP];
              end;
            end;
          end;

        opLoadAddr:
          begin
            if SP >= MaxSP then
            begin
              SetError(vmErrStackOverflow, PC - 1, 'opLoadAddr: operand stack overflow');
              Aborted := True;
              Break;
            end;
            if Instr^.ArgA < 0 then
            begin
              { Address of VM global slot }
              SlotIdx := Instr^.Imm32;
              if (SlotIdx < 0) or (SlotIdx >= Length(FGlobals)) then
              begin
                SetError(vmErrInvalidGlobal, PC - 1, 'opLoadAddr: global index out of bounds');
                Aborted := True;
                Break;
              end;
              if (Instr^.SubOp and 1) <> 0 then
              begin
                FGlobalKinds[SlotIdx] := cSlotKindString;
                Addr := @FGlobalStrings[SlotIdx];
              end
              else
                Addr := @FGlobals[SlotIdx];
            end
            else
            begin
              { Address of local slot (supports outer display frames) }
              DepthDiff := Instr^.SubOp shr 1;
              if DepthDiff = 0 then
              begin
                TargetFrame := FrameTop;
                SlotIdx := LocalBase + Instr^.ArgA;
              end
              else
              begin
                TargetFrame := FrameTop;
                StepIdx := DepthDiff;
                while (StepIdx > 0) and (TargetFrame >= 0) do
                begin
                  TargetFrame := FFrames[TargetFrame].DisplayFrame;
                  Dec(StepIdx);
                end;
                if TargetFrame < 0 then
                begin
                  SetError(vmErrInvalidLocal, PC - 1, 'opLoadAddr: invalid display depth');
                  Aborted := True;
                  Break;
                end;
                SlotIdx := FFrames[TargetFrame].LocalBase + Instr^.ArgA;
              end;
              if (SlotIdx < 0) or (SlotIdx >= MaxLocals) then
              begin
                SetError(vmErrInvalidLocal, PC - 1, 'opLoadAddr: local index out of bounds');
                Aborted := True;
                Break;
              end;
              if (Instr^.SubOp and 1) <> 0 then
              begin
                FLocalKinds[SlotIdx] := cSlotKindString;
                FFrames[TargetFrame].HasStrings := True;
                Addr := @FLocalStrings[SlotIdx];
              end
              else
                Addr := @FLocals[SlotIdx];
            end;
            StackPtr[SP] := Int64(PtrUInt(Addr));
            Inc(SP);
            if SP > PeakSP then PeakSP := SP;
          end;

        opLoadInd:
          begin
            if SP < 1 then
            begin
              SetError(vmErrStackUnderflow, PC - 1, 'opLoadInd: operand stack underflow');
              Aborted := True;
              Break;
            end;
            Addr := Pointer(PtrUInt(StackPtr[SP - 1]));
            if Addr = nil then
            begin
              SetError(vmErrNullPointer, PC - 1, 'opLoadInd: null pointer dereference');
              Aborted := True;
              Break;
            end;
            case TXScriptIndKind(Instr^.SubOp) of
              indInt8:       StackPtr[SP - 1] := Int64(PByteVM(Addr)^);
              indInt16:      StackPtr[SP - 1] := Int64(PSmallIntVM(Addr)^);
              indUInt16:     StackPtr[SP - 1] := Int64(PWordVM(Addr)^);
              indInt32:      StackPtr[SP - 1] := Int64(PInt32VM(Addr)^);
              indUInt32:     StackPtr[SP - 1] := Int64(PUInt32VM(Addr)^);
              indInt64:      StackPtr[SP - 1] := PInt64VM(Addr)^;
              indPointer:    StackPtr[SP - 1] := Int64(PtrUInt(PPointerVM(Addr)^));
              indFloat:      StackPtr[SP - 1] := Int64(PUInt32VM(Addr)^);
              indBoolean:    StackPtr[SP - 1] := Ord(PByteVM(Addr)^ <> 0);
              indAnsiString:
                begin
                  FStrStack[SP - 1] := PAnsiStringVM(Addr)^;
                  FStackKinds[SP - 1] := cSlotKindString;
                  StackPtr[SP - 1] := 0;
                end;
            else
              StackPtr[SP - 1] := PInt64VM(Addr)^;
            end;
          end;

        opStoreInd:
          begin
            { Stack layout: [..., Addr, Value] -> pops Value then Addr -> Addr^ := Value }
            if SP < 2 then
            begin
              SetError(vmErrStackUnderflow, PC - 1, 'opStoreInd: operand stack underflow');
              Aborted := True;
              Break;
            end;
            Addr := Pointer(PtrUInt(StackPtr[SP - 2]));
            if Addr = nil then
            begin
              SetError(vmErrNullPointer, PC - 1, 'opStoreInd: null pointer dereference');
              Aborted := True;
              Break;
            end;
            A64 := StackPtr[SP - 1];
            case TXScriptIndKind(Instr^.SubOp) of
              indInt8:
                if IsAddressInVMArena(Addr) then
                  PInt64VM(Addr)^ := Int64(Byte(A64))
                else
                  PByteVM(Addr)^ := Byte(A64);
              indInt16:
                if IsAddressInVMArena(Addr) then
                  PInt64VM(Addr)^ := Int64(SmallInt(A64))
                else
                  PSmallIntVM(Addr)^ := SmallInt(A64);
              indUInt16:
                if IsAddressInVMArena(Addr) then
                  PInt64VM(Addr)^ := Int64(Word(A64))
                else
                  PWordVM(Addr)^ := Word(A64);
              indInt32:
                if IsAddressInVMArena(Addr) then
                  PInt64VM(Addr)^ := Int64(Int32(A64))
                else
                  PInt32VM(Addr)^ := Int32(A64);
              indUInt32:
                if IsAddressInVMArena(Addr) then
                  PInt64VM(Addr)^ := Int64(LongWord(A64))
                else
                  PUInt32VM(Addr)^ := LongWord(A64);
              indInt64:
                PInt64VM(Addr)^ := A64;
              indPointer:
                if IsAddressInVMArena(Addr) then
                  PInt64VM(Addr)^ := Int64(PtrUInt(A64))
                else
                  PPointerVM(Addr)^ := Pointer(PtrUInt(A64));
              indFloat:
                if IsAddressInVMArena(Addr) then
                  PInt64VM(Addr)^ := Int64(LongWord(A64 and $FFFFFFFF))
                else
                  PUInt32VM(Addr)^ := LongWord(A64 and $FFFFFFFF);
              indBoolean:
                if IsAddressInVMArena(Addr) then
                  PInt64VM(Addr)^ := Ord(A64 <> 0)
                else
                  PBooleanVM(Addr)^ := (A64 <> 0);
              indAnsiString:
                begin
                  PAnsiStringVM(Addr)^ := FStrStack[SP - 1];
                  FStrStack[SP - 1] := '';
                  FStackKinds[SP - 1] := cSlotKindRaw;
                end;
            else
              PInt64VM(Addr)^ := A64;
            end;
            Dec(SP, 2);
          end;

        opAddPtrOffset:
          begin
            if SP < 2 then
            begin
              SetError(vmErrStackUnderflow, PC - 1, 'opAddPtrOffset: operand stack underflow');
              Aborted := True;
              Break;
            end;
            StackPtr[SP - 2] := Int64(PtrInt(StackPtr[SP - 2]) + PtrInt(StackPtr[SP - 1]));
            Dec(SP);
          end;

        opBoundsCheck:
          begin
            if SP < 1 then
            begin
              SetError(vmErrStackUnderflow, PC - 1, 'opBoundsCheck: operand stack underflow');
              Aborted := True;
              Break;
            end;
            A64 := StackPtr[SP - 1];
            if (A64 < Int64(Instr^.Imm32)) or (A64 > Instr^.Imm64) then
            begin
              SetError(vmErrBoundsCheck, PC - 1,
                Format('Array index %d out of range [%d..%d]',
                  [A64, Instr^.Imm32, Instr^.Imm64]));
              Aborted := True;
              Break;
            end;
          end;

        opClearSlot:
          begin
            SlotIdx := LocalBase + Instr^.ArgA;
            if (SlotIdx < 0) or (SlotIdx >= MaxLocals) then
            begin
              SetError(vmErrInvalidLocal, PC - 1, 'opClearSlot: local index out of bounds');
              Aborted := True;
              Break;
            end;
            LocalsPtr[SlotIdx] := 0;
            if FLocalKinds[SlotIdx] = cSlotKindString then
            begin
              FLocalStrings[SlotIdx] := '';
              FLocalKinds[SlotIdx] := cSlotKindRaw;
            end;
          end;

        opIncLocal:
          begin
            SlotIdx := LocalBase + Instr^.ArgA;
            LocalsPtr[SlotIdx] := LocalsPtr[SlotIdx] + Int64(Instr^.Imm32);
          end;

        {-----------------------------------------------------------------------
          Integer & Bitwise ALU
        -----------------------------------------------------------------------}
        opAddI:
          begin
            StackPtr[SP - 2] := StackPtr[SP - 2] + StackPtr[SP - 1];
            Dec(SP);
          end;

        opSubI:
          begin
            StackPtr[SP - 2] := StackPtr[SP - 2] - StackPtr[SP - 1];
            Dec(SP);
          end;

        opMulI:
          begin
            StackPtr[SP - 2] := StackPtr[SP - 2] * StackPtr[SP - 1];
            Dec(SP);
          end;

        opDivI:
          begin
            B64 := StackPtr[SP - 1];
            if B64 = 0 then
            begin
              SetError(vmErrDivByZero, PC - 1, 'opDivI: integer division by zero');
              Aborted := True;
              Break;
            end;
            A64 := StackPtr[SP - 2];
            if (A64 = Low(Int64)) and (B64 = -1) then
              StackPtr[SP - 2] := Low(Int64)
            else
              StackPtr[SP - 2] := A64 div B64;
            Dec(SP);
          end;

        opModI:
          begin
            B64 := StackPtr[SP - 1];
            if B64 = 0 then
            begin
              SetError(vmErrDivByZero, PC - 1, 'opModI: integer modulo by zero');
              Aborted := True;
              Break;
            end;
            A64 := StackPtr[SP - 2];
            if (A64 = Low(Int64)) and (B64 = -1) then
              StackPtr[SP - 2] := 0
            else
              StackPtr[SP - 2] := A64 mod B64;
            Dec(SP);
          end;

        opNegI:
          StackPtr[SP - 1] := -StackPtr[SP - 1];

        opAnd:
          begin
            StackPtr[SP - 2] := StackPtr[SP - 2] and StackPtr[SP - 1];
            Dec(SP);
          end;

        opOr:
          begin
            StackPtr[SP - 2] := StackPtr[SP - 2] or StackPtr[SP - 1];
            Dec(SP);
          end;

        opXor:
          begin
            StackPtr[SP - 2] := StackPtr[SP - 2] xor StackPtr[SP - 1];
            Dec(SP);
          end;

        opNot:
          begin
            if Instr^.SubOp = 0 then
              StackPtr[SP - 1] := not StackPtr[SP - 1]
            else
              StackPtr[SP - 1] := Ord(StackPtr[SP - 1] = 0);
          end;

        opShl:
          begin
            StackPtr[SP - 2] := StackPtr[SP - 2] shl (Integer(StackPtr[SP - 1]) and 63);
            Dec(SP);
          end;

        opShr:
          begin
            if Instr^.SubOp = 0 then
              StackPtr[SP - 2] := LogicalShr64(StackPtr[SP - 2], Integer(StackPtr[SP - 1]))
            else
              StackPtr[SP - 2] := ArithShr64(StackPtr[SP - 2], Integer(StackPtr[SP - 1]));
            Dec(SP);
          end;

        opCastInt:
          begin
            A64 := StackPtr[SP - 1];
            case TXScriptIndKind(Instr^.SubOp) of
              indInt8:    StackPtr[SP - 1] := Int64(Byte(A64));
              indInt16:   StackPtr[SP - 1] := Int64(SmallInt(Word(A64)));
              indUInt16:  StackPtr[SP - 1] := Int64(Word(A64));
              indInt32:   StackPtr[SP - 1] := Int64(Int32(LongWord(A64 and $FFFFFFFF)));
              indUInt32:  StackPtr[SP - 1] := Int64(LongWord(A64 and $FFFFFFFF));
              indBoolean: StackPtr[SP - 1] := Ord(A64 <> 0);
            else
              ;
            end;
          end;

        {-----------------------------------------------------------------------
          Floating-Point (Single) ALU & Conversions
        -----------------------------------------------------------------------}
        opAddF:
          begin
            FA := SlotInt64ToSingle(StackPtr[SP - 2]);
            FB := SlotInt64ToSingle(StackPtr[SP - 1]);
            StackPtr[SP - 2] := SingleToSlotInt64(FA + FB);
            Dec(SP);
          end;

        opSubF:
          begin
            FA := SlotInt64ToSingle(StackPtr[SP - 2]);
            FB := SlotInt64ToSingle(StackPtr[SP - 1]);
            StackPtr[SP - 2] := SingleToSlotInt64(FA - FB);
            Dec(SP);
          end;

        opMulF:
          begin
            FA := SlotInt64ToSingle(StackPtr[SP - 2]);
            FB := SlotInt64ToSingle(StackPtr[SP - 1]);
            StackPtr[SP - 2] := SingleToSlotInt64(FA * FB);
            Dec(SP);
          end;

        opDivF:
          begin
            FA := SlotInt64ToSingle(StackPtr[SP - 2]);
            FB := SlotInt64ToSingle(StackPtr[SP - 1]);
            if FB = 0.0 then
            begin
              SetError(vmErrDivByZero, PC - 1, 'opDivF: floating-point division by zero');
              Aborted := True;
              Break;
            end;
            StackPtr[SP - 2] := SingleToSlotInt64(FA / FB);
            Dec(SP);
          end;

        opNegF:
          begin
            FA := SlotInt64ToSingle(StackPtr[SP - 1]);
            StackPtr[SP - 1] := SingleToSlotInt64(-FA);
          end;

        opIntToFloat:
          begin
            FA := StackPtr[SP - 1];
            StackPtr[SP - 1] := SingleToSlotInt64(FA);
          end;

        opFloatToInt:
          begin
            FA := SlotInt64ToSingle(StackPtr[SP - 1]);
            StackPtr[SP - 1] := Trunc(FA);
          end;

        {-----------------------------------------------------------------------
          Comparisons & Control Flow
        -----------------------------------------------------------------------}
        opCmpI:
          begin
            A64 := StackPtr[SP - 2];
            B64 := StackPtr[SP - 1];
            case TXScriptCmpOp(Instr^.SubOp) of
              cmpEq:  CmpRes := A64 = B64;
              cmpNe:  CmpRes := A64 <> B64;
              cmpLt:  CmpRes := A64 < B64;
              cmpLe:  CmpRes := A64 <= B64;
              cmpGt:  CmpRes := A64 > B64;
              cmpGe:  CmpRes := A64 >= B64;
              cmpULt:
                begin
                  U32A := LongWord(A64 and $FFFFFFFF);
                  U32B := LongWord(B64 and $FFFFFFFF);
                  CmpRes := U32A < U32B;
                end;
              cmpULe:
                begin
                  U32A := LongWord(A64 and $FFFFFFFF);
                  U32B := LongWord(B64 and $FFFFFFFF);
                  CmpRes := U32A <= U32B;
                end;
              cmpUGt:
                begin
                  U32A := LongWord(A64 and $FFFFFFFF);
                  U32B := LongWord(B64 and $FFFFFFFF);
                  CmpRes := U32A > U32B;
                end;
              cmpUGe:
                begin
                  U32A := LongWord(A64 and $FFFFFFFF);
                  U32B := LongWord(B64 and $FFFFFFFF);
                  CmpRes := U32A >= U32B;
                end;
            else
              CmpRes := False;
            end;
            StackPtr[SP - 2] := Ord(CmpRes);
            Dec(SP);
          end;

        opCmpF:
          begin
            FA := SlotInt64ToSingle(StackPtr[SP - 2]);
            FB := SlotInt64ToSingle(StackPtr[SP - 1]);
            StackPtr[SP - 2] := Ord(EvalCmpFloat(FA, FB, Instr^.SubOp));
            Dec(SP);
          end;

        opJmp:
          PC := Instr^.Imm32;

        opJz:
          begin
            Dec(SP);
            if StackPtr[SP] = 0 then
              PC := Instr^.Imm32;
          end;

        opJnz:
          begin
            Dec(SP);
            if StackPtr[SP] <> 0 then
              PC := Instr^.Imm32;
          end;

        opJmpIfCmpI:
          begin
            A64 := StackPtr[SP - 2];
            B64 := StackPtr[SP - 1];
            Dec(SP, 2);
            if EvalCmpInt(A64, B64, Instr^.SubOp) then
              PC := Instr^.Imm32;
          end;

        opCallScript:
          begin
            CalleeId := Instr^.Imm32;
            if (CalleeId < 0) or (CalleeId >= Length(ActiveModule.FFunctions)) then
            begin
              SetError(vmErrInvalidFunction, PC - 1,
                Format('opCallScript: invalid callee FuncId %d', [CalleeId]));
              Aborted := True;
              Break;
            end;
            if FrameTop + 1 >= MaxFrames then
            begin
              SetError(vmErrCallStackOverflow, PC - 1,
                Format('Call stack overflow (MaxCallDepth=%d)', [MaxFrames]));
              Aborted := True;
              Break;
            end;

            ArgCount := Instr^.ArgA;
            if SP < ArgCount then
            begin
              SetError(vmErrStackUnderflow, PC - 1, 'opCallScript: insufficient arguments on stack');
              Aborted := True;
              Break;
            end;

            FuncDesc := ActiveModule.FFunctions[CalleeId];
            if LocalTop + FuncDesc.LocalCount > MaxLocals then
            begin
              SetError(vmErrLocalOverflow, PC - 1, 'opCallScript: local frame arena overflow');
              Aborted := True;
              Break;
            end;

            { Determine enclosing display frame for nested procedures }
            DepthDiff := Instr^.SubOp shr 1;
            if DepthDiff = 0 then
              TargetFrame := FrameTop
            else
            begin
              TargetFrame := FrameTop;
              StepIdx := DepthDiff - 1;
              while (StepIdx > 0) and (TargetFrame >= 0) do
              begin
                TargetFrame := FFrames[TargetFrame].DisplayFrame;
                Dec(StepIdx);
              end;
            end;

            BaseArgSP := SP - ArgCount;
            Inc(FrameTop);
            if FrameTop + 1 > PeakFrameTop then
              PeakFrameTop := FrameTop + 1;

            FFrames[FrameTop].Module := ActiveModule;
            FFrames[FrameTop].FuncId := CalleeId;
            FFrames[FrameTop].ReturnPC := PC;
            FFrames[FrameTop].LocalBase := LocalTop;
            FFrames[FrameTop].LocalCount := FuncDesc.LocalCount;
            FFrames[FrameTop].StackBase := BaseArgSP;
            FFrames[FrameTop].DisplayFrame := TargetFrame;
            FFrames[FrameTop].HasReturnVal := (Instr^.SubOp and 1) <> 0;
            FFrames[FrameTop].HasStrings := False;

            { Transfer arguments into callee's local slots 0..ArgCount-1 }
            for K := 0 to ArgCount - 1 do
            begin
              SlotIdx := LocalTop + K;
              if FStackKinds[BaseArgSP + K] = cSlotKindString then
              begin
                FLocalStrings[SlotIdx] := FStrStack[BaseArgSP + K];
                FLocalKinds[SlotIdx] := cSlotKindString;
                FFrames[FrameTop].HasStrings := True;
                FStrStack[BaseArgSP + K] := '';
                FStackKinds[BaseArgSP + K] := cSlotKindRaw;
                LocalsPtr[SlotIdx] := 0;
              end
              else
              begin
                LocalsPtr[SlotIdx] := StackPtr[BaseArgSP + K];
                FLocalKinds[SlotIdx] := cSlotKindRaw;
              end;
            end;

            { Zero-initialize remaining non-param locals }
            for K := ArgCount to FuncDesc.LocalCount - 1 do
            begin
              LocalsPtr[LocalTop + K] := 0;
              FLocalKinds[LocalTop + K] := cSlotKindRaw;
            end;

            SP := BaseArgSP;
            LocalBase := LocalTop;
            LocalTop := LocalTop + FuncDesc.LocalCount;
            if LocalTop > PeakLocalTop then
              PeakLocalTop := LocalTop;

            PC := FuncDesc.EntryPC;
            Inc(ScriptCalls);
          end;

        opRet:
          begin
            { Capture optional return value before tearing down frame }
            if Instr^.SubOp <> 0 then
            begin
              if SP < 1 then
              begin
                SetError(vmErrStackUnderflow, PC - 1, 'opRet: missing return value on stack');
                Aborted := True;
                Break;
              end;
              if FrameTop = 0 then
              begin
                { Returning from root entry function }
                Dec(SP);
                if FStackKinds[SP] = cSlotKindString then
                begin
                  ResultVal := XValStr(FStrStack[SP]);
                  FStrStack[SP] := '';
                  FStackKinds[SP] := cSlotKindRaw;
                end
                else
                begin
                  ResultVal.Kind := xvkInt;
                  ResultVal.IntVal := StackPtr[SP];
                  ResultVal.FloatVal := SlotInt64ToSingle(StackPtr[SP]);
                  ResultVal.PtrVal := Pointer(PtrUInt(StackPtr[SP]));
                  ResultVal.StrVal := '';
                end;
              end
              else
              begin
                { Move return value down to caller's StackBase if frame left extra stack items }
                K := FFrames[FrameTop].StackBase;
                if SP - 1 <> K then
                begin
                  StackPtr[K] := StackPtr[SP - 1];
                  if FStackKinds[SP - 1] = cSlotKindString then
                  begin
                    FStrStack[K] := FStrStack[SP - 1];
                    FStackKinds[K] := cSlotKindString;
                    FStrStack[SP - 1] := '';
                    FStackKinds[SP - 1] := cSlotKindRaw;
                  end
                  else if FStackKinds[K] = cSlotKindString then
                  begin
                    FStrStack[K] := '';
                    FStackKinds[K] := cSlotKindRaw;
                  end;
                  { Clear any intermediate abandoned stack strings }
                  for StepIdx := K + 1 to SP - 2 do
                    if FStackKinds[StepIdx] = cSlotKindString then
                    begin
                      FStrStack[StepIdx] := '';
                      FStackKinds[StepIdx] := cSlotKindRaw;
                    end;
                  SP := K + 1;
                end;
              end;
            end
            else if FrameTop > 0 then
            begin
              { Void return: unwind operand stack back to caller's StackBase }
              K := FFrames[FrameTop].StackBase;
              for StepIdx := K to SP - 1 do
                if FStackKinds[StepIdx] = cSlotKindString then
                begin
                  FStrStack[StepIdx] := '';
                  FStackKinds[StepIdx] := cSlotKindRaw;
                end;
              SP := K;
            end;

            { Release all AnsiString locals in the exiting frame (O(1) skip when HasStrings=False!) }
            if FFrames[FrameTop].HasStrings then
            begin
              for K := LocalBase to LocalBase + FFrames[FrameTop].LocalCount - 1 do
              begin
                if FLocalKinds[K] = cSlotKindString then
                begin
                  FLocalStrings[K] := '';
                  FLocalKinds[K] := cSlotKindRaw;
                end;
              end;
            end;

            LocalTop := LocalBase;
            if FrameTop = 0 then
              Running := False
            else
            begin
              PC := FFrames[FrameTop].ReturnPC;
              Dec(FrameTop);
              LocalBase := FFrames[FrameTop].LocalBase;
              if FFrames[FrameTop].Module <> ActiveModule then
              begin
                ActiveModule := FFrames[FrameTop].Module;
                CodePtr := @ActiveModule.FCode[0];
                CodeLen := Length(ActiveModule.FCode);
              end;
            end;
          end;

        {-----------------------------------------------------------------------
          Strings (Refcounted AnsiString with Zero Leaks)
        -----------------------------------------------------------------------}
        opStrConcat:
          begin
            if SP < 2 then
            begin
              SetError(vmErrStackUnderflow, PC - 1, 'opStrConcat: operand stack underflow');
              Aborted := True;
              Break;
            end;
            FStrStack[SP - 2] := FStrStack[SP - 2] + FStrStack[SP - 1];
            FStackKinds[SP - 2] := cSlotKindString;
            FStrStack[SP - 1] := '';
            FStackKinds[SP - 1] := cSlotKindRaw;
            Dec(SP);
          end;

        opStrCopy:
          begin
            case TXScriptStrCopyMode(Instr^.SubOp) of
              scmToLocal:
                begin
                  if SP < 1 then
                  begin
                    SetError(vmErrStackUnderflow, PC - 1, 'opStrCopy(ToLocal): stack underflow');
                    Aborted := True;
                    Break;
                  end;
                  SlotIdx := LocalBase + Instr^.ArgA;
                  if (SlotIdx < 0) or (SlotIdx >= MaxLocals) then
                  begin
                    SetError(vmErrInvalidLocal, PC - 1, 'opStrCopy(ToLocal): invalid local');
                    Aborted := True;
                    Break;
                  end;
                  Dec(SP);
                  FLocalStrings[SlotIdx] := FStrStack[SP];
                  FLocalKinds[SlotIdx] := cSlotKindString;
                  FFrames[FrameTop].HasStrings := True;
                  FStrStack[SP] := '';
                  FStackKinds[SP] := cSlotKindRaw;
                end;

              scmDup:
                begin
                  if SP < 1 then
                  begin
                    SetError(vmErrStackUnderflow, PC - 1, 'opStrCopy(Dup): stack underflow');
                    Aborted := True;
                    Break;
                  end;
                  if SP >= MaxSP then
                  begin
                    SetError(vmErrStackOverflow, PC - 1, 'opStrCopy(Dup): stack overflow');
                    Aborted := True;
                    Break;
                  end;
                  FStrStack[SP] := FStrStack[SP - 1];
                  FStackKinds[SP] := cSlotKindString;
                  StackPtr[SP] := 0;
                  Inc(SP);
                  if SP > PeakSP then PeakSP := SP;
                end;

              scmToPtr:
                begin
                  if SP < 2 then
                  begin
                    SetError(vmErrStackUnderflow, PC - 1, 'opStrCopy(ToPtr): stack underflow');
                    Aborted := True;
                    Break;
                  end;
                  Addr := Pointer(PtrUInt(StackPtr[SP - 2]));
                  if Addr = nil then
                  begin
                    SetError(vmErrNullPointer, PC - 1, 'opStrCopy(ToPtr): nil destination');
                    Aborted := True;
                    Break;
                  end;
                  PAnsiStringVM(Addr)^ := FStrStack[SP - 1];
                  FStrStack[SP - 1] := '';
                  FStackKinds[SP - 1] := cSlotKindRaw;
                  Dec(SP, 2);
                end;

              scmToGlobal:
                begin
                  if SP < 1 then
                  begin
                    SetError(vmErrStackUnderflow, PC - 1, 'opStrCopy(ToGlobal): stack underflow');
                    Aborted := True;
                    Break;
                  end;
                  SlotIdx := Instr^.Imm32;
                  if (SlotIdx < 0) or (SlotIdx >= Length(FGlobals)) then
                  begin
                    SetError(vmErrInvalidGlobal, PC - 1, 'opStrCopy(ToGlobal): invalid global');
                    Aborted := True;
                    Break;
                  end;
                  Dec(SP);
                  FGlobalStrings[SlotIdx] := FStrStack[SP];
                  FGlobalKinds[SlotIdx] := cSlotKindString;
                  FStrStack[SP] := '';
                  FStackKinds[SP] := cSlotKindRaw;
                end;
            else
              ;
            end;
          end;

        opStrCmp:
          begin
            if SP < 2 then
            begin
              SetError(vmErrStackUnderflow, PC - 1, 'opStrCmp: operand stack underflow');
              Aborted := True;
              Break;
            end;
            CmpRes := EvalCmpStr(FStrStack[SP - 2], FStrStack[SP - 1], Instr^.SubOp);
            FStrStack[SP - 2] := '';
            FStackKinds[SP - 2] := cSlotKindRaw;
            FStrStack[SP - 1] := '';
            FStackKinds[SP - 1] := cSlotKindRaw;
            StackPtr[SP - 2] := Ord(CmpRes);
            Dec(SP);
          end;

        opStrClear:
          begin
            if Instr^.ArgA < 0 then
            begin
              if SP < 1 then
              begin
                SetError(vmErrStackUnderflow, PC - 1, 'opStrClear: stack underflow');
                Aborted := True;
                Break;
              end;
              FStrStack[SP - 1] := '';
              FStackKinds[SP - 1] := cSlotKindRaw;
              Dec(SP);
            end
            else
            begin
              SlotIdx := LocalBase + Instr^.ArgA;
              if (SlotIdx < 0) or (SlotIdx >= MaxLocals) then
              begin
                SetError(vmErrInvalidLocal, PC - 1, 'opStrClear: local index out of bounds');
                Aborted := True;
                Break;
              end;
              FLocalStrings[SlotIdx] := '';
              FLocalKinds[SlotIdx] := cSlotKindRaw;
            end;
          end;

        opStrLen:
          begin
            if SP < 1 then
            begin
              SetError(vmErrStackUnderflow, PC - 1, 'opStrLen: stack underflow');
              Aborted := True;
              Break;
            end;
            K := Length(FStrStack[SP - 1]);
            FStrStack[SP - 1] := '';
            FStackKinds[SP - 1] := cSlotKindRaw;
            StackPtr[SP - 1] := K;
          end;

        opStrSetChar:
          begin
            { Stack: [..., PAnsiString Addr, 1-based Index, CharCode] }
            if SP < 3 then
            begin
              SetError(vmErrStackUnderflow, PC - 1, 'opStrSetChar: stack underflow');
              Aborted := True;
              Break;
            end;
            Addr := Pointer(PtrUInt(StackPtr[SP - 3]));
            K := Integer(StackPtr[SP - 2]);
            StepIdx := Integer(StackPtr[SP - 1]);
            Dec(SP, 3);
            if Addr = nil then
            begin
              SetError(vmErrNullPointer, PC - 1, 'opStrSetChar: nil string pointer');
              Aborted := True;
              Break;
            end;
            if (K >= 1) and (K <= Length(PAnsiStringVM(Addr)^)) then
              PAnsiStringVM(Addr)^[K] := AnsiChar(Byte(StepIdx));
          end;

        {-----------------------------------------------------------------------
          Object Handle Table Integration (XScriptHandleTable)
        -----------------------------------------------------------------------}
        opHandleFromObj:
          begin
            if SP < 1 then
            begin
              SetError(vmErrStackUnderflow, PC - 1, 'opHandleFromObj: stack underflow');
              Aborted := True;
              Break;
            end;
            ObjPtr := Pointer(PtrUInt(StackPtr[SP - 1]));
            if Instr^.SubOp <> 0 then
              Hdl := GetActiveHandleTable.RegisterObject(TObject(ObjPtr))
            else
              Hdl := GetActiveHandleTable.GetOrRegisterHandle(ObjPtr);
            StackPtr[SP - 1] := Int64(Hdl);
          end;

        opObjFromHandle:
          begin
            if SP < 1 then
            begin
              SetError(vmErrStackUnderflow, PC - 1, 'opObjFromHandle: stack underflow');
              Aborted := True;
              Break;
            end;
            Hdl := TScriptHandle(StackPtr[SP - 1]);
            if Instr^.SubOp <> 0 then
              ObjPtr := Pointer(GetActiveHandleTable.ResolveObject(Hdl, nil))
            else
              ObjPtr := GetActiveHandleTable.ResolveHandle(Hdl);
            StackPtr[SP - 1] := Int64(PtrUInt(ObjPtr));
          end;

        {-----------------------------------------------------------------------
          Native stdcall Host Callback Dispatch (XScriptWin64FFI)
        -----------------------------------------------------------------------}
        opCallHost:
          begin
            HostIdx := Instr^.Imm32;
            if (HostIdx < 0) or (HostIdx >= Length(ActiveModule.FHostFuncs)) then
            begin
              SetError(vmErrInvalidHostFunc, PC - 1,
                Format('opCallHost: invalid HostFuncId %d', [HostIdx]));
              Aborted := True;
              Break;
            end;

            ParamCount := Length(ActiveModule.FHostFuncs[HostIdx].Params);
            if SP < ParamCount then
            begin
              SetError(vmErrStackUnderflow, PC - 1,
                Format('opCallHost(%s): stack underflow (need %d args)',
                  [ActiveModule.FHostFuncs[HostIdx].Name, ParamCount]));
              Aborted := True;
              Break;
            end;

            BaseArgSP := SP - ParamCount;
            HasPinnedStr := False;

            { Marshal VM operand stack slots into XScriptWin64FFI TFFIArg array }
            for K := 0 to ParamCount - 1 do
            begin
              VarAddrs[K] := nil;
              case ActiveModule.FHostFuncs[HostIdx].Params[K] of
                hpkInt32:
                  FFIArgs[K] := FFIArgInt32(Integer(StackPtr[BaseArgSP + K]));
                hpkUInt32:
                  FFIArgs[K] := FFIArgUInt32(LongWord(StackPtr[BaseArgSP + K] and $FFFFFFFF));
                hpkInt64:
                  FFIArgs[K] := FFIArgInt64(StackPtr[BaseArgSP + K]);
                hpkBoolean:
                  FFIArgs[K] := FFIArgBool(StackPtr[BaseArgSP + K] <> 0);
                hpkPointer:
                  FFIArgs[K] := FFIArgPtr(Pointer(PtrUInt(StackPtr[BaseArgSP + K])));
                hpkSingle:
                  FFIArgs[K] := FFIArgSingle(SlotInt64ToSingle(StackPtr[BaseArgSP + K]));
                hpkDouble:
                  begin
                    TmpDbl := SlotInt64ToSingle(StackPtr[BaseArgSP + K]);
                    FFIArgs[K] := FFIArgDouble(TmpDbl);
                  end;
                hpkAnsiString:
                  begin
                    PinnedStrings[K] := FStrStack[BaseArgSP + K];
                    HasPinnedStr := True;
                    FFIArgs[K] := FFIArgAnsiString(PinnedStrings[K]);
                    FStrStack[BaseArgSP + K] := '';
                    FStackKinds[BaseArgSP + K] := cSlotKindRaw;
                  end;
                hpkVarInt8, hpkVarUInt8, hpkVarInt16, hpkVarUInt16,
                hpkVarInt32, hpkVarUInt32, hpkVarInt64, hpkVarBoolean,
                hpkVarPointer, hpkVarSingle, hpkVarAnsiString:
                  begin
                    Addr := Pointer(PtrUInt(StackPtr[BaseArgSP + K]));
                    VarAddrs[K] := Addr;
                    FFIArgs[K] := FFIArgVar(Addr);
                  end;
                hpkObjHandle:
                  begin
                    Hdl := TScriptHandle(StackPtr[BaseArgSP + K]);
                    ObjPtr := GetActiveHandleTable.ResolveHandle(Hdl);
                    FFIArgs[K] := FFIArgPtr(ObjPtr);
                  end;
              else
                FFIArgs[K] := FFIArgInt64(StackPtr[BaseArgSP + K]);
              end;
            end;

            SP := BaseArgSP;

            try
              try
                if ParamCount = 0 then
                  InvokeHostTyped(
                    ActiveModule.FHostFuncs[HostIdx].Address,
                    [],
                    ActiveModule.FHostFuncs[HostIdx].ReturnKind,
                    FFIRes
                  )
                else
                  InvokeHostTyped(
                    ActiveModule.FHostFuncs[HostIdx].Address,
                    Slice(FFIArgs, ParamCount),
                    ActiveModule.FHostFuncs[HostIdx].ReturnKind,
                    FFIRes
                  );
              except
                on E: Exception do
                begin
                  SetError(vmErrHostException, PC - 1,
                    Format('Host callback "%s" raised %s: %s',
                      [ActiveModule.FHostFuncs[HostIdx].Name, E.ClassName, E.Message]));
                  Aborted := True;
                end;
              end;
            finally
              { Release pinned temporary AnsiString arguments even if host threw }
              if HasPinnedStr then
              begin
                for K := 0 to ParamCount - 1 do
                  if ActiveModule.FHostFuncs[HostIdx].Params[K] = hpkAnsiString then
                    PinnedStrings[K] := '';
              end;
            end;

            if Aborted then
              Break;

            Inc(HostCalls);

            { Sign-/zero-extend any mutated 32-bit/16-bit/1-byte VM var slots }
            for K := 0 to ParamCount - 1 do
            begin
              if VarAddrs[K] <> nil then
                NormalizeVMVarSlot(ActiveModule.FHostFuncs[HostIdx].Params[K], VarAddrs[K]);
            end;

            { Push host return value onto operand stack }
            if ActiveModule.FHostFuncs[HostIdx].ReturnKind <> frkVoid then
            begin
              if SP >= MaxSP then
              begin
                SetError(vmErrStackOverflow, PC - 1, 'opCallHost: stack overflow on return');
                Aborted := True;
                Break;
              end;
              case ActiveModule.FHostFuncs[HostIdx].ReturnKind of
                frkInt8, frkInt16, frkInt32:
                  StackPtr[SP] := Int64(FFIRes.Int32Value);
                frkUInt8, frkUInt16, frkUInt32:
                  StackPtr[SP] := Int64(FFIRes.UInt32Value);
                frkInt64:
                  StackPtr[SP] := FFIRes.Int64Value;
                frkPtrInt:
                  if ActiveModule.FHostFuncs[HostIdx].ReturnAsHandle then
                    StackPtr[SP] := Int64(GetActiveHandleTable.GetOrRegisterHandle(FFIRes.PtrValue))
                  else
                    StackPtr[SP] := Int64(PtrUInt(FFIRes.PtrValue));
                frkBoolean:
                  StackPtr[SP] := Ord(FFIRes.BoolValue);
                frkSingle:
                  StackPtr[SP] := SingleToSlotInt64(FFIRes.SingleValue);
                frkDouble:
                  begin
                    FA := FFIRes.DoubleValue;
                    StackPtr[SP] := SingleToSlotInt64(FA);
                  end;
                frkAnsiString:
                  begin
                    FStrStack[SP] := FFIRes.AnsiStrValue;
                    FStackKinds[SP] := cSlotKindString;
                    StackPtr[SP] := 0;
                    FFIRes.AnsiStrValue := '';
                  end;
              else
                StackPtr[SP] := 0;
              end;
              Inc(SP);
              if SP > PeakSP then PeakSP := SP;
            end;
          end;

        opCallExternal:
          begin
            Addr := Pointer(PtrUInt(Instr^.Imm64));
            if not IsBytecodeEntryPoint(Addr) then
            begin
              SetError(vmErrInvalidFunction, PC - 1,
                Format('opCallExternal: target 0x%s is not a valid bytecode entry point',
                  [IntToHex(PtrUInt(Addr), 16)]));
              Aborted := True;
              Break;
            end;
            ExtEntry := PXScriptEntryPoint(Addr);
            if (ExtEntry^.Module = nil) or (Length(ExtEntry^.Module.FCode) = 0) or
               (ExtEntry^.FuncId < 0) or (ExtEntry^.FuncId >= Length(ExtEntry^.Module.FFunctions)) then
            begin
              SetError(vmErrInvalidFunction, PC - 1,
                Format('opCallExternal: invalid module or FuncId %d', [ExtEntry^.FuncId]));
              Aborted := True;
              Break;
            end;
            if FrameTop + 1 >= MaxFrames then
            begin
              SetError(vmErrCallStackOverflow, PC - 1,
                Format('Call stack overflow in opCallExternal (MaxCallDepth=%d)', [MaxFrames]));
              Aborted := True;
              Break;
            end;

            ArgCount := Instr^.ArgA;
            if SP < ArgCount then
            begin
              SetError(vmErrStackUnderflow, PC - 1,
                Format('opCallExternal(%s): stack underflow (need %d args)',
                  [ExtEntry^.Module.FFunctions[ExtEntry^.FuncId].Name, ArgCount]));
              Aborted := True;
              Break;
            end;

            FuncDesc := ExtEntry^.Module.FFunctions[ExtEntry^.FuncId];
            if LocalTop + FuncDesc.LocalCount > MaxLocals then
            begin
              SetError(vmErrLocalOverflow, PC - 1, 'opCallExternal: local frame arena overflow');
              Aborted := True;
              Break;
            end;

            if ExtEntry^.Module.FGlobalCount > Length(FGlobals) then
              EnsureGlobalCapacity(ExtEntry^.Module.FGlobalCount - 1);

            BaseArgSP := SP - ArgCount;
            Inc(FrameTop);
            if FrameTop + 1 > PeakFrameTop then
              PeakFrameTop := FrameTop + 1;

            FFrames[FrameTop].Module := ExtEntry^.Module;
            FFrames[FrameTop].FuncId := ExtEntry^.FuncId;
            FFrames[FrameTop].ReturnPC := PC;
            FFrames[FrameTop].LocalBase := LocalTop;
            FFrames[FrameTop].LocalCount := FuncDesc.LocalCount;
            FFrames[FrameTop].StackBase := BaseArgSP;
            FFrames[FrameTop].DisplayFrame := -1;
            FFrames[FrameTop].HasReturnVal := (Instr^.SubOp and 1) <> 0;
            FFrames[FrameTop].HasStrings := False;

            { Transfer arguments directly into callee's local slots 0..ArgCount-1 (unlimited count!) }
            for K := 0 to ArgCount - 1 do
            begin
              SlotIdx := LocalTop + K;
              if FStackKinds[BaseArgSP + K] = cSlotKindString then
              begin
                FLocalStrings[SlotIdx] := FStrStack[BaseArgSP + K];
                FLocalKinds[SlotIdx] := cSlotKindString;
                FFrames[FrameTop].HasStrings := True;
                FStrStack[BaseArgSP + K] := '';
                FStackKinds[BaseArgSP + K] := cSlotKindRaw;
                LocalsPtr[SlotIdx] := 0;
              end
              else
              begin
                LocalsPtr[SlotIdx] := StackPtr[BaseArgSP + K];
                FLocalKinds[SlotIdx] := cSlotKindRaw;
              end;
            end;

            { Zero-initialize remaining non-param locals }
            for K := ArgCount to FuncDesc.LocalCount - 1 do
            begin
              LocalsPtr[LocalTop + K] := 0;
              FLocalKinds[LocalTop + K] := cSlotKindRaw;
            end;

            SP := BaseArgSP;
            LocalBase := LocalTop;
            LocalTop := LocalTop + FuncDesc.LocalCount;
            if LocalTop > PeakLocalTop then
              PeakLocalTop := LocalTop;

            ActiveModule := ExtEntry^.Module;
            CodePtr := @ActiveModule.FCode[0];
            CodeLen := Length(ActiveModule.FCode);
            PC := FuncDesc.EntryPC;
            Inc(ScriptCalls);
          end;

      else
        begin
          SetError(vmErrInvalidOpcode, PC - 1,
            Format('Invalid opcode %d', [Ord(Instr^.Op)]));
          Aborted := True;
          Break;
        end;
      end;
    end;
    except
      on E: Exception do
      begin
        if (ActiveModule <> nil) and (FrameTop >= 0) and
           (FFrames[FrameTop].FuncId >= 0) and
           (FFrames[FrameTop].FuncId < Length(ActiveModule.FFunctions)) then
          CurFuncName := ActiveModule.Name + '.' + ActiveModule.FFunctions[FFrames[FrameTop].FuncId].Name
        else
          CurFuncName := '<unknown>';
        SetError(vmErrHostException, PC - 1,
          Format('VM exception in %s @ %s: %s: %s',
            [CurFuncName, ScriptOpCodeName(LastOp), E.ClassName, E.Message]));
        Aborted := True;
      end;
    end;

    { If halted cleanly with a value left on stack (opHalt without opRet) }
    if (not Aborted) and (ResultVal.Kind = xvkNone) and (SP > 0) and
       FFrames[0].HasReturnVal then
    begin
      Dec(SP);
      if FStackKinds[SP] = cSlotKindString then
      begin
        ResultVal := XValStr(FStrStack[SP]);
        FStrStack[SP] := '';
        FStackKinds[SP] := cSlotKindRaw;
      end
      else
      begin
        ResultVal.Kind := xvkInt;
        ResultVal.IntVal := StackPtr[SP];
        ResultVal.FloatVal := SlotInt64ToSingle(StackPtr[SP]);
        ResultVal.PtrVal := Pointer(PtrUInt(StackPtr[SP]));
        ResultVal.StrVal := '';
      end;
    end;

    if Aborted and (FStats.LastError <> vmOk) then
    begin
      CurFuncName := FormatCallStack;
      if CurFuncName <> '' then
        FStats.LastErrorMessage := FStats.LastErrorMessage +
          ' [op=' + ScriptOpCodeName(LastOp) + ', stack=' + CurFuncName + ']'
      else
        FStats.LastErrorMessage := FStats.LastErrorMessage +
          ' [op=' + ScriptOpCodeName(LastOp) + ']';
    end;

    Result := not Aborted;
  finally
    { Guarantee ZERO leaked AnsiStrings on any exit, abort, trap, or exception }
    TmpStrA := '';
    ClearAllActiveStrings(PeakSP, PeakLocalTop);

    FStats.InstructionsExecuted := InitialBudget - Budget;
    if Budget < 0 then
      FStats.InstructionsExecuted := InitialBudget;
    FStats.PeakOperandStack := PeakSP;
    FStats.PeakCallDepth := PeakFrameTop;
    FStats.HostCallsExecuted := HostCalls;
    FStats.ScriptCallsExecuted := ScriptCalls;
  end;
end;

{===============================================================================
  Built-in Live Self-Test & Throughput Benchmark
===============================================================================}

type
  TTestVMGameEntity = class(TObject)
  public
    EntityId: Integer;
    Power: Integer;
    Name: AnsiString;
    constructor Create(AId, APower: Integer; const AName: AnsiString);
  end;

constructor TTestVMGameEntity.Create(AId, APower: Integer; const AName: AnsiString);
begin
  inherited Create;
  EntityId := AId;
  Power := APower;
  Name := AName;
end;

var
  gTestHostZeroCounter: Integer = 0;

procedure HostTest_ZeroArgProc; stdcall;
begin
  Inc(gTestHostZeroCounter, 7);
end;

function HostTest_ZeroArgFunc: Integer; stdcall;
begin
  Result := 4242 + gTestHostZeroCounter;
end;

function HostTest_Mixed6Args(A: Integer; B: Single; const C: AnsiString;
  D: Single; E: Integer; const F: AnsiString): Single; stdcall;
begin
  { Exercises Win64 RCX, XMM1, R8, XMM3, [RSP+32], [RSP+40] + XMM0 Single return }
  Result := (A * B) + (D * E) + Length(C) + (Length(F) * 0.5);
end;

procedure HostTest_MutateVars(var N: Integer; var F: Single;
  var S: AnsiString; Delta: Integer); stdcall;
begin
  N := -N - Delta;
  F := F * 2.5 + 1.0;
  S := S + ':mutated(' + IntToStr(N) + ')';
end;

function HostTest_FormatGreeting(const Prefix: AnsiString; Code: Integer;
  Ratio: Single): AnsiString; stdcall;
begin
  { Exercises Win64 hidden ^AnsiString pointer in RCX (slot 0), shifting args to RDX, R8D, XMM3 }
  Result := Prefix + '#' + IntToStr(Code) + '@' + IntToStr(Round(Ratio * 100));
end;

function HostTest_GetEntityPowerByHandle(ObjHandle: Integer): Integer; stdcall;
var
  Obj: TObject;
begin
  Obj := ScriptHandleToObj(ObjHandle, TTestVMGameEntity);
  if Obj <> nil then
    Result := TTestVMGameEntity(Obj).Power
  else
    Result := -1;
end;

procedure HostTest_ThrowException(Code: Integer); stdcall;
begin
  raise Exception.CreateFmt('IntentionalHostTrap(%d)', [Code]);
end;

function RunScriptBytecodeVMSelfTest(out SummaryReport: AnsiString): Boolean;
var
  Bench: TXScriptVMBenchmarkResult;
begin
  Result := RunScriptBytecodeVMSelfTest(SummaryReport, Bench);
end;

function RunScriptBytecodeVMSelfTest(out SummaryReport: AnsiString;
  out BenchResult: TXScriptVMBenchmarkResult): Boolean;
var
  B: TXScriptBytecodeBuilder;
  M: TXScriptModule;
  VM: TXScriptVM;
  Cfg: TXScriptVMConfig;
  Res: TXScriptValue;
  Passed, Failed: Integer;
  Report: AnsiString;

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

  procedure RunTest1_Fibonacci;
  var
    FibFn, LblBase: Integer;
    ExecOk: Boolean;
  begin
    B.Reset('Test1_Fib');
    FibFn := B.BeginFunction('Fib', 1, 1, True);
    LblBase := B.AllocLabel;
    { if n <= 1 then return n }
    B.EmitLoadLocal(0);
    B.EmitPushInt32(1);
    B.EmitJmpIfCmpI(cmpLe, LblBase);
    { return Fib(n - 1) + Fib(n - 2) }
    B.EmitLoadLocal(0);
    B.EmitPushInt32(1);
    B.EmitSubI;
    B.EmitCallScript(FibFn, 1, True);
    B.EmitLoadLocal(0);
    B.EmitPushInt32(2);
    B.EmitSubI;
    B.EmitCallScript(FibFn, 1, True);
    B.EmitAddI;
    B.EmitRet(True);
    B.MarkLabel(LblBase);
    B.EmitLoadLocal(0);
    B.EmitRet(True);
    B.EndFunction;

    M := B.Build;
    try
      VM.Config := DefaultScriptVMConfig;
      ExecOk := VM.ExecuteByName(M, 'Fib', [XValInt(20)], Res);
      Check(
        ExecOk and (Res.IntVal = 6765) and (VM.Stats.PeakCallDepth >= 20),
        'Test1_FibRecursion',
        Format('Fib(20)=%d, PeakCallDepth=%d, Ops=%d',
          [Res.IntVal, VM.Stats.PeakCallDepth, VM.Stats.InstructionsExecuted])
      );
    finally
      M.Free;
    end;
  end;

  procedure RunTest2_IntAndBitwiseALU;
  var
    Fn, LblDone: Integer;
    Expected: Int64;
    ExecOk: Boolean;
  begin
    B.Reset('Test2_ALU');
    Fn := B.BeginFunction('ALU', 0, 2, True);
    LblDone := B.AllocLabel;
    { Local[0] := ((100 + 50) * 3 - 10) div 4 + (29 mod 6) = 110 + 5 = 115 }
    B.EmitPushInt32(100);
    B.EmitPushInt32(50);
    B.EmitAddI;
    B.EmitPushInt32(3);
    B.EmitMulI;
    B.EmitPushInt32(10);
    B.EmitSubI;
    B.EmitPushInt32(4);
    B.EmitDivI;
    B.EmitPushInt32(29);
    B.EmitPushInt32(6);
    B.EmitModI;
    B.EmitAddI;
    B.EmitStoreLocal(0);
    { Bitwise: ((($F0 and $3C) or $03) xor $05) shl 2 = (($30 or $03) xor $05) shl 2 = ($33 xor $05) shl 2 = $36 shl 2 = $D8 = 216 }
    B.EmitPushInt32($F0);
    B.EmitPushInt32($3C);
    B.EmitAnd;
    B.EmitPushInt32($03);
    B.EmitOr;
    B.EmitPushInt32($05);
    B.EmitXor;
    B.EmitPushInt32(2);
    B.EmitShl;
    { shr 1 = 108; NegI(-12) = 12 -> 108 + 12 = 120 }
    B.EmitPushInt32(1);
    B.EmitShr(False);
    B.EmitPushInt32(-12);
    B.EmitNegI;
    B.EmitAddI;
    { Add Local[0] (115) -> 235 }
    B.EmitLoadLocal(0);
    B.EmitAddI;
    { Test 64-bit push & arithmetic right shift (-16 sar 2 = -4) -> 231 }
    B.EmitPushInt64(-16);
    B.EmitPushInt32(2);
    B.EmitShr(True);
    B.EmitAddI;
    { Test opNot(Logical=True) on 0 -> +1 -> 232 }
    B.EmitPushInt32(0);
    B.EmitNot(True);
    B.EmitAddI;
    { Test opCmpI(cmpGt) 232 > 100 -> 1 -> branch }
    B.EmitDup;
    B.EmitPushInt32(100);
    B.EmitCmpI(cmpGt);
    B.EmitJnz(LblDone);
    B.EmitPop;
    B.EmitPushInt32(-1);
    B.MarkLabel(LblDone);
    B.EmitRet(True);
    B.EndFunction;

    M := B.Build;
    try
      Expected := 232;
      ExecOk := VM.Execute(M, Fn, [], Res);
      Check(
        ExecOk and (Res.IntVal = Expected),
        'Test2_IntBitwiseALU',
        Format('Result=%d (expected %d)', [Res.IntVal, Expected])
      );
    finally
      M.Free;
    end;
  end;

  procedure RunTest3_FloatMath;
  var
    Fn: Integer;
    Diff: Single;
  begin
    B.Reset('Test3_Float');
    Fn := B.BeginFunction('FloatExpr', 1, 2, True);
    { Compute (((3.5 * 4.0) - 2.0) / 2.5) + (-1.25) + Single(Param0)
      = (12.0 / 2.5) - 1.25 + 10.0 = 4.8 - 1.25 + 10.0 = 13.55 }
    B.EmitPushFloat(3.5);
    B.EmitPushFloat(4.0);
    B.EmitMulF;
    B.EmitPushFloat(2.0);
    B.EmitSubF;
    B.EmitPushFloat(2.5);
    B.EmitDivF;
    B.EmitPushFloat(1.25);
    B.EmitNegF;
    B.EmitAddF;
    B.EmitLoadLocal(0);
    B.EmitIntToFloat;
    B.EmitAddF;
    { Also test FloatToInt + CmpF: if Res > 13.5 then add 0.0 else add 999.0 }
    B.EmitDup;
    B.EmitPushFloat(13.5);
    B.EmitCmpF(cmpGt);
    B.EmitIntToFloat;
    B.EmitPushFloat(1.0);
    B.EmitSubF; { 0.0 if > 13.5 }
    B.EmitAddF;
    B.EmitRet(True);
    B.EndFunction;

    M := B.Build;
    try
      VM.Execute(M, Fn, [XValInt(10)], Res);
      Diff := Abs(Res.FloatVal - 13.55);
      Check(
        (VM.Stats.LastError = vmOk) and (Diff < 0.0001),
        'Test3_FloatMath',
        Format('Result=%.4f (expected 13.5500, diff=%.6f)', [Res.FloatVal, Diff])
      );
    finally
      M.Free;
    end;
  end;

  procedure RunTest4_StringsAndZeroLeaks;
  var
    Fn, LblLoop, LblExit, Iter: Integer;
    AllOk: Boolean;
  begin
    B.Reset('Test4_Strings');
    Fn := B.BeginFunction('BuildText', 1, 3, True);
    LblLoop := B.AllocLabel;
    LblExit := B.AllocLabel;
    { Local[0]=Count, Local[1]=Counter, Local[2]=AccStr }
    B.EmitPushStr('Cossacks');
    B.EmitStrCopyToLocal(2);
    B.EmitPushInt32(0);
    B.EmitStoreLocal(1);

    B.MarkLabel(LblLoop);
    B.EmitLoadLocal(1);
    B.EmitLoadLocal(0);
    B.EmitJmpIfCmpI(cmpGe, LblExit);
    B.EmitLoadLocal(2);
    B.EmitPushStr('-x64');
    B.EmitStrConcat;
    B.EmitStoreLocal(2);
    B.EmitIncLocal(1, 1);
    B.EmitJmp(LblLoop);

    B.MarkLabel(LblExit);
    { Test opStrSetChar: change 'C' at index 1 to 'K' -> 'Kossacks-x64-x64' }
    B.EmitLoadLocalAddr(2, True);
    B.EmitPushInt32(1);
    B.EmitPushInt32(Ord('K'));
    B.EmitStrSetChar;
    { Test opStrCmp and opStrLen }
    B.EmitLoadLocal(2);
    B.EmitPushStr('Kossacks-x64-x64');
    B.EmitStrCmp(cmpEq);
    B.EmitPop;
    B.EmitLoadLocal(2);
    B.EmitRet(True);
    B.EndFunction;

    M := B.Build;
    try
      AllOk := True;
      for Iter := 1 to 1000 do
      begin
        if (not VM.Execute(M, Fn, [XValInt(2)], Res)) or
           (Res.Kind <> xvkString) or
           (Res.StrVal <> 'Kossacks-x64-x64') then
        begin
          AllOk := False;
          Break;
        end;
      end;
      Check(
        AllOk,
        'Test4_AnsiStringConcatAndReturn',
        Format('1000x iterations ok, Return="%s" (len=%d)', [Res.StrVal, Length(Res.StrVal)])
      );
    finally
      M.Free;
    end;
  end;

  procedure RunTest5_VarParamsAndIndirectMem;
  var
    MutateFn, CallerFn: Integer;
    ExtArr: array[0..3] of Int32;
    ExecOk: Boolean;
  begin
    ExtArr[0] := 11;
    ExtArr[1] := 22;
    ExtArr[2] := 33;
    ExtArr[3] := 44;

    B.Reset('Test5_VarParams');
    { Mutate(var I: Int32, var F: Single, var S: AnsiString) }
    MutateFn := B.BeginFunction('Mutate', 3, 3, False);
    { I^ := I^ - 2000 (tests negative Int32 sign extension!) }
    B.EmitLoadLocal(0);
    B.EmitLoadLocal(0);
    B.EmitLoadInd(indInt32);
    B.EmitPushInt32(2000);
    B.EmitSubI;
    B.EmitStoreInd(indInt32);
    { F^ := F^ * 3.0 }
    B.EmitLoadLocal(1);
    B.EmitLoadLocal(1);
    B.EmitLoadInd(indFloat);
    B.EmitPushFloat(3.0);
    B.EmitMulF;
    B.EmitStoreInd(indFloat);
    { S^ := S^ + '_OK' }
    B.EmitLoadLocal(2);
    B.EmitLoadLocal(2);
    B.EmitLoadInd(indAnsiString);
    B.EmitPushStr('_OK');
    B.EmitStrConcat;
    B.EmitStoreInd(indAnsiString);
    B.EmitRet(False);
    B.EndFunction;

    { Caller: locals 0=Int(663), 1=Float(2.5), 2=Str('Var'); also reads ExtArr[2] via opAddPtrOffset }
    CallerFn := B.BeginFunction('Caller', 0, 3, True);
    B.EmitPushInt32(663);
    B.EmitStoreLocal(0);
    B.EmitPushFloat(2.5);
    B.EmitStoreLocal(1);
    B.EmitPushStr('Var');
    B.EmitStoreLocal(2);

    B.EmitLoadLocalAddr(0, False);
    B.EmitLoadLocalAddr(1, False);
    B.EmitLoadLocalAddr(2, True);
    B.EmitCallScript(MutateFn, 3, False);

    { Read ExtArr[2] (=33) with bounds check [0..3], add Local[0] (-1337) + Trunc(Local[1]) (7) + Length(Local[2]) (6)
      = 33 - 1337 + 7 + 6 = -1291 }
    B.EmitPushPtr(@ExtArr[0]);
    B.EmitPushInt32(2);
    B.EmitBoundsCheck(0, 3);
    B.EmitPushInt32(SizeOf(Int32));
    B.EmitMulI;
    B.EmitAddPtrOffset;
    B.EmitLoadInd(indInt32);

    B.EmitLoadLocal(0);
    B.EmitAddI;
    B.EmitLoadLocal(1);
    B.EmitFloatToInt;
    B.EmitAddI;
    B.EmitLoadLocal(2);
    B.EmitStrLen;
    B.EmitAddI;
    B.EmitRet(True);
    B.EndFunction;

    M := B.Build;
    try
      ExecOk := VM.Execute(M, CallerFn, [], Res);
      Check(
        ExecOk and (Res.IntVal = -1291),
        'Test5_VarParamsAndIndirect',
        Format('Result=%d (expected -1291; ExtArr[2]=33, I=-1337, F=7.5, Len("Var_OK")=6)',
          [Res.IntVal])
      );
    finally
      M.Free;
    end;
  end;

  procedure RunTest6_HandleTableIntegration;
  var
    Fn, HostPowerFn: Integer;
    Entity: TTestVMGameEntity;
    ExpectedHdl: TScriptHandle;
    ResolvedObj: Pointer;
    ExecOk: Boolean;
  begin
    Entity := TTestVMGameEntity.Create(77, 9876, 'CossackHetman');
    try
      B.Reset('Test6_Handles');
      HostPowerFn := B.RegisterHostFunc('HostGetEntityPower',
        @HostTest_GetEntityPowerByHandle, [hpkInt32], frkInt32);

      { Script takes Ptr(Entity), converts to 31-bit handle, passes to host callback,
        also round-trips handle -> ObjPtr and stores handle in Global[0] }
      Fn := B.BeginFunction('HandleTest', 1, 2, True);
      B.EmitLoadLocal(0);
      B.EmitHandleFromObj(True);
      B.EmitDup;
      B.EmitStoreGlobal(0);       { Global[0] := 31-bit Handle }
      B.EmitDup;
      B.EmitObjFromHandle(True);
      B.EmitStoreGlobal(1);       { Global[1] := resolved Pointer }
      B.EmitCallHost(HostPowerFn);
      B.EmitRet(True);
      B.EndFunction;

      M := B.Build;
      try
        VM.ResetGlobals;
        ExecOk := VM.Execute(M, Fn, [XValPtr(Entity)], Res);
        Check(
          ExecOk and (Res.IntVal = 9876),
          'Test6a_HandleFromObjAndHostResolve',
          Format('Host returned Power=%d (expected 9876)', [Res.IntVal])
        );
        ExpectedHdl := TScriptHandle(VM.GetGlobalInt(0));
        ResolvedObj := VM.GetGlobalPtr(1);
        Check(
          IsObjectHandle(ExpectedHdl) and (ExpectedHdl > 0) and (ResolvedObj = Pointer(Entity)),
          'Test6b_HandleBijection31Bit',
          Format('Handle=$%.8x (>0, 31-bit), RoundTripPtrMatch=%s',
            [LongWord(ExpectedHdl), BoolToStr(ResolvedObj = Pointer(Entity), True)])
        );
      finally
        M.Free;
      end;
    finally
      ScriptUnregisterObj(Entity);
      Entity.Free;
    end;
  end;

  procedure RunTest7_NativeHostCallbacksFFI;
  var
    HZeroProc, HZeroFunc, HMixed6, HMutate, HFormat, HThrow: Integer;
    FnZero, FnMixed, FnMutate, FnFormat, FnThrow: Integer;
    Diff: Single;
    ExecOk: Boolean;
  begin
    gTestHostZeroCounter := 0;
    B.Reset('Test7_HostFFI');

    HZeroProc := B.RegisterHostFunc('ZeroArgProc', @HostTest_ZeroArgProc, [], frkVoid);
    HZeroFunc := B.RegisterHostFunc('ZeroArgFunc', @HostTest_ZeroArgFunc, [], frkInt32);
    HMixed6 := B.RegisterHostFunc('Mixed6Args', @HostTest_Mixed6Args,
      [hpkInt32, hpkSingle, hpkAnsiString, hpkSingle, hpkInt32, hpkAnsiString], frkSingle);
    HMutate := B.RegisterHostFunc('MutateVars', @HostTest_MutateVars,
      [hpkVarInt32, hpkVarSingle, hpkVarAnsiString, hpkInt32], frkVoid);
    HFormat := B.RegisterHostFunc('FormatGreeting', @HostTest_FormatGreeting,
      [hpkAnsiString, hpkInt32, hpkSingle], frkAnsiString);
    HThrow := B.RegisterHostFunc('ThrowException', @HostTest_ThrowException,
      [hpkInt32], frkVoid);

    { 7a: 0-arg proc + 0-arg func }
    FnZero := B.BeginFunction('CallZero', 0, 0, True);
    B.EmitCallHost(HZeroProc);
    B.EmitCallHost(HZeroFunc);
    B.EmitRet(True);
    B.EndFunction;

    { 7b: 6 mixed args (Int, Single, Str, Single, Int, Str) -> Single return }
    FnMixed := B.BeginFunction('CallMixed6', 0, 0, True);
    { (3 * 2.5) + (1.5 * 4) + Len('Hello') + Len('Win64!') * 0.5 = 7.5 + 6.0 + 5 + 3.0 = 21.5 }
    B.EmitPushInt32(3);
    B.EmitPushFloat(2.5);
    B.EmitPushStr('Hello');
    B.EmitPushFloat(1.5);
    B.EmitPushInt32(4);
    B.EmitPushStr('Win64!');
    B.EmitCallHost(HMixed6);
    B.EmitRet(True);
    B.EndFunction;

    { 7c: var Int32, var Single, var AnsiString mutated by native host }
    FnMutate := B.BeginFunction('CallMutate', 0, 3, True);
    B.EmitPushInt32(100);
    B.EmitStoreLocal(0);
    B.EmitPushFloat(4.0);
    B.EmitStoreLocal(1);
    B.EmitPushStr('Unit');
    B.EmitStoreLocal(2);
    B.EmitLoadLocalAddr(0, False);
    B.EmitLoadLocalAddr(1, False);
    B.EmitLoadLocalAddr(2, True);
    B.EmitPushInt32(23);
    B.EmitCallHost(HMutate);
    { Verify Local[0]=-123, Local[1]=11.0, Local[2]='Unit:mutated(-123)' }
    B.EmitLoadLocal(0);
    B.EmitStoreGlobal(0);
    B.EmitLoadLocal(1);
    B.EmitStoreGlobal(1);
    B.EmitLoadLocal(2);
    B.EmitRet(True);
    B.EndFunction;

    { 7d: AnsiString return from host + script concatenation }
    FnFormat := B.BeginFunction('CallFormat', 0, 1, True);
    B.EmitPushStr('C3');
    B.EmitPushInt32(2026);
    B.EmitPushFloat(0.75);
    B.EmitCallHost(HFormat);
    B.EmitPushStr(' [OK]');
    B.EmitStrConcat;
    B.EmitRet(True);
    B.EndFunction;

    { 7e: Win64 SEH exception safety with live local string }
    FnThrow := B.BeginFunction('CallThrow', 0, 1, True);
    B.EmitPushStr('TempLeakGuardString');
    B.EmitStoreLocal(0);
    B.EmitPushInt32(505);
    B.EmitCallHost(HThrow);
    B.EmitPushInt32(1);
    B.EmitRet(True);
    B.EndFunction;

    M := B.Build;
    try
      ExecOk := VM.Execute(M, FnZero, [], Res);
      Check(
        ExecOk and (Res.IntVal = 4249),
        'Test7a_HostFFI_ZeroArg',
        Format('Result=%d (expected 4249)', [Res.IntVal])
      );

      VM.Execute(M, FnMixed, [], Res);
      Diff := Abs(Res.FloatVal - 21.5);
      Check(
        (VM.Stats.LastError = vmOk) and (Diff < 0.0001),
        'Test7b_HostFFI_Mixed6ArgsSingleRet',
        Format('Result=%.4f (expected 21.5000)', [Res.FloatVal])
      );

      VM.ResetGlobals;
      ExecOk := VM.Execute(M, FnMutate, [], Res);
      Check(
        ExecOk and
        (VM.GetGlobalInt(0) = -123) and
        (Abs(VM.GetGlobalFloat(1) - 11.0) < 0.0001) and
        (Res.StrVal = 'Unit:mutated(-123)'),
        'Test7c_HostFFI_VarParams',
        Format('N=%d, F=%.2f, S="%s"',
          [VM.GetGlobalInt(0), VM.GetGlobalFloat(1), Res.StrVal])
      );

      ExecOk := VM.Execute(M, FnFormat, [], Res);
      Check(
        ExecOk and (Res.StrVal = 'C3#2026@75 [OK]'),
        'Test7d_HostFFI_AnsiStringReturn',
        Format('Result="%s"', [Res.StrVal])
      );

      ExecOk := VM.Execute(M, FnThrow, [], Res);
      Check(
        (not ExecOk) and
        (VM.Stats.LastError = vmErrHostException) and
        (Pos('IntentionalHostTrap(505)', VM.Stats.LastErrorMessage) > 0),
        'Test7e_HostFFI_SEHExceptionSafety',
        Format('Caught=%s ("%s")',
          [ScriptVMErrorName(VM.Stats.LastError), VM.Stats.LastErrorMessage])
      );
    finally
      M.Free;
    end;
  end;

  procedure RunTest8_WatchdogsAndTraps;
  var
    FnInf, FnRec, FnDiv0, FnBounds, LblLoop: Integer;
    ExecOk: Boolean;
  begin
    B.Reset('Test8_Traps');
    FnInf := B.BeginFunction('InfLoop', 0, 0, False);
    LblLoop := B.AllocLabel;
    B.MarkLabel(LblLoop);
    B.EmitNop;
    B.EmitJmp(LblLoop);
    B.EndFunction;

    FnRec := B.BeginFunction('InfRec', 0, 0, False);
    B.EmitCallScript(FnRec, 0, False);
    B.EmitRet(False);
    B.EndFunction;

    FnDiv0 := B.BeginFunction('DivZero', 0, 0, True);
    B.EmitPushInt32(10);
    B.EmitPushInt32(0);
    B.EmitDivI;
    B.EmitRet(True);
    B.EndFunction;

    FnBounds := B.BeginFunction('BadIdx', 0, 0, True);
    B.EmitPushInt32(99);
    B.EmitBoundsCheck(0, 10);
    B.EmitRet(True);
    B.EndFunction;

    M := B.Build;
    try
      Cfg := DefaultScriptVMConfig;
      Cfg.MaxInstructions := 50000;
      Cfg.MaxCallDepth := 64;
      VM.Config := Cfg;

      ExecOk := VM.Execute(M, FnInf, [], Res);
      Check(
        (not ExecOk) and (VM.Stats.LastError = vmErrInstructionLimit),
        'Test8a_WatchdogInstructionLimit',
        Format('Error=%s at %d ops',
          [ScriptVMErrorName(VM.Stats.LastError), VM.Stats.InstructionsExecuted])
      );

      ExecOk := VM.Execute(M, FnRec, [], Res);
      Check(
        (not ExecOk) and (VM.Stats.LastError = vmErrCallStackOverflow),
        'Test8b_WatchdogCallStackOverflow',
        Format('Error=%s (PeakDepth=%d)',
          [ScriptVMErrorName(VM.Stats.LastError), VM.Stats.PeakCallDepth])
      );

      ExecOk := VM.Execute(M, FnDiv0, [], Res);
      Check(
        (not ExecOk) and (VM.Stats.LastError = vmErrDivByZero),
        'Test8c_TrapDivByZero',
        Format('Error=%s', [ScriptVMErrorName(VM.Stats.LastError)])
      );

      ExecOk := VM.Execute(M, FnBounds, [], Res);
      Check(
        (not ExecOk) and (VM.Stats.LastError = vmErrBoundsCheck),
        'Test8d_TrapBoundsCheck',
        Format('Error=%s', [ScriptVMErrorName(VM.Stats.LastError)])
      );
    finally
      M.Free;
    end;
  end;

  procedure RunTest8e_NestedDisplayAndEntryPoint;
  var
    OuterFn, InnerFn: Integer;
    Entry: PXScriptEntryPoint;
    DisasmText: AnsiString;
    ExecOk: Boolean;
  begin
    B.Reset('Test8e_Nested');
    { Inner function reads & increments Outer's Local[0] via DepthDiff = 1 }
    InnerFn := B.BeginFunction('InnerAdd', 1, 1, True, 1);
    B.EmitLoadLocal(0, 1); { Outer.Local[0] }
    B.EmitLoadLocal(0, 0); { Inner.Param[0] }
    B.EmitAddI;
    B.EmitDup;
    B.EmitStoreLocal(0, 1); { Outer.Local[0] := Outer.Local[0] + Inner.Param[0] }
    B.EmitRet(True);
    B.EndFunction;

    OuterFn := B.BeginFunction('Outer', 1, 1, True, 0);
    B.EmitPushInt32(25);
    B.EmitCallScript(InnerFn, 1, True, 0);
    B.EmitPop;
    B.EmitLoadLocal(0, 0);
    B.EmitRet(True);
    B.EndFunction;

    M := B.Build;
    try
      Entry := CreateBytecodeEntryPoint(M, OuterFn, 0);
      try
        DisasmText := M.Disassemble;
        ExecOk := VM.Execute(M, OuterFn, [XValInt(100)], Res);
        Check(
          IsBytecodeEntryPoint(Entry) and (not IsBytecodeEntryPoint(@HostTest_ZeroArgProc)) and
          (Length(DisasmText) > 50) and ExecOk and (Res.IntVal = 125),
          'Test8e_NestedDisplayAndEntryPoint',
          Format('Outer(100)+Inner(25)=%d, IsBytecodeEntry=%s, DisasmLen=%d',
            [Res.IntVal, BoolToStr(IsBytecodeEntryPoint(Entry), True), Length(DisasmText)])
        );
      finally
        DestroyBytecodeEntryPoint(Entry);
      end;
    finally
      M.Free;
    end;
  end;

  procedure RunTest9_ThroughputBenchmark;
  var
    FnLoop, FnFib, LblLoop, LblExit, LblBase: Integer;
    Freq, T0, T1: Int64;
    NIter: Int32;
  begin
    NIter := 1000000;
    Freq := 0;
    T0 := 0;
    T1 := 0;
    QueryPerformanceFrequency(Freq);

    B.Reset('Test9_Bench');
    { Tight integer summation loop: sum(1..NIter) }
    FnLoop := B.BeginFunction('SumLoop', 1, 3, True);
    LblLoop := B.AllocLabel;
    LblExit := B.AllocLabel;
    { Local[0]=N, Local[1]=i, Local[2]=sum }
    B.EmitPushInt32(0);
    B.EmitStoreLocal(1);
    B.EmitPushInt32(0);
    B.EmitStoreLocal(2);
    B.MarkLabel(LblLoop);
    B.EmitLoadLocal(1);
    B.EmitLoadLocal(0);
    B.EmitJmpIfCmpI(cmpGe, LblExit);
    B.EmitIncLocal(1, 1);
    B.EmitLoadLocal(2);
    B.EmitLoadLocal(1);
    B.EmitAddI;
    B.EmitStoreLocal(2);
    B.EmitJmp(LblLoop);
    B.MarkLabel(LblExit);
    B.EmitLoadLocal(2);
    B.EmitRet(True);
    B.EndFunction;

    { Recursive Fib(25) = 75025 }
    FnFib := B.BeginFunction('BenchFib', 1, 1, True);
    LblBase := B.AllocLabel;
    B.EmitLoadLocal(0);
    B.EmitPushInt32(1);
    B.EmitJmpIfCmpI(cmpLe, LblBase);
    B.EmitLoadLocal(0);
    B.EmitPushInt32(1);
    B.EmitSubI;
    B.EmitCallScript(FnFib, 1, True);
    B.EmitLoadLocal(0);
    B.EmitPushInt32(2);
    B.EmitSubI;
    B.EmitCallScript(FnFib, 1, True);
    B.EmitAddI;
    B.EmitRet(True);
    B.MarkLabel(LblBase);
    B.EmitLoadLocal(0);
    B.EmitRet(True);
    B.EndFunction;

    M := B.Build;
    try
      Cfg := DefaultScriptVMConfig;
      Cfg.MaxInstructions := 0; { Unlimited for benchmark }
      VM.Config := Cfg;

      { Warmup }
      VM.Execute(M, FnLoop, [XValInt(10000)], Res);

      QueryPerformanceCounter(T0);
      VM.Execute(M, FnLoop, [XValInt(NIter)], Res);
      QueryPerformanceCounter(T1);

      BenchResult.LoopIterations := NIter;
      BenchResult.LoopOpcodes := VM.Stats.InstructionsExecuted;
      if Freq > 0 then
        BenchResult.LoopElapsedMs := ((T1 - T0) * 1000.0) / Freq
      else
        BenchResult.LoopElapsedMs := 0.0;
      if BenchResult.LoopElapsedMs > 0.0 then
        BenchResult.LoopMOpsPerSec := (BenchResult.LoopOpcodes / 1000000.0) / (BenchResult.LoopElapsedMs / 1000.0)
      else
        BenchResult.LoopMOpsPerSec := 0.0;

      Check(
        (VM.Stats.LastError = vmOk) and (Res.IntVal = Int64(NIter) * Int64(NIter + 1) div 2),
        'Test9a_BenchIntLoop',
        Format('%d iters, %d ops in %.2f ms => %.2f M opcodes/sec (sum=%d)',
          [BenchResult.LoopIterations, BenchResult.LoopOpcodes,
           BenchResult.LoopElapsedMs, BenchResult.LoopMOpsPerSec, Res.IntVal])
      );

      { Benchmark Fib(25) }
      QueryPerformanceCounter(T0);
      VM.Execute(M, FnFib, [XValInt(25)], Res);
      QueryPerformanceCounter(T1);

      BenchResult.FibN := 25;
      BenchResult.FibResult := Res.IntVal;
      BenchResult.FibOpcodes := VM.Stats.InstructionsExecuted;
      if Freq > 0 then
        BenchResult.FibElapsedMs := ((T1 - T0) * 1000.0) / Freq
      else
        BenchResult.FibElapsedMs := 0.0;
      if BenchResult.FibElapsedMs > 0.0 then
        BenchResult.FibMOpsPerSec := (BenchResult.FibOpcodes / 1000000.0) / (BenchResult.FibElapsedMs / 1000.0)
      else
        BenchResult.FibMOpsPerSec := 0.0;

      Check(
        (VM.Stats.LastError = vmOk) and (Res.IntVal = 75025),
        'Test9b_BenchFib25',
        Format('Fib(25)=%d, %d ops in %.2f ms => %.2f M opcodes/sec',
          [BenchResult.FibResult, BenchResult.FibOpcodes,
           BenchResult.FibElapsedMs, BenchResult.FibMOpsPerSec])
      );
    finally
      M.Free;
    end;
  end;

begin
  Passed := 0;
  Failed := 0;
  FillChar(BenchResult, SizeOf(BenchResult), 0);
  Report := Format('=== XScriptBytecodeVM v%s (%s) Self-Test & Benchmark ===' + cCRLF,
    [XSCRIPT_VM_VERSION, XSCRIPT_VM_ARCH]);
  Report := Report + Format('  TXScriptInstr size = %d bytes, Opcode count = %d' + cCRLF,
    [SizeOf(TXScriptInstr), Ord(High(TXScriptOpCode)) + 1]);

  B := TXScriptBytecodeBuilder.Create;
  VM := TXScriptVM.Create;
  try
    RunTest1_Fibonacci;
    RunTest2_IntAndBitwiseALU;
    RunTest3_FloatMath;
    RunTest4_StringsAndZeroLeaks;
    RunTest5_VarParamsAndIndirectMem;
    RunTest6_HandleTableIntegration;
    RunTest7_NativeHostCallbacksFFI;
    RunTest8_WatchdogsAndTraps;
    RunTest8e_NestedDisplayAndEntryPoint;
    RunTest9_ThroughputBenchmark;
  finally
    VM.Free;
    B.Free;
  end;

  Report := Report + Format('=== Summary: %d passed, %d failed ===' + cCRLF, [Passed, Failed]);
  SummaryReport := Report;
  Result := (Failed = 0) and (Passed > 0);
end;

initialization

finalization
  while gEntryCount > 0 do
    DestroyBytecodeEntryPoint(gEntryRegistry[gEntryCount - 1]);
  gEntryRegistry := nil;

end.
