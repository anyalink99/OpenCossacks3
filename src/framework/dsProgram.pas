unit dsProgram;

interface

uses Types, dsBase{$IFDEF CPUX86_64}{$IFDEF FPC}, XScriptBytecodeVM{$ENDIF}{$ENDIF};

type
  TDSProgram = class;

  TDSProgramBlock = class(TDSTypeCompileBase) // @size $68
  public
    Blocks: TDSBaseObjectList; // @offset $60
    OwningProgram: TDSProgram; // @offset $64
    constructor Create(const AName: AnsiString; AFlags: TDSOptions;
      AParent: TDSBaseObject); override; // @addr $51CB88 @slot $10
    constructor CreateInitialize(AParent: TDSBaseObject; AProgram: TDSProgram); // @addr $51CBE4
    destructor Destroy; override; // @addr $51CC38
    function CreateBlock: TDSProgramBlock; // @addr $51CD14
    function GetBlockByIndex(Index: Integer): TDSProgramBlock; // @addr $51CC80
    function GetBlocksCount: Integer; // @addr $51CC94
    function Category: TDSCategory; override; // @addr $51CC74 @slot $18
    function ToString: AnsiString; override; // @addr $51CCE4 @slot $1C
    procedure EditClose; override; // @addr $51CC78 @slot $20
    function GetSize: Integer; override; // @addr $51CC7C @slot $08
    function IsAssignable(Other: TDSTypeBase): Boolean; override; // @addr $51CC9C @slot $28
    procedure NotifyEvent(Event: TDSNotifyEvent; Symbol: TDSBaseObject); override; // @addr $51CCA0 @slot $0C
    function CreateArrayType(const AName: AnsiString; AFlags: TDSOptions;
      LowerBound, UpperBound: Integer; ElementType: TDSTypeBase): TDSTypeBase; override; // @addr $51CD40 @slot $3C
    function CreateClassType(const AName: AnsiString; AFlags: TDSOptions;
      Alignment: TDSTypePackedSize; BaseClass: TDSTypeBase): TDSTypeBase; override; // @addr $51CE0C @slot $40
    function CreateConstant(const AName: AnsiString; AFlags: TDSOptions;
      AType: TDSTypeBase; Value: Variant): TDSConstant; override; // @addr $51CE64 @slot $38
    function CreateSubProgram(const AName: AnsiString; AReturnType: TDSTypeBase;
      Kind: TDSFunctionMode): TDSTypeCompileBase; override; // @addr $51CF08 @slot $44
    function CreateVariable(const AName: AnsiString; AFlags: TDSOptions;
      AType: TDSTypeBase; AIndirection: Integer; Location: TPoint): TDSVariable; override; // @addr $51CF88 @slot $2C
    function GetCurrentFunction: TDSFunction; // @unbound
    function GetValue(const AName: AnsiString; var AType: TDSTypeBase; var Value: Variant): Boolean; // @unbound
    function SetValue(const AName: AnsiString; const Value: Variant): Boolean; // @unbound
    function _AddRef: Integer; stdcall; // @unbound
    function _Release: Integer; stdcall; // @unbound
    function QueryInterface({$IFDEF FPC}constref{$ELSE}const{$ENDIF} IID: TGUID; out Obj): HResult; stdcall; // @unbound
    procedure OnBreakpoint(Frame: TDSAddress; Line, Column: Integer); stdcall; // @addr $51D010
    procedure OnEnterFunction(Frame: TDSAddress); stdcall; // @addr $51D0C4
    procedure OnExitFunction(Frame: TDSAddress); stdcall; // @addr $51D174
    procedure AddBlock(Block: TDSProgramBlock); virtual; // @addr $51CC68 @slot $58
  end;

  TDSProgram = class(TDSTypeCompileBase) // @size $80
  public
    DebugOwner: TObject; // @offset $60
    MainBlock: TDSProgramBlock; // @offset $64
    CurrentBlock: TDSProgramBlock; // @offset $68
    EnclosingProgram: TDSProgram; // @offset $6C
    Depth: Integer; // @offset $70
    ResultVariable: TDSVariable; // @offset $74
    VariablesSize: Integer; // @offset $78
    ArgumentsSize: Integer; // @offset $7C
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    FBytecodeEntry: PXScriptEntryPoint;
    FBytecodeModule: TXScriptModule;
    procedure AttachBytecodeEntry(AEntry: PXScriptEntryPoint; AOwnedModule: TXScriptModule);
    procedure ClearBytecodeEntry;
    {$ENDIF}{$ENDIF}
    constructor Create(const AName: AnsiString; AFlags: TDSOptions;
      AParent: TDSBaseObject); override; // @addr $51D224 @slot $10
    constructor CreateInitialize(const AName: AnsiString; AFlags: TDSOptions;
      AParent: TDSBaseObject; AReturnType: TDSTypeBase; Kind: TDSFunctionMode;
      AEnclosingProgram: TDSProgram); // @addr $51D350
    destructor Destroy; override; // @addr $51D3BC
    function GetLevel: Integer; override; // @addr $51D3F8 @slot $04
    function CreateVariable(const AName: AnsiString; AFlags: TDSOptions;
      AType: TDSTypeBase; AIndirection: Integer; Location: TPoint): TDSVariable; override; // @addr $51D3FC @slot $2C
    procedure NotifyEvent(Event: TDSNotifyEvent; Symbol: TDSBaseObject); override; // @addr $51D448 @slot $0C
    function GetLevel0Program: TDSProgram; // @addr $51D710
    procedure Evaluate; // @addr $51D464
    procedure SetArgumentsSize(Value: Integer); // @addr $51D47C
    procedure SetVariablesSize(Value: Integer); // @addr $51D480
    procedure EditClose; override; // @addr $51D484 @slot $20
    function OpenBlock: TDSProgramBlock; // @addr $51D4F0
    function CloseBlock: TDSProgramBlock; // @addr $51D504
    function SearchObject(const AName: AnsiString; Kind: TDSCategory;
      LocalOnly: Boolean): TDSBaseObject; override; // @addr $51D518 @slot $24
    function CreateArrayType(const AName: AnsiString; AFlags: TDSOptions;
      LowerBound, UpperBound: Integer; ElementType: TDSTypeBase): TDSTypeBase; override; // @addr $51D594 @slot $3C
    function CreateClassType(const AName: AnsiString; AFlags: TDSOptions;
      Alignment: TDSTypePackedSize; BaseClass: TDSTypeBase): TDSTypeBase; override; // @addr $51D65C @slot $40
    function CreateConstant(const AName: AnsiString; AFlags: TDSOptions;
      AType: TDSTypeBase; Value: Variant): TDSConstant; override; // @addr $51D694 @slot $38
    function CreateSubProgram(const AName: AnsiString; AReturnType: TDSTypeBase;
      Kind: TDSFunctionMode): TDSTypeCompileBase; override; // @addr $51D4BC @slot $44
  end;

{$IFDEF CPUX86_64}{$IFDEF FPC}
const
  cScriptCrossModuleMaxArgs = 16;

procedure LogScriptVMDiagnostic(const Msg: AnsiString);
function IsNativeImageCodeAddress(Addr: Pointer): Boolean;
function ExecuteBytecodeEntryPointRaw(Entry: Pointer; const RawArgs: array of Pointer;
  out ResultVal: TXScriptValue; const CallerTag: AnsiString = ''): Boolean;
