unit XStateMachine;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWPersistentClasses, OSWVectorLists, OSWSerializer, dsBase, dsProgram, OSWVectorTypes;

type
  TXStateMachineStack = class;
  TXArgInfo = class;
  TXStateMachineArgs = class;
  TXStateMachine = class;
  TXBaseState = class;
  TXDWSState = class;
  TXStateMachineStateChange = (smscScenario, smscReplay);
  TXStateMachineStateChanges = set of TXStateMachineStateChange;
  TXStateMachineStackItem = record
    Name: string;
    Value: string;
    Flag: TXStateMachineStateChanges;
  end;
  TXBreakpoints = array of Integer;

  { InstanceSize 12 }
  TXStateMachineStack = class(TObject)
  public
    FItems: array of TXStateMachineStackItem; // +4
    FParserStruct: TObject; // +8
    constructor Create; virtual; // @009E353C
    destructor Destroy; override; // @009E3578
    procedure Clear; // @009E35AC
    function GetCount: Integer; // @009E35C0
    function IndexOfName(const Key: string): Integer; // @009E35D0
    procedure Swap(Index1, Index2: Integer);
    function GetNameByIndex(Index: Integer): string; // @009E36CC
    function GetValueByIndex(Index: Integer): string; // @009E3704
    function GetValueByName(const Key: string): string; // @009E373C
    procedure RemoveValue(const S: string);
    procedure SetValueByIndex(Index: Integer; const Value: string); // @009E3770
    procedure SetValueByName(const Key, Value: string); // @009E37B0
    procedure SetNameByIndex(Index: Integer; const Value: string); // @009E3860
    procedure Replace(const S, S2: string);
    procedure Add(const Key, Value: string); overload; // @009E388C
    procedure Add(const Text: string); overload; // @009E39B4
    procedure Assign(Source: TXStateMachineStack); // @009E3A60
    procedure AssignTo(Dest: TStrings); // @009E3AA8
    procedure Delete(Index: Integer); // @009E3B74
    function GetAsString(Index: Integer): string; // @009E3BE0
    procedure SaveToBinStream(Stream: TStream; Machine: TXStateMachine); // @009E3C34
    procedure LoadFromBinStream(Stream: TStream; Machine: TXStateMachine); // @009E3D84
    procedure SaveToCSVStream(Stream: TStream; Value: Boolean); // @009E3EB4
    procedure LoadFromCSVStream(Stream: TStream; Value: Boolean); // @009E4030
    procedure ReplaceFromCSVStream(Stream: TStream);
    procedure LoadFromStruct(Node: TOSWParserStruct); // @009E4288
    procedure SaveToStruct(Node: TOSWParserStruct); // @009E43D0
    function GetChangesByIndex(Index: Integer): TXStateMachineStateChanges; // @009E4410
    procedure ResetChange(AStateMachineStateChange: TXStateMachineStateChange); // @009E4458
    procedure ConvertToStat;
    procedure WrapViaTable(AStateMachineStack: TXStateMachineStack);
    function GetValueExisted(const Key: string): Boolean; // @009E4440
    function GetOrCreateStack: TOSWParserStruct;
    procedure FreeStack; // @009E4498
    property Count: Integer read GetCount; // ?
    property NameByIndex[Index: Integer]: string read GetNameByIndex write SetNameByIndex;
    property ValueByIndex[Index: Integer]: string read GetValueByIndex write SetValueByIndex;
    property ValueByName[const Key: string]: string read GetValueByName write SetValueByName;
    property AsString[Index: Integer]: string read GetAsString; // ?
    property ChangesByIndex[Index: Integer]: TXStateMachineStateChanges read GetChangesByIndex; // ?
    property ValueExisted[const Key: string]: Boolean read GetValueExisted; // ?
    property ParserStruct: TObject read FParserStruct write FParserStruct; // ?
  end;

  { InstanceSize 28 }
  TXArgInfo = class(TObject)
  public
    FKey: string; // +4
    FSize: Integer; // +8
    FActive: Boolean; // +C
    FTypeName: string; // +10
    FIndex: Integer; // +14
    FSaveIndex: Integer; // +18
    property Active: Boolean read FActive write FActive; // ?
    property Index: Integer read FIndex write FIndex; // ?
    property Key: string read FKey write FKey; // ?
    property SaveIndex: Integer read FSaveIndex write FSaveIndex; // ?
    property Size: Integer read FSize write FSize; // ?
    property TypeName: string read FTypeName write FTypeName; // ?
  end;

  { InstanceSize 16 }
  TXStateMachineArgs = class(TObject)
  public
    FOwner: TXStateMachine; // +4
    FArgInfos: TPersistentObjectList; // +8
    FValues: TPtrList; // +C
    constructor Create(AStateMachine: TXStateMachine); // @009E44AC
    destructor Destroy; override; // @009E44DC
    procedure Assign(Source: TXStateMachineArgs); // @009E4508
    procedure SaveToBinStream(Stream: TStream); // @009E4510
    procedure LoadFromBinStream(Stream: TStream); // @009E4518
    procedure SaveDataToStream(Stream: TStream); // @009E4520
    procedure LoadDataFromStream(Stream: TStream); // @009E468C
    procedure LoadInfoFromStruct(Node: TOSWParserStruct); // @009E4BD0
    procedure LoadInfoFromStream(Stream: TStream);
    procedure SaveInfoToStruct(Node: TOSWParserStruct); // @009E4D14
    procedure SaveInfoToStream(Stream: TStream);
    procedure FreeInfoData; // @009E4E08
    procedure ClearInfoData; // @009E4E1C
    function GetOrCreateData: TPtrList; // @009E4E30
    procedure FreeData; // @009E4E58
    procedure ClearData; // @009E4E74
    function GetDataCount: Integer; // @009E4EE0
    function GetDataByInd(Index: Integer): Pointer; // @009E4EF0
    function GetDataByKey(const S: string; Index: Integer): Pointer;
    procedure DeleteData(Index: Integer);
    function RemoveData(const S: string; Index: Integer): Integer;
    function GetOrAddData(Index: Integer): Pointer; overload; // @009E4F0C
    function GetOrAddData(const Name, TypeName: string; Size: Integer): Pointer; overload; // @009E4F9C
    procedure PrepareData;
    function IsOwnerArgs: Boolean;
    function GetOwnerArgs: TXStateMachineArgs; // @009E4FBC
    function GetOwnersm: TXStateMachine; // @009E4FD4
    function GetOrCreateInfo: TPersistentObjectList; // @009E4FEC
    procedure FreeInfo; // @009E5018
    procedure ClearInfo; // @009E5034
    function GetInfoCount: Integer; // @009E5048
    function GetInfoCountEnabled: Integer; // @009E505C
    function GetInfoByInd(Index: Integer): TXArgInfo; // @009E5094
    function GetInfoByKey(const S: string; Index: Integer): TXArgInfo;
    function GetInfoIndByKey(const Name: string; Size: Integer): Integer; // @009E50B8
    procedure DeleteInfo(Index: Integer);
    function RemoveInfo(const S: string; Index: Integer): Integer;
    function AddInfo(const Name, TypeName: string; Size: Integer): Integer; // @009E5128
    function GetOrAddInfo(const Name, TypeName: string; Size: Integer): Integer; // @009E518C
    function FindFirstVarByInfoInd(Index: Integer): TDSVariable;
    function GetInfoDataTypeByInd(Index: Integer): TDSTypeBase; // @009E51C4
    property OrCreateData: TPtrList read GetOrCreateData; // ?
    property DataCount: Integer read GetDataCount; // ?
    property DataByInd[Index: Integer]: Pointer read GetDataByInd; // ?
    property OwnerArgs: TXStateMachineArgs read GetOwnerArgs; // ?
    property Ownersm: TXStateMachine read GetOwnersm; // ?
    property OrCreateInfo: TPersistentObjectList read GetOrCreateInfo; // ?
    property InfoCount: Integer read GetInfoCount; // ?
    property InfoCountEnabled: Integer read GetInfoCountEnabled; // ?
    property InfoByInd[Index: Integer]: TXArgInfo read GetInfoByInd; // ?
    property InfoIndByKey[const Name: string; Size: Integer]: Integer read GetInfoIndByKey; // ?
    property InfoDataTypeByInd[Index: Integer]: TDSTypeBase read GetInfoDataTypeByInd; // ?
    property ArgInfos: TPersistentObjectList read FArgInfos write FArgInfos; // ?
    property Owner: TXStateMachine read FOwner write FOwner; // ?
    property Values: TPtrList read FValues write FValues; // ?
  end;

  { InstanceSize 44 }
  TXStateMachine = class(TObject)
  public
    FField0572: Integer; // +4
    FCurrentState: TXBaseState; // +8
    FField0198: Integer; // +C
    FField0842: Integer; // +10
    FStates: TPersistentObjectList; // +14
    FStack: TXStateMachineStack; // +18
    FArgs: TObject; // +1C
    FFileScript: string; // +20
    FLastIndex: Integer; // +24
    FSaveVariables: Boolean; // +28
    constructor Create; // @009E09D8
    destructor Destroy; override; // @009E0A50
    procedure SaveToTextFile(const FileName: string); // @009E0A8C
    procedure LoadFromTextFile(const FileName: string); // @009E0AEC
    procedure Clear; // @009E0B54
    procedure ClearStates; // @009E0B8C
    procedure ClearOwned; // @009E0BB0
    procedure FromParserStruct(AParserStruct: TOSWParserStruct; Value: Boolean); // @009E0C20
    procedure ToParserStruct(Node: TOSWParserStruct); // @009E0F5C
    procedure LoadFromStreamAsText(Stream: TStream); // @009E126C
    procedure SaveToStreamAsText(Stream: TStream); // @009E15D4
    procedure SaveToBinStream(Stream: TStream); // @009E18B8
    procedure LoadFromBinStream(Stream: TStream); // @009E1A18
    procedure ExecuteState(const StateName: string); // @009E1B78
    procedure ExecuteStateByIndex(Index: Integer); // @009E1BCC
    procedure Evaluate; // @009E1C1C
    procedure DirectEvaluate; // @009E1C64
    procedure Flush; // @009E1C94
    procedure SwitchToState(const Name: string); // @009E1CD0
    procedure SwitchToStateByIndex(Index: Integer); // @009E1CEC
    procedure Initialize; // @009E1CF4
    procedure Compile; // @009E1CFC
    function GetStates(Index: Integer): TXBaseState; // @009E1D38
    procedure SetCurrentState(State: TXBaseState); // @009E1D60
    procedure SetCurrentIndex(Index: Integer); // @009E1D8C
    function GetCurrentStateName: string; // @009E1DC4
    procedure SetCurrentStateName(const Value: string);
    function StateCount: Integer; // @009E1DEC
    function AddState(State: TXBaseState): Integer; // @009E1DF4
    function AddNewState: TXBaseState; // @009E1E24
    procedure RemoveAndFreeStates; // @009E1E44
    procedure RemoveAndFreeState(State: TXBaseState); // @009E1EA4
    function IndexOfState(const Name: string): Integer; // @009E1ED4
    function StateByName(const Name: string): TXBaseState; // @009E1FE4
    function StateNameByIndex(Index: Integer): string; // @009E210C
    procedure Exchange(Index1, Index2: Integer); // @009E2144
    procedure Assign(Source: TXStateMachine); // @009E2150
    function GetValue(const Key: string): string; // @009E224C
    procedure SetValue(const S, S2: string); // @009E2268
    function GetFloatValue(const A0: string): Single; // @009E2274
    procedure SetFloatValue(const Key: string; Value: Single); // @009E22D8
    function GetIntValue(const Key: string): Integer; // @009E2334
    procedure SetIntValue(const Key: string; Value: Integer); // @009E238C
    function GetBoolValue(const Key: string): Boolean; // @009E23E4
    procedure SetBoolValue(const Key: string; Value: Boolean); // @009E2470
    function GetValueByInd(Index: Integer): string; // @009E24A8
    procedure SetValueByInd(Index: Integer; const Value: string); // @009E24C4
    function GetFloatValueByInd(A0: Integer): Single; // @009E24D0
    procedure SetFloatValueByInd(Index: Integer; Value: Single); // @009E2534
    function GetIntValueByInd(Index: Integer): Integer; // @009E2590
    procedure SetIntValueByInd(Index, Value: Integer); // @009E25E8
    function GetBoolValueByInd(Index: Integer): Boolean; // @009E2640
    procedure SetBoolValueByInd(Index: Integer; Value: Boolean); // @009E26E4
    function GetNameByInd(Index: Integer): string; // @009E271C
    procedure SetNameByInd(Index: Integer; const Value: string); // @009E2738
    function GetVariablesCount: Integer; // @009E2744
    procedure SetVariablesCount(NewCount: Integer); // @009E2750
    function GetValueExisted(const Key: string): Boolean; overload; // @009E27A4
    function GetValueExisted(Index: Integer): Boolean; overload; // @009E27BC
    function CodeChanged: Boolean; // @009E27DC
    function GetOrCreateArguments: TXStateMachineArgs; // @009E2814
    procedure ClearArguments;
    procedure FreeArguments; // @009E2834
    function GetInstrSize: Integer; // @009E284C
    function GetCodeSize: Integer; // @009E2880
    function GetInstrmd5Checksum: string; // @009E28B4
    function GetCodemd5Checksum: string; // @009E2970
    property States[Index: Integer]: TXBaseState read GetStates; // ?
    property CurrentStateName: string read GetCurrentStateName; // ?
    property Value[const Key: string]: string read GetValue write SetValue;
    property FloatValue[const A0: string]: Single read GetFloatValue write SetFloatValue;
    property IntValue[const Key: string]: Integer read GetIntValue write SetIntValue;
    property BoolValue[const Key: string]: Boolean read GetBoolValue write SetBoolValue;
    property ValueByInd[Index: Integer]: string read GetValueByInd write SetValueByInd;
    property FloatValueByInd[A0: Integer]: Single read GetFloatValueByInd write SetFloatValueByInd;
    property IntValueByInd[Index: Integer]: Integer read GetIntValueByInd write SetIntValueByInd;
    property BoolValueByInd[Index: Integer]: Boolean read GetBoolValueByInd write SetBoolValueByInd;
    property NameByInd[Index: Integer]: string read GetNameByInd write SetNameByInd;
    property VariablesCount: Integer read GetVariablesCount write SetVariablesCount;
    property OrCreateArguments: TXStateMachineArgs read GetOrCreateArguments; // ?
    property InstrSize: Integer read GetInstrSize; // ?
    property CodeSize: Integer read GetCodeSize; // ?
    property Instrmd5Checksum: string read GetInstrmd5Checksum; // ?
    property Codemd5Checksum: string read GetCodemd5Checksum; // ?
    property Args: TObject read FArgs write FArgs;
    property CurrentIndex: Integer read FField0198 write SetCurrentIndex;
    property CurrentState: TXBaseState read FCurrentState write SetCurrentState;
    property FileScript: string read FFileScript write FFileScript;
    property LastIndex: Integer read FLastIndex write FLastIndex; // ?
    property Owner: Integer read FField0842 write FField0842;
    property SaveVariables: Boolean read FSaveVariables write FSaveVariables;
    property Stack: TXStateMachineStack read FStack write FStack;
  end;

  { InstanceSize 32 }
  TXBaseState = class(TObject)
  public
    FOwner: TXStateMachine; // +4
    FName: string; // +8
    FDescription: string; // +C
    FField0176: Boolean; // +10
    FCompiled: Boolean; // +11
    FFlags: Byte; // +12
    FUsedFileName: string; // +14
    FChanged: Boolean; // +18
    FIndex: Integer; // +1C
    procedure SetOwner(Value: TXStateMachine); // @009E2A34
    function GetOwner: TXStateMachine; // @009E2A38
    constructor Create; virtual; // @009E2A3C
    destructor Destroy; override; // @009E2AC0
    procedure Assign(Source: TXBaseState); virtual; // @009E2AE8
    procedure Evaluate; virtual; abstract;
    procedure Execute(Machine: TXStateMachine); virtual; abstract;
    procedure ExecuteTag(Machine: TXStateMachine; AOwner: TObject); virtual; abstract;
    procedure DirectExecute(Machine: TXStateMachine); virtual; abstract;
    procedure DirectExecuteTag(Machine: TXStateMachine; AOwner: TObject); virtual; abstract;
    procedure Flush; virtual; abstract;
    procedure Compile; virtual; abstract;
    function ReadUsedFile: Boolean; virtual; abstract;
    function WriteUsedFile: Boolean; virtual; abstract;
    function IsUsedFile: Boolean; // @009E2B20
    function Instr: Pointer; virtual; // @009E2B28
    function InstrSize: Integer; virtual; // @009E2B2C
    function CodeSize: Integer; virtual; // @009E2B30
    property Owner: TXStateMachine read GetOwner write SetOwner;
    property Changed: Boolean read FChanged write FChanged; // ?
    property Compiled: Boolean read FCompiled write FCompiled; // ?
    property Description: string read FDescription write FDescription;
    property Flags: Byte read FFlags write FFlags;
    property Index: Integer read FIndex write FIndex;
    property Name: string read FName write FName;
    property UsedFileName: string read FUsedFileName write FUsedFileName;
  end;

  { InstanceSize 48 }
  TXDWSState = class(TXBaseState)
  public
    FCode: TStringList; // +20
    FProgram: TDSBaseObject; // +24
    FBreakpoints: TXBreakpoints; // +28
    FField0108: TIntegerList; // +2C
    procedure Assign(Source: TXBaseState); override; // @009E2B34
    constructor Create; override; // @009E2BAC
    destructor Destroy; override; // @009E2C24
    procedure OnCodeChanged(Sender: TObject); // @009E2C70
    function GetOptions: TDSOptions; // @009E2C90
    function GetRangeChecking: Boolean; // @009E2CD4
    procedure SetRangeChecking(Value: Boolean); // @009E2CDC
    function GetDebugger: Boolean; // @009E2D18
    procedure SetDebugger(Value: Boolean); // @009E2D20
    procedure SetCode(Value: TStringList);
    procedure SetProg(AProgram: TDSProgram); // @009E2D5C
    procedure Evaluate; override; // @009E2D84
    procedure Execute(Machine: TXStateMachine); override; // @009E2E0C
    procedure ExecuteTag(Machine: TXStateMachine; AOwner: TObject); override; // @009E2E50
    procedure DirectExecute(Machine: TXStateMachine); override; // @009E2EA0
    procedure DirectExecuteTag(Machine: TXStateMachine; AOwner: TObject); override; // @009E2ECC
    procedure Compile; override; // @009E2F04
    procedure Flush; override; // @009E3000
    function ReadUsedFile: Boolean; override; // @009E3038
    function WriteUsedFile: Boolean; override; // @009E31CC
    function CountArgsIndices: Integer; // @009E3368
    function GetOrCreateArgsIndices: TIntegerList; // @009E3378
    procedure ClearArgsIndices; // @009E33A0
    procedure FreeArgsIndices; // @009E33B0
    procedure SetupArgsIndices; // @009E33C8
    function IndexOfArgsIndices(Value: Integer): Integer; overload; // @009E3478
    function IndexOfArgsIndices(const Name: string; Size: Integer): Integer; overload; // @009E348C
    function Instr: Pointer; override; // @009E34CC
    function InstrSize: Integer; override; // @009E34DC
    function CodeSize: Integer; override; // @009E34EC
    property Options: TDSOptions read GetOptions; // ?
    property RangeChecking: Boolean read GetRangeChecking write SetRangeChecking;
    property Debugger: Boolean read GetDebugger write SetDebugger;
    property OrCreateArgsIndices: TIntegerList read GetOrCreateArgsIndices; // ?
    property Breakpoints: TXBreakpoints read FBreakpoints write FBreakpoints;
    property Code: TStringList read FCode write FCode;
    property Prog: TDSProgram write SetProg; // ?
  end;

