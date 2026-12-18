unit dsCompiler;

{$IFDEF CPUX86_64}
  {$IFDEF FPC}
    {$DEFINE DS_USE_BYTECODE_VM}
    {$OPTIMIZATION ON}
    {$R-}
    {$Q-}
    {$S-}
  {$ENDIF}
{$ENDIF}

interface

uses dsBase, dsCommon, dsProgram, Types, x64_Command, x64_Linker{$IFDEF DS_USE_BYTECODE_VM}, XScriptBytecodeVM, XScriptWin64FFI{$ENDIF};

type
  {$IFDEF DS_USE_BYTECODE_VM}
  TDSVMOp = (
    vmoNone,
    vmoBlockBegin,
    vmoBlockEnd,
    vmoNewVariable,
    vmoEnter,
    vmoExit,
    vmoBreakpoint,
    vmoSetLabel,
    vmoGoto,
    vmoClear,
    vmoMove,
    vmoChrToStrMove,
    vmoMathAdd,
    vmoMathSub,
    vmoMathMul,
    vmoMathDiv,
    vmoMathMod,
    vmoBitAnd,
    vmoBitOr,
    vmoBitXor,
    vmoBitNot,
    vmoBitShl,
    vmoBitShr,
    vmoCmpEqual,
    vmoCmpNotEqual,
    vmoCmpLess,
    vmoCmpLessEqual,
    vmoCmpMore,
    vmoCmpMoreEqual,
    vmoPush,
    vmoCall,
    vmoBeginPath,
    vmoContinuePath,
    vmoArrayOffset,
    vmoEndPath,
    vmoBeginPtrAddr,
    vmoEndPtrAddr,
    vmoOffset,
    vmoRuntimeErrorOutOfRange
  );

  TDSVMFirstSlot = record
    Value: TDSBaseObject;
  end;

  TDSVMCommand = record
    First: TDSVMFirstSlot;
    Kind: TX64_CommandState;
    Op: TDSVMOp;
    Context: TDSProgram;
    Obj1: TDSBaseObject;
    Obj2: TDSBaseObject;
    Obj3: TDSBaseObject;
    Obj4: TDSBaseObject;
    TypeRef: TDSTypeBase;
    FlagBool: Boolean;
    Int1: Integer;
    Int2: Integer;
    Line: Integer;   { script source line it was compiled from, 0 = unknown }
  end;

  TDSVMCommandsArray = array of TDSVMCommand;

  TDSVMCommands = class(TObject)
  public
    Items: TDSVMCommandsArray;
    Count: Integer;
    BlockDepth: Integer;
    constructor Create;
    destructor Destroy; override;
    procedure Grow(Index: Integer);
    procedure Clear;
    function AttachCommands(Source: TDSVMCommands): Boolean;
    function InsertCommands(Index: Integer; Source: TDSVMCommands): Boolean;
    function AddCommand(const Item: TDSVMCommand): Boolean;
    function SetCommand(const Item: TDSVMCommand; Index: Integer): Boolean;
    function AddRule_Exit(ProgramSymbol: TDSProgram; SaveFrame: Boolean): Boolean;
    function AddRule_BitAnd(Context: TDSProgram; Destination: TDSVariable; Source: TDSBaseDataObject): Boolean;
    function AddRule_BitOr(Context: TDSProgram; Destination: TDSVariable; Source: TDSBaseDataObject): Boolean;
    function AddRule_BitXor(Context: TDSProgram; Destination: TDSVariable; Source: TDSBaseDataObject): Boolean;
    function AddRule_BitNot(Context: TDSProgram; Symbol: TDSVariable): Boolean;
    function AddRule_BitShl(Context: TDSProgram; Destination: TDSVariable; Source: TDSBaseDataObject): Boolean;
    function AddRule_BitShr(Context: TDSProgram; Destination: TDSVariable; Source: TDSBaseDataObject): Boolean;
    function AddRule_SetLabel(Symbol: TDSLabel): Boolean;
    function AddRule_Goto(Context: TDSProgram; Target: TDSLabel): Boolean;
    function AddRule_CreateVariable(Symbol: TDSVariable): Boolean;
    function AddRule_EndPtrAddr(Context: TDSProgram; Symbol: TDSVariable): Boolean;
    function AddRule_EndPath(Context: TDSProgram; Symbol: TDSVariable): Boolean;
    function AddRule_BeginPtrAddr(Context: TDSProgram; Symbol: TDSBaseDataObject): Boolean;
    function AddRule_BeginPath(Context: TDSProgram; Symbol: TDSVariable): Boolean;
    function AddRule_ContinuePath(Context: TDSProgram; Symbol: TDSVariable): Boolean;
    function AddRule_Offset(Context: TDSProgram; Destination: TDSVariable; Source: TDSBaseObject): Boolean;
    function AddRule_ArrayOffset(Context: TDSProgram; Index: TDSBaseDataObject; ElementType: TDSTypeBase): Boolean;
    function AddRule_Move(Context: TDSProgram; Destination: TDSVariable; Source: TDSBaseDataObject): Boolean;
    function AddRule_MathAdd(Context: TDSProgram; Destination: TDSVariable; Source: TDSBaseDataObject): Boolean;
    function AddRule_MathSub(Context: TDSProgram; Destination: TDSVariable; Source: TDSBaseDataObject): Boolean;
    function AddRule_MathDiv(Context: TDSProgram; Destination: TDSVariable; Source: TDSBaseDataObject): Boolean;
    function AddRule_MathMod(Context: TDSProgram; Destination: TDSVariable; Source: TDSBaseDataObject): Boolean;
    function AddRule_MathMul(Context: TDSProgram; Destination: TDSVariable; Source: TDSBaseDataObject): Boolean;
    function AddRule_CmpEqual(Context: TDSProgram; Left, Right: TDSBaseDataObject; Target: TDSLabel): Boolean;
    function AddRule_CmpNotEqual(Context: TDSProgram; Left, Right: TDSBaseDataObject; Target: TDSLabel): Boolean;
    function AddRule_CmpLess(Context: TDSProgram; Left, Right: TDSBaseDataObject; Target: TDSLabel): Boolean;
    function AddRule_CmpLessEqual(Context: TDSProgram; Left, Right: TDSBaseDataObject; Target: TDSLabel): Boolean;
    function AddRule_CmpMore(Context: TDSProgram; Left, Right: TDSBaseDataObject; Target: TDSLabel): Boolean;
    function AddRule_CmpMoreEqual(Context: TDSProgram; Left, Right: TDSBaseDataObject; Target: TDSLabel): Boolean;
    function AddRule_Push(Context: TDSProgram; Symbol: TDSBaseDataObject; ArgumentType: TDSTypeBase; ByReference: Boolean): Boolean;
    function AddRule_Enter(ProgramSymbol: TDSProgram; SaveFrame: Boolean): Boolean;
    function AddRule_Breakpoint(ProgramSymbol: TDSProgram; Suppressed: Boolean; Line, Column: Integer): Boolean;
    function AddRule_Call(Context: TDSProgram; Target: TDSFunction; Destination: TDSVariable): Boolean;
    function AddRule_BlockBegin: Boolean;
    function AddRule_BlockEnd: Boolean;
    function AddRule_Clear(Context: TDSProgram; Destination: TDSBaseDataObject): Boolean;
    function AddRule_ChrToStrMove(Context: TDSProgram; Destination, Index, Value: TDSBaseDataObject): Boolean;
    function AddRule_RuntimeErrorOutOfRange(Context: TDSProgram; Line, Column, ArrayName, Index: TDSBaseDataObject): Boolean;
  end;

  TDSVMLinker = class;

  TDSVMLinkerProg = class(TDSVMCommands)
  public
    ProgramSymbol: TDSTypeCompileBase;
    Linker: TDSVMLinker;
    Previous: TDSVMLinkerProg;
    constructor Create(ASymbol: TDSTypeCompileBase; ALinker: TDSVMLinker;
      APrevious: TDSVMLinkerProg); virtual;
    destructor Destroy; override;
  end;

  TDSVMLinker = class(TObject)
  public
    Programs: TDSList;
    CurrentProgram: TDSVMLinkerProg;
    MainSymbol: TDSTypeCompileBase;
    SourceText: AnsiString;  { script source, kept in the module for error messages }
    constructor Create; virtual;
    destructor Destroy; override;
    procedure Clean;
    function BeginProgram(Symbol: TDSTypeCompileBase): TDSVMLinkerProg;
    function EndProgram(Symbol: TDSTypeCompileBase): TDSVMLinkerProg;
    function GetLinkerProgByHandle(Symbol: TDSBaseObject): TDSVMLinkerProg;
    function GetLinkerProgByIndex(Index: Integer): TDSVMLinkerProg;
    function GetLinkerProgsCount: Integer;
    function DoLink: Boolean;
  end;

  TDSCommandItem   = TDSVMCommand;
  TDSCommandBuffer = TDSVMCommands;
  TDSLinkedProg    = TDSVMLinkerProg;
  TDSCodeLinker    = TDSVMLinker;
  {$ELSE}
  TDSCommandItem   = TX64_Command;
  TDSCommandBuffer = TX64_Commands;
  TDSLinkedProg    = TX64_LinkerProg;
  TDSCodeLinker    = TX64_Linker;
  {$ENDIF}

  TDSCompileLoopInfo = class(TObject) // @size $10
  public
    ContinueLabel: TDSLabel; // @offset $04
    BreakLabel: TDSLabel; // @offset $08
    Name: AnsiString; // @offset $0C
  end;

  TDSCompileProgInfo = class(TObject) // @size $10
  public
    Loops: TDSList; // @offset $04
    Calls: TDSList; // @offset $08
    Symbol: TDSTypeCompileBase; // @offset $0C
    constructor Create(ASymbol: TDSTypeCompileBase); virtual; // @addr $52F2B8 @slot $00
    destructor Destroy; override; // @addr $52F30C
    function GetLoopInfoByName(const Name: AnsiString): TDSCompileLoopInfo; // @addr $52F344
  end;

  TDSCompilerFuncCall = class(TObject) // @size $14
  public
    Target: TDSFunction; // @offset $04
    Arguments: TDSList; // @offset $08
    SavedCommands: TDSCommandBuffer; // @offset $0C
    ArgumentIndex: Integer; // @offset $10
    constructor Create(ATarget: TDSFunction; ACommands: TDSCommandBuffer); virtual; // @addr $52F388 @slot $00
    destructor Destroy; override; // @addr $52F3DC
    function GetCurrentArg: TDSVariable; // @addr $52F40C
    function GetArgCmds(Index: Integer): TDSCommandBuffer; // @addr $52F418
    function NextArgument: TDSCommandBuffer; // @addr $52F42C
  end;

  TDSVarsListItem = record // @size $0C
    Symbol: TDSVariable; // @offset $00
    CommandIndex: Integer; // @offset $04
    Depth: Integer; // @offset $08
  end;

  TDSVarsList = class(TObject) // @size $10
  public
    Items: array of TDSVarsListItem; // @offset $04
    Count: Integer; // @offset $08
    Depth: Integer; // @offset $0C
    procedure Add(Symbol: TDSVariable; CommandIndex: Integer); // @addr $52F200
    procedure BeginBlock(CommandIndex: Integer); // @addr $52F268
    procedure EndBlock; // @addr $52F26C
    function GetItemByIndex(Index: Integer): TDSVarsListItem; // @addr $52F28C
    procedure Clear; // @addr $52F2AC
  end;

  TDSCompiler = class(TDSBaseObject) // @size $2C
  public
    Linker: TDSCodeLinker; // @offset $18
    LinkedProgram: TDSLinkedProg; // @offset $1C
    Commands: TDSCommandBuffer; // @offset $20
    CompilationObjects: TDSList; // @offset $24
    ExpressionResult: TDSBaseObject; // @offset $28
    constructor Create(const AName: AnsiString; AFlags: TDSOptions;
      AParent: TDSBaseObject); override; // @addr $52F470 @slot $10
    constructor CreateInitialize(const AName: AnsiString; AFlags: TDSOptions;
      AParent: TDSBaseObject); // @addr $52F4D4
    destructor Destroy; override; // @addr $52F518
    function GetRootObject: TDSTypeCompileBase; // @addr $52F550
    function GetRootAsProgram: TDSProgram; // @addr $52F560
    property RootObject: TDSTypeCompileBase read GetRootObject;
    property RootAsProgram: TDSProgram read GetRootAsProgram;
    function CurrProgInfo: TDSCompileProgInfo; // @addr $52F588
    function CanWriteCode: Boolean; // @addr $52F5A8
    function Category: TDSCategory; override; // @addr $52F5C4 @slot $18
    function ToString: AnsiString; override; // @addr $52F5C8 @slot $1C
    procedure EditClose; override; // @addr $52F5F4 @slot $20
    procedure AbortProgram; // @addr $530098
    function ADD_EXIT: Boolean; // @addr $534A04
    function ADD_BLOCKBEGIN: Boolean; // @addr $534C80
    function ADD_BLOCKEND: Boolean; // @addr $534CB4
    function CurrentPassArgument: TDSVariable; // @addr $5308C8
    function GetLabelLevel(CommandList: TDSCommandBuffer; Target: TDSLabel;
      var CommandIndex: Integer): Integer; // @addr $52F644
    function BeginProgram(Symbol: TDSTypeCompileBase; const SourceName: AnsiString): Boolean; // @addr $5300B8
    function BeginSubProgram(const Name: AnsiString; const ReturnType: TDSTypeBase;
      Kind: TDSFunctionMode): Boolean; // @addr $5303D8
    function EndSubProgram: Boolean; // @addr $530440
    function CreateTmpVariable(ValueType: TDSTypeBase; Reference: TDSVariable): Boolean; // @addr $530D0C
    function CreateTmpConstant(const Value: Variant; ValueType: TDSTypeBase): TDSConstant; // @addr $530E14
    function CreateLabel: TDSLabel; // @addr $530E4C
    function SetLabel(Target: TDSLabel): Boolean; // @addr $530E8C
    function ADD_JUMP(Target: TDSLabel): Boolean; // @addr $530F90
    function ADD_BREAKPOINT(Suppressed: Boolean; Line, Column: Integer): Boolean; // @addr $534988
    function ADD_BEGINLOOP(const Name: AnsiString; const ContinueLabel: TDSLabel; BreakLabel: TDSLabel): Boolean; // @addr $534A98
    function ADD_LOOPBREAK(const Name: AnsiString): Boolean; // @addr $534B78
    function ADD_LOOPCONTINUE(const Name: AnsiString): Boolean; // @addr $534BD8
    function ADD_ENDLOOP: Boolean; // @addr $534C38
    function ADD_SIZEOF(Symbol: TDSBaseObject): Boolean; // @addr $534398
    function ADD_POINTEROF(Symbol: TDSBaseObject): Boolean; // @addr $534450
    function ADD_PTRADDR(Symbol: TDSBaseDataObject; ValueType: TDSTypeBase): Boolean; // @addr $534328
    function ADD_LABELTOVARIABLE(Target: TDSLabel): Boolean; // @addr $534510
    function CreateVariable(const Name: AnsiString; VariableFlags: TDSOptions;
      ValueType: TDSTypeBase; Indirection: Integer; const Location: TPoint): TDSVariable; // @addr $530C48
    function BeginCall(Target: TDSFunction; Receiver: TDSBaseDataObject): Boolean; // @addr $5304F8
    function EndCall: Boolean; // @addr $53066C
    function PassCallArg(Value: TDSBaseDataObject): Boolean; // @addr $5308F0
    function CanExecuteOperator(const Name: AnsiString; Left, Right: TDSBaseDataObject): Boolean; // @addr $530EBC
    function ExecuteOperator(const Name: AnsiString; Left, Right: TDSBaseDataObject): Boolean; // @addr $530EDC
    function ADD_STRINGOFFSET(Symbol, Index: TDSBaseDataObject): Boolean; // @addr $53413C
    function ADD_CHRTOSTRMOVE(Symbol, Index, Value: TDSBaseDataObject): Boolean; // @addr $5341A4
    function ADD_CLASSOFFSET(Symbol, Member: TDSBaseDataObject): Boolean; // @addr $534210
    function ADD_MUL(Left, Right: TDSBaseDataObject): Boolean; // @addr $530FC8
    function ADD_DIV(Left, Right: TDSBaseDataObject): Boolean; // @addr $53136C
    function ADD_SUB(Left, Right: TDSBaseDataObject): Boolean; // @addr $531938
    function ADD_NOT(Symbol: TDSBaseDataObject): Boolean; // @addr $532B6C
    function ADD_NEG(Symbol: TDSBaseDataObject): Boolean; // @addr $533830
    function ADD_ADD(Left, Right: TDSBaseDataObject): Boolean; // @addr $531628
    function ADD_ARRAYMOVE(Destination, Source: TDSBaseDataObject): Boolean; // @addr $5339C0
    function ADD_ARRAYRANGECHECKING(Symbol, Index: TDSBaseDataObject; const Location: TPoint): Boolean; // @addr $533D40
    function ADD_ARRAYOFFSET(Symbol, Index: TDSBaseDataObject; const Location: TPoint): Boolean; // @addr $533F48
    function ADD_MOVE(Destination, Source: TDSBaseDataObject): Boolean; // @addr $53464C
    function ADD_CLASSMOVE(Destination, Source: TDSBaseDataObject): Boolean; // @addr $534818
    function ADD_ARGMOVE(Destination, Source: TDSBaseDataObject): Boolean; // @addr $5346AC
    function ADD_CMPEQUE(Left, Right: TDSBaseDataObject; Target: TDSLabel): Boolean; // @addr $532D38
    function ADD_CMPLESS(Left, Right: TDSBaseDataObject; Target: TDSLabel): Boolean; // @addr $532F0C
    function ADD_CMPLESSEQ(Left, Right: TDSBaseDataObject; Target: TDSLabel): Boolean; // @addr $5330E0
    function ADD_CMPMORE(Left, Right: TDSBaseDataObject; Target: TDSLabel): Boolean; // @addr $5332B4
    function ADD_CMPMOREEQ(Left, Right: TDSBaseDataObject; Target: TDSLabel): Boolean; // @addr $533488
    function ADD_CMPNOTEQUE(Left, Right: TDSBaseDataObject; Target: TDSLabel): Boolean; // @addr $53365C
    function ADD_BITOR(Left, Right: TDSBaseDataObject): Boolean; // @addr $53281C
    function ADD_BITXOR(Left, Right: TDSBaseDataObject): Boolean; // @addr $5329C4
    function ADD_BITAND(Left, Right: TDSBaseDataObject): Boolean; // @addr $5325E4
    function ADD_BITSHR(Left, Right: TDSBaseDataObject): Boolean; // @addr $5323E8
    function ADD_BITSHL(Left, Right: TDSBaseDataObject): Boolean; // @addr $5321D0
    function ADD_MOD(Left, Right: TDSBaseDataObject): Boolean; // @addr $531CD0
    function ADD_INTDIV(Left, Right: TDSBaseDataObject): Boolean; // @addr $531F34
    function PrecessVarConstructor(Symbol: TDSVariable; var NeedsFinalizer: Boolean): Boolean; // @addr $52F6A4
    function PrecessVarDestructor(Symbol: TDSVariable): Boolean; // @addr $52F96C
    function PrecessVariables(Variables: TDSVarsList; ProgramCommands: TDSCommandBuffer;
      Buffer: TDSCommandBuffer; Variable: TDSVariable; var Cursor: Integer): Boolean; // @addr $52FBAC
    {$IFDEF DS_USE_BYTECODE_VM}
    function PrecessVariablesFast(Variables: TDSVarsList; ProgramCommands: TDSCommandBuffer;
      Buffer: TDSCommandBuffer): Boolean;
    {$ENDIF}
    function EndProgram: Boolean; // @addr $5301BC
  end;

implementation

uses SysUtils, Math, dsTypeArray, dsMessages{$IFDEF DS_USE_BYTECODE_VM}, dsTypeString{$ENDIF};

const
  UnknownErrorCategory = 'Internal error: Line: %d, Column: %d: Unknown error category';

{$IFDEF CPUX86_64}{$IFDEF FPC}
{===============================================================================
  Win64 Portable Bytecode Compiler Backend (Phase 1)
  Replaces the IA-32 TX64_Commands / TX64_Linker emitter on x86_64-win64 so
  cossacks64.exe compiles .script programs into XScriptBytecodeVM modules
  instead of emitting 32-bit machine code.
===============================================================================}

procedure _VMZeroMemory(Buffer: Pointer; Count: Integer); stdcall;
begin
  if (Buffer <> nil) and (Count > 0) then
    FillChar(Buffer^, Count, 0);
end;

procedure _VMDiagnosticWarn(const Msg: AnsiString); stdcall;
begin
  LogScriptVMDiagnostic(Msg);
end;

procedure ResetVMCommand(var Cmd: TDSVMCommand);
begin
  FillChar(Cmd, SizeOf(Cmd), 0);
end;

{ TDSVMCommands }

constructor TDSVMCommands.Create;
begin
  inherited Create;
  Items := nil;
  Count := 0;
  BlockDepth := 0;
end;

destructor TDSVMCommands.Destroy;
begin
  Items := nil;
  inherited Destroy;
end;

procedure TDSVMCommands.Grow(Index: Integer);
var
  NewCap: Integer;
begin
  if Index >= Length(Items) then
  begin
    NewCap := Length(Items) * 2;
    if NewCap < 32 then
      NewCap := 32;
    if NewCap <= Index then
      NewCap := Index + 32;
    SetLength(Items, NewCap);
  end;
end;

procedure TDSVMCommands.Clear;
begin
  Count := 0;
  BlockDepth := 0;
end;

function TDSVMCommands.AddCommand(const Item: TDSVMCommand): Boolean;
begin
  Grow(Count);
  Items[Count] := Item;
  if Item.Line = 0 then
    Items[Count].Line := DSTokenLine;
  Inc(Count);
  Result := True;
end;

function TDSVMCommands.SetCommand(const Item: TDSVMCommand; Index: Integer): Boolean;
begin
  Result := (Index >= 0) and (Index < Count);
  if Result then
    Items[Index] := Item;
end;

function TDSVMCommands.AttachCommands(Source: TDSVMCommands): Boolean;
begin
  Result := InsertCommands(Count, Source);
end;

function TDSVMCommands.InsertCommands(Index: Integer; Source: TDSVMCommands): Boolean;
var
  MoveCount: Integer;
begin
  Result := False;
  if (Source = nil) or (Index < 0) or (Index > Count) then
    Exit;
  if Source.Count = 0 then
  begin
    Result := True;
    Exit;
  end;
  Grow(Count + Source.Count - 1);
  MoveCount := Count - Index;
  if MoveCount > 0 then
    Move(Items[Index], Items[Index + Source.Count], MoveCount * SizeOf(TDSVMCommand));
  Move(Source.Items[0], Items[Index], Source.Count * SizeOf(TDSVMCommand));
  Inc(Count, Source.Count);
  Result := True;
end;

function TDSVMCommands.AddRule_BlockBegin: Boolean;
var
  Item: TDSVMCommand;
begin
  ResetVMCommand(Item);
  Item.Op := vmoBlockBegin;
  Item.Kind := x64cstate_BlockBegin;
  Inc(BlockDepth);
  Result := AddCommand(Item);
end;

function TDSVMCommands.AddRule_BlockEnd: Boolean;
var
  Item: TDSVMCommand;
begin
  ResetVMCommand(Item);
  Item.Op := vmoBlockEnd;
  Item.Kind := x64cstate_BlockEnd;
  if BlockDepth > 0 then
    Dec(BlockDepth);
  Result := AddCommand(Item);
end;

function TDSVMCommands.AddRule_CreateVariable(Symbol: TDSVariable): Boolean;
var
  Item: TDSVMCommand;
begin
  Result := False;
  if Symbol = nil then
    Exit;
  ResetVMCommand(Item);
  Item.Op := vmoNewVariable;
  Item.Kind := x64cstate_NewVariable;
  Item.First.Value := Symbol;
  Item.Obj1 := Symbol;
  Result := AddCommand(Item);
end;

function TDSVMCommands.AddRule_Enter(ProgramSymbol: TDSProgram; SaveFrame: Boolean): Boolean;
var
  Item: TDSVMCommand;
begin
  ResetVMCommand(Item);
  Item.Op := vmoEnter;
  Item.Context := ProgramSymbol;
  Item.FlagBool := SaveFrame;
  Result := AddCommand(Item);
end;

function TDSVMCommands.AddRule_Exit(ProgramSymbol: TDSProgram; SaveFrame: Boolean): Boolean;
var
  Item: TDSVMCommand;
begin
  Result := False;
  if ProgramSymbol = nil then
    Exit;
  if ((Count > 0) and (Items[Count - 1].Kind = x64cstate_Exit)) or
     ((Count > 1) and (Items[Count - 2].Kind = x64cstate_Exit)) then
  begin
    Result := True;
    Exit;
  end;
  ResetVMCommand(Item);
  Item.Op := vmoExit;
  Item.Kind := x64cstate_Exit;
  Item.Context := ProgramSymbol;
  Item.FlagBool := SaveFrame;
  Result := AddCommand(Item);
end;

function TDSVMCommands.AddRule_Breakpoint(ProgramSymbol: TDSProgram; Suppressed: Boolean;
  Line, Column: Integer): Boolean;
var
  Item: TDSVMCommand;
begin
  Result := False;
  if ProgramSymbol = nil then
    Exit;
  if not Suppressed then
  begin
    ResetVMCommand(Item);
    Item.Op := vmoBreakpoint;
    Item.Context := ProgramSymbol;
    Item.FlagBool := Suppressed;
    Item.Int1 := Line;
    Item.Int2 := Column;
    Result := AddCommand(Item);
  end
  else
    Result := True;
end;

function TDSVMCommands.AddRule_SetLabel(Symbol: TDSLabel): Boolean;
var
  Item: TDSVMCommand;