function ExecuteBytecodeEntryPoint(Entry: Pointer; const RawArgs: array of Pointer;
  const CallerTag: AnsiString = ''): Boolean;
function GetCrossModuleCallTrampoline(ArgCount: Integer): Pointer;
{$ENDIF}{$ENDIF}

implementation

uses dsTypeArray, dsTypeClass, dsDebugger{$IFDEF CPUX86_64}{$IFDEF FPC}, SysUtils, XScriptJIT64{$IFNDEF LINUX}, XErrorReport{$ENDIF}{$ENDIF}{$ENDIF};

{$IFDEF CPUX86_64}{$IFDEF FPC}
const
  cGetModuleHandleExFlagUnchangedRefCount = LongWord($00000002);
  cGetModuleHandleExFlagFromAddress       = LongWord($00000004);
  cScriptVMPoolCapacity                   = 16;
  cScriptVMMaxDiagLogs                    = 50;
  cScriptVMMaxTraceLogs                   = 65536;
  cScriptVMDiagLogFile                    = 'cossacks64_script_vm.log';
  cGenericWrite                           = LongWord($40000000);
  cFileShareReadWrite                     = LongWord($00000003);
  cOpenAlways                             = LongWord(4);
  cFileAttributeNormal                    = LongWord($00000080);
  cFileEnd                                = LongWord(2);
  cInvalidHandleValue                     = PtrInt(-1);

procedure Kernel32_OutputDebugStringA(lpOutputString: PAnsiChar); stdcall;
  external 'kernel32.dll' name 'OutputDebugStringA';
function Kernel32_GetModuleHandleExA(dwFlags: LongWord; lpModuleName: Pointer;
  var phModule: PtrUInt): LongBool; stdcall;
  external 'kernel32.dll' name 'GetModuleHandleExA';
function Kernel32_CreateFileA(lpFileName: PAnsiChar; dwDesiredAccess, dwShareMode: LongWord;
  lpSecurityAttributes: Pointer; dwCreationDisposition, dwFlagsAndAttributes: LongWord;
  hTemplateFile: THandle): THandle; stdcall;
  external 'kernel32.dll' name 'CreateFileA';
function Kernel32_SetFilePointer(hFile: THandle; lDistanceToMove: LongInt;
  lpDistanceToMoveHigh: Pointer; dwMoveMethod: LongWord): LongWord; stdcall;
  external 'kernel32.dll' name 'SetFilePointer';
function Kernel32_WriteFile(hFile: THandle; lpBuffer: Pointer; nNumberOfBytesToWrite: LongWord;
  var lpNumberOfBytesWritten: LongWord; lpOverlapped: Pointer): LongBool; stdcall;
  external 'kernel32.dll' name 'WriteFile';
function Kernel32_CloseHandle(hObject: THandle): LongBool; stdcall;
  external 'kernel32.dll' name 'CloseHandle';
function Kernel32_GetEnvironmentVariableA(lpName, lpBuffer: PAnsiChar;
  nSize: LongWord): LongWord; stdcall;
  external 'kernel32.dll' name 'GetEnvironmentVariableA';

var
  gScriptVMPoolLock: TRTLCriticalSection;
  gScriptVMPoolLockReady: Boolean = False;
  gScriptVMPool: array[0..cScriptVMPoolCapacity - 1] of TXScriptVM;
  gScriptVMPoolCount: Integer = 0;
  gTrackedThreadVMs: array of TXScriptVM;
  gTrackedThreadVMCount: Integer = 0;
  gScriptVMDiagCount: Integer = 0;
  gScriptVMTraceChecked: Boolean = False;
  gScriptVMTraceEnabled: Boolean = False;
  gScriptVMMaxOpsChecked: Boolean = False;
  gScriptVMMaxOpsOverride: Int64 = XSCRIPT_DEFAULT_MAX_INSTRUCTIONS;

threadvar
  gThreadScriptVM: TXScriptVM;
  gThreadScriptVMInUse: Boolean;

function GetConfiguredScriptMaxOps: Int64;
var
  Buf: array[0..63] of AnsiChar;
  Len: LongWord;
  Parsed: Int64;
begin
  if not gScriptVMMaxOpsChecked then
  begin
    gScriptVMMaxOpsOverride := XSCRIPT_DEFAULT_MAX_INSTRUCTIONS;
    Buf[0] := #0;
    Len := Kernel32_GetEnvironmentVariableA('COSSACKS_SCRIPT_MAX_OPS', @Buf[0], SizeOf(Buf));
    if (Len > 0) and TryStrToInt64(AnsiString(PAnsiChar(@Buf[0])), Parsed) and (Parsed >= 0) then
      gScriptVMMaxOpsOverride := Parsed;
    gScriptVMMaxOpsChecked := True;
  end;
  Result := gScriptVMMaxOpsOverride;
end;

function IsScriptVMTraceEnabled: Boolean;
var
  Buf: array[0..31] of AnsiChar;
  Len: LongWord;
begin
  if not gScriptVMTraceChecked then
  begin
    Buf[0] := #0;
    Len := Kernel32_GetEnvironmentVariableA('COSSACKS_SCRIPT_TRACE', @Buf[0], SizeOf(Buf));
    gScriptVMTraceEnabled := (Len > 0) and (Buf[0] <> '0');
    gScriptVMTraceChecked := True;
  end;
  Result := gScriptVMTraceEnabled;
end;

procedure AppendScriptVMDiagFile(const Line: AnsiString);
var
  H: THandle;
  Written: LongWord;
begin
  if Length(Line) = 0 then
    Exit;
  try
    H := Kernel32_CreateFileA(
      PAnsiChar(cScriptVMDiagLogFile),
      cGenericWrite,
      cFileShareReadWrite,
      nil,
      cOpenAlways,
      cFileAttributeNormal,
      0
    );
    if PtrInt(H) <> cInvalidHandleValue then
    begin
      try
        Kernel32_SetFilePointer(H, 0, nil, cFileEnd);
        Written := 0;
        Kernel32_WriteFile(H, PAnsiChar(Line), LongWord(Length(Line)), Written, nil);
      finally
        Kernel32_CloseHandle(H);
      end;
    end;
  except
    { Never let diagnostic file I/O disturb script execution }
  end;
end;

procedure LogScriptVMDiagnostic(const Msg: AnsiString);
var
  CountNow, MaxLogs: Integer;
  Line: AnsiString;
begin
  if IsScriptVMTraceEnabled then
    MaxLogs := cScriptVMMaxTraceLogs
  else
    MaxLogs := cScriptVMMaxDiagLogs;

  if gScriptVMPoolLockReady then
  begin
    EnterCriticalSection(gScriptVMPoolLock);
    try
      Inc(gScriptVMDiagCount);
      CountNow := gScriptVMDiagCount;
      if CountNow <= MaxLogs then
      begin
        Line := '[XScriptVM64] ' + Msg + #13#10;
        Kernel32_OutputDebugStringA(PAnsiChar(Line));
        AppendScriptVMDiagFile(Line);
      end
      else if CountNow = MaxLogs + 1 then
      begin
        Line := '[XScriptVM64] Diagnostic log limit reached; suppressing further messages.' + #13#10;
        Kernel32_OutputDebugStringA(PAnsiChar(Line));
        AppendScriptVMDiagFile(Line);
      end;
    finally
      LeaveCriticalSection(gScriptVMPoolLock);
    end;
  end
  else
  begin
    Inc(gScriptVMDiagCount);
    CountNow := gScriptVMDiagCount;
    if CountNow <= MaxLogs then
    begin
      Line := '[XScriptVM64] ' + Msg + #13#10;
      Kernel32_OutputDebugStringA(PAnsiChar(Line));
      AppendScriptVMDiagFile(Line);
    end;
  end;