var
  ctXStateMachineProgressOption: array[0..3] of string; // @00A29FAC
  ctXStateMachineProgressChildrenOption: array[0..3] of string; // @00A29FBC


implementation

constructor TXStateMachineStack.Create; {@009E353C}
begin
end;

destructor TXStateMachineStack.Destroy; {@009E3578}
begin
end;

procedure TXStateMachineStack.Clear; {@009E35AC}
begin
end;

function TXStateMachineStack.GetCount: Integer; {@009E35C0}
begin
end;

function TXStateMachineStack.IndexOfName(const Key: string): Integer; {@009E35D0}
begin
end;

procedure TXStateMachineStack.Swap(Index1, Index2: Integer);
var
  Item: TXStateMachineStackItem;
begin
  if (Index1 >= 0) and (Index1 < GetCount) and (Index2 >= 0) and (Index2 < GetCount) then
  begin
    Item := FItems[Index1];
    FItems[Index1] := FItems[Index2];
    FItems[Index2] := Item;
  end;
end;

function TXStateMachineStack.GetNameByIndex(Index: Integer): string; {@009E36CC}
begin
end;

function TXStateMachineStack.GetValueByIndex(Index: Integer): string; {@009E3704}
begin
end;

function TXStateMachineStack.GetValueByName(const Key: string): string; {@009E373C}
begin
end;

