unit dsManager;

interface

uses Classes, SyncObjs, dsProgram, dsBase, dsPasTokenizer, dsUnit, dsCompiler;

type
  TDSManager = class(TDSUnit) // @size $4C
  public
    function CompileCode(const Source: AnsiString; AFlags: TDSOptions; const Declaration: AnsiString): TDSProgram; virtual; // @addr $534F30 @slot $4C
  public
    Compiler: TDSCompiler; // @offset $38
    Tokenizer: TDSPasTokenizer; // @offset $3C
    CompileLock: TCriticalSection; // @offset $40
    Messages: TStringList; // @offset $44
    HasErrors: Boolean; // @offset $48
    AllowTypeRedefinition: Boolean; // @offset $49
    constructor Create(const AName: AnsiString; AFlags: TDSOptions;
      AParent: TDSBaseObject); override; // @addr $534DD4 @slot $10
    destructor Destroy; override; // @addr $534E40
    procedure AddError(const MessageText: AnsiString;
      const Detail1, Detail2: AnsiString); override; // @addr $534E78 @slot $00
    procedure AddErrorFormat(const MessageText: AnsiString;
      const Args: array of const); // @addr $534ED0
    function Ignore_Code: Boolean; // @unbound
    function PARSE_CODELINE: Boolean; // @addr $535774
    function PARSE_CODE: Boolean; // @addr $535B90
    function PARSE_FOR: Boolean; // @addr $5362FC
    function PARSE_TYPEDEF: Boolean; // @addr $536C4C
    function PARSE_IF: Boolean; // @addr $537364
    function PARSE_REPEAT: Boolean; // @addr $537534
    function PARSE_FUNCDEF: Boolean; // @addr $537844
    function PARSE_ARGSDEF: Boolean; // @addr $537CB4
    function PARSE_GLOBALDEF: Boolean; // @addr $5380A0
    function PARSE_VARDEF: Boolean; // @addr $5383B0
    function PARSE_WHILE: Boolean; // @addr $538690
    function PARSE_TRYEXCEPT: Boolean; // @addr $538BDC
    function PARSE_CASE: Boolean; // @addr $538CBC
    function PARSE_EXPRESSION(var Value: TDSBaseObject): Boolean; // @addr $538F84
    function PARSE_EXPRBOOLAND(var Value: TDSBaseObject): Boolean; // @addr $539090
    function PARSE_EXPRBOOLOR(var Value: TDSBaseObject): Boolean; // @addr $539318
    function PARSE_EXPRBOOLCMP(var Value: TDSBaseObject): Boolean; // @addr $539B14
    function PARSE_EXPRADD(var Value: TDSBaseObject): Boolean; // @addr $539CD4
    function PARSE_EXPRMUL(var Value: TDSBaseObject): Boolean; // @addr $539E40
    function PARSE_EXPRTERM(var Value: TDSBaseObject): Boolean; // @addr $539FE4
    function PARSE_EXPRTERMNAME(Symbol: TDSBaseObject; var Value: TDSBaseObject): Boolean; // @addr $53A2E4
    function PARSE_CONSTDEF: Boolean; // @addr $536038
    function PARSE_ISSEMICOLON: Boolean; // @addr $538998
    function PARSE_FOLLOWCONTROL: Boolean; // @addr $5389CC
  end;

implementation

uses SysUtils, Types, Variants, dsCommon, dsTypeArray, dsMessages;

{ @routine $534DD4 TDSManager_Create }
constructor TDSManager.Create(const AName: AnsiString; AFlags: TDSOptions;
  AParent: TDSBaseObject);
begin
  CompileLock := TCriticalSection.Create;
  Messages := TStringList.Create;
  HasErrors := False;
  inherited Create(AName, AFlags, AParent);
end;
{ @end $534DD4 }

{ @routine $534E40 TDSManager_Destroy }
destructor TDSManager.Destroy;
begin
  inherited Destroy;
  CompileLock.Free;
  Messages.Free;
end;
{ @end $534E40 }

{ @routine $534E78 TDSManager_AddError }
procedure TDSManager.AddError(const MessageText: AnsiString;
  const Detail1, Detail2: AnsiString);
begin
  AddErrorFormat(MessageText, [Tokenizer.PasPrevious.Coordinates.Y,
    Tokenizer.PasPrevious.Coordinates.X, Detail1, Detail2]);
end;
{ @end $534E78 }

{ @routine $534ED0 TDSManager_AddErrorFormat }
procedure TDSManager.AddErrorFormat(const MessageText: AnsiString;
  const Args: array of const);
begin
  Messages.Add(Format(MessageText, Args));
  HasErrors := True;
end;
{ @end $534ED0 }

{ @routine $534F30 TDSManager_CompileCode }
function TDSManager.CompileCode(const Source: AnsiString; AFlags: TDSOptions;
  const Declaration: AnsiString): TDSProgram;
const
  CompilationFailure = 'Syntax error: Line: %d, Column: %d: Compilation error';
  UnknownToken = 'Syntax error: Line: %d, Column: %d: Unknown Token';
  CreateProgramError = 'Internal error: Line: %d, Column: %d: Can''t create program';
var
  ProgramName: AnsiString;
  Kind: TDSFunctionMode;
  Arguments: TDSList;
  ValueType: TDSTypeBase;
  Argument: TDSVariableInfo;
  Index: Integer;
begin
  CompileLock.Acquire;
  if Compiler <> nil then
    FreeAndNil(Compiler);
  if Tokenizer <> nil then
    FreeAndNil(Tokenizer);
  Tokenizer := nil;
  Compiler := nil;
  Messages.Clear;
  HasErrors := False;
  try
    Result := nil;
    Tokenizer := TDSPasTokenizer.Create;
    Compiler := TDSCompiler.CreateInitialize('', AFlags, Self);
    Arguments := TDSList.Create;
    if Declaration = '' then
      Result := TDSProgram.CreateInitialize('', AFlags, Self, nil, dsfmProcedure, nil)
    else
    begin
      Result := nil;
      Tokenizer.Start(Declaration);
      Tokenizer.Execute;
      if Tokenizer.TestExecute(tkwProcedure) then
        Kind := dsfmProcedure
      else if Tokenizer.TestExecute(tkwFunction) then
        Kind := dsfmFunction
      else
      begin
        AddError(UnknownToken, '', '');
        Exit;
      end;
      if not Tokenizer.TestExecute(ttName) then
      begin
        AddError('Syntax error: Line: %d, Column: %d: Name expected', '', '');
        Exit;
      end;
      ProgramName := Tokenizer.PasPrevious.Text;
      if Tokenizer.TestExecute(ttDlmParanthesisLeft) then
        if not Tokenizer.TestExecute(ttDlmParanthesisRight) then
        begin
          if not Parse_ReadNamesList(Tokenizer, Arguments, Self, [], []) then
          begin
            AddError(InvalidArgument, '', '');
            Exit;
          end;
          if not Tokenizer.TestExecute(ttDlmParanthesisRight) then
          begin
            AddError('Syntax error: Line: %d, Column: %d: '')'' expected', '', '');
            Exit;
          end;
        end;
      if Kind = dsfmFunction then
      begin
        if not Tokenizer.TestExecute(ttDlmColon) then
        begin
          AddError(UnknownToken, '', '');
          Exit;
        end;
        ValueType := Parse_ReadTypeName(Tokenizer, Self, '');
        if ValueType = nil then
        begin
          AddError(InvalidType, '', '');
          Exit;
        end;
      end
      else
        ValueType := nil;
      Result := TDSProgram.CreateInitialize(ProgramName, AFlags + [dsoGlobal], Self, ValueType, Kind, nil);
    end;
    while True do
    begin
      if (Result = nil) or (Compiler = nil) or (Tokenizer = nil) then
      begin
        AddError('Internal error: Line: %d, Column: %d: Memory out', '', '');
        Break;
      end;
      try
        Tokenizer.Start(Source);
        Tokenizer.Execute;
        if not Compiler.BeginProgram(Result, Tokenizer.Source) then
        begin
          AddError(CreateProgramError, '', '');
          Break;
        end;
        for Index := 0 to Arguments.Count - 1 do
        begin
          Argument := TDSVariableInfo(Arguments.Get(Index));
          if Compiler.RootObject.CreateVariable(Argument.Name, Argument.Flags + [dsoArgument],
            Argument.ValueType, Argument.Indirection, Argument.Location) = nil then
          begin
            AddError(CreateProgramError, '', '');
            Break;
          end;
        end;
        repeat
          if not PARSE_CODE then
          begin
            Compiler.AbortProgram;
            if not HasErrors then
              AddErrorFormat(CompilationFailure,
                [Tokenizer.PasCurrent.Coordinates.Y, Tokenizer.PasCurrent.Coordinates.X, ' Tag: ' +
                 Tokenizer.PasPrevious.Text + ' ' + Tokenizer.PasCurrent.Text]);
            Break;
          end;
        until Tokenizer.PasCurrent.Keyword <> tkwBegin;
        if Tokenizer.PasCurrent.Kind <> ttEOF then
        begin
          Compiler.AbortProgram;
          if not HasErrors then
            AddErrorFormat(CompilationFailure,
              [Tokenizer.PasCurrent.Coordinates.Y, Tokenizer.PasCurrent.Coordinates.X, ' Tag: ' +
               Tokenizer.PasPrevious.Text + ' ' + Tokenizer.PasCurrent.Text]);
          Break;
        end;
        if not Compiler.EndProgram and not HasErrors then
        begin
          AddErrorFormat(CompilationFailure,
            [Tokenizer.PasCurrent.Coordinates.Y, Tokenizer.PasCurrent.Coordinates.X, ' Tag: ' +
             Tokenizer.PasPrevious.Text + ' ' + Tokenizer.PasCurrent.Text]);
        end;
      except
        Compiler.AbortProgram;
        if not HasErrors then
          AddErrorFormat(CompilationFailure,
            [Tokenizer.PasCurrent.Coordinates.Y, Tokenizer.PasCurrent.Coordinates.X, ' Tag: ' +
             Tokenizer.PasPrevious.Text + ' ' + Tokenizer.PasCurrent.Text]);
        Break;
      end;
      Break;
    end;
  finally
    FreeAndNil(Compiler);
    FreeAndNil(Tokenizer);
    Arguments.Free;
    CompileLock.Release;
  end;
end;
{ @end $534F30 }

{ @routine $535774 TDSManager_PARSE_CODELINE }
function TDSManager.PARSE_CODELINE: Boolean;
const
  InvalidExpression = 'Syntax error: Line: %d, Column: %d: Invalid expression';
var
  Value: TDSBaseObject;
