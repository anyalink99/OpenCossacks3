unit XStateMachine;
interface
uses dsBase, dsProgram, Classes, OSWPersistentClasses, OSWSerializer, OSWVectorLists, XTypes;
type
  TXStateMachine = class;
  TXArgInfo = class;
  TXStateMachineArgs = class;
  TXDWSState = class;
  TXStateConfig = (scScenarioRecord, scLanServerRecord, scLanClientRecord, scLanClientExecute, scUsedFile,
    scDebugger, scRangeChecking); // @size $01
  TXStateConfigs = set of TXStateConfig; // @size $01
  TXStateMachineStateChange = (smscScenario, smscReplay); // @size $01
  TXStateMachineStateChanges = set of TXStateMachineStateChange; // @size $01
  TXStateMachineStackItem = record // @size $0C
    Name: AnsiString; // @offset $00
    Value: AnsiString; // @offset $04
    Flags: TXStateMachineStateChanges; // @offset $08
    NameHash: LongWord;
  end;
  TXBaseState = class;

  TXStateMachineStack = class(TObject) // @size $0C
  private
    FCount: Integer;
    FHashSlots: array of Integer; { 1-based item index; 0 = empty }
    FHashDirty: Boolean;
    procedure EnsureCapacity(MinCount: Integer);
    procedure RebuildHash;
    procedure InsertHashSlot(Index: Integer);
  public
    FItems: array of TXStateMachineStackItem; // @offset $04
    FData: TOSWParserStruct; // @offset $08
    constructor Create; virtual; // @addr $8652A4 @slot $00
    procedure SaveToBinStream(Stream: TStream; Context: TXStateMachine); // @addr $8658DC
    procedure LoadFromBinStream(Stream: TStream; Context: TXStateMachine); // @addr $865A2C
    procedure Clear; // @addr $865314
    function GetCount: Integer; // @addr $865328
    function IndexOfName(const name: AnsiString): Integer; // @addr $865338
    function GetNameByIndex(Index: Integer): AnsiString; // @addr $865374
    function GetValueByIndex(Index: Integer): AnsiString; // @addr $8653AC
    function GetValueByName(const Name: AnsiString): AnsiString; // @addr $8653E4
    procedure SetValueByIndex(Index: Integer; const Value: AnsiString); // @addr $865418
    procedure SetValueByName(const Name, Value: AnsiString); // @addr $865458
    procedure Delete(index: Integer); // @addr $86581C
    function GetValueExisted(const Name: AnsiString): Boolean; overload; // @addr $8660E8
    function GetValueExisted(Index: Integer): Boolean; overload; // @addr $866100 @identity GetValueExistedByIndex
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $865F30
    procedure SaveToStruct(Node: TOSWParserStruct); // @addr $866078
    destructor Destroy; override; // @addr $8652E0
    procedure SetNameByIndex(Index: Integer; const Name: AnsiString); // @addr $865508
    procedure Add(const Name, Value: AnsiString); overload; // @addr $865534
    procedure Add(const Line: AnsiString); overload; // @addr $86565C @identity AddLine
    procedure RemoveValue(const Name: AnsiString); // @unbound
    procedure Assign(Source: TStrings); overload; // @unbound
    procedure ResetChange(Index: Integer; Change: TXStateMachineStateChange); overload; // @unbound
    procedure ResetChange(Change: TXStateMachineStateChange); overload; // @unbound
    procedure Assign(Source: TXStateMachineStack); overload; // @addr $865708
    function GetAsString(Index: Integer): AnsiString; // @addr $865888
    function GetChangesByIndex(Index: Integer): TXStateMachineStateChanges; // @addr $8660B8
    procedure Swap(Index1, Index2: Integer); // @unbound
    procedure Replace(const Name, Value: AnsiString); // @unbound
    procedure ReplaceFromCSVStream(Stream: TStream); // @unbound
    procedure ConvertToStat; // @unbound
    procedure WrapViaTable(Widths: TXStateMachineStack); // @unbound
    function GetOrCreateStack: TOSWParserStruct; // @addr $866120
    procedure FreeStack; // @addr $866140
    procedure LoadFromCSVStream(Stream: TStream; Append: Boolean); // @addr $865CD8
    procedure SaveToCSVStream(Stream: TStream; QuoteValues: Boolean); // @addr $865B5C
    procedure AssignTo(Dest: TStrings); // @addr $865750
  end;

  TXArgInfo = class(TObject) // @size $1C
  public
    Key: AnsiString; // @offset $04
    Size: Integer; // @offset $08
    Active: Boolean; // @offset $0C
    TypeName: AnsiString; // @offset $10
    TypeIndex: Integer; // @offset $14
    SavedIndex: Integer; // @offset $18
  end;

  TXStateMachineArgs = class(TObject) // @size $10
  public
    FOwner: TXStateMachine; // @offset $04
    FInfo: TPersistentObjectList; // @offset $08
    FValues: TPtrList; // @offset $0C
    constructor Create(Owner: TXStateMachine); // @addr $866154
    procedure FreeInfoData; // @addr $866AB0
    procedure ClearInfoData; // @addr $866AC4
    procedure ClearInfo; // @addr $866CDC
    procedure Assign(Source: TXStateMachineArgs); // @addr $8661B0
    function GetOrCreateData: TPtrList; // @addr $866AD8
    procedure FreeInfo; // @addr $866CC0
    procedure FreeData; // @addr $866B00
    procedure ClearData; // @addr $866B1C
    function GetDataCount: Integer; // @addr $866B88
    function GetDataByInd(Index: Integer): Pointer; // @addr $866B98
    function GetOwnerArgs: TXStateMachineArgs; // @addr $866C64
    function GetOwnerSM: TXStateMachine; // @addr $866C7C
    destructor Destroy; override; // @addr $866184
    function GetOrCreateInfo: TPersistentObjectList; // @addr $866C94
    function GetInfoCount: Integer; // @addr $866CF0
    function GetInfoDataTypeByInd(Index: Integer): TDSTypeBase; // @addr $866E6C
    function GetInfoByInd(Index: Integer): TXArgInfo; // @addr $866D3C
    function GetInfoCountEnabled: Integer; // @addr $866D04
    function GetInfoIndByKey(const Key: AnsiString; Size: Integer): Integer; // @addr $866D60
    function AddInfo(const Key, TypeName: AnsiString; Size: Integer): Integer; // @addr $866DD0
    function GetOrAddInfo(const Key, TypeName: AnsiString; Size: Integer): Integer; // @addr $866E34
    function GetOrAddData(const Key, TypeName: AnsiString; Size: Integer): Pointer; overload; // @addr $866C44 @identity EnsureValue
    function GetOrAddData(Index: Integer): Pointer; overload; // @addr $866BB4
    procedure LoadInfoFromStream(Stream: TStream); // @unbound
    procedure SaveInfoToStream(Stream: TStream); // @unbound
    function GetDataByKey(const Key: AnsiString; Size: Integer): Pointer; // @unbound
    procedure DeleteData(Index: Integer); // @unbound
    function RemoveData(const Key: AnsiString; Size: Integer): Integer; // @unbound
    procedure PrepareData; // @unbound
    function IsOwnerArgs: Boolean; // @unbound
    function GetInfoByKey(const Key: AnsiString; Size: Integer): TXArgInfo; // @unbound
    procedure DeleteInfo(Index: Integer); // @unbound
    function RemoveInfo(const Key: AnsiString; Size: Integer): Integer; // @unbound
    function FindFirstVarByInfoInd(Index: Integer): TDSVariable; // @unbound
    procedure LoadInfoFromStruct(Node: TOSWParserStruct); // @addr $866878
    procedure SaveInfoToStruct(Node: TOSWParserStruct); // @addr $8669BC
    procedure SaveToBinStream(Stream: TStream); // @addr $8661B8
    procedure SaveDataToStream(Stream: TStream); // @addr $8661C8
    procedure LoadFromBinStream(Stream: TStream); // @addr $8661C0
    procedure LoadDataFromStream(Stream: TStream); // @addr $866334
  end;

  TXStateMachine = class(TObject) // @size $2C
  public
    function GetInstrSize: Integer; // @addr $8645B4
    function GetCodeSize: Integer; // @addr $8645E8
    function GetInstrMD5Checksum: AnsiString; // @addr $86461C
    function GetCodeMD5Checksum: AnsiString; // @addr $8646D8
  public
    FOwnerHnd: PtrInt; // @offset $04
    FCurrentState: TXBaseState; // @offset $08
    FCurrentStateIndex: Integer; // @offset $0C
    FTagObjectByStateMachine: PtrInt; // @offset $10
    FStates: TPersistentObjectList; // @offset $14
    FStack: TXStateMachineStack; // @offset $18
    FArgs: TXStateMachineArgs; // @offset $1C
    FFileScript: AnsiString; // @offset $20
    FLastIndex: Integer; // @offset $24
    FSaveVariables: Boolean; // @offset $28
    constructor Create; // @addr $862740
    procedure Assign(Source: TXStateMachine); // @addr $863EB8
    procedure SaveToBinStream(Stream: TStream); // @addr $863620
    procedure LoadFromBinStream(Stream: TStream); // @addr $863780
    procedure ExecuteStateByIndex(const Stateind: Integer); // @addr $863934
    procedure SwitchToState(State: TXBaseState); overload; // @unbound
    function IndexOfState(State: TXBaseState): Integer; overload; // @unbound
    procedure SetCurrentStateName(const Name: AnsiString); // @unbound
    procedure ClearArguments; // @unbound
    procedure SwitchToState(const State: AnsiString); overload; // @addr $863A38
    function IndexOfState(const Statename: AnsiString): Integer; overload; // @addr $863C3C
    function StateNameByIndex(const Stateind: Integer): AnsiString; // @addr $863E74
    function GetValue(const AName: AnsiString): AnsiString; // @addr $863FB4
    procedure SetValue(const AName, Value: AnsiString); // @addr $863FD0
    function GetFloatValue(const AName: AnsiString): Single; // @addr $863FDC
    procedure SetFloatValue(const AName: AnsiString; Value: Single); // @addr $864040
    function GetIntValue(const AName: AnsiString): Integer; // @addr $86409C
    procedure SetIntValue(const AName: AnsiString; Value: Integer); // @addr $8640F4
    function GetBoolValue(const AName: AnsiString): Boolean; // @addr $86414C
    procedure SetBoolValue(const AName: AnsiString; Value: Boolean); // @addr $8641D8
    function GetValueByInd(const Index: Integer): AnsiString; // @addr $864210
    procedure SetValueByInd(const Index: Integer; const Value: AnsiString); // @addr $86422C
    function GetFloatValueByInd(const Index: Integer): Single; // @addr $864238
    procedure SetFloatValueByInd(const Index: Integer; Value: Single); // @addr $86429C
    function GetIntValueByInd(const Index: Integer): Integer; // @addr $8642F8
    procedure SetIntValueByInd(const Index: Integer; Value: Integer); // @addr $864350
    function GetBoolValueByInd(const Index: Integer): Boolean; // @addr $8643A8
    procedure SetBoolValueByInd(const Index: Integer; Value: Boolean); // @addr $86444C
    procedure SetNameByInd(const Index: Integer; const AName: AnsiString); // @addr $8644A0
    function GetVariablesCount: Integer; // @addr $8644AC
    procedure SetVariablesCount(const Count: Integer); // @addr $8644B8
    procedure LoadFromTextFile(const FileName: AnsiString); // @addr $862854
    procedure ExecuteState(const state: AnsiString); // @addr $8638E0
    function GetNameByInd(index: Integer): AnsiString; // @addr $864484
    function GetValueExisted(const name: AnsiString): Boolean; overload; // @addr $86450C @identity ValueExistsByName
    function GetValueExisted(index: Integer): Boolean; overload; // @addr $864524
    function StateCount: Integer; // @addr $863B54
    function StateByName(const Name: AnsiString): TXBaseState; // @addr $863D4C
    function GetStates(Index: Integer): TXBaseState; // @addr $863AA0
    procedure SetCurrentState(State: TXBaseState); // @addr $863AC8
    procedure SetCurrentIndex(Index: Integer); // @addr $863AF4
    procedure SwitchToStateByIndex(Index: Integer); // @addr $863A54
    procedure Initialize; // @addr $863A5C
    function GetCurrentStateName: AnsiString; // @addr $863B2C
    function AddState(State: TXBaseState): Integer; // @addr $863B5C
    function AddNewState: TXBaseState; // @addr $863B8C
    procedure RemoveAndFreeStates; // @addr $863BAC
    procedure RemoveAndFreeState(State: TXBaseState); // @addr $863C0C
    procedure Flush; // @addr $8639FC
    procedure Compile; // @addr $863A64
    procedure Exchange(Index1, Index2: Integer); // @addr $863EAC
    function CodeChanged: Boolean; // @addr $864544
    procedure FreeArguments; // @addr $86459C
    procedure Clear; // @addr $8628BC
    procedure ClearStates; // @addr $8628F4
    procedure ClearOwned; // @addr $862918
    destructor Destroy; override; // @addr $8627B8
    procedure LoadFromStreamAsText(Stream: TStream); // @addr $862FD4
    procedure SaveToStreamAsText(Stream: TStream); // @addr $86333C
    procedure SaveToTextFile(const FileName: AnsiString); // @addr $8627F4
    procedure FromParserStruct(Node: TOSWParserStruct; Append: Boolean); // @addr $862988
    procedure ToParserStruct(Node: TOSWParserStruct); // @addr $862CC4
    procedure Evaluate; // @addr $863984
    function GetOrCreateArguments: TXStateMachineArgs; // @addr $86457C
    procedure DirectEvaluate; // @addr $8639CC
  end;

  TXBaseState = class(TObject) // @size $20
  public
    FOwner: TXStateMachine; // @offset $04
    FName: AnsiString; // @offset $08
    FDescription: AnsiString; // @offset $0C
    FCompileFailed: Boolean; // @offset $10
    FCompiled: Boolean; // @offset $11
    FFlags: TXStateConfigs; // @offset $12
    FUsedFileName: AnsiString; // @offset $14
    FChanged: Boolean; // @offset $18
    FIndex: Integer; // @offset $1C
    procedure SetOwner(Value: TXStateMachine); // @addr $86479C
    function GetOwner: TXStateMachine; // @addr $8647A0
    constructor Create; virtual; // @addr $8647A4 @slot $00
    destructor Destroy; override; // @addr $864828
    procedure Assign(Source: TXBaseState); virtual; // @addr $864850 @slot $04
    function IsUsedFile: Boolean; // @addr $864888
    procedure Evaluate; virtual; abstract; // @slot $08
    procedure Execute(Machine: TXStateMachine); virtual; abstract; // @slot $0C
    procedure ExecuteTag(Machine: TXStateMachine; Tag: TObject); virtual; abstract; // @slot $10
    procedure DirectExecute(Machine: TXStateMachine); virtual; abstract; // @slot $14
    procedure DirectExecuteTag(Machine: TXStateMachine; Tag: TObject); virtual; abstract; // @slot $18
    procedure Flush; virtual; abstract; // @slot $1C
    procedure Compile; virtual; abstract; // @slot $20
    function ReadUsedFile: Boolean; virtual; abstract; // @slot $24
    function WriteUsedFile: Boolean; virtual; abstract; // @slot $28
    function Instr: Pointer; virtual; // @addr $864890 @slot $2C
    function InstrSize: Integer; virtual; // @addr $864894 @slot $30
    function CodeSize: Integer; virtual; // @addr $864898 @slot $34
  end;

  TXBreakpoints = array of Integer;
  TXDWSState = class(TXBaseState) // @size $30
  public
    FCode: TStringList; // @offset $20
    FProgram: TObject; // @offset $24
    FBreakpoints: TXBreakpoints; // @offset $28
    FArgumentIndices: TIntegerList; // @offset $2C
    {$IFDEF FPC}{$IFNDEF LINUX}
    FUnitControlRole: Byte;
    FIsNothingState: Boolean;
    {$ENDIF}{$ENDIF}
    procedure Assign(Source: TXBaseState); override; // @addr $86489C @slot $04
    constructor Create; override; // @addr $864914 @slot $00
    destructor Destroy; override; // @addr $86498C
    procedure OnCodeChanged(Sender: TObject); // @addr $8649D8
    function GetOptions: TDSOptions; // @addr $8649F8
    function GetRangeChecking: Boolean; // @addr $864A3C
    procedure SetRangeChecking(Value: Boolean); // @addr $864A44
    function GetDebugger: Boolean; // @addr $864A80
    procedure SetDebugger(Value: Boolean); // @addr $864A88
    procedure SetCode(Value: TStringList); // @unbound
    procedure SetProg(Value: TDSProgram); // @addr $864AC4
    procedure Evaluate; override; // @addr $864AEC @slot $08
    procedure Execute(Machine: TXStateMachine); override; // @addr $864B74 @slot $0C
    procedure ExecuteTag(Machine: TXStateMachine; Tag: TObject); override; // @addr $864BB8 @slot $10
    procedure DirectExecute(Machine: TXStateMachine); override; // @addr $864C08 @slot $14
    procedure DirectExecuteTag(Machine: TXStateMachine; Tag: TObject); override; // @addr $864C34 @slot $18
    procedure Compile; override; // @addr $864C6C @slot $20
    procedure Flush; override; // @addr $864D68 @slot $1C
    function ReadUsedFile: Boolean; override; // @addr $864DA0 @slot $24
    function WriteUsedFile: Boolean; override; // @addr $864F34 @slot $28
    function CountArgsIndices: Integer; // @addr $8650D0
    function GetOrCreateArgsIndices: TIntegerList; // @addr $8650E0
    procedure ClearArgsIndices; // @addr $865108
    procedure FreeArgsIndices; // @addr $865118
    procedure SetupArgsIndices; // @addr $865130
    function IndexOfArgsIndices(Index: Integer): Integer; overload; // @addr $8651E0
    function IndexOfArgsIndices(const Key: AnsiString; const Size: Integer): Integer; overload; // @addr $8651F4 @identity IndexOfArgsIndicesByKey
    function Instr: Pointer; override; // @addr $865234 @slot $2C
    function InstrSize: Integer; override; // @addr $865244 @slot $30
    function CodeSize: Integer; override; // @addr $865254 @slot $34
    {$IFDEF FPC}
    procedure EvaluateFast;
    {$IFNDEF LINUX}
    procedure UpdateUnitControlRole;
    procedure EvaluateShowUnitControl;
    procedure EvaluateProfiled;
    {$ENDIF}
    {$ENDIF}
  end;