begin
  Result := False;
  if Symbol = nil then
    Exit;
  if not Symbol.DoSet then
    Exit;
  ResetVMCommand(Item);
  Item.Op := vmoSetLabel;
  Item.Kind := x64cstate_Label;
  Item.First.Value := Symbol;
  Item.Obj1 := Symbol;
  Result := AddCommand(Item);
end;

function TDSVMCommands.AddRule_Goto(Context: TDSProgram; Target: TDSLabel): Boolean;
var
  Item: TDSVMCommand;
begin
  Result := False;
  if (Context = nil) or (Target = nil) then
    Exit;
  ResetVMCommand(Item);
  Item.Op := vmoGoto;
  Item.Kind := x64cstate_Jump;
  Item.Context := Context;
  Item.First.Value := Target;
  Item.Obj1 := Target;
  Result := AddCommand(Item);
end;

function TDSVMCommands.AddRule_Clear(Context: TDSProgram; Destination: TDSBaseDataObject): Boolean;
var
  Item: TDSVMCommand;
begin
  Result := False;
  if (Context = nil) or (Destination = nil) then
    Exit;
  ResetVMCommand(Item);
  Item.Op := vmoClear;
  Item.Context := Context;
  Item.Obj1 := Destination;
  Result := AddCommand(Item);
end;

function TDSVMCommands.AddRule_Move(Context: TDSProgram; Destination: TDSVariable;
  Source: TDSBaseDataObject): Boolean;
var
  Item: TDSVMCommand;
begin
  Result := False;
  if not (IsVariable(Destination) and IsData(Source) and
    ((IsNumberData(Destination) and IsNumberData(Source)) or
     (IsBooleanData(Destination) and IsBooleanData(Source)) or
     IsPointerData(Destination) or
     (IsStringData(Destination) and IsStringData(Source)))) then
    Exit;
  ResetVMCommand(Item);
  Item.Op := vmoMove;
  Item.Context := Context;
  Item.Obj1 := Destination;
  Item.Obj2 := Source;
  Result := AddCommand(Item);
end;

function TDSVMCommands.AddRule_ChrToStrMove(Context: TDSProgram; Destination, Index,
  Value: TDSBaseDataObject): Boolean;
var
  Item: TDSVMCommand;
begin
  Result := False;
  if (Context = nil) or (Destination = nil) or (Index = nil) or (Value = nil) then
    Exit;
  ResetVMCommand(Item);
  Item.Op := vmoChrToStrMove;
  Item.Context := Context;
  Item.Obj1 := Destination;
  Item.Obj2 := Index;
  Item.Obj3 := Value;
  Result := AddCommand(Item);
end;

function TDSVMCommands.AddRule_MathAdd(Context: TDSProgram; Destination: TDSVariable;
  Source: TDSBaseDataObject): Boolean;
var
  Item: TDSVMCommand;
begin
  Result := False;
  if (Context = nil) or (Destination = nil) or (Source = nil) then
    Exit;
  ResetVMCommand(Item);
  Item.Op := vmoMathAdd;
  Item.Context := Context;
  Item.Obj1 := Destination;
  Item.Obj2 := Source;
  Result := AddCommand(Item);
end;

function TDSVMCommands.AddRule_MathSub(Context: TDSProgram; Destination: TDSVariable;
  Source: TDSBaseDataObject): Boolean;
var
  Item: TDSVMCommand;
begin
  Result := False;
  if (Context = nil) or (Destination = nil) or (Source = nil) then
    Exit;
  ResetVMCommand(Item);
  Item.Op := vmoMathSub;
  Item.Context := Context;
  Item.Obj1 := Destination;
  Item.Obj2 := Source;
  Result := AddCommand(Item);
end;

function TDSVMCommands.AddRule_MathMul(Context: TDSProgram; Destination: TDSVariable;
  Source: TDSBaseDataObject): Boolean;
var
  Item: TDSVMCommand;
begin
  Result := False;
  if (Context = nil) or (Destination = nil) or (Source = nil) then
    Exit;
  ResetVMCommand(Item);
  Item.Op := vmoMathMul;
  Item.Context := Context;
  Item.Obj1 := Destination;
  Item.Obj2 := Source;
  Result := AddCommand(Item);
end;

function TDSVMCommands.AddRule_MathDiv(Context: TDSProgram; Destination: TDSVariable;
  Source: TDSBaseDataObject): Boolean;
var
  Item: TDSVMCommand;
begin
  Result := False;
  if (Context = nil) or (Destination = nil) or (Source = nil) then
    Exit;
  ResetVMCommand(Item);
  Item.Op := vmoMathDiv;
  Item.Context := Context;
  Item.Obj1 := Destination;
  Item.Obj2 := Source;
  Result := AddCommand(Item);
end;

function TDSVMCommands.AddRule_MathMod(Context: TDSProgram; Destination: TDSVariable;
  Source: TDSBaseDataObject): Boolean;
var
  Item: TDSVMCommand;
begin
  Result := False;
  if (Context = nil) or (Destination = nil) or (Source = nil) then
    Exit;
  ResetVMCommand(Item);
  Item.Op := vmoMathMod;
  Item.Context := Context;
  Item.Obj1 := Destination;
  Item.Obj2 := Source;
  Result := AddCommand(Item);
end;

function TDSVMCommands.AddRule_BitAnd(Context: TDSProgram; Destination: TDSVariable;
  Source: TDSBaseDataObject): Boolean;
var
  Item: TDSVMCommand;
begin
  Result := False;
  if (Context = nil) or (Destination = nil) or (Source = nil) then
    Exit;
  ResetVMCommand(Item);
  Item.Op := vmoBitAnd;
  Item.Context := Context;
  Item.Obj1 := Destination;
  Item.Obj2 := Source;
  Result := AddCommand(Item);
end;

function TDSVMCommands.AddRule_BitOr(Context: TDSProgram; Destination: TDSVariable;
  Source: TDSBaseDataObject): Boolean;
var
  Item: TDSVMCommand;
begin
  Result := False;
  if (Context = nil) or (Destination = nil) or (Source = nil) then
    Exit;
  ResetVMCommand(Item);
  Item.Op := vmoBitOr;
  Item.Context := Context;
  Item.Obj1 := Destination;
  Item.Obj2 := Source;
  Result := AddCommand(Item);
end;

function TDSVMCommands.AddRule_BitXor(Context: TDSProgram; Destination: TDSVariable;
  Source: TDSBaseDataObject): Boolean;
var
  Item: TDSVMCommand;
begin
  Result := False;
  if (Context = nil) or (Destination = nil) or (Source = nil) then
    Exit;
  ResetVMCommand(Item);
  Item.Op := vmoBitXor;
  Item.Context := Context;
  Item.Obj1 := Destination;
  Item.Obj2 := Source;
  Result := AddCommand(Item);
end;

function TDSVMCommands.AddRule_BitNot(Context: TDSProgram; Symbol: TDSVariable): Boolean;
var
  Item: TDSVMCommand;
begin
  Result := False;
  if (Context = nil) or (Symbol = nil) then
    Exit;
  ResetVMCommand(Item);
  Item.Op := vmoBitNot;
  Item.Context := Context;
  Item.Obj1 := Symbol;
  Result := AddCommand(Item);
end;

function TDSVMCommands.AddRule_BitShl(Context: TDSProgram; Destination: TDSVariable;
  Source: TDSBaseDataObject): Boolean;
var
  Item: TDSVMCommand;
begin
  Result := False;
  if (Context = nil) or (Destination = nil) or (Source = nil) then
    Exit;
  ResetVMCommand(Item);
  Item.Op := vmoBitShl;
  Item.Context := Context;
  Item.Obj1 := Destination;
  Item.Obj2 := Source;
  Result := AddCommand(Item);
end;

function TDSVMCommands.AddRule_BitShr(Context: TDSProgram; Destination: TDSVariable;
  Source: TDSBaseDataObject): Boolean;
var
  Item: TDSVMCommand;
begin
  Result := False;
  if (Context = nil) or (Destination = nil) or (Source = nil) then
    Exit;
  ResetVMCommand(Item);
  Item.Op := vmoBitShr;
  Item.Context := Context;
  Item.Obj1 := Destination;
  Item.Obj2 := Source;
  Result := AddCommand(Item);
end;

function TDSVMCommands.AddRule_CmpEqual(Context: TDSProgram; Left, Right: TDSBaseDataObject;
  Target: TDSLabel): Boolean;
var
  Item: TDSVMCommand;
begin
  Result := False;
  if (Context = nil) or (Left = nil) or (Right = nil) or (Target = nil) then
    Exit;
  ResetVMCommand(Item);
  Item.Op := vmoCmpEqual;
  Item.Kind := x64cstate_CondJump;
  Item.Context := Context;
  Item.First.Value := Target;
  Item.Obj1 := Left;
  Item.Obj2 := Right;
  Result := AddCommand(Item);
end;

function TDSVMCommands.AddRule_CmpNotEqual(Context: TDSProgram; Left, Right: TDSBaseDataObject;
  Target: TDSLabel): Boolean;
var
  Item: TDSVMCommand;
begin
  Result := False;
  if (Context = nil) or (Left = nil) or (Right = nil) or (Target = nil) then
    Exit;
  ResetVMCommand(Item);
  Item.Op := vmoCmpNotEqual;
  Item.Kind := x64cstate_CondJump;
  Item.Context := Context;
  Item.First.Value := Target;
  Item.Obj1 := Left;
  Item.Obj2 := Right;
  Result := AddCommand(Item);
end;

function TDSVMCommands.AddRule_CmpLess(Context: TDSProgram; Left, Right: TDSBaseDataObject;
  Target: TDSLabel): Boolean;
var
  Item: TDSVMCommand;
begin
  Result := False;
  if (Context = nil) or (Left = nil) or (Right = nil) or (Target = nil) then
    Exit;
  ResetVMCommand(Item);
  Item.Op := vmoCmpLess;
  Item.Kind := x64cstate_CondJump;
  Item.Context := Context;
  Item.First.Value := Target;
  Item.Obj1 := Left;
  Item.Obj2 := Right;
  Result := AddCommand(Item);
end;

function TDSVMCommands.AddRule_CmpLessEqual(Context: TDSProgram; Left, Right: TDSBaseDataObject;
  Target: TDSLabel): Boolean;
var
  Item: TDSVMCommand;
begin
  Result := False;
  if (Context = nil) or (Left = nil) or (Right = nil) or (Target = nil) then
    Exit;
  ResetVMCommand(Item);
  Item.Op := vmoCmpLessEqual;
  Item.Kind := x64cstate_CondJump;
  Item.Context := Context;
  Item.First.Value := Target;
  Item.Obj1 := Left;
  Item.Obj2 := Right;
  Result := AddCommand(Item);
end;

function TDSVMCommands.AddRule_CmpMore(Context: TDSProgram; Left, Right: TDSBaseDataObject;
  Target: TDSLabel): Boolean;
var
  Item: TDSVMCommand;
begin
  Result := False;
  if (Context = nil) or (Left = nil) or (Right = nil) or (Target = nil) then
    Exit;
  ResetVMCommand(Item);
  Item.Op := vmoCmpMore;
  Item.Kind := x64cstate_CondJump;
  Item.Context := Context;
  Item.First.Value := Target;
  Item.Obj1 := Left;
  Item.Obj2 := Right;
  Result := AddCommand(Item);
end;

function TDSVMCommands.AddRule_CmpMoreEqual(Context: TDSProgram; Left, Right: TDSBaseDataObject;
  Target: TDSLabel): Boolean;
var
  Item: TDSVMCommand;
begin
  Result := False;
  if (Context = nil) or (Left = nil) or (Right = nil) or (Target = nil) then
    Exit;
  ResetVMCommand(Item);
  Item.Op := vmoCmpMoreEqual;
  Item.Kind := x64cstate_CondJump;
  Item.Context := Context;
  Item.First.Value := Target;
  Item.Obj1 := Left;
  Item.Obj2 := Right;
  Result := AddCommand(Item);
end;

function TDSVMCommands.AddRule_Push(Context: TDSProgram; Symbol: TDSBaseDataObject;
  ArgumentType: TDSTypeBase; ByReference: Boolean): Boolean;
var
  Item: TDSVMCommand;
begin
  Result := False;
  if (Context = nil) or not IsData(Symbol) or (ArgumentType = nil) or
     not ArgumentType.IsAssignable(Symbol.ValueType) then
    Exit;
  if ByReference and (not IsVariable(Symbol) or (ArgumentType <> Symbol.ValueType)) then
    Exit;
  ResetVMCommand(Item);
  Item.Op := vmoPush;
  Item.Context := Context;
  Item.Obj1 := Symbol;
  Item.TypeRef := ArgumentType;
  Item.FlagBool := ByReference;
  Result := AddCommand(Item);
end;

function TDSVMCommands.AddRule_Call(Context: TDSProgram; Target: TDSFunction;
  Destination: TDSVariable): Boolean;
var
  Item: TDSVMCommand;
begin
  Result := False;
  if (Context = nil) or (Target = nil) then
    Exit;
  if (Target.ReturnType <> nil) and (Destination <> nil) and
     (Target.ReturnType <> Destination.ValueType) then
    Exit;
  ResetVMCommand(Item);
  Item.Op := vmoCall;
  Item.Context := Context;
  Item.Obj1 := Target;
  Item.Obj2 := Destination;
  Result := AddCommand(Item);
end;

function TDSVMCommands.AddRule_BeginPath(Context: TDSProgram; Symbol: TDSVariable): Boolean;
var
  Item: TDSVMCommand;
begin
  Result := False;
  if (Context = nil) or not (IsArrayData(Symbol) or IsClassData(Symbol)) then
    Exit;
  ResetVMCommand(Item);
  Item.Op := vmoBeginPath;
  Item.Context := Context;
  Item.Obj1 := Symbol;
  Result := AddCommand(Item);
end;

function TDSVMCommands.AddRule_ContinuePath(Context: TDSProgram; Symbol: TDSVariable): Boolean;
var
  Item: TDSVMCommand;
begin
  Result := False;
  if (Context = nil) or (Symbol = nil) then
    Exit;
  ResetVMCommand(Item);
  Item.Op := vmoContinuePath;
  Item.Context := Context;
  Item.Obj1 := Symbol;
  Result := AddCommand(Item);
end;

function TDSVMCommands.AddRule_ArrayOffset(Context: TDSProgram; Index: TDSBaseDataObject;
  ElementType: TDSTypeBase): Boolean;
var
  Item: TDSVMCommand;
begin
  Result := False;
  if not (IsData(Index) and IsType(ElementType)) then
    Exit;
  ResetVMCommand(Item);
  Item.Op := vmoArrayOffset;
  Item.Context := Context;
  Item.Obj1 := Index;
  Item.TypeRef := ElementType;
  Result := AddCommand(Item);
end;

function TDSVMCommands.AddRule_EndPath(Context: TDSProgram; Symbol: TDSVariable): Boolean;
var
  Item: TDSVMCommand;
begin
  Result := False;
  if (Context = nil) or (Symbol = nil) then
    Exit;
  ResetVMCommand(Item);
  Item.Op := vmoEndPath;
  Item.Context := Context;
  Item.Obj1 := Symbol;
  Result := AddCommand(Item);
end;

function TDSVMCommands.AddRule_BeginPtrAddr(Context: TDSProgram; Symbol: TDSBaseDataObject): Boolean;
var
  Item: TDSVMCommand;
begin
  Result := False;
  if not IsPointerData(Symbol) then
    Exit;
  ResetVMCommand(Item);
  Item.Op := vmoBeginPtrAddr;
  Item.Context := Context;
  Item.Obj1 := Symbol;
  Result := AddCommand(Item);
end;

function TDSVMCommands.AddRule_EndPtrAddr(Context: TDSProgram; Symbol: TDSVariable): Boolean;
var
  Item: TDSVMCommand;
begin
  Result := False;
  if (Context = nil) or (Symbol = nil) then
    Exit;
  ResetVMCommand(Item);
  Item.Op := vmoEndPtrAddr;
  Item.Context := Context;
  Item.Obj1 := Symbol;
  Result := AddCommand(Item);
end;

function TDSVMCommands.AddRule_Offset(Context: TDSProgram; Destination: TDSVariable;
  Source: TDSBaseObject): Boolean;
var
  Item: TDSVMCommand;
begin
  Result := False;
  if (Context = nil) or (Destination = nil) or (Source = nil) then
    Exit;
  ResetVMCommand(Item);
  Item.Op := vmoOffset;
  Item.Context := Context;
  Item.Obj1 := Destination;
  Item.Obj2 := Source;
  Result := AddCommand(Item);
end;

function TDSVMCommands.AddRule_RuntimeErrorOutOfRange(Context: TDSProgram;
  Line, Column, ArrayName, Index: TDSBaseDataObject): Boolean;
var
  Item: TDSVMCommand;
begin
  Result := False;
  if (Context = nil) or (Line = nil) or (Column = nil) or (ArrayName = nil) or (Index = nil) then
    Exit;
  ResetVMCommand(Item);
  Item.Op := vmoRuntimeErrorOutOfRange;
  Item.Context := Context;
  Item.Obj1 := Line;
  Item.Obj2 := Column;
  Item.Obj3 := ArrayName;
  Item.Obj4 := Index;
  Result := AddCommand(Item);
end;

{ TDSVMLinkerProg }

constructor TDSVMLinkerProg.Create(ASymbol: TDSTypeCompileBase; ALinker: TDSVMLinker;
  APrevious: TDSVMLinkerProg);
begin
  inherited Create;
  ProgramSymbol := ASymbol;
  Linker := ALinker;
  Previous := APrevious;
end;

destructor TDSVMLinkerProg.Destroy;
begin
  inherited Destroy;
end;

{ TDSVMLinker }

constructor TDSVMLinker.Create;
begin
  inherited Create;
  Programs := TDSList.Create;
  CurrentProgram := nil;
  MainSymbol := nil;
end;

destructor TDSVMLinker.Destroy;
begin
  Clean;
  Programs.Free;
  inherited Destroy;
end;

procedure TDSVMLinker.Clean;
begin
  MainSymbol := nil;
  CurrentProgram := nil;
  Programs.Clean;
end;

function TDSVMLinker.BeginProgram(Symbol: TDSTypeCompileBase): TDSVMLinkerProg;
var
  Item: TDSVMLinkerProg;
begin
  Item := nil;
  if GetLinkerProgByHandle(Symbol) = nil then
  begin
    Item := TDSVMLinkerProg.Create(Symbol, Self, CurrentProgram);
    if Item <> nil then
    begin
      Programs.Add(Item);
      CurrentProgram := Item;
      if MainSymbol = nil then
        MainSymbol := CurrentProgram.ProgramSymbol;
    end;
  end;
  Result := Item;
end;

function TDSVMLinker.EndProgram(Symbol: TDSTypeCompileBase): TDSVMLinkerProg;
var
  Item: TDSVMLinkerProg;
begin
  Result := nil;
  Item := GetLinkerProgByHandle(Symbol);
  if Item <> nil then
  begin
    CurrentProgram := Item.Previous;
    Result := CurrentProgram;
  end;
end;

function TDSVMLinker.GetLinkerProgByHandle(Symbol: TDSBaseObject): TDSVMLinkerProg;
var
  Index: Integer;
begin
  for Index := GetLinkerProgsCount - 1 downto 0 do
  begin
    Result := GetLinkerProgByIndex(Index);
    if Result.ProgramSymbol = Symbol then
      Exit;
  end;
  Result := nil;
end;

function TDSVMLinker.GetLinkerProgByIndex(Index: Integer): TDSVMLinkerProg;
begin
  Result := TDSVMLinkerProg(Programs.Get(Index));
end;

function TDSVMLinker.GetLinkerProgsCount: Integer;
begin
  Result := Programs.Count;
end;

type
  TVMPtrMapSlot = record
    Key: Pointer;
    Val: Integer;
  end;

  TVMPtrMap = record
    Slots: array of TVMPtrMapSlot;
    Mask: PtrUInt;
    Count: Integer;
  end;

  TVMLocalBinding = record
    Sym: TDSVariable;
    Slot: SmallInt;
    IsAgg: Boolean;
    AggOffset: Integer;
    RefCount: Integer;
  end;

  TVMProgramLayout = record
    ProgIR: TDSVMLinkerProg;
    Prog: TDSProgram;
    FuncId: Integer;
    ParamCount: Integer;
    LocalCount: Integer;
    AggBytes: Integer;
    FrameBufSlot: SmallInt;
    HasScalarReturn: Boolean;
    HasHiddenReturn: Boolean;
    ResultInArgs: Boolean;
    Locals: array of TVMLocalBinding;
    LocalMapCount: Integer;
    LocalHash: TVMPtrMap;
  end;

  TVMLabelMapItem = record
    Sym: TDSLabel;
    LabelId: Integer;
    Marked: Boolean;
  end;

function VMPtrHash(P: Pointer): PtrUInt; inline;
var
  V: PtrUInt;
begin
  V := PtrUInt(P);
  Result := (V shr 4) xor (V shr 13) xor (V shr 22);
end;

procedure VMPtrMapInit(var M: TVMPtrMap; InitialCap: Integer = 32);
var
  Cap: Integer;
begin
  Cap := 16;
  while Cap < InitialCap do
    Cap := Cap * 2;
  SetLength(M.Slots, Cap);
  FillChar(M.Slots[0], Cap * SizeOf(TVMPtrMapSlot), 0);
  M.Mask := PtrUInt(Cap - 1);
  M.Count := 0;
end;

procedure VMPtrMapGrow(var M: TVMPtrMap);
var
  OldSlots: array of TVMPtrMapSlot;
  NewCap, I: Integer;
  Slot: PtrUInt;
begin
  OldSlots := M.Slots;
  NewCap := Length(OldSlots) * 2;
  if NewCap < 32 then
    NewCap := 32;
  M.Slots := nil;
  SetLength(M.Slots, NewCap);
  FillChar(M.Slots[0], NewCap * SizeOf(TVMPtrMapSlot), 0);
  M.Mask := PtrUInt(NewCap - 1);
  M.Count := 0;
  for I := 0 to Length(OldSlots) - 1 do
  begin
    if OldSlots[I].Key <> nil then
    begin
      Slot := VMPtrHash(OldSlots[I].Key) and M.Mask;
      while M.Slots[Slot].Key <> nil do
        Slot := (Slot + 1) and M.Mask;
      M.Slots[Slot] := OldSlots[I];
      Inc(M.Count);
    end;
  end;
end;

function VMPtrMapFind(const M: TVMPtrMap; Key: Pointer): Integer; inline;
var
  Slot: PtrUInt;
  K: Pointer;
begin
  Result := -1;
  if (Key = nil) or (Length(M.Slots) = 0) then
    Exit;
  Slot := VMPtrHash(Key) and M.Mask;
  while True do
  begin
    K := M.Slots[Slot].Key;
    if K = nil then
      Exit;
    if K = Key then
    begin
      Result := M.Slots[Slot].Val;
      Exit;
    end;
    Slot := (Slot + 1) and M.Mask;
  end;
end;

procedure VMPtrMapPut(var M: TVMPtrMap; Key: Pointer; Val: Integer);
var
  Slot: PtrUInt;
  K: Pointer;
begin
  if Key = nil then
    Exit;
  if (Length(M.Slots) = 0) or ((M.Count + 1) * 10 >= Length(M.Slots) * 6) then
    VMPtrMapGrow(M);
  Slot := VMPtrHash(Key) and M.Mask;
  while True do
  begin
    K := M.Slots[Slot].Key;
    if K = nil then
    begin
      M.Slots[Slot].Key := Key;
      M.Slots[Slot].Val := Val;
      Inc(M.Count);
      Exit;
    end;
    if K = Key then
    begin
      M.Slots[Slot].Val := Val;
      Exit;
    end;
    Slot := (Slot + 1) and M.Mask;
  end;
end;

function VMIsResultInProgramArgs(Prog: TDSProgram): Boolean;
var
  K: Integer;
begin
  Result := False;
  if (Prog = nil) or (Prog.ResultVariable = nil) then
    Exit;
  for K := 0 to Prog.GetArgsCount - 1 do
    if Prog.GetArgByIndex(K) = Prog.ResultVariable then
    begin
      Result := True;
      Exit;
    end;
end;

function VMTypeToIndKind(AType: TDSTypeBase): TXScriptIndKind;
begin
  if AType = nil then
  begin
    Result := indInt64;
    Exit;
  end;
  case AType.TypeKind of
    dstcPointer: Result := indPointer;
    dstcBoolean: Result := indBoolean;
    dstcFloat:   Result := indFloat;
    dstcString:  Result := indAnsiString;
    dstcInteger:
      case AType.GetSize of
        1: Result := indInt8;
        2: if AType.Signed then Result := indInt16 else Result := indUInt16;
        4: if AType.Signed then Result := indInt32 else Result := indUInt32;
      else
        Result := indInt64;
      end;
  else
    Result := indInt64;
  end;
end;

function VMParamKindFromArg(Arg: TDSVariable): TXScriptHostParamKind;
begin
  if (Arg = nil) or (Arg.ValueType = nil) then
  begin
    Result := hpkInt64;
    Exit;
  end;
  if dsoReference in Arg.Flags then
  begin
    case Arg.ValueType.TypeKind of
      dstcInteger:
        case Arg.ValueType.GetSize of
          1: Result := hpkVarUInt8;
          2: if Arg.ValueType.Signed then Result := hpkVarInt16 else Result := hpkVarUInt16;
          4: if Arg.ValueType.Signed then Result := hpkVarInt32 else Result := hpkVarUInt32;
        else
          Result := hpkVarInt64;
        end;
      dstcBoolean: Result := hpkVarBoolean;
      dstcFloat:   Result := hpkVarSingle;
      dstcPointer: Result := hpkVarPointer;
      dstcString:  Result := hpkVarAnsiString;
    else
      Result := hpkVarPointer;
    end;
  end
  else
  begin
    case Arg.ValueType.TypeKind of
      dstcInteger:
        if Arg.ValueType.Signed then Result := hpkInt32 else Result := hpkUInt32;
      dstcBoolean: Result := hpkBoolean;
      dstcFloat:   Result := hpkSingle;
      dstcPointer: Result := hpkPointer;
      dstcString:  Result := hpkAnsiString;
    else
      Result := hpkPointer;
    end;
  end;