begin
  Result := False;
  if Tokenizer.TestExecute(tkwBegin) then
  begin
    if not Compiler.ADD_BLOCKBEGIN then Exit;
    if not PARSE_CODE then Exit;
    if not Tokenizer.TestExecute(tkwEnd) then Exit;
    if not Compiler.ADD_BLOCKEND then Exit;
    Result := True;
  end
  else
  begin
    if Tokenizer.PasCurrent.Kind = ttName then
    begin
      if not Compiler.ADD_BREAKPOINT(False, Tokenizer.PasCurrent.Coordinates.Y,
        Tokenizer.PasCurrent.Coordinates.X) then Exit;
      if not Compiler.ADD_BLOCKBEGIN then Exit;
      if not PARSE_EXPRESSION(Value) then Exit;
      if IsLabel(Value) then
      begin
        AddError(InvalidExpression, '', '');
        Exit;
      end;
      if not Compiler.ADD_BLOCKEND then
        Exit;
    end
    else if Tokenizer.PasCurrent.Kind <> ttDlmSemicolon then
      case Tokenizer.PasCurrent.Keyword of
        tkwTry:
          if not PARSE_TRYEXCEPT then
            Exit;
        tkwArgs:
          begin
            if not Compiler.ADD_BREAKPOINT(False, Tokenizer.PasCurrent.Coordinates.Y,
              Tokenizer.PasCurrent.Coordinates.X) then Exit;
            if not PARSE_ARGSDEF then Exit;
          end;
        tkwGlobal:
          begin
            if not Compiler.ADD_BREAKPOINT(False, Tokenizer.PasCurrent.Coordinates.Y,
              Tokenizer.PasCurrent.Coordinates.X) then Exit;
            if not PARSE_GLOBALDEF then Exit;
          end;
        tkwVar:
          begin
            if not Compiler.ADD_BREAKPOINT(False, Tokenizer.PasCurrent.Coordinates.Y,
              Tokenizer.PasCurrent.Coordinates.X) then Exit;
            if not PARSE_VARDEF then Exit;
          end;
        tkwFor:
          begin
            if not Compiler.ADD_BREAKPOINT(False, Tokenizer.PasCurrent.Coordinates.Y,
              Tokenizer.PasCurrent.Coordinates.X) then Exit;
            if not PARSE_FOR then Exit;
          end;
        tkwRepeat:
          begin
            if not Compiler.ADD_BREAKPOINT(False, Tokenizer.PasCurrent.Coordinates.Y,
              Tokenizer.PasCurrent.Coordinates.X) then Exit;
            if not PARSE_REPEAT then Exit;
          end;
        tkwWhile:
          begin
            if not Compiler.ADD_BREAKPOINT(False, Tokenizer.PasCurrent.Coordinates.Y,
              Tokenizer.PasCurrent.Coordinates.X) then Exit;
            if not PARSE_WHILE then Exit;
          end;
        tkwIf:
          begin
            if not Compiler.ADD_BREAKPOINT(False, Tokenizer.PasCurrent.Coordinates.Y,
              Tokenizer.PasCurrent.Coordinates.X) then Exit;
            if not PARSE_IF then Exit;
          end;
        tkwCase:
          begin
            if not Compiler.ADD_BREAKPOINT(False, Tokenizer.PasCurrent.Coordinates.Y,
              Tokenizer.PasCurrent.Coordinates.X) then Exit;
            if not PARSE_CASE then Exit;
          end;
        tkwExit, tkwBreak, tkwContinue:
          begin
            if not Compiler.ADD_BREAKPOINT(False, Tokenizer.PasCurrent.Coordinates.Y,
              Tokenizer.PasCurrent.Coordinates.X) then Exit;
            if not PARSE_FOLLOWCONTROL then Exit;
          end;
        tkwDebug:
          begin
            if not Compiler.ADD_BREAKPOINT(True, Tokenizer.PasCurrent.Coordinates.Y, Tokenizer.PasCurrent.Coordinates.X) then
              Exit;
            Tokenizer.Execute;
          end;
        tkwSelf:
          begin
            if not Compiler.ADD_BREAKPOINT(False, Tokenizer.PasCurrent.Coordinates.Y,
              Tokenizer.PasCurrent.Coordinates.X) then Exit;
            if not Compiler.ADD_BLOCKBEGIN then Exit;
            if not PARSE_EXPRESSION(Value) then Exit;
            if IsLabel(Value) then
            begin
              AddError(InvalidExpression, '', '');
              Exit;
            end;
            if not Compiler.ADD_BLOCKEND then
              Exit;
          end;
      else
        AddError('Syntax error: Line: %d, Column: %d: Unknown Token', '', '');
        Exit;
      end;
    Result := True;
  end;
end;
{ @end $535774 }

{ @routine $535B90 TDSManager_PARSE_CODE }
function TDSManager.PARSE_CODE: Boolean;
const
  InvalidExpression = 'Syntax error: Line: %d, Column: %d: Invalid expression';
  SemicolonExpected = 'Syntax error: Line: %d, Column: %d: '';'' expected';
var
  HasBlock: Boolean;
  Token: TDSPasToken;
  Value: TDSBaseObject;
begin
  Result := False;
  HasBlock := Tokenizer.TestExecute(tkwBegin);
  if HasBlock and not Compiler.ADD_BLOCKBEGIN then
    Exit;
  while True do
  begin
    while Tokenizer.TestExecute(ttDlmSemicolon) do
      ;
    Token := Tokenizer.PasCurrent;
    if Token.Kind = ttName then
    begin
      if not Compiler.ADD_BREAKPOINT(False, Token.Coordinates.Y, Token.Coordinates.X) or
        not Compiler.ADD_BLOCKBEGIN or not PARSE_EXPRESSION(Value) then
        Exit;
      if IsLabel(Value) then
      begin
        AddError(InvalidExpression, '', '');
        Exit;
      end;
      if not Compiler.ADD_BLOCKEND then
        Exit;
    end
    else
      case Token.Keyword of
        tkwTry:
          if not PARSE_TRYEXCEPT then
            Exit;
        tkwBegin:
          begin
            if not PARSE_CODE then
              Exit;
            Continue;
          end;
        tkwFunction, tkwProcedure:
          begin
            if not PARSE_FUNCDEF then
              Exit;
            Continue;
          end;
        tkwArgs:
          if not Compiler.ADD_BREAKPOINT(False, Token.Coordinates.Y, Token.Coordinates.X) or
            not PARSE_ARGSDEF then
            Exit;
        tkwGlobal:
          if not Compiler.ADD_BREAKPOINT(False, Token.Coordinates.Y, Token.Coordinates.X) or
            not PARSE_GLOBALDEF then
            Exit;
        tkwVar:
          if not Compiler.ADD_BREAKPOINT(False, Token.Coordinates.Y, Token.Coordinates.X) or
            not PARSE_VARDEF then
            Exit;
        tkwConst:
          if not PARSE_CONSTDEF then
            Exit;
        tkwFor:
          if not Compiler.ADD_BREAKPOINT(False, Token.Coordinates.Y, Token.Coordinates.X) or
            not PARSE_FOR then
            Exit;
        tkwRepeat:
          if not Compiler.ADD_BREAKPOINT(False, Token.Coordinates.Y, Token.Coordinates.X) or
            not PARSE_REPEAT then
            Exit;
        tkwWhile:
          if not Compiler.ADD_BREAKPOINT(False, Token.Coordinates.Y, Token.Coordinates.X) or
            not PARSE_WHILE then
            Exit;
        tkwIf:
          if not Compiler.ADD_BREAKPOINT(False, Token.Coordinates.Y, Token.Coordinates.X) or
            not PARSE_IF then
            Exit;
        tkwCase:
          if not Compiler.ADD_BREAKPOINT(False, Token.Coordinates.Y, Token.Coordinates.X) or
            not PARSE_CASE then
            Exit;
        tkwSelf:
          begin
            if not Compiler.ADD_BREAKPOINT(False, Token.Coordinates.Y, Token.Coordinates.X) or
              not Compiler.ADD_BLOCKBEGIN or not PARSE_EXPRESSION(Value) then
              Exit;
            if IsLabel(Value) then
            begin
              AddError(InvalidExpression, '', '');
              Exit;
            end;
            if not Compiler.ADD_BLOCKEND then
              Exit;
          end;
        tkwExit, tkwBreak, tkwContinue:
          if not Compiler.ADD_BREAKPOINT(False, Token.Coordinates.Y, Token.Coordinates.X) or
            not PARSE_FOLLOWCONTROL then
            Exit;
        tkwDebug:
          begin
            if not Compiler.ADD_BREAKPOINT(True, Token.Coordinates.Y, Token.Coordinates.X) then
              Exit;
            Tokenizer.Execute;
          end;
        tkwType:
          if not PARSE_TYPEDEF then
            Exit;
      else
        Break;
      end;
    if not PARSE_ISSEMICOLON then
    begin
      AddError(SemicolonExpected, '', '');
      Exit;
    end;
  end;
  if HasBlock then
  begin
    if not Tokenizer.TestExecute(tkwEnd) or not Compiler.ADD_BLOCKEND then
      Exit;
    if not PARSE_ISSEMICOLON then
    begin
      AddError(SemicolonExpected, '', '');
      Exit;
    end;
  end;
  Result := True;
end;
{ @end $535B90 }

{ @routine $536038 TDSManager_PARSE_CONSTDEF }
function TDSManager.PARSE_CONSTDEF: Boolean;
var
  Name: AnsiString;
  DeclaredType, ValueType: TDSTypeBase;
  Value: Variant;
begin
  Result := False;
  if Tokenizer.TestExecute(tkwConst) then
  begin
    if not Tokenizer.TestExecute(ttName) then
    begin
      AddError('Syntax error: Line: %d, Column: %d: Name expected', '', '');
      Exit;
    end;
    Name := Tokenizer.PasPrevious.Text;
    DeclaredType := nil;
    if Tokenizer.TestExecute(ttDlmColon) then
    begin
      DeclaredType := Parse_ReadTypeName(Tokenizer, Compiler.RootObject, '');
      if DeclaredType = nil then
      begin
        AddError(InvalidType, '', '');
        Exit;
      end;
    end;
    if not Tokenizer.TestExecute(ttDlmEque) then
    begin
      AddError('Syntax error: Line: %d, Column: %d: Expression expected', '', '');
      Exit;
    end;
    if not Parse_ConstExpression(Tokenizer, Compiler.RootObject, ValueType, Value) then
    begin
      AddError('Syntax error: Line: %d, Column: %d: Invalid expression', '', '');
      Exit;
    end;
    if DeclaredType <> nil then
    begin
      if not DeclaredType.IsAssignable(ValueType) then
      begin
        AddError(InvalidType, '', '');
        Exit;
      end;
      ValueType := DeclaredType;
    end;
    if Compiler.RootObject.CreateConstant(Name, [dsoOptimization], ValueType, Value) = nil then
    begin
      AddError('Syntax error: Line: %d, Column: %d: Name redeclaration', '', '');
      Exit;
    end;
    Result := True;
  end;
end;
{ @end $536038 }

{ @routine $5362FC TDSManager_PARSE_FOR }
function TDSManager.PARSE_FOR: Boolean;
const
  InvalidLoopDeclaration = 'Syntax error: Line: %d, Column: %d: Invalid loop declaration';
  ExpectedSemicolon = 'Syntax error: Line: %d, Column: %d: '';'' expected';
var
  InitialValue, Control, Bound: TDSBaseObject;
  TestLabel, ContinueLabel, BodyLabel, ExitLabel: TDSLabel;
  Ascending: Boolean;
  Name: AnsiString;