const
  cTXStateMachineProgressOption: array[TXStateMachineProgressOption] of AnsiString =
    ('smpoVisible', 'smpoAlways', 'smpoActive', 'smpoNever'); // @addr $8FACB4
  cTXStateMachineProgressChildrenOption: array[TXStateMachineProgressChildrenOption] of AnsiString =
    ('smpcoHigherPriority', 'smpcoLowerPriority', 'smpcoAnyPriority',
      'smpcoNever'); // @addr $8FACC4

implementation

uses OSWUtils, XDMScript, XStateMachineLibrary, XHash, XMisc, SysUtils, StrUtils, debug, XRecordManager, OSWApplicationFileIO{$IFDEF CPUX86_64}{$IFDEF FPC}, XScriptHandleTable, XScriptBytecodeVM, XScriptModHooks{$IFNDEF LINUX}, XScriptJIT64{$ENDIF}{$ENDIF}{$ENDIF}{$IFDEF FPC}{$IFNDEF LINUX}, Windows, XScriptPerfTelemetry, XProject, XManager, XPicked{$ENDIF}{$ENDIF};

function FastLowerHash(const S: AnsiString): LongWord; {$IFDEF FPC}inline;{$ENDIF}
var
  I, Len: Integer;
  C: Byte;
  H: LongWord;
begin
  H := 2166136261;
  Len := Length(S);
  for I := 1 to Len do
  begin
    C := Byte(S[I]);
    if (C >= Ord('A')) and (C <= Ord('Z')) then
      C := C or $20;
    H := (H xor C) * 16777619;
  end;
  Result := H;
end;

function FastSameTextASCII(const A, B: AnsiString): Boolean; {$IFDEF FPC}inline;{$ENDIF}
var
  I, Len: Integer;
  CA, CB: Byte;
begin
  Len := Length(A);
  if Len <> Length(B) then
  begin
    Result := False;
    Exit;
  end;
  if Pointer(A) = Pointer(B) then
  begin
    Result := True;
    Exit;
  end;
  for I := 1 to Len do
  begin
    CA := Byte(A[I]);
    CB := Byte(B[I]);
    if CA <> CB then
    begin
      if (CA >= Ord('A')) and (CA <= Ord('Z')) then CA := CA or $20;
      if (CB >= Ord('A')) and (CB <= Ord('Z')) then CB := CB or $20;
      if CA <> CB then
      begin
        if (CA >= $80) or (CB >= $80) then
        begin
          Result := SameText(A, B);
          Exit;
        end;
        Result := False;
        Exit;
      end;
    end;
  end;
  Result := True;
end;

{$IFDEF FPC}{$IFNDEF LINUX}
const
  cUCRoleNormal                    = 0;
  cUCRoleShowUnitControl           = 1;
  cUCRoleInvalidates               = 2;
  cShowUnitControlMinCostMs        = 2.0;
  cShowUnitControlIntervalMs       = 80;
  cShowUnitControlActiveIntervalMs = 33;

var
  gShowUnitControlQpcFreq: Int64 = 0;
  gShowUnitControlIntervalTicks: Int64 = 0;
  gShowUnitControlActiveTicks: Int64 = 0;
  gShowUnitControlPairTicks: Int64 = 0;
  gShowUnitControlMsPerTick: Double = 0.0;
  gLastShowUnitControlQpc: Int64 = 0;
  gLastShowUnitControlCostMs: Double = 0.0;
  gShowUnitControlForceCalls: Integer = 2;
  gShowUnitControlPairUsed: Boolean = False;
  gLastShowUnitControlSelCount: Integer = -1;
  gLastShowUnitControlSelHash: PtrUInt = 0;
  gInShowUnitControl: Boolean = False;

procedure EnsureShowUnitControlQpcFreq;
begin
  if gShowUnitControlQpcFreq <= 0 then
  begin
    if (not Windows.QueryPerformanceFrequency(gShowUnitControlQpcFreq)) or (gShowUnitControlQpcFreq <= 0) then
      gShowUnitControlQpcFreq := 10000000;
    gShowUnitControlMsPerTick := 1000.0 / Double(gShowUnitControlQpcFreq);
    gShowUnitControlIntervalTicks := (gShowUnitControlQpcFreq * cShowUnitControlIntervalMs) div 1000;
    gShowUnitControlActiveTicks := (gShowUnitControlQpcFreq * cShowUnitControlActiveIntervalMs) div 1000;
    { 0.5 ms window catches immediate teardown+rebuild pairs in the same script call without matching next frame }
    gShowUnitControlPairTicks := gShowUnitControlQpcFreq div 2000;
    if gShowUnitControlPairTicks < 1 then
      gShowUnitControlPairTicks := 1;
  end;
end;

procedure GetPickedSelectionSnapshot(out SelCount: Integer; out SelHash: PtrUInt); inline;
var
  Proj: TXProject;
  Items: TPersistentObjectList;
  Cnt: Integer;
  H: PtrUInt;
begin
  SelCount := 0;
  SelHash := 0;
  if (DMScript = nil) or (DMScript.FProject = nil) then
    Exit;
  Proj := DMScript.FProject;
  if (Proj.FGameManager <> nil) and (Proj.FGameManager.FPickedObjects <> nil) and
     (Proj.FGameManager.FPickedObjects.FItems <> nil) then
  begin
    Items := Proj.FGameManager.FPickedObjects.FItems;
    Cnt := Items.Count;
    if Cnt > 0 then
    begin
      SelCount := Cnt;
      H := PtrUInt(Cnt) * 2654435761;
      H := H xor (PtrUInt(Items.List^[0]) shr 3);
      if Cnt > 1 then
        H := H xor ((PtrUInt(Items.List^[Cnt - 1]) shr 3) shl 7);
      if Cnt > 2 then
        H := H xor ((PtrUInt(Items.List^[Cnt shr 1]) shr 3) shl 13);
      SelHash := H;
      Exit;
    end;
  end;
  if (Proj.FEditManager <> nil) and (Proj.FEditManager.FPickedObjects <> nil) and
     (Proj.FEditManager.FPickedObjects.FItems <> nil) then
  begin
    Items := Proj.FEditManager.FPickedObjects.FItems;
    Cnt := Items.Count;
    if Cnt > 0 then
    begin
      SelCount := Cnt;
      H := PtrUInt(Cnt) * 2654435761;
      H := H xor (PtrUInt(Items.List^[0]) shr 3);
      if Cnt > 1 then
        H := H xor ((PtrUInt(Items.List^[Cnt - 1]) shr 3) shl 7);
      if Cnt > 2 then
        H := H xor ((PtrUInt(Items.List^[Cnt shr 1]) shr 3) shl 13);
      SelHash := H;
    end;
  end;
end;

function FastStartsWithTextASCII(const S, Prefix: AnsiString): Boolean; inline;
var
  I, PLen: Integer;
  CA, CB: Byte;
begin
  PLen := Length(Prefix);
  if Length(S) < PLen then
  begin
    Result := False;
    Exit;
  end;
  for I := 1 to PLen do
  begin
    CA := Byte(S[I]);
    CB := Byte(Prefix[I]);
    if CA <> CB then
    begin
      if (CA >= Ord('A')) and (CA <= Ord('Z')) then CA := CA or $20;
      if (CB >= Ord('A')) and (CB <= Ord('Z')) then CB := CB or $20;
      if CA <> CB then
      begin
        Result := False;
        Exit;
      end;
    end;
  end;
  Result := True;
end;
{$ENDIF}{$ENDIF}

{$IFDEF CPUX86_64}{$IFDEF FPC}
procedure LogBytecodeExecError(const StateName: AnsiString);
begin
  {$IFNDEF UTILITY}
  eLog('TXDWSState.Evaluate(%s): bytecode VM execution error', [StateName]);
  {$ENDIF}
end;

procedure LogBlockedEntryError(const StateName: AnsiString; EntryPoint: Pointer);
begin
  {$IFNDEF UTILITY}
  eLog('TXDWSState.Evaluate(%s): blocked non-bytecode entry 0x%x', [StateName, PtrUInt(EntryPoint)]);
  {$ENDIF}
end;

{ Isolated helper for >16 arguments so EvaluateFast has zero managed locals (no implicit SEH frame). }
procedure EvaluateManyArgs(State: TXDWSState; EntryPoint: Pointer;
  Args: TXStateMachineArgs; ArgCount: Integer);
var
  I: Integer;
  ArgVals: array of Pointer;
begin
  SetLength(ArgVals, ArgCount);
  for I := 0 to ArgCount - 1 do
    ArgVals[I] := Args.GetOrAddData(State.FArgumentIndices.Data^[I]);
  if IsBytecodeEntryPoint(EntryPoint) then
  begin
    if not ExecuteBytecodeEntryPoint(EntryPoint, ArgVals, State.FName) then
      LogBytecodeExecError(State.FName);
  end
  else
    CallScriptMethod(PtrInt(EntryPoint), ArgVals);
end;
{$ENDIF}{$ENDIF}

function FastTryParseInt32(const S: AnsiString; out Value: Integer): Boolean; {$IFDEF FPC}inline;{$ENDIF}
var
  I, Len: Integer;
  Neg: Boolean;
  Acc: Int64;
  D: Integer;
  C: AnsiChar;
begin
  Len := Length(S);
  if Len = 0 then
  begin
    Value := 0;
    Result := False;
    Exit;
  end;
  I := 1;
  C := S[1];
  Neg := False;
  if C = '-' then
  begin
    Neg := True;
    Inc(I);
  end
  else if C = '+' then
    Inc(I);
  if (I <= Len) and (Len - I <= 9) then
  begin
    Acc := 0;
    while I <= Len do
    begin
      D := Ord(S[I]) - Ord('0');
      if (D < 0) or (D > 9) then
      begin
        Result := TryStrToInt(S, Value);
        Exit;
      end;
      Acc := Acc * 10 + D;
      Inc(I);
    end;
    if Neg then
      Acc := -Acc;
    if (Acc >= Low(Integer)) and (Acc <= High(Integer)) then
    begin
      Value := Integer(Acc);
      Result := True;
      Exit;
    end;
    Value := 0;
    Result := False;
    Exit;
  end;
  Result := TryStrToInt(S, Value);
end;

{$IFDEF CPUX86_64}
{$IFDEF FPC}
function ParseStackIntOrHandle(const S: AnsiString): Integer; inline;
var
  Val32: Integer;
  Val64: Int64;
begin
  if S = '' then
  begin
    Result := 0;
    Exit;
  end;
  if FastTryParseInt32(S, Val32) then
  begin
    Result := Val32;
    Exit;
  end;
  if TryStrToInt64(S, Val64) and
     (Val64 > High(Int32)) and (Val64 <= $00007FFFFFFF0000) and
     ((Val64 and 7) = 0) and
     IsValidObjectAddr(PtrInt(Val64), TObject) then
    Result := ScriptObjToHandle(TObject(PtrInt(Val64)))
  else
    Result := 0;
end;
{$ENDIF}
{$ENDIF}

{ @routine $862740 TXStateMachine_Create }
constructor TXStateMachine.Create;
begin
  inherited Create;
  FOwnerHnd := 0;
  FCurrentState := nil;
  FCurrentStateIndex := -1;
  FTagObjectByStateMachine := 0;
  FStates := TPersistentObjectList.Create;
  FStack := TXStateMachineStack.Create;
  FArgs := nil;
  FLastIndex := -1;
end;
{ @end $862740 }

{ @routine $8627B8 TXStateMachine_Destroy }
destructor TXStateMachine.Destroy;
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  ScriptUnregisterObj(Self);
  {$ENDIF}{$ENDIF}
  Clear;
  FStack.Free;
  FStates.Free;
  inherited Destroy;
end;
{ @end $8627B8 }

{ @routine $8627F4 TXStateMachine_SaveToTextFile }
procedure TXStateMachine.SaveToTextFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  FFileScript := FileName;
  Stream := CreateFileStream(FileName, fmCreate, False);
  try
    SaveToStreamAsText(Stream);
  finally
    Stream.Free;
  end;
end;
{ @end $8627F4 }

{ @routine $862854 TXStateMachine_LoadFromTextFile }
procedure TXStateMachine.LoadFromTextFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  FFileScript := FileName;
  if FileStreamExists(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmOpenRead, False);
    try
      LoadFromStreamAsText(Stream);
    finally
      Stream.Free;
    end;
  end;
end;
{ @end $862854 }

{ @routine $8628BC TXStateMachine_Clear }
procedure TXStateMachine.Clear;
begin
  Flush;
  RemoveAndFreeStates;
  FStack.Clear;
  FCurrentState := nil;
  FCurrentStateIndex := -1;
  FTagObjectByStateMachine := 0;
  FreeArguments;
  FOwnerHnd := 0;
end;
{ @end $8628BC }

{ @routine $8628F4 TXStateMachine_ClearStates }
procedure TXStateMachine.ClearStates;
begin
  Flush;
  RemoveAndFreeStates;
  FCurrentState := nil;
  FCurrentStateIndex := -1;
  FTagObjectByStateMachine := 0;
end;
{ @end $8628F4 }

{ @routine $862918 TXStateMachine_ClearOwned }
procedure TXStateMachine.ClearOwned;
var
  I: Integer;
begin
  for I := StateCount - 1 downto 0 do
    if GetStates(I).GetOwner = Self then RemoveAndFreeState(GetStates(I));
  Flush;
  FStack.Clear;
  FCurrentState := nil;
  FCurrentStateIndex := -1;
  FTagObjectByStateMachine := 0;
  if FOwnerHnd = 0 then FreeArguments;
end;
{ @end $862918 }

{ @routine $862988 TXStateMachine_FromParserStruct }
procedure TXStateMachine.FromParserStruct(Node: TOSWParserStruct; Append: Boolean);
var
  States: TOSWParserStruct;
  Item: TOSWParserStruct;
  I: Integer;
  State: TXDWSState;
  Current: AnsiString;
begin
  if not Append then Clear;
  States := Node.GetChild('States');
  if Assigned(States) and (States.GetCount > 0) then
    for I := 0 to States.GetCount - 1 do
    begin
      Item := States.GetChildByIndex(I);
      if (I = States.GetCount - 1) and (Item.IsExists('Variables') or Item.IsExists('CurrentState')) then
      begin
        Current := Item.ReadAsString('CurrentState', '');
        FStack.LoadFromStruct(Item.GetChild('Variables'));
        SwitchToState(Current);
      end
      else
      begin
        State := TXDWSState.Create;
        AddState(State);
        State.FName := Item.ReadAsString('Name', '');
        State.FDescription := Item.ReadAsStrings('Description', State.FDescription, True);
        State.FFlags := [];
        if Item.ReadAsBoolean('ScenarioRecord', False) then Include(State.FFlags, scScenarioRecord);
        if Item.ReadAsBoolean('LanClientRecord', False) then Include(State.FFlags, scLanClientRecord);
        if Item.ReadAsBoolean('LanServerRecord', False) then Include(State.FFlags, scLanServerRecord);
        if Item.ReadAsBoolean('LanClientExecute', False) then Include(State.FFlags, scLanClientExecute);
        if Item.ReadAsBoolean('UsedFile', False) then Include(State.FFlags, scUsedFile);
        State.FUsedFileName := Item.ReadAsString('UsedFileName', '');
        if State.IsUsedFile then State.ReadUsedFile
        else Item.ReadAsStrings('Code', State.FCode, True);
        State.FChanged := False;
      end;
    end;
end;
{ @end $862988 }

{ @routine $862CC4 TXStateMachine_ToParserStruct }
procedure TXStateMachine.ToParserStruct(Node: TOSWParserStruct);
var
  States: TOSWParserStruct;
  I: Integer;
  Item: TOSWParserStruct;
begin
  States := Node.AddChild('States');
  for I := 0 to StateCount - 1 do
  begin
    Item := States.AddChild('*');
    Item.WriteAsString('Name', GetStates(I).FName);
    if not GetStates(I).IsUsedFile then Item.WriteAsStrings('Description', GetStates(I).FDescription, True);
    if scScenarioRecord in GetStates(I).FFlags then Item.WriteAsBoolean('ScenarioRecord', True);
    if scLanClientRecord in GetStates(I).FFlags then Item.WriteAsBoolean('LanClientRecord', True);
    if scLanServerRecord in GetStates(I).FFlags then Item.WriteAsBoolean('LanServerRecord', True);
    if scLanClientExecute in GetStates(I).FFlags then Item.WriteAsBoolean('LanClientExecute', True);
    if scUsedFile in GetStates(I).FFlags then Item.WriteAsBoolean('UsedFile', True);
    Item.WriteAsString('UsedFileName', GetStates(I).FUsedFileName);
    if GetStates(I).IsUsedFile then
    begin
      if GetStates(I).FChanged then GetStates(I).WriteUsedFile;
    end
    else Item.WriteAsStrings('Code', TXDWSState(GetStates(I)).FCode, True);
    GetStates(I).FChanged := False;
  end;
  Item := States.AddChild('*');
  Item.WriteAsString('CurrentState', GetCurrentStateName);
  FStack.SaveToStruct(Item.AddChild('Variables'));
end;
{ @end $862CC4 }

{ @routine $862FD4 TXStateMachine_LoadFromStreamAsText }
procedure TXStateMachine.LoadFromStreamAsText(Stream: TStream);
var
  Parser: TOSWParserEx;
  Item: TOSWParserStruct;
  I: Integer;
  State: TXDWSState;
  Current: AnsiString;