procedure TXStateMachineStack.RemoveValue(const S: string);
begin
end;

procedure TXStateMachineStack.SetValueByIndex(Index: Integer; const Value: string); {@009E3770}
begin
end;

procedure TXStateMachineStack.SetValueByName(const Key, Value: string); {@009E37B0}
begin
end;

procedure TXStateMachineStack.SetNameByIndex(Index: Integer; const Value: string); {@009E3860}
begin
end;

procedure TXStateMachineStack.Replace(const S, S2: string);
begin
end;

procedure TXStateMachineStack.Add(const Key, Value: string); {@009E388C}
begin
end;

procedure TXStateMachineStack.Add(const Text: string); {@009E39B4}
begin
end;

procedure TXStateMachineStack.Assign(Source: TXStateMachineStack); {@009E3A60}
begin
end;

procedure TXStateMachineStack.AssignTo(Dest: TStrings); {@009E3AA8}
begin
end;

procedure TXStateMachineStack.Delete(Index: Integer); {@009E3B74}
begin
end;

function TXStateMachineStack.GetAsString(Index: Integer): string; {@009E3BE0}
begin
end;

procedure TXStateMachineStack.SaveToBinStream(Stream: TStream; Machine: TXStateMachine); {@009E3C34}
begin
end;

procedure TXStateMachineStack.LoadFromBinStream(Stream: TStream; Machine: TXStateMachine); {@009E3D84}
begin
end;