begin
  Result := False;
  if not Tokenizer.TestExecute(tkwFor) then
    Exit;
  TestLabel := Compiler.CreateLabel;
  ContinueLabel := Compiler.CreateLabel;
  BodyLabel := Compiler.CreateLabel;
  ExitLabel := nil;
  if Tokenizer.TestExecute(ttDlmBracketLeft) then
  begin
    if not Tokenizer.TestExecute(ttName) then
    begin
      AddError('Syntax error: Line: %d, Column: %d: Name expected', '', '');
      Exit;
    end;
    Name := Tokenizer.PasPrevious.Text;
    if not Tokenizer.TestExecute(ttDlmBracketRight) then
    begin
      AddError('Syntax error: Line: %d, Column: %d: '']'' expected', '', '');
      Exit;
    end;
  end;
  if Tokenizer.TestExecute(ttDlmParanthesisLeft) then
  begin
    if not Tokenizer.TestExecute(ttDlmSemicolon) then
    begin
      repeat
        if (Tokenizer.PasCurrent.Kind = ttName) or (Tokenizer.PasCurrent.Keyword = tkwSelf) then
        begin
          if not Compiler.ADD_BLOCKBEGIN or not PARSE_EXPRESSION(Control) or
            not Compiler.ADD_BLOCKEND then
            Exit;
        end
        else
        begin
          if Tokenizer.PasCurrent.Keyword = tkwArgs then
          begin
            if not PARSE_ARGSDEF then
              Exit;
          end
          else if Tokenizer.PasCurrent.Keyword = tkwGlobal then
          begin
            if not PARSE_GLOBALDEF then
              Exit;
          end
          else if Tokenizer.PasCurrent.Keyword = tkwVar then
          begin
            if not PARSE_VARDEF then
              Exit;
          end
          else if Tokenizer.PasCurrent.Keyword = tkwConst then
          begin
            if not PARSE_CONSTDEF then
              Exit;
          end
          else
          begin
            AddError(InvalidLoopDeclaration, '', '');
            Exit;
          end;
        end;
      until not Tokenizer.TestExecute(ttDlmComma);
      if not Tokenizer.TestExecute(ttDlmSemicolon) then
      begin
        AddError(ExpectedSemicolon, '', '');
        Exit;
      end;
    end;
    if not Compiler.SetLabel(TestLabel) then
      Exit;
    if not Tokenizer.TestExecute(ttDlmSemicolon) then
    begin
      if not Compiler.ADD_BLOCKBEGIN or not PARSE_EXPRESSION(Bound) then
        Exit;
      if IsLabel(Bound) then
        ExitLabel := TDSLabel(Bound)
      else if IsBooleanData(Bound) then
      begin
        ExitLabel := Compiler.CreateLabel;
        if IsConst(Bound) then
        begin
          if not TDSConstant(Bound).BooleanValue and not Compiler.ADD_JUMP(ExitLabel) then
            Exit;
        end
        else if not Compiler.ADD_CMPEQUE(TDSBaseDataObject(Bound),
          Compiler.CreateTmpConstant(False, BuiltInOrignTypeBool), ExitLabel) then
          Exit;
      end
      else
      begin
        AddError('Syntax error: Line: %d, Column: %d: Expression expected', '', '');
        Exit;
      end;
      if not Compiler.ADD_BLOCKEND then
        Exit;
      if not Tokenizer.TestExecute(ttDlmSemicolon) then
      begin
        AddError(ExpectedSemicolon, '', '');
        Exit;
      end;
    end;
    if ExitLabel = nil then
      ExitLabel := Compiler.CreateLabel;
    if not Compiler.ADD_JUMP(BodyLabel) or not Compiler.SetLabel(ContinueLabel) then
      Exit;
    if not Tokenizer.TestExecute(ttDlmParanthesisRight) then
    begin
      repeat
        if (Tokenizer.PasCurrent.Kind = ttName) or (Tokenizer.PasCurrent.Keyword = tkwSelf) then
        begin
          if not Compiler.ADD_BLOCKBEGIN or not PARSE_EXPRESSION(Control) or
            not Compiler.ADD_BLOCKEND then
            Exit;
        end
        else
        begin
          AddError(InvalidLoopDeclaration, '', '');
          Exit;
        end;
      until not Tokenizer.TestExecute(ttDlmComma);
      if not Tokenizer.TestExecute(ttDlmParanthesisRight) then
      begin
        AddError(ExpectedSemicolon, '', '');
        Exit;
      end;
    end;
    if not Compiler.ADD_JUMP(TestLabel) then
      Exit;
    if not Tokenizer.TestExecute(tkwDo) then
    begin
      AddError(InvalidLoopDeclaration, '', '');
      Exit;
    end;
    if not (Compiler.SetLabel(BodyLabel) and Compiler.ADD_BEGINLOOP(Name, ContinueLabel, ExitLabel) and
      PARSE_CODELINE and Compiler.ADD_ENDLOOP and Compiler.ADD_JUMP(ContinueLabel) and Compiler.SetLabel(ExitLabel)) then
      Exit;
  end
  else
  begin
    ExitLabel := Compiler.CreateLabel;
    if (Tokenizer.PasCurrent.Kind = ttName) or (Tokenizer.PasCurrent.Keyword = tkwSelf) then
    begin
      Control := Compiler.RootObject.GetVarByName(Tokenizer.PasCurrent.Text);
      if not IsVariable(Control) then
      begin
        AddError('Syntax error: Line: %d, Column: %d: Variable expected', '', '');
        Exit;
      end;
      if TDSBaseDataObject(Control).ValueType.TypeKind <> dstcInteger then
      begin
        AddError('Syntax error: Line: %d, Column: %d: Integer type expected', '', '');
        Exit;
      end;
      if not Compiler.ADD_BLOCKBEGIN or not PARSE_EXPRESSION(InitialValue) or not Compiler.ADD_BLOCKEND then
        Exit;
    end
    else
    begin
      AddError(InvalidLoopDeclaration, '', '');
      Exit;
    end;
    if Tokenizer.TestExecute(tkwTo) then
      Ascending := True
    else if Tokenizer.TestExecute(tkwDownTo) then
      Ascending := False
    else
    begin
      AddError(InvalidLoopDeclaration, '', '');
      Exit;
    end;
    if not Compiler.ADD_JUMP(TestLabel) or not Compiler.SetLabel(ContinueLabel) then
      Exit;
    if Ascending then
    begin
      if not Compiler.ADD_ADD(TDSBaseDataObject(Control), Compiler.CreateTmpConstant(1, BuiltInOrignTypeInteger)) then
        Exit;
    end
    else if not Compiler.ADD_SUB(TDSBaseDataObject(Control),
      Compiler.CreateTmpConstant(1, BuiltInOrignTypeInteger)) then
      Exit;
    if not Compiler.ADD_MOVE(TDSBaseDataObject(Control), TDSBaseDataObject(Compiler.ExpressionResult)) or
      not Compiler.SetLabel(TestLabel) or not Compiler.ADD_BLOCKBEGIN or not PARSE_EXPRESSION(Bound) then
      Exit;
    if IsLabel(Bound) then
    begin
      if not Compiler.ADD_LABELTOVARIABLE(TDSLabel(Bound)) then
        Exit;
      Bound := Compiler.ExpressionResult;
    end;
    if not IsData(Bound) or
      not TDSBaseDataObject(Control).ValueType.IsAssignable(TDSBaseDataObject(Bound).ValueType) then
    begin
      AddError(InvalidLoopDeclaration, '', '');
      Exit;
    end;
    if Ascending then
    begin
      if not Compiler.ADD_CMPMORE(TDSBaseDataObject(Control), TDSBaseDataObject(Bound), ExitLabel) then
        Exit;
    end
    else if not Compiler.ADD_CMPLESS(TDSBaseDataObject(Control), TDSBaseDataObject(Bound), ExitLabel) then
      Exit;
    if not Compiler.ADD_BLOCKEND then
      Exit;
    if not Tokenizer.TestExecute(tkwDo) then
    begin
      AddError(InvalidLoopDeclaration, '', '');
      Exit;
    end;
    if not (Compiler.SetLabel(BodyLabel) and Compiler.ADD_BEGINLOOP(Name, ContinueLabel, ExitLabel) and
      PARSE_CODELINE and Compiler.ADD_ENDLOOP and Compiler.ADD_JUMP(ContinueLabel) and Compiler.SetLabel(ExitLabel)) then
      Exit;
  end;
  Result := True;
end;
{ @end $5362FC }

function TDSManager.Ignore_Code: Boolean;
var
  Depth: Integer;
begin
  Result := False;
  Depth := 0;
  repeat
    Tokenizer.Execute;
    if Tokenizer.PasCurrent.Kind = ttEOF then Exit;
    case Tokenizer.PasCurrent.Keyword of
      tkwCase, tkwBegin, tkwTry, tkwType, tkwRecord, tkwClass: Depth := Depth + 1;
      tkwEnd: Depth := Depth - 1;
    else
      Continue;
    end;
    if Depth = 0 then
    begin
      Tokenizer.Execute;
      Result := True;
      Exit;
    end;
  until False;
end;

{ @routine $536C4C TDSManager_PARSE_TYPEDEF }
function TDSManager.PARSE_TYPEDEF: Boolean;
const
  NameRedeclaration = 'Syntax error: Line: %d, Column: %d: Name redeclaration';
  InvalidTypeDeclaration = 'Syntax error: Line: %d, Column: %d: Invalid type declaraion';
var
  TypeName_: AnsiString;
  Alignment: TDSTypePackedSize;
  Existing: TDSTypeBase;
  Definition: TDSTypeCompileBase;
  Members: TDSList;
  Index: Integer;
  Visibility: TDSOption;
  Member: TDSVariableInfo;
  Symbol: TDSBaseObject;
  Method: TDSFunction;
begin
  Result := False;
  if not Tokenizer.TestExecute(tkwType) or not Tokenizer.TestExecute(ttName) then Exit;
  TypeName_ := Tokenizer.PasPrevious.Text;
  Existing := Compiler.RootObject.GetTypeByName(TypeName_);
  if (Existing <> nil) and not AllowTypeRedefinition then
  begin
    AddError(NameRedeclaration, '', '');
    Exit;
  end;
  Symbol := nil;
  if not Tokenizer.TestExecute(ttDlmEque) then
  begin
    AddError(InvalidTypeDeclaration, '', '');
    Exit;
  end;
  Alignment := dstPackedSize4;
  if Tokenizer.TestExecute(tkwPacked) then
    if Tokenizer.TestExecute(ttDlmParanthesisLeft) then
    begin
      if not Tokenizer.TestExecute(ttInteger) then
      begin
        AddError('Syntax error: Line: %d, Column: %d: Align size expected', '', '');
        Exit;
      end;
      Alignment := DSTypePackedBytesToSize(Tokenizer.PasPrevious.IntValue);
      if Alignment = dstPackedSizeError then
      begin
        AddError('Syntax error: Line: %d, Column: %d: Invalid packe size', '', '');
        Exit;
      end;
      if not Tokenizer.TestExecute(ttDlmParanthesisRight) then
      begin
        AddError('Syntax error: Line: %d, Column: %d: '')'' expected', '', '');
        Exit;
      end;
    end
    else Alignment := dstPackedSize1;
  if Tokenizer.TestExecute(tkwClass) or Tokenizer.TestExecute(tkwRecord) then
  begin
    if Existing = nil then
      Definition := TDSTypeCompileBase(Compiler.RootObject.CreateClassType(TypeName_, [], Alignment, nil))
    else
    begin
      Definition := TDSTypeCompileBase(Existing);
      Definition.CompileContext := nil;
    end;
    if Definition = nil then Exit;
    Visibility := dsoVisPublic;
    Members := TDSList.Create;
    if Compiler.BeginProgram(Definition, Tokenizer.Source) then
    begin
      repeat
        Members.Clean;
        if not Parse_ReadNamesList(Tokenizer, Members, Definition,
          [tkwFunction, tkwProcedure, tkwConstructor, tkwDestructor, tkwEnd, tkwType, tkwPrivate, tkwProtected, tkwPublic], [ttDlmEque]) then
        begin
          AddError(InvalidTypeDeclaration, '', '');
          Break;
        end;
        Result := True;
        for Index := 0 to Members.Count - 1 do
        begin
          Result := False;
          Member := TDSVariableInfo(Members.Get(Index));
          if Member.Name = '' then Break;
          Symbol := Definition.GetLocalObjectByName(Member.Name);
          if (Symbol <> nil) and not AllowTypeRedefinition then
          begin
            AddError(NameRedeclaration, '', '');
            Break;
          end;
          if Symbol = nil then
            if dsoConst in Member.Flags then
            begin
              if Member.InitialValue = Unassigned then
              begin
                AddError('Syntax error: Line: %d, Column: %d: Expression expected', '', '');
                Break;
              end;
              Symbol := Definition.CreateConstant(Member.Name, Member.Flags + [Visibility],
                Member.InitialValueType, Member.InitialValue);
            end
            else
              Symbol := Definition.CreateVariable(Member.Name, Member.Flags + [Visibility],
                Member.ValueType, Member.Indirection, Member.Location);
          if Symbol = nil then
          begin
            AddError('Syntax error: Line: %d, Column: %d: Unknown error category', '', '');
            Break;
          end;
          Result := True;
        end;
        if not Result then Break;
        Result := False;
        if Tokenizer.TestExecute(tkwPublic) then Visibility := dsoVisPublic
        else if Tokenizer.TestExecute(tkwPrivate) then Visibility := dsoVisPrivate
        else if Tokenizer.TestExecute(tkwProtected) then Visibility := dsoVisProtected;
        if Tokenizer.PasCurrent.Keyword in [tkwFunction..tkwDestructor] then
        begin
          if dsoSizeClose in Definition.Flags then
          begin
            Definition.Flags := Definition.Flags - [dsoSizeClose];
            if Tokenizer.PasCurrent.Keyword in [tkwConstructor, tkwDestructor] then
            begin
              if Tokenizer.PasCurrent.Keyword in [tkwConstructor] then
                Method := Definition.GetConstructorByName(Tokenizer.PasLookahead.Text)
              else Method := Definition.GetDestructorByName(Tokenizer.PasLookahead.Text);
              if Method <> nil then
              begin
                Definition.RemoveSpecial(Method);
                Method.Destroy;
              end;
            end
            else
            begin
              Method := Definition.GetFuncByName(Tokenizer.PasLookahead.Text);
              if Method <> nil then
              begin
                Definition.RemoveFunction(Method);
                Method.Destroy;
              end;
            end;
            if not PARSE_FUNCDEF then Break;
            Definition.Flags := Definition.Flags + [dsoSizeClose];
          end
          else if not PARSE_FUNCDEF then Break;
        end
        else if Tokenizer.PasCurrent.Keyword = tkwType then
          if not PARSE_TYPEDEF then Break;
        Result := Tokenizer.TestExecute(tkwEnd);
      until Result;
      if Result then
      begin
        Definition.EditClose;
        Result := Compiler.EndProgram;
      end;
    end;
    if not Result then
    begin
      AddError(InvalidTypeDeclaration, '', '');
      Definition.Free;
    end;
    Members.CleanFree;
  end
  else
  begin
    if Tokenizer.PasCurrent.Keyword = tkwArray then
    begin
      if Existing = nil then
        Existing := Parse_ReadTypeName(Tokenizer, Compiler.RootObject, TypeName_);
      if Existing <> nil then
      begin
        Result := True;
        Exit;
      end;
    end;
    AddError(InvalidTypeDeclaration, '', '');
    Result := False;
  end;