end;

function VMReturnKindFromType(RetType: TDSTypeBase): TFFIReturnKind;
begin
  if RetType = nil then
  begin
    Result := frkVoid;
    Exit;
  end;
  case RetType.TypeKind of
    dstcInteger:
      case RetType.GetSize of
        1: Result := frkUInt8;
        2: if RetType.Signed then Result := frkInt16 else Result := frkUInt16;
        4: if RetType.Signed then Result := frkInt32 else Result := frkUInt32;
      else
        Result := frkInt64;
      end;
    dstcBoolean: Result := frkBoolean;
    dstcFloat:   Result := frkSingle;
    dstcPointer: Result := frkPtrInt;
    dstcString:  Result := frkAnsiString;
  else
    Result := frkPtrInt;
  end;
end;

function VMIsHiddenReturnType(RetType: TDSTypeBase): Boolean;
begin
  Result := (RetType <> nil) and
    (IsClassType(RetType) or IsStringType(RetType) or IsArrayType(RetType));
end;

function VMFindOwningProgram(Sym: TDSBaseObject): TDSProgram;
var
  Cur: TDSBaseObject;
begin
  Result := nil;
  Cur := Sym;
  while Cur <> nil do
  begin
    if Cur is TDSProgram then
    begin
      Result := TDSProgram(Cur);
      Exit;
    end;
    Cur := Cur.Parent;
  end;
end;