procedure TXStateMachineStack.SaveToCSVStream(Stream: TStream; Value: Boolean); {@009E3EB4}
begin
end;

procedure TXStateMachineStack.LoadFromCSVStream(Stream: TStream; Value: Boolean); {@009E4030}
begin
end;

procedure TXStateMachineStack.ReplaceFromCSVStream(Stream: TStream);
begin
end;

procedure TXStateMachineStack.LoadFromStruct(Node: TOSWParserStruct); {@009E4288}
begin
end;

procedure TXStateMachineStack.SaveToStruct(Node: TOSWParserStruct); {@009E43D0}
begin
end;

function TXStateMachineStack.GetChangesByIndex(Index: Integer): TXStateMachineStateChanges; {@009E4410}
begin
end;

procedure TXStateMachineStack.ResetChange(AStateMachineStateChange: TXStateMachineStateChange); {@009E4458}
begin
end;

procedure TXStateMachineStack.ConvertToStat;
begin
end;

procedure TXStateMachineStack.WrapViaTable(AStateMachineStack: TXStateMachineStack);
begin
end;

function TXStateMachineStack.GetValueExisted(const Key: string): Boolean; {@009E4440}
begin
end;

function TXStateMachineStack.GetOrCreateStack: TOSWParserStruct;
begin
end;