end;
{ @end $536C4C }

{ @routine $537364 TDSManager_PARSE_IF }
function TDSManager.PARSE_IF: Boolean;
var
  FalseLabel: TDSLabel;
  Value: TDSBaseObject;
  ExitLabel: TDSLabel;
begin
  Result := False;
  if Tokenizer.TestExecute(tkwIf) then
  begin
    ExitLabel := Compiler.CreateLabel;
    if not Compiler.ADD_BLOCKBEGIN or not PARSE_EXPRESSION(Value) then
      Exit;
    if IsLabel(Value) then
      FalseLabel := TDSLabel(Value)
    else if IsBooleanData(Value) then
    begin
      FalseLabel := Compiler.CreateLabel;
      if IsConst(Value) then
      begin
        if not TDSConstant(Value).BooleanValue and not Compiler.ADD_JUMP(FalseLabel) then
          Exit;
      end
      else if not Compiler.ADD_CMPEQUE(TDSBaseDataObject(Value),
        Compiler.CreateTmpConstant(False, BuiltInOrignTypeBool), FalseLabel) then
        Exit;
    end
    else
    begin
      AddError('Syntax error: Line: %d, Column: %d: Expression expected', '', '');
      Exit;
    end;
    if Compiler.ADD_BLOCKEND and Tokenizer.TestExecute(tkwThen) and PARSE_CODELINE and
      Compiler.ADD_JUMP(ExitLabel) and Compiler.SetLabel(FalseLabel) and
      (not Tokenizer.TestExecute(tkwElse) or PARSE_CODELINE) and Compiler.SetLabel(ExitLabel) then
      Result := True;
  end;
end;
{ @end $537364 }

{ @routine $537534 TDSManager_PARSE_REPEAT }
function TDSManager.PARSE_REPEAT: Boolean;
var
  Value: TDSBaseObject;
  ContinueLabel, BodyLabel, ExitLabel: TDSLabel;
  Name: AnsiString;
begin
  Result := False;
  if Tokenizer.TestExecute(tkwRepeat) then
  begin
    if Tokenizer.TestExecute(ttDlmBracketLeft) then
    begin
      if not Tokenizer.TestExecute(ttName) then
      begin
        AddError('Syntax error: Line: %d, Column: %d: Invalid loop declaration', '', '');
        Exit;
      end;
      Name := Tokenizer.PasPrevious.Text;
      if not Tokenizer.TestExecute(ttDlmBracketRight) then
      begin
        AddError('Syntax error: Line: %d, Column: %d: '']'' expected', '', '');
        Exit;
      end;
    end;
    ContinueLabel := Compiler.CreateLabel;
    BodyLabel := Compiler.CreateLabel;
    ExitLabel := Compiler.CreateLabel;
    if not Compiler.SetLabel(BodyLabel) or not Compiler.ADD_BEGINLOOP(Name, ContinueLabel, ExitLabel) or
      not PARSE_CODE or not Compiler.ADD_ENDLOOP or not Tokenizer.TestExecute(tkwUntil) or
      not Compiler.SetLabel(ContinueLabel) or not Compiler.ADD_BLOCKBEGIN or not PARSE_EXPRESSION(Value) then
      Exit;
    if IsLabel(Value) then
    begin
      if not Compiler.ADD_JUMP(ExitLabel) or not Compiler.SetLabel(TDSLabel(Value)) then
        Exit;
    end
    else if IsBooleanData(Value) then
    begin
      if IsConst(Value) then
      begin
        if TDSConstant(Value).BooleanValue and not Compiler.ADD_JUMP(ExitLabel) then
          Exit;
      end
      else if not Compiler.ADD_CMPNOTEQUE(TDSBaseDataObject(Value),
        Compiler.CreateTmpConstant(False, BuiltInOrignTypeBool), ExitLabel) then
        Exit;
    end
    else
    begin
      AddError('Syntax error: Line: %d, Column: %d: Expression expected', '', '');
      Exit;
    end;
    if Compiler.ADD_BLOCKEND and Compiler.ADD_JUMP(BodyLabel) and Compiler.SetLabel(ExitLabel) then
      Result := True;
  end;
end;
{ @end $537534 }

{ @routine $537844 TDSManager_PARSE_FUNCDEF }
function TDSManager.PARSE_FUNCDEF: Boolean;
var
  Name: AnsiString;
  Arguments: TDSList;
  Index: Integer;
  Kind: TDSFunctionMode;
  Argument: TDSVariableInfo;
  ReturnType: TDSTypeBase;
begin
  Result := False;
  Arguments := TDSList.Create;
  ReturnType := nil;
  Kind := dsfmError;
  Name := '';
  while True do
  begin
    if Tokenizer.TestExecute(tkwFunction) then
      Kind := dsfmFunction
    else if Tokenizer.TestExecute(tkwProcedure) then
      Kind := dsfmProcedure
    else if Tokenizer.TestExecute(tkwConstructor) then
      Kind := dsfmConstructor
    else if Tokenizer.TestExecute(tkwDestructor) then
      Kind := dsfmDestructor
    else
      Break;
    if not (Tokenizer.TestExecute(ttName) or Tokenizer.TestExecute(ttDlmAssign) or Tokenizer.TestExecute(ttDlmEque) or Tokenizer.TestExecute(ttDlmNotEque) or
      Tokenizer.TestExecute(ttDlmLess) or Tokenizer.TestExecute(ttDlmMore) or Tokenizer.TestExecute(ttDlmLessEque) or Tokenizer.TestExecute(ttDlmMoreEque) or
      Tokenizer.TestExecute(ttDlmBracketLeft) or Tokenizer.TestExecute(ttDlmBracketRight) or Tokenizer.TestExecute(ttDlmMul) or Tokenizer.TestExecute(ttDlmDiv) or
      Tokenizer.TestExecute(ttDlmAdd) or Tokenizer.TestExecute(ttDlmSub)) then Break;
    Name := Tokenizer.PasPrevious.Text;
    if not (Kind in [dsfmConstructor, dsfmDestructor]) then
    begin
      if Tokenizer.TestExecute(ttDlmParanthesisLeft) then
        if not Tokenizer.TestExecute(ttDlmParanthesisRight) then
        begin
          if not Parse_ReadNamesList(Tokenizer, Arguments, Compiler.RootObject, [], []) then
          begin
            AddError(InvalidArgument, '', '');
            Break;
          end;
          if not Tokenizer.TestExecute(ttDlmParanthesisRight) then
          begin
            AddError('Syntax error: Line: %d, Column: %d: '')'' expected', '', '');
            Break;
          end;
        end;
      if Kind = dsfmFunction then
      begin
        if not Tokenizer.TestExecute(ttDlmColon) then
        begin
          AddError(InvalidType, '', '');
          Break;
        end;
        ReturnType := Parse_ReadTypeName(Tokenizer, Compiler.RootObject, '');
        if ReturnType = nil then
        begin
          AddError(InvalidType, '', '');
          Break;
        end;
      end
      else
        ReturnType := nil;
    end;
    if not Compiler.BeginSubProgram(Name, ReturnType, Kind) then Break;
    Result := True;
    for Index := 0 to Arguments.Count - 1 do
    begin
      Argument := TDSVariableInfo(Arguments.Get(Index));
      Result := Compiler.RootObject.CreateVariable(Argument.Name, Argument.Flags + [dsoArgument],
        Argument.ValueType, Argument.Indirection, Argument.Location) <> nil;
      if not Result then
      begin
        AddError(InvalidArgument, '', '');
        Break;
      end;
    end;
    if not Result then Break;
    Result := False;
    if not Tokenizer.TestExecute(ttDlmSemicolon) then Break;
    if Tokenizer.PasCurrent.Keyword <> tkwBegin then
    begin
      AddError('Syntax error: Line: %d, Column: %d: ''begin'' expected', '', '');
      Break;
    end;
    Result := PARSE_CODE;
    if Result then Result := Compiler.EndSubProgram;
    Break;
  end;
  Arguments.CleanFree;
end;
{ @end $537844 }

{ @routine $537CB4 TDSManager_PARSE_ARGSDEF }
function TDSManager.PARSE_ARGSDEF: Boolean;
var
  Names: TStringList;
  ArgumentType: TDSTypeBase;
  I: Integer;
  Argument: TDSVariableInfo;
  DefaultValue: Variant;
  InitialType: TDSTypeBase;
begin
  Result := Tokenizer.TestExecute(tkwArgs);
  Names := TStringList.Create;
  while Result do
  begin
    repeat
      Result := Tokenizer.TestExecute(ttName);
      if Result then Names.Add(Tokenizer.PasPrevious.Text);
    until not (Result and Tokenizer.TestExecute(ttDlmComma));
    if Result = False then Break;
    Result := False;
    if not Tokenizer.TestExecute(ttDlmColon) then
    begin
      AddError(InvalidType, '', '');
      Break;
    end;
    ArgumentType := Parse_ReadTypeName(Tokenizer, Compiler.RootObject, '');
    if ArgumentType = nil then
    begin
      AddError(InvalidType, '', '');
      Break;
    end;
    Result := True;
    for I := Names.Count - 1 downto 0 do
    begin
      if GetVarByName(Names[I]) <> nil then
      begin
        AddError(InvalidArgument, Names[I], '');
        Result := False;
        Break;
      end;
      Argument := TDSVariableInfo.Create;
      Argument.Name := Names[I];
      Argument.Flags := [dsoReference];
      Argument.Location := Tokenizer.PasPrevious.Coordinates;
      Names.Objects[I] := Argument;
    end;
    if Result = False then Break;
    Result := False;
    DefaultValue := Unassigned;
    InitialType := nil;
    if Tokenizer.TestExecute(ttDlmEque) then
    begin
      if not Parse_ConstExpression(Tokenizer, Compiler.RootObject, InitialType, DefaultValue) then
      begin
        AddError('Syntax error: Line: %d, Column: %d: Invalid expression', '', '');
        Break;
      end;
      if not ArgumentType.IsAssignable(InitialType) then
      begin
        AddError(InvalidType, '', '');
        Break;
      end;
    end;
    for I := Names.Count - 1 downto 0 do
      with TDSVariableInfo(Names.Objects[I]) do
      begin
        ValueType := ArgumentType;
        InitialValue := DefaultValue;
        InitialValueType := InitialType;
      end;
    Result := True;
    for I := 0 to Names.Count - 1 do
    begin
      Argument := TDSVariableInfo(Names.Objects[I]);
      Result := Compiler.RootObject.CreateVariable(Argument.Name, Argument.Flags + [dsoArgument],
        Argument.ValueType, Argument.Indirection, Argument.Location) <> nil;
      if not Result then
      begin
        AddError(InvalidArgument, '', '');
        Break;
      end;
    end;
    Break;
  end;
  Names.Free;