begin
  Parser := TOSWParserEx.Create;
  Parser.LoadFromStream(Stream);
  Clear;
  Current := '';
  if Parser.GetCount > 0 then
    for I := 0 to Parser.GetCount - 1 do
    begin
      Item := Parser.GetSection(I);
      if (I = Parser.GetCount - 1) and (Item.IsExists('Variables') or Item.IsExists('CurrentState')) then
      begin
        Current := Item.ReadAsString('CurrentState', '');
        FSaveVariables := Item.ReadAsBoolean('SaveVariables', True);
        if FSaveVariables then FStack.LoadFromStruct(Item.GetChild('Variables'));
        SwitchToState(Current);
      end
      else
      begin
        State := TXDWSState.Create;
        AddState(State);
        State.FName := Item.ReadAsString('Name', State.FName);
        State.FDescription := Item.ReadAsStrings('Description', State.FDescription, True);
        State.FFlags := [];
        if Item.ReadAsBoolean('ScenarioRecord', False) then Include(State.FFlags, scScenarioRecord);
        if Item.ReadAsBoolean('LanClientRecord', False) then Include(State.FFlags, scLanClientRecord);
        if Item.ReadAsBoolean('LanServerRecord', False) then Include(State.FFlags, scLanServerRecord);
        if Item.ReadAsBoolean('LanClientExecute', False) then Include(State.FFlags, scLanClientExecute);
        if Item.ReadAsBoolean('UsedFile', False) then Include(State.FFlags, scUsedFile);
        State.FUsedFileName := Item.ReadAsString('UsedFileName', '');
        if State.IsUsedFile then State.ReadUsedFile
        else Item.ReadAsStrings('Code', State.FCode, True);
        State.FChanged := False;
      end;
    end;
  Parser.Destroy;
end;
{ @end $862FD4 }

{ @routine $86333C TXStateMachine_SaveToStreamAsText }
procedure TXStateMachine.SaveToStreamAsText(Stream: TStream);
var
  I: Integer;
  Parser: TOSWParserEx;
  State: TXDWSState;
  Item: TOSWParserStruct;
begin
  Parser := TOSWParserEx.Create;
  for I := 0 to StateCount - 1 do
  begin
    State := TXDWSState(GetStates(I));
    Item := Parser.AddSection(nil, '', '', '');
    Item.WriteAsString('Name', State.FName);
    if not State.IsUsedFile then Item.WriteAsStrings('Description', State.FDescription, True);
    if scScenarioRecord in State.FFlags then Item.WriteAsBoolean('ScenarioRecord', True);
    if scLanClientRecord in State.FFlags then Item.WriteAsBoolean('LanClientRecord', True);
    if scLanServerRecord in State.FFlags then Item.WriteAsBoolean('LanServerRecord', True);
    if scLanClientExecute in State.FFlags then Item.WriteAsBoolean('LanClientExecute', True);
    if scUsedFile in State.FFlags then Item.WriteAsBoolean('UsedFile', True);
    Item.WriteAsString('UsedFileName', State.FUsedFileName);
    if State.IsUsedFile then
    begin
      if State.FChanged then State.WriteUsedFile;
    end
    else Item.WriteAsStrings('Code', State.FCode, True);
    State.FChanged := False;
  end;
  Item := Parser.AddSection(nil, '', '', '');
  Item.WriteAsString('CurrentState', GetCurrentStateName);
  Item.WriteAsBoolean('SaveVariables', FSaveVariables);
  if FSaveVariables then FStack.SaveToStruct(Item.AddChild('Variables'));
  Parser.SaveToStream(Stream);
  Parser.Free;
end;
{ @end $86333C }

{ @routine $863620 TXStateMachine_SaveToBinStream }
procedure TXStateMachine.SaveToBinStream(Stream: TStream);
var
  I, N: Integer;
  State: TXDWSState;
begin
  if Assigned(Stream) then
  begin
    N := StateCount;
    Stream.Write(N, SizeOf(N));
    for I := 0 to StateCount - 1 do
    begin
      State := TXDWSState(GetStates(I));
      if State.GetOwner = Self then
      begin
        N := 1;
        Stream.Write(N, SizeOf(N));
        SaveStrStream(Stream, State.FName);
        SaveStrStream(Stream, State.FDescription);
        SaveStrStream(Stream, State.FCode.Text);
        Stream.Write(State.FFlags, SizeOf(State.FFlags));
        if State.IsUsedFile then
        begin
          SaveStrStream(Stream, State.FUsedFileName);
          if State.FChanged then State.WriteUsedFile;
        end;
        State.FChanged := False;
      end
      else
      begin
        N := 0;
        Stream.Write(N, SizeOf(N));
      end;
    end;
    SaveStrStream(Stream, GetCurrentStateName);
    FStack.SaveToBinStream(Stream, Self);
  end;
end;
{ @end $863620 }

{ @routine $863780 TXStateMachine_LoadFromBinStream }
procedure TXStateMachine.LoadFromBinStream(Stream: TStream);
var
  Current: AnsiString;
  Stored, N, I: Integer;
  State: TXDWSState;
begin
  if Assigned(Stream) then
  begin
    ClearOwned;
    Stream.Read(N, SizeOf(N));
    for I := 0 to N - 1 do
    begin
      Stream.Read(Stored, SizeOf(Stored));
      if Stored = 1 then
      begin
        State := TXDWSState.Create;
        AddState(State);
        State.FName := LoadStrStream(Stream);
        State.FDescription := LoadStrStream(Stream);
        State.FCode.Text := LoadStrStream(Stream);
        Stream.Read(State.FFlags, SizeOf(State.FFlags));
        if State.IsUsedFile then
        begin
          State.FUsedFileName := LoadStrStream(Stream);
          State.ReadUsedFile;
        end;
        State.FChanged := False;
      end;
    end;
    Current := LoadStrStream(Stream);
    SwitchToState(Current);
    FStack.LoadFromBinStream(Stream, Self);
  end;
end;
{ @end $863780 }

function TryStripStateSuffix(const StateName, Suffix: AnsiString; out BaseName: AnsiString): Boolean;
var
  SLen, SufLen: Integer;
begin
  SLen := Length(StateName);
  SufLen := Length(Suffix);
  if (SLen > SufLen) and SameText(Copy(StateName, SLen - SufLen + 1, SufLen), Suffix) then
  begin
    BaseName := Copy(StateName, 1, SLen - SufLen);
    Result := True;
  end
  else
  begin
    BaseName := '';
    Result := False;
  end;
end;

{ @routine $8638E0 TXStateMachine_ExecuteState }
procedure TXStateMachine.ExecuteState(const state: AnsiString);
var
  Index: Integer;
  ScriptMgr: TXDMScript;
  Previous: TXStateMachine;
  FallbackState: AnsiString;
begin
  Index := IndexOfState(state);
  if Index < 0 then
  begin
    FallbackState := '';
    if TryStripStateSuffix(state, 'Better', FallbackState) then
      Index := IndexOfState(FallbackState);
    if (Index < 0) and TryStripStateSuffix(state, 'Mod', FallbackState) then
      Index := IndexOfState(FallbackState);
    if (Index < 0) and TryStripStateSuffix(state, 'Ex', FallbackState) then
      Index := IndexOfState(FallbackState);
    {$IFNDEF UTILITY}
    if Index >= 0 then
      eLog('TXStateMachine.ExecuteState: missing state [%s] (mod suffix conflict), falling back to [%s]', [state, FallbackState])
    else
      eLog('TXStateMachine.ExecuteState: missing state [%s]', [state]);
    {$ENDIF}
  end;
  if Index >= 0 then
  begin
    ScriptMgr := DMScript;
    if ScriptMgr.FProject.FRecordManager.ActionRecordExecuteStript(Self, Index) then
    begin
      Previous := ScriptMgr.FCurrentStateMachine;
      ScriptMgr.FCurrentStateMachine := Self;
      try
        TXBaseState(FStates.List^[Index]).Evaluate;
      finally
        ScriptMgr.FCurrentStateMachine := Previous;
      end;
    end;
  end;
end;
{ @end $8638E0 }

{ @routine $863934 TXStateMachine_ExecuteStateByIndex }
procedure TXStateMachine.ExecuteStateByIndex(const Stateind: Integer);
var
  ScriptMgr: TXDMScript;
  Previous: TXStateMachine;
begin
  if (Stateind >= 0) and (Stateind < FStates.Count) then
  begin
    ScriptMgr := DMScript;
    if ScriptMgr.FProject.FRecordManager.ActionRecordExecuteStript(Self, Stateind) then
    begin
      Previous := ScriptMgr.FCurrentStateMachine;
      ScriptMgr.FCurrentStateMachine := Self;
      try
        TXBaseState(FStates.List^[Stateind]).Evaluate;
      finally
        ScriptMgr.FCurrentStateMachine := Previous;
      end;
    end;
  end;
end;
{ @end $863934 }

{ @routine $863984 TXStateMachine_Evaluate }
procedure TXStateMachine.Evaluate;
var
  ScriptMgr: TXDMScript;
  Previous: TXStateMachine;
begin
  if FCurrentState <> nil then
  begin
    ScriptMgr := DMScript;
    if ScriptMgr.FProject.FRecordManager.ActionRecordExecuteStript(Self, FCurrentStateIndex) then
    begin
      Previous := ScriptMgr.FCurrentStateMachine;
      ScriptMgr.FCurrentStateMachine := Self;
      try
        FCurrentState.Evaluate;
      finally
        ScriptMgr.FCurrentStateMachine := Previous;
      end;
    end;
  end;
end;
{ @end $863984 }

{ @routine $8639CC TXStateMachine_DirectEvaluate }
procedure TXStateMachine.DirectEvaluate;
var
  ScriptMgr: TXDMScript;
  Saved: TXStateMachine;
begin
  if FCurrentState <> nil then
  begin
    ScriptMgr := DMScript;
    Saved := ScriptMgr.FCurrentStateMachine;
    ScriptMgr.FCurrentStateMachine := Self;
    try
      FCurrentState.Evaluate;
    finally
      ScriptMgr.FCurrentStateMachine := Saved;
    end;
  end;
end;
{ @end $8639CC }

{ @routine $8639FC TXStateMachine_Flush }
procedure TXStateMachine.Flush;
var
  I: Integer;
begin
  for I := StateCount - 1 downto 0 do
    if GetStates(I).GetOwner = Self then GetStates(I).Flush;
end;
{ @end $8639FC }

procedure TXStateMachine.SwitchToState(State: TXBaseState);
begin
  SetCurrentState(State);
end;

{ @routine $863A38 TXStateMachine_SwitchToState }
procedure TXStateMachine.SwitchToState(const State: AnsiString);
begin
  SetCurrentIndex(IndexOfState(State));
end;
{ @end $863A38 }

{ @routine $863A54 TXStateMachine_SwitchToStateByIndex }
procedure TXStateMachine.SwitchToStateByIndex(Index: Integer);
begin
  SetCurrentIndex(Index);
end;
{ @end $863A54 }

{ @routine $863A5C TXStateMachine_Initialize }
procedure TXStateMachine.Initialize;
begin
  SwitchToStateByIndex(0);
end;
{ @end $863A5C }

{ @routine $863A64 TXStateMachine_Compile }
procedure TXStateMachine.Compile;
var
  I: Integer;
begin
  for I := StateCount - 1 downto 0 do
    if not GetStates(I).FCompiled then GetStates(I).Compile;
end;
{ @end $863A64 }

{ @routine $863AA0 TXStateMachine_GetStates }
function TXStateMachine.GetStates(Index: Integer): TXBaseState;
begin
  if (Index >= 0) and (Index < StateCount) then Result := TXBaseState(FStates[Index])
  else Result := nil;
end;
{ @end $863AA0 }

{ @routine $863AC8 TXStateMachine_SetCurrentState }
procedure TXStateMachine.SetCurrentState(State: TXBaseState);
begin
  if Assigned(State) and ((PtrInt(State.FOwner) = FOwnerHnd) or (PtrInt(Self) = PtrInt(State.FOwner))) then
  begin
    FCurrentState := State;
    FCurrentStateIndex := State.FIndex;
  end
  else if State = nil then
  begin
    FCurrentState := nil;
    FCurrentStateIndex := -1;
  end;
end;
{ @end $863AC8 }

{ @routine $863AF4 TXStateMachine_SetCurrentIndex }
procedure TXStateMachine.SetCurrentIndex(Index: Integer);
begin
  if (Index >= 0) and (Index < StateCount) then
  begin
    FCurrentState := TXBaseState(FStates[Index]);
    FCurrentStateIndex := Index;
  end
  else
  begin
    FCurrentState := nil;
    FCurrentStateIndex := -1;
  end;
end;
{ @end $863AF4 }

{ @routine $863B2C TXStateMachine_GetCurrentStateName }
function TXStateMachine.GetCurrentStateName: AnsiString;
begin
  if Assigned(FCurrentState) then Result := FCurrentState.FName else Result := '';
end;
{ @end $863B2C }

procedure TXStateMachine.SetCurrentStateName(const Name: AnsiString);
begin
  SetCurrentIndex(IndexOfState(Name));
end;

{ @routine $863B54 TXStateMachine_StateCount }
function TXStateMachine.StateCount: Integer;
begin
  Result := FStates.Count;
end;
{ @end $863B54 }

{ @routine $863B5C TXStateMachine_AddState }
function TXStateMachine.AddState(State: TXBaseState): Integer;
begin
  if State.GetOwner = nil then
  begin
    State.SetOwner(Self);
    State.FIndex := FStates.Count;
  end;
  Result := FStates.Add(State);
end;
{ @end $863B5C }

{ @routine $863B8C TXStateMachine_AddNewState }
function TXStateMachine.AddNewState: TXBaseState;
begin
  Result := TXDWSState.Create;
  AddState(Result);
end;
{ @end $863B8C }

{ @routine $863BAC TXStateMachine_RemoveAndFreeStates }
procedure TXStateMachine.RemoveAndFreeStates;
var
  I: Integer;
begin
  for I := StateCount - 1 downto 0 do
  begin
    if GetStates(I).GetOwner = Self then
    begin
      GetStates(I).SetOwner(nil);
      GetStates(I).Free;
    end;
    FStates.Remove(GetStates(I));
  end;
end;
{ @end $863BAC }

{ @routine $863C0C TXStateMachine_RemoveAndFreeState }
procedure TXStateMachine.RemoveAndFreeState(State: TXBaseState);
begin
  FStates.Remove(State);
  if State.GetOwner = Self then
  begin
    State.SetOwner(nil);
    State.Free;
  end;
end;
{ @end $863C0C }

function TXStateMachine.IndexOfState(State: TXBaseState): Integer;
begin
  Result := State.FIndex;
end;

{ @routine $863C3C TXStateMachine_IndexOfState }
function TXStateMachine.IndexOfState(const Statename: AnsiString): Integer;
var
  I, Count: Integer;
  State: TXBaseState;
begin
  Count := FStates.Count;
  if (FLastIndex >= 0) and (FLastIndex < Count) then
  begin
    State := TXBaseState(FStates.List^[FLastIndex]);
    if (State <> nil) and FastSameTextASCII(State.FName, Statename) then
    begin
      Result := FLastIndex;
      Exit;
    end;
  end;
  FLastIndex := -1;
  for I := 0 to Count - 1 do
  begin
    State := TXBaseState(FStates.List^[I]);
    if (State <> nil) and FastSameTextASCII(State.FName, Statename) then
    begin
      FLastIndex := I;
      Break;
    end;
  end;
  Result := FLastIndex;
  {$IFNDEF UTILITY}
  if (Result = -1) and (Statename <> '') then
    eLog('error (%s): TXStateMachine.IndexOfState(%s)', [FFileScript, Statename]);
  {$ENDIF}
end;
{ @end $863C3C }

{ @routine $863D4C TXStateMachine_StateByName }
function TXStateMachine.StateByName(const Name: AnsiString): TXBaseState;
var
  I, Count: Integer;
  State: TXBaseState;
begin
  Count := FStates.Count;
  if (FLastIndex >= 0) and (FLastIndex < Count) then
  begin
    State := TXBaseState(FStates.List^[FLastIndex]);
    if (State <> nil) and FastSameTextASCII(State.FName, Name) then
    begin
      Result := State;
      Exit;
    end;
  end;
  FLastIndex := -1;
  Result := nil;
  for I := 0 to Count - 1 do
  begin
    State := TXBaseState(FStates.List^[I]);
    if (State <> nil) and FastSameTextASCII(State.FName, Name) then
    begin
      FLastIndex := I;
      Result := State;
      Break;
    end;
  end;
  {$IFNDEF UTILITY}
  if (Result = nil) and (Name <> '') then
    eLog('error (%s): TXStateMachine.StateByName(%s)', [FFileScript, Name]);
  {$ENDIF}
end;
{ @end $863D4C }

{ @routine $863E74 TXStateMachine_StateNameByIndex }
function TXStateMachine.StateNameByIndex(const Stateind: Integer): AnsiString;
begin
  if (StateInd >= 0) and (StateInd < FStates.Count) then
    Result := GetStates(StateInd).FName
  else Result := '';
end;
{ @end $863E74 }

{ @routine $863EAC TXStateMachine_Exchange }
procedure TXStateMachine.Exchange(Index1, Index2: Integer);
begin
  FStates.Exchange(Index1, Index2);
end;
{ @end $863EAC }

{ @routine $863EB8 TXStateMachine_Assign }
procedure TXStateMachine.Assign(Source: TXStateMachine);
var
  I: Integer;