procedure TXStateMachineStack.FreeStack; {@009E4498}
begin
end;

constructor TXStateMachineArgs.Create(AStateMachine: TXStateMachine); {@009E44AC}
begin
end;

destructor TXStateMachineArgs.Destroy; {@009E44DC}
begin
end;

procedure TXStateMachineArgs.Assign(Source: TXStateMachineArgs); {@009E4508}
begin
end;

procedure TXStateMachineArgs.SaveToBinStream(Stream: TStream); {@009E4510}
begin
end;

procedure TXStateMachineArgs.LoadFromBinStream(Stream: TStream); {@009E4518}
begin
end;

procedure TXStateMachineArgs.SaveDataToStream(Stream: TStream); {@009E4520}
begin
end;

procedure TXStateMachineArgs.LoadDataFromStream(Stream: TStream); {@009E468C}
begin
end;

procedure TXStateMachineArgs.LoadInfoFromStruct(Node: TOSWParserStruct); {@009E4BD0}
begin
end;

procedure TXStateMachineArgs.LoadInfoFromStream(Stream: TStream);
begin
end;

procedure TXStateMachineArgs.SaveInfoToStruct(Node: TOSWParserStruct); {@009E4D14}
begin
end;

procedure TXStateMachineArgs.SaveInfoToStream(Stream: TStream);
begin
end;

