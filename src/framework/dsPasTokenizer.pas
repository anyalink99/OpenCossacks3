unit dsPasTokenizer;

interface

uses dsCommon;

type
  TDSPasTokenType = (
    tkwError, tkwExit, tkwCase, tkwOf, tkwFunction, tkwProcedure, tkwConstructor,
    tkwDestructor, tkwWhile, tkwRepeat, tkwUntil, tkwFor, tkwBreak, tkwContinue, tkwDo,
    tkwTo, tkwDownTo, tkwIf, tkwThen, tkwElse, tkwArgs, tkwGlobal, tkwVar, tkwConst,
    tkwTrue, tkwFalse, tkwBegin, tkwEnd, tkwArray, tkwAnd, tkwOr, tkwXor, tkwNot, tkwDiv,
    tkwMod, tkwShl, tkwShr, tkwTry, tkwExcept, tkwFinally, tkwType, tkwRecord, tkwClass,
    tkwPacked, tkwPrivate, tkwProtected, tkwPublic, tkwSelf, tkwDebug); // @size $01
  TDSPasTokenTypes = set of TDSPasTokenType; // @size $07
  TDSPasToken = class(TDSToken) // @size $24
  public
    Keyword: TDSPasTokenType; // @offset $20
    procedure Reset; override; // @addr $518804 @slot $00
    procedure Copy(Source: TDSToken); override; // @addr $518810 @slot $04
  end;

  TDSPasTokenizer = class(TDSTokenizer) // @size $30
  public
    PasPrevious: TDSPasToken; // @offset $24
    PasCurrent: TDSPasToken; // @offset $28
    PasLookahead: TDSPasToken; // @offset $2C
    procedure Initialize; override; // @addr $5190F0 @slot $00
    procedure InternalExecute; override; // @addr $51881C @slot $04
    function TestExecute(Keyword: TDSPasTokenType): Boolean; overload; // @addr $519134
  end;

implementation

uses SysUtils, dsSyntax;

{ @routine $518804 TDSPasToken_Reset }
procedure TDSPasToken.Reset;
begin
  Keyword := tkwError;
  inherited Reset;
end;
{ @end $518804 }

{ @routine $518810 TDSPasToken_Copy }
procedure TDSPasToken.Copy(Source: TDSToken);
begin
  Keyword := TDSPasToken(Source).Keyword;
  inherited Copy(Source);
end;
{ @end $518810 }

{ @routine $51881C TDSPasTokenizer_InternalExecute }
procedure TDSPasTokenizer.InternalExecute;
var
  Keyword: TDSPasTokenType;