function TDSVMLinker.DoLink: Boolean;
var
  Layouts: array of TVMProgramLayout;
  LayoutCount: Integer;
  LayoutHash: TVMPtrMap;
  Builder: TXScriptBytecodeBuilder;
  Module: TXScriptModule;
  HostHash: TVMPtrMap;
  ZeroMemHostId: Integer;
  RangeErrHostId: Integer;
  DiagWarnHostId: Integer;
  I, J: Integer;
  ProgIR: TDSVMLinkerProg;
  ModuleName: AnsiString;
  Entry: PXScriptEntryPoint;
  OwnedMod: TXScriptModule;

  function FindLayoutByProg(Prog: TDSProgram): Integer;
  begin
    Result := VMPtrMapFind(LayoutHash, Prog);
  end;

  function FindLocalInLayout(LIdx: Integer; Sym: TDSVariable): Integer;
  begin
    if (LIdx < 0) or (LIdx >= LayoutCount) or (Sym = nil) then
      Result := -1
    else
      Result := VMPtrMapFind(Layouts[LIdx].LocalHash, Sym);
  end;

  function AddLocalToLayout(LIdx: Integer; Sym: TDSVariable; ForceParamSlot: Boolean): Integer;
  var
    NewCap, AlignedSize: Integer;
    IsAgg: Boolean;
  begin
    Result := FindLocalInLayout(LIdx, Sym);
    if Result >= 0 then
      Exit;
    if Layouts[LIdx].LocalMapCount >= Length(Layouts[LIdx].Locals) then
    begin
      NewCap := Length(Layouts[LIdx].Locals) * 2;
      if NewCap < 16 then
        NewCap := 16;
      SetLength(Layouts[LIdx].Locals, NewCap);
    end;
    Result := Layouts[LIdx].LocalMapCount;
    Inc(Layouts[LIdx].LocalMapCount);
    Layouts[LIdx].Locals[Result].Sym := Sym;
    Layouts[LIdx].Locals[Result].RefCount := 0;

    IsAgg := (not ForceParamSlot) and (Sym.ValueType <> nil) and
      (IsClassType(Sym.ValueType) or IsArrayType(Sym.ValueType)) and
      (not (dsoReference in Sym.Flags)) and (Sym.Indirection = 0);

    if IsAgg then
    begin
      AlignedSize := Sym.ValueType.GetSize;
      if AlignedSize < 8 then
        AlignedSize := 8;
      AlignedSize := (AlignedSize + 7) and not 7;
      Layouts[LIdx].Locals[Result].IsAgg := True;
      Layouts[LIdx].Locals[Result].Slot := -1;
      Layouts[LIdx].Locals[Result].AggOffset := Layouts[LIdx].AggBytes;
      Inc(Layouts[LIdx].AggBytes, AlignedSize);
    end
    else
    begin
      Layouts[LIdx].Locals[Result].IsAgg := False;
      Layouts[LIdx].Locals[Result].Slot := SmallInt(Layouts[LIdx].LocalCount);
      Layouts[LIdx].Locals[Result].AggOffset := 0;
      Inc(Layouts[LIdx].LocalCount);
    end;

    VMPtrMapPut(Layouts[LIdx].LocalHash, Sym, Result);
  end;

  procedure CollectBlockVars(LIdx: Integer; Block: TDSProgramBlock);
  var
    K: Integer;
    V: TDSVariable;
  begin
    if Block = nil then
      Exit;
    for K := 0 to Block.GetVariablesCount - 1 do
    begin
      V := Block.GetVariableByIndex(K);
      if (V <> nil) and not (dsoGlobal in V.Flags) then
        AddLocalToLayout(LIdx, V, False);
    end;
    for K := 0 to Block.GetBlocksCount - 1 do
      CollectBlockVars(LIdx, Block.GetBlockByIndex(K));
  end;

  procedure CollectReferencedLocal(LIdx: Integer; Obj: TDSBaseObject);
  var
    V: TDSVariable;
    BIdx: Integer;
  begin
    if (Obj = nil) or not (Obj is TDSVariable) then
      Exit;
    V := TDSVariable(Obj);
    if dsoGlobal in V.Flags then
      Exit;
    if VMFindOwningProgram(V) = Layouts[LIdx].Prog then
    begin
      BIdx := AddLocalToLayout(LIdx, V, False);
      if BIdx >= 0 then
        Inc(Layouts[LIdx].Locals[BIdx].RefCount);
    end;
  end;

  procedure BuildProgramLayout(LIdx: Integer);
  var
    Prog: TDSProgram;
    K: Integer;
    V: TDSVariable;
    Cmd: TDSVMCommand;
  begin
    Prog := Layouts[LIdx].Prog;
    Layouts[LIdx].FuncId := LIdx;
    Layouts[LIdx].LocalCount := 0;
    Layouts[LIdx].AggBytes := 0;
    Layouts[LIdx].FrameBufSlot := -1;
    Layouts[LIdx].LocalMapCount := 0;
    VMPtrMapInit(Layouts[LIdx].LocalHash, 32);
    Layouts[LIdx].HasHiddenReturn := VMIsHiddenReturnType(Prog.ReturnType);
    Layouts[LIdx].HasScalarReturn := (Prog.ReturnType <> nil) and not Layouts[LIdx].HasHiddenReturn;

    { 1. Declared parameters occupy slots 0..ArgsCount-1 }
    for K := 0 to Prog.GetArgsCount - 1 do
    begin
      V := Prog.GetArgByIndex(K);
      if V <> nil then
        AddLocalToLayout(LIdx, V, True);
    end;
    Layouts[LIdx].ParamCount := Layouts[LIdx].LocalCount;

    { 2. Check hidden result variable (string / class / array return) }
    Layouts[LIdx].ResultInArgs := (Prog.ResultVariable <> nil) and
      (FindLocalInLayout(LIdx, Prog.ResultVariable) >= 0);
    if Layouts[LIdx].HasHiddenReturn and (Prog.ResultVariable <> nil) and
       not Layouts[LIdx].ResultInArgs then
    begin
      AddLocalToLayout(LIdx, Prog.ResultVariable, True);
      Layouts[LIdx].ParamCount := Layouts[LIdx].LocalCount;
    end;

    { 3. Program-level locals, MainBlock & nested blocks }
    for K := 0 to Prog.GetVariablesCount - 1 do
    begin
      V := Prog.GetVariableByIndex(K);
      if (V <> nil) and not (dsoGlobal in V.Flags) then
        AddLocalToLayout(LIdx, V, False);
    end;
    CollectBlockVars(LIdx, Prog.MainBlock);
    if (Prog.ResultVariable <> nil) and not (dsoGlobal in Prog.ResultVariable.Flags) then
      AddLocalToLayout(LIdx, Prog.ResultVariable, False);

    { 4. Any temporary variables referenced directly in IR commands + RefCount tracking }
    for K := 0 to Layouts[LIdx].ProgIR.Count - 1 do
    begin
      Cmd := Layouts[LIdx].ProgIR.Items[K];
      CollectReferencedLocal(LIdx, Cmd.Obj1);
      CollectReferencedLocal(LIdx, Cmd.Obj2);
      CollectReferencedLocal(LIdx, Cmd.Obj3);
      CollectReferencedLocal(LIdx, Cmd.Obj4);
    end;

    { 5. Reserve 1 hidden slot for bump-pointer aggregate frame buffer if needed }
    if Layouts[LIdx].AggBytes > 0 then
    begin
      Layouts[LIdx].FrameBufSlot := SmallInt(Layouts[LIdx].LocalCount);
      Inc(Layouts[LIdx].LocalCount);
    end;
  end;

  function GetOrRegisterHostFunc(Target: TDSFunction): Integer;
  var
    K, ArgCnt: Integer;
    ParamKinds: array of TXScriptHostParamKind;
  begin
    Result := -1;
    if (Target = nil) or (Target.Address = nil) then
      Exit;
    Result := VMPtrMapFind(HostHash, Target);
    if Result >= 0 then
      Exit;

    ArgCnt := Target.GetArgsCount;
    if ArgCnt > cScriptFFIMaxArgs then
    begin
      LogScriptVMDiagnostic(
        'Host function "' + Target.Name + '" has ' + IntToStr(ArgCnt) +
        ' args (> max ' + IntToStr(cScriptFFIMaxArgs) + ')'
      );
      Exit;
    end;

    SetLength(ParamKinds, ArgCnt);
    for K := 0 to ArgCnt - 1 do
      ParamKinds[K] := VMParamKindFromArg(Target.GetArgByIndex(K));

    Result := Builder.RegisterHostFunc(
      Target.Name,
      Target.Address,
      ParamKinds,
      VMReturnKindFromType(Target.ReturnType),
      False
    );

    VMPtrMapPut(HostHash, Target, Result);
  end;

  function ResolveLocalBinding(CurLIdx: Integer; V: TDSVariable;
    out OwnerLIdx: Integer; out BindingIdx: Integer; out DepthDiff: Byte): Boolean;
  var
    OwnerProg: TDSProgram;
    Diff: Integer;
  begin
    Result := False;
    OwnerLIdx := -1;
    BindingIdx := -1;
    DepthDiff := 0;
    if V = nil then
      Exit;
    BindingIdx := FindLocalInLayout(CurLIdx, V);
    if BindingIdx >= 0 then
    begin
      OwnerLIdx := CurLIdx;
      DepthDiff := 0;
      Result := True;
      Exit;
    end;
    OwnerProg := VMFindOwningProgram(V);
    OwnerLIdx := FindLayoutByProg(OwnerProg);
    if OwnerLIdx < 0 then
      Exit;
    BindingIdx := FindLocalInLayout(OwnerLIdx, V);
    if BindingIdx < 0 then
      Exit;
    Diff := Layouts[CurLIdx].Prog.GetLevel - OwnerProg.GetLevel;
    if Diff < 0 then
      Diff := 0;
    if Diff > 127 then
      Diff := 127;
    DepthDiff := Byte(Diff);
    Result := True;
  end;

  procedure EmitDiagMsg(const Msg: AnsiString);
  begin
    Builder.EmitPushStr(Msg);
    Builder.EmitCallHost(DiagWarnHostId);
  end;

  procedure EmitLoadAddress(CurLIdx: Integer; Sym: TDSBaseDataObject);
  var
    V: TDSVariable;
    OwnerLIdx, BIdx, K: Integer;
    DepthDiff: Byte;
    Bind: TVMLocalBinding;
  begin
    if (Sym = nil) or not (Sym is TDSVariable) then
    begin
      Builder.EmitPushPtr(nil);
      Exit;
    end;
    V := TDSVariable(Sym);
    if dsoGlobal in V.Flags then
    begin
      Builder.EmitPushPtr(V.Address);
      for K := 1 to V.Indirection do
        Builder.EmitLoadInd(indPointer);
      Exit;
    end;
    if not ResolveLocalBinding(CurLIdx, V, OwnerLIdx, BIdx, DepthDiff) then
    begin
      LogScriptVMDiagnostic(
        'EmitLoadAddress: unresolved local "' + V.Name + '" in "' +
        Layouts[CurLIdx].Prog.Name + '"'
      );
      Builder.EmitPushPtr(nil);
      Exit;
    end;
    Bind := Layouts[OwnerLIdx].Locals[BIdx];
    if dsoReference in V.Flags then
    begin
      { TDSVariable.CreateInitialize adds +1 to Indirection for dsoReference.
        EmitLoadLocal(Bind.Slot) already dereferences the slot (level 1),
        so only (V.Indirection - 1) additional pointer dereferences are needed. }
      Builder.EmitLoadLocal(Bind.Slot, DepthDiff);
      for K := 2 to V.Indirection do
        Builder.EmitLoadInd(indPointer);
    end
    else if (dsoArgument in V.Flags) and (V.ValueType <> nil) and
            (IsClassType(V.ValueType) or IsArrayType(V.ValueType)) then
    begin
      { By-value class/array parameters receive a pointer in their parameter slot }
      Builder.EmitLoadLocal(Bind.Slot, DepthDiff);
      for K := 1 to V.Indirection do
        Builder.EmitLoadInd(indPointer);
    end
    else if Bind.IsAgg then
    begin
      Builder.EmitLoadLocal(Layouts[OwnerLIdx].FrameBufSlot, DepthDiff);
      if Bind.AggOffset <> 0 then
      begin
        Builder.EmitPushInt64(Bind.AggOffset);
        Builder.EmitAddPtrOffset;
      end;
      for K := 1 to V.Indirection do
        Builder.EmitLoadInd(indPointer);
    end
    else
    begin
      Builder.EmitLoadLocalAddr(
        Bind.Slot,
        IsStringType(V.ValueType) and (V.Indirection = 0),
        DepthDiff
      );
      for K := 1 to V.Indirection do
        Builder.EmitLoadInd(indPointer);
    end;
  end;

  procedure EmitLoadValue(CurLIdx: Integer; Sym: TDSBaseDataObject);
  var
    C: TDSConstant;
    V: TDSVariable;
    OwnerLIdx, BIdx: Integer;
    DepthDiff: Byte;
    Bind: TVMLocalBinding;
  begin
    if Sym = nil then
    begin
      Builder.EmitPushInt32(0);
      Exit;
    end;
    if IsConst(Sym) then
    begin
      C := TDSConstant(Sym);
      if C.ValueType = nil then
        Builder.EmitPushInt64(Int64(C.GetAsImmidiate))
      else
        case C.ValueType.TypeKind of
          dstcFloat:   Builder.EmitPushFloat(C.FloatValue);
          dstcBoolean: Builder.EmitPushInt32(Ord(C.BooleanValue));
          dstcString:  Builder.EmitPushStr(C.TextValue);
          dstcPointer: Builder.EmitPushPtr(Pointer(C.GetAsImmidiate));
          dstcInteger:
            if C.ValueType.Signed then
              Builder.EmitPushInt32(C.IntegerValue)
            else
              Builder.EmitPushInt64(Int64(LongWord(C.IntegerValue)));
        else
          Builder.EmitPushInt64(Int64(C.GetAsImmidiate));
        end;
      Exit;
    end;

    if not (Sym is TDSVariable) then
    begin
      Builder.EmitPushInt32(0);
      Exit;
    end;

    V := TDSVariable(Sym);
    if dsoGlobal in V.Flags then
    begin
      if V.Indirection = 0 then
        Builder.EmitLoadGlobalPtr(V.Address, VMTypeToIndKind(V.ValueType))
      else
      begin
        EmitLoadAddress(CurLIdx, V);
        Builder.EmitLoadInd(VMTypeToIndKind(V.ValueType));
      end;
      Exit;
    end;

    if not ResolveLocalBinding(CurLIdx, V, OwnerLIdx, BIdx, DepthDiff) then
    begin
      LogScriptVMDiagnostic(
        'EmitLoadValue: unresolved local "' + V.Name + '" in "' +
        Layouts[CurLIdx].Prog.Name + '"'
      );
      Builder.EmitPushInt32(0);
      Exit;
    end;
    Bind := Layouts[OwnerLIdx].Locals[BIdx];
    if (dsoReference in V.Flags) or (V.Indirection > 0) or Bind.IsAgg then
    begin
      EmitLoadAddress(CurLIdx, V);
      Builder.EmitLoadInd(VMTypeToIndKind(V.ValueType));
    end
    else
      Builder.EmitLoadLocal(Bind.Slot, DepthDiff);
  end;

  procedure EmitStoreValue(CurLIdx: Integer; Dest: TDSVariable);
  var
    OwnerLIdx, BIdx: Integer;
    DepthDiff: Byte;
    Bind: TVMLocalBinding;
  begin
    if Dest = nil then
    begin
      Builder.EmitPop;
      Exit;
    end;
    if dsoGlobal in Dest.Flags then
    begin
      if Dest.Indirection = 0 then
        Builder.EmitStoreGlobalPtr(Dest.Address, VMTypeToIndKind(Dest.ValueType))
      else
      begin
        EmitLoadAddress(CurLIdx, Dest);
        Builder.EmitSwap;
        Builder.EmitStoreInd(VMTypeToIndKind(Dest.ValueType));
      end;
      Exit;
    end;

    if not ResolveLocalBinding(CurLIdx, Dest, OwnerLIdx, BIdx, DepthDiff) then
    begin
      LogScriptVMDiagnostic(
        'EmitStoreValue: unresolved local "' + Dest.Name + '" in "' +
        Layouts[CurLIdx].Prog.Name + '"'
      );
      Builder.EmitPop;
      Exit;
    end;
    Bind := Layouts[OwnerLIdx].Locals[BIdx];
    if (dsoReference in Dest.Flags) or (Dest.Indirection > 0) or Bind.IsAgg then
    begin
      EmitLoadAddress(CurLIdx, Dest);
      Builder.EmitSwap;
      Builder.EmitStoreInd(VMTypeToIndKind(Dest.ValueType));
    end
    else
      Builder.EmitStoreLocal(Bind.Slot, DepthDiff);
  end;

  procedure EmitStoreRawSlot(CurLIdx: Integer; Dest: TDSVariable);
  var
    OwnerLIdx, BIdx: Integer;
    DepthDiff: Byte;
    Bind: TVMLocalBinding;
  begin
    if (Dest = nil) or not ResolveLocalBinding(CurLIdx, Dest, OwnerLIdx, BIdx, DepthDiff) then
    begin
      Builder.EmitPop;
      Exit;
    end;
    Bind := Layouts[OwnerLIdx].Locals[BIdx];
    if Bind.Slot >= 0 then
      Builder.EmitStoreLocal(Bind.Slot, DepthDiff)
    else
      Builder.EmitPop;
  end;

  procedure EmitLoadRawSlot(CurLIdx: Integer; Dest: TDSVariable);
  var
    OwnerLIdx, BIdx: Integer;
    DepthDiff: Byte;
    Bind: TVMLocalBinding;
  begin
    if (Dest = nil) or not ResolveLocalBinding(CurLIdx, Dest, OwnerLIdx, BIdx, DepthDiff) then
    begin
      Builder.EmitPushPtr(nil);
      Exit;
    end;
    Bind := Layouts[OwnerLIdx].Locals[BIdx];
    if Bind.Slot >= 0 then
      Builder.EmitLoadLocal(Bind.Slot, DepthDiff)
    else
      Builder.EmitPushPtr(nil);
  end;

  procedure EmitNarrowForType(AType: TDSTypeBase);
  begin
    if AType = nil then
      Exit;
    case AType.TypeKind of
      dstcInteger:
        if AType.GetSize <= 4 then
          Builder.EmitCastInt(VMTypeToIndKind(AType));
      dstcBoolean:
        Builder.EmitCastInt(indBoolean);
    else
      ;
    end;
  end;

  procedure EmitUnsignedMaskForType(AType: TDSTypeBase);
  begin
    if (AType = nil) or (AType.TypeKind <> dstcInteger) then
      Exit;
    case AType.GetSize of
      1: Builder.EmitCastInt(indInt8);
      2: Builder.EmitCastInt(indUInt16);
      4: Builder.EmitCastInt(indUInt32);
    else
      ;
    end;
  end;

  procedure LowerProgram(LIdx: Integer);
  var
    Prog: TDSProgram;
    IR: TDSVMLinkerProg;
    LabelMap: array of TVMLabelMapItem;
    LabelMapCount: Integer;
    LabelHash: TVMPtrMap;
    CmdIdx, CalleeLIdx, HostId, K, TotalArgs: Integer;
    Cmd, Cmd1, Cmd2: TDSVMCommand;
    DestVar, FinalDest, VarX: TDSVariable;
    SrcData, LeftData, RightData: TDSBaseDataObject;
    TargetFn: TDSFunction;
    TargetLbl: TDSLabel;
    LblId: Integer;
    CmpOp, StrCmpOp: TXScriptCmpOp;
    UseFloat, UseUnsigned, HasScalarRet, HandledStrOp, Fused: Boolean;
    DisplayDiff: Byte;
    LevelDelta: Integer;
    OwnerLIdx, BIdx, TmpBIdx: Integer;
    DepthDiff: Byte;
    LastWasExit: Boolean;
    LastMarkedLabelPC: Integer;
    Delta32: Int32;
    FnAddr: Pointer;

    function GetOrAllocLabel(Sym: TDSLabel): Integer;
    var
      M, NewCap: Integer;
    begin
      M := VMPtrMapFind(LabelHash, Sym);
      if M >= 0 then
      begin
        Result := LabelMap[M].LabelId;
        Exit;
      end;
      if LabelMapCount >= Length(LabelMap) then
      begin
        NewCap := Length(LabelMap) * 2;
        if NewCap < 16 then
          NewCap := 16;
        SetLength(LabelMap, NewCap);
      end;
      Result := Builder.AllocLabel;
      LabelMap[LabelMapCount].Sym := Sym;
      LabelMap[LabelMapCount].LabelId := Result;
      LabelMap[LabelMapCount].Marked := False;
      VMPtrMapPut(LabelHash, Sym, LabelMapCount);
      Inc(LabelMapCount);
    end;

    procedure MarkLabelSym(Sym: TDSLabel);
    var
      M: Integer;
      Id: Integer;
    begin
      Id := GetOrAllocLabel(Sym);
      Builder.MarkLabel(Id);
      LastMarkedLabelPC := Builder.CurrentPC;
      M := VMPtrMapFind(LabelHash, Sym);
      if M >= 0 then
        LabelMap[M].Marked := True;
    end;

    procedure EmitExitSequence;
    begin
      { Note: opRet automatically reclaims the bump-pointer aggregate scratch mark! }
      if Layouts[LIdx].HasScalarReturn and (Prog.ResultVariable <> nil) then
      begin
        EmitLoadValue(LIdx, Prog.ResultVariable);
        Builder.EmitRet(True);
      end
      else
        Builder.EmitRet(False);
    end;

    function IsDirectLocalInt32(V: TDSVariable; out SlotOut: SmallInt): Boolean;
    var
      OL, BI: Integer;
      DD: Byte;
    begin
      Result := False;
      SlotOut := -1;
      if (V = nil) or (dsoGlobal in V.Flags) or (dsoReference in V.Flags) or
         (V.Indirection <> 0) or (V.ValueType = nil) or
         (V.ValueType.TypeKind <> dstcInteger) or
         (V.ValueType.GetSize <> 4) or (not V.ValueType.Signed) then
        Exit;
      if ResolveLocalBinding(LIdx, V, OL, BI, DD) and (DD = 0) and
         (not Layouts[OL].Locals[BI].IsAgg) then
      begin
        SlotOut := Layouts[OL].Locals[BI].Slot;
        Result := (SlotOut >= 0);
      end;
    end;

    function IsDeadScalarTmp(V: TDSVariable; ExpectedRefs: Integer): Boolean;
    var
      BI: Integer;
    begin
      Result := False;
      if (V = nil) or not (dsoTemporary in V.Flags) or
         (dsoGlobal in V.Flags) or (dsoReference in V.Flags) or
         (V.Indirection <> 0) or (V.ValueType = nil) or
         IsPointerType(V.ValueType) or IsStringType(V.ValueType) or
         IsClassType(V.ValueType) or IsArrayType(V.ValueType) then
        Exit;
      BI := FindLocalInLayout(LIdx, V);
      Result := (BI >= 0) and (not Layouts[LIdx].Locals[BI].IsAgg) and
        (Layouts[LIdx].Locals[BI].RefCount = ExpectedRefs);
    end;

    procedure EmitFusedAluOp(Op: TDSVMOp; LeftObj, RightObj: TDSBaseDataObject;
      MidType: TDSTypeBase; TargetVar: TDSVariable);
    var
      AluFloat: Boolean;
    begin
      AluFloat := (Op in [vmoMathAdd, vmoMathSub, vmoMathMul, vmoMathDiv]) and
        (IsFloatType(MidType) or IsFloatType(LeftObj.ValueType) or IsFloatType(RightObj.ValueType));
      EmitLoadValue(LIdx, LeftObj);
      if AluFloat then
      begin
        if not IsFloatType(LeftObj.ValueType) then
          Builder.EmitIntToFloat;
        EmitLoadValue(LIdx, RightObj);
        if not IsFloatType(RightObj.ValueType) then
          Builder.EmitIntToFloat;
        case Op of
          vmoMathAdd: Builder.EmitAddF;
          vmoMathSub: Builder.EmitSubF;
          vmoMathMul: Builder.EmitMulF;
          vmoMathDiv: Builder.EmitDivF;
        else
          ;
        end;
        if not IsFloatType(TargetVar.ValueType) then
        begin
          Builder.EmitFloatToInt;
          EmitNarrowForType(TargetVar.ValueType);
        end;
      end
      else
      begin
        if Op = vmoBitShr then
          EmitUnsignedMaskForType(MidType);
        EmitLoadValue(LIdx, RightObj);
        case Op of
          vmoMathAdd: Builder.EmitAddI;
          vmoMathSub: Builder.EmitSubI;
          vmoMathMul: Builder.EmitMulI;
          vmoMathDiv: Builder.EmitDivI;
          vmoMathMod: Builder.EmitModI;
          vmoBitAnd:  Builder.EmitAnd;
          vmoBitOr:   Builder.EmitOr;
          vmoBitXor:  Builder.EmitXor;
          vmoBitShl:  Builder.EmitShl;
          vmoBitShr:  Builder.EmitShr(False);
        else
          ;
        end;
        if IsFloatType(TargetVar.ValueType) then
        begin
          EmitNarrowForType(MidType);
          Builder.EmitIntToFloat;
        end
        else if IsIntegerType(TargetVar.ValueType) or IsBooleanType(TargetVar.ValueType) then
          EmitNarrowForType(TargetVar.ValueType);
      end;
      EmitStoreValue(LIdx, TargetVar);
    end;

  var
    IncSlot: SmallInt;
  begin
    Prog := Layouts[LIdx].Prog;
    IR := Layouts[LIdx].ProgIR;
    LabelMap := nil;
    LabelMapCount := 0;
    VMPtrMapInit(LabelHash, 32);
    LastWasExit := False;
    LastMarkedLabelPC := -1;

    Builder.BeginFunction(
      Prog.Name,
      Layouts[LIdx].ParamCount,
      Layouts[LIdx].LocalCount,
      Layouts[LIdx].HasScalarReturn,
      Prog.GetLevel
    );

    { Allocate zeroed bump-pointer aggregate frame buffer on entry (1 native opcode, zero FFI!) }
    if Layouts[LIdx].AggBytes > 0 then
      Builder.EmitAllocFrame(Layouts[LIdx].FrameBufSlot, Layouts[LIdx].AggBytes);

    CmdIdx := 0;
    while CmdIdx < IR.Count do
    begin
      Cmd := IR.Items[CmdIdx];
      LastWasExit := False;
      Builder.SetSourceLine(Cmd.Line);

      case Cmd.Op of
        vmoNone, vmoBlockBegin, vmoBlockEnd, vmoNewVariable, vmoEnter, vmoBreakpoint:
          ;

        vmoExit:
          begin
            EmitExitSequence;
            LastWasExit := True;
          end;

        vmoSetLabel:
          begin
            TargetLbl := TDSLabel(Cmd.First.Value);
            if TargetLbl <> nil then
              MarkLabelSym(TargetLbl);
          end;

        vmoGoto:
          begin
            TargetLbl := TDSLabel(Cmd.First.Value);
            if TargetLbl <> nil then
              Builder.EmitJmp(GetOrAllocLabel(TargetLbl));
          end;

        vmoClear:
          begin
            SrcData := TDSBaseDataObject(Cmd.Obj1);
            if (SrcData <> nil) and (SrcData is TDSVariable) then
            begin
              DestVar := TDSVariable(SrcData);
              if (not (dsoGlobal in DestVar.Flags)) and
                 (not (dsoReference in DestVar.Flags)) and
                 (DestVar.Indirection = 0) and
                 ResolveLocalBinding(LIdx, DestVar, OwnerLIdx, BIdx, DepthDiff) and
                 (not Layouts[OwnerLIdx].Locals[BIdx].IsAgg) and
                 (DepthDiff = 0) then
              begin
                Builder.EmitClearSlot(Layouts[OwnerLIdx].Locals[BIdx].Slot);
              end
              else if (DestVar.ValueType <> nil) and IsStringType(DestVar.ValueType) and
                      (DestVar.Indirection = 0) then
              begin
                Builder.EmitPushStr('');
                EmitStoreValue(LIdx, DestVar);
              end
              else if (DestVar.ValueType <> nil) and (DestVar.ValueType.GetSize > 0) then
              begin
                EmitLoadAddress(LIdx, DestVar);
                Builder.EmitPushInt32(DestVar.ValueType.GetSize);
                Builder.EmitCallHost(ZeroMemHostId);
              end;
            end;
          end;

        vmoMove:
          begin
            DestVar := TDSVariable(Cmd.Obj1);
            SrcData := TDSBaseDataObject(Cmd.Obj2);
            Fused := False;
            if (DestVar <> nil) and (SrcData <> nil) then
            begin
              { Peephole 1 & 2: 3-cmd fusion:
                  vmoMove(Tmp, Left) + vmoMathOp/BitOp(Tmp, Right) + vmoMove(FinalDest, Tmp)
                Covers ALL `for i := a to/downto b` loops, `i := i + K`, `i := i - K`,
                and `z := a op b` assignments! }
              if (CmdIdx + 2 < IR.Count) and IsDeadScalarTmp(DestVar, 3) then
              begin
                Cmd1 := IR.Items[CmdIdx + 1];
                Cmd2 := IR.Items[CmdIdx + 2];
                if (Cmd1.Op in [vmoMathAdd, vmoMathSub, vmoMathMul, vmoMathDiv, vmoMathMod,
                                vmoBitAnd, vmoBitOr, vmoBitXor, vmoBitShl, vmoBitShr]) and
                   (Cmd1.Obj1 = DestVar) and (Cmd1.Obj2 <> nil) and (Cmd1.Obj2 <> DestVar) and
                   (Cmd2.Op = vmoMove) and (Cmd2.Obj2 = DestVar) and (Cmd2.Obj1 <> nil) and
                   (Cmd2.Obj1 is TDSVariable) then
                begin
                  FinalDest := TDSVariable(Cmd2.Obj1);
                  { Ultra-hot loop counter fast path: i := i +/- Const -> single opIncLocal! }
                  if (FinalDest = SrcData) and
                     (Cmd1.Op in [vmoMathAdd, vmoMathSub]) and
                     IsIntegerType(DestVar.ValueType) and
                     IsConst(Cmd1.Obj2) and IsIntegerData(TDSBaseDataObject(Cmd1.Obj2)) and
                     IsDirectLocalInt32(FinalDest, IncSlot) then
                  begin
                    Delta32 := TDSConstant(Cmd1.Obj2).IntegerValue;
                    if (Cmd1.Op = vmoMathAdd) or (Delta32 <> Low(Int32)) then
                    begin
                      if Cmd1.Op = vmoMathSub then
                        Delta32 := -Delta32;
                      Builder.EmitIncLocal(IncSlot, Delta32, True);
                      Inc(CmdIdx, 3);
                      Continue;
                    end;
                  end;

                  { General 3-cmd ALU fusion (skips all 4 dead Tmp load/store ops!) }
                  if (FinalDest.ValueType <> nil) and
                     (not IsPointerType(FinalDest.ValueType)) and
                     (not IsStringType(FinalDest.ValueType)) and
                     (not IsPointerType(SrcData.ValueType)) then
                  begin
                    EmitFusedAluOp(Cmd1.Op, SrcData, TDSBaseDataObject(Cmd1.Obj2),
                      DestVar.ValueType, FinalDest);
                    Inc(CmdIdx, 3);
                    Continue;
                  end;
                end;
              end;

              { Peephole 3: 2-cmd fusion: vmoMove(Tmp, Left) + vmoMathOp/BitOp(Tmp, Right) }
              if (CmdIdx + 1 < IR.Count) and
                 (not (dsoGlobal in DestVar.Flags)) and
                 (not (dsoReference in DestVar.Flags)) and
                 (DestVar.Indirection = 0) and
                 (DestVar.ValueType <> nil) and
                 (not IsPointerType(DestVar.ValueType)) and
                 (not IsStringType(DestVar.ValueType)) and
                 (not IsPointerType(SrcData.ValueType)) then
              begin
                Cmd1 := IR.Items[CmdIdx + 1];
                if (Cmd1.Op in [vmoMathAdd, vmoMathSub, vmoMathMul, vmoMathDiv, vmoMathMod,
                                vmoBitAnd, vmoBitOr, vmoBitXor, vmoBitShl, vmoBitShr]) and
                   (Cmd1.Obj1 = DestVar) and (Cmd1.Obj2 <> nil) and (Cmd1.Obj2 <> DestVar) then
                begin
                  EmitFusedAluOp(Cmd1.Op, SrcData, TDSBaseDataObject(Cmd1.Obj2),
                    DestVar.ValueType, DestVar);
                  Inc(CmdIdx, 2);
                  Continue;
                end;
              end;

              if not Fused then
              begin
                if IsPointerType(DestVar.ValueType) and not IsPointerType(SrcData.ValueType) and
                   IsVariable(SrcData) then
                begin
                  EmitLoadAddress(LIdx, SrcData);
                  EmitStoreValue(LIdx, DestVar);
                end
                else if IsFloatType(DestVar.ValueType) and not IsFloatType(SrcData.ValueType) then
                begin
                  EmitLoadValue(LIdx, SrcData);
                  Builder.EmitIntToFloat;
                  EmitStoreValue(LIdx, DestVar);
                end
                else
                begin
                  EmitLoadValue(LIdx, SrcData);
                  if (DestVar.ValueType <> SrcData.ValueType) and
                     (IsIntegerType(DestVar.ValueType) or IsBooleanType(DestVar.ValueType)) then
                    EmitNarrowForType(DestVar.ValueType);
                  EmitStoreValue(LIdx, DestVar);
                end;
              end;
            end;
          end;

        vmoChrToStrMove:
          begin
            EmitLoadAddress(LIdx, TDSBaseDataObject(Cmd.Obj1));
            EmitLoadValue(LIdx, TDSBaseDataObject(Cmd.Obj2));
            EmitLoadValue(LIdx, TDSBaseDataObject(Cmd.Obj3));
            Builder.EmitStrSetChar;
          end;

        vmoMathAdd, vmoMathSub, vmoMathMul, vmoMathDiv, vmoMathMod:
          begin
            DestVar := TDSVariable(Cmd.Obj1);
            SrcData := TDSBaseDataObject(Cmd.Obj2);
            if (DestVar <> nil) and (SrcData <> nil) then
            begin
              { Direct opIncLocal when adding/subtracting constant to a direct local Int32 }
              if (Cmd.Op in [vmoMathAdd, vmoMathSub]) and
                 IsConst(SrcData) and IsIntegerData(SrcData) and
                 IsDirectLocalInt32(DestVar, IncSlot) then
              begin
                Delta32 := TDSConstant(SrcData).IntegerValue;
                if (Cmd.Op = vmoMathAdd) or (Delta32 <> Low(Int32)) then
                begin
                  if Cmd.Op = vmoMathSub then
                    Delta32 := -Delta32;
                  Builder.EmitIncLocal(IncSlot, Delta32, True);
                  Inc(CmdIdx);
                  Continue;
                end;
              end;

              UseFloat := (Cmd.Op <> vmoMathMod) and
                (IsFloatType(DestVar.ValueType) or IsFloatType(SrcData.ValueType));
              EmitLoadValue(LIdx, DestVar);
              if UseFloat and not IsFloatType(DestVar.ValueType) then
                Builder.EmitIntToFloat;
              EmitLoadValue(LIdx, SrcData);
              if UseFloat and not IsFloatType(SrcData.ValueType) then
                Builder.EmitIntToFloat;
              if UseFloat then
              begin
                case Cmd.Op of
                  vmoMathAdd: Builder.EmitAddF;
                  vmoMathSub: Builder.EmitSubF;
                  vmoMathMul: Builder.EmitMulF;
                  vmoMathDiv: Builder.EmitDivF;
                else
                  Builder.EmitModI;
                end;
                if not IsFloatType(DestVar.ValueType) then
                begin
                  Builder.EmitFloatToInt;
                  EmitNarrowForType(DestVar.ValueType);
                end;
              end
              else
              begin
                case Cmd.Op of
                  vmoMathAdd: Builder.EmitAddI;
                  vmoMathSub: Builder.EmitSubI;
                  vmoMathMul: Builder.EmitMulI;
                  vmoMathDiv: Builder.EmitDivI;
                  vmoMathMod: Builder.EmitModI;
                else
                  ;
                end;
                if IsIntegerType(DestVar.ValueType) then
                  EmitNarrowForType(DestVar.ValueType);
              end;
              EmitStoreValue(LIdx, DestVar);
            end;
          end;

        vmoBitAnd, vmoBitOr, vmoBitXor, vmoBitShl, vmoBitShr:
          begin
            DestVar := TDSVariable(Cmd.Obj1);
            SrcData := TDSBaseDataObject(Cmd.Obj2);
            if (DestVar <> nil) and (SrcData <> nil) then
            begin
              EmitLoadValue(LIdx, DestVar);
              if Cmd.Op = vmoBitShr then
                EmitUnsignedMaskForType(DestVar.ValueType);
              EmitLoadValue(LIdx, SrcData);
              case Cmd.Op of
                vmoBitAnd: Builder.EmitAnd;
                vmoBitOr:  Builder.EmitOr;
                vmoBitXor: Builder.EmitXor;
                vmoBitShl: Builder.EmitShl;
                vmoBitShr: Builder.EmitShr(False);
              else
                ;
              end;
              EmitNarrowForType(DestVar.ValueType);
              EmitStoreValue(LIdx, DestVar);
            end;
          end;

        vmoBitNot:
          begin
            DestVar := TDSVariable(Cmd.Obj1);
            if DestVar <> nil then
            begin
              EmitLoadValue(LIdx, DestVar);
              Builder.EmitNot(False);
              EmitNarrowForType(DestVar.ValueType);
              EmitStoreValue(LIdx, DestVar);
            end;
          end;

        vmoCmpEqual, vmoCmpNotEqual, vmoCmpLess, vmoCmpLessEqual, vmoCmpMore, vmoCmpMoreEqual:
          begin
            LeftData := TDSBaseDataObject(Cmd.Obj1);
            RightData := TDSBaseDataObject(Cmd.Obj2);
            TargetLbl := TDSLabel(Cmd.First.Value);
            if (LeftData <> nil) and (RightData <> nil) and (TargetLbl <> nil) then
            begin
              LblId := GetOrAllocLabel(TargetLbl);
              UseFloat := IsFloatType(LeftData.ValueType) or IsFloatType(RightData.ValueType);
              UseUnsigned := (not UseFloat) and (not IsSigned(LeftData)) and (not IsSigned(RightData)) and
                (not IsPointerType(LeftData.ValueType)) and (not IsPointerType(RightData.ValueType));
              case Cmd.Op of
                vmoCmpEqual:    CmpOp := cmpEq;
                vmoCmpNotEqual: CmpOp := cmpNe;
                vmoCmpLess:
                  if UseUnsigned then CmpOp := cmpULt else CmpOp := cmpLt;
                vmoCmpLessEqual:
                  if UseUnsigned then CmpOp := cmpULe else CmpOp := cmpLe;
                vmoCmpMore:
                  if UseUnsigned then CmpOp := cmpUGt else CmpOp := cmpGt;
              else
                if UseUnsigned then CmpOp := cmpUGe else CmpOp := cmpGe;
              end;
              if UseFloat then
              begin
                EmitLoadValue(LIdx, LeftData);
                if not IsFloatType(LeftData.ValueType) then
                  Builder.EmitIntToFloat;
                EmitLoadValue(LIdx, RightData);
                if not IsFloatType(RightData.ValueType) then
                  Builder.EmitIntToFloat;
                Builder.EmitCmpF(CmpOp);
                Builder.EmitJnz(LblId);
              end
              else
              begin
                EmitLoadValue(LIdx, LeftData);
                if (not IsPointerType(LeftData.ValueType)) and (not IsPointerType(RightData.ValueType)) and
                   (IsSigned(LeftData) <> IsSigned(RightData)) then
                  Builder.EmitCastInt(indInt32);
                EmitLoadValue(LIdx, RightData);
                if (not IsPointerType(LeftData.ValueType)) and (not IsPointerType(RightData.ValueType)) and
                   (IsSigned(LeftData) <> IsSigned(RightData)) then
                  Builder.EmitCastInt(indInt32);
                Builder.EmitJmpIfCmpI(CmpOp, LblId);
              end;
            end;
          end;

        vmoBeginPath:
          begin
            EmitLoadAddress(LIdx, TDSBaseDataObject(Cmd.Obj1));
          end;

        vmoContinuePath:
          begin
            DestVar := TDSVariable(Cmd.Obj1);
            if DestVar <> nil then
            begin
              if PtrUInt(DestVar.Address) <> 0 then
              begin
                Builder.EmitPushInt64(Int64(PtrUInt(DestVar.Address)));
                Builder.EmitAddPtrOffset;
              end;
              for K := 1 to DestVar.Indirection do
                Builder.EmitLoadInd(indPointer);
            end;
          end;

        vmoArrayOffset:
          begin
            SrcData := TDSBaseDataObject(Cmd.Obj1);
            if (SrcData <> nil) and (Cmd.TypeRef <> nil) then
            begin
              if IsConst(SrcData) then
              begin
                Builder.EmitPushInt64(Int64(TDSConstant(SrcData).IntegerValue) * Int64(Cmd.TypeRef.GetSize));
                Builder.EmitAddPtrOffset;
              end
              else
              begin
                EmitLoadValue(LIdx, SrcData);
                Builder.EmitPushInt64(Cmd.TypeRef.GetSize);
                Builder.EmitMulI;
                Builder.EmitAddPtrOffset;
              end;
            end;
          end;

        vmoEndPath:
          begin
            EmitStoreRawSlot(LIdx, TDSVariable(Cmd.Obj1));
          end;

        vmoBeginPtrAddr:
          begin
            EmitLoadValue(LIdx, TDSBaseDataObject(Cmd.Obj1));
          end;

        vmoEndPtrAddr:
          begin
            EmitStoreRawSlot(LIdx, TDSVariable(Cmd.Obj1));
          end;

        vmoOffset:
          begin
            DestVar := TDSVariable(Cmd.Obj1);
            if (DestVar <> nil) and (Cmd.Obj2 <> nil) then
            begin
              EmitLoadRawSlot(LIdx, DestVar);
              if IsType(Cmd.Obj2) then
                Builder.EmitPushInt64(Cmd.Obj2.GetSize)
              else
                EmitLoadValue(LIdx, TDSBaseDataObject(Cmd.Obj2));
              Builder.EmitAddPtrOffset;
              EmitStoreRawSlot(LIdx, DestVar);
            end;
          end;

        vmoRuntimeErrorOutOfRange:
          begin
            EmitLoadValue(LIdx, TDSBaseDataObject(Cmd.Obj1));
            EmitLoadValue(LIdx, TDSBaseDataObject(Cmd.Obj2));
            EmitLoadValue(LIdx, TDSBaseDataObject(Cmd.Obj3));
            EmitLoadValue(LIdx, TDSBaseDataObject(Cmd.Obj4));
            Builder.EmitCallHost(RangeErrHostId);
          end;

        vmoPush:
          begin
            SrcData := TDSBaseDataObject(Cmd.Obj1);
            if SrcData <> nil then
            begin
              if Cmd.FlagBool then
                EmitLoadAddress(LIdx, SrcData)
              else if (Cmd.TypeRef <> nil) and IsFloatType(Cmd.TypeRef) and IsIntegerData(SrcData) then
              begin
                EmitLoadValue(LIdx, SrcData);
                Builder.EmitIntToFloat;
              end
              else if (Cmd.TypeRef <> nil) and (IsClassType(Cmd.TypeRef) or IsArrayType(Cmd.TypeRef)) then
                EmitLoadAddress(LIdx, SrcData)
              else
                EmitLoadValue(LIdx, SrcData);
            end;
          end;

        vmoCall:
          begin
            TargetFn := TDSFunction(Cmd.Obj1);
            DestVar := TDSVariable(Cmd.Obj2);
            if TargetFn <> nil then
            begin
              if TargetFn is TDSProgram then
              begin
                CalleeLIdx := FindLayoutByProg(TDSProgram(TargetFn));
                if CalleeLIdx >= 0 then
                begin
                  { Intra-module bytecode call }
                  if Layouts[CalleeLIdx].HasHiddenReturn and
                     (not Layouts[CalleeLIdx].ResultInArgs) then
                  begin
                    EmitLoadAddress(LIdx, DestVar);
                    TotalArgs := TargetFn.GetArgsCount + 1;
                  end
                  else
                    TotalArgs := TargetFn.GetArgsCount;

                  LevelDelta := Prog.GetLevel - TargetFn.GetLevel;
                  if LevelDelta < 0 then
                    DisplayDiff := 0
                  else if LevelDelta + 2 > 127 then
                    DisplayDiff := 127
                  else
                    DisplayDiff := Byte(LevelDelta + 2);

                  Builder.EmitCallScript(
                    Layouts[CalleeLIdx].FuncId,
                    SmallInt(TotalArgs),
                    Layouts[CalleeLIdx].HasScalarReturn,
                    DisplayDiff
                  );
                  if Layouts[CalleeLIdx].HasScalarReturn then
                  begin
                    if DestVar <> nil then
                      EmitStoreValue(LIdx, DestVar)
                    else
                      Builder.EmitPop;
                  end;
                end
                else if IsBytecodeEntryPoint(TargetFn.Address) then
                begin
                  { Direct cross-module bytecode call inside the same TXScriptVM instance }
                  TotalArgs := TargetFn.GetArgsCount;
                  if VMIsHiddenReturnType(TargetFn.ReturnType) and
                     (not VMIsResultInProgramArgs(TDSProgram(TargetFn))) then
                  begin
                    EmitLoadAddress(LIdx, DestVar);
                    Inc(TotalArgs);
                  end;

                  HasScalarRet := (TargetFn.ReturnType <> nil) and
                    not VMIsHiddenReturnType(TargetFn.ReturnType);
                  Builder.EmitCallExternal(
                    TargetFn.Address,
                    SmallInt(TotalArgs),
                    HasScalarRet
                  );
                  if HasScalarRet then
                  begin
                    if DestVar <> nil then
                      EmitStoreValue(LIdx, DestVar)
                    else
                      Builder.EmitPop;
                  end;
                end
                else
                begin
                  for K := 1 to TargetFn.GetArgsCount do
                    Builder.EmitPop;
                  EmitDiagMsg('Blocked call to non-bytecode script function "' + TargetFn.Name + '"');
                end;
              end
              else if TargetFn.Address <> nil then
              begin
                { Inline ALL hot dsTypeString._String* operations directly into native VM opcodes
                  (ZERO FFI trampoline overhead!) }
                FnAddr := TargetFn.Address;
                HandledStrOp := True;
                if FnAddr = @_StringDestroy then
                  Builder.EmitStrClearPtr
                else if FnAddr = @_StringSet then
                  Builder.EmitStrCopyToPtr
                else if FnAddr = @_StringAdd then
                  Builder.EmitStrAppendPtr
                else if FnAddr = @_StringLength then
                begin
                  Builder.EmitStrLen;
                  if DestVar <> nil then
                    EmitStoreValue(LIdx, DestVar)
                  else
                    Builder.EmitPop;
                end
                else if FnAddr = @_StringPos then
                begin
                  Builder.EmitStrPos;
                  if DestVar <> nil then
                    EmitStoreValue(LIdx, DestVar)
                  else
                    Builder.EmitPop;
                end
                else if FnAddr = @_StringArray then
                begin
                  Builder.EmitStrCharAt;
                  if DestVar <> nil then
                    EmitStoreValue(LIdx, DestVar)
                  else
                    Builder.EmitPop;
                end
                else if (FnAddr = @_StringCmpEq) or (FnAddr = @_StringCmpNotEq) or
                        (FnAddr = @_StringCmpLess) or (FnAddr = @_StringCmpLessEq) or
                        (FnAddr = @_StringCmpMore) or (FnAddr = @_StringCmpMoreEq) then
                begin
                  if FnAddr = @_StringCmpEq then
                    StrCmpOp := cmpEq
                  else if FnAddr = @_StringCmpNotEq then
                    StrCmpOp := cmpNe
                  else if FnAddr = @_StringCmpLess then
                    StrCmpOp := cmpLt
                  else if FnAddr = @_StringCmpLessEq then
                    StrCmpOp := cmpLe
                  else if FnAddr = @_StringCmpMore then
                    StrCmpOp := cmpGt
                  else
                    StrCmpOp := cmpGe;

                  Builder.EmitStrCmp(StrCmpOp);

                  { Branch fusion: opStrCmp + dead TempBool + vmoCmpNotEqual/Equal(TempBool, False, Lbl)
                    -> single opJnz/opJz! }
                  Fused := False;
                  if (DestVar <> nil) and (CmdIdx + 1 < IR.Count) and
                     IsDeadScalarTmp(DestVar, 2) then
                  begin
                    Cmd1 := IR.Items[CmdIdx + 1];
                    if (Cmd1.Op in [vmoCmpNotEqual, vmoCmpEqual]) and
                       (Cmd1.Obj1 = DestVar) and (Cmd1.First.Value <> nil) and
                       IsConst(Cmd1.Obj2) and IsBooleanData(TDSBaseDataObject(Cmd1.Obj2)) and
                       (not TDSConstant(Cmd1.Obj2).BooleanValue) then
                    begin
                      LblId := GetOrAllocLabel(TDSLabel(Cmd1.First.Value));
                      if Cmd1.Op = vmoCmpNotEqual then
                        Builder.EmitJnz(LblId)
                      else
                        Builder.EmitJz(LblId);
                      Inc(CmdIdx);
                      Fused := True;
                    end;
                  end;

                  if not Fused then
                  begin
                    if DestVar <> nil then
                      EmitStoreValue(LIdx, DestVar)
                    else
                      Builder.EmitPop;
                  end;
                end
                else
                  HandledStrOp := False;

                if not HandledStrOp then
                begin
                  { Native Win64 stdcall host callback (XDScript* / remaining dsTypeString*) }
                  HostId := GetOrRegisterHostFunc(TargetFn);
                  if HostId >= 0 then
                  begin
                    Builder.EmitCallHost(HostId);
                    if TargetFn.ReturnType <> nil then
                    begin
                      if DestVar <> nil then
                        EmitStoreValue(LIdx, DestVar)
                      else
                        Builder.EmitPop;
                    end;
                  end
                  else
                  begin
                    for K := 1 to TargetFn.GetArgsCount do
                      Builder.EmitPop;
                    EmitDiagMsg('Skipped unsupported host callback "' + TargetFn.Name + '"');
                  end;
                end;
              end
              else
              begin
                for K := 1 to TargetFn.GetArgsCount do
                  Builder.EmitPop;
                EmitDiagMsg('Skipped call to nil-address function "' + TargetFn.Name + '"');
              end;
            end;
          end;

      else
        begin
          EmitDiagMsg('Unimplemented VM IR opcode #' + IntToStr(Ord(Cmd.Op)) +
            ' in "' + Prog.Name + '"');
          Builder.EmitNop;
        end;
      end;

      Inc(CmdIdx);
    end;

    { Bind any referenced-but-unmarked labels safely to the epilogue }
    for K := 0 to LabelMapCount - 1 do
    begin
      if not LabelMap[K].Marked then
      begin
        Builder.MarkLabel(LabelMap[K].LabelId);
        LastMarkedLabelPC := Builder.CurrentPC;
      end;
    end;

    { Always ensure every function ends with a return instruction after any trailing label }
    if (not LastWasExit) or (LastMarkedLabelPC >= Builder.CurrentPC) then
      EmitExitSequence;

    Builder.EndFunction;
  end;