procedure TXStateMachineArgs.FreeInfoData; {@009E4E08}
begin
end;

procedure TXStateMachineArgs.ClearInfoData; {@009E4E1C}
begin
end;

function TXStateMachineArgs.GetOrCreateData: TPtrList; {@009E4E30}
begin
end;

procedure TXStateMachineArgs.FreeData; {@009E4E58}
begin
end;

procedure TXStateMachineArgs.ClearData; {@009E4E74}
begin
end;

function TXStateMachineArgs.GetDataCount: Integer; {@009E4EE0}
begin
end;

function TXStateMachineArgs.GetDataByInd(Index: Integer): Pointer; {@009E4EF0}
begin
end;

function TXStateMachineArgs.GetDataByKey(const S: string; Index: Integer): Pointer;
begin
end;

procedure TXStateMachineArgs.DeleteData(Index: Integer);
begin
end;

function TXStateMachineArgs.RemoveData(const S: string; Index: Integer): Integer;
begin
end;

function TXStateMachineArgs.GetOrAddData(Index: Integer): Pointer; {@009E4F0C}
begin
end;

function TXStateMachineArgs.GetOrAddData(const Name, TypeName: string; Size: Integer): Pointer; {@009E4F9C}
begin
end;

procedure TXStateMachineArgs.PrepareData;
begin
end;

function TXStateMachineArgs.IsOwnerArgs: Boolean;
begin
end;

function TXStateMachineArgs.GetOwnerArgs: TXStateMachineArgs; {@009E4FBC}
begin
end;

function TXStateMachineArgs.GetOwnersm: TXStateMachine; {@009E4FD4}
begin
end;

function TXStateMachineArgs.GetOrCreateInfo: TPersistentObjectList; {@009E4FEC}
begin
end;

procedure TXStateMachineArgs.FreeInfo; {@009E5018}
begin
end;

procedure TXStateMachineArgs.ClearInfo; {@009E5034}
begin
end;

function TXStateMachineArgs.GetInfoCount: Integer; {@009E5048}
begin
end;

function TXStateMachineArgs.GetInfoCountEnabled: Integer; {@009E505C}
begin
end;

function TXStateMachineArgs.GetInfoByInd(Index: Integer): TXArgInfo; {@009E5094}
begin
end;

function TXStateMachineArgs.GetInfoByKey(const S: string; Index: Integer): TXArgInfo;
begin
end;

function TXStateMachineArgs.GetInfoIndByKey(const Name: string; Size: Integer): Integer; {@009E50B8}
begin
end;

procedure TXStateMachineArgs.DeleteInfo(Index: Integer);
begin
end;

function TXStateMachineArgs.RemoveInfo(const S: string; Index: Integer): Integer;
begin
end;

function TXStateMachineArgs.AddInfo(const Name, TypeName: string; Size: Integer): Integer; {@009E5128}
begin
end;

function TXStateMachineArgs.GetOrAddInfo(const Name, TypeName: string; Size: Integer): Integer; {@009E518C}
begin
end;

function TXStateMachineArgs.FindFirstVarByInfoInd(Index: Integer): TDSVariable;
begin
end;

function TXStateMachineArgs.GetInfoDataTypeByInd(Index: Integer): TDSTypeBase; {@009E51C4}
begin
end;

constructor TXStateMachine.Create; {@009E09D8}
begin
end;

destructor TXStateMachine.Destroy; {@009E0A50}
begin
end;

procedure TXStateMachine.SaveToTextFile(const FileName: string); {@009E0A8C}
begin
end;

procedure TXStateMachine.LoadFromTextFile(const FileName: string); {@009E0AEC}
begin
end;

procedure TXStateMachine.Clear; {@009E0B54}
begin
end;

procedure TXStateMachine.ClearStates; {@009E0B8C}
begin
end;

procedure TXStateMachine.ClearOwned; {@009E0BB0}
begin
end;