end;
{ @end $537CB4 }

{ @routine $5380A0 TDSManager_PARSE_GLOBALDEF }
function TDSManager.PARSE_GLOBALDEF: Boolean;
var
  Names: TStringList;
  ValueType: TDSTypeBase;
  I: Integer;
  Variable_: TDSVariable;
  Value: TDSBaseObject;
  Storage: Pointer;
  {$IFDEF FPC}{$IFNDEF LINUX}
  AllocSize: Integer;
  {$ENDIF}{$ENDIF}
begin
  Result := Tokenizer.TestExecute(tkwGlobal);
  Names := TStringList.Create;
  while Result do
  begin
    repeat
      Result := Tokenizer.TestExecute(ttName);
      if Result then Names.Add(Tokenizer.PasPrevious.Text);
    until not (Result and Tokenizer.TestExecute(ttDlmComma));
    if Result = False then Break;
    Result := False;
    if not Tokenizer.TestExecute(ttDlmColon) then Break;
    ValueType := Parse_ReadTypeName(Tokenizer, Compiler.RootObject, '');
    if ValueType = nil then
    begin
      AddError(InvalidType, '', '');
      Break;
    end;
    Result := True;
    for I := Names.Count - 1 downto 0 do
    begin
      Variable_ := GetVarByName(Names[I]);
      if Variable_ = nil then
      begin
        {$IFDEF FPC}{$IFNDEF LINUX}
        AllocSize := ValueType.GetSize;
        // Allocate one zeroed trailing guard element for global static arrays so
        // vanilla script off-by-one loops (e.g. hotkeysettings.inc:170 scanning
        // gTmpHotkeyArray[0..gc_settings_maxhotkeycount]) read empty slots instead
        // of dereferencing heap metadata as an AnsiString and raising AV.
        if IsArrayType(ValueType) and (TDSTypeArray(ValueType).ElementType <> nil) then
          Inc(AllocSize, TDSTypeArray(ValueType).ElementType.GetSize);
        GetMem(Storage, AllocSize);
        FillChar(Storage^, AllocSize, 0);
        {$ELSE}
        GetMem(Storage, ValueType.GetSize);
        FillChar(Storage^, ValueType.GetSize, 0);
        {$ENDIF}{$ELSE}
        GetMem(Storage, ValueType.GetSize);
        FillChar(Storage^, ValueType.GetSize, 0);
        {$ENDIF}
        Variable_ := CreateVariable(Names[I], ValueType, Storage);
      end;
      if Variable_ = nil then
      begin
        FreeMem(Storage);
        AddError('Syntax error: Line: %d, Column: %d: Can''t create variable %s', Names[I], '');
        Result := False;
        Break;
      end;
      Names.Objects[I] := Variable_;
    end;
    if Result = False then Break;
    Result := False;
    if Tokenizer.TestExecute(ttDlmEque) then
    begin
      if not Compiler.ADD_BLOCKBEGIN or not PARSE_EXPRESSION(Value) then Break;
      if IsLabel(Value) then
      begin
        if not Compiler.ADD_LABELTOVARIABLE(TDSLabel(Value)) then Break;
        Value := Compiler.ExpressionResult;
      end;
      Result := True;
      for I := Names.Count - 1 downto 0 do
      begin
        Variable_ := TDSVariable(Names.Objects[I]);
        if not Compiler.ADD_MOVE(Variable_, TDSBaseDataObject(Value)) then
        begin
          Result := False;
          Break;
        end;
      end;
      if Result = False then Break;
      Result := False;
      if not Compiler.ADD_BLOCKEND then Break;
    end;
    Result := True;
    Break;
  end;
  Names.Free;
end;
{ @end $5380A0 }

{ @routine $5383B0 TDSManager_PARSE_VARDEF }
function TDSManager.PARSE_VARDEF: Boolean;
var
  Names: TStringList;
  ValueType: TDSTypeBase;
  I: Integer;
  Variable_: TDSVariable;
  Value: TDSBaseObject;
begin
  Result := Tokenizer.TestExecute(tkwVar);
  Names := TStringList.Create;
  while Result do
  begin
    repeat
      Result := Tokenizer.TestExecute(ttName);
      if Result then Names.Add(Tokenizer.PasPrevious.Text);
    until not (Result and Tokenizer.TestExecute(ttDlmComma));
    if Result = False then Break;
    Result := False;
    if not Tokenizer.TestExecute(ttDlmColon) then
    begin
      AddError(InvalidType, '', '');
      Break;
    end;
    ValueType := Parse_ReadTypeName(Tokenizer, Compiler.RootObject, '');
    if ValueType = nil then
    begin
      AddError(InvalidType, '', '');
      Break;
    end;
    Result := True;
    for I := Names.Count - 1 downto 0 do
    begin
      Variable_ := Compiler.CreateVariable(Names[I], [], ValueType, 0,
        Tokenizer.PasPrevious.Coordinates);
      if Variable_ = nil then
      begin
        AddError('Syntax error: Line: %d, Column: %d: Can''t create variable %s', Names[I], '');
        Result := False;
        Break;
      end;
      Names.Objects[I] := Variable_;
    end;
    if Result = False then Break;
    Result := False;
    if Tokenizer.TestExecute(ttDlmEque) then
    begin
      if not Compiler.ADD_BLOCKBEGIN or not PARSE_EXPRESSION(Value) then Break;
      if IsLabel(Value) then
      begin
        if not Compiler.ADD_LABELTOVARIABLE(TDSLabel(Value)) then Break;
        Value := Compiler.ExpressionResult;
      end;
      Result := True;
      for I := Names.Count - 1 downto 0 do
      begin
        Variable_ := TDSVariable(Names.Objects[I]);
        if not Compiler.ADD_MOVE(Variable_, TDSBaseDataObject(Value)) then
        begin
          Result := False;
          Break;
        end;
      end;
      if Result = False then Break;
      Result := False;
      if not Compiler.ADD_BLOCKEND then Break;
    end;
    Result := True;
    Break;
  end;
  Names.Free;
end;
{ @end $5383B0 }

{ @routine $538690 TDSManager_PARSE_WHILE }
function TDSManager.PARSE_WHILE: Boolean;
const
  InvalidLoopDeclaration = 'Syntax error: Line: %d, Column: %d: Invalid loop declaration';
var
  Value: TDSBaseObject;
  ContinueLabel, BodyLabel, ExitLabel: TDSLabel;
  Name: AnsiString;
begin
  Result := False;
  if Tokenizer.TestExecute(tkwWhile) then
  begin
    if Tokenizer.TestExecute(ttDlmBracketLeft) then
    begin
      if not Tokenizer.TestExecute(ttName) then
      begin
        AddError(InvalidLoopDeclaration, '', '');
        Exit;
      end;
      Name := Tokenizer.PasPrevious.Text;
      if not Tokenizer.TestExecute(ttDlmBracketRight) then
      begin
        AddError('Syntax error: Line: %d, Column: %d: '']'' expected', '', '');
        Exit;
      end;
    end;
    ContinueLabel := Compiler.CreateLabel;
    BodyLabel := Compiler.CreateLabel;
    if not Compiler.SetLabel(ContinueLabel) or not Compiler.ADD_BLOCKBEGIN or not PARSE_EXPRESSION(Value) then
      Exit;
    if IsLabel(Value) then
      ExitLabel := TDSLabel(Value)
    else if IsBooleanData(Value) then
    begin
      ExitLabel := Compiler.CreateLabel;
      if IsConst(Value) then
      begin
        if not TDSConstant(Value).BooleanValue and not Compiler.ADD_JUMP(ExitLabel) then
          Exit;
      end
      else if not Compiler.ADD_CMPEQUE(TDSBaseDataObject(Value),
        Compiler.CreateTmpConstant(False, BuiltInOrignTypeBool), ExitLabel) then
        Exit;
    end
    else
    begin
      AddError('Syntax error: Line: %d, Column: %d: Expression expected', '', '');
      Exit;
    end;
    if not Compiler.ADD_BLOCKEND then
      Exit;
    if ExitLabel = nil then
      ExitLabel := Compiler.CreateLabel;
    if not Tokenizer.TestExecute(tkwDo) then
    begin
      AddError(InvalidLoopDeclaration, '', '');
      Exit;
    end;
    if Compiler.SetLabel(BodyLabel) and Compiler.ADD_BEGINLOOP(Name, ContinueLabel, ExitLabel) and
      PARSE_CODELINE and Compiler.ADD_ENDLOOP and Compiler.ADD_JUMP(ContinueLabel) and Compiler.SetLabel(ExitLabel) then
      Result := True;
  end;
end;
{ @end $538690 }

{ @routine $538998 TDSManager_PARSE_ISSEMICOLON }
function TDSManager.PARSE_ISSEMICOLON: Boolean;
var
  Token: TDSPasToken;
begin
  Result := Tokenizer.TestExecute(ttDlmSemicolon);
  if not Result then
  begin
    Token := Tokenizer.PasCurrent;
    Result := (Token.Keyword in [tkwElse, tkwEnd]) or (Token.Kind = ttEOF);
  end;
end;
{ @end $538998 }

{ @routine $5389CC TDSManager_PARSE_FOLLOWCONTROL }
function TDSManager.PARSE_FOLLOWCONTROL: Boolean;
const
  UnknownLoopName = 'Syntax error: Line: %d, Column: %d: Unknown loop name';
  InvalidLoopDeclaration = 'Syntax error: Line: %d, Column: %d: Invalid loop declaration';
begin
  Result := False;
  if Tokenizer.TestExecute(tkwExit) then
  begin
    if not Compiler.ADD_EXIT then
      Exit;
  end
  else if Tokenizer.TestExecute(tkwBreak) then
  begin
    if Tokenizer.TestExecute(ttDlmParanthesisLeft) then
    begin
      if Tokenizer.TestExecute(ttName) then
      begin
        if not Compiler.ADD_LOOPBREAK(Tokenizer.PasPrevious.Text) then
        begin
          AddError(UnknownLoopName, '', '');
          Exit;
        end;
      end
      else if not Compiler.ADD_LOOPBREAK('') then
      begin
        AddError(UnknownLoopName, '', '');
        Exit;
      end;
      if not Tokenizer.TestExecute(ttDlmParanthesisRight) then
        Exit;
    end
    else if not Compiler.ADD_LOOPBREAK('') then
    begin
      AddError(UnknownLoopName, '', '');
      Exit;
    end;
  end
  else if Tokenizer.TestExecute(tkwContinue) then
  begin
    if Tokenizer.TestExecute(ttDlmParanthesisLeft) then
    begin
      if Tokenizer.TestExecute(ttName) then
      begin
        if not Compiler.ADD_LOOPCONTINUE(Tokenizer.PasPrevious.Text) then
        begin
          AddError(InvalidLoopDeclaration, '', '');
          Exit;
        end;
      end
      else if not Compiler.ADD_LOOPCONTINUE('') then
      begin
        AddError(InvalidLoopDeclaration, '', '');
        Exit;
      end;
      if not Tokenizer.TestExecute(ttDlmParanthesisRight) then
        Exit;
    end
    else if not Compiler.ADD_LOOPCONTINUE('') then
    begin
      AddError(InvalidLoopDeclaration, '', '');
      Exit;
    end;
  end
  else
    Exit;
  Result := True;
