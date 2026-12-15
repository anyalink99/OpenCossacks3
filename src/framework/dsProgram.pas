unit dsProgram;

interface

uses Types, dsBase;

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

implementation

uses dsTypeArray, dsTypeClass, dsDebugger;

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
      ResultVariable := inherited CreateVariable(ResultName, [dsoReference, dsoArgument], ReturnType, 0, Point(0, 0))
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
  inherited Destroy;
  if MainBlock <> nil then
    MainBlock.Free;
  CurrentBlock := nil;
  MainBlock := nil;
end;
{ @end $51D3BC }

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
type
  TEntryProc = procedure;
{$ENDIF}
var
  Entry: Pointer;
begin
  Entry := Address;
  if Entry <> nil then
  {$IFDEF CPUX86_64}
    TEntryProc(Entry)();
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
finalization
end.