procedure TXStateMachine.FromParserStruct(AParserStruct: TOSWParserStruct; Value: Boolean); {@009E0C20}
begin
end;

procedure TXStateMachine.ToParserStruct(Node: TOSWParserStruct); {@009E0F5C}
begin
end;

procedure TXStateMachine.LoadFromStreamAsText(Stream: TStream); {@009E126C}
begin
end;

procedure TXStateMachine.SaveToStreamAsText(Stream: TStream); {@009E15D4}
begin
end;

procedure TXStateMachine.SaveToBinStream(Stream: TStream); {@009E18B8}
begin
end;

procedure TXStateMachine.LoadFromBinStream(Stream: TStream); {@009E1A18}
begin
end;

procedure TXStateMachine.ExecuteState(const StateName: string); {@009E1B78}
begin
end;

procedure TXStateMachine.ExecuteStateByIndex(Index: Integer); {@009E1BCC}
begin
end;

procedure TXStateMachine.Evaluate; {@009E1C1C}
begin
end;

procedure TXStateMachine.DirectEvaluate; {@009E1C64}
begin
end;

procedure TXStateMachine.Flush; {@009E1C94}
begin
end;

procedure TXStateMachine.SwitchToState(const Name: string); {@009E1CD0}
begin
end;

procedure TXStateMachine.SwitchToStateByIndex(Index: Integer); {@009E1CEC}
begin
end;

procedure TXStateMachine.Initialize; {@009E1CF4}
begin
end;

procedure TXStateMachine.Compile; {@009E1CFC}
begin
end;

function TXStateMachine.GetStates(Index: Integer): TXBaseState; {@009E1D38}
begin
end;

procedure TXStateMachine.SetCurrentState(State: TXBaseState); {@009E1D60}
begin
end;

procedure TXStateMachine.SetCurrentIndex(Index: Integer); {@009E1D8C}
begin
end;

function TXStateMachine.GetCurrentStateName: string; {@009E1DC4}
begin
end;

procedure TXStateMachine.SetCurrentStateName(const Value: string);
begin
end;

function TXStateMachine.StateCount: Integer; {@009E1DEC}
begin
end;

function TXStateMachine.AddState(State: TXBaseState): Integer; {@009E1DF4}
begin
end;

function TXStateMachine.AddNewState: TXBaseState; {@009E1E24}
begin
end;

procedure TXStateMachine.RemoveAndFreeStates; {@009E1E44}
begin
end;

procedure TXStateMachine.RemoveAndFreeState(State: TXBaseState); {@009E1EA4}
begin
end;

function TXStateMachine.IndexOfState(const Name: string): Integer; {@009E1ED4}
begin
end;

function TXStateMachine.StateByName(const Name: string): TXBaseState; {@009E1FE4}
begin
end;

function TXStateMachine.StateNameByIndex(Index: Integer): string; {@009E210C}
begin
end;

procedure TXStateMachine.Exchange(Index1, Index2: Integer); {@009E2144}
begin
end;

procedure TXStateMachine.Assign(Source: TXStateMachine); {@009E2150}
begin
end;

function TXStateMachine.GetValue(const Key: string): string; {@009E224C}
begin
end;

procedure TXStateMachine.SetValue(const S, S2: string); {@009E2268}
begin
end;

function TXStateMachine.GetFloatValue(const A0: string): Single; {@009E2274}
begin
end;

procedure TXStateMachine.SetFloatValue(const Key: string; Value: Single); {@009E22D8}
begin
end;

function TXStateMachine.GetIntValue(const Key: string): Integer; {@009E2334}
begin
end;

procedure TXStateMachine.SetIntValue(const Key: string; Value: Integer); {@009E238C}
begin
end;

function TXStateMachine.GetBoolValue(const Key: string): Boolean; {@009E23E4}
begin
end;

procedure TXStateMachine.SetBoolValue(const Key: string; Value: Boolean); {@009E2470}
begin
end;

function TXStateMachine.GetValueByInd(Index: Integer): string; {@009E24A8}
begin
end;

procedure TXStateMachine.SetValueByInd(Index: Integer; const Value: string); {@009E24C4}
begin
end;

function TXStateMachine.GetFloatValueByInd(A0: Integer): Single; {@009E24D0}
begin
end;

procedure TXStateMachine.SetFloatValueByInd(Index: Integer; Value: Single); {@009E2534}
begin
end;

function TXStateMachine.GetIntValueByInd(Index: Integer): Integer; {@009E2590}
begin
end;

procedure TXStateMachine.SetIntValueByInd(Index, Value: Integer); {@009E25E8}
begin
end;

function TXStateMachine.GetBoolValueByInd(Index: Integer): Boolean; {@009E2640}
begin
end;

procedure TXStateMachine.SetBoolValueByInd(Index: Integer; Value: Boolean); {@009E26E4}
begin
end;

function TXStateMachine.GetNameByInd(Index: Integer): string; {@009E271C}
begin
end;