end;
{ @end $5389CC }

{ @routine $538BDC TDSManager_PARSE_TRYEXCEPT }
function TDSManager.PARSE_TRYEXCEPT: Boolean;
var
  ExitLabel: TDSLabel;
begin
  Result := False;
  if Tokenizer.TestExecute(tkwTry) and PARSE_CODE then
  begin
    if Tokenizer.TestExecute(tkwFinally) then
    begin
      if not PARSE_CODE then
        Exit;
    end
    else if Tokenizer.TestExecute(tkwExcept) then
    begin
      ExitLabel := Compiler.CreateLabel;
      if not Compiler.ADD_JUMP(ExitLabel) or not PARSE_CODE then
        Exit;
      Compiler.SetLabel(ExitLabel);
    end;
    if not Tokenizer.TestExecute(tkwEnd) then
    begin
      AddError('Syntax error: Line: %d, Column: %d: ''end'' expected', '', '');
      Exit;
    end;
    Result := True;
  end;
end;
{ @end $538BDC }

{ @routine $538CBC TDSManager_PARSE_CASE }
function TDSManager.PARSE_CASE: Boolean;
var
  ExitLabel, RunLabel, NextLabel, SkipRange: TDSLabel;
  Control, Value: TDSBaseObject;
  ArmValid: Boolean;
begin
  Result := False;
  if Tokenizer.TestExecute(tkwCase) then
  begin
    ExitLabel := Compiler.CreateLabel;
    if not Compiler.ADD_BLOCKBEGIN or not PARSE_EXPRESSION(Control) then
      Exit;
    if IsLabel(Control) then
    begin
      if not Compiler.ADD_LABELTOVARIABLE(TDSLabel(Control)) then
        Exit;
      Control := Compiler.ExpressionResult;
    end;
    if not Tokenizer.TestExecute(tkwOf) then
      Exit;
    ArmValid := True;
    while not (Tokenizer.PasCurrent.Keyword in [tkwElse, tkwEnd]) do
    begin
      RunLabel := Compiler.CreateLabel;
      NextLabel := Compiler.CreateLabel;
      ArmValid := False;
      while True do
      begin
        ArmValid := False;
        if not Compiler.ADD_BLOCKBEGIN then Exit;
        if not PARSE_EXPRESSION(Value) then Break;
        if IsLabel(Value) then
        begin
          if not Compiler.ADD_LABELTOVARIABLE(TDSLabel(Value)) then
            Exit;
          Value := Compiler.ExpressionResult;
        end;
        if Tokenizer.TestExecute(ttDlmDoubleDot) then
        begin
          SkipRange := Compiler.CreateLabel;
          if not Compiler.ADD_CMPLESS(TDSBaseDataObject(Control), TDSBaseDataObject(Value), SkipRange) then Break;
          if not Compiler.ADD_BLOCKBEGIN then Exit;
          if not PARSE_EXPRESSION(Value) then Break;
          if IsLabel(Value) then
          begin
            if not Compiler.ADD_LABELTOVARIABLE(TDSLabel(Value)) then
              Exit;
            Value := Compiler.ExpressionResult;
          end;
          if not Compiler.ADD_CMPLESSEQ(TDSBaseDataObject(Control), TDSBaseDataObject(Value), RunLabel) or
            not Compiler.SetLabel(SkipRange) then Break;
          if not Compiler.ADD_BLOCKEND then Exit;
        end
        else if not Compiler.ADD_CMPEQUE(TDSBaseDataObject(Control), TDSBaseDataObject(Value), RunLabel) then
          Break;
        if not Compiler.ADD_BLOCKEND then
          Exit;
        ArmValid := True;
        if not Tokenizer.TestExecute(ttDlmComma) then Break;
      end;
      if not ArmValid then Break;
      if not Tokenizer.TestExecute(ttDlmColon) then
        Break;
      ArmValid := False;
      if not Compiler.ADD_JUMP(NextLabel) or not Compiler.SetLabel(RunLabel) or not PARSE_CODELINE or
        not Compiler.ADD_JUMP(ExitLabel) or not Compiler.SetLabel(NextLabel) or not PARSE_ISSEMICOLON then
        Break;
      ArmValid := True;
    end;
    if not ArmValid then Exit;
    if Tokenizer.TestExecute(tkwElse) then
    begin
      if not PARSE_CODELINE then
        Exit;
      PARSE_ISSEMICOLON;
    end;
    if Tokenizer.TestExecute(tkwEnd) and Compiler.SetLabel(ExitLabel) and Compiler.ADD_BLOCKEND then
      Result := True;
  end;
end;
{ @end $538CBC }

{ @routine $538F84 TDSManager_PARSE_EXPRESSION }
function TDSManager.PARSE_EXPRESSION(var Value: TDSBaseObject): Boolean;
var
  Left: TDSBaseObject;
  Kind: TDSTokenType;
begin
  Result := PARSE_EXPRBOOLOR(Left);
  Kind := Tokenizer.PasCurrent.Kind;
  while Result and (Kind in [ttDlmAssign]) do
  begin
    Tokenizer.Execute;
    Result := False;
    if not IsVariable(Left) then
    begin
      AddError('Syntax error: Line: %d, Column: %d: Variable expected', '', '');
      Break;
    end;
    if not Compiler.ADD_BLOCKBEGIN or not PARSE_EXPRBOOLOR(Value) then
      Break;
    if IsLabel(Value) then
    begin
      if not Compiler.ADD_LABELTOVARIABLE(TDSLabel(Value)) then
        Exit;
      Value := Compiler.ExpressionResult;
    end;
    if not Compiler.ADD_MOVE(TDSBaseDataObject(Left), TDSBaseDataObject(Value)) or
      not Compiler.ADD_BLOCKEND then
      Break;
    Left := Compiler.ExpressionResult;
    Kind := Tokenizer.PasCurrent.Kind;
    Result := True;
  end;
  Value := Left;
end;
{ @end $538F84 }

{ @routine $539090 TDSManager_PARSE_EXPRBOOLAND }
function TDSManager.PARSE_EXPRBOOLAND(var Value: TDSBaseObject): Boolean;
var
  Keyword: TDSPasTokenType;
  Left: TDSBaseObject;
  Target: TDSLabel;
begin
  Result := PARSE_EXPRBOOLCMP(Left);
  Keyword := Tokenizer.PasCurrent.Keyword;
  while Result and (Keyword in [tkwAnd]) and (IsLabel(Left) or IsBooleanData(Left)) do
  begin
    Tokenizer.Execute;
    Result := False;
    if not IsLabel(Left) then
    begin
      Target := Compiler.CreateLabel;
      if IsConst(Left) then
      begin
        if not TDSConstant(Left).BooleanValue and not Compiler.ADD_JUMP(Target) then
          Break;
      end
      else if not Compiler.ADD_CMPEQUE(TDSBaseDataObject(Left),
        Compiler.CreateTmpConstant(False, BuiltInOrignTypeBool), Target) then
        Break;
      Left := Target;
    end;
    if not Compiler.ADD_BLOCKBEGIN or not PARSE_EXPRBOOLCMP(Value) or
      not Compiler.ADD_BLOCKEND then
      Break;
    if IsLabel(Value) then
    begin
      Target := Compiler.CreateLabel;
      if not Compiler.ADD_JUMP(Target) or not Compiler.SetLabel(TDSLabel(Value)) or
        not Compiler.ADD_JUMP(TDSLabel(Left)) or not Compiler.SetLabel(Target) then
        Break;
    end
    else
    begin
      if not IsBooleanData(Value) then
      begin
        AddError('Syntax error: Line: %d, Column: %d: Boolean type expected', '', '');
        Break;
      end;
      if IsConst(Value) then
      begin
        if not TDSConstant(Value).BooleanValue and not Compiler.ADD_JUMP(TDSLabel(Left)) then
          Break;
      end
      else if not Compiler.ADD_CMPEQUE(TDSBaseDataObject(Value),
        Compiler.CreateTmpConstant(False, BuiltInOrignTypeBool), TDSLabel(Left)) then
        Break;
    end;
    Keyword := Tokenizer.PasCurrent.Keyword;
    Result := True;
  end;
  Value := Left;
end;
{ @end $539090 }

{ @routine $539318 TDSManager_PARSE_EXPRBOOLOR }
function TDSManager.PARSE_EXPRBOOLOR(var Value: TDSBaseObject): Boolean;
const
  ExpectedBooleanType = 'Syntax error: Line: %d, Column: %d: Boolean type expected';
var
  Keyword: TDSPasTokenType;
  Left: TDSBaseObject;
  Target, FalseLabel: TDSLabel;
  Temporary: TDSBaseDataObject;
  Join: TDSLabel;