begin
  if not (Source is TXStateMachine) then Exit;
  Clear;
  FTagObjectByStateMachine := Source.FTagObjectByStateMachine;
  FSaveVariables := Source.FSaveVariables;
  for I := 0 to Source.StateCount - 1 do AddState(Source.GetStates(I));
  FStack.Assign(Source.FStack);
  FFileScript := Source.FFileScript;
  if Source.FCurrentState <> nil then SwitchToState(Source.GetCurrentStateName)
  else SwitchToStateByIndex(-1);
  if Source.FOwnerHnd = 0 then FOwnerHnd := PtrInt(Source) else FOwnerHnd := Source.FOwnerHnd;
  if Source.FArgs = nil then FreeArguments
  else
  begin
    GetOrCreateArguments;
    FArgs.Assign(Source.FArgs);
  end;
end;
{ @end $863EB8 }

{ @routine $863FB4 TXStateMachine_GetValue }
function TXStateMachine.GetValue(const AName: AnsiString): AnsiString;
begin
  Result := FStack.GetValueByName(AName);
end;
{ @end $863FB4 }

{ @routine $863FD0 TXStateMachine_SetValue }
procedure TXStateMachine.SetValue(const AName, Value: AnsiString);
begin
  FStack.SetValueByName(AName, Value);
end;
{ @end $863FD0 }

{ @routine $863FDC TXStateMachine_GetFloatValue }
function TXStateMachine.GetFloatValue(const AName: AnsiString): Single;
var
  S: AnsiString;
begin
  S := FStack.GetValueByName(AName);
  if (S = '') or ((Length(S) = 1) and (S[1] = '0')) then
    Result := 0
  else
    Result := OSWUtils.StrToFloatDef(S, 0);
end;
{ @end $863FDC }

{ @routine $864040 TXStateMachine_SetFloatValue }
procedure TXStateMachine.SetFloatValue(const AName: AnsiString; Value: Single);
begin
  FStack.SetValueByName(AName, FloatToStrDot(Value));
end;
{ @end $864040 }

{ @routine $86409C TXStateMachine_GetIntValue }
function TXStateMachine.GetIntValue(const AName: AnsiString): Integer;
var
  V: Integer;
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Result := ParseStackIntOrHandle(FStack.GetValueByName(AName));
  {$ELSE}
  if FastTryParseInt32(FStack.GetValueByName(AName), V) then Result := V
  else Result := 0;
  {$ENDIF}{$ELSE}
  if FastTryParseInt32(FStack.GetValueByName(AName), V) then Result := V
  else Result := 0;
  {$ENDIF}
end;
{ @end $86409C }

{ @routine $8640F4 TXStateMachine_SetIntValue }
procedure TXStateMachine.SetIntValue(const AName: AnsiString; Value: Integer);
begin
  FStack.SetValueByName(AName, IntToStr(Value));
end;
{ @end $8640F4 }

{ @routine $86414C TXStateMachine_GetBoolValue }
function TXStateMachine.GetBoolValue(const AName: AnsiString): Boolean;
var
  S: AnsiString;
  Len: Integer;
begin
  S := FStack.GetValueByName(AName);
  Len := Length(S);
  if Len = 1 then
    Result := S[1] = '1'
  else if Len = 4 then
    Result := FastSameTextASCII(S, 'true')
  else
    Result := False;
end;
{ @end $86414C }

{ @routine $8641D8 TXStateMachine_SetBoolValue }
procedure TXStateMachine.SetBoolValue(const AName: AnsiString; Value: Boolean);
begin
  if Value then FStack.SetValueByName(AName, '1')
  else FStack.SetValueByName(AName, '0');
end;
{ @end $8641D8 }

{ @routine $864210 TXStateMachine_GetValueByInd }
function TXStateMachine.GetValueByInd(const Index: Integer): AnsiString;
begin
  Result := FStack.GetValueByIndex(Index);
end;
{ @end $864210 }

{ @routine $86422C TXStateMachine_SetValueByInd }
procedure TXStateMachine.SetValueByInd(const Index: Integer; const Value: AnsiString);
begin
  FStack.SetValueByIndex(Index, Value);
end;
{ @end $86422C }

{ @routine $864238 TXStateMachine_GetFloatValueByInd }
function TXStateMachine.GetFloatValueByInd(const Index: Integer): Single;
var
  S: AnsiString;
begin
  S := FStack.GetValueByIndex(Index);
  if (S = '') or ((Length(S) = 1) and (S[1] = '0')) then
    Result := 0
  else
    Result := OSWUtils.StrToFloatDef(S, 0);
end;
{ @end $864238 }

{ @routine $86429C TXStateMachine_SetFloatValueByInd }
procedure TXStateMachine.SetFloatValueByInd(const Index: Integer; Value: Single);
begin
  FStack.SetValueByIndex(Index, FloatToStrDot(Value));
end;
{ @end $86429C }

{ @routine $8642F8 TXStateMachine_GetIntValueByInd }
function TXStateMachine.GetIntValueByInd(const Index: Integer): Integer;
var
  V: Integer;
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Result := ParseStackIntOrHandle(FStack.GetValueByIndex(Index));
  {$ELSE}
  if FastTryParseInt32(FStack.GetValueByIndex(Index), V) then Result := V
  else Result := 0;
  {$ENDIF}{$ELSE}
  if FastTryParseInt32(FStack.GetValueByIndex(Index), V) then Result := V
  else Result := 0;
  {$ENDIF}
end;
{ @end $8642F8 }

{ @routine $864350 TXStateMachine_SetIntValueByInd }
procedure TXStateMachine.SetIntValueByInd(const Index: Integer; Value: Integer);
begin
  FStack.SetValueByIndex(Index, IntToStr(Value));
end;
{ @end $864350 }

{ @routine $8643A8 TXStateMachine_GetBoolValueByInd }
function TXStateMachine.GetBoolValueByInd(const Index: Integer): Boolean;
var
  S: AnsiString;
  Len: Integer;
begin
  S := FStack.GetValueByIndex(Index);
  Len := Length(S);
  if Len = 1 then
    Result := S[1] = '1'
  else if Len = 4 then
    Result := FastSameTextASCII(S, 'true')
  else
    Result := False;
end;
{ @end $8643A8 }

{ @routine $86444C TXStateMachine_SetBoolValueByInd }
procedure TXStateMachine.SetBoolValueByInd(const Index: Integer; Value: Boolean);
begin
  if Value then FStack.SetValueByIndex(Index, '1')
  else FStack.SetValueByIndex(Index, '0');
end;
{ @end $86444C }

{ @routine $864484 TXStateMachine_GetNameByInd }
function TXStateMachine.GetNameByInd(index: Integer): AnsiString;
begin
  Result := FStack.GetNameByIndex(Index);
end;
{ @end $864484 }

{ @routine $8644A0 TXStateMachine_SetNameByInd }
procedure TXStateMachine.SetNameByInd(const Index: Integer; const AName: AnsiString);
begin
  FStack.SetNameByIndex(Index, AName);
end;
{ @end $8644A0 }

{ @routine $8644AC TXStateMachine_GetVariablesCount }
function TXStateMachine.GetVariablesCount: Integer;
begin
  Result := FStack.GetCount;
end;
{ @end $8644AC }

{ @routine $8644B8 TXStateMachine_SetVariablesCount }
procedure TXStateMachine.SetVariablesCount(const Count: Integer);
begin
  if Count < FStack.GetCount then
    while Count < FStack.GetCount do FStack.Delete(FStack.GetCount - 1)
  else
    while Count > FStack.GetCount do FStack.Add('', '');
end;
{ @end $8644B8 }

{ @routine $86450C TXStateMachine_ValueExistsByName }
function TXStateMachine.GetValueExisted(const name: AnsiString): Boolean; // @identity ValueExistsByName
begin
  Result := FStack.IndexOfName(Name) >= 0;
end;
{ @end $86450C }

{ @routine $864524 TXStateMachine_GetValueExisted }
function TXStateMachine.GetValueExisted(index: Integer): Boolean;
begin
  Result := (Index >= 0) and (Index < FStack.GetCount);
end;
{ @end $864524 }

{ @routine $864544 TXStateMachine_CodeChanged }
function TXStateMachine.CodeChanged: Boolean;
var
  I: Integer;
begin
  Result := False;
  for I := StateCount - 1 downto 0 do
    if GetStates(I).FChanged then
    begin
      Result := True;
      Exit;
    end;
end;
{ @end $864544 }

{ @routine $86457C TXStateMachine_GetOrCreateArguments }
function TXStateMachine.GetOrCreateArguments: TXStateMachineArgs;
begin
  if FArgs = nil then FArgs := TXStateMachineArgs.Create(Self);
  Result := FArgs;
end;
{ @end $86457C }

procedure TXStateMachine.ClearArguments;
begin
  if Assigned(FArgs) then FArgs.ClearInfoData;
end;

{ @routine $86459C TXStateMachine_FreeArguments }
procedure TXStateMachine.FreeArguments;
begin
  if Assigned(FArgs) then
  begin
    FArgs.Free;
    FArgs := nil;
  end;
end;
{ @end $86459C }

{ @routine $8645B4 TXStateMachine_GetInstrSize }
function TXStateMachine.GetInstrSize: Integer;
var
  I: Integer;
begin
  Result := 0;
  for I := StateCount - 1 downto 0 do
    Result := Result + GetStates(I).InstrSize;
end;
{ @end $8645B4 }

{ @routine $8645E8 TXStateMachine_GetCodeSize }
function TXStateMachine.GetCodeSize: Integer;
var
  I: Integer;
begin
  Result := 0;
  for I := StateCount - 1 downto 0 do
    Result := Result + GetStates(I).CodeSize;
end;
{ @end $8645E8 }

{ @routine $86461C TXStateMachine_GetInstrMD5Checksum }
function TXStateMachine.GetInstrMD5Checksum: AnsiString;
var
  Buffer: Pointer;
  Size, I: Integer;
begin
  Result := '';
  for I := 0 to StateCount - 1 do
  begin
    Buffer := GetStates(I).Instr;
    Size := GetStates(I).InstrSize;
    Result := Result + GetMD5Checksum(Buffer, Size);
  end;
  Result := GetMD5ChecksumFromString(Result);
end;
{ @end $86461C }

{ @routine $8646D8 TXStateMachine_GetCodeMD5Checksum }
function TXStateMachine.GetCodeMD5Checksum: AnsiString;
var
  I: Integer;
begin
  Result := '';
  for I := 0 to StateCount - 1 do
    if GetStates(I) is TXDWSState then
      Result := Result + GetMD5ChecksumFromString(TXDWSState(GetStates(I)).FCode.Text);
  Result := GetMD5ChecksumFromString(Result);
end;
{ @end $8646D8 }

{ @routine $86479C TXBaseState_SetOwner }
procedure TXBaseState.SetOwner(Value: TXStateMachine);
begin
  FOwner := Value;
end;
{ @end $86479C }

{ @routine $8647A0 TXBaseState_GetOwner }
function TXBaseState.GetOwner: TXStateMachine;
begin
  Result := FOwner;
end;
{ @end $8647A0 }

{ @routine $8647A4 TXBaseState_Create }
constructor TXBaseState.Create;
begin
  inherited Create;
  FOwner := nil;
  FName := 'NewState';
  FDescription := '';
  FCompiled := False;
  FFlags := [];
  FUsedFileName := '';
  FIndex := -1;
end;
{ @end $8647A4 }

{ @routine $864828 TXBaseState_Destroy }
destructor TXBaseState.Destroy;
begin
  inherited Destroy;
end;
{ @end $864828 }

{ @routine $864850 TXBaseState_Assign }
procedure TXBaseState.Assign(Source: TXBaseState);
begin
  if Source is TXBaseState then
  begin
    FName := (Source as TXBaseState).FName;
    FDescription := (Source as TXBaseState).FDescription;
    FFlags := (Source as TXBaseState).FFlags;
    FUsedFileName := (Source as TXBaseState).FUsedFileName;
  end;
end;
{ @end $864850 }

{ @routine $864888 TXBaseState_IsUsedFile }
function TXBaseState.IsUsedFile: Boolean;
begin
  Result := scUsedFile in FFlags;
end;
{ @end $864888 }

{ @routine $864890 TXBaseState_Instr }
function TXBaseState.Instr: Pointer;
begin
  Result := nil;
end;
{ @end $864890 }

{ @routine $864894 TXBaseState_InstrSize }
function TXBaseState.InstrSize: Integer;
begin
  Result := 0;
end;
{ @end $864894 }

{ @routine $864898 TXBaseState_CodeSize }
function TXBaseState.CodeSize: Integer;
begin
  Result := 0;
end;
{ @end $864898 }

{ @routine $86489C TXDWSState_Assign }
procedure TXDWSState.Assign(Source: TXBaseState);
begin
  inherited Assign(Source);
  if Source is TXDWSState then
  begin
    FCode.Text := TXDWSState(Source).FCode.Text;
    FChanged := False;
    Flush;
  end;
end;
{ @end $86489C }

{ @routine $864914 TXDWSState_Create }
constructor TXDWSState.Create;
begin
  inherited Create;
  FCode := TStringList.Create;
  {$IFDEF LINUX}FCode.TextLineBreakStyle := tlbsCRLF;{$ENDIF}
  FCode.OnChange := OnCodeChanged;
  FChanged := True;
  FProgram := nil;
  FCompiled := False;
  FOwner := nil;
  FBreakpoints := nil;
  FArgumentIndices := nil;
  {$IFDEF FPC}{$IFNDEF LINUX}
  FUnitControlRole := cUCRoleNormal;
  FIsNothingState := False;
  {$ENDIF}{$ENDIF}
end;
{ @end $864914 }

{ @routine $86498C TXDWSState_Destroy }
destructor TXDWSState.Destroy;
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  ScriptUnregisterObj(Self);
  {$ENDIF}{$ENDIF}
  Flush;
  FCode.Free;
  FBreakpoints := nil;
  FreeArgsIndices;
  inherited Destroy;
end;
{ @end $86498C }

{ @routine $8649D8 TXDWSState_OnCodeChanged }
procedure TXDWSState.OnCodeChanged(Sender: TObject);
begin
  FChanged := True;
  if IsDMScriptInitialized then DMScript.OnCodeChanged(Self);
end;
{ @end $8649D8 }

{ @routine $8649F8 TXDWSState_GetOptions }
function TXDWSState.GetOptions: TDSOptions;
begin
  if GetDebugger then Result := [dsoDebug]
  else Result := [dsoOptimization];
  if GetRangeChecking then Result := Result + [dsoRangeChecking];
end;
{ @end $8649F8 }

{ @routine $864A3C TXDWSState_GetRangeChecking }
function TXDWSState.GetRangeChecking: Boolean;
begin
  Result := scRangeChecking in FFlags;
end;
{ @end $864A3C }

{ @routine $864A44 TXDWSState_SetRangeChecking }
procedure TXDWSState.SetRangeChecking(Value: Boolean);
begin
  if Value <> GetRangeChecking then
  begin
    if Value then FFlags := FFlags + [scRangeChecking]
    else FFlags := FFlags - [scRangeChecking];
    FCompiled := False;
  end;
end;
{ @end $864A44 }

{ @routine $864A80 TXDWSState_GetDebugger }
function TXDWSState.GetDebugger: Boolean;
begin
  Result := scDebugger in FFlags;
end;
{ @end $864A80 }

{ @routine $864A88 TXDWSState_SetDebugger }
procedure TXDWSState.SetDebugger(Value: Boolean);
begin
  if Value <> GetDebugger then
  begin
    if Value then FFlags := FFlags + [scDebugger]
    else FFlags := FFlags - [scDebugger];
    FCompiled := False;
  end;
end;
{ @end $864A88 }

procedure TXDWSState.SetCode(Value: TStringList);
begin
  if Assigned(Value) then FCode.Text := Value.Text;
end;

{ @routine $864AC4 TXDWSState_SetProg }
procedure TXDWSState.SetProg(Value: TDSProgram);
begin
  Flush;
  FProgram := Value;
  FCompiled := True;
  {$IFDEF FPC}{$IFNDEF LINUX}
  UpdateUnitControlRole;
  {$ENDIF}{$ENDIF}
  if FProgram <> nil then
  begin
    TDSProgram(FProgram).DebugOwner := Self;
    SetupArgsIndices;
  end;
end;
{ @end $864AC4 }

{$IFDEF FPC}{$IFNDEF LINUX}
procedure TXDWSState.UpdateUnitControlRole;
begin
  FIsNothingState := FastSameTextASCII(FName, 'Nothing');
  if FastSameTextASCII(FName, 'ShowUnitControl') then
    FUnitControlRole := cUCRoleShowUnitControl
  else if (Length(FName) >= 5) and (
    (FastStartsWithTextASCII(FName, 'Event') and
      (not FastSameTextASCII(FName, 'EventMouseMove')) and
      (not FastSameTextASCII(FName, 'EventProgress')) and
      (not FastSameTextASCII(FName, 'EventIdle')) and
      (not FastSameTextASCII(FName, 'EventTick')) and
      (not FastSameTextASCII(FName, 'EventFrame')) and
      (not FastSameTextASCII(FName, 'EventTimer'))) or
    (FastStartsWithTextASCII(FName, 'OnMouse') and
      (not FastSameTextASCII(FName, 'OnMouseMove'))) or
    FastStartsWithTextASCII(FName, 'OnKey') or
    FastStartsWithTextASCII(FName, 'OnShortcut') or
    FastStartsWithTextASCII(FName, 'OnClick') or
    FastSameTextASCII(FName, 'OnClear') or
    FastStartsWithTextASCII(FName, 'Select')) then
    FUnitControlRole := cUCRoleInvalidates
  else
    FUnitControlRole := cUCRoleNormal;
end;

procedure TXDWSState.EvaluateShowUnitControl;
var
  NowQpc, EndQpc, ElapsedTicks: Int64;
  CurSelCount: Integer;
  CurSelHash: PtrUInt;
  SelChanged, ZeroTransition, IsPairedFollowup: Boolean;
