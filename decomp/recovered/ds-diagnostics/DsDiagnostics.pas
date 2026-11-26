unit DsDiagnostics;

interface

type
  TDiagnostic = (
    InternalCanTCreateProgram,
    InternalCanTExit,
    InternalCanTPassArgument,
    InternalInvalidFunctionCall,
    InternalInvalidRecordUsage,
    InternalMemoryOut,
    InternalParserFlowCorrupted,
    InternalUnknownErrorCategory,
    SyntaxAlignSizeExpected,
    SyntaxBeginExpected,
    SyntaxBooleanTypeExpected,
    SyntaxCanTCreateVariableS,
    SyntaxCanTPassArgumentVariableExpected,
    SyntaxCanTPassFunctionArgument,
    SyntaxClosebracketExpected,
    SyntaxCloseparenExpected,
    SyntaxCompilationError,
    SyntaxExpressionExpected,
    SyntaxIntegerExpected,
    SyntaxIntegerTypeExpected,
    SyntaxInvalidArgument,
    SyntaxInvalidExpression,
    SyntaxInvalidLoopDeclaration,
    SyntaxInvalidPackeSize,
    SyntaxInvalidSelf,
    SyntaxInvalidType,
    SyntaxInvalidTypeDeclaraion,
    SyntaxNameExpected,
    SyntaxNameRedeclaration,
    SyntaxNotEnoughArguments,
    SyntaxOpenparenExpected,
    SyntaxReadOnly,
    SyntaxSemicolonExpected,
    SyntaxUnknownErrorCategory,
    SyntaxUnknownLoopName,
    SyntaxUnknownName,
    SyntaxUnknownToken,
    SyntaxVariableExpected,
    SyntaxZeroDevision
  );

procedure Describe(Id: TDiagnostic; var MessageText: AnsiString);

implementation

const
  InternalPrefix = 'Internal error: Line: %d, Column: %d: ';
  SyntaxPrefix = 'Syntax error: Line: %d, Column: %d: ';

procedure Describe(Id: TDiagnostic; var MessageText: AnsiString);
begin
  case Id of
    InternalCanTCreateProgram: MessageText := InternalPrefix + 'Can''t create program';
    InternalCanTExit: MessageText := InternalPrefix + 'Can''t exit';
    InternalCanTPassArgument: MessageText := InternalPrefix + 'Can''t pass argument';
    InternalInvalidFunctionCall: MessageText := InternalPrefix + 'Invalid function call';
    InternalInvalidRecordUsage: MessageText := InternalPrefix + 'Invalid record usage';
    InternalMemoryOut: MessageText := InternalPrefix + 'Memory out';
    InternalParserFlowCorrupted: MessageText := InternalPrefix + 'Parser flow corrupted';
    InternalUnknownErrorCategory: MessageText := InternalPrefix + 'Unknown error category';
    SyntaxAlignSizeExpected: MessageText := SyntaxPrefix + 'Align size expected';
    SyntaxBeginExpected: MessageText := SyntaxPrefix + '''begin'' expected';
    SyntaxBooleanTypeExpected: MessageText := SyntaxPrefix + 'Boolean type expected';
    SyntaxCanTCreateVariableS: MessageText := SyntaxPrefix + 'Can''t create variable %s';
    SyntaxCanTPassArgumentVariableExpected: MessageText := SyntaxPrefix + 'Can''t pass argument, variable expected';
    SyntaxCanTPassFunctionArgument: MessageText := SyntaxPrefix + 'Can''t pass function argument';
    SyntaxClosebracketExpected: MessageText := SyntaxPrefix + ''']'' expected';
    SyntaxCloseparenExpected: MessageText := SyntaxPrefix + ''')'' expected';
    SyntaxCompilationError: MessageText := SyntaxPrefix + 'Compilation error';
    SyntaxExpressionExpected: MessageText := SyntaxPrefix + 'Expression expected';
    SyntaxIntegerExpected: MessageText := SyntaxPrefix + 'Integer expected';
    SyntaxIntegerTypeExpected: MessageText := SyntaxPrefix + 'Integer type expected';
    SyntaxInvalidArgument: MessageText := SyntaxPrefix + 'Invalid argument';
    SyntaxInvalidExpression: MessageText := SyntaxPrefix + 'Invalid expression';
    SyntaxInvalidLoopDeclaration: MessageText := SyntaxPrefix + 'Invalid loop declaration';
    SyntaxInvalidPackeSize: MessageText := SyntaxPrefix + 'Invalid packe size';
    SyntaxInvalidSelf: MessageText := SyntaxPrefix + 'Invalid self';
    SyntaxInvalidType: MessageText := SyntaxPrefix + 'Invalid type';
    SyntaxInvalidTypeDeclaraion: MessageText := SyntaxPrefix + 'Invalid type declaraion';
    SyntaxNameExpected: MessageText := SyntaxPrefix + 'Name expected';
    SyntaxNameRedeclaration: MessageText := SyntaxPrefix + 'Name redeclaration';
    SyntaxNotEnoughArguments: MessageText := SyntaxPrefix + 'Not enough arguments';
    SyntaxOpenparenExpected: MessageText := SyntaxPrefix + '''('' expected';
    SyntaxReadOnly: MessageText := SyntaxPrefix + 'Read only';
    SyntaxSemicolonExpected: MessageText := SyntaxPrefix + ''';'' expected';
    SyntaxUnknownErrorCategory: MessageText := SyntaxPrefix + 'Unknown error category';
    SyntaxUnknownLoopName: MessageText := SyntaxPrefix + 'Unknown loop name';
    SyntaxUnknownName: MessageText := SyntaxPrefix + 'Unknown Name';
    SyntaxUnknownToken: MessageText := SyntaxPrefix + 'Unknown Token';
    SyntaxVariableExpected: MessageText := SyntaxPrefix + 'Variable expected';
    SyntaxZeroDevision: MessageText := SyntaxPrefix + 'Zero devision';
  end;
end;

end.