begin
  Result := False;
  if MainSymbol = nil then
    Exit;

  { 1. Close all symbols and gather TDSProgram compilation units }
  LayoutCount := 0;
  SetLength(Layouts, GetLinkerProgsCount);
  VMPtrMapInit(LayoutHash, GetLinkerProgsCount * 2 + 16);
  for I := 0 to GetLinkerProgsCount - 1 do
  begin
    ProgIR := GetLinkerProgByIndex(I);
    if ProgIR = nil then
      Continue;
    ProgIR.ProgramSymbol.EditClose;
    if ProgIR.ProgramSymbol is TDSProgram then
    begin
      Layouts[LayoutCount].ProgIR := ProgIR;
      Layouts[LayoutCount].Prog := TDSProgram(ProgIR.ProgramSymbol);
      VMPtrMapPut(LayoutHash, Layouts[LayoutCount].Prog, LayoutCount);
      Inc(LayoutCount);
    end;
  end;

  { Pure data class definitions (0 methods) succeed without emitting a module }
  if LayoutCount = 0 then
  begin
    Result := True;
    Exit;
  end;

  { 2. Compute local variable slots and aggregate frame buffers for each program }
  for I := 0 to LayoutCount - 1 do
    BuildProgramLayout(I);

  { 3. Emit portable XScriptBytecodeVM bytecode via TXScriptBytecodeBuilder }
  ModuleName := MainSymbol.Name;
  if ModuleName = '' then
    ModuleName := 'ScriptModule';

  VMPtrMapInit(HostHash, 64);

  Builder := TXScriptBytecodeBuilder.Create(ModuleName);
  try
    Builder.SetSourceText(SourceText);
    ZeroMemHostId := Builder.RegisterHostFunc(
      '_VMZeroMemory', @_VMZeroMemory, [hpkPointer, hpkInt32], frkVoid, False
    );
    RangeErrHostId := Builder.RegisterHostFunc(
      '_RuntimeErrorOutOfRange', @_RuntimeErrorOutOfRange,
      [hpkInt32, hpkInt32, hpkAnsiString, hpkInt32], frkVoid, False
    );
    DiagWarnHostId := Builder.RegisterHostFunc(
      '_VMDiagnosticWarn', @_VMDiagnosticWarn, [hpkAnsiString], frkVoid, False
    );

    for I := 0 to LayoutCount - 1 do
      LowerProgram(I);

    try
      Module := Builder.Build;
    except
      on E: Exception do
      begin
        LogScriptVMDiagnostic(
          'Bytecode Build failed for "' + ModuleName + '": ' + E.Message
        );
        for J := 0 to LayoutCount - 1 do
          Layouts[J].Prog.OnCompileError;
        Exit;
      end;
    end;

    { 4. Register bytecode entry points and transfer module ownership to root program }
    for I := 0 to LayoutCount - 1 do
    begin
      Entry := CreateBytecodeEntryPoint(Module, Layouts[I].FuncId, Layouts[I].Prog.GetLevel);
      if I = 0 then
        OwnedMod := Module
      else
        OwnedMod := nil;
      Layouts[I].Prog.AttachBytecodeEntry(Entry, OwnedMod);
    end;

    Result := True;
  finally
    Builder.Free;
  end;
end;
{$ENDIF}{$ENDIF}

{ @routine $52F200 TDSVarsList_Add }
procedure TDSVarsList.Add(Symbol: TDSVariable; CommandIndex: Integer);
begin
  if Count >= High(Items) then
    SetLength(Items, Count + 128);
  Items[Count].Symbol := Symbol;
  Items[Count].CommandIndex := CommandIndex;
  Items[Count].Depth := Depth;
  Inc(Count);
end;
{ @end $52F200 }

{ @routine $52F268 TDSVarsList_BeginBlock }
procedure TDSVarsList.BeginBlock(CommandIndex: Integer);
begin
  Inc(Depth);
end;
{ @end $52F268 }

{ @routine $52F26C TDSVarsList_EndBlock }
procedure TDSVarsList.EndBlock;
begin
  while Count > 0 do
  begin
    if Items[Count - 1].Depth < Depth then
      Break;
    Dec(Count);
  end;
  Dec(Depth);
end;
{ @end $52F26C }

{ @routine $52F28C TDSVarsList_GetItemByIndex }
function TDSVarsList.GetItemByIndex(Index: Integer): TDSVarsListItem;
begin
  Result := Items[Index];
end;
{ @end $52F28C }

{ @routine $52F2AC TDSVarsList_Clear }
procedure TDSVarsList.Clear;
begin
  Count := 0;
  Depth := 0;
end;
{ @end $52F2AC }

{ @routine $52F2B8 TDSCompileProgInfo_Create }
constructor TDSCompileProgInfo.Create(ASymbol: TDSTypeCompileBase);
begin
  Loops := TDSList.Create;
  Calls := TDSList.Create;
  Symbol := ASymbol;
end;
{ @end $52F2B8 }

{ @routine $52F30C TDSCompileProgInfo_Destroy }
destructor TDSCompileProgInfo.Destroy;
begin
  Loops.CleanFree;
  Calls.CleanFree;
  inherited Destroy;
end;
{ @end $52F30C }

{ @routine $52F344 TDSCompileProgInfo_GetLoopInfoByName }
function TDSCompileProgInfo.GetLoopInfoByName(const Name: AnsiString): TDSCompileLoopInfo;
var
  Index: Integer;
begin
  if Name <> '' then
    for Index := Loops.Count - 1 downto 0 do
    begin
      Result := TDSCompileLoopInfo(Loops.Get(Index));
      if SameText(Result.Name, Name) then
        Exit;
    end;
  Result := nil;
end;
{ @end $52F344 }

{ @routine $52F388 TDSCompilerFuncCall_Create }
constructor TDSCompilerFuncCall.Create(ATarget: TDSFunction; ACommands: TDSCommandBuffer);
begin
  Target := ATarget;
  SavedCommands := ACommands;
  Arguments := TDSList.Create;
  ArgumentIndex := -1;
end;
{ @end $52F388 }

{ @routine $52F3DC TDSCompilerFuncCall_Destroy }
destructor TDSCompilerFuncCall.Destroy;
begin
  Arguments.CleanFree;
  inherited Destroy;
end;
{ @end $52F3DC }

{ @routine $52F40C TDSCompilerFuncCall_GetCurrentArg }
function TDSCompilerFuncCall.GetCurrentArg: TDSVariable;
begin
  Result := Target.GetArgByIndex(ArgumentIndex);
end;
{ @end $52F40C }

{ @routine $52F418 TDSCompilerFuncCall_GetArgCmds }
function TDSCompilerFuncCall.GetArgCmds(Index: Integer): TDSCommandBuffer;
begin
  Result := TDSCommandBuffer(Arguments.Get(Index));
end;
{ @end $52F418 }

{ @routine $52F42C TDSCompilerFuncCall_NextArgument }
function TDSCompilerFuncCall.NextArgument: TDSCommandBuffer;
var
  Buffer: TDSCommandBuffer;
begin
  Buffer := nil;
  if Target.GetArgsCount > ArgumentIndex then
  begin
    if Target.GetArgsCount - 1 > ArgumentIndex then
    begin
      Buffer := TDSCommandBuffer.Create;
      Arguments.Add(Buffer);
    end;
    Inc(ArgumentIndex);
  end;
  Result := Buffer;
end;
{ @end $52F42C }

{ @routine $52F470 TDSCompiler_Create }
constructor TDSCompiler.Create(const AName: AnsiString; AFlags: TDSOptions;
  AParent: TDSBaseObject);
begin
  inherited Create(AName, AFlags, AParent);
  Linker := TDSCodeLinker.Create;
  CompilationObjects := TDSList.Create;
end;
{ @end $52F470 }

{ @routine $52F4D4 TDSCompiler_CreateInitialize }
constructor TDSCompiler.CreateInitialize(const AName: AnsiString; AFlags: TDSOptions;
  AParent: TDSBaseObject);
begin
  inherited CreateInitialize(AName, AFlags, AParent);
end;
{ @end $52F4D4 }

{ @routine $52F518 TDSCompiler_Destroy }
destructor TDSCompiler.Destroy;
begin
  Linker.Free;
  CompilationObjects.CleanFree;
  inherited Destroy;
end;
{ @end $52F518 }

{ @routine $52F550 TDSCompiler_GetRootObject }
function TDSCompiler.GetRootObject: TDSTypeCompileBase;
begin
  if LinkedProgram = nil then
    Result := nil
  else
    Result := LinkedProgram.ProgramSymbol;
end;
{ @end $52F550 }

{ @routine $52F560 TDSCompiler_GetRootAsProgram }
function TDSCompiler.GetRootAsProgram: TDSProgram;
begin
  if RootObject is TDSProgram then
    Result := TDSProgram(RootObject)
  else
    Result := nil;
end;
{ @end $52F560 }

{ @routine $52F588 TDSCompiler_CurrProgInfo }
function TDSCompiler.CurrProgInfo: TDSCompileProgInfo;
begin
  if RootObject = nil then
    Result := nil
  else
    Result := TDSCompileProgInfo(RootObject.CompileContext);
end;
{ @end $52F588 }

{ @routine $52F5A8 TDSCompiler_CanWriteCode }
function TDSCompiler.CanWriteCode: Boolean;
begin
  Result := (RootAsProgram <> nil) and (Commands <> nil);
end;
{ @end $52F5A8 }

{ @routine $52F5C4 TDSCompiler_Category }
function TDSCompiler.Category: TDSCategory;
begin
  Result := dscCompiler;
end;
{ @end $52F5C4 }

{ @routine $52F5C8 TDSCompiler_ToString }
function TDSCompiler.ToString: AnsiString;
begin
  Result := 'x64 Compiler';
end;
{ @end $52F5C8 }

{ @routine $52F5F4 TDSCompiler_EditClose }
procedure TDSCompiler.EditClose;
var
  Index: Integer;
begin
  if not (dsoSizeClose in Flags) then
  begin
    inherited EditClose;
    for Index := 0 to CompilationObjects.Count - 1 do
      if TObject(CompilationObjects.Get(Index)) is TDSBaseObject then
        TDSBaseObject(CompilationObjects.Get(Index)).EditClose;
  end;
end;
{ @end $52F5F4 }

{ @routine $52F644 TDSCompiler_GetLabelLevel }
function TDSCompiler.GetLabelLevel(CommandList: TDSCommandBuffer; Target: TDSLabel;
  var CommandIndex: Integer): Integer;
var
  Index: Integer;
begin
  Result := -1;
  CommandIndex := -1;
  Index := 0;
  while Index < CommandList.Count do
  begin
    if CommandList.Items[Index].Kind = x64cstate_BlockBegin then
      Result := Result + 1
    else if CommandList.Items[Index].Kind = x64cstate_BlockEnd then
      Result := Result - 1
    else if CommandList.Items[Index].Kind = x64cstate_Label then
      if CommandList.Items[Index].First.Value = Target then
      begin
        CommandIndex := Index;
        Exit;
      end;
    Index := Index + 1;
  end;
  Result := -1;
end;
{ @end $52F644 }

{ @routine $52F6A4 TDSCompiler_PrecessVarConstructor }
function TDSCompiler.PrecessVarConstructor(Symbol: TDSVariable; var NeedsFinalizer: Boolean): Boolean;
var
  ElementType: TDSTypeBase;
  Element: TDSVariable;
  Index, Count: Integer;
begin
  Result := False;
  if (Symbol.ValueType.GetDefConstructor <> nil) or IsClassData(Symbol) then
  begin
    if Symbol.ValueType.GetDefConstructor <> nil then
      if not BeginCall(Symbol.ValueType.GetDefConstructor, Symbol) or not EndCall then
        Exit;
    if IsClassData(Symbol) then
      for Index := TDSTypeCompileBase(Symbol.ValueType).GetVariablesCount - 1 downto 0 do
      begin
        Element := TDSTypeCompileBase(Symbol.ValueType).GetVariableByIndex(Index);
        ElementType := Element.ValueType;
        if IsClassType(ElementType) or IsArrayType(ElementType) or (ElementType.GetDefConstructor <> nil) then
        begin
          if not Commands.AddRule_BeginPath(RootAsProgram, Symbol) then
            Exit;
          if not Commands.AddRule_ContinuePath(RootAsProgram, Element) then
            Exit;
          if not CreateTmpVariable(ElementType, Element) then
            Exit;
          Element := TDSVariable(ExpressionResult);
          if not Commands.AddRule_EndPath(RootAsProgram, Element) then
            Exit;
          if not PrecessVarConstructor(Element, NeedsFinalizer) then
            Exit;
        end;
        NeedsFinalizer := NeedsFinalizer or (ElementType.GetDefDestructor <> nil);
      end;
    NeedsFinalizer := NeedsFinalizer or (Symbol.ValueType.GetDefDestructor <> nil);
  end
  else if IsArrayData(Symbol) then
  begin
    ElementType := Symbol.ValueType;
    while IsArrayType(ElementType) do
      ElementType := TDSTypeArray(ElementType).ElementType;
    if (ElementType.GetDefConstructor <> nil) or IsClassType(ElementType) then
    begin
      Count := Symbol.ValueType.GetSize div ElementType.GetSize;
      if not Commands.AddRule_BeginPath(RootAsProgram, Symbol) then
        Exit;
      if not CreateTmpVariable(ElementType, Symbol) then
        Exit;
      Element := TDSVariable(ExpressionResult);
      if not Commands.AddRule_EndPath(RootAsProgram, Element) then
        Exit;
      for Index := 0 to Count - 1 do
      begin
        if not PrecessVarConstructor(Element, NeedsFinalizer) then
          Exit;
        if Count - 1 > Index then
          if not Commands.AddRule_Offset(RootAsProgram, Element, ElementType) then
            Exit;
      end;
    end;
    NeedsFinalizer := NeedsFinalizer or (ElementType.GetDefDestructor <> nil);
  end
  else
    NeedsFinalizer := NeedsFinalizer or (Symbol.ValueType.GetDefDestructor <> nil);
  Result := True;
end;
{ @end $52F6A4 }

{ @routine $52F96C TDSCompiler_PrecessVarDestructor }
function TDSCompiler.PrecessVarDestructor(Symbol: TDSVariable): Boolean;
var
  ElementType: TDSTypeBase;
  Element: TDSVariable;
  Index, Count: Integer;
begin
  Result := False;
  if (Symbol.ValueType.GetDefDestructor <> nil) or IsClassData(Symbol) then
  begin
    if Symbol.ValueType.GetDefDestructor <> nil then
      if not BeginCall(Symbol.ValueType.GetDefDestructor, Symbol) or not EndCall then
        Exit;
    if IsClassData(Symbol) then
      for Index := TDSTypeCompileBase(Symbol.ValueType).GetVariablesCount - 1 downto 0 do
      begin
        Element := TDSTypeCompileBase(Symbol.ValueType).GetVariableByIndex(Index);
        ElementType := Element.ValueType;
        if IsClassType(ElementType) or IsArrayType(ElementType) or (ElementType.GetDefDestructor <> nil) then
        begin
          if not Commands.AddRule_BeginPath(RootAsProgram, Symbol) then
            Exit;
          if not Commands.AddRule_ContinuePath(RootAsProgram, Element) then
            Exit;
          if not CreateTmpVariable(ElementType, Element) then
            Exit;
          Element := TDSVariable(ExpressionResult);
          if not Commands.AddRule_EndPath(RootAsProgram, Element) then
            Exit;
          if not PrecessVarDestructor(Element) then
            Exit;
        end;
      end;
  end
  else if IsArrayData(Symbol) then
  begin
    ElementType := Symbol.ValueType;
    while IsArrayType(ElementType) do
      ElementType := TDSTypeArray(ElementType).ElementType;
    if ElementType.GetDefDestructor <> nil then
    begin
      Count := Symbol.ValueType.GetSize div ElementType.GetSize;
      if not Commands.AddRule_BeginPath(RootAsProgram, Symbol) then
        Exit;
      if not CreateTmpVariable(ElementType, Symbol) then
        Exit;
      Element := TDSVariable(ExpressionResult);
      if not Commands.AddRule_EndPath(RootAsProgram, Element) then
        Exit;
      for Index := 0 to Count - 1 do
      begin
        if not BeginCall(ElementType.GetDefDestructor, Element) or not EndCall then
          Exit;
        if Count - 1 > Index then
          if not Commands.AddRule_Offset(RootAsProgram, Element, ElementType) then
            Exit;
      end;
    end;
  end;
  Result := True;
end;
{ @end $52F96C }

{ @routine $52FBAC TDSCompiler_PrecessVariables }
function TDSCompiler.PrecessVariables(Variables: TDSVarsList; ProgramCommands: TDSCommandBuffer;
  Buffer: TDSCommandBuffer; Variable: TDSVariable; var Cursor: Integer): Boolean;
var
  Index, ItemIndex: Integer;
  SavedCommands: TDSCommandBuffer;
  Symbol: TDSVariable;
  TargetDepth, TargetIndex: Integer;
  NextLabel, OriginalLabel, CleanupLabel: TDSLabel;
  Item: TDSCommandItem;
  NeedsFinalizer: Boolean;
begin
  if Cursor >= ProgramCommands.Count then
  begin
    Result := True;
    Exit;
  end;
  Result := False;
  if ProgramCommands.Items[Cursor].Kind <> x64cstate_BlockBegin then
    Exit;
  Index := Cursor + 1;
  while Index < ProgramCommands.Count do
  begin
    if ProgramCommands.Items[Index].Kind = x64cstate_BlockBegin then
    begin
      Variables.BeginBlock(Index);
      if not PrecessVariables(Variables, ProgramCommands, Buffer,
        TDSVariable(ProgramCommands.Items[Index].First.Value), Index) then
        Exit;
    end
    else if ProgramCommands.Items[Index].Kind = x64cstate_NewVariable then
    begin
      Symbol := TDSVariable(ProgramCommands.Items[Index].First.Value);
      Buffer.Clear;
      SavedCommands := Commands;
      Commands := Buffer;
      NeedsFinalizer := False;
      if not Commands.AddRule_Clear(RootAsProgram, Symbol) then
        Exit;
      if not PrecessVarConstructor(Symbol, NeedsFinalizer) then
        Exit;
      Commands := SavedCommands;
      if not ProgramCommands.InsertCommands(Index, Buffer) then
        Exit;
      Index := Index + Buffer.Count;
      if NeedsFinalizer then
        Variables.Add(Symbol, Index);
    end
    else if ProgramCommands.Items[Index].Kind = x64cstate_BlockEnd then
    begin
      Buffer.Clear;
      SavedCommands := Commands;
      Commands := Buffer;
      for ItemIndex := Variables.Count - 1 downto 0 do
      begin
        if Variables.GetItemByIndex(ItemIndex).Depth <> Variables.Depth then
          Break;
        Symbol := Variables.GetItemByIndex(ItemIndex).Symbol;
        if not PrecessVarDestructor(Symbol) then
          Exit;
      end;
      Commands := SavedCommands;
      if ProgramCommands.InsertCommands(Index, Buffer) then
      begin
        Cursor := Index + Buffer.Count;
        Variables.EndBlock;
        Result := True;
      end;
      Exit;
    end
    else if ProgramCommands.Items[Index].Kind = x64cstate_Exit then
    begin
      Buffer.Clear;
      SavedCommands := Commands;
      Commands := Buffer;
      for ItemIndex := Variables.Count - 1 downto 0 do
      begin
        Symbol := Variables.GetItemByIndex(ItemIndex).Symbol;
        if not PrecessVarDestructor(Symbol) then
          Exit;
      end;
      Commands := SavedCommands;
      if not ProgramCommands.InsertCommands(Index, Buffer) then
        Exit;
      Index := Index + Buffer.Count;
    end
    else if ProgramCommands.Items[Index].Kind = x64cstate_Jump then
    begin
      TargetDepth := GetLabelLevel(ProgramCommands, TDSLabel(ProgramCommands.Items[Index].First.Value), TargetIndex);
      if TargetDepth < 0 then
        Exit;
      Buffer.Clear;
      SavedCommands := Commands;
      Commands := Buffer;
      for ItemIndex := Variables.Count - 1 downto 0 do
      begin
        if Variables.GetItemByIndex(ItemIndex).Depth < TargetDepth then
          Break;
        if Variables.GetItemByIndex(ItemIndex).Depth = TargetDepth then
          if Variables.GetItemByIndex(ItemIndex).CommandIndex < TargetIndex then
            Continue;
        Symbol := Variables.GetItemByIndex(ItemIndex).Symbol;
        if not PrecessVarDestructor(Symbol) then
          Exit;
      end;
      Commands := SavedCommands;
      if not ProgramCommands.InsertCommands(Index, Buffer) then
        Exit;
      Index := Index + Buffer.Count;
    end
    else if ProgramCommands.Items[Index].Kind = x64cstate_CondJump then
    begin
      TargetDepth := GetLabelLevel(ProgramCommands, TDSLabel(ProgramCommands.Items[Index].First.Value), TargetIndex);
      if TargetDepth < 0 then
        Exit;
      {$IFDEF DS_USE_BYTECODE_VM}
      NeedsFinalizer := False;
      for ItemIndex := Variables.Count - 1 downto 0 do
      begin
        if Variables.GetItemByIndex(ItemIndex).Depth < TargetDepth then
          Break;
        if Variables.GetItemByIndex(ItemIndex).Depth = TargetDepth then
          if Variables.GetItemByIndex(ItemIndex).CommandIndex < TargetIndex then
            Continue;
        NeedsFinalizer := True;
        Break;
      end;
      if not NeedsFinalizer then
      begin
        Index := Index + 1;
        Continue;
      end;
      {$ENDIF}
      Buffer.Clear;
      CleanupLabel := CreateLabel;
      Item := ProgramCommands.Items[Index];
      OriginalLabel := TDSLabel(Item.First.Value);
      Item.First.Value := CleanupLabel;
      if not ProgramCommands.SetCommand(Item, Index) then
        Exit;
      SavedCommands := Commands;
      Commands := Buffer;
      NextLabel := CreateLabel;
      if not ADD_JUMP(NextLabel) or not SetLabel(CleanupLabel) then
        Exit;
      for ItemIndex := Variables.Count - 1 downto 0 do
      begin
        if Variables.GetItemByIndex(ItemIndex).Depth < TargetDepth then
          Break;
        if Variables.GetItemByIndex(ItemIndex).Depth = TargetDepth then
          if Variables.GetItemByIndex(ItemIndex).CommandIndex < TargetIndex then
            Continue;
        Symbol := Variables.GetItemByIndex(ItemIndex).Symbol;
        if not PrecessVarDestructor(Symbol) then
          Exit;
      end;
      if not ADD_JUMP(OriginalLabel) or not SetLabel(NextLabel) then
        Exit;
      Commands := SavedCommands;
      if not ProgramCommands.InsertCommands(Index + 1, Buffer) then
        Exit;
      Index := Index + Buffer.Count;
    end;
    Index := Index + 1;
  end;
  Result := Variables.Depth = 0;
end;
{ @end $52FBAC }

{$IFDEF DS_USE_BYTECODE_VM}
{ O(N) linear-time replacement for PrecessVariables on Win64:
  - Pre-indexes all x64cstate_Label depths in an O(1) open-addressed pointer hash map
    (eliminating O(N^2) GetLabelLevel scans on every jump!).
  - Streams commands append-only into a fresh output buffer (eliminating O(N^2)
    InsertCommands array Move() shifts on every variable/block/jump!). }
function TDSCompiler.PrecessVariablesFast(Variables: TDSVarsList;
  ProgramCommands: TDSCommandBuffer; Buffer: TDSCommandBuffer): Boolean;
type
  TLabelInfo = record
    Depth: Integer;
    OutIndex: Integer;
    Visited: Boolean;
  end;