begin
  if gInShowUnitControl then
  begin
    if ScriptPerfIsCapturing then
      EvaluateProfiled
    else
      EvaluateFast;
    Exit;
  end;
  if gShowUnitControlQpcFreq <= 0 then
    EnsureShowUnitControlQpcFreq;
  NowQpc := ScriptPerfNowTicks;
  GetPickedSelectionSnapshot(CurSelCount, CurSelHash);
  SelChanged := (CurSelCount <> gLastShowUnitControlSelCount) or
                (CurSelHash <> gLastShowUnitControlSelHash);
  ZeroTransition := (gLastShowUnitControlSelCount <= 0) xor (CurSelCount <= 0);
  if gLastShowUnitControlQpc <> 0 then
    ElapsedTicks := NowQpc - gLastShowUnitControlQpc
  else
    ElapsedTicks := gShowUnitControlIntervalTicks;
  if ElapsedTicks < 0 then
    ElapsedTicks := gShowUnitControlIntervalTicks;

  IsPairedFollowup := (not gShowUnitControlPairUsed) and
                      (gLastShowUnitControlQpc <> 0) and
                      (ElapsedTicks < gShowUnitControlPairTicks);

  if gShowUnitControlForceCalls > 0 then
  begin
    Dec(gShowUnitControlForceCalls);
    gShowUnitControlPairUsed := (gShowUnitControlForceCalls = 0);
  end
  else if ZeroTransition then
  begin
    { Instant refresh on 0 -> >0 or >0 -> 0 transition, plus its paired rebuild call }
    gShowUnitControlForceCalls := 1;
    gShowUnitControlPairUsed := False;
  end
  else if IsPairedFollowup then
  begin
    { Allow the immediate rebuild call following a teardown call in the same frame }
    gShowUnitControlPairUsed := True;
  end
  else if SelChanged then
  begin
    { Active drag-box selection over many units: cap expensive refreshes at 30 Hz
      and keep teardown+rebuild paired so the panel never goes blank }
    if (gLastShowUnitControlCostMs >= cShowUnitControlMinCostMs) and
       (ElapsedTicks < gShowUnitControlActiveTicks) then
      Exit;
    gShowUnitControlForceCalls := 1;
    gShowUnitControlPairUsed := False;
  end
  else
  begin
    { Steady-state selection: keep 80 ms throttle when ShowUnitControl is expensive }
    if (gLastShowUnitControlCostMs >= cShowUnitControlMinCostMs) and
       (ElapsedTicks < gShowUnitControlIntervalTicks) then
      Exit;
    gShowUnitControlPairUsed := False;
  end;

  gLastShowUnitControlSelCount := CurSelCount;
  gLastShowUnitControlSelHash := CurSelHash;
  gInShowUnitControl := True;
  try
    if ScriptPerfIsCapturing then
      EvaluateProfiled
    else
      EvaluateFast;
  finally
    gInShowUnitControl := False;
    EndQpc := ScriptPerfNowTicks;
    gLastShowUnitControlQpc := EndQpc;
    if EndQpc >= NowQpc then
      gLastShowUnitControlCostMs := Double(EndQpc - NowQpc) * gShowUnitControlMsPerTick
    else
      gLastShowUnitControlCostMs := 0.0;
  end;
end;

procedure TXDWSState.EvaluateProfiled;
var
  EntryPoint: Pointer;
  PerfT0, PerfT1: Int64;
  {$IFDEF CPUX86_64}
  PerfJitBefore, PerfFbBefore: Int64;
  {$ENDIF}
  PerfUsedJit: Boolean;
begin
  EntryPoint := TDSProgram(FProgram).Address;
  PerfT0 := ScriptPerfNowTicks;
  {$IFDEF CPUX86_64}
  PerfJitBefore := 0;
  PerfFbBefore := 0;
  if GlobalScriptJIT64 <> nil then
  begin
    PerfJitBefore := GlobalScriptJIT64.GetStats.ExecutionsJIT;
    PerfFbBefore := GlobalScriptJIT64.GetStats.ExecutionsFallback;
  end;
  {$ENDIF}
  try
    EvaluateFast;
    PerfT1 := ScriptPerfNowTicks;
    {$IFDEF CPUX86_64}
    PerfUsedJit := (GlobalScriptJIT64 <> nil) and
                   (GlobalScriptJIT64.GetStats.ExecutionsJIT > PerfJitBefore);
    if PerfUsedJit and
       (GlobalScriptJIT64.GetStats.ExecutionsFallback > PerfFbBefore) and
       (EntryPoint <> nil) and IsBytecodeEntryPoint(EntryPoint) then
      PerfUsedJit := GlobalScriptJIT64.CanJITFunction(
        PXScriptEntryPoint(EntryPoint)^.Module,
        PXScriptEntryPoint(EntryPoint)^.FuncId);
    {$ELSE}
    PerfUsedJit := False;
    {$ENDIF}
    if FUsedFileName <> '' then
      ScriptPerfRecordState(Self, FName, FUsedFileName, PerfT1 - PerfT0, PerfUsedJit)
    else if FOwner <> nil then
      ScriptPerfRecordState(Self, FName, FOwner.FFileScript, PerfT1 - PerfT0, PerfUsedJit)
    else
      ScriptPerfRecordState(Self, FName, '', PerfT1 - PerfT0, PerfUsedJit);
  except
    on E: Exception do
    begin
      {$IFNDEF UTILITY}eLog('TXDWSState.Evaluate(%s) exception: %s: %s', [FName, E.ClassName, E.Message]);{$ENDIF}
      raise;
    end;
  end;
end;
{$ENDIF}{$ENDIF}

{$IFDEF FPC}
procedure TXDWSState.EvaluateFast;
var
  I, Idx, ArgCount, ArgValCount: Integer;
  {$IFDEF CPUX86_64}
  StackArgs: array[0..15] of Pointer;
  Arg0: Pointer;
  ArgValues: TPtrList;
  ArgValData: PPointerList;
  {$ELSE}
  Argument: Pointer;
  {$ENDIF}
  EntryPoint: Pointer;
  Args: TXStateMachineArgs;
begin
  {$IFDEF CPUX86_64}
  EntryPoint := TDSProgram(FProgram).Address;
  if EntryPoint = nil then
    Exit;
  if (FArgumentIndices = nil) or (FArgumentIndices.Count = 0) then
  begin
    if IsBytecodeEntryPoint(EntryPoint) then
    begin
      if not ExecuteBytecodeEntryPoint(EntryPoint, [], FName) then
        LogBytecodeExecError(FName);
    end
    else
      LogBlockedEntryError(FName, EntryPoint);
    Exit;
  end;
  ArgCount := FArgumentIndices.Count;
  Args := DMScript.FCurrentStateMachine.FArgs;
  if Args = nil then
    Args := DMScript.FCurrentStateMachine.GetOrCreateArguments;
  if ArgCount = 1 then
  begin
    Idx := FArgumentIndices.Data^[0];
    ArgValues := Args.FValues;
    if (ArgValues <> nil) and (Idx >= 0) and (Idx < ArgValues.Count) then
      Arg0 := ArgValues.Data^[Idx]
    else
      Arg0 := nil;
    if Arg0 = nil then
      Arg0 := Args.GetOrAddData(Idx);
    if IsBytecodeEntryPoint(EntryPoint) then
    begin
      if not ExecuteBytecodeEntryPoint(EntryPoint, [Arg0], FName) then
        LogBytecodeExecError(FName);
    end
    else
      CallScriptMethod(PtrInt(EntryPoint), [Arg0]);
    Exit;
  end;
  if ArgCount <= 16 then
  begin
    ArgValues := Args.FValues;
    if ArgValues <> nil then
    begin
      ArgValCount := ArgValues.Count;
      ArgValData := ArgValues.Data;
    end
    else
    begin
      ArgValCount := 0;
      ArgValData := nil;
    end;
    for I := 0 to ArgCount - 1 do
    begin
      Idx := FArgumentIndices.Data^[I];
      if (Idx >= 0) and (Idx < ArgValCount) then
        Arg0 := ArgValData^[Idx]
      else
        Arg0 := nil;
      if Arg0 = nil then
      begin
        Arg0 := Args.GetOrAddData(Idx);
        ArgValues := Args.FValues;
        if ArgValues <> nil then
        begin
          ArgValCount := ArgValues.Count;
          ArgValData := ArgValues.Data;
        end;
      end;
      StackArgs[I] := Arg0;
    end;
    if IsBytecodeEntryPoint(EntryPoint) then
    begin
      if not ExecuteBytecodeEntryPoint(EntryPoint, Slice(StackArgs, ArgCount), FName) then
        LogBytecodeExecError(FName);
    end
    else
      CallScriptMethod(PtrInt(EntryPoint), Slice(StackArgs, ArgCount));
    Exit;
  end;
  EvaluateManyArgs(Self, EntryPoint, Args, ArgCount);
  {$ELSE}
  if (FArgumentIndices = nil) or (FArgumentIndices.Count = 0) then
    TDSProgram(FProgram).Evaluate
  else
  begin
    EntryPoint := TDSProgram(FProgram).Address;
    if EntryPoint <> nil then
    begin
      Args := DMScript.FCurrentStateMachine.GetOrCreateArguments;
      ArgCount := FArgumentIndices.Count;
      for I := ArgCount - 1 downto 0 do
      begin
        Argument := Args.GetOrAddData(FArgumentIndices.Data^[I]);
        asm
          push Argument
        end;
      end;
      asm
        call EntryPoint
      end;
    end;
  end;
  {$ENDIF}
end;
{$ENDIF}

{ @routine $864AEC TXDWSState_Evaluate }
procedure TXDWSState.Evaluate;
{$IFNDEF FPC}
var
  I, ArgCount: Integer;
  Argument: Pointer;
  EntryPoint: Pointer;
  Args: TXStateMachineArgs;
{$ENDIF}
begin
  if not FCompiled then Compile;
  if FProgram = nil then Exit;
  {$IFDEF FPC}
    {$IFNDEF LINUX}
    if FUnitControlRole <> cUCRoleNormal then
    begin
      if FUnitControlRole = cUCRoleInvalidates then
      begin
        if not gInShowUnitControl then
          gShowUnitControlForceCalls := 2;
      end
      else
      begin
        EvaluateShowUnitControl;
        Exit;
      end;
    end;
    if ScriptPerfIsCapturing then
    begin
      EvaluateProfiled;
      Exit;
    end;
    {$ENDIF}
    EvaluateFast;
  {$ELSE}
  try
    if (FArgumentIndices = nil) or (FArgumentIndices.Count = 0) then
      TDSProgram(FProgram).Evaluate
    else
    begin
      EntryPoint := TDSProgram(FProgram).Address;
      if EntryPoint <> nil then
      begin
        Args := DMScript.FCurrentStateMachine.GetOrCreateArguments;
        ArgCount := FArgumentIndices.Count;
        for I := ArgCount - 1 downto 0 do
        begin
          Argument := Args.GetOrAddData(FArgumentIndices.Data^[I]);
          asm
            push Argument
          end;
        end;
        asm
          call EntryPoint
        end;
      end;
    end;
  except
    on E: Exception do
    begin
      {$IFNDEF UTILITY}eLog('TXDWSState.Evaluate(%s) exception: %s: %s', [FName, E.ClassName, E.Message]);{$ENDIF}
      raise;
    end;
  end;
  {$ENDIF}
end;
{ @end $864AEC }

{ @routine $864B74 TXDWSState_Execute }
procedure TXDWSState.Execute(Machine: TXStateMachine);
var
  Previous: TXStateMachine;
begin
  if DMScript.FProject.FRecordManager.ActionRecordExecuteStript(Machine, FIndex) then
  begin
    Previous := DMScript.FCurrentStateMachine;
    DMScript.FCurrentStateMachine := Machine;
    try
      Evaluate;
    finally
      DMScript.FCurrentStateMachine := Previous;
    end;
  end;
end;
{ @end $864B74 }

{ @routine $864BB8 TXDWSState_ExecuteTag }
procedure TXDWSState.ExecuteTag(Machine: TXStateMachine; Tag: TObject);
var
  Previous: TXStateMachine;
  PreviousTag: PtrInt;
begin
  if DMScript.FProject.FRecordManager.ActionRecordExecuteStript(Machine, FIndex) then
  begin
    PreviousTag := Machine.FTagObjectByStateMachine;
    Machine.FTagObjectByStateMachine := PtrInt(Tag);
    Previous := DMScript.FCurrentStateMachine;
    DMScript.FCurrentStateMachine := Machine;
    try
      Evaluate;
    finally
      DMScript.FCurrentStateMachine := Previous;
      Machine.FTagObjectByStateMachine := PreviousTag;
    end;
  end;
end;
{ @end $864BB8 }

{ @routine $864C08 TXDWSState_DirectExecute }
procedure TXDWSState.DirectExecute(Machine: TXStateMachine);
var
  Previous: TXStateMachine;
begin
  Previous := DMScript.FCurrentStateMachine;
  DMScript.FCurrentStateMachine := Machine;
  try
    Evaluate;
  finally
    DMScript.FCurrentStateMachine := Previous;
  end;
end;
{ @end $864C08 }

{ @routine $864C34 TXDWSState_DirectExecuteTag }
procedure TXDWSState.DirectExecuteTag(Machine: TXStateMachine; Tag: TObject);
var
  PreviousTag: PtrInt;
  Previous: TXStateMachine;
begin
  PreviousTag := Machine.FTagObjectByStateMachine;
  Machine.FTagObjectByStateMachine := PtrInt(Tag);
  Previous := DMScript.FCurrentStateMachine;
  DMScript.FCurrentStateMachine := Machine;
  try
    Evaluate;
  finally
    DMScript.FCurrentStateMachine := Previous;
    Machine.FTagObjectByStateMachine := PreviousTag;
  end;
end;
{ @end $864C34 }

{ @routine $864C6C TXDWSState_Compile }
procedure TXDWSState.Compile;
{$IFNDEF UTILITY}
var
  MsgIdx: Integer;
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  CodeText: AnsiString;
  HookApplied: Boolean;
  {$ENDIF}{$ENDIF}
{$ELSE}
  {$IFDEF CPUX86_64}{$IFDEF FPC}
var
  CodeText: AnsiString;
  HookApplied: Boolean;
  {$ENDIF}{$ENDIF}
{$ENDIF}
begin
  Flush;
  if Length(Trim(FCode.Text)) > 0 then
  begin
    {$IFDEF CPUX86_64}
      {$IFDEF FPC}
      CodeText := FCode.Text;
      HookApplied := ApplyScriptModHooks(FUsedFileName, FName, CodeText);
      FProgram := DMScript.CompileCode(CodeText, GetOptions);
      FCompileFailed := DMScript.HasErrors;
      if FCompileFailed and HookApplied then
      begin
        {$IFNDEF UTILITY}
        eLog('XScriptModHooks: compile failed for hooked state [%s], falling back to unhooked script', [FName]);
        for MsgIdx := 0 to DMScript.Messages.Count - 1 do
          eLog('  [%s] %s', [FName, DMScript.Messages[MsgIdx]]);
        {$ENDIF}
        if (FProgram <> nil) and (FProgram <> DMScript.FFramework) then
          FProgram.Free;
        FProgram := DMScript.CompileCode(FCode.Text, GetOptions);
        FCompileFailed := DMScript.HasErrors;
      end;
      {$ELSE}
      FProgram := DMScript.CompileCode(FCode.Text, GetOptions);
      FCompileFailed := DMScript.HasErrors;
      {$ENDIF}
    {$ELSE}
    FProgram := DMScript.CompileCode(FCode.Text, GetOptions);
    FCompileFailed := DMScript.HasErrors;
    {$ENDIF}
  end;
  FCompiled := True;
  {$IFDEF FPC}{$IFNDEF LINUX}
  UpdateUnitControlRole;
  {$ENDIF}{$ENDIF}
  if FProgram <> nil then
  begin
    TDSProgram(FProgram).DebugOwner := Self;
    SetupArgsIndices;
    {$IFNDEF UTILITY}
    if FCompileFailed then
    begin
      eLog('Compile script error: %s', [FName]);
      for MsgIdx := 0 to DMScript.Messages.Count - 1 do
        eLog('  [%s] %s', [FName, DMScript.Messages[MsgIdx]]);
    end;
    {$ENDIF}
  end;
end;
{ @end $864C6C }

{ @routine $864D68 TXDWSState_Flush }
procedure TXDWSState.Flush;
begin
  if (FProgram <> nil) and (FProgram <> DMScript.FFramework) then FProgram.Free;
  FProgram := nil;
  FCompileFailed := False;
  FCompiled := False;
  ClearArgsIndices;
end;
{ @end $864D68 }

{ @routine $864DA0 TXDWSState_ReadUsedFile }
function TXDWSState.ReadUsedFile: Boolean;
var
  I: Integer;
  Parser: TOSWParserEx;
begin
  Result := False;
  if IsUsedFile and FileStreamExists(FUsedFileName) then
  try
    Parser := TOSWParserEx.Create;
    Parser.LoadFromFile(FUsedFileName);
    for I := 0 to Parser.GetCount - 1 do
      if SameText(Parser.GetSection(I).ReadAsString('Name', ''), FName) then
      begin
        if Parser.GetSection(I).IsExists('Description') then
          FDescription := Parser.GetSection(I).ReadAsStrings('Description', FDescription, True);
        Parser.GetSection(I).ReadAsStrings('Code', FCode, True);
        FChanged := False;
        Result := True;
        Break;
      end;
  finally
    Parser.Free;
  end;
end;
{ @end $864DA0 }

