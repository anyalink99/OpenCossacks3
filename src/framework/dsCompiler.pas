unit dsCompiler;

interface

uses dsBase, dsCommon, dsProgram, Types, x64_Command, x64_Linker;

type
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
    SavedCommands: TX64_Commands; // @offset $0C
    ArgumentIndex: Integer; // @offset $10
    constructor Create(ATarget: TDSFunction; ACommands: TX64_Commands); virtual; // @addr $52F388 @slot $00
    destructor Destroy; override; // @addr $52F3DC
    function GetCurrentArg: TDSVariable; // @addr $52F40C
    function GetArgCmds(Index: Integer): TX64_Commands; // @addr $52F418
    function NextArgument: TX64_Commands; // @addr $52F42C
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
    Linker: TX64_Linker; // @offset $18
    LinkedProgram: TX64_LinkerProg; // @offset $1C
    Commands: TX64_Commands; // @offset $20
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
    function GetLabelLevel(CommandList: TX64_Commands; Target: TDSLabel;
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
    function PrecessVariables(Variables: TDSVarsList; ProgramCommands: TX64_Commands;
      Buffer: TX64_Commands; Variable: TDSVariable; var Cursor: Integer): Boolean; // @addr $52FBAC
    function EndProgram: Boolean; // @addr $5301BC
  end;

implementation

uses SysUtils, Math, dsTypeArray, dsMessages;

const
  UnknownErrorCategory = 'Internal error: Line: %d, Column: %d: Unknown error category';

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
constructor TDSCompilerFuncCall.Create(ATarget: TDSFunction; ACommands: TX64_Commands);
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
function TDSCompilerFuncCall.GetArgCmds(Index: Integer): TX64_Commands;
begin
  Result := TX64_Commands(Arguments.Get(Index));
end;
{ @end $52F418 }

{ @routine $52F42C TDSCompilerFuncCall_NextArgument }
function TDSCompilerFuncCall.NextArgument: TX64_Commands;
var
  Buffer: TX64_Commands;
begin
  Buffer := nil;
  if Target.GetArgsCount > ArgumentIndex then
  begin
    if Target.GetArgsCount - 1 > ArgumentIndex then
    begin
      Buffer := TX64_Commands.Create;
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
  Linker := TX64_Linker.Create;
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
function TDSCompiler.GetLabelLevel(CommandList: TX64_Commands; Target: TDSLabel;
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
function TDSCompiler.PrecessVariables(Variables: TDSVarsList; ProgramCommands: TX64_Commands;
  Buffer: TX64_Commands; Variable: TDSVariable; var Cursor: Integer): Boolean;
var
  Index, ItemIndex: Integer;
  SavedCommands: TX64_Commands;
  Symbol: TDSVariable;
  TargetDepth, TargetIndex: Integer;
  NextLabel, OriginalLabel, CleanupLabel: TDSLabel;
  Item: TX64_Command;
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
  Buffer: TX64_Commands;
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
  Buffer := TX64_Commands.Create;
  Variables := TDSVarsList.Create;
  Result := True;
  for Index := 0 to Linker.GetLinkerProgsCount - 1 do
  begin
    LinkedProgram := Linker.GetLinkerProgByIndex(Index);
    Cursor := 0;
    Variables.Clear;
    Result := PrecessVariables(Variables, LinkedProgram, Buffer, nil, Cursor);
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
    for Index := Call.Target.GetArgsCount - 1 downto 0 do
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
    ExpressionResult := CreateTmpConstant(TDSAddress(Address), BuiltInOrignTypeInteger);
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