var
  LabelHash: TVMPtrMap;
  LabelInfos: array of TLabelInfo;
  LabelCount: Integer;
  OutCmds: TDSCommandBuffer;
  ScanIdx, ScanDepth, NewCap, Cursor: Integer;
  LblPtr: Pointer;

  function ProcessBlock(var InCursor: Integer): Boolean;
  var
    Index, ItemIndex, LblIdx: Integer;
    SavedCommands: TDSCommandBuffer;
    Symbol: TDSVariable;
    TargetDepth, TargetIndex: Integer;
    NextLabel, OriginalLabel, CleanupLabel: TDSLabel;
    Cmd: TDSCommandItem;
    NeedsFinalizer: Boolean;
  begin
    if InCursor >= ProgramCommands.Count then
    begin
      Result := True;
      Exit;
    end;
    Result := False;
    if ProgramCommands.Items[InCursor].Kind <> x64cstate_BlockBegin then
      Exit;

    OutCmds.AddCommand(ProgramCommands.Items[InCursor]);
    Index := InCursor + 1;
    while Index < ProgramCommands.Count do
    begin
      Cmd := ProgramCommands.Items[Index];
      case Cmd.Kind of
        x64cstate_BlockBegin:
          begin
            Variables.BeginBlock(OutCmds.Count);
            if not ProcessBlock(Index) then
              Exit;
          end;

        x64cstate_NewVariable:
          begin
            Symbol := TDSVariable(Cmd.First.Value);
            Buffer.Clear;
            SavedCommands := Commands;
            Commands := Buffer;
            NeedsFinalizer := False;
            if not Commands.AddRule_Clear(RootAsProgram, Symbol) then
            begin
              Commands := SavedCommands;
              Exit;
            end;
            if not PrecessVarConstructor(Symbol, NeedsFinalizer) then
            begin
              Commands := SavedCommands;
              Exit;
            end;
            Commands := SavedCommands;
            if Buffer.Count > 0 then
              OutCmds.AttachCommands(Buffer);
            OutCmds.AddCommand(Cmd);
            if NeedsFinalizer then
              Variables.Add(Symbol, OutCmds.Count - 1);
          end;

        x64cstate_BlockEnd:
          begin
            Buffer.Clear;
            if Variables.Count > 0 then
            begin
              SavedCommands := Commands;
              Commands := Buffer;
              for ItemIndex := Variables.Count - 1 downto 0 do
              begin
                if Variables.GetItemByIndex(ItemIndex).Depth <> Variables.Depth then
                  Break;
                Symbol := Variables.GetItemByIndex(ItemIndex).Symbol;
                if not PrecessVarDestructor(Symbol) then
                begin
                  Commands := SavedCommands;
                  Exit;
                end;
              end;
              Commands := SavedCommands;
              if Buffer.Count > 0 then
                OutCmds.AttachCommands(Buffer);
            end;
            OutCmds.AddCommand(Cmd);
            InCursor := Index;
            Variables.EndBlock;
            Result := True;
            Exit;
          end;

        x64cstate_Exit:
          begin
            if Variables.Count > 0 then
            begin
              Buffer.Clear;
              SavedCommands := Commands;
              Commands := Buffer;
              for ItemIndex := Variables.Count - 1 downto 0 do
              begin
                Symbol := Variables.GetItemByIndex(ItemIndex).Symbol;
                if not PrecessVarDestructor(Symbol) then
                begin
                  Commands := SavedCommands;
                  Exit;
                end;
              end;
              Commands := SavedCommands;
              if Buffer.Count > 0 then
                OutCmds.AttachCommands(Buffer);
            end;
            OutCmds.AddCommand(Cmd);
          end;

        x64cstate_Label:
          begin
            OutCmds.AddCommand(Cmd);
            LblIdx := VMPtrMapFind(LabelHash, Cmd.First.Value);
            if (LblIdx >= 0) and (not LabelInfos[LblIdx].Visited) then
            begin
              LabelInfos[LblIdx].OutIndex := OutCmds.Count - 1;
              LabelInfos[LblIdx].Visited := True;
            end;
          end;

        x64cstate_Jump:
          begin
            LblIdx := VMPtrMapFind(LabelHash, Cmd.First.Value);
            if LblIdx < 0 then
              Exit;
            TargetDepth := LabelInfos[LblIdx].Depth;
            if TargetDepth < 0 then
              Exit;
            if LabelInfos[LblIdx].Visited then
              TargetIndex := LabelInfos[LblIdx].OutIndex
            else
              TargetIndex := MaxInt;

            if Variables.Count > 0 then
            begin
              Buffer.Clear;
              SavedCommands := Commands;
              Commands := Buffer;
              for ItemIndex := Variables.Count - 1 downto 0 do
              begin
                if Variables.GetItemByIndex(ItemIndex).Depth < TargetDepth then
                  Break;
                if Variables.GetItemByIndex(ItemIndex).Depth = TargetDepth then
                  if Variables.GetItemByIndex(ItemIndex).CommandIndex < TargetIndex then
                    Continue;
                Symbol := Variables.GetItemByIndex(ItemIndex).Symbol;
                if not PrecessVarDestructor(Symbol) then
                begin
                  Commands := SavedCommands;
                  Exit;
                end;
              end;
              Commands := SavedCommands;
              if Buffer.Count > 0 then
                OutCmds.AttachCommands(Buffer);
            end;
            OutCmds.AddCommand(Cmd);
          end;

        x64cstate_CondJump:
          begin
            LblIdx := VMPtrMapFind(LabelHash, Cmd.First.Value);
            if LblIdx < 0 then
              Exit;
            TargetDepth := LabelInfos[LblIdx].Depth;
            if TargetDepth < 0 then
              Exit;
            if LabelInfos[LblIdx].Visited then
              TargetIndex := LabelInfos[LblIdx].OutIndex
            else
              TargetIndex := MaxInt;

            NeedsFinalizer := False;
            if Variables.Count > 0 then
            begin
              for ItemIndex := Variables.Count - 1 downto 0 do
              begin
                if Variables.GetItemByIndex(ItemIndex).Depth < TargetDepth then
                  Break;
                if Variables.GetItemByIndex(ItemIndex).Depth = TargetDepth then
                  if Variables.GetItemByIndex(ItemIndex).CommandIndex < TargetIndex then
                    Continue;
                NeedsFinalizer := True;
                Break;
              end;
            end;

            if not NeedsFinalizer then
            begin
              OutCmds.AddCommand(Cmd);
            end
            else
            begin
              Buffer.Clear;
              CleanupLabel := CreateLabel;
              OriginalLabel := TDSLabel(Cmd.First.Value);
              Cmd.First.Value := CleanupLabel;
              OutCmds.AddCommand(Cmd);
              SavedCommands := Commands;
              Commands := Buffer;
              NextLabel := CreateLabel;
              if not ADD_JUMP(NextLabel) or not SetLabel(CleanupLabel) then
              begin
                Commands := SavedCommands;
                Exit;
              end;
              for ItemIndex := Variables.Count - 1 downto 0 do
              begin
                if Variables.GetItemByIndex(ItemIndex).Depth < TargetDepth then
                  Break;
                if Variables.GetItemByIndex(ItemIndex).Depth = TargetDepth then
                  if Variables.GetItemByIndex(ItemIndex).CommandIndex < TargetIndex then
                    Continue;
                Symbol := Variables.GetItemByIndex(ItemIndex).Symbol;
                if not PrecessVarDestructor(Symbol) then
                begin
                  Commands := SavedCommands;
                  Exit;
                end;
              end;
              if not ADD_JUMP(OriginalLabel) or not SetLabel(NextLabel) then
              begin
                Commands := SavedCommands;
                Exit;
              end;
              Commands := SavedCommands;
              if Buffer.Count > 0 then
                OutCmds.AttachCommands(Buffer);
            end;
          end;
      else
        OutCmds.AddCommand(Cmd);
      end;
      Inc(Index);
    end;
    Result := Variables.Depth = 0;
  end;

begin
  if ProgramCommands.Count = 0 then
  begin
    Result := True;
    Exit;
  end;

  { Single O(N) pre-index pass over all labels }
  VMPtrMapInit(LabelHash, 64);
  LabelInfos := nil;
  LabelCount := 0;
  ScanDepth := -1;
  for ScanIdx := 0 to ProgramCommands.Count - 1 do
  begin
    case ProgramCommands.Items[ScanIdx].Kind of
      x64cstate_BlockBegin: Inc(ScanDepth);
      x64cstate_BlockEnd:   Dec(ScanDepth);
      x64cstate_Label:
        begin
          LblPtr := ProgramCommands.Items[ScanIdx].First.Value;
          if (LblPtr <> nil) and (VMPtrMapFind(LabelHash, LblPtr) < 0) then
          begin
            if LabelCount >= Length(LabelInfos) then
            begin
              NewCap := Length(LabelInfos) * 2;
              if NewCap < 32 then
                NewCap := 32;
              SetLength(LabelInfos, NewCap);
            end;
            LabelInfos[LabelCount].Depth := ScanDepth;
            LabelInfos[LabelCount].OutIndex := -1;
            LabelInfos[LabelCount].Visited := False;
            VMPtrMapPut(LabelHash, LblPtr, LabelCount);
            Inc(LabelCount);
          end;
        end;
    else
      ;
    end;
  end;

  OutCmds := TDSCommandBuffer.Create;
  try
    OutCmds.Grow(ProgramCommands.Count + 32);
    Cursor := 0;
    Result := ProcessBlock(Cursor);
    if Result then
    begin
      ProgramCommands.Items := OutCmds.Items;
      ProgramCommands.Count := OutCmds.Count;
      OutCmds.Items := nil;
      OutCmds.Count := 0;
    end;
  finally
    OutCmds.Free;
  end;
end;
{$ENDIF}

{ @routine $530098 TDSCompiler_AbortProgram }
procedure TDSCompiler.AbortProgram;
begin
  LinkedProgram := nil;
  Commands := nil;
  Linker.Clean;
  CompilationObjects.Clean;
end;
{ @end $530098 }

{ @routine $5300B8 TDSCompiler_BeginProgram }
function TDSCompiler.BeginProgram(Symbol: TDSTypeCompileBase; const SourceName: AnsiString): Boolean;
var
  Info: TDSCompileProgInfo;
begin
  Result := False;
  if Symbol = nil then
    Exit;
  Info := TDSCompileProgInfo.Create(Symbol);
  CompilationObjects.Add(Info);
  if not Symbol.BeginCompile(Info, SourceName) then
    Exit;
  LinkedProgram := Linker.BeginProgram(Symbol);
  {$IFDEF DS_USE_BYTECODE_VM}
  if Linker.SourceText = '' then
    Linker.SourceText := SourceName;
  {$ENDIF}
  Commands := LinkedProgram;
  if RootAsProgram <> nil then
  begin
    if not ADD_BLOCKBEGIN then
    begin
      AddError(UnknownErrorCategory, '', '');
      Exit;
    end;
    if not Commands.AddRule_Enter(RootAsProgram, dsoDebug in Flags) then
    begin
      AddError(UnknownErrorCategory, '', '');
      Exit;
    end;
  end;
  Result := True;
end;
{ @end $5300B8 }

{ @routine $5301BC TDSCompiler_EndProgram }
function TDSCompiler.EndProgram: Boolean;
var
  Cursor, Index: Integer;
  Variables: TDSVarsList;
  Buffer: TDSCommandBuffer;
begin
  Result := False;
  if RootObject = nil then
    Exit;
  if CurrProgInfo.Calls.Count > 0 then
  begin
    AddError(UnknownErrorCategory, '', '');
    Exit;
  end;
  if RootAsProgram <> nil then
  begin
    if not ADD_EXIT then
      Exit;
    if not ADD_BLOCKEND then
    begin
      AddError(UnknownErrorCategory, '', '');
      Exit;
    end;
  end;
  LinkedProgram := Linker.EndProgram(RootObject);
  Commands := LinkedProgram;
  if LinkedProgram <> nil then
  begin
    Result := True;
    Exit;
  end;
  EditClose;
  Buffer := TDSCommandBuffer.Create;
  Variables := TDSVarsList.Create;
  Result := True;
  for Index := 0 to Linker.GetLinkerProgsCount - 1 do
  begin
    LinkedProgram := Linker.GetLinkerProgByIndex(Index);
    Cursor := 0;
    Variables.Clear;
    {$IFDEF DS_USE_BYTECODE_VM}
    Result := PrecessVariablesFast(Variables, LinkedProgram, Buffer);
    {$ELSE}
    Result := PrecessVariables(Variables, LinkedProgram, Buffer, nil, Cursor);
    {$ENDIF}
    LinkedProgram.ProgramSymbol.EndCompile;
    if not Result then
      Break;
  end;
  LinkedProgram := nil;
  Variables.Free;
  Buffer.Free;
  if not Result then
  begin
    AddError('Linking error: Post compilation error', '', '');
    Exit;
  end;
  if not Linker.DoLink then
  begin
    AddError('Linking error: Linking error', '', '');
    Result := False;
    Exit;
  end;
  Result := True;
end;
{ @end $5301BC }

{ @routine $5303D8 TDSCompiler_BeginSubProgram }
function TDSCompiler.BeginSubProgram(const Name: AnsiString; const ReturnType: TDSTypeBase;
  Kind: TDSFunctionMode): Boolean;
var
  Symbol: TDSTypeCompileBase;
begin
  Result := False;
  if RootObject = nil then Exit;
  if CurrProgInfo.Calls.Count > 0 then Exit;
  Symbol := RootObject.CreateSubProgram(Name, ReturnType, Kind);
  if Symbol = nil then Exit;
  Result := BeginProgram(Symbol, RootObject.SourceName);
end;
{ @end $5303D8 }

{ @routine $530440 TDSCompiler_EndSubProgram }
function TDSCompiler.EndSubProgram: Boolean;
begin
  Result := False;
  if RootAsProgram = nil then Exit;
  if CurrProgInfo.Calls.Count > 0 then
  begin
    AddError('Internal error: Line: %d, Column: %d: Unknown error category', '', '');
    Exit;
  end;
  if not ADD_EXIT or not ADD_BLOCKEND then Exit;
  LinkedProgram := Linker.EndProgram(RootAsProgram);
  if LinkedProgram = nil then Exit;
  Commands := LinkedProgram;
  Result := True;
end;
{ @end $530440 }

{ @routine $5304F8 TDSCompiler_BeginCall }
function TDSCompiler.BeginCall(Target: TDSFunction; Receiver: TDSBaseDataObject): Boolean;
var
  Call: TDSCompilerFuncCall;
  SelfArgument: TDSBaseDataObject;
begin
  Result := False;
  if not CanWriteCode then
    Exit;
  if Target = nil then
  begin
    AddError(UnknownErrorCategory, '', '');
    Exit;
  end;
  Call := TDSCompilerFuncCall.Create(Target, Commands);
  if Call = nil then
  begin
    AddError(UnknownErrorCategory, '', '');
    Exit;
  end;
  CurrProgInfo.Calls.Add(Call);
  Commands := Call.NextArgument;
  if Target.GetLevel = 0 then
    if dsoClassMember in Target.Flags then
    begin
      if not IsData(Receiver) then
        Receiver := RootObject.GetVarByName('self');
      SelfArgument := Receiver;
      if SelfArgument.ValueType <> Target.Parent then
      begin
        AddError('Syntax error: Line: %d, Column: %d: Invalid self', '', '');
        Exit;
      end;
      if not PassCallArg(SelfArgument) then
        Exit;
    end;
  Result := True;
end;
{ @end $5304F8 }

{ @routine $53066C TDSCompiler_EndCall }
function TDSCompiler.EndCall: Boolean;
var
  Call: TDSCompilerFuncCall;
  Index: Integer;
  Destination: TDSVariable;
begin
  Result := False;
  if RootAsProgram = nil then Exit;
  Result := True;
  Call := TDSCompilerFuncCall(CurrProgInfo.Calls.Pop);
  repeat
    if Call = nil then
    begin
      Result := False;
      AddError('Internal error: Line: %d, Column: %d: Invalid function call', '', '');
      Break;
    end;
    if Call.GetCurrentArg <> nil then
    begin
      Result := False;
      AddError('Syntax error: Line: %d, Column: %d: Not enough arguments', '', '');
      Break;
    end;
    {$IFDEF DS_USE_BYTECODE_VM}
    for Index := 0 to Call.Target.GetArgsCount - 1 do
    {$ELSE}
    for Index := Call.Target.GetArgsCount - 1 downto 0 do
    {$ENDIF}
      if not Call.SavedCommands.AttachCommands(Call.GetArgCmds(Index)) then
      begin
        Result := False;
        AddError(UnknownErrorCategory, '', '');
        Break;
      end;
    Commands := Call.SavedCommands;
    ExpressionResult := nil;
    Destination := nil;
    if Call.Target.ReturnType <> nil then
    begin
      if (Call.Target.ReturnType.GetDefConstructor <> nil) or
        (Call.Target.ReturnType.GetDefDestructor <> nil) then
        CreateVariable('', [dsoOptimization, dsoTemporary, dsoVisPrivate], Call.Target.ReturnType, 0, Point(-1, -1))
      else
        CreateTmpVariable(Call.Target.ReturnType, nil);
      if not IsVariable(ExpressionResult) then
      begin
        Result := False;
        AddError(UnknownErrorCategory, '', '');
        Break;
      end;
      Destination := TDSVariable(ExpressionResult);
    end;
    if not Commands.AddRule_Call(RootAsProgram, Call.Target, Destination) then
    begin
      Result := False;
      AddError(UnknownErrorCategory, '', '');
    end;
  until True;
  Call.Free;
end;
{ @end $53066C }

{ @routine $5308C8 TDSCompiler_CurrentPassArgument }
function TDSCompiler.CurrentPassArgument: TDSVariable;
var
  Item: TDSCompilerFuncCall;
begin
  Result := nil;
  Item := TDSCompilerFuncCall(CurrProgInfo.Calls.Last);
  if Item <> nil then
    Result := Item.GetCurrentArg;
end;
{ @end $5308C8 }

{ @routine $5308F0 TDSCompiler_PassCallArg }
function TDSCompiler.PassCallArg(Value: TDSBaseDataObject): Boolean;
var
  Call: TDSCompilerFuncCall;
begin
  Result := False;
  if not CanWriteCode then
    Exit;
  if not IsData(Value) then
  begin
    AddError(InvalidArgument, '', '');
    Exit;
  end;
  Call := TDSCompilerFuncCall(CurrProgInfo.Calls.Last);
  if Call = nil then
  begin
    AddError('Internal error: Line: %d, Column: %d: Invalid function call', '', '');
    Exit;
  end;
  if Call.GetCurrentArg = nil then
  begin
    AddError(InvalidArgument, '', '');
    Exit;
  end;
  if not Call.GetCurrentArg.ValueType.IsAssignable(Value.ValueType) then
  begin
    AddError(InvalidType, '', '');
    Exit;
  end;
  if not IsFloatType(Call.GetCurrentArg.ValueType) and IsFloatType(Value.ValueType) then
  begin
    AddError(InvalidType, '', '');
    Exit;
  end;
  if dsoReference in Call.GetCurrentArg.Flags then
  begin
    if (not IsVariable(Value) or ((dsoTemporary in Value.Flags) and ((dsoReference in Value.Flags) = False))) and
      (not (dsoClassMember in Call.Target.Flags) or (Call.ArgumentIndex <> 0)) then
    begin
      AddError('Syntax error: Line: %d, Column: %d: Can''t pass argument, variable expected', '', '');
      Exit;
    end;
    if (dsoConst in Value.Flags) and not (dsoConst in Call.GetCurrentArg.Flags) then
    begin
      AddError('Syntax error: Line: %d, Column: %d: Read only', '', '');
      Exit;
    end;
    if Value.ValueType <> Call.GetCurrentArg.ValueType then
    begin
      AddError(InvalidType, '', '');
      Exit;
    end;
  end;
  if not Commands.AddRule_Push(RootAsProgram, Value, Call.GetCurrentArg.ValueType,
    dsoReference in Call.GetCurrentArg.Flags) then
  begin
    AddError('Internal error: Line: %d, Column: %d: Can''t pass argument', '', '');
    Exit;
  end;
  Commands := Call.NextArgument;
  Result := True;
end;
{ @end $5308F0 }

{ @routine $530C48 TDSCompiler_CreateVariable }
function TDSCompiler.CreateVariable(const Name: AnsiString; VariableFlags: TDSOptions;
  ValueType: TDSTypeBase; Indirection: Integer; const Location: TPoint): TDSVariable;
begin
  ExpressionResult := nil;
  if not CanWriteCode then
    Result := nil
  else
    Result := RootObject.CreateVariable(Name, VariableFlags - [dsoArgument], ValueType, Indirection, Location);
  if Result <> nil then
    if not Commands.AddRule_CreateVariable(Result) then
    begin
      AddError('Internal error: Line: %d, Column: %d: Can''t pass argument', '', '');
      Result := nil;
    end
    else ExpressionResult := Result;
end;
{ @end $530C48 }

{ @routine $530D0C TDSCompiler_CreateTmpVariable }
function TDSCompiler.CreateTmpVariable(ValueType: TDSTypeBase; Reference: TDSVariable): Boolean;
var
  VariableFlags: TDSOptions;
begin
  ExpressionResult := nil;
  if (ValueType <> nil) and (RootAsProgram <> nil) then
  begin
    VariableFlags := [dsoOptimization, dsoTemporary];
    if Reference <> nil then
      Include(VariableFlags, dsoReference);
    ExpressionResult := RootObject.CreateVariable('@tmp' +
      IntToStr(TDSAddress(RootAsProgram.CurrentBlock)) + IntToStr(RootAsProgram.CurrentBlock.GetVariablesCount),
      VariableFlags, ValueType, 0, Point(-1, -1));
  end;
  Result := ExpressionResult <> nil;
end;
{ @end $530D0C }

{ @routine $530E14 TDSCompiler_CreateTmpConstant }
function TDSCompiler.CreateTmpConstant(const Value: Variant; ValueType: TDSTypeBase): TDSConstant;
begin
  if RootObject <> nil then
    Result := RootObject.CreateConstant('', [dsoConst, dsoOptimization, dsoTemporary], ValueType, Value)
  else
    Result := nil;
end;
{ @end $530E14 }

{ @routine $530E4C TDSCompiler_CreateLabel }
function TDSCompiler.CreateLabel: TDSLabel;
begin
  Result := nil;
  if RootAsProgram <> nil then
  begin
    Result := TDSLabel.CreateInitialize('', [dsoConst, dsoOptimization, dsoTemporary], Self);
    if Result <> nil then
      CompilationObjects.Add(Result);
  end;
end;
{ @end $530E4C }

{ @routine $530E8C TDSCompiler_SetLabel }
function TDSCompiler.SetLabel(Target: TDSLabel): Boolean;
begin
  Result := False;
  if CanWriteCode and (Target <> nil) then
  begin
    ExpressionResult := nil;
    Result := Commands.AddRule_SetLabel(Target);
  end;
end;
{ @end $530E8C }

{ @routine $530EBC TDSCompiler_CanExecuteOperator }
function TDSCompiler.CanExecuteOperator(const Name: AnsiString; Left, Right: TDSBaseDataObject): Boolean;
begin
  Result := Left.ValueType.GetLocalFuncByName(Name) <> nil;
end;
{ @end $530EBC }

{ @routine $530EDC TDSCompiler_ExecuteOperator }
function TDSCompiler.ExecuteOperator(const Name: AnsiString; Left, Right: TDSBaseDataObject): Boolean;
var
  Target: TDSFunction;
begin
  Result := False;
  Target := Left.ValueType.GetLocalFuncByName(Name);
  if Target = nil then
    AddError('Syntax error: Line: %d, Column: %d: Invalid operator', '', '')
  else if BeginCall(Target, Left) and ((Right = nil) or PassCallArg(Right)) and EndCall then
    Result := True;
end;
{ @end $530EDC }

{ @routine $530F90 TDSCompiler_ADD_JUMP }
function TDSCompiler.ADD_JUMP(Target: TDSLabel): Boolean;
begin
  Result := False;
  if CanWriteCode and (Target <> nil) then
  begin
    ExpressionResult := Target;
    Result := Commands.AddRule_Goto(RootAsProgram, Target);
  end;
end;
{ @end $530F90 }

{ @routine $530FC8 TDSCompiler_ADD_MUL }
function TDSCompiler.ADD_MUL(Left, Right: TDSBaseDataObject): Boolean;
var
  ValueType: TDSTypeBase;
  Value: TDSBaseDataObject;
begin
  Result := False;
  if CanWriteCode and IsData(Left) and IsData(Right) then
    if CanExecuteOperator('*', Left, Right) then
    begin
      if CreateVariable('', [dsoOptimization, dsoTemporary, dsoVisPrivate], Left.ValueType, 0, Point(-1, -1)) <> nil then
      begin
        Value := TDSBaseDataObject(ExpressionResult);
        if ADD_MOVE(Value, Left) and ExecuteOperator('*', Value, Right) then
        begin
          Result := True;
          ExpressionResult := Value;
        end;
      end;
    end
    else if not (IsNumberData(Left) or IsPointerData(Left)) or
      not (IsNumberData(Right) or IsPointerData(Right)) or
      not Left.ValueType.IsAssignable(Right.ValueType) then
      AddError(InvalidType, '', '')
    else
    begin
      if IsPointerData(Left) or IsPointerData(Right) then
        ValueType := BuiltInOrignTypePointer
      else if IsFloatData(Left) or IsFloatData(Right) then
        ValueType := BuiltInOrignNearest(Left.ValueType.GetSize + Right.ValueType.GetSize, True, dstcFloat)
      else
        ValueType := BuiltInOrignNearest(Left.ValueType.GetSize + Right.ValueType.GetSize,
          IsSigned(Left) or IsSigned(Right), dstcInteger);
      if IsConst(Left) and (Single(TDSConstant(Left).SavedValue) = 0.0) then
      begin
        ExpressionResult := CreateTmpConstant(0, ValueType);
        Result := ExpressionResult <> nil;
      end
      else if IsConst(Right) and (Single(TDSConstant(Right).SavedValue) = 0.0) then
      begin
        ExpressionResult := CreateTmpConstant(0, ValueType);
        Result := ExpressionResult <> nil;
      end
      else if IsConst(Left) and IsConst(Right) then
      begin
        if ValueType.TypeKind = dstcInteger then
          ExpressionResult := CreateTmpConstant(
            Integer(TDSConstant(Left).SavedValue) * Integer(TDSConstant(Right).SavedValue), ValueType)
        else
          ExpressionResult := CreateTmpConstant(
            Single(TDSConstant(Left).SavedValue) * Single(TDSConstant(Right).SavedValue), ValueType);
        Result := ExpressionResult <> nil;
      end
      else if CreateTmpVariable(ValueType, nil) then
        if Commands.AddRule_Move(RootAsProgram, TDSVariable(ExpressionResult), Left) then
          if Commands.AddRule_MathMul(RootAsProgram, TDSVariable(ExpressionResult), Right) then
            Result := True;
    end;