{ @routine $864F34 TXDWSState_WriteUsedFile }
function TXDWSState.WriteUsedFile: Boolean;
var
  I: Integer;
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
begin
  Result := False;
  if IsUsedFile and (FUsedFileName <> '') then
  try
    Node := nil;
    Parser := TOSWParserEx.Create;
    if FileStreamExists(FUsedFileName) then
    begin
      Parser.LoadFromFile(FUsedFileName);
      for I := 0 to Parser.GetCount - 1 do
        if SameText(Parser.GetSection(I).ReadAsString('Name', ''), FName) then
        begin
          Node := Parser.GetSection(I);
          Break;
        end;
    end;
    Parser.FWriteMode := psWrite;
    if Node = nil then Node := Parser.AddSection(nil, '', '', '');
    Node.WriteAsString('Name', FName);
    Node.WriteAsStrings('Description', FDescription, True);
    Node.WriteAsStrings('Code', FCode, True);
    Parser.SaveToFile(FUsedFileName);
    FChanged := False;
    Result := True;
  finally
    Parser.Free;
  end;
end;
{ @end $864F34 }

{ @routine $8650D0 TXDWSState_CountArgsIndices }
function TXDWSState.CountArgsIndices: Integer;
begin
  if FArgumentIndices <> nil then
    Result := FArgumentIndices.Count
  else
    Result := 0;
end;
{ @end $8650D0 }

{ @routine $8650E0 TXDWSState_GetOrCreateArgsIndices }
function TXDWSState.GetOrCreateArgsIndices: TIntegerList;
begin
  if FArgumentIndices = nil then
  begin
    FArgumentIndices := TIntegerList.Create;
    FArgumentIndices.ReleaseOnClear := False;
  end;
  Result := FArgumentIndices;
end;
{ @end $8650E0 }

{ @routine $865108 TXDWSState_ClearArgsIndices }
procedure TXDWSState.ClearArgsIndices;
begin
  if FArgumentIndices <> nil then FArgumentIndices.Clear;
end;
{ @end $865108 }

{ @routine $865118 TXDWSState_FreeArgsIndices }
procedure TXDWSState.FreeArgsIndices;
begin
  if FArgumentIndices <> nil then
  begin
    FArgumentIndices.Free;
    FArgumentIndices := nil;
  end;
end;
{ @end $865118 }

{ @routine $865130 TXDWSState_SetupArgsIndices }
procedure TXDWSState.SetupArgsIndices;
var
  I, ArgIndex: Integer;
begin
  if (FProgram <> nil) and (TDSProgram(FProgram).GetArgsCount > 0) and (FOwner <> nil) then
  begin
    if FArgumentIndices = nil then GetOrCreateArgsIndices
    else ClearArgsIndices;
    FOwner.GetOrCreateArguments;
    for I := 0 to TDSProgram(FProgram).GetArgsCount - 1 do
    begin
      ArgIndex := FOwner.FArgs.GetOrAddInfo(TDSProgram(FProgram).GetArgByIndex(I).Name,
        TDSProgram(FProgram).GetArgByIndex(I).ValueType.Name,
        TDSProgram(FProgram).GetArgByIndex(I).ValueType.GetSize);
      FArgumentIndices.Add(ArgIndex);
    end;
  end
  else
    ClearArgsIndices;
end;
{ @end $865130 }

{ @routine $8651E0 TXDWSState_IndexOfArgsIndices }
function TXDWSState.IndexOfArgsIndices(Index: Integer): Integer;
begin
  if FArgumentIndices <> nil then
    Result := FArgumentIndices.IndexOf(Index)
  else
    Result := -1;
end;
{ @end $8651E0 }

{ @routine $8651F4 TXDWSState_IndexOfArgsIndicesByKey }
function TXDWSState.IndexOfArgsIndices(const Key: AnsiString; const Size: Integer): Integer; // @identity IndexOfArgsIndicesByKey
var
  Index: Integer;
begin
  if (FArgumentIndices <> nil) and (FOwner <> nil) and (FOwner.FArgs <> nil) then
  begin
    Index := FOwner.FArgs.GetInfoIndByKey(Key, Size);
    if Index <> -1 then Result := IndexOfArgsIndices(Index)
    else Result := -1;
  end
  else Result := -1;
end;
{ @end $8651F4 }

{ @routine $865234 TXDWSState_Instr }
function TXDWSState.Instr: Pointer;
begin
  if FProgram <> nil then
    Result := TDSTypeCompileBase(FProgram).CodeBuffer
  else
    Result := nil;
end;
{ @end $865234 }

{ @routine $865244 TXDWSState_InstrSize }
function TXDWSState.InstrSize: Integer;
begin
  if FProgram <> nil then
    Result := TDSTypeCompileBase(FProgram).CodeSize
  else
    Result := 0;
end;
{ @end $865244 }

{ @routine $865254 TXDWSState_CodeSize }
function TXDWSState.CodeSize: Integer;
begin
  Result := Length(FCode.Text);
end;
{ @end $865254 }

{ @routine $8652A4 TXStateMachineStack_Create }
constructor TXStateMachineStack.Create;
begin
  FData := nil;
  FCount := 0;
  FHashSlots := nil;
  FHashDirty := False;
  inherited Create;
end;
{ @end $8652A4 }

{ @routine $8652E0 TXStateMachineStack_Destroy }
destructor TXStateMachineStack.Destroy;
begin
  Clear;
  FreeStack;
  inherited Destroy;
end;
{ @end $8652E0 }

{ @routine $865314 TXStateMachineStack_Clear }
procedure TXStateMachineStack.Clear;
begin
  FItems := nil;
  FCount := 0;
  FHashSlots := nil;
  FHashDirty := False;
end;
{ @end $865314 }

procedure TXStateMachineStack.EnsureCapacity(MinCount: Integer);
var
  Cap, NewCap: Integer;
begin
  Cap := Length(FItems);
  if MinCount <= Cap then Exit;
  if Cap < 8 then NewCap := 8 else NewCap := Cap * 2;
  if NewCap < MinCount then NewCap := MinCount;
  SetLength(FItems, NewCap);
end;

procedure TXStateMachineStack.RebuildHash;
var
  HashCap, Mask, I, Slot, Existing: Integer;
  H: LongWord;
begin
  if FCount < 16 then
  begin
    FHashSlots := nil;
    FHashDirty := False;
    Exit;
  end;
  HashCap := 32;
  while HashCap < FCount * 2 do
    HashCap := HashCap shl 1;
  SetLength(FHashSlots, HashCap);
  FillChar(FHashSlots[0], HashCap * SizeOf(Integer), 0);
  Mask := HashCap - 1;
  for I := 0 to FCount - 1 do
  begin
    H := FItems[I].NameHash;
    Slot := Integer(H and LongWord(Mask));
    Existing := -1;
    while FHashSlots[Slot] <> 0 do
    begin
      Existing := FHashSlots[Slot] - 1;
      if (FItems[Existing].NameHash = H) and FastSameTextASCII(FItems[Existing].Name, FItems[I].Name) then
      begin
        FHashSlots[Slot] := I + 1;
        Existing := -2;
        Break;
      end;
      Slot := (Slot + 1) and Mask;
    end;
    if Existing <> -2 then
      FHashSlots[Slot] := I + 1;
  end;
  FHashDirty := False;
end;

procedure TXStateMachineStack.InsertHashSlot(Index: Integer);
var
  Cap, Mask, Slot, Existing: Integer;
  H: LongWord;
begin
  Cap := Length(FHashSlots);
  if FHashDirty or (Cap = 0) or (FCount * 2 > Cap) then
  begin
    FHashDirty := True;
    Exit;
  end;
  Mask := Cap - 1;
  H := FItems[Index].NameHash;
  Slot := Integer(H and LongWord(Mask));
  while FHashSlots[Slot] <> 0 do
  begin
    Existing := FHashSlots[Slot] - 1;
    if (FItems[Existing].NameHash = H) and FastSameTextASCII(FItems[Existing].Name, FItems[Index].Name) then
    begin
      FHashSlots[Slot] := Index + 1;
      Exit;
    end;
    Slot := (Slot + 1) and Mask;
  end;
  FHashSlots[Slot] := Index + 1;
end;

{ @routine $865328 TXStateMachineStack_GetCount }
function TXStateMachineStack.GetCount: Integer;
begin
  Result := FCount;
end;
{ @end $865328 }

{ @routine $865338 TXStateMachineStack_IndexOfName }
function TXStateMachineStack.IndexOfName(const name: AnsiString): Integer;
var
  I, Mask, Slot: Integer;
  H: LongWord;
begin
  if FCount = 0 then
  begin
    Result := -1;
    Exit;
  end;
  H := FastLowerHash(name);
  if FCount < 16 then
  begin
    for I := FCount - 1 downto 0 do
      if (FItems[I].NameHash = H) and FastSameTextASCII(FItems[I].Name, name) then
      begin
        Result := I;
        Exit;
      end;
    Result := -1;
    Exit;
  end;
  if FHashDirty or (Length(FHashSlots) = 0) then
    RebuildHash;
  Mask := Length(FHashSlots) - 1;
  Slot := Integer(H and LongWord(Mask));
  while FHashSlots[Slot] <> 0 do
  begin
    I := FHashSlots[Slot] - 1;
    if (FItems[I].NameHash = H) and FastSameTextASCII(FItems[I].Name, name) then
    begin
      Result := I;
      Exit;
    end;
    Slot := (Slot + 1) and Mask;
  end;
  Result := -1;
end;
{ @end $865338 }

procedure TXStateMachineStack.Swap(Index1, Index2: Integer);
var
  Item: TXStateMachineStackItem;
begin
  if (Index1 >= 0) and (Index1 < FCount) and (Index2 >= 0) and (Index2 < FCount) then
  begin
    Item := FItems[Index1];
    FItems[Index1] := FItems[Index2];
    FItems[Index2] := Item;
    FHashDirty := True;
  end;
end;

{ @routine $865374 TXStateMachineStack_GetNameByIndex }
function TXStateMachineStack.GetNameByIndex(Index: Integer): AnsiString;
begin
  if (Index >= 0) and (Index < FCount) then Result := FItems[Index].Name
  else Result := '';
end;
{ @end $865374 }

{ @routine $8653AC TXStateMachineStack_GetValueByIndex }
function TXStateMachineStack.GetValueByIndex(Index: Integer): AnsiString;
begin
  if (Index >= 0) and (Index < FCount) then Result := FItems[Index].Value
  else Result := '';
end;
{ @end $8653AC }

{ @routine $8653E4 TXStateMachineStack_GetValueByName }
function TXStateMachineStack.GetValueByName(const Name: AnsiString): AnsiString;
var
  Index: Integer;
begin
  Index := IndexOfName(Name);
  if Index >= 0 then Result := FItems[Index].Value
  else Result := '';
end;
{ @end $8653E4 }

procedure TXStateMachineStack.RemoveValue(const Name: AnsiString);
var
  Index: Integer;
begin
  Index := IndexOfName(Name);
  if Index >= 0 then
    Delete(Index);
end;

{ @routine $865418 TXStateMachineStack_SetValueByIndex }
procedure TXStateMachineStack.SetValueByIndex(Index: Integer; const Value: AnsiString);
begin
  if (Index >= 0) and (Index < FCount) then
  begin
    FItems[Index].Value := Value;
    FItems[Index].Flags := [smscScenario, smscReplay];
  end;
end;
{ @end $865418 }

{ @routine $865458 TXStateMachineStack_SetValueByName }
procedure TXStateMachineStack.SetValueByName(const Name, Value: AnsiString);
var
  Index: Integer;
begin
  Index := IndexOfName(Name);
  if Index >= 0 then
  begin
    FItems[Index].Value := Value;
    FItems[Index].Flags := [smscScenario, smscReplay];
  end
  else
  begin
    EnsureCapacity(FCount + 1);
    Index := FCount;
    Inc(FCount);
    FItems[Index].Name := Name;
    FItems[Index].NameHash := FastLowerHash(Name);
    FItems[Index].Value := Value;
    FItems[Index].Flags := [smscScenario, smscReplay];
    if FCount >= 16 then
      InsertHashSlot(Index);
  end;
end;
{ @end $865458 }

{ @routine $865508 TXStateMachineStack_SetNameByIndex }
procedure TXStateMachineStack.SetNameByIndex(Index: Integer; const Name: AnsiString);
begin
  if (Index >= 0) and (Index < FCount) then
  begin
    FItems[Index].Name := Name;
    FItems[Index].NameHash := FastLowerHash(Name);
    FHashDirty := True;
  end;
end;
{ @end $865508 }

procedure TXStateMachineStack.Replace(const Name, Value: AnsiString);
var
  Index: Integer;
begin
  if Name <> '' then
  begin
    Index := IndexOfName(Name);
    if Index >= 0 then
    begin
      FItems[Index].Value := Value;
      FItems[Index].Flags := [smscScenario, smscReplay];
    end;
  end;
end;

{ @routine $865534 TXStateMachineStack_Add }
procedure TXStateMachineStack.Add(const Name, Value: AnsiString);
var
  Index: Integer;
begin
  if Name <> '' then
  begin
    Index := IndexOfName(Name);
    if Index >= 0 then
    begin
      FItems[Index].Value := Value;
      FItems[Index].Flags := [smscScenario, smscReplay];
      Exit;
    end;
  end;
  EnsureCapacity(FCount + 1);
  Index := FCount;
  Inc(FCount);
  FItems[Index].Name := Name;
  FItems[Index].NameHash := FastLowerHash(Name);
  FItems[Index].Value := Value;
  FItems[Index].Flags := [smscScenario, smscReplay];
  if FCount >= 16 then
    InsertHashSlot(Index);
end;
{ @end $865534 }

{ @routine $86565C TXStateMachineStack_AddLine }
procedure TXStateMachineStack.Add(const Line: AnsiString); // @identity AddLine
var
  I: Integer;
begin
  I := Pos('=', Line);
  if I > 0 then Add(Copy(Line, 1, I - 1), Copy(Line, I + 1, Length(Line)))
  else Add(Line, '');
end;
{ @end $86565C }

procedure TXStateMachineStack.Assign(Source: TStrings);
var
  I: Integer;
begin
  Clear;
  FCount := Source.Count;
  SetLength(FItems, FCount);
  for I := 0 to FCount - 1 do
  begin
    FItems[I].Name := Source.Names[I];
    FItems[I].NameHash := FastLowerHash(FItems[I].Name);
    FItems[I].Value := Source.ValueFromIndex[I];
    FItems[I].Flags := [smscScenario, smscReplay];
  end;
  FHashDirty := FCount >= 16;
end;

{ @routine $865708 TXStateMachineStack_Assign }
procedure TXStateMachineStack.Assign(Source: TXStateMachineStack);
begin
  if Source = Self then Exit;
  FCount := Source.FCount;
  if FCount > 0 then
    FItems := Copy(Source.FItems, 0, FCount)
  else
    FItems := nil;
  FHashSlots := nil;
  FHashDirty := FCount >= 16;
  FreeStack;
  if Assigned(Source.FData) then
  begin
    FData := TOSWParserStruct.Create(nil);
    FData.Assign(Source.FData, False);
  end;
end;
{ @end $865708 }

{ @routine $865750 TXStateMachineStack_AssignTo }
procedure TXStateMachineStack.AssignTo(Dest: TStrings);
var
  I, Last: Integer;
  Values: TStringList;
begin
  Values := TStringList.Create;
  Values.Capacity := FCount;
  Last := FCount - 1;
  for I := 0 to Last do Values.Add(FItems[I].Name + '=' + FItems[I].Value);
  Dest.Assign(Values);
  Values.Free;
end;
{ @end $865750 }

{ @routine $86581C TXStateMachineStack_Delete }
procedure TXStateMachineStack.Delete(index: Integer);
var
  I: Integer;
begin
  if (Index >= 0) and (Index < FCount) then
  begin
    for I := Index to FCount - 2 do FItems[I] := FItems[I + 1];
    Dec(FCount);
    FItems[FCount].Name := '';
    FItems[FCount].Value := '';
    FItems[FCount].NameHash := 0;
    FItems[FCount].Flags := [];
    FHashDirty := True;
  end;
end;
{ @end $86581C }

{ @routine $865888 TXStateMachineStack_GetAsString }
function TXStateMachineStack.GetAsString(Index: Integer): AnsiString;
begin
  if (Index >= 0) and (Index < FCount) then Result := FItems[Index].Name + '=' + FItems[Index].Value
  else Result := '';
end;
{ @end $865888 }

{ @routine $8658DC TXStateMachineStack_SaveToBinStream }
procedure TXStateMachineStack.SaveToBinStream(Stream: TStream; Context: TXStateMachine);
var
  Line: AnsiString;
  I, Header: Integer;
  N: SmallInt;
  HasData, HasArgs: ShortInt;
  Options: SmallInt;
  Flags: TXStateMachineStateChanges;
begin
  N := GetCount;
  if (FData = nil) or (FData.GetCount = 0) then HasData := 0 else HasData := 1;
  if (Context = nil) or (Context.FArgs = nil) or (Context.FArgs.GetDataCount = 0) then HasArgs := 0 else HasArgs := 1;
  Options := TwoInt8ToInt16(HasData, HasArgs);
  Header := TwoInt16ToInt32(N, Options);
  Stream.Write(Header, SizeOf(Header));
  for I := 0 to GetCount - 1 do
  begin
    Line := GetAsString(I);
    SaveStrStream(Stream, Line);
    Flags := FItems[I].Flags;
    Stream.Write(Flags, SizeOf(Flags));
  end;
  if Assigned(FData) and (FData.GetCount > 0) then FData.SaveToBinStream(Stream);
  if Assigned(Context) and Assigned(Context.FArgs) and (Context.FArgs.GetDataCount > 0) then Context.FArgs.SaveToBinStream(Stream);
end;
{ @end $8658DC }

{ @routine $865A2C TXStateMachineStack_LoadFromBinStream }
procedure TXStateMachineStack.LoadFromBinStream(Stream: TStream; Context: TXStateMachine);
var
  Line: AnsiString;
  I, Header: Integer;
  N: SmallInt;
  HasData, HasArgs: ShortInt;
  Options: SmallInt;
  Flags: TXStateMachineStateChanges;