begin
  Result := PARSE_EXPRBOOLAND(Left);
  Keyword := Tokenizer.PasCurrent.Keyword;
  while Result and (Keyword in [tkwOr, tkwXor]) and (IsLabel(Left) or IsBooleanData(Left)) do
  begin
    Tokenizer.Execute;
    Result := False;
    Target := Compiler.CreateLabel;
    if Keyword = tkwOr then
    begin
      if not IsLabel(Left) then
      begin
        if IsConst(Left) then
        begin
          if TDSConstant(Left).BooleanValue and not Compiler.ADD_JUMP(Target) then
            Break;
        end
        else if not Compiler.ADD_CMPNOTEQUE(TDSBaseDataObject(Left),
          Compiler.CreateTmpConstant(False, BuiltInOrignTypeBool), Target) then
          Break;
      end
      else if not Compiler.ADD_JUMP(Target) or not Compiler.SetLabel(TDSLabel(Left)) then
        Break;
      Left := nil;
      if not Compiler.ADD_BLOCKBEGIN or not PARSE_EXPRBOOLAND(Value) or
        not Compiler.ADD_BLOCKEND then
        Break;
      if IsLabel(Value) then
      begin
        if not Compiler.ADD_JUMP(Target) then
          Break;
        Left := Value;
      end
      else
      begin
        if not IsBooleanData(Value) then
        begin
          AddError(ExpectedBooleanType, '', '');
          Break;
        end;
        Left := Compiler.CreateLabel;
        if IsConst(Value) then
        begin
          if not TDSConstant(Value).BooleanValue and not Compiler.ADD_JUMP(TDSLabel(Left)) then
            Break;
        end
        else if not Compiler.ADD_CMPEQUE(TDSBaseDataObject(Value),
          Compiler.CreateTmpConstant(False, BuiltInOrignTypeBool), TDSLabel(Left)) then
          Break;
      end;
    end
    else
    begin
      if IsLabel(Left) then
      begin
        if not Compiler.CreateTmpVariable(BuiltInOrignTypeBool, nil) then
          Break;
        Temporary := TDSBaseDataObject(Compiler.ExpressionResult);
        if not Compiler.ADD_MOVE(Temporary, Compiler.CreateTmpConstant(True, BuiltInOrignTypeBool)) then
          Break;
        Join := Compiler.CreateLabel;
        if not Compiler.ADD_JUMP(Join) or not Compiler.SetLabel(TDSLabel(Left)) then
          Break;
        if not Compiler.ADD_MOVE(Temporary, Compiler.CreateTmpConstant(False, BuiltInOrignTypeBool)) or
          not Compiler.SetLabel(Join) then
          Break;
        Left := Temporary;
      end;
      if not Compiler.ADD_BLOCKBEGIN or not PARSE_EXPRBOOLAND(Value) or
        not Compiler.ADD_BLOCKEND then
        Break;
      if not IsLabel(Value) and not IsBooleanData(Value) then
      begin
        AddError(ExpectedBooleanType, '', '');
        Break;
      end;
      FalseLabel := Compiler.CreateLabel;
      if IsVariable(Left) and IsLabel(Value) then
      begin
        if not Compiler.ADD_CMPEQUE(TDSBaseDataObject(Left),
          Compiler.CreateTmpConstant(False, BuiltInOrignTypeBool), Target) or
          not Compiler.ADD_JUMP(FalseLabel) or not Compiler.SetLabel(TDSLabel(Value)) then
          Break;
        if not Compiler.ADD_CMPEQUE(TDSBaseDataObject(Left),
          Compiler.CreateTmpConstant(False, BuiltInOrignTypeBool), FalseLabel) then
          Break;
        Left := FalseLabel;
      end
      else if IsVariable(Left) and IsVariable(Value) then
      begin
        Join := Compiler.CreateLabel;
        if not Compiler.ADD_CMPEQUE(TDSBaseDataObject(Left),
          Compiler.CreateTmpConstant(False, BuiltInOrignTypeBool), Join) then
          Break;
        if not Compiler.ADD_CMPEQUE(TDSBaseDataObject(Value),
          Compiler.CreateTmpConstant(False, BuiltInOrignTypeBool), Target) then
          Break;
        if not Compiler.ADD_JUMP(FalseLabel) or not Compiler.SetLabel(Join) then
          Break;
        if not Compiler.ADD_CMPEQUE(TDSBaseDataObject(Value),
          Compiler.CreateTmpConstant(False, BuiltInOrignTypeBool), FalseLabel) then
          Break;
        Left := FalseLabel;
      end
      else if IsVariable(Left) and IsConst(Value) then
      begin
        if TDSConstant(Value).BooleanValue = True then
        begin
          if not Compiler.ADD_CMPNOTEQUE(TDSBaseDataObject(Left),
            Compiler.CreateTmpConstant(False, BuiltInOrignTypeBool), FalseLabel) then
            Break;
        end
        else if not Compiler.ADD_CMPEQUE(TDSBaseDataObject(Left),
          Compiler.CreateTmpConstant(False, BuiltInOrignTypeBool), FalseLabel) then
          Break;
        Left := FalseLabel;
      end
      else if IsConst(Left) and IsLabel(Value) then
      begin
        if not TDSConstant(Left).BooleanValue then
        begin
          if not Compiler.ADD_JUMP(Target) then
            Break;
        end
        else if not Compiler.ADD_JUMP(FalseLabel) then
          Break;
        if not Compiler.SetLabel(TDSLabel(Value)) then
          Break;
        if TDSConstant(Left).BooleanValue = True then
        begin
          if not Compiler.ADD_JUMP(Target) then
            Break;
        end
        else if not Compiler.ADD_JUMP(FalseLabel) then
          Break;
        Left := FalseLabel;
      end
      else if IsConst(Left) and IsVariable(Value) then
      begin
        if TDSConstant(Left).BooleanValue = True then
        begin
          if not Compiler.ADD_CMPNOTEQUE(TDSBaseDataObject(Value),
            Compiler.CreateTmpConstant(False, BuiltInOrignTypeBool), FalseLabel) then
            Break;
        end
        else if not Compiler.ADD_CMPEQUE(TDSBaseDataObject(Value),
          Compiler.CreateTmpConstant(False, BuiltInOrignTypeBool), FalseLabel) then
          Break;
        Left := FalseLabel;
      end
      else if IsConst(Left) and IsConst(Value) then
        Left := Compiler.CreateTmpConstant(TDSConstant(Left).BooleanValue xor
          TDSConstant(Value).BooleanValue, BuiltInOrignTypeBool);
    end;
    if not Compiler.SetLabel(Target) then
      Break;
    Keyword := Tokenizer.PasCurrent.Keyword;
    Result := True;
  end;
  Value := Left;
end;
{ @end $539318 }

{ @routine $539B14 TDSManager_PARSE_EXPRBOOLCMP }
function TDSManager.PARSE_EXPRBOOLCMP(var Value: TDSBaseObject): Boolean;
var
  Kind: TDSTokenType;
  Left: TDSBaseObject;
begin
  Result := PARSE_EXPRADD(Left);
  Kind := Tokenizer.PasCurrent.Kind;
  while Result and (Kind in [ttDlmEque..ttDlmMoreEque]) do
  begin
    Tokenizer.Execute;
    Result := False;
    if not Compiler.ADD_BLOCKBEGIN then
      Break;
    if IsLabel(Left) then
    begin
      if not Compiler.ADD_LABELTOVARIABLE(TDSLabel(Left)) then
        Break;
      Left := Compiler.ExpressionResult;
    end;
    if not PARSE_EXPRADD(Value) then
      Break;
    if IsLabel(Value) then
    begin
      if not Compiler.ADD_LABELTOVARIABLE(TDSLabel(Value)) then
        Break;
      Value := Compiler.ExpressionResult;
    end;
    case Kind of
      ttDlmEque: Result := Compiler.ADD_CMPNOTEQUE(TDSBaseDataObject(Left), TDSBaseDataObject(Value), Compiler.CreateLabel);
      ttDlmLess: Result := Compiler.ADD_CMPMOREEQ(TDSBaseDataObject(Left), TDSBaseDataObject(Value), Compiler.CreateLabel);
      ttDlmMore: Result := Compiler.ADD_CMPLESSEQ(TDSBaseDataObject(Left), TDSBaseDataObject(Value), Compiler.CreateLabel);
      ttDlmLessEque: Result := Compiler.ADD_CMPMORE(TDSBaseDataObject(Left), TDSBaseDataObject(Value), Compiler.CreateLabel);
      ttDlmMoreEque: Result := Compiler.ADD_CMPLESS(TDSBaseDataObject(Left), TDSBaseDataObject(Value), Compiler.CreateLabel);
      ttDlmNotEque: Result := Compiler.ADD_CMPEQUE(TDSBaseDataObject(Left), TDSBaseDataObject(Value), Compiler.CreateLabel);
    end;
    if not Result then
      Break;
    Result := False;
    if not Compiler.ADD_BLOCKEND then
      Break;
    Left := Compiler.ExpressionResult;
    Kind := Tokenizer.PasCurrent.Kind;
    Result := True;
  end;
  Value := Left;
end;
{ @end $539B14 }

{ @routine $539CD4 TDSManager_PARSE_EXPRADD }
function TDSManager.PARSE_EXPRADD(var Value: TDSBaseObject): Boolean;
var
  Kind: TDSTokenType;
  Keyword: TDSPasTokenType;
  Left: TDSBaseObject;
begin
  Result := PARSE_EXPRMUL(Left);
  Kind := Tokenizer.PasCurrent.Kind;
  Keyword := Tokenizer.PasCurrent.Keyword;
  while Result and ((Kind in [ttDlmAdd, ttDlmSub]) or
    ((Keyword in [tkwOr, tkwXor]) and IsData(Left) and (TDSBaseDataObject(Left).ValueType.TypeKind = dstcInteger))) do
  begin
    Tokenizer.Execute;
    Result := PARSE_EXPRMUL(Value);
    if not Result then
      Break;
    if not IsData(Value) then
    begin
      AddError('Syntax error: Line: %d, Column: %d: Invalid expression', '', '');
      Exit;
    end;
    case Kind of
      ttDlmAdd: Result := Compiler.ADD_ADD(TDSBaseDataObject(Left), TDSBaseDataObject(Value));
      ttDlmSub: Result := Compiler.ADD_SUB(TDSBaseDataObject(Left), TDSBaseDataObject(Value));
    else
      case Keyword of
        tkwOr: Result := Compiler.ADD_BITOR(TDSBaseDataObject(Left), TDSBaseDataObject(Value));
        tkwXor: Result := Compiler.ADD_BITXOR(TDSBaseDataObject(Left), TDSBaseDataObject(Value));
      end;
    end;
    Left := Compiler.ExpressionResult;
    Kind := Tokenizer.PasCurrent.Kind;
    Keyword := Tokenizer.PasCurrent.Keyword;
  end;
  Value := Left;
end;
{ @end $539CD4 }

{ @routine $539E40 TDSManager_PARSE_EXPRMUL }
function TDSManager.PARSE_EXPRMUL(var Value: TDSBaseObject): Boolean;
var
  Kind: TDSTokenType;
  Keyword: TDSPasTokenType;
  Left: TDSBaseObject;
begin
  Result := PARSE_EXPRTERM(Left);
  Kind := Tokenizer.PasCurrent.Kind;
  Keyword := Tokenizer.PasCurrent.Keyword;
  while Result and ((Kind in [ttDlmMul, ttDlmDiv]) or (Keyword in [tkwDiv, tkwMod]) or
    ((Keyword in [tkwAnd, tkwShl, tkwShr]) and IsData(Left) and (TDSBaseDataObject(Left).ValueType.TypeKind = dstcInteger))) do
  begin
    Tokenizer.Execute;
    if not IsData(Left) then
    begin
      Result := False;
      Break;
    end;
    Result := PARSE_EXPRTERM(Value);
    if not Result then
      Break;
    if not IsData(Value) then
    begin
      Result := False;
      Break;
    end;
    case Kind of
      ttDlmMul: Result := Compiler.ADD_MUL(TDSBaseDataObject(Left), TDSBaseDataObject(Value));
      ttDlmDiv: Result := Compiler.ADD_DIV(TDSBaseDataObject(Left), TDSBaseDataObject(Value));
    else
      case Keyword of
        tkwDiv: Result := Compiler.ADD_INTDIV(TDSBaseDataObject(Left), TDSBaseDataObject(Value));
        tkwMod: Result := Compiler.ADD_MOD(TDSBaseDataObject(Left), TDSBaseDataObject(Value));
        tkwAnd: Result := Compiler.ADD_BITAND(TDSBaseDataObject(Left), TDSBaseDataObject(Value));
        tkwShl: Result := Compiler.ADD_BITSHL(TDSBaseDataObject(Left), TDSBaseDataObject(Value));
        tkwShr: Result := Compiler.ADD_BITSHR(TDSBaseDataObject(Left), TDSBaseDataObject(Value));
      end;
    end;
    Left := Compiler.ExpressionResult;
    Kind := Tokenizer.PasCurrent.Kind;
    Keyword := Tokenizer.PasCurrent.Keyword;
  end;
  Value := Left;
end;
{ @end $539E40 }

{ @routine $539FE4 TDSManager_PARSE_EXPRTERM }
function TDSManager.PARSE_EXPRTERM(var Value: TDSBaseObject): Boolean;
var
  Kind: TDSTokenType;
begin
  Result := False;
  Kind := Tokenizer.GetExecute;
  case Kind of
    ttDlmAdd:
      if not PARSE_EXPRTERM(Value) then
        Exit;
    ttDlmSub:
      begin
        if not PARSE_EXPRTERM(Value) or not IsData(Value) or
          not Compiler.ADD_NEG(TDSBaseDataObject(Value)) then
          Exit;
        Value := Compiler.ExpressionResult;
      end;
    ttDlmParanthesisLeft:
      begin
        if not PARSE_EXPRESSION(Value) then
          Exit;
        if not Tokenizer.TestExecute(ttDlmParanthesisRight) then
        begin
          AddError('Syntax error: Line: %d, Column: %d: '')'' expected', '', '');
          Exit;
        end;
      end;
    ttName:
      if not PARSE_EXPRTERMNAME(nil, Value) then
        Exit;
    ttInteger:
      Value := Compiler.CreateTmpConstant(Tokenizer.PasPrevious.IntValue, BuiltInOrignTypeInteger);
    ttFloat:
      Value := Compiler.CreateTmpConstant(Tokenizer.PasPrevious.FloatValue, BuiltInOrignTypeFloat);
    ttString:
      Value := Compiler.CreateTmpConstant(Tokenizer.PasPrevious.Text, BuiltInOrignTypeString);
    ttKeyword:
      case Tokenizer.PasPrevious.Keyword of
        tkwNot:
          begin
            if not PARSE_EXPRTERM(Value) then
              Exit;
            if IsLabel(Value) then
            begin
              if not Compiler.ADD_LABELTOVARIABLE(TDSLabel(Value)) then
                Exit;
              Value := Compiler.ExpressionResult;
            end;
            if not IsData(Value) or not Compiler.ADD_NOT(TDSBaseDataObject(Value)) then
              Exit;
            Value := Compiler.ExpressionResult;
          end;
        tkwTrue, tkwFalse:
          Value := Compiler.CreateTmpConstant(Tokenizer.PasPrevious.Keyword = tkwTrue, BuiltInOrignTypeBool);
        tkwSelf:
          if not PARSE_EXPRTERMNAME(nil, Value) then
            Exit;
      else
        Exit;
      end;
  else
    Exit;
  end;
  Result := True;