end;
{ @end $530FC8 }

{ @routine $53136C TDSCompiler_ADD_DIV }
function TDSCompiler.ADD_DIV(Left, Right: TDSBaseDataObject): Boolean;
var
  ValueType: TDSTypeBase;
  Value: TDSBaseDataObject;
begin
  Result := False;
  if CanWriteCode and IsData(Left) and IsData(Right) then
    if CanExecuteOperator('/', Left, Right) then
    begin
      if CreateVariable('', [dsoOptimization, dsoTemporary, dsoVisPrivate], Left.ValueType, 0, Point(-1, -1)) <> nil then
      begin
        Value := TDSBaseDataObject(ExpressionResult);
        if ADD_MOVE(Value, Left) and ExecuteOperator('/', Value, Right) then
        begin
          Result := True;
          ExpressionResult := Value;
        end;
      end;
    end
    else if not IsNumberData(Left) or not IsNumberData(Right) or
      not Left.ValueType.IsAssignable(Right.ValueType) then
      AddError(InvalidType, '', '')
    else
    begin
      ValueType := BuiltInOrignNearest(Max(Left.ValueType.GetSize, Right.ValueType.GetSize), True, dstcFloat);
      if IsConst(Left) and (Single(TDSConstant(Left).SavedValue) = 0.0) then
      begin
        ExpressionResult := CreateTmpConstant(0, ValueType);
        Result := ExpressionResult <> nil;
      end
      else if not IsConst(Right) or (Single(TDSConstant(Right).SavedValue) <> 0.0) then
        if IsConst(Left) and IsConst(Right) then
        begin
          ExpressionResult := CreateTmpConstant(
            Single(TDSConstant(Left).SavedValue) / Single(TDSConstant(Right).SavedValue), ValueType);
          Result := ExpressionResult <> nil;
        end
        else if CreateTmpVariable(ValueType, nil) then
          if Commands.AddRule_Move(RootAsProgram, TDSVariable(ExpressionResult), Left) then
            if Commands.AddRule_MathDiv(RootAsProgram, TDSVariable(ExpressionResult), Right) then
              Result := True;
    end;
end;
{ @end $53136C }

{ @routine $531628 TDSCompiler_ADD_ADD }
function TDSCompiler.ADD_ADD(Left, Right: TDSBaseDataObject): Boolean;
var
  ValueType: TDSTypeBase;
  Value: TDSBaseDataObject;
begin
  Result := False;
  if CanWriteCode and IsData(Left) and IsData(Right) then
    if CanExecuteOperator('+', Left, Right) then
    begin
      if CreateVariable('', [dsoOptimization, dsoTemporary, dsoVisPrivate], Left.ValueType, 0, Point(-1, -1)) <> nil then
      begin
        Value := TDSBaseDataObject(ExpressionResult);
        if ADD_MOVE(Value, Left) and ExecuteOperator('+', Value, Right) then
        begin
          Result := True;
          ExpressionResult := Value;
        end;
      end;
    end
    else if not (IsNumberData(Left) or IsPointerData(Left)) or
      not (IsNumberData(Right) or IsPointerData(Right)) or
      not Left.ValueType.IsAssignable(Right.ValueType) then
      AddError(InvalidType, '', '')
    else
    begin
      if IsPointerData(Left) or IsPointerData(Right) then
        ValueType := BuiltInOrignTypePointer
      else if IsFloatData(Left) or IsFloatData(Right) then
        ValueType := BuiltInOrignNearest(Left.ValueType.GetSize + Right.ValueType.GetSize, True, dstcFloat)
      else
        ValueType := BuiltInOrignNearest(Left.ValueType.GetSize + Right.ValueType.GetSize,
          IsSigned(Left) or IsSigned(Right), dstcInteger);
      if IsConst(Left) and IsConst(Right) then
      begin
        if ValueType.TypeKind = dstcInteger then
          ExpressionResult := CreateTmpConstant(
            Integer(TDSConstant(Left).SavedValue) + Integer(TDSConstant(Right).SavedValue), ValueType)
        else
          ExpressionResult := CreateTmpConstant(
            Single(TDSConstant(Left).SavedValue) + Single(TDSConstant(Right).SavedValue), ValueType);
        Result := ExpressionResult <> nil;
      end
      else if CreateTmpVariable(ValueType, nil) then
        if Commands.AddRule_Move(RootAsProgram, TDSVariable(ExpressionResult), Left) then
          if Commands.AddRule_MathAdd(RootAsProgram, TDSVariable(ExpressionResult), Right) then
            Result := True;
    end;
end;
{ @end $531628 }

{ @routine $531938 TDSCompiler_ADD_SUB }
function TDSCompiler.ADD_SUB(Left, Right: TDSBaseDataObject): Boolean;
var
  ValueType: TDSTypeBase;
  Value: TDSBaseDataObject;
begin
  Result := False;
  if CanWriteCode and IsData(Left) and IsData(Right) then
    if CanExecuteOperator('-', Left, Right) then
    begin
      if CreateVariable('', [dsoOptimization, dsoTemporary, dsoVisPrivate], Left.ValueType, 0, Point(-1, -1)) <> nil then
      begin
        Value := TDSBaseDataObject(ExpressionResult);
        if ADD_MOVE(Value, Left) and ExecuteOperator('-', Value, Right) then
        begin
          Result := True;
          ExpressionResult := Value;
        end;
      end;
    end
    else if not (IsNumberData(Left) or IsPointerData(Left)) or
      not (IsNumberData(Right) or IsPointerData(Right)) or
      not Left.ValueType.IsAssignable(Right.ValueType) then
      AddError(InvalidType, '', '')
    else
    begin
      if IsPointerData(Left) or IsPointerData(Right) then
        ValueType := BuiltInOrignTypePointer
      else if IsFloatData(Left) or IsFloatData(Right) then
        ValueType := BuiltInOrignNearest(Max(Left.ValueType.GetSize, Right.ValueType.GetSize), True, dstcFloat)
      else
        ValueType := BuiltInOrignNearest(Max(Left.ValueType.GetSize, Right.ValueType.GetSize),
          True, dstcInteger);
      if IsConst(Left) and IsConst(Right) then
      begin
        if ValueType.TypeKind = dstcInteger then
          ExpressionResult := CreateTmpConstant(
            Integer(TDSConstant(Left).SavedValue) - Integer(TDSConstant(Right).SavedValue), ValueType)
        else
          ExpressionResult := CreateTmpConstant(
            Single(TDSConstant(Left).SavedValue) - Single(TDSConstant(Right).SavedValue), ValueType);
        Result := ExpressionResult <> nil;
      end
      else if IsConst(Left) and (Single(TDSConstant(Left).SavedValue) = 0.0) then
        Result := CreateTmpVariable(Right.ValueType, nil) and ADD_MOVE(TDSBaseDataObject(ExpressionResult), Right)
      else if IsConst(Right) and (Single(TDSConstant(Right).SavedValue) = 0.0) then
        Result := CreateTmpVariable(Left.ValueType, nil) and ADD_MOVE(TDSBaseDataObject(ExpressionResult), Left)
      else if CreateTmpVariable(ValueType, nil) then
        if Commands.AddRule_Move(RootAsProgram, TDSVariable(ExpressionResult), Left) then
          if Commands.AddRule_MathSub(RootAsProgram, TDSVariable(ExpressionResult), Right) then
            Result := True;
    end;
end;
{ @end $531938 }

{ @routine $531CD0 TDSCompiler_ADD_MOD }
function TDSCompiler.ADD_MOD(Left, Right: TDSBaseDataObject): Boolean;
var
  ValueType: TDSTypeBase;
begin
  Result := False;
  if CanWriteCode then
    if not IsIntegerData(Left) or not IsIntegerData(Right) or not Left.ValueType.IsAssignable(Right.ValueType) then
      AddError(InvalidType, '', '')
    else
    begin
      ValueType := BuiltInOrignNearest(Max(Left.ValueType.GetSize, Right.ValueType.GetSize),
        IsSigned(Left) or IsSigned(Right), dstcInteger);
      if IsConst(Left) and (Integer(TDSConstant(Left).SavedValue) = 0) then
      begin
        ExpressionResult := CreateTmpConstant(0, Left.ValueType);
        Result := ExpressionResult <> nil;
      end
      else if IsConst(Right) and (Integer(TDSConstant(Right).SavedValue) = 0) then
        AddError('Syntax error: Line: %d, Column: %d: Zero devision', '', '')
      else if IsConst(Left) and IsConst(Right) then
      begin
        ExpressionResult := CreateTmpConstant(
          Integer(TDSConstant(Left).SavedValue) mod Integer(TDSConstant(Right).SavedValue), ValueType);
        Result := ExpressionResult <> nil;
      end
      else if CreateTmpVariable(ValueType, nil) then
        if Commands.AddRule_Move(RootAsProgram, TDSVariable(ExpressionResult), Left) then
          if Commands.AddRule_MathMod(RootAsProgram, TDSVariable(ExpressionResult), Right) then
            Result := True;
    end;
end;
{ @end $531CD0 }

{ @routine $531F34 TDSCompiler_ADD_INTDIV }
function TDSCompiler.ADD_INTDIV(Left, Right: TDSBaseDataObject): Boolean;
var
  ValueType: TDSTypeBase;
begin
  Result := False;
  if CanWriteCode then
    if (not IsIntegerData(Left) and not IsPointerData(Left)) or
      (not IsIntegerData(Right) and not IsPointerData(Right)) or not Left.ValueType.IsAssignable(Right.ValueType) then
      AddError(InvalidType, '', '')
    else
    begin
      if IsPointerData(Left) or IsPointerData(Right) then
        ValueType := BuiltInOrignTypePointer
      else
        ValueType := BuiltInOrignNearest(Max(Left.ValueType.GetSize, Right.ValueType.GetSize),
          IsSigned(Left) or IsSigned(Right), dstcInteger);
      if IsConst(Left) and (Integer(TDSConstant(Left).SavedValue) = 0) then
      begin
        ExpressionResult := CreateTmpConstant(0, ValueType);
        Result := ExpressionResult <> nil;
      end
      else if IsConst(Right) and (Integer(TDSConstant(Right).SavedValue) = 0) then
        AddError('Syntax error: Line: %d, Column: %d: Zero devision', '', '')
      else if IsConst(Left) and IsConst(Right) then
      begin
        ExpressionResult := CreateTmpConstant(
          Integer(TDSConstant(Left).SavedValue) div Integer(TDSConstant(Right).SavedValue), ValueType);
        Result := ExpressionResult <> nil;
      end
      else if CreateTmpVariable(ValueType, nil) then
        if Commands.AddRule_Move(RootAsProgram, TDSVariable(ExpressionResult), Left) then
          if Commands.AddRule_MathDiv(RootAsProgram, TDSVariable(ExpressionResult), Right) then
            Result := True;
    end;
end;
{ @end $531F34 }

{ @routine $5321D0 TDSCompiler_ADD_BITSHL }
function TDSCompiler.ADD_BITSHL(Left, Right: TDSBaseDataObject): Boolean;
var
  ValueType: TDSTypeBase;
begin
  Result := False;
  if CanWriteCode then
    if not IsIntegerData(Left) or not IsIntegerData(Right) or not Left.ValueType.IsAssignable(Right.ValueType) then
      AddError(InvalidType, '', '')
    else
    begin
      if IsPointerData(Left) or IsPointerData(Right) then
        ValueType := BuiltInOrignTypePointer
      else
        ValueType := BuiltInOrignNearest(Left.ValueType.GetSize + Right.ValueType.GetSize,
          IsSigned(Left) or IsSigned(Right), dstcInteger);
      if IsConst(Left) and (Integer(TDSConstant(Left).SavedValue) = 0) then
      begin
        ExpressionResult := CreateTmpConstant(0, ValueType);
        Result := ExpressionResult <> nil;
      end
      else if IsConst(Left) and IsConst(Right) then
      begin
        ExpressionResult := CreateTmpConstant(
          Integer(TDSConstant(Left).SavedValue) shl Integer(TDSConstant(Right).SavedValue), ValueType);
        Result := ExpressionResult <> nil;
      end
      else if CreateTmpVariable(ValueType, nil) then
        if Commands.AddRule_Move(RootAsProgram, TDSVariable(ExpressionResult), Left) then
          if Commands.AddRule_BitShl(RootAsProgram, TDSVariable(ExpressionResult), Right) then
            Result := True;
    end;
end;
{ @end $5321D0 }

{ @routine $5323E8 TDSCompiler_ADD_BITSHR }
function TDSCompiler.ADD_BITSHR(Left, Right: TDSBaseDataObject): Boolean;
var
  ValueType: TDSTypeBase;
begin
  Result := False;
  if CanWriteCode then
    if not IsIntegerData(Left) or not IsIntegerData(Right) or not Left.ValueType.IsAssignable(Right.ValueType) then
      AddError(InvalidType, '', '')
    else
    begin
      ValueType := BuiltInOrignNearest(Max(Left.ValueType.GetSize, Right.ValueType.GetSize),
        IsSigned(Left) or IsSigned(Right), dstcInteger);
      if IsConst(Left) and (Integer(TDSConstant(Left).SavedValue) = 0) then
      begin
        ExpressionResult := CreateTmpConstant(0, ValueType);
        Result := ExpressionResult <> nil;
      end
      else if IsConst(Left) and IsConst(Right) then
      begin
        ExpressionResult := CreateTmpConstant(
          Integer(TDSConstant(Left).SavedValue) shr Integer(TDSConstant(Right).SavedValue), ValueType);
        Result := ExpressionResult <> nil;
      end
      else if CreateTmpVariable(ValueType, nil) then
        if Commands.AddRule_Move(RootAsProgram, TDSVariable(ExpressionResult), Left) then
          if Commands.AddRule_BitShr(RootAsProgram, TDSVariable(ExpressionResult), Right) then
            Result := True;
    end;
end;
{ @end $5323E8 }

{ @routine $5325E4 TDSCompiler_ADD_BITAND }
function TDSCompiler.ADD_BITAND(Left, Right: TDSBaseDataObject): Boolean;
var
  ValueType: TDSTypeBase;
begin
  Result := False;
  if CanWriteCode then
    if not IsIntegerData(Left) or not IsIntegerData(Right) or not Left.ValueType.IsAssignable(Right.ValueType) then
      AddError(InvalidType, '', '')
    else
    begin
      ValueType := BuiltInOrignNearest(Max(Left.ValueType.GetSize, Right.ValueType.GetSize),
        IsSigned(Left) or IsSigned(Right), dstcInteger);
      if IsConst(Left) and (Integer(TDSConstant(Left).SavedValue) = 0) then
      begin
        ExpressionResult := CreateTmpConstant(0, ValueType);
        Result := ExpressionResult <> nil;
      end
      else if IsConst(Right) and (Integer(TDSConstant(Right).SavedValue) = 0) then
      begin
        ExpressionResult := CreateTmpConstant(0, ValueType);
        Result := ExpressionResult <> nil;
      end
      else if IsConst(Left) and IsConst(Right) then
      begin
        ExpressionResult := CreateTmpConstant(
          Integer(TDSConstant(Left).SavedValue) and Integer(TDSConstant(Right).SavedValue), ValueType);
        Result := ExpressionResult <> nil;
      end
      else if CreateTmpVariable(ValueType, nil) then
        if Commands.AddRule_Move(RootAsProgram, TDSVariable(ExpressionResult), Left) then
          if Commands.AddRule_BitAnd(RootAsProgram, TDSVariable(ExpressionResult), Right) then
            Result := True;
    end;
end;
{ @end $5325E4 }

{ @routine $53281C TDSCompiler_ADD_BITOR }
function TDSCompiler.ADD_BITOR(Left, Right: TDSBaseDataObject): Boolean;
var
  ValueType: TDSTypeBase;
begin
  Result := False;
  if CanWriteCode then
    if not IsIntegerData(Left) or not IsIntegerData(Right) or not Left.ValueType.IsAssignable(Right.ValueType) then
      AddError(InvalidType, '', '')
    else
    begin
      ValueType := BuiltInOrignNearest(Max(Left.ValueType.GetSize, Right.ValueType.GetSize),
        IsSigned(Left) or IsSigned(Right), dstcInteger);
      if IsConst(Left) and IsConst(Right) then
      begin
        ExpressionResult := CreateTmpConstant(
          Integer(TDSConstant(Left).SavedValue) or Integer(TDSConstant(Right).SavedValue), ValueType);
        Result := ExpressionResult <> nil;
      end
      else if CreateTmpVariable(ValueType, nil) then
        if Commands.AddRule_Move(RootAsProgram, TDSVariable(ExpressionResult), Left) then
          if Commands.AddRule_BitOr(RootAsProgram, TDSVariable(ExpressionResult), Right) then
            Result := True;
    end;
end;
{ @end $53281C }

{ @routine $5329C4 TDSCompiler_ADD_BITXOR }
function TDSCompiler.ADD_BITXOR(Left, Right: TDSBaseDataObject): Boolean;
var
  ValueType: TDSTypeBase;
begin
  Result := False;
  if CanWriteCode then
    if not IsIntegerData(Left) or not IsIntegerData(Right) or not Left.ValueType.IsAssignable(Right.ValueType) then
      AddError(InvalidType, '', '')
    else
    begin
      ValueType := BuiltInOrignNearest(Max(Left.ValueType.GetSize, Right.ValueType.GetSize),
        IsSigned(Left) or IsSigned(Right), dstcInteger);
      if IsConst(Left) and IsConst(Right) then
      begin
        ExpressionResult := CreateTmpConstant(
          Integer(TDSConstant(Left).SavedValue) xor Integer(TDSConstant(Right).SavedValue), ValueType);
        Result := ExpressionResult <> nil;
      end
      else if CreateTmpVariable(ValueType, nil) then
        if Commands.AddRule_Move(RootAsProgram, TDSVariable(ExpressionResult), Left) then
          if Commands.AddRule_BitXor(RootAsProgram, TDSVariable(ExpressionResult), Right) then
            Result := True;
    end;
end;
{ @end $5329C4 }

{ @routine $532B6C TDSCompiler_ADD_NOT }
function TDSCompiler.ADD_NOT(Symbol: TDSBaseDataObject): Boolean;
var
  Target: TDSLabel;
begin
  Result := False;
  if CanWriteCode then
  begin
    if IsBooleanData(Symbol) then
    begin
      if IsConst(Symbol) then
      begin
        ExpressionResult := CreateTmpConstant(not Boolean(TDSConstant(Symbol).SavedValue), Symbol.ValueType);
        Result := ExpressionResult <> nil;
        Exit;
      end;
      Target := CreateLabel;
      if IsVariable(Symbol) then
      begin
        if not ADD_CMPNOTEQUE(Symbol, CreateTmpConstant(False, BuiltInOrignTypeBool), Target) then
          Exit;
      end
      else
      begin
        if not IsLabel(Symbol) or not ADD_JUMP(Target) or not SetLabel(TDSLabel(Symbol)) then
          Exit;
        ExpressionResult := Target;
      end;
    end
    else
    begin
      if not IsIntegerData(Symbol) then
        Exit;
      if IsConst(Symbol) then
      begin
        ExpressionResult := CreateTmpConstant(not Integer(TDSConstant(Symbol).SavedValue), Symbol.ValueType);
        Result := ExpressionResult <> nil;
        Exit;
      end;
      if not CreateTmpVariable(Symbol.ValueType, nil) then
        Exit;
      if not Commands.AddRule_Move(RootAsProgram, TDSVariable(ExpressionResult), Symbol) then
        Exit;
      if not Commands.AddRule_BitNot(RootAsProgram, TDSVariable(ExpressionResult)) then
        Exit;
    end;
    Result := True;
  end;
end;
{ @end $532B6C }

{ @routine $532D38 TDSCompiler_ADD_CMPEQUE }
function TDSCompiler.ADD_CMPEQUE(Left, Right: TDSBaseDataObject; Target: TDSLabel): Boolean;
var
  LeftType, RightType: TDSTypeBase;
begin
  Result := False;
  if CanWriteCode and (Target <> nil) and IsData(Left) and IsData(Right) then
    if not Left.ValueType.IsAssignable(Right.ValueType) then
      AddError(InvalidType, '', '')
    else if CanExecuteOperator('=', Left, Right) then
    begin
      if ExecuteOperator('=', Left, Right) then
        if IsBooleanData(ExpressionResult) then
        begin
          Left := TDSBaseDataObject(ExpressionResult);
          Right := CreateTmpConstant(False, BuiltInOrignTypeBool);
          if Commands.AddRule_CmpNotEqual(RootAsProgram, Left, Right, Target) then
          begin
            ExpressionResult := Target;
            Result := True;
          end;
        end;
    end
    else
    begin
      LeftType := Left.ValueType;
      RightType := Right.ValueType;
      case LeftType.TypeKind of
        dstcInteger, dstcFloat: if not (RightType.TypeKind in [dstcInteger, dstcFloat]) then Exit;
        dstcBoolean: if RightType.TypeKind <> dstcBoolean then Exit;
        dstcPointer: if not (RightType.TypeKind in [dstcPointer, dstcInteger]) then Exit;
      else
        Exit;
      end;
      if Commands.AddRule_CmpEqual(RootAsProgram, Left, Right, Target) then
      begin
        ExpressionResult := Target;
        Result := True;
      end;
    end;
end;
{ @end $532D38 }

{ @routine $532F0C TDSCompiler_ADD_CMPLESS }
function TDSCompiler.ADD_CMPLESS(Left, Right: TDSBaseDataObject; Target: TDSLabel): Boolean;
var
  LeftType, RightType: TDSTypeBase;
begin
  Result := False;
  if CanWriteCode and (Target <> nil) and IsData(Left) and IsData(Right) then
    if not Left.ValueType.IsAssignable(Right.ValueType) then
      AddError(InvalidType, '', '')
    else if CanExecuteOperator('<', Left, Right) then
    begin
      if ExecuteOperator('<', Left, Right) then
        if IsBooleanData(ExpressionResult) then
        begin
          Left := TDSBaseDataObject(ExpressionResult);
          Right := CreateTmpConstant(False, BuiltInOrignTypeBool);
          if Commands.AddRule_CmpNotEqual(RootAsProgram, Left, Right, Target) then
          begin
            ExpressionResult := Target;
            Result := True;
          end;
        end;
    end
    else
    begin
      LeftType := Left.ValueType;
      RightType := Right.ValueType;
      case LeftType.TypeKind of
        dstcInteger, dstcFloat: if not (RightType.TypeKind in [dstcInteger, dstcFloat]) then Exit;
        dstcBoolean: if RightType.TypeKind <> dstcBoolean then Exit;
        dstcPointer: if not (RightType.TypeKind in [dstcPointer, dstcInteger]) then Exit;
      else
        Exit;
      end;
      if Commands.AddRule_CmpLess(RootAsProgram, Left, Right, Target) then
      begin
        ExpressionResult := Target;
        Result := True;
      end;
    end;
end;
{ @end $532F0C }

{ @routine $5330E0 TDSCompiler_ADD_CMPLESSEQ }
function TDSCompiler.ADD_CMPLESSEQ(Left, Right: TDSBaseDataObject; Target: TDSLabel): Boolean;
const
  OperatorName = '<=';
var
  LeftType, RightType: TDSTypeBase;
begin
  Result := False;
  if CanWriteCode and (Target <> nil) and IsData(Left) and IsData(Right) then
    if not Left.ValueType.IsAssignable(Right.ValueType) then
      AddError(InvalidType, '', '')
    else if CanExecuteOperator(OperatorName, Left, Right) then
    begin
      if not ExecuteOperator(OperatorName, Left, Right) then
        Exit;
      if IsBooleanData(ExpressionResult) then
      begin
        Left := TDSBaseDataObject(ExpressionResult);
        Right := CreateTmpConstant(False, BuiltInOrignTypeBool);
        if Commands.AddRule_CmpNotEqual(RootAsProgram, Left, Right, Target) then
        begin
          ExpressionResult := Target;
          Result := True;
        end;
      end;
    end
    else
    begin
      LeftType := Left.ValueType;
      RightType := Right.ValueType;
      case LeftType.TypeKind of
        dstcInteger, dstcFloat: if not (RightType.TypeKind in [dstcInteger, dstcFloat]) then Exit;
        dstcBoolean: if RightType.TypeKind <> dstcBoolean then Exit;
        dstcPointer: if not (RightType.TypeKind in [dstcPointer, dstcInteger]) then Exit;
      else
        Exit;
      end;
      if Commands.AddRule_CmpLessEqual(RootAsProgram, Left, Right, Target) then
      begin
        ExpressionResult := Target;
        Result := True;
      end;
    end;
end;
{ @end $5330E0 }