begin
  Clear;
  FreeStack;
  Stream.Read(Header, SizeOf(Header));
  N := Int32ToInt16(Header, 0);
  Options := Int32ToInt16(Header, 1);
  for I := 0 to N - 1 do
  begin
    Line := LoadStrStreamSafe(Stream);
    Add(Line);
    Stream.Read(Flags, SizeOf(Flags));
    if I < FCount then
      FItems[I].Flags := Flags;
  end;
  HasData := Int16ToInt8(Options, 0);
  HasArgs := Int16ToInt8(Options, 1);
  if HasData = 1 then
  begin
    FData := TOSWParserStruct.Create(nil);
    FData.LoadFromBinStream(Stream);
  end;
  if HasArgs = 1 then
    if Assigned(Context) then
      Context.GetOrCreateArguments.LoadFromBinStream(Stream);
end;
{ @end $865A2C }

{ @routine $865B5C TXStateMachineStack_SaveToCSVStream }
procedure TXStateMachineStack.SaveToCSVStream(Stream: TStream; QuoteValues: Boolean);
var
  Name, Value, Line: AnsiString;
  I: Integer;
begin
  for I := 0 to GetCount - 1 do
  begin
    Value := FItems[I].Value;
    Value := StringReplace(Value, #13#10, '@', [rfReplaceAll]);
    if QuoteValues then Value := StringReplace(Value, '"', '""', [rfReplaceAll]);
    Name := FItems[I].Name;
    if QuoteValues then Line := Name + ';"' + Value + '"' else Line := Name + ';' + Value;
    WriteCRLFString(Stream, Line);
  end;
end;
{ @end $865B5C }

{ @routine $865CD8 TXStateMachineStack_LoadFromCSVStream }
procedure TXStateMachineStack.LoadFromCSVStream(Stream: TStream; Append: Boolean);
var
  Name, Value, Line: AnsiString;
  First, Sep: Integer;
begin
  if not Append then Clear;
  while Stream.Position < Stream.Size do
  begin
    Line := ReadCRLFString(Stream);
    Name := '';
    Value := '';
    First := 1;
    if Line[First] = '"' then First := 2;
    Sep := PosEx(';', Line, First);
    if Line[Sep - 1] = '"' then Name := Copy(Line, First, Sep - First - 1)
    else Name := Copy(Line, First, Sep - First);
    if Length(Line) >= Sep + 1 then Value := Copy(Line, Sep + 1, Length(Line));
    if (Length(Name) >= 2) and (Name[1] = '"') then
    begin
      Name := StringReplace(Name, '""', '"', [rfReplaceAll]);
      Name := Copy(Name, 2, Length(Name) - 2);
    end;
    if (Length(Value) >= 2) and (Value[1] = '"') then
    begin
      Value := StringReplace(Value, '""', '"', [rfReplaceAll]);
      Value := Copy(Value, 2, Length(Value) - 2);
    end;
    Value := StringReplace(Value, '@', #13#10, [rfReplaceAll]);
    Add(Name, Value);
  end;
end;
{ @end $865CD8 }

procedure TXStateMachineStack.ReplaceFromCSVStream(Stream: TStream);
var
  Name, Value, Line: AnsiString;
  First, Sep: Integer;
begin
  while Stream.Position < Stream.Size do
  begin
    Line := ReadCRLFString(Stream);
    Name := '';
    Value := '';
    First := 1;
    if Line[First] = '"' then First := 2;
    Sep := PosEx(';', Line, First);
    if Line[Sep - 1] = '"' then Name := Copy(Line, First, Sep - First - 1)
    else Name := Copy(Line, First, Sep - First);
    if Length(Line) >= Sep + 1 then Value := Copy(Line, Sep + 1, Length(Line));
    if (Length(Name) >= 2) and (Name[1] = '"') then
    begin
      Name := StringReplace(Name, '""', '"', [rfReplaceAll]);
      Name := Copy(Name, 2, Length(Name) - 2);
    end;
    if (Length(Value) >= 2) and (Value[1] = '"') then
    begin
      Value := StringReplace(Value, '""', '"', [rfReplaceAll]);
      Value := Copy(Value, 2, Length(Value) - 2);
    end;
    Value := StringReplace(Value, '@', #13#10, [rfReplaceAll]);
    Replace(Name, Value);
  end;
end;

{ @routine $865F30 TXStateMachineStack_LoadFromStruct }
procedure TXStateMachineStack.LoadFromStruct(Node: TOSWParserStruct);
var
  I: Integer;
  Names, Values: TOSWParserStruct;
begin
  Clear;
  if Assigned(Node) and (Node.GetCount > 0) then
  begin
    if Node.GetChildByIndex(0).GetCount > 0 then
    begin
      Names := Node.GetChild('Names');
      Values := Node.GetChild('Values');
      if Assigned(Names) and Assigned(Values) then
        for I := 0 to Names.GetCount - 1 do
          SetValueByName(Names.GetChildByIndex(I).Value, Values.ReadAsString(Names.GetChildByIndex(I).Name, ''));
    end
    else
      for I := 0 to Node.GetCount - 1 do
        SetValueByName(Node.GetChildByIndex(I).Name, Node.GetChildByIndex(I).Value);
  end;
end;
{ @end $865F30 }

{ @routine $866078 TXStateMachineStack_SaveToStruct }
procedure TXStateMachineStack.SaveToStruct(Node: TOSWParserStruct);
var
  I: Integer;
begin
  if Assigned(Node) then
    for I := 0 to GetCount - 1 do
      Node.WriteAsString(FItems[I].Name, FItems[I].Value);
end;
{ @end $866078 }

{ @routine $8660B8 TXStateMachineStack_GetChangesByIndex }
function TXStateMachineStack.GetChangesByIndex(Index: Integer): TXStateMachineStateChanges;
begin
  if (Index >= 0) and (Index < GetCount) then Result := FItems[Index].Flags
  else Result := [];
end;
{ @end $8660B8 }

procedure TXStateMachineStack.ResetChange(Index: Integer; Change: TXStateMachineStateChange);
begin
  if (Index >= 0) and (Index < GetCount) then Exclude(FItems[Index].Flags, Change);
end;

procedure TXStateMachineStack.ResetChange(Change: TXStateMachineStateChange);
var
  I: Integer;
begin
  for I := GetCount - 1 downto 0 do Exclude(FItems[I].Flags, Change);
end;

procedure TXStateMachineStack.ConvertToStat;
var
  I, J, Rows, MinLength, MaxLength: Integer;
  Lines: TStringList;
begin
  Lines := TStringList.Create;
  for I := FCount - 1 downto 0 do
  begin
    Lines.Text := FItems[I].Value;
    Rows := Lines.Count;
    MinLength := 0;
    MaxLength := 0;
    if Rows > 0 then
    begin
      MinLength := Length(Lines[0]);
      MaxLength := Length(Lines[0]);
      for J := Rows - 1 downto 0 do
      begin
        if Length(Lines[J]) > MaxLength then MaxLength := Length(Lines[J]);
        if Length(Lines[J]) < MinLength then MinLength := Length(Lines[J]);
      end;
    end;
    FItems[I].Value := 'rows: ' + IntToStr(Rows) + #13#10 + ' ' +
      'minLC: ' + IntToStr(MinLength) + #13#10 + ' ' + 'maxLC: ' + IntToStr(MaxLength);
  end;
  Lines.Free;
end;

procedure TXStateMachineStack.WrapViaTable(Widths: TXStateMachineStack);
var
  I, Width: Integer;
  Key, Value: AnsiString;
  UnreferencedWrapLocal: array[0..3] of Byte;
begin
  for I := FCount - 1 downto 0 do
  begin
    Key := FItems[I].Name;
    Value := FItems[I].Value;
    Width := StrToIntDef(Widths.GetValueByName(Key), -1);
    if Width > -1 then
    begin
      Value := StringReplace(Value, ' '#13#10' ', ' ', [rfReplaceAll]);
      Value := StringReplace(Value, ' '#13#10, ' ', [rfReplaceAll]);
      Value := StringReplace(Value, #13#10' ', ' ', [rfReplaceAll]);
      Value := StringReplace(Value, #13#10, ' ', [rfReplaceAll]);
      while PosEx('  ', Value, 1) <> 0 do
        Value := StringReplace(Value, '  ', ' ', [rfReplaceAll]);
      if (Width > 0) and (Length(Value) > Width) then
        Value := WrapString(Value, Width);
      FItems[I].Value := Value;
    end;
  end;
end;

{ @routine $8660E8 TXStateMachineStack_GetValueExisted }
function TXStateMachineStack.GetValueExisted(const Name: AnsiString): Boolean;
begin
  Result := IndexOfName(Name) >= 0;
end;
{ @end $8660E8 }

{ @routine $866100 TXStateMachineStack_GetValueExistedByIndex }
function TXStateMachineStack.GetValueExisted(Index: Integer): Boolean; // @identity GetValueExistedByIndex
begin
  Result := (Index >= 0) and (Index < GetCount);
end;
{ @end $866100 }

{ @routine $866120 TXStateMachineStack_GetOrCreateStack }
function TXStateMachineStack.GetOrCreateStack: TOSWParserStruct;
begin
  if FData = nil then FData := TOSWParserStruct.Create(nil);
  Result := FData;
end;
{ @end $866120 }

{ @routine $866140 TXStateMachineStack_FreeStack }
procedure TXStateMachineStack.FreeStack;
begin
  FData.Free;
  FData := nil;
end;
{ @end $866140 }

{ @routine $866154 TXStateMachineArgs_Create }
constructor TXStateMachineArgs.Create(Owner: TXStateMachine);
begin
  FOwner := Owner;
  FInfo := nil;
  FValues := nil;
end;
{ @end $866154 }

{ @routine $866184 TXStateMachineArgs_Destroy }
destructor TXStateMachineArgs.Destroy;
begin
  FreeInfoData;
  inherited Destroy;
end;
{ @end $866184 }

{ @routine $8661B0 TXStateMachineArgs_Assign }
procedure TXStateMachineArgs.Assign(Source: TXStateMachineArgs);
begin
  FreeInfoData;
end;
{ @end $8661B0 }

{ @routine $8661B8 TXStateMachineArgs_SaveToBinStream }
procedure TXStateMachineArgs.SaveToBinStream(Stream: TStream);
begin
  SaveDataToStream(Stream);
end;
{ @end $8661B8 }

{ @routine $8661C0 TXStateMachineArgs_LoadFromBinStream }
procedure TXStateMachineArgs.LoadFromBinStream(Stream: TStream);
begin
  LoadDataFromStream(Stream);
end;
{ @end $8661C0 }

{ @routine $8661C8 TXStateMachineArgs_SaveDataToStream }
procedure TXStateMachineArgs.SaveDataToStream(Stream: TStream);
var
  I: Integer;
  Info: TXArgInfo;
  Value: Pointer;
  ArgType: TDSTypeBase;
  Active, TypeSize, DataSize: Integer;
begin
  if GetDataCount = 0 then Active := 0 else Active := GetInfoCountEnabled;
  Stream.Write(Active, SizeOf(Active));
  for I := 0 to GetDataCount - 1 do
  begin
    Info := GetInfoByInd(I);
    if Info.Active then
    begin
      Value := GetDataByInd(I);
      if (Value = nil) or (Info.Size = 0) or (DMScript = nil) then
        FillStreamZeroBytes(Stream, SizeOf(Integer))
      else
      begin
        ArgType := DMScript.GetTypeBase(Info.TypeName, nil);
        if ArgType = nil then
          FillStreamZeroBytes(Stream, SizeOf(Integer))
        else
        begin
          TypeSize := DMScript.GetWireTypeSize32(ArgType);
          DataSize := DMScript.GetStreamSizeTypeBase(ArgType, Value, Info.Key, FOwner, True);
          Stream.Write(TypeSize, SizeOf(TypeSize));
          Stream.Write(DataSize, SizeOf(DataSize));
          Stream.Write(Info.SavedIndex, SizeOf(Info.SavedIndex));
          if Info.SavedIndex = -1 then
          begin
            SaveStrStream(Stream, Info.Key);
            SaveStrStream(Stream, Info.TypeName);
          end;
          DMScript.SaveStreamTypeBase(Stream, ArgType, Value, Info.Key, FOwner, True);
        end;
      end;
    end;
  end;
end;
{ @end $8661C8 }

{ @routine $866334 TXStateMachineArgs_LoadDataFromStream }
procedure TXStateMachineArgs.LoadDataFromStream(Stream: TStream);
var
  Info: TXArgInfo;
  Data: Pointer;
  StoredType: TDSTypeBase;
  Name, TypeName: AnsiString;
  SavedArgs: TXStateMachineArgs;
  Count, Index, TypeSize, DataSize, I: Integer;
  CurrentType: TDSTypeBase;
begin
  Stream.Read(Count, SizeOf(Count));
  if Count > 0 then
  begin
    if (DMScript <> nil) and (DMScript.GetMachineLibrary <> nil) then
      SavedArgs := DMScript.GetMachineLibrary.GetSerials(DMScript.GetMachineLibrary.IndexOf(GetOwnerSM))
    else
      SavedArgs := nil;
    for I := 0 to Count - 1 do
    begin
      Stream.Read(TypeSize, SizeOf(TypeSize));
      if TypeSize > 0 then
      begin
        Stream.Read(DataSize, SizeOf(DataSize));
        Stream.Read(Index, SizeOf(Index));
        if Index = -1 then
        begin
          Name := LoadStrStream(Stream);
          TypeName := LoadStrStream(Stream);
          if DMScript <> nil then CurrentType := DMScript.GetTypeBase(TypeName, nil)
          else CurrentType := nil;
          if (CurrentType = nil) or not DMScript.MatchesSerializedTypeSize(CurrentType, TypeSize) then
          begin
            Stream.Seek(DataSize, soCurrent);
            {$IFNDEF UTILITY}eLog('LoadDataFromStream() - serialized type of argument not found: ' + Name + '=' + TypeName){$ENDIF};
          end
          else
          begin
            Data := GetOrAddData(Name, TypeName, CurrentType.GetSize);
            DMScript.LoadStreamTypeBase(Stream, nil, CurrentType, Data, Name, FOwner, True, True);
          end;
        end
        else
        begin
          if SavedArgs <> nil then Info := SavedArgs.GetInfoByInd(Index)
          else Info := nil;
          if (DMScript <> nil) and (Info <> nil) then CurrentType := DMScript.GetTypeBase(Info.TypeName, nil)
          else CurrentType := nil;
          if (CurrentType = nil) or (Info = nil) then
          begin
            Stream.Seek(DataSize, soCurrent);
            {$IFNDEF UTILITY}eLog('LoadDataFromStream() - serialized type of argument not found: ' + Name + '=' + TypeName){$ENDIF};
          end
          else
          begin
            if Info.TypeIndex = -2 then
              StoredType := BuiltInOrignByName(Info.TypeName)
            else if (Info.TypeIndex >= 0) and (Info.TypeIndex < DMScript.CountSerialTypes) then
              StoredType := DMScript.GetSerialTypesByIndex(Info.TypeIndex)
            else if DMScript.FTypeBaseByTypeName <> nil then
              StoredType := DMScript.FTypeBaseByTypeName.GetTypeByName(Info.TypeName)
            else
              StoredType := nil;
            if (Info.Size <> TypeSize) and
              not DMScript.MatchesSerializedTypeSize(CurrentType, TypeSize) and
              not DMScript.MatchesSerializedTypeSize(StoredType, TypeSize) then
            begin
              Stream.Seek(DataSize, soCurrent);
              {$IFNDEF UTILITY}eLog('LoadDataFromStream() - serialized type of argument not found: ' + Name + '=' + TypeName){$ENDIF};
            end
            else if StoredType = nil then
            begin
              if not DMScript.MatchesSerializedTypeSize(CurrentType, TypeSize) then
              begin
                Stream.Seek(DataSize, soCurrent);
                {$IFNDEF UTILITY}eLog('LoadDataFromStream() - invalid serialized type of argument: ' + Name + '=' + TypeName){$ENDIF};
              end
              else
              begin
                Data := GetOrAddData(Info.Key, Info.TypeName, CurrentType.GetSize);
                DMScript.LoadStreamTypeBase(Stream, nil, CurrentType, Data, Info.Key, FOwner, True, True);
              end;
            end
            else if not DMScript.MatchesSerializedTypeSize(StoredType, TypeSize) then
            begin
              Stream.Seek(DataSize, soCurrent);
              {$IFNDEF UTILITY}eLog('LoadDataFromStream() - invalid serialized type of argument: ' + Name + '=' + TypeName){$ENDIF};
            end
            else if DMScript.IsSameTypes(CurrentType, StoredType, False) then
            begin
              Data := GetOrAddData(Info.Key, Info.TypeName, CurrentType.GetSize);
              DMScript.LoadStreamTypeBase(Stream, nil, CurrentType, Data, Info.Key, FOwner, True, True);
            end
            else if CurrentType.TypeKind = StoredType.TypeKind then
            begin
              Data := GetOrAddData(Info.Key, Info.TypeName, CurrentType.GetSize);
              DMScript.LoadStreamTypeBase(Stream, StoredType, CurrentType, Data, Info.Key, FOwner, True, False);
            end
            else
            begin
              Stream.Seek(DataSize, soCurrent);
              {$IFNDEF UTILITY}eLog('LoadDataFromStream() - invalid serialized type of argument: ' + Name + '=' + TypeName){$ENDIF};
            end;
          end;
        end;
      end;
    end;
  end;
end;
{ @end $866334 }

{ @routine $866878 TXStateMachineArgs_LoadInfoFromStruct }
procedure TXStateMachineArgs.LoadInfoFromStruct(Node: TOSWParserStruct);
var
  Key, TypeName: AnsiString;
  I, Size, MemSize, Index: Integer;
  ArgType: TDSTypeBase;
  Child: TOSWParserStruct;
begin
  ClearInfoData;
  for I := 0 to Node.GetCount - 1 do
  begin
    Child := Node.GetChildByIndex(I);
    Key := Child.ReadAsString('k', '');
    Size := Child.ReadAsInteger('s', 0);
    TypeName := Child.ReadAsString('t', '');
    MemSize := Size;
    if DMScript <> nil then
    begin
      ArgType := DMScript.GetTypeBase(TypeName, nil);
      if ArgType <> nil then
        MemSize := ArgType.GetSize;
    end;
    Index := GetOrAddInfo(Key, TypeName, MemSize);
    GetInfoByInd(Index).TypeIndex := Child.ReadAsInteger('i', 0);
    GetInfoByInd(Index).SavedIndex := Child.ReadAsInteger('a', 0);
  end;
end;
{ @end $866878 }

procedure TXStateMachineArgs.LoadInfoFromStream(Stream: TStream);
var
  Key, TypeName: AnsiString;
  Count, I, TypeIndex, SavedIndex, Size, MemSize, Index: Integer;
  ArgType: TDSTypeBase;
begin
  ClearInfoData;
  Stream.Read(Count, SizeOf(Count));
  for I := 0 to Count - 1 do
  begin
    Key := LoadStrStream(Stream);
    Stream.Read(Size, SizeOf(Size));
    TypeName := LoadStrStream(Stream);
    Stream.Read(TypeIndex, SizeOf(TypeIndex));
    Stream.Read(SavedIndex, SizeOf(SavedIndex));
    MemSize := Size;
    if DMScript <> nil then
    begin
      ArgType := DMScript.GetTypeBase(TypeName, nil);
      if ArgType <> nil then
        MemSize := ArgType.GetSize;
    end;
    Index := GetOrAddInfo(Key, TypeName, MemSize);
    GetInfoByInd(Index).TypeIndex := TypeIndex;
    GetInfoByInd(Index).SavedIndex := SavedIndex;
  end;
end;

{ @routine $8669BC TXStateMachineArgs_SaveInfoToStruct }
procedure TXStateMachineArgs.SaveInfoToStruct(Node: TOSWParserStruct);
var
  Index, I, WireSize: Integer;
  Info: TXArgInfo;
  ArgType: TDSTypeBase;
  Child: TOSWParserStruct;
begin
  Index := 0;
  for I := 0 to GetInfoCount - 1 do
  begin
    Info := GetInfoByInd(I);
    if Info.Active then
    begin
      if DMScript <> nil then
        ArgType := DMScript.GetTypeBase(Info.TypeName, nil)
      else
        ArgType := nil;
      if ArgType <> nil then
        WireSize := DMScript.GetWireTypeSize32(ArgType)
      else
        WireSize := Info.Size;
      Child := Node.AddChild('*');
      Child.WriteAsString('k', Info.Key);
      Child.WriteAsInteger('s', WireSize);
      Child.WriteAsString('t', Info.TypeName);
      Child.WriteAsInteger('i', Info.TypeIndex);
      Info.SavedIndex := Index;
      Child.WriteAsInteger('a', Info.SavedIndex);
      Index := Index + 1;
    end;
  end;
end;
{ @end $8669BC }

procedure TXStateMachineArgs.SaveInfoToStream(Stream: TStream);
var
  Index, I, WireSize: Integer;
  Info: TXArgInfo;
  ArgType: TDSTypeBase;
begin
  Index := GetInfoCountEnabled;
  Stream.Write(Index, SizeOf(Index));
  Index := 0;
  for I := 0 to GetInfoCount - 1 do
  begin
    Info := GetInfoByInd(I);
    if Info.Active then
    begin
      if DMScript <> nil then
        ArgType := DMScript.GetTypeBase(Info.TypeName, nil)
      else
        ArgType := nil;
      if ArgType <> nil then
        WireSize := DMScript.GetWireTypeSize32(ArgType)
      else
        WireSize := Info.Size;
      SaveStrStream(Stream, Info.Key);
      Stream.Write(WireSize, SizeOf(WireSize));
      SaveStrStream(Stream, Info.TypeName);
      Stream.Write(Info.TypeIndex, SizeOf(Info.TypeIndex));
      Info.SavedIndex := Index;
      Stream.Write(Info.SavedIndex, SizeOf(Info.SavedIndex));
      Index := Index + 1;
    end;
  end;
end;

{ @routine $866AB0 TXStateMachineArgs_FreeInfoData }
procedure TXStateMachineArgs.FreeInfoData;
begin
  FreeInfo;
  FreeData;
end;
{ @end $866AB0 }

{ @routine $866AC4 TXStateMachineArgs_ClearInfoData }
procedure TXStateMachineArgs.ClearInfoData;
begin
  ClearInfo;
  ClearData;
end;
{ @end $866AC4 }

{ @routine $866AD8 TXStateMachineArgs_GetOrCreateData }
function TXStateMachineArgs.GetOrCreateData: TPtrList;
begin
  if FValues = nil then
  begin
    FValues := TPtrList.Create;
    FValues.ReleaseOnClear := False;
  end;
  Result := FValues;
end;
{ @end $866AD8 }

{ @routine $866B00 TXStateMachineArgs_FreeData }
procedure TXStateMachineArgs.FreeData;
begin
  ClearData;
  FValues.Free;
  FValues := nil;
end;
{ @end $866B00 }

{ @routine $866B1C TXStateMachineArgs_ClearData }
procedure TXStateMachineArgs.ClearData;
var
  I: Integer;
begin
  if FValues = nil then Exit;
  for I := 0 to FValues.Count - 1 do
    if FValues.Data^[I] <> nil then
    begin
      DMScript.DestructorData(GetInfoDataTypeByInd(I), FValues.Data^[I]);
      FreeMem(FValues.Data^[I]);
      FValues.Data^[I] := nil;
    end;
  FValues.Clear;
end;
{ @end $866B1C }

{ @routine $866B88 TXStateMachineArgs_GetDataCount }
function TXStateMachineArgs.GetDataCount: Integer;
begin
  if Assigned(FValues) then Result := FValues.Count else Result := 0;
end;
{ @end $866B88 }

{ @routine $866B98 TXStateMachineArgs_GetDataByInd }
function TXStateMachineArgs.GetDataByInd(Index: Integer): Pointer;
begin
  if Assigned(FValues) and (Index >= 0) and (Index < FValues.Count) then Result := FValues.Data^[Index]
  else Result := nil;
end;
{ @end $866B98 }

function TXStateMachineArgs.GetDataByKey(const Key: AnsiString; Size: Integer): Pointer;
var
  Index: Integer;
begin
  if Assigned(FValues) then
  begin
    Index := GetInfoIndByKey(Key, Size);
    if (Index >= 0) and (Index < FValues.Count) then Result := FValues.Data^[Index]
    else Result := nil;
  end
  else Result := nil;
end;

procedure TXStateMachineArgs.DeleteData(Index: Integer);
begin
  if Assigned(FValues) and (Index >= 0) and (Index < FValues.Count) then
    if Assigned(FValues.Data^[Index]) then
    begin
      DMScript.DestructorData(GetInfoDataTypeByInd(Index), FValues.Data^[Index]);
      FreeMem(FValues.Data^[Index]);
      FValues.Data^[Index] := nil;
    end;
end;

function TXStateMachineArgs.RemoveData(const Key: AnsiString; Size: Integer): Integer;
var
  Index: Integer;
begin
  if Assigned(FValues) then
  begin
    Index := GetInfoIndByKey(Key, Size);
    if (Index >= 0) and (Index < FValues.Count) then
    begin
      if Assigned(FValues.Data^[Index]) then
      begin
        DMScript.DestructorData(GetInfoDataTypeByInd(Index), FValues.Data^[Index]);
        FreeMem(FValues.Data^[Index]);
        FValues.Data^[Index] := nil;
      end;
      Result := Index;
    end
    else Result := -1;
  end
  else Result := -1;
end;

{ @routine $866BB4 TXStateMachineArgs_GetOrAddData }
function TXStateMachineArgs.GetOrAddData(Index: Integer): Pointer;
var
  Info: TXArgInfo;
  ArgType: TDSTypeBase;
  AllocSize: Integer;
begin
  if (FValues <> nil) and (Index >= 0) and (Index < FValues.Count) then
  begin
    Result := FValues.Data^[Index];
    if Result <> nil then Exit;
  end
  else
  begin
    if Index >= GetDataCount then
    begin
      GetOrCreateData;
      FValues.SetCount(GetInfoCount);
    end;
    Result := FValues.Data^[Index];
  end;
  if Result = nil then
  begin
    Info := GetInfoByInd(Index);
    if (Info <> nil) and (Info.Size > 0) then
    begin
      ArgType := DMScript.GetTypeBase(Info.TypeName, nil);
      AllocSize := Info.Size;
      if (ArgType <> nil) and (ArgType.GetSize > AllocSize) then
        AllocSize := ArgType.GetSize;
      GetMem(Result, AllocSize);
      FillChar(Result^, AllocSize, 0);
      DMScript.ConstructorData(ArgType, Result);
      FValues.Data^[Index] := Result;
    end;
  end;
end;
{ @end $866BB4 }

{ @routine $866C44 TXStateMachineArgs_EnsureValue }
function TXStateMachineArgs.GetOrAddData(const Key, TypeName: AnsiString; Size: Integer): Pointer; // @identity EnsureValue
var
  Index: Integer;
begin
  Result := nil;
  Index := GetOrAddInfo(Key, TypeName, Size);
  Result := GetOrAddData(Index);
end;
{ @end $866C44 }

procedure TXStateMachineArgs.PrepareData;
var
  Args: TXStateMachineArgs;
  Info: TXArgInfo;
  ArgType: TDSTypeBase;
  I, AllocSize: Integer;
  Data: Pointer;
begin
  Args := GetOwnerArgs;
  if Assigned(Args) and Assigned(Args.FInfo) then
  begin
    if FValues = nil then GetOrCreateData;
    if FValues.Count < Args.FInfo.Count then FValues.SetCount(Args.FInfo.Count);
    for I := 0 to Args.FInfo.Count - 1 do
      if FValues.Data^[I] = nil then
      begin
        Info := TXArgInfo(Args.FInfo.List^[I]);
        if Assigned(Info) and (Info.Size > 0) then
        begin
          ArgType := DMScript.GetTypeBase(Info.TypeName, nil);
          AllocSize := Info.Size;
          if (ArgType <> nil) and (ArgType.GetSize > AllocSize) then
            AllocSize := ArgType.GetSize;
          GetMem(Data, AllocSize);
          FillChar(Data^, AllocSize, 0);
          DMScript.ConstructorData(ArgType, Data);
          FValues.Data^[I] := Data;
        end;
      end;
  end;
end;

function TXStateMachineArgs.IsOwnerArgs: Boolean;
begin
  Result := (FOwner = nil) or (FOwner.FOwnerHnd = 0);
end;

{ @routine $866C64 TXStateMachineArgs_GetOwnerArgs }
function TXStateMachineArgs.GetOwnerArgs: TXStateMachineArgs;
begin
  if (FOwner = nil) or (FOwner.FOwnerHnd = 0) then
    Result := Self
  else
    Result := TXStateMachine(FOwner.FOwnerHnd).GetOrCreateArguments;
end;
{ @end $866C64 }

{ @routine $866C7C TXStateMachineArgs_GetOwnerSM }
function TXStateMachineArgs.GetOwnerSM: TXStateMachine;
begin
  if FOwner = nil then
    Result := nil
  else if TXStateMachine(FOwner.FOwnerHnd) = nil then
    Result := FOwner
  else
    Result := TXStateMachine(FOwner.FOwnerHnd);
end;
{ @end $866C7C }

{ @routine $866C94 TXStateMachineArgs_GetOrCreateInfo }
function TXStateMachineArgs.GetOrCreateInfo: TPersistentObjectList;
var
  Args: TXStateMachineArgs;
begin
  Args := GetOwnerArgs;
  if Args.FInfo = nil then
  begin
    Args.FInfo := TPersistentObjectList.Create;
    Args.FInfo.ReleaseStorageOnClear := False;
  end;
  Result := Args.FInfo;
end;
{ @end $866C94 }

{ @routine $866CC0 TXStateMachineArgs_FreeInfo }
procedure TXStateMachineArgs.FreeInfo;
begin
  ClearInfo;
  FInfo.Free;
  FInfo := nil;
end;
{ @end $866CC0 }

{ @routine $866CDC TXStateMachineArgs_ClearInfo }
procedure TXStateMachineArgs.ClearInfo;
begin
  if Assigned(FInfo) then FInfo.Clean;
end;
{ @end $866CDC }

{ @routine $866CF0 TXStateMachineArgs_GetInfoCount }
function TXStateMachineArgs.GetInfoCount: Integer;
var
  Args: TXStateMachineArgs;
begin
  Args := GetOwnerArgs;
  if Args.FInfo = nil then Result := 0 else Result := Args.FInfo.Count;
end;
{ @end $866CF0 }

{ @routine $866D04 TXStateMachineArgs_GetInfoCountEnabled }
function TXStateMachineArgs.GetInfoCountEnabled: Integer;
var
  Args: TXStateMachineArgs;
  I: Integer;
begin
  Result := 0;
  Args := GetOwnerArgs;
  if Assigned(Args.FInfo) then
    for I := 0 to Args.FInfo.Count - 1 do
      if TXArgInfo(Args.FInfo.List^[I]).Active then Result := Result + 1;
end;
{ @end $866D04 }

{ @routine $866D3C TXStateMachineArgs_GetInfoByInd }
function TXStateMachineArgs.GetInfoByInd(Index: Integer): TXArgInfo;
var
  Args: TXStateMachineArgs;
begin
  Args := GetOwnerArgs;
  if Assigned(Args.FInfo) and (Index >= 0) and (Index < Args.FInfo.Count) then Result := TXArgInfo(Args.FInfo.List^[Index])
  else Result := nil;
end;
{ @end $866D3C }

function TXStateMachineArgs.GetInfoByKey(const Key: AnsiString; Size: Integer): TXArgInfo;
var
  Args: TXStateMachineArgs;
  I: Integer;
  Info: TXArgInfo;
begin
  Result := nil;
  Args := GetOwnerArgs;
  if Assigned(Args.FInfo) then
    for I := 0 to Args.FInfo.Count - 1 do
    begin
      Info := TXArgInfo(Args.FInfo.List^[I]);
      if Assigned(Info) and Info.Active and (Size = Info.Size) and FastSameTextASCII(Key, Info.Key) then
      begin
        Result := Info;
        Exit;
      end;
    end;
end;

{ @routine $866D60 TXStateMachineArgs_GetInfoIndByKey }
function TXStateMachineArgs.GetInfoIndByKey(const Key: AnsiString; Size: Integer): Integer;
var
  Args: TXStateMachineArgs;
  I: Integer;
  Info: TXArgInfo;
begin
  Result := -1;
  Args := GetOwnerArgs;
  if Assigned(Args.FInfo) then
    for I := 0 to Args.FInfo.Count - 1 do
    begin
      Info := TXArgInfo(Args.FInfo.List^[I]);
      if Assigned(Info) and Info.Active and (Size = Info.Size) and FastSameTextASCII(Key, Info.Key) then
      begin
        Result := I;
        Exit;
      end;
    end;
end;
{ @end $866D60 }

procedure TXStateMachineArgs.DeleteInfo(Index: Integer);
var
  Args: TXStateMachineArgs;
begin
  Args := GetOwnerArgs;
  if Assigned(Args.FInfo) and (Index >= 0) and (Index < Args.FInfo.Count) then
    TXArgInfo(Args.FInfo.List^[Index]).Active := False;
end;

function TXStateMachineArgs.RemoveInfo(const Key: AnsiString; Size: Integer): Integer;
begin
  // The release deletes the entry without returning its index.
  DeleteInfo(GetInfoIndByKey(Key, Size));
end;

{ @routine $866DD0 TXStateMachineArgs_AddInfo }
function TXStateMachineArgs.AddInfo(const Key, TypeName: AnsiString; Size: Integer): Integer;
var
  Args: TXStateMachineArgs;
  Info: TXArgInfo;
begin
  Args := GetOwnerArgs;
  Info := TXArgInfo.Create;
  Info.Key := Key;
  Info.Size := Size;
  Info.Active := True;
  Info.TypeName := TypeName;
  Info.TypeIndex := -1;
  Info.SavedIndex := -1;
  Result := Args.GetOrCreateInfo.Add(Info);
end;
{ @end $866DD0 }

{ @routine $866E34 TXStateMachineArgs_GetOrAddInfo }
function TXStateMachineArgs.GetOrAddInfo(const Key, TypeName: AnsiString; Size: Integer): Integer;
begin
  Result := GetInfoIndByKey(Key, Size);
  if Result = -1 then Result := AddInfo(Key, TypeName, Size);
end;
{ @end $866E34 }

function TXStateMachineArgs.FindFirstVarByInfoInd(Index: Integer): TDSVariable;
var
  Machine: TXStateMachine;
  I, ArgIndex: Integer;
begin
  Result := nil;
  Machine := GetOwnerSM;
  if Assigned(Machine) then
    for I := 0 to Machine.StateCount - 1 do
    begin
      ArgIndex := TXDWSState(Machine.GetStates(I)).IndexOfArgsIndices(Index);
      if (ArgIndex <> -1) and Assigned(TXDWSState(Machine.GetStates(I)).FProgram) then
      begin
        Result := TDSProgram(TXDWSState(Machine.GetStates(I)).FProgram).GetArgByIndex(ArgIndex);
        Exit;
      end;
    end;
end;

{ @routine $866E6C TXStateMachineArgs_GetInfoDataTypeByInd }
function TXStateMachineArgs.GetInfoDataTypeByInd(Index: Integer): TDSTypeBase;
var
  Info: TXArgInfo;
begin
  Info := GetInfoByInd(Index);
  if Assigned(Info) then Result := DMScript.GetTypeBase(Info.TypeName, nil)
  else Result := nil;
end;
{ @end $866E6C }

// @unit-initialization $866EEC
// @unit-finalization $866E90
initialization
finalization
end.