begin
  inherited InternalExecute;
  Keyword := tkwError;
  if PasLookahead.Kind = ttDlmPound then
  begin
    inherited InternalExecute;
    if (PasLookahead.Kind = ttName) and SameText(PasLookahead.Text, 'debug') then
      Keyword := tkwDebug;
    PasLookahead.Kind := ttDlmPound;
  end
  else if PasLookahead.Kind = ttName then
    case UpCase(PasLookahead.Text[1]) of
      'A':
        if SameText(PasLookahead.Text, 'and') then
          Keyword := tkwAnd
        else if SameText(PasLookahead.Text, 'array') then
          Keyword := tkwArray
        else if SameText(PasLookahead.Text, 'args') then
          Keyword := tkwArgs;
      'B':
        if SameText(PasLookahead.Text, 'break') then
          Keyword := tkwBreak
        else if SameText(PasLookahead.Text, 'begin') then
          Keyword := tkwBegin;
      'C':
        if SameText(PasLookahead.Text, 'case') then
          Keyword := tkwCase
        else if SameText(PasLookahead.Text, 'const') then
          Keyword := tkwConst
        else if SameText(PasLookahead.Text, 'continue') then
          Keyword := tkwContinue
        else if SameText(PasLookahead.Text, 'class') then
          Keyword := tkwClass
        else if SameText(PasLookahead.Text, 'constructor') then
          Keyword := tkwConstructor;
      'D':
        if SameText(PasLookahead.Text, 'do') then
          Keyword := tkwDo
        else if SameText(PasLookahead.Text, 'div') then
          Keyword := tkwDiv
        else if SameText(PasLookahead.Text, 'downto') then
          Keyword := tkwDownTo
        else if SameText(PasLookahead.Text, 'destructor') then
          Keyword := tkwDestructor;
      'E':
        if SameText(PasLookahead.Text, 'exit') then
          Keyword := tkwExit
        else if SameText(PasLookahead.Text, 'else') then
          Keyword := tkwElse
        else if SameText(PasLookahead.Text, 'end') then
          Keyword := tkwEnd
        else if SameText(PasLookahead.Text, 'except') then
          Keyword := tkwExcept;
      'F':
        if SameText(PasLookahead.Text, 'for') then
          Keyword := tkwFor
        else if SameText(PasLookahead.Text, 'false') then
          Keyword := tkwFalse
        else if SameText(PasLookahead.Text, 'function') then
          Keyword := tkwFunction
        else if SameText(PasLookahead.Text, 'finally') then
          Keyword := tkwFinally;
      'G':
        if SameText(PasLookahead.Text, 'global') then
          Keyword := tkwGlobal;
      'I':
        if SameText(PasLookahead.Text, 'if') then
          Keyword := tkwIf;
      'N':
        if SameText(PasLookahead.Text, 'not') then
          Keyword := tkwNot;
      'M':
        if SameText(PasLookahead.Text, 'mod') then
          Keyword := tkwMod;
      'O':
        if SameText(PasLookahead.Text, 'or') then
          Keyword := tkwOr
        else if SameText(PasLookahead.Text, 'of') then
          Keyword := tkwOf;
      'P':
        if SameText(PasLookahead.Text, 'procedure') then
          Keyword := tkwProcedure
        else if SameText(PasLookahead.Text, 'packed') then
          Keyword := tkwPacked
        else if SameText(PasLookahead.Text, 'private') then
          Keyword := tkwPrivate
        else if SameText(PasLookahead.Text, 'protected') then
          Keyword := tkwProtected
        else if SameText(PasLookahead.Text, 'public') then
          Keyword := tkwPublic;
      'R':
        if SameText(PasLookahead.Text, 'repeat') then
          Keyword := tkwRepeat
        else if SameText(PasLookahead.Text, 'record') then
          Keyword := tkwRecord;
      'S':
        if SameText(PasLookahead.Text, 'shl') then
          Keyword := tkwShl
        else if SameText(PasLookahead.Text, 'shr') then
          Keyword := tkwShr
        else if SameText(PasLookahead.Text, 'self') then
          Keyword := tkwSelf;
      'T':
        if SameText(PasLookahead.Text, 'to') then
          Keyword := tkwTo
        else if SameText(PasLookahead.Text, 'then') then
          Keyword := tkwThen
        else if SameText(PasLookahead.Text, 'true') then
          Keyword := tkwTrue
        else if SameText(PasLookahead.Text, 'type') then
          Keyword := tkwType
        else if SameText(PasLookahead.Text, 'try') then
          Keyword := tkwTry;
      'V':
        if SameText(PasLookahead.Text, 'var') then
          Keyword := tkwVar;
      'U':
        if SameText(PasLookahead.Text, 'until') then
          Keyword := tkwUntil;
      'W':
        if SameText(PasLookahead.Text, 'while') then
          Keyword := tkwWhile;
      'X':
        if SameText(PasLookahead.Text, 'xor') then
          Keyword := tkwXor;
    end;
  if Keyword <> tkwError then
  begin
    PasLookahead.Kind := ttKeyword;
    PasLookahead.Keyword := Keyword;
  end;
end;
{ @end $51881C }

{ @routine $5190F0 TDSPasTokenizer_Initialize }
procedure TDSPasTokenizer.Initialize;
begin
  PasPrevious := TDSPasToken.Create;
  PasCurrent := TDSPasToken.Create;
  PasLookahead := TDSPasToken.Create;
  Previous := PasPrevious;
  Current := PasCurrent;
  Lookahead := PasLookahead;
end;
{ @end $5190F0 }

{ @routine $519134 TDSPasTokenizer_TestExecute }
function TDSPasTokenizer.TestExecute(Keyword: TDSPasTokenType): Boolean;
begin
  Result := Keyword = TDSPasToken(Current).Keyword;
  if Result then
    Execute;
end;
{ @end $519134 }

// @unit-initialization $51917C
// @unit-finalization $51914C
initialization
finalization
end.