{ @routine $5332B4 TDSCompiler_ADD_CMPMORE }
function TDSCompiler.ADD_CMPMORE(Left, Right: TDSBaseDataObject; Target: TDSLabel): Boolean;
var
  LeftType, RightType: TDSTypeBase;
begin
  Result := False;
  if CanWriteCode and (Target <> nil) and IsData(Left) and IsData(Right) then
    if not Left.ValueType.IsAssignable(Right.ValueType) then
      AddError(InvalidType, '', '')
    else if CanExecuteOperator('>', Left, Right) then
    begin
      if ExecuteOperator('>', Left, Right) then
        if IsBooleanData(ExpressionResult) then
        begin
          Left := TDSBaseDataObject(ExpressionResult);
          Right := CreateTmpConstant(False, BuiltInOrignTypeBool);
          if Commands.AddRule_CmpNotEqual(RootAsProgram, Left, Right, Target) then
          begin
            ExpressionResult := Target;
            Result := True;
          end;
        end;
    end
    else
    begin
      LeftType := Left.ValueType;
      RightType := Right.ValueType;
      case LeftType.TypeKind of
        dstcInteger, dstcFloat: if not (RightType.TypeKind in [dstcInteger, dstcFloat]) then Exit;
        dstcBoolean: if RightType.TypeKind <> dstcBoolean then Exit;
        dstcPointer: if not (RightType.TypeKind in [dstcPointer, dstcInteger]) then Exit;
      else
        Exit;
      end;
      if Commands.AddRule_CmpMore(RootAsProgram, Left, Right, Target) then
      begin
        ExpressionResult := Target;
        Result := True;
      end;
    end;
end;
{ @end $5332B4 }

{ @routine $533488 TDSCompiler_ADD_CMPMOREEQ }
function TDSCompiler.ADD_CMPMOREEQ(Left, Right: TDSBaseDataObject; Target: TDSLabel): Boolean;
const
  OperatorName = '>=';
var
  LeftType, RightType: TDSTypeBase;
begin
  Result := False;
  if CanWriteCode and (Target <> nil) and IsData(Left) and IsData(Right) then
    if not Left.ValueType.IsAssignable(Right.ValueType) then
      AddError(InvalidType, '', '')
    else if CanExecuteOperator(OperatorName, Left, Right) then
    begin
      if not ExecuteOperator(OperatorName, Left, Right) then
        Exit;
      if IsBooleanData(ExpressionResult) then
      begin
        Left := TDSBaseDataObject(ExpressionResult);
        Right := CreateTmpConstant(False, BuiltInOrignTypeBool);
        if Commands.AddRule_CmpNotEqual(RootAsProgram, Left, Right, Target) then
        begin
          ExpressionResult := Target;
          Result := True;
        end;
      end;
    end
    else
    begin
      LeftType := Left.ValueType;
      RightType := Right.ValueType;
      case LeftType.TypeKind of
        dstcInteger, dstcFloat: if not (RightType.TypeKind in [dstcInteger, dstcFloat]) then Exit;
        dstcBoolean: if RightType.TypeKind <> dstcBoolean then Exit;
        dstcPointer: if not (RightType.TypeKind in [dstcPointer, dstcInteger]) then Exit;
      else
        Exit;
      end;
      if Commands.AddRule_CmpMoreEqual(RootAsProgram, Left, Right, Target) then
      begin
        ExpressionResult := Target;
        Result := True;
      end;
    end;
end;
{ @end $533488 }

{ @routine $53365C TDSCompiler_ADD_CMPNOTEQUE }
function TDSCompiler.ADD_CMPNOTEQUE(Left, Right: TDSBaseDataObject; Target: TDSLabel): Boolean;
const
  OperatorName = '<>';
var
  LeftType, RightType: TDSTypeBase;
begin
  Result := False;
  if CanWriteCode and (Target <> nil) and IsData(Left) and IsData(Right) then
    if not Left.ValueType.IsAssignable(Right.ValueType) then
      AddError(InvalidType, '', '')
    else if CanExecuteOperator(OperatorName, Left, Right) then
    begin
      if not ExecuteOperator(OperatorName, Left, Right) then
        Exit;
      if IsBooleanData(ExpressionResult) then
      begin
        Left := TDSBaseDataObject(ExpressionResult);
        Right := CreateTmpConstant(False, BuiltInOrignTypeBool);
        if Commands.AddRule_CmpNotEqual(RootAsProgram, Left, Right, Target) then
        begin
          ExpressionResult := Target;
          Result := True;
        end;
      end;
    end
    else
    begin
      LeftType := Left.ValueType;
      RightType := Right.ValueType;
      case LeftType.TypeKind of
        dstcInteger, dstcFloat: if not (RightType.TypeKind in [dstcInteger, dstcFloat]) then Exit;
        dstcBoolean: if RightType.TypeKind <> dstcBoolean then Exit;
        dstcPointer: if not (RightType.TypeKind in [dstcPointer, dstcInteger]) then Exit;
      else
        Exit;
      end;
      if Commands.AddRule_CmpNotEqual(RootAsProgram, Left, Right, Target) then
      begin
        ExpressionResult := Target;
        Result := True;
      end;
    end;
end;
{ @end $53365C }

{ @routine $533830 TDSCompiler_ADD_NEG }
function TDSCompiler.ADD_NEG(Symbol: TDSBaseDataObject): Boolean;
var
  ValueType: TDSTypeBase;
begin
  Result := False;
  if not CanWriteCode then Exit;
  if not IsNumberData(Symbol) then
  begin
    AddError(InvalidType, '', '');
    Exit;
  end;
  ValueType := Symbol.ValueType;
  if IsConst(Symbol) then
  begin
    if ValueType.TypeKind = dstcInteger then
      ExpressionResult := CreateTmpConstant(-Integer(TDSConstant(Symbol).SavedValue), ValueType)
    else
      ExpressionResult := CreateTmpConstant(-Single(TDSConstant(Symbol).SavedValue), ValueType);
    Result := ExpressionResult <> nil;
    Exit;
  end;
  if not CreateTmpVariable(ValueType, nil) then Exit;
  if not Commands.AddRule_Move(RootAsProgram, TDSVariable(ExpressionResult),
    CreateTmpConstant(0, BuiltInOrignTypeInteger)) then Exit;
  if not Commands.AddRule_MathSub(RootAsProgram, TDSVariable(ExpressionResult), Symbol) then Exit;
  Result := True;
end;
{ @end $533830 }

{ @routine $5339C0 TDSCompiler_ADD_ARRAYMOVE }
function TDSCompiler.ADD_ARRAYMOVE(Destination, Source: TDSBaseDataObject): Boolean;
var
  TestLabel, IncLabel, BodyLabel, ExitLabel: TDSLabel;
  Index, LowerBound, UpperBound, StepSize: TDSBaseDataObject;
  SourceItem, DestinationItem: TDSBaseDataObject;
begin
  Result := False;
  if not (CanWriteCode and IsVariable(Destination) and IsData(Source) and
    IsArrayData(Destination) and IsArrayData(Source)) then Exit;
  if TDSTypeArray(Destination.ValueType).LowerBound <> TDSTypeArray(Source.ValueType).LowerBound then
  begin
    AddError(InvalidType, '', '');
    Exit;
  end;
  if TDSTypeArray(Destination.ValueType).UpperBound <> TDSTypeArray(Source.ValueType).UpperBound then
  begin
    AddError(InvalidType, '', '');
    Exit;
  end;
  if TDSTypeArray(Destination.ValueType).ElementType <> TDSTypeArray(Source.ValueType).ElementType then
  begin
    AddError(InvalidType, '', '');
    Exit;
  end;
  TestLabel := CreateLabel;
  IncLabel := CreateLabel;
  BodyLabel := CreateLabel;
  ExitLabel := CreateLabel;
  if not ADD_BLOCKBEGIN then Exit;
  if CreateVariable('', [dsoOptimization, dsoTemporary, dsoVisPrivate], BuiltInOrignTypeInteger, 0, Point(-1, -1)) = nil then Exit;
  Index := TDSBaseDataObject(ExpressionResult);
  LowerBound := CreateTmpConstant(TDSTypeArray(Destination.ValueType).LowerBound, BuiltInOrignTypeInteger);
  UpperBound := CreateTmpConstant(TDSTypeArray(Destination.ValueType).UpperBound, BuiltInOrignTypeInteger);
  StepSize := CreateTmpConstant(1, BuiltInOrignTypeInteger);
  if not ADD_MOVE(Index, LowerBound) then Exit;
  if not ADD_JUMP(TestLabel) then Exit;
  if not SetLabel(IncLabel) then Exit;
  if not ADD_ADD(Index, StepSize) then Exit;
  if not ADD_MOVE(Index, TDSBaseDataObject(ExpressionResult)) then Exit;
  if not SetLabel(TestLabel) then Exit;
  if not ADD_CMPMORE(Index, UpperBound, ExitLabel) then Exit;
  if not SetLabel(BodyLabel) then Exit;
  if not ADD_BEGINLOOP('', IncLabel, ExitLabel) then Exit;
  if not ADD_ARRAYOFFSET(Destination, Index, Point(-1, -1)) then Exit;
  DestinationItem := TDSBaseDataObject(ExpressionResult);
  if not ADD_ARRAYOFFSET(Source, Index, Point(-1, -1)) then Exit;
  SourceItem := TDSBaseDataObject(ExpressionResult);
  if not ADD_MOVE(DestinationItem, SourceItem) then Exit;
  if not ADD_ENDLOOP then Exit;
  if not ADD_JUMP(IncLabel) then Exit;
  if not SetLabel(ExitLabel) then Exit;
  if not ADD_BLOCKEND then Exit;
  Result := True;
end;
{ @end $5339C0 }

{ @routine $533D40 TDSCompiler_ADD_ARRAYRANGECHECKING }
function TDSCompiler.ADD_ARRAYRANGECHECKING(Symbol, Index: TDSBaseDataObject; const Location: TPoint): Boolean;
var
  SkipError, RangeError: TDSLabel;
begin
  Result := False;
  if CanWriteCode and IsVariable(Symbol) and IsData(Index) then
  begin
    SkipError := CreateLabel;
    RangeError := CreateLabel;
    if ADD_BLOCKBEGIN then
    begin
      if not ADD_CMPLESS(Index, CreateTmpConstant(
        TDSTypeArray(Symbol.ValueType).LowerBound, BuiltInOrignTypeInteger), RangeError) then
      begin
        ADD_BLOCKEND;
        Exit;
      end;
      if not ADD_CMPMORE(Index, CreateTmpConstant(
        TDSTypeArray(Symbol.ValueType).UpperBound, BuiltInOrignTypeInteger), RangeError) then
      begin
        ADD_BLOCKEND;
        Exit;
      end;
      if ADD_BLOCKEND and ADD_JUMP(SkipError) and SetLabel(RangeError) then
        if Commands.AddRule_RuntimeErrorOutOfRange(RootAsProgram,
          CreateTmpConstant(Location.Y, BuiltInOrignTypeInteger),
          CreateTmpConstant(Location.X, BuiltInOrignTypeInteger),
          CreateTmpConstant(Symbol.Name, BuiltInOrignTypeString), Index) and
          ADD_JUMP(SkipError) and SetLabel(SkipError) then
          Result := True;
    end;
  end;
end;
{ @end $533D40 }

{ @routine $533F48 TDSCompiler_ADD_ARRAYOFFSET }
function TDSCompiler.ADD_ARRAYOFFSET(Symbol, Index: TDSBaseDataObject; const Location: TPoint): Boolean;
const
  OperatorName = '[]';
begin
  Result := False;
  if CanWriteCode and IsVariable(Symbol) and IsData(Index) then
    if CanExecuteOperator(OperatorName, Symbol, Index) then
    begin
      if ExecuteOperator(OperatorName, Symbol, Index) then
        Result := True;
    end
    else if IsArrayData(Symbol) then
      if not IsIntegerData(Index) then
        AddError('Syntax error: Line: %d, Column: %d: Integer expected', '', '')
      else
      begin
        if dsoRangeChecking in Flags then
          ADD_ARRAYRANGECHECKING(Symbol, Index, Location);
        if Commands.AddRule_BeginPath(RootAsProgram, TDSVariable(Symbol)) then
          if (TDSTypeArray(Symbol.ValueType).LowerBound = 0) or
            Commands.AddRule_ArrayOffset(RootAsProgram,
              CreateTmpConstant(-TDSTypeArray(Symbol.ValueType).LowerBound, BuiltInOrignTypeInteger),
              TDSTypeArray(Symbol.ValueType).ElementType) then
            if Commands.AddRule_ArrayOffset(RootAsProgram, Index, TDSTypeArray(Symbol.ValueType).ElementType) then
              if CreateTmpVariable(TDSTypeArray(Symbol.ValueType).ElementType, TDSVariable(Symbol)) then
                if Commands.AddRule_EndPath(RootAsProgram, TDSVariable(ExpressionResult)) then
                  Result := True;
      end;
end;
{ @end $533F48 }

{ @routine $53413C TDSCompiler_ADD_STRINGOFFSET }
function TDSCompiler.ADD_STRINGOFFSET(Symbol, Index: TDSBaseDataObject): Boolean;
const
  OperatorName = '[]';
begin
  Result := False;
  if CanWriteCode and IsVariable(Symbol) and IsData(Index) then
    if CanExecuteOperator(OperatorName, Symbol, Index) then
      if ExecuteOperator(OperatorName, Symbol, Index) then
        Result := True;
end;
{ @end $53413C }

{ @routine $5341A4 TDSCompiler_ADD_CHRTOSTRMOVE }
function TDSCompiler.ADD_CHRTOSTRMOVE(Symbol, Index, Value: TDSBaseDataObject): Boolean;
begin
  Result := False;
  if CanWriteCode and IsStringData(Symbol) and IsIntegerData(Index) and IsIntegerData(Value) then
    if Commands.AddRule_ChrToStrMove(RootAsProgram, Symbol, Index, Value) then
      Result := True;
end;
{ @end $5341A4 }

{ @routine $534210 TDSCompiler_ADD_CLASSOFFSET }
function TDSCompiler.ADD_CLASSOFFSET(Symbol, Member: TDSBaseDataObject): Boolean;
begin
  Result := False;
  if not (CanWriteCode and IsVariable(Symbol) and IsData(Member) and IsClassData(Symbol)) then Exit;
  if Symbol.ValueType <> Member.Parent then
  begin
    AddError('Internal error: Line: %d, Column: %d: Invalid record usage', '', '');
    Exit;
  end;
  if not IsVariable(Member) then
    ExpressionResult := Member
  else
  begin
    if not Commands.AddRule_BeginPath(RootAsProgram, TDSVariable(Symbol)) then Exit;
    if not Commands.AddRule_ContinuePath(RootAsProgram, TDSVariable(Member)) then Exit;
    if not CreateTmpVariable(Member.ValueType, TDSVariable(Member)) then Exit;
    if not Commands.AddRule_EndPath(RootAsProgram, TDSVariable(ExpressionResult)) then Exit;
  end;
  Result := True;
end;
{ @end $534210 }

{ @routine $534328 TDSCompiler_ADD_PTRADDR }
function TDSCompiler.ADD_PTRADDR(Symbol: TDSBaseDataObject; ValueType: TDSTypeBase): Boolean;
begin
  Result := False;
  if CanWriteCode and IsVariable(Symbol) and (ValueType <> nil) then
    if Commands.AddRule_BeginPtrAddr(RootAsProgram, Symbol) then
      if CreateTmpVariable(ValueType, TDSVariable(Symbol)) then
        if Commands.AddRule_EndPtrAddr(RootAsProgram, TDSVariable(ExpressionResult)) then
          Result := True;
end;
{ @end $534328 }

{ @routine $534398 TDSCompiler_ADD_SIZEOF }
function TDSCompiler.ADD_SIZEOF(Symbol: TDSBaseObject): Boolean;
var
  Size: Integer;
begin
  Result := False;
  if not (CanWriteCode and (IsType(Symbol) or IsData(Symbol))) then Exit;
  if IsData(Symbol) then
    Size := TDSBaseDataObject(Symbol).ValueType.GetSize
  else
    Size := Symbol.GetSize;
  ExpressionResult := CreateTmpConstant(Size, BuiltInOrignTypeInteger);
  Result := ExpressionResult <> nil;
end;
{ @end $534398 }

{ @routine $534450 TDSCompiler_ADD_POINTEROF }
function TDSCompiler.ADD_POINTEROF(Symbol: TDSBaseObject): Boolean;
var
  Address: Pointer;
begin
  Result := False;
  if CanWriteCode and (IsType(Symbol) or IsData(Symbol) or IsProgram(Symbol)) then
  begin
    if IsData(Symbol) then
      Address := TDSBaseDataObject(Symbol).ValueType
    else if IsType(Symbol) then
      Address := Symbol
    else
      Address := Symbol.Address;
    ExpressionResult := CreateTmpConstant(TDSAddress(Address),
      {$IFDEF DS_USE_BYTECODE_VM}BuiltInOrignTypePointer{$ELSE}BuiltInOrignTypeInteger{$ENDIF});
    Result := ExpressionResult <> nil;
  end;
end;
{ @end $534450 }

{ @routine $534510 TDSCompiler_ADD_LABELTOVARIABLE }
function TDSCompiler.ADD_LABELTOVARIABLE(Target: TDSLabel): Boolean;
var
  Value: TDSVariable;
  Done: TDSLabel;
begin
  Result := False;
  if not CanWriteCode or (Target = nil) then Exit;
  if not CreateTmpVariable(BuiltInOrignTypeBool, nil) then Exit;
  Value := TDSVariable(ExpressionResult);
  Done := CreateLabel;
  if not Commands.AddRule_Move(RootAsProgram, Value, CreateTmpConstant(True, BuiltInOrignTypeBool)) then Exit;
  if not Commands.AddRule_Goto(RootAsProgram, Done) then Exit;
  if not SetLabel(Target) then Exit;
  if not Commands.AddRule_Move(RootAsProgram, Value, CreateTmpConstant(False, BuiltInOrignTypeBool)) then Exit;
  if not SetLabel(Done) then Exit;
  ExpressionResult := Value;
  Result := True;
  Exit;
end;
{ @end $534510 }

{ @routine $53464C TDSCompiler_ADD_MOVE }
function TDSCompiler.ADD_MOVE(Destination, Source: TDSBaseDataObject): Boolean;
begin
  if IsClassData(Destination) and IsClassData(Source) then
    Result := ADD_CLASSMOVE(Destination, Source)
  else if IsArrayData(Destination) and IsArrayData(Source) then
    Result := ADD_ARRAYMOVE(Destination, Source)
  else
    Result := ADD_ARGMOVE(Destination, Source);
end;
{ @end $53464C }

{ @routine $5346AC TDSCompiler_ADD_ARGMOVE }
function TDSCompiler.ADD_ARGMOVE(Destination, Source: TDSBaseDataObject): Boolean;
const
  AssignOperator = ':=';
begin
  Result := False;
  if not (CanWriteCode and IsVariable(Destination) and IsData(Source)) then Exit;
  if dsoConst in Destination.Flags then
  begin
    AddError('Syntax error: Line: %d, Column: %d: Read only', '', '');
    Exit;
  end
  else if CanExecuteOperator(AssignOperator, Destination, Source) then
  begin
    if not ExecuteOperator(AssignOperator, Destination, Source) then Exit;
    ExpressionResult := Destination;
  end
  else if not Destination.ValueType.IsAssignable(Source.ValueType) then
  begin
    AddError(InvalidType, '', '');
    Exit;
  end
  else if not IsFloatData(Destination) and IsFloatData(Source) then
  begin
    AddError(InvalidType, '', '');
    Exit;
  end
  else
  begin
    if not Commands.AddRule_Move(RootAsProgram, TDSVariable(Destination), Source) then Exit;
    ExpressionResult := Destination;
  end;
  Result := True;
end;
{ @end $5346AC }

{ @routine $534818 TDSCompiler_ADD_CLASSMOVE }
function TDSCompiler.ADD_CLASSMOVE(Destination, Source: TDSBaseDataObject): Boolean;
const
  OperatorName = ':=';
var
  Index: Integer;
  Member, Target: TDSBaseDataObject;
begin
  Result := False;
  if CanWriteCode and IsVariable(Destination) and IsData(Source) and
    IsClassData(Destination) and IsClassData(Source) then
  begin
    if Destination.ValueType <> Source.ValueType then
    begin
      AddError(InvalidType, '', '');
      Exit;
    end;
    if CanExecuteOperator(OperatorName, Destination, Source) then
    begin
      if not ExecuteOperator(OperatorName, Destination, Source) then
        Exit;
    end
    else
      for Index := 0 to TDSTypeCompileBase(Destination.ValueType).GetVariablesCount - 1 do
      begin
        Member := TDSTypeCompileBase(Destination.ValueType).GetVariableByIndex(Index);
        if IsVariable(Member) then
        begin
          if not ADD_CLASSOFFSET(Destination, Member) then
            Exit;
          Target := TDSBaseDataObject(ExpressionResult);
          if not ADD_CLASSOFFSET(Source, Member) then
            Exit;
          Member := TDSBaseDataObject(ExpressionResult);
          if not ADD_MOVE(Target, Member) then
            Exit;
        end;
      end;
    Result := True;
  end;
end;
{ @end $534818 }

{ @routine $534988 TDSCompiler_ADD_BREAKPOINT }
function TDSCompiler.ADD_BREAKPOINT(Suppressed: Boolean; Line, Column: Integer): Boolean;
begin
  if dsoDebug in Flags then
  begin
    Result := False;
    if CanWriteCode then
      Result := Commands.AddRule_Breakpoint(RootAsProgram, Suppressed, Line, Column);
  end
  else
  begin
    Result := False;
    if CanWriteCode then
      if Suppressed then
        Result := Commands.AddRule_Breakpoint(RootAsProgram, Suppressed, Line, Column)
      else
        Result := True;
  end;
end;
{ @end $534988 }

{ @routine $534A04 TDSCompiler_ADD_EXIT }
function TDSCompiler.ADD_EXIT: Boolean;
begin
  Result := False;
  if CanWriteCode then
    if CurrProgInfo.Calls.Count > 0 then
      AddError('Internal error: Line: %d, Column: %d: Can''t exit', '', '')
    else
    begin
      ExpressionResult := nil;
      Result := Commands.AddRule_Exit(RootAsProgram, dsoDebug in Flags);
    end;
end;
{ @end $534A04 }

{ @routine $534A98 TDSCompiler_ADD_BEGINLOOP }
function TDSCompiler.ADD_BEGINLOOP(const Name: AnsiString; const ContinueLabel: TDSLabel; BreakLabel: TDSLabel): Boolean;
var
  Loop: TDSCompileLoopInfo;
begin
  Result := False;
  if not CanWriteCode or (ContinueLabel = nil) or (BreakLabel = nil) then Exit;
  if CurrProgInfo.GetLoopInfoByName(Name) <> nil then
  begin
    AddError('Syntax error: Line: %d, Column: %d: Loop name redefinition', '', '');
    Exit;
  end;
  Loop := TDSCompileLoopInfo.Create;
  Loop.ContinueLabel := ContinueLabel;
  Loop.BreakLabel := BreakLabel;
  Loop.Name := Name;
  CurrProgInfo.Loops.Add(Loop);
  Result := ADD_BLOCKBEGIN;
end;
{ @end $534A98 }

{ @routine $534B78 TDSCompiler_ADD_LOOPBREAK }
function TDSCompiler.ADD_LOOPBREAK(const Name: AnsiString): Boolean;
var
  Loop: TDSCompileLoopInfo;
begin
  Result := False;
  if CanWriteCode then
  begin
    if Name = '' then
      Loop := TDSCompileLoopInfo(CurrProgInfo.Loops.Last)
    else
      Loop := CurrProgInfo.GetLoopInfoByName(Name);
    if Loop <> nil then
      if Commands.AddRule_Goto(RootAsProgram, Loop.BreakLabel) then
        Result := True;
  end;
end;
{ @end $534B78 }

{ @routine $534BD8 TDSCompiler_ADD_LOOPCONTINUE }
function TDSCompiler.ADD_LOOPCONTINUE(const Name: AnsiString): Boolean;
var
  Loop: TDSCompileLoopInfo;
begin
  Result := False;
  if CanWriteCode then
  begin
    if Name = '' then
      Loop := TDSCompileLoopInfo(CurrProgInfo.Loops.Last)
    else
      Loop := CurrProgInfo.GetLoopInfoByName(Name);
    if Loop <> nil then
      if Commands.AddRule_Goto(RootAsProgram, Loop.ContinueLabel) then
        Result := True;
  end;
end;
{ @end $534BD8 }

{ @routine $534C38 TDSCompiler_ADD_ENDLOOP }
function TDSCompiler.ADD_ENDLOOP: Boolean;
begin
  Result := False;
  if CanWriteCode and ADD_BLOCKEND and (CurrProgInfo.Loops.Count > 0) then
  begin
    TObject(CurrProgInfo.Loops.Pop).Free;
    Result := True;
  end;
end;
{ @end $534C38 }

{ @routine $534C80 TDSCompiler_ADD_BLOCKBEGIN }
function TDSCompiler.ADD_BLOCKBEGIN: Boolean;
begin
  Result := False;
  if RootAsProgram <> nil then
    if RootAsProgram.OpenBlock <> nil then
      if Commands.AddRule_BlockBegin then
        Result := True;
end;
{ @end $534C80 }

{ @routine $534CB4 TDSCompiler_ADD_BLOCKEND }
function TDSCompiler.ADD_BLOCKEND: Boolean;
begin
  Result := False;
  if CanWriteCode then
    if RootAsProgram <> nil then
      if Commands.AddRule_BlockEnd then
        if RootAsProgram.CloseBlock <> nil then
          Result := True;
end;
{ @end $534CB4 }

// @unit-initialization $534D24
// @unit-finalization $534CF4
initialization
finalization
end.