end;
{ @end $539FE4 }

{ @routine $53A2E4 TDSManager_PARSE_EXPRTERMNAME }
function TDSManager.PARSE_EXPRTERMNAME(Symbol: TDSBaseObject; var Value: TDSBaseObject): Boolean;
const
  ExpectedName = 'Syntax error: Line: %d, Column: %d: Name expected';
  UnknownName = 'Syntax error: Line: %d, Column: %d: Unknown Name';
  ExpectedOpenParen = 'Syntax error: Line: %d, Column: %d: ''('' expected';
  ExpectedCloseParen = 'Syntax error: Line: %d, Column: %d: '')'' expected';
  ExpectedCloseBracket = 'Syntax error: Line: %d, Column: %d: '']'' expected';
var
  Designator, Receiver, Replacement: TDSBaseObject;
begin
  Result := False;
  if (Tokenizer.PasPrevious.Keyword <> tkwSelf) and (Tokenizer.PasPrevious.Kind <> ttName) then
  begin
    AddError(ExpectedName, '', '');
    Exit;
  end;
  if IsClassData(Symbol) then
  begin
    if Tokenizer.PasCurrent.Kind = ttDlmParanthesisLeft then
      Designator := TDSBaseDataObject(Symbol).ValueType.GetLocalFuncByName(Tokenizer.PasPrevious.Text)
    else
      Designator := TDSBaseDataObject(Symbol).ValueType.GetLocalObjectByName(Tokenizer.PasPrevious.Text);
    if (Designator <> nil) and (Designator.Flags * [dsoVisProtected, dsoVisPrivate] <> []) and
      not SameText('self', Symbol.Name) then
    begin
      AddError(UnknownName, '', '');
      Exit;
    end;
    if IsVariable(Designator) then
    begin
      if not Compiler.ADD_CLASSOFFSET(TDSBaseDataObject(Symbol), TDSBaseDataObject(Designator)) then
        Exit;
      Designator := Compiler.ExpressionResult;
    end;
  end
  else
  begin
    if Symbol <> nil then
    begin
      AddError('Internal error: Line: %d, Column: %d: Parser flow corrupted', '', '');
      Exit;
    end;
    if Tokenizer.PasCurrent.Kind = ttDlmParanthesisLeft then
    begin
      if IsFuncSizeOperator(Tokenizer.PasPrevious.Text) then
      begin
        if not Tokenizer.TestExecute(ttDlmParanthesisLeft) then
        begin
          AddError(ExpectedOpenParen, '', '');
          Exit;
        end;
        if not PARSE_EXPRESSION(Value) then
        begin
          AddError(UnknownName, Tokenizer.PasPrevious.Text, '');
          Exit;
        end;
        if Value = nil then
        begin
          AddError(UnknownName, Tokenizer.PasPrevious.Text, '');
          Exit;
        end;
        if not Compiler.ADD_SIZEOF(Value) then
        begin
          AddError(UnknownName, Tokenizer.PasPrevious.Text, '');
          Exit;
        end;
        Designator := Compiler.ExpressionResult;
        if not Tokenizer.TestExecute(ttDlmParanthesisRight) then
        begin
          AddError(ExpectedCloseParen, '', '');
          Exit;
        end;
      end
      else if IsFuncPointerOperator(Tokenizer.PasPrevious.Text) then
      begin
        if not Tokenizer.TestExecute(ttDlmParanthesisLeft) then
        begin
          AddError(ExpectedOpenParen, '', '');
          Exit;
        end;
        if not PARSE_EXPRESSION(Value) then
        begin
          AddError(UnknownName, Tokenizer.PasPrevious.Text, '');
          Exit;
        end;
        if Value = nil then
          Value := Compiler.RootObject.GetFuncByName(Tokenizer.PasPrevious.Text);
        if Value = nil then
        begin
          AddError(UnknownName, Tokenizer.PasPrevious.Text, '');
          Exit;
        end;
        if not Compiler.ADD_POINTEROF(Value) then
        begin
          AddError(UnknownName, Tokenizer.PasPrevious.Text, '');
          Exit;
        end;
        Designator := Compiler.ExpressionResult;
        if not Tokenizer.TestExecute(ttDlmParanthesisRight) then
        begin
          AddError(ExpectedCloseParen, '', '');
          Exit;
        end;
      end
      else
        Designator := Compiler.RootObject.GetFuncByName(Tokenizer.PasPrevious.Text);
      if Designator = nil then
      begin
        Designator := Compiler.RootObject.GetTypeByName(Tokenizer.PasPrevious.Text);
        if Designator <> nil then
        begin
          if not Tokenizer.TestExecute(ttDlmParanthesisLeft) then
          begin
            AddError(ExpectedOpenParen, '', '');
            Exit;
          end;
          if not PARSE_EXPRESSION(Value) then
          begin
            AddError(UnknownName, Tokenizer.PasPrevious.Text, '');
            Exit;
          end;
          if IsLabel(Value) then
          begin
            if not Compiler.ADD_LABELTOVARIABLE(TDSLabel(Value)) then
              Exit;
            Value := Compiler.ExpressionResult;
          end;
          if not IsPointerData(Value) then
          begin
            AddError(InvalidType, Tokenizer.PasPrevious.Text, '');
            Exit;
          end;
          if not Tokenizer.TestExecute(ttDlmParanthesisRight) then
          begin
            AddError(ExpectedCloseBracket, '', '');
            Exit;
          end;
          if not Compiler.ADD_PTRADDR(TDSBaseDataObject(Value), TDSTypeBase(Designator)) then
            Exit;
          Designator := Compiler.ExpressionResult;
        end;
      end;
    end
    else
      Designator := Compiler.RootObject.GetObjectByName(Tokenizer.PasPrevious.Text);
    if (Designator <> nil) and ((dsoVisPublic in Designator.Flags) or (dsoVisPrivate in Designator.Flags) or
      (dsoVisProtected in Designator.Flags)) and IsVariable(Designator) and IsClassType(Designator.Parent) then
    begin
      if Tokenizer.PasCurrent.Kind = ttDlmParanthesisLeft then
        Receiver := Compiler.RootObject.GetFuncByName('self')
      else
        Receiver := Compiler.RootObject.GetObjectByName('self');
      if IsClassData(Receiver) and PARSE_EXPRTERMNAME(Receiver, Value) then
        Designator := Value;
    end;
  end;
  if Designator = nil then
  begin
    AddError(UnknownName, Tokenizer.PasPrevious.Text, '');
    Exit;
  end;
  if IsProgram(Designator) then
  begin
    if not Compiler.BeginCall(TDSFunction(Designator), TDSBaseDataObject(Symbol)) then
      Exit;
    if Tokenizer.TestExecute(ttDlmParanthesisLeft) then
      while not Tokenizer.TestExecute(ttDlmParanthesisRight) do
      begin
        if Compiler.CurrentPassArgument = nil then
        begin
          AddError('Syntax error: Line: %d, Column: %d: Can''t pass function argument', '', '');
          Exit;
        end;
        if not PARSE_EXPRESSION(Value) then
          Exit;
        if IsLabel(Value) then
        begin
          if not Compiler.ADD_LABELTOVARIABLE(TDSLabel(Value)) then
            Break;
          Value := Compiler.ExpressionResult;
        end;
        if not IsData(Value) or not Compiler.PassCallArg(TDSBaseDataObject(Value)) or
          (Tokenizer.TestExecute(ttDlmComma) and (Tokenizer.PasCurrent.Kind = ttDlmParanthesisRight)) then
          Exit;
      end;
    if not Compiler.EndCall then
      Exit;
    Designator := Compiler.ExpressionResult;
  end;
  if IsStringData(Designator) and (Tokenizer.PasCurrent.Kind = ttDlmBracketLeft) then
  begin
    if not Tokenizer.TestExecute(ttDlmBracketLeft) then
    begin
      AddError(ExpectedCloseBracket, '', '');
      Exit;
    end;
    if not PARSE_EXPRESSION(Value) then
      Exit;
    if IsLabel(Value) then
    begin
      if not Compiler.ADD_LABELTOVARIABLE(TDSLabel(Value)) then
        Exit;
      Value := Compiler.ExpressionResult;
    end;
    if not IsData(Value) then
    begin
      AddError(InvalidType, Tokenizer.PasPrevious.Text, '');
      Exit;
    end;
    if not Tokenizer.TestExecute(ttDlmBracketRight) then
    begin
      AddError(ExpectedCloseBracket, '', '');
      Exit;
    end;
    if Tokenizer.PasCurrent.Kind = ttDlmAssign then
    begin
      Tokenizer.Execute;
      if not Compiler.ADD_BLOCKBEGIN or not PARSE_EXPRESSION(Replacement) then
        Exit;
      if IsLabel(Replacement) then
      begin
        if not Compiler.ADD_LABELTOVARIABLE(TDSLabel(Replacement)) then
          Exit;
        Replacement := Compiler.ExpressionResult;
      end;
      if not Compiler.ADD_CHRTOSTRMOVE(TDSBaseDataObject(Designator),
        TDSBaseDataObject(Value), TDSBaseDataObject(Replacement)) or not Compiler.ADD_BLOCKEND then
        Exit;
      Designator := Compiler.ExpressionResult;
    end
    else
    begin
      if not Compiler.ADD_STRINGOFFSET(TDSBaseDataObject(Designator), TDSBaseDataObject(Value)) then
        Exit;
      Designator := Compiler.ExpressionResult;
    end;
  end;
  if IsArrayData(Designator) then
    while Tokenizer.TestExecute(ttDlmBracketLeft) do
    begin
      repeat
        if not PARSE_EXPRESSION(Value) then
          Exit;
        if IsLabel(Value) then
        begin
          if not Compiler.ADD_LABELTOVARIABLE(TDSLabel(Value)) then
            Exit;
          Value := Compiler.ExpressionResult;
        end;
        if not IsData(Value) or not Compiler.ADD_ARRAYOFFSET(TDSBaseDataObject(Designator),
          TDSBaseDataObject(Value), Tokenizer.PasCurrent.Coordinates) then
          Exit;
        Designator := Compiler.ExpressionResult;
      until not Tokenizer.TestExecute(ttDlmComma);
      if not Tokenizer.TestExecute(ttDlmBracketRight) then
      begin
        AddError(ExpectedCloseBracket, '', '');
        Exit;
      end;
    end;
  if IsClassData(Designator) and Tokenizer.TestExecute(ttDlmDot) then
  begin
    if not Tokenizer.TestExecute(ttName) then
    begin
      AddError(ExpectedName, '', '');
      Exit;
    end;
    if not PARSE_EXPRTERMNAME(Designator, Value) then
      Exit;
    Designator := Value;
  end;
  Value := Designator;
  Result := True;
end;
{ @end $53A2E4 }

// @unit-initialization $53AD38
// @unit-finalization $53AD08
initialization
finalization
end.