procedure TXStateMachine.SetNameByInd(Index: Integer; const Value: string); {@009E2738}
begin
end;

function TXStateMachine.GetVariablesCount: Integer; {@009E2744}
begin
end;

procedure TXStateMachine.SetVariablesCount(NewCount: Integer); {@009E2750}
begin
end;

function TXStateMachine.GetValueExisted(const Key: string): Boolean; {@009E27A4}
begin
end;

function TXStateMachine.GetValueExisted(Index: Integer): Boolean; {@009E27BC}
begin
end;

function TXStateMachine.CodeChanged: Boolean; {@009E27DC}
begin
end;

function TXStateMachine.GetOrCreateArguments: TXStateMachineArgs; {@009E2814}
begin
end;

procedure TXStateMachine.ClearArguments;
begin
end;

procedure TXStateMachine.FreeArguments; {@009E2834}
begin
end;

function TXStateMachine.GetInstrSize: Integer; {@009E284C}
begin
end;

function TXStateMachine.GetCodeSize: Integer; {@009E2880}
begin
end;

function TXStateMachine.GetInstrmd5Checksum: string; {@009E28B4}
begin
end;

function TXStateMachine.GetCodemd5Checksum: string; {@009E2970}
begin
end;

procedure TXBaseState.SetOwner(Value: TXStateMachine); {@009E2A34}
begin
end;

function TXBaseState.GetOwner: TXStateMachine; {@009E2A38}
begin
end;

constructor TXBaseState.Create; {@009E2A3C}
begin
end;

destructor TXBaseState.Destroy; {@009E2AC0}
begin
end;

procedure TXBaseState.Assign(Source: TXBaseState); {@009E2AE8}
begin
end;

function TXBaseState.IsUsedFile: Boolean; {@009E2B20}
begin
end;

function TXBaseState.Instr: Pointer; {@009E2B28}
begin
end;

function TXBaseState.InstrSize: Integer; {@009E2B2C}
begin
end;

function TXBaseState.CodeSize: Integer; {@009E2B30}
begin
end;

procedure TXDWSState.Assign(Source: TXBaseState); {@009E2B34}
begin
end;

constructor TXDWSState.Create; {@009E2BAC}
begin
end;

destructor TXDWSState.Destroy; {@009E2C24}
begin
end;

procedure TXDWSState.OnCodeChanged(Sender: TObject); {@009E2C70}
begin
end;

function TXDWSState.GetOptions: TDSOptions; {@009E2C90}
begin
end;

function TXDWSState.GetRangeChecking: Boolean; {@009E2CD4}
begin
end;

procedure TXDWSState.SetRangeChecking(Value: Boolean); {@009E2CDC}
begin
end;

function TXDWSState.GetDebugger: Boolean; {@009E2D18}
begin
end;

procedure TXDWSState.SetDebugger(Value: Boolean); {@009E2D20}
begin
end;

procedure TXDWSState.SetCode(Value: TStringList);
begin
end;

procedure TXDWSState.SetProg(AProgram: TDSProgram); {@009E2D5C}
begin
end;

procedure TXDWSState.Evaluate; {@009E2D84}
begin
end;

procedure TXDWSState.Execute(Machine: TXStateMachine); {@009E2E0C}
begin
end;

procedure TXDWSState.ExecuteTag(Machine: TXStateMachine; AOwner: TObject); {@009E2E50}
begin
end;

procedure TXDWSState.DirectExecute(Machine: TXStateMachine); {@009E2EA0}
begin
end;

procedure TXDWSState.DirectExecuteTag(Machine: TXStateMachine; AOwner: TObject); {@009E2ECC}
begin
end;

procedure TXDWSState.Compile; {@009E2F04}
begin
end;

procedure TXDWSState.Flush; {@009E3000}
begin
end;

function TXDWSState.ReadUsedFile: Boolean; {@009E3038}
begin
end;

function TXDWSState.WriteUsedFile: Boolean; {@009E31CC}
begin
end;

function TXDWSState.CountArgsIndices: Integer; {@009E3368}
begin
end;

function TXDWSState.GetOrCreateArgsIndices: TIntegerList; {@009E3378}
begin
end;

procedure TXDWSState.ClearArgsIndices; {@009E33A0}
begin
end;

procedure TXDWSState.FreeArgsIndices; {@009E33B0}
begin
end;

procedure TXDWSState.SetupArgsIndices; {@009E33C8}
begin
end;

function TXDWSState.IndexOfArgsIndices(Value: Integer): Integer; {@009E3478}
begin
end;

function TXDWSState.IndexOfArgsIndices(const Name: string; Size: Integer): Integer; {@009E348C}
begin
end;

function TXDWSState.Instr: Pointer; {@009E34CC}
begin
end;

function TXDWSState.InstrSize: Integer; {@009E34DC}
begin
end;

function TXDWSState.CodeSize: Integer; {@009E34EC}
begin
end;

end.