end;

function IsNativeImageCodeAddress(Addr: Pointer): Boolean;
var
  ModHandle: PtrUInt;
begin
  Result := False;
  if Addr = nil then
    Exit;
  ModHandle := 0;
  Result := Kernel32_GetModuleHandleExA(
    cGetModuleHandleExFlagFromAddress or cGetModuleHandleExFlagUnchangedRefCount,
    Addr,
    ModHandle
  ) and (ModHandle <> 0);
end;

function AcquireScriptVM: TXScriptVM;
var
  Cfg: TXScriptVMConfig;
  NewCap: Integer;
begin
  { Lock-free fast path: reuse current thread's cached VM (zero EnterCriticalSection!) }
  if (gThreadScriptVM <> nil) and (not gThreadScriptVMInUse) then
  begin
    gThreadScriptVMInUse := True;
    Result := gThreadScriptVM;
    Exit;
  end;

  Result := nil;
  if gScriptVMPoolLockReady then
  begin
    EnterCriticalSection(gScriptVMPoolLock);
    try
      if gScriptVMPoolCount > 0 then
      begin
        Dec(gScriptVMPoolCount);
        Result := gScriptVMPool[gScriptVMPoolCount];
        gScriptVMPool[gScriptVMPoolCount] := nil;
      end;
    finally
      LeaveCriticalSection(gScriptVMPoolLock);
    end;
  end;
  if Result = nil then
  begin
    Cfg := DefaultScriptVMConfig;
    Cfg.MaxInstructions := GetConfiguredScriptMaxOps;
    Result := TXScriptVM.Create(Cfg);
  end;

  { Cache first VM acquired on this thread for subsequent lock-free ticks }
  if gThreadScriptVM = nil then
  begin
    gThreadScriptVM := Result;
    gThreadScriptVMInUse := True;
    if gScriptVMPoolLockReady then
    begin
      EnterCriticalSection(gScriptVMPoolLock);
      try
        if gTrackedThreadVMCount >= Length(gTrackedThreadVMs) then
        begin
          NewCap := Length(gTrackedThreadVMs) * 2;
          if NewCap < 8 then
            NewCap := 8;
          SetLength(gTrackedThreadVMs, NewCap);
        end;
        gTrackedThreadVMs[gTrackedThreadVMCount] := Result;
        Inc(gTrackedThreadVMCount);
      finally
        LeaveCriticalSection(gScriptVMPoolLock);
      end;
    end;
  end;
end;

procedure ReleaseScriptVM(VM: TXScriptVM);
var
  Stored: Boolean;
begin
  if VM = nil then
    Exit;
  { Lock-free fast path: release current thread's cached VM }
  if VM = gThreadScriptVM then
  begin
    gThreadScriptVMInUse := False;
    Exit;
  end;
  Stored := False;
  if gScriptVMPoolLockReady then
  begin
    EnterCriticalSection(gScriptVMPoolLock);
    try
      if gScriptVMPoolCount < cScriptVMPoolCapacity then
      begin
        gScriptVMPool[gScriptVMPoolCount] := VM;
        Inc(gScriptVMPoolCount);
        Stored := True;
      end;
    finally
      LeaveCriticalSection(gScriptVMPoolLock);
    end;
  end;
  if not Stored then
    VM.Free;
end;

procedure ShutdownScriptVMPool;
var
  I: Integer;
begin
  gThreadScriptVM := nil;
  gThreadScriptVMInUse := False;
  if not gScriptVMPoolLockReady then
    Exit;
  EnterCriticalSection(gScriptVMPoolLock);
  try
    for I := 0 to gScriptVMPoolCount - 1 do
    begin
      gScriptVMPool[I].Free;
      gScriptVMPool[I] := nil;
    end;
    gScriptVMPoolCount := 0;
    for I := 0 to gTrackedThreadVMCount - 1 do
    begin
      gTrackedThreadVMs[I].Free;
      gTrackedThreadVMs[I] := nil;
    end;
    gTrackedThreadVMCount := 0;
    gTrackedThreadVMs := nil;
  finally
    LeaveCriticalSection(gScriptVMPoolLock);
  end;
  gScriptVMPoolLockReady := False;
  DoneCriticalSection(gScriptVMPoolLock);
end;

var
  gScriptJITChecked: Boolean = False;
  gScriptJITEnabled: Boolean = True;

function IsScriptJITEnabled: Boolean;
var
  Buf: array[0..31] of AnsiChar;
  Len: LongWord;
begin
  if not gScriptJITChecked then
  begin
    Buf[0] := #0;
    Len := Kernel32_GetEnvironmentVariableA('COSSACKS_NO_JIT', @Buf[0], SizeOf(Buf));
    gScriptJITEnabled := not ((Len > 0) and (Buf[0] = '1'));
    gScriptJITChecked := True;
  end;
  Result := gScriptJITEnabled;
end;

function ExecuteVMOrJIT(VM: TXScriptVM; Module: TXScriptModule; FuncId: Integer;
  const Args: array of TXScriptValue; out ResultVal: TXScriptValue): Boolean;
begin
  if IsScriptJITEnabled then
    Result := GlobalScriptJIT64.ExecuteJIT(VM, Module, FuncId, Args, ResultVal)
  else
    Result := VM.Execute(Module, FuncId, Args, ResultVal);
end;

{$IFNDEF LINUX}
{ Where a script failed, for the in-game error panel. Compiled script modules
  are named unnamed<number>, which tells a player nothing, so those are left out. }
function ScriptErrorPlace(const CallerTag, ModuleName, FuncName: AnsiString): AnsiString;
begin
  Result := CallerTag;
  if (Copy(ModuleName, 1, 7) <> 'unnamed') and (ModuleName <> '') then
  begin
    if Result <> '' then
      Result := Result + ' -> ';
    Result := Result + ModuleName + '.' + FuncName;
  end
  else if (Result = '') then
    Result := FuncName;
end;

{ The error text for the in-game panel and the log: where in the script,
  the source line, what went wrong. }
function ScriptErrorDetail(const CallerTag: AnsiString; EP: PXScriptEntryPoint;
  const FuncName: AnsiString; VM: TXScriptVM): AnsiString;
var
  Src: AnsiString;
begin
  Result := 'Script: ' + ScriptErrorPlace(CallerTag, EP^.Module.Name, FuncName) + #13#10;
  Src := '';
  if VM.Stats.LastErrorModule is TXScriptModule then
    Src := TXScriptModule(VM.Stats.LastErrorModule).DescribeSourceAt(VM.Stats.LastErrorPC);
  if Src <> '' then
    Result := Result + 'At script ' + Src + #13#10;
  Result := Result + VM.Stats.LastErrorMessage + #13#10 +
    '(' + ScriptVMErrorName(VM.Stats.LastError) + ' @ PC ' + IntToStr(VM.Stats.LastErrorPC) + ')';
end;
{$ENDIF}

function ExecuteBytecodeEntryPointRaw(Entry: Pointer; const RawArgs: array of Pointer;
  out ResultVal: TXScriptValue; const CallerTag: AnsiString): Boolean;
var
  EP: PXScriptEntryPoint;
  VM: TXScriptVM;
  FixedArgs: array[0..15] of TXScriptValue;
  VMArgs: array of TXScriptValue;
  ArgCnt, I: Integer;
  FuncName: AnsiString;
  TraceOn: Boolean;
begin
  Result := False;
  ResultVal.Kind := xvkNone;
  ResultVal.IntVal := 0;
  ResultVal.FloatVal := 0.0;
  ResultVal.PtrVal := nil;
  if Pointer(ResultVal.StrVal) <> nil then
    ResultVal.StrVal := '';

  if not IsBytecodeEntryPoint(Entry) then
    Exit;

  EP := PXScriptEntryPoint(Entry);
  if (EP^.Module = nil) or (EP^.FuncId < 0) or (EP^.FuncId >= EP^.Module.FunctionCount) then
  begin
    LogScriptVMDiagnostic(
      'Invalid bytecode entry descriptor in ' + CallerTag +
      ' (FuncId=' + IntToStr(EP^.FuncId) + ')'
    );
    Exit;
  end;

  ArgCnt := Length(RawArgs);
  if gScriptVMTraceChecked then
    TraceOn := gScriptVMTraceEnabled
  else
    TraceOn := IsScriptVMTraceEnabled;

  VM := AcquireScriptVM;
  try
    if TraceOn then
    begin
      FuncName := EP^.Module.GetFunctionDesc(EP^.FuncId).Name;
      LogScriptVMDiagnostic(
        'TRACE ENTER ' + CallerTag + ' -> "' + EP^.Module.Name + '.' + FuncName +
        '" (argc=' + IntToStr(ArgCnt) + ')'
      );
    end;

    { Zero-heap-allocation dispatch for 0..16 arguments (native x86-64 JIT when COSSACKS_JIT=1) }
    if ArgCnt = 0 then
      Result := ExecuteVMOrJIT(VM, EP^.Module, EP^.FuncId, [], ResultVal)
    else if ArgCnt <= 16 then
    begin
      for I := 0 to ArgCnt - 1 do
      begin
        FixedArgs[I].Kind := xvkPtr;
        FixedArgs[I].IntVal := Int64(PtrUInt(RawArgs[I]));
        FixedArgs[I].FloatVal := 0.0;
        FixedArgs[I].PtrVal := RawArgs[I];
        FixedArgs[I].StrVal := '';
      end;
      Result := ExecuteVMOrJIT(VM, EP^.Module, EP^.FuncId, Slice(FixedArgs, ArgCnt), ResultVal);
    end
    else
    begin
      SetLength(VMArgs, ArgCnt);
      for I := 0 to ArgCnt - 1 do
        VMArgs[I] := XValPtr(RawArgs[I]);
      Result := ExecuteVMOrJIT(VM, EP^.Module, EP^.FuncId, VMArgs, ResultVal);
    end;

    if not Result then
    begin
      FuncName := EP^.Module.GetFunctionDesc(EP^.FuncId).Name;
      LogScriptVMDiagnostic(
        'VM runtime error in ' + CallerTag + ' -> "' + EP^.Module.Name + '.' + FuncName +
        '" [' + ScriptVMErrorName(VM.Stats.LastError) +
        ' @ PC ' + IntToStr(VM.Stats.LastErrorPC) +
        ', ops=' + IntToStr(VM.Stats.InstructionsExecuted) + ']: ' +
        VM.Stats.LastErrorMessage
      );
      {$IFNDEF LINUX}
      ErrReport(esScript, 'Script "' + CallerTag + '" stopped with an error',
        ScriptErrorDetail(CallerTag, EP, FuncName, VM), CallerTag);
      {$ENDIF}
    end
    else if TraceOn then
    begin
      FuncName := EP^.Module.GetFunctionDesc(EP^.FuncId).Name;
      LogScriptVMDiagnostic(
        'TRACE EXIT ' + CallerTag + ' -> "' + EP^.Module.Name + '.' + FuncName +
        '" (ops=' + IntToStr(VM.Stats.InstructionsExecuted) +
        ', hostCalls=' + IntToStr(VM.Stats.HostCallsExecuted) +
        ', scriptCalls=' + IntToStr(VM.Stats.ScriptCallsExecuted) + ')'
      );
    end;
  finally
    ReleaseScriptVM(VM);
  end;
end;

function ExecuteBytecodeEntryPoint(Entry: Pointer; const RawArgs: array of Pointer;
  const CallerTag: AnsiString): Boolean;
var
  IgnoredResult: TXScriptValue;
begin
  Result := ExecuteBytecodeEntryPointRaw(Entry, RawArgs, IgnoredResult, CallerTag);
end;

function XScriptCrossModuleDispatch(Entry: Pointer; const RawArgs: array of Int64;
  StrMask: LongWord): Int64;
var
  EP: PXScriptEntryPoint;
  VM: TXScriptVM;
  FixedArgs: array[0..15] of TXScriptValue;
  VMArgs: array of TXScriptValue;
  ResVal: TXScriptValue;
  ArgCnt, I: Integer;
  ExecOk: Boolean;
  FuncName: AnsiString;
begin
  Result := 0;
  if not IsBytecodeEntryPoint(Entry) then
  begin
    LogScriptVMDiagnostic(
      'Cross-module call blocked: target 0x' + IntToHex(PtrUInt(Entry), 16) +
      ' is not a bytecode entry point'
    );
    Exit;
  end;

  EP := PXScriptEntryPoint(Entry);
  if (EP^.Module = nil) or (EP^.FuncId < 0) or (EP^.FuncId >= EP^.Module.FunctionCount) then
  begin
    LogScriptVMDiagnostic('Cross-module call failed: invalid module or FuncId');
    Exit;
  end;

  ArgCnt := Length(RawArgs);
  VM := AcquireScriptVM;
  try
    if ArgCnt = 0 then
      ExecOk := ExecuteVMOrJIT(VM, EP^.Module, EP^.FuncId, [], ResVal)
    else if ArgCnt <= 16 then
    begin
      for I := 0 to ArgCnt - 1 do
      begin
        if (I < 32) and ((StrMask and (LongWord(1) shl I)) <> 0) then
        begin
          if RawArgs[I] <> 0 then
            FixedArgs[I] := XValStr(AnsiString(PAnsiChar(PtrUInt(RawArgs[I]))))
          else
            FixedArgs[I] := XValStr('');
        end
        else
        begin
          FixedArgs[I].Kind := xvkInt;
          FixedArgs[I].IntVal := RawArgs[I];
          FixedArgs[I].FloatVal := 0.0;
          FixedArgs[I].PtrVal := nil;
          FixedArgs[I].StrVal := '';
        end;
      end;
      ExecOk := ExecuteVMOrJIT(VM, EP^.Module, EP^.FuncId, Slice(FixedArgs, ArgCnt), ResVal);
    end
    else
    begin
      SetLength(VMArgs, ArgCnt);
      for I := 0 to ArgCnt - 1 do
      begin
        if (I < 32) and ((StrMask and (LongWord(1) shl I)) <> 0) then
        begin
          if RawArgs[I] <> 0 then
            VMArgs[I] := XValStr(AnsiString(PAnsiChar(PtrUInt(RawArgs[I]))))
          else
            VMArgs[I] := XValStr('');
        end
        else
          VMArgs[I] := XValInt(RawArgs[I]);
      end;
      ExecOk := ExecuteVMOrJIT(VM, EP^.Module, EP^.FuncId, VMArgs, ResVal);
    end;

    if ExecOk then
      Result := ResVal.IntVal
    else
    begin
      FuncName := EP^.Module.GetFunctionDesc(EP^.FuncId).Name;
      LogScriptVMDiagnostic(
        'Cross-module VM error in "' + FuncName + '" [' +
        ScriptVMErrorName(VM.Stats.LastError) + ' @ PC ' +
        IntToStr(VM.Stats.LastErrorPC) + ']: ' + VM.Stats.LastErrorMessage
      );
      {$IFNDEF LINUX}
      ErrReport(esScript, 'Script "' + FuncName + '" stopped with an error',
        ScriptErrorDetail('', EP, FuncName, VM), FuncName);
      {$ENDIF}
    end;
  finally
    ReleaseScriptVM(VM);
  end;
end;

function XScriptCrossCall0(Entry: Pointer; StrMask: LongWord): Int64; stdcall;
begin
  Result := XScriptCrossModuleDispatch(Entry, [], StrMask);
end;

function XScriptCrossCall1(A0: Int64; Entry: Pointer; StrMask: LongWord): Int64; stdcall;
begin
  Result := XScriptCrossModuleDispatch(Entry, [A0], StrMask);
end;

function XScriptCrossCall2(A0, A1: Int64; Entry: Pointer; StrMask: LongWord): Int64; stdcall;
begin
  Result := XScriptCrossModuleDispatch(Entry, [A0, A1], StrMask);
end;

function XScriptCrossCall3(A0, A1, A2: Int64; Entry: Pointer; StrMask: LongWord): Int64; stdcall;
begin
  Result := XScriptCrossModuleDispatch(Entry, [A0, A1, A2], StrMask);
end;

function XScriptCrossCall4(A0, A1, A2, A3: Int64; Entry: Pointer; StrMask: LongWord): Int64; stdcall;
begin
  Result := XScriptCrossModuleDispatch(Entry, [A0, A1, A2, A3], StrMask);
end;

function XScriptCrossCall5(A0, A1, A2, A3, A4: Int64; Entry: Pointer; StrMask: LongWord): Int64; stdcall;
begin
  Result := XScriptCrossModuleDispatch(Entry, [A0, A1, A2, A3, A4], StrMask);
end;

function XScriptCrossCall6(A0, A1, A2, A3, A4, A5: Int64; Entry: Pointer; StrMask: LongWord): Int64; stdcall;
begin
  Result := XScriptCrossModuleDispatch(Entry, [A0, A1, A2, A3, A4, A5], StrMask);
end;

function XScriptCrossCall7(A0, A1, A2, A3, A4, A5, A6: Int64; Entry: Pointer; StrMask: LongWord): Int64; stdcall;
begin
  Result := XScriptCrossModuleDispatch(Entry, [A0, A1, A2, A3, A4, A5, A6], StrMask);
end;

function XScriptCrossCall8(A0, A1, A2, A3, A4, A5, A6, A7: Int64; Entry: Pointer; StrMask: LongWord): Int64; stdcall;
begin
  Result := XScriptCrossModuleDispatch(Entry, [A0, A1, A2, A3, A4, A5, A6, A7], StrMask);
end;

function XScriptCrossCall9(A0, A1, A2, A3, A4, A5, A6, A7, A8: Int64; Entry: Pointer; StrMask: LongWord): Int64; stdcall;
begin
  Result := XScriptCrossModuleDispatch(Entry, [A0, A1, A2, A3, A4, A5, A6, A7, A8], StrMask);
end;

function XScriptCrossCall10(A0, A1, A2, A3, A4, A5, A6, A7, A8, A9: Int64; Entry: Pointer; StrMask: LongWord): Int64; stdcall;
begin
  Result := XScriptCrossModuleDispatch(Entry, [A0, A1, A2, A3, A4, A5, A6, A7, A8, A9], StrMask);
end;

function XScriptCrossCall11(A0, A1, A2, A3, A4, A5, A6, A7, A8, A9, A10: Int64; Entry: Pointer; StrMask: LongWord): Int64; stdcall;
begin
  Result := XScriptCrossModuleDispatch(Entry, [A0, A1, A2, A3, A4, A5, A6, A7, A8, A9, A10], StrMask);
end;

function XScriptCrossCall12(A0, A1, A2, A3, A4, A5, A6, A7, A8, A9, A10, A11: Int64; Entry: Pointer; StrMask: LongWord): Int64; stdcall;
begin
  Result := XScriptCrossModuleDispatch(Entry, [A0, A1, A2, A3, A4, A5, A6, A7, A8, A9, A10, A11], StrMask);
end;

function XScriptCrossCall13(A0, A1, A2, A3, A4, A5, A6, A7, A8, A9, A10, A11, A12: Int64; Entry: Pointer; StrMask: LongWord): Int64; stdcall;
begin
  Result := XScriptCrossModuleDispatch(Entry, [A0, A1, A2, A3, A4, A5, A6, A7, A8, A9, A10, A11, A12], StrMask);
end;

function XScriptCrossCall14(A0, A1, A2, A3, A4, A5, A6, A7, A8, A9, A10, A11, A12, A13: Int64; Entry: Pointer; StrMask: LongWord): Int64; stdcall;
begin
  Result := XScriptCrossModuleDispatch(Entry, [A0, A1, A2, A3, A4, A5, A6, A7, A8, A9, A10, A11, A12, A13], StrMask);
end;

function XScriptCrossCall15(A0, A1, A2, A3, A4, A5, A6, A7, A8, A9, A10, A11, A12, A13, A14: Int64; Entry: Pointer; StrMask: LongWord): Int64; stdcall;
begin
  Result := XScriptCrossModuleDispatch(Entry, [A0, A1, A2, A3, A4, A5, A6, A7, A8, A9, A10, A11, A12, A13, A14], StrMask);
end;

function XScriptCrossCall16(A0, A1, A2, A3, A4, A5, A6, A7, A8, A9, A10, A11, A12, A13, A14, A15: Int64; Entry: Pointer; StrMask: LongWord): Int64; stdcall;
begin
  Result := XScriptCrossModuleDispatch(Entry, [A0, A1, A2, A3, A4, A5, A6, A7, A8, A9, A10, A11, A12, A13, A14, A15], StrMask);
end;

function GetCrossModuleCallTrampoline(ArgCount: Integer): Pointer;
begin
  case ArgCount of
    0:  Result := @XScriptCrossCall0;
    1:  Result := @XScriptCrossCall1;
    2:  Result := @XScriptCrossCall2;
    3:  Result := @XScriptCrossCall3;
    4:  Result := @XScriptCrossCall4;
    5:  Result := @XScriptCrossCall5;
    6:  Result := @XScriptCrossCall6;
    7:  Result := @XScriptCrossCall7;
    8:  Result := @XScriptCrossCall8;
    9:  Result := @XScriptCrossCall9;
    10: Result := @XScriptCrossCall10;
    11: Result := @XScriptCrossCall11;
    12: Result := @XScriptCrossCall12;
    13: Result := @XScriptCrossCall13;
    14: Result := @XScriptCrossCall14;
    15: Result := @XScriptCrossCall15;
    16: Result := @XScriptCrossCall16;
  else
    Result := nil;
  end;
end;
{$ENDIF}{$ENDIF}

{ @routine $51CB88 TDSProgramBlock_Create }
constructor TDSProgramBlock.Create(const AName: AnsiString; AFlags: TDSOptions;
  AParent: TDSBaseObject);
begin
  Blocks := TDSBaseObjectList.Create(Self, True);
  inherited Create(AName, AFlags, AParent);
end;
{ @end $51CB88 }

{ @routine $51CBE4 TDSProgramBlock_CreateInitialize }
constructor TDSProgramBlock.CreateInitialize(AParent: TDSBaseObject; AProgram: TDSProgram);
begin
  OwningProgram := AProgram;
  inherited CreateInitialize('', [], AParent, nil, dsfmError);
end;
{ @end $51CBE4 }

{ @routine $51CC38 TDSProgramBlock_Destroy }
destructor TDSProgramBlock.Destroy;
begin
  inherited Destroy;
  Blocks.CleanFree;
end;
{ @end $51CC38 }

{ @routine $51CC68 TDSProgramBlock_AddBlock }
procedure TDSProgramBlock.AddBlock(Block: TDSProgramBlock);
begin
  Blocks.Add(Block);
end;
{ @end $51CC68 }

{ @routine $51CC74 TDSProgramBlock_Category }
function TDSProgramBlock.Category: TDSCategory;
begin
  Result := dscError;
end;
{ @end $51CC74 }

{ @routine $51CC78 TDSProgramBlock_EditClose }
procedure TDSProgramBlock.EditClose;
begin
end;
{ @end $51CC78 }

{ @routine $51CC7C TDSProgramBlock_GetSize }
function TDSProgramBlock.GetSize: Integer;
begin
  Result := 0;
end;
{ @end $51CC7C }

{ @routine $51CC80 TDSProgramBlock_GetBlockByIndex }
function TDSProgramBlock.GetBlockByIndex(Index: Integer): TDSProgramBlock;
begin
  Result := TDSProgramBlock(Blocks.Get(Index));
end;
{ @end $51CC80 }

{ @routine $51CC94 TDSProgramBlock_GetBlocksCount }
function TDSProgramBlock.GetBlocksCount: Integer;
begin
  Result := Blocks.Count;
end;
{ @end $51CC94 }

{ @routine $51CC9C TDSProgramBlock_IsAssignable }
function TDSProgramBlock.IsAssignable(Other: TDSTypeBase): Boolean;
begin
  Result := False;
end;
{ @end $51CC9C }

{ @routine $51CCA0 TDSProgramBlock_NotifyEvent }
procedure TDSProgramBlock.NotifyEvent(Event: TDSNotifyEvent; Symbol: TDSBaseObject);
begin
  if Symbol is TDSProgramBlock then
    Blocks.Remove(Symbol);
  OwningProgram.NotifyEvent(Event, Symbol);
  inherited NotifyEvent(Event, Symbol);
end;
{ @end $51CCA0 }

{ @routine $51CCE4 TDSProgramBlock_ToString }
function TDSProgramBlock.ToString: AnsiString;
begin
  Result := 'program block ' + Name;
end;
{ @end $51CCE4 }

{ @routine $51CD14 TDSProgramBlock_CreateBlock }
function TDSProgramBlock.CreateBlock: TDSProgramBlock;
begin
  Result := TDSProgramBlock.CreateInitialize(Self, OwningProgram);
  if Result <> nil then
    AddBlock(Result);
end;
{ @end $51CD14 }

{ @routine $51CD40 TDSProgramBlock_CreateArrayType }
function TDSProgramBlock.CreateArrayType(const AName: AnsiString; AFlags: TDSOptions;
  LowerBound, UpperBound: Integer; ElementType: TDSTypeBase): TDSTypeBase;
begin
  if AName <> '' then
    Result := GetTypeByName(AName)
  else
    Result := GetTypeByName(DSTypeArrayName(LowerBound, UpperBound, ElementType, ''));
  if (Result = nil) or (Result.TypeKind <> dstcArray) or
    (TDSTypeArray(Result).ElementType <> ElementType) or
    (TDSTypeArray(Result).LowerBound <> LowerBound) or
    (TDSTypeArray(Result).UpperBound <> UpperBound) then
  begin
    Result := TDSTypeArray.CreateInitialize(AName, AFlags, Self, LowerBound, UpperBound, ElementType);
    if Result <> nil then
      AddType(Result);
  end;
end;
{ @end $51CD40 }

{ @routine $51CE0C TDSProgramBlock_CreateClassType }
function TDSProgramBlock.CreateClassType(const AName: AnsiString; AFlags: TDSOptions;
  Alignment: TDSTypePackedSize; BaseClass: TDSTypeBase): TDSTypeBase;
begin
  Result := nil;
  if not ((AName = '') or (GetLocalObjectByName(AName) = nil)) then Exit;
  Result := TDSTypeClass.CreateInitialize(AName, AFlags, Self, Alignment, BaseClass);
  if Result <> nil then
    AddType(Result);
end;
{ @end $51CE0C }

{ @routine $51CE64 TDSProgramBlock_CreateConstant }
function TDSProgramBlock.CreateConstant(const AName: AnsiString; AFlags: TDSOptions;
  AType: TDSTypeBase; Value: Variant): TDSConstant;
begin
  Result := nil;
  if not ((AType <> nil) and not (dsoSizeClose in Flags) and ((AName = '') or (GetLocalObjectByName(AName) = nil))) then Exit;
  Result := TDSConstant.CreateInitialize(AName, AFlags, Self, AType, Value);
  if Result <> nil then
    AddConstant(Result);
end;
{ @end $51CE64 }

{ @routine $51CF08 TDSProgramBlock_CreateSubProgram }
function TDSProgramBlock.CreateSubProgram(const AName: AnsiString; AReturnType: TDSTypeBase;
  Kind: TDSFunctionMode): TDSTypeCompileBase;
var
  SubProgram: TDSProgram;
begin
  Result := nil;
  if dsoSizeClose in Flags then Exit;
  if GetLocalObjectByName(AName) <> nil then Exit;
  if Kind in [dsfmConstructor, dsfmDestructor] then Exit;
  if (Kind = dsfmFunction) and (AReturnType = nil) then Exit;
  SubProgram := TDSProgram.CreateInitialize(AName, [dsoOptimization], Self, AReturnType, Kind, OwningProgram);
  if SubProgram <> nil then
    AddFunction(SubProgram);
  Result := SubProgram;
end;
{ @end $51CF08 }

{ @routine $51CF88 TDSProgramBlock_CreateVariable }
function TDSProgramBlock.CreateVariable(const AName: AnsiString; AFlags: TDSOptions;
  AType: TDSTypeBase; AIndirection: Integer; Location: TPoint): TDSVariable;
begin
  Result := nil;
  if not (dsoSizeClose in Flags) and (GetLocalObjectByName(AName) = nil) then
  begin
    if AType <> nil then
    begin
      AFlags := AFlags - [dsoConst, dsoArgument, dsoGlobal];
      Result := TDSVariable.CreateInitialize(AName, AFlags + [dsoProgramStack], Self,
        AType, AIndirection, Location);
      if Result <> nil then
        AddVariable(Result);
    end;
  end;
end;
{ @end $51CF88 }

{ @routine $51D010 TDSProgramBlock_OnBreakpoint }
procedure TDSProgramBlock.OnBreakpoint(Frame: TDSAddress; Line, Column: Integer); stdcall;
var
  Watcher: TDSWatcher;
begin
  if DScriptDebuger <> nil then
  begin
    Watcher := TDSWatcher.Create(Self, Frame, Line, Column);
    try
      DScriptDebuger.OnEvalLine(Watcher);
    finally
      Watcher.Free;
    end;
  end;
end;
{ @end $51D010 }

{ @routine $51D0C4 TDSProgramBlock_OnEnterFunction }
procedure TDSProgramBlock.OnEnterFunction(Frame: TDSAddress); stdcall;
var
  Watcher: TDSWatcher;
begin
  if DScriptDebuger <> nil then
  begin
    Watcher := TDSWatcher.Create(Self, Frame, 0, 0);
    try
      DScriptDebuger.OnStart(Watcher);
    finally
      Watcher.Free;
    end;
  end;
end;
{ @end $51D0C4 }

{ @routine $51D174 TDSProgramBlock_OnExitFunction }
procedure TDSProgramBlock.OnExitFunction(Frame: TDSAddress); stdcall;
var
  Watcher: TDSWatcher;
begin
  if DScriptDebuger <> nil then
  begin
    Watcher := TDSWatcher.Create(Self, Frame, 0, 0);
    try
      DScriptDebuger.OnEnd(Watcher);
    finally
      Watcher.Free;
    end;
  end;
end;
{ @end $51D174 }

function TDSProgramBlock.GetCurrentFunction: TDSFunction;
begin
  Result := OwningProgram;
end;

function TDSProgramBlock.GetValue(const AName: AnsiString; var AType: TDSTypeBase;
  var Value: Variant): Boolean;
var
  Address: Pointer;
  Symbol: TDSBaseDataObject;
begin
  Result := False;
  repeat
    Symbol := GetVarByName(AName);
    if IsVariable(Symbol) then
    begin
      Address := nil;
      if not Assigned(Address) then Break;
      if IsIntegerData(Symbol) or IsFloatData(Symbol) or IsStringData(Symbol) then
      begin
        { Variable value readers are absent in this build. }
      end;
      AType := Symbol.ValueType;
      Result := True;
      Break;
    end;
    Symbol := GetConstByName(AName);
    if IsConst(Symbol) then
    begin
      Value := TDSConstant(Symbol).SavedValue;
      AType := Symbol.ValueType;
      Result := True;
    end;
  until True;
end;

function TDSProgramBlock.SetValue(const AName: AnsiString; const Value: Variant): Boolean;
begin
  Result := False;
end;

function TDSProgramBlock._AddRef: Integer;
begin
  Result := 1;
end;

function TDSProgramBlock._Release: Integer;
begin
  Result := 1;
end;

function TDSProgramBlock.QueryInterface({$IFDEF FPC}constref{$ELSE}const{$ENDIF} IID: TGUID; out Obj): HResult;
begin
  Result := E_NOINTERFACE;
end;

{ @routine $51D224 TDSProgram_Create }
constructor TDSProgram.Create(const AName: AnsiString; AFlags: TDSOptions;
  AParent: TDSBaseObject);
const
  ResultName = 'result';
begin
  MainBlock := TDSProgramBlock.CreateInitialize(Self, Self);
  CurrentBlock := MainBlock;
  AFlags := AFlags - [dsoConst, dsoReference, dsoArgument, dsoTemporary];
  inherited Create(AName, AFlags, AParent);
  if EnclosingProgram is TDSProgram then
    Depth := EnclosingProgram.GetLevel + 1
  else
    Depth := 0;
  if ReturnType <> nil then
    if IsClassType(ReturnType) or IsStringType(ReturnType) or IsArrayType(ReturnType) then
    begin
      {$IFDEF CPUX86_64}
        {$IFDEF FPC}
      { Keep hidden String/Class/Array result out of declared Arguments[] so
        BeginCall/PassCallArg/EndCall match declared params and DoLink passes
        the hidden destination address in the trailing parameter slot. }
      ResultVariable := TDSVariable.CreateInitialize(ResultName,
        [dsoReference, dsoProgramStack], Self, ReturnType, 0, Point(0, 0));
      if ResultVariable <> nil then
        AddVariable(ResultVariable);
        {$ELSE}
      ResultVariable := inherited CreateVariable(ResultName, [dsoReference, dsoArgument], ReturnType, 0, Point(0, 0));
        {$ENDIF}
      {$ELSE}
      ResultVariable := inherited CreateVariable(ResultName, [dsoReference, dsoArgument], ReturnType, 0, Point(0, 0));
      {$ENDIF}
    end
    else
      ResultVariable := CreateVariable(ResultName, [], ReturnType, 0, Point(0, 0));
end;
{ @end $51D224 }

{ @routine $51D350 TDSProgram_CreateInitialize }
constructor TDSProgram.CreateInitialize(const AName: AnsiString; AFlags: TDSOptions;
  AParent: TDSBaseObject; AReturnType: TDSTypeBase; Kind: TDSFunctionMode; AEnclosingProgram: TDSProgram);
begin
  if dsoDebug in AFlags then
    Exclude(AFlags, dsoOptimization);
  EnclosingProgram := AEnclosingProgram;
  inherited CreateInitialize(AName, AFlags, AParent, AReturnType, Kind);
end;
{ @end $51D350 }

{ @routine $51D3BC TDSProgram_Destroy }
destructor TDSProgram.Destroy;
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  ClearBytecodeEntry;
  {$ENDIF}{$ENDIF}
  inherited Destroy;
  if MainBlock <> nil then
    MainBlock.Free;
  CurrentBlock := nil;
  MainBlock := nil;
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  if FBytecodeModule <> nil then
  begin
    GlobalScriptJIT64.InvalidateModule(FBytecodeModule);
    FreeAndNil(FBytecodeModule);
  end;
  {$ENDIF}{$ENDIF}
end;
{ @end $51D3BC }

{$IFDEF CPUX86_64}{$IFDEF FPC}
procedure TDSProgram.AttachBytecodeEntry(AEntry: PXScriptEntryPoint; AOwnedModule: TXScriptModule);
begin
  ClearBytecodeEntry;
  if (FBytecodeModule <> nil) and (FBytecodeModule <> AOwnedModule) then
  begin
    GlobalScriptJIT64.InvalidateModule(FBytecodeModule);
    FreeAndNil(FBytecodeModule);
  end;
  FBytecodeEntry := AEntry;
  FBytecodeModule := AOwnedModule;
  if AEntry <> nil then
  begin
    Address := Pointer(AEntry);
    Flags := Flags + [dsoAddressClose];
  end;
end;

procedure TDSProgram.ClearBytecodeEntry;
var
  OldEntry: PXScriptEntryPoint;
begin
  OldEntry := FBytecodeEntry;
  if OldEntry <> nil then
  begin
    FBytecodeEntry := nil;
    if Address = Pointer(OldEntry) then
    begin
      Address := nil;
      Exclude(Flags, dsoAddressClose);
    end;
    DestroyBytecodeEntryPoint(OldEntry);
  end;
end;
{$ENDIF}{$ENDIF}

{ @routine $51D3F8 TDSProgram_GetLevel }
function TDSProgram.GetLevel: Integer;
begin
  Result := Depth;
end;
{ @end $51D3F8 }

{ @routine $51D3FC TDSProgram_CreateVariable }
function TDSProgram.CreateVariable(const AName: AnsiString; AFlags: TDSOptions;
  AType: TDSTypeBase; AIndirection: Integer; Location: TPoint): TDSVariable;
begin
  if dsoArgument in AFlags then
    Result := inherited CreateVariable(AName, AFlags, AType, AIndirection, Location)
  else
    Result := CurrentBlock.CreateVariable(AName, AFlags, AType, AIndirection, Location);
end;
{ @end $51D3FC }

{ @routine $51D448 TDSProgram_NotifyEvent }
procedure TDSProgram.NotifyEvent(Event: TDSNotifyEvent; Symbol: TDSBaseObject);
begin
  if not (dsoDestroying in Flags) then
  begin
    if Symbol = MainBlock then
      MainBlock := nil;
    inherited NotifyEvent(Event, Symbol);
  end;
end;
{ @end $51D448 }

{ @routine $51D464 TDSProgram_Evaluate }
procedure TDSProgram.Evaluate;
{$IFDEF CPUX86_64}
{$IFNDEF FPC}
type
  TEntryProc = procedure;
{$ENDIF}
{$ENDIF}
var
  Entry: Pointer;
begin
  Entry := Address;
  if Entry <> nil then
  {$IFDEF CPUX86_64}
    {$IFDEF FPC}
    if IsBytecodeEntryPoint(Entry) then
      ExecuteBytecodeEntryPoint(Entry, [], 'TDSProgram.Evaluate(' + Name + ')')
    else
      LogScriptVMDiagnostic(
        'Blocked non-bytecode TDSProgram.Evaluate("' + Name +
        '") at 0x' + IntToHex(PtrUInt(Entry), 16) +
        ' to prevent IA-32 crash on x86_64-win64'
      );
    {$ELSE}
    TEntryProc(Entry)();
    {$ENDIF}
  {$ELSE}
    asm
      call Entry
    end;
  {$ENDIF}
end;
{ @end $51D464 }

{ @routine $51D47C TDSProgram_SetArgumentsSize }
procedure TDSProgram.SetArgumentsSize(Value: Integer);
begin
  ArgumentsSize := Value;
end;
{ @end $51D47C }

{ @routine $51D480 TDSProgram_SetVariablesSize }
procedure TDSProgram.SetVariablesSize(Value: Integer);
begin
  VariablesSize := Value;
end;
{ @end $51D480 }

{ @routine $51D484 TDSProgram_EditClose }
procedure TDSProgram.EditClose;
var
  Index: Integer;
begin
  if not (dsoSizeClose in Flags) then
  begin
    inherited EditClose;
    for Index := GetVariablesCount - 1 downto 0 do
      GetVariableByIndex(Index).EditClose;
  end;
end;
{ @end $51D484 }

{ @routine $51D4BC TDSProgram_CreateSubProgram }
function TDSProgram.CreateSubProgram(const AName: AnsiString; AReturnType: TDSTypeBase;
  Kind: TDSFunctionMode): TDSTypeCompileBase;
begin
  Result := CurrentBlock.CreateSubProgram(AName, AReturnType, Kind);
  if Result <> nil then
    AddFunction(Result);
end;
{ @end $51D4BC }

{ @routine $51D4F0 TDSProgram_OpenBlock }
function TDSProgram.OpenBlock: TDSProgramBlock;
begin
  Result := CurrentBlock.CreateBlock;
  if Result <> nil then
    CurrentBlock := Result;
end;
{ @end $51D4F0 }

{ @routine $51D504 TDSProgram_CloseBlock }
function TDSProgram.CloseBlock: TDSProgramBlock;
begin
  if CurrentBlock <> MainBlock then
    CurrentBlock := TDSProgramBlock(CurrentBlock.Parent);
  Result := CurrentBlock;
end;
{ @end $51D504 }

{ @routine $51D518 TDSProgram_SearchObject }
function TDSProgram.SearchObject(const AName: AnsiString; Kind: TDSCategory;
  LocalOnly: Boolean): TDSBaseObject;
var
  Block: TDSProgramBlock;
begin
  Block := CurrentBlock;
  Result := nil;
  try
    if CurrentBlock <> nil then
    begin
      CurrentBlock := nil;
      Result := Block.SearchObject(AName, Kind, LocalOnly);
    end
    else
      Result := inherited SearchObject(AName, Kind, LocalOnly);
  finally
    CurrentBlock := Block;
  end;
end;
{ @end $51D518 }

{ @routine $51D594 TDSProgram_CreateArrayType }
function TDSProgram.CreateArrayType(const AName: AnsiString; AFlags: TDSOptions;
  LowerBound, UpperBound: Integer; ElementType: TDSTypeBase): TDSTypeBase;
begin
  if AName <> '' then
    Result := GetTypeByName(AName)
  else
    Result := GetTypeByName(DSTypeArrayName(LowerBound, UpperBound, ElementType, ''));
  if (Result = nil) or (Result.TypeKind <> dstcArray) or
    (TDSTypeArray(Result).ElementType <> ElementType) or
    (TDSTypeArray(Result).LowerBound <> LowerBound) or
    (TDSTypeArray(Result).UpperBound <> UpperBound) then
  begin
    Result := CurrentBlock.CreateArrayType(AName, AFlags, LowerBound, UpperBound, ElementType);
    if Result <> nil then
      AddType(Result);
  end;
end;
{ @end $51D594 }

{ @routine $51D65C TDSProgram_CreateClassType }
function TDSProgram.CreateClassType(const AName: AnsiString; AFlags: TDSOptions;
  Alignment: TDSTypePackedSize; BaseClass: TDSTypeBase): TDSTypeBase;
begin
  Result := CurrentBlock.CreateClassType(AName, AFlags, Alignment, BaseClass);
  if Result <> nil then
    AddType(Result);
end;
{ @end $51D65C }

{ @routine $51D694 TDSProgram_CreateConstant }
function TDSProgram.CreateConstant(const AName: AnsiString; AFlags: TDSOptions;
  AType: TDSTypeBase; Value: Variant): TDSConstant;
begin
  Result := CurrentBlock.CreateConstant(AName, AFlags, AType, Value);
  if Result <> nil then
    AddConstant(Result);
end;
{ @end $51D694 }

{ @routine $51D710 TDSProgram_GetLevel0Program }
function TDSProgram.GetLevel0Program: TDSProgram;
begin
  if EnclosingProgram = nil then
    Result := Self
  else
    Result := EnclosingProgram.GetLevel0Program;
end;
{ @end $51D710 }

// @unit-initialization $51D750
// @unit-finalization $51D720
initialization
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  InitCriticalSection(gScriptVMPoolLock);
  gScriptVMPoolLockReady := True;
  {$ENDIF}{$ENDIF}
finalization
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  ShutdownScriptVMPool;
  {$ENDIF}{$ENDIF}
end.
