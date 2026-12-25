unit SynHighlighterCpp;

{$I SynEdit.inc}

interface

uses
  Windows,
  Graphics,
  SynEditTypes,
  SynEditHighlighter,
  SysUtils,
  Classes;

type
  TtkTokenKind = (tkAsm, tkComment, tkDirective, tkIdentifier, tkKey, tkNull,
    tkNumber, tkSpace, tkString, tkSymbol, tkUnknown, tkChar, tkFloat, tkHex,
    tkOctal);

  { The operator that a tkSymbol token stands for }
  TxtkTokenKind = (
    xtkAdd, xtkAddAssign, xtkAnd, xtkAndAssign, xtkArrow, xtkAssign,
    xtkBitComplement, xtkBraceClose, xtkBraceOpen, xtkColon, xtkComma,
    xtkDecrement, xtkDivide, xtkDivideAssign, xtkEllipse, xtkGreaterThan,
    xtkGreaterThanEqual, xtkIncOr, xtkIncOrAssign, xtkIncrement, xtkLessThan,
    xtkLessThanEqual, xtkLogAnd, xtkLogComplement, xtkLogEqual, xtkLogOr,
    xtkMod, xtkModAssign, xtkMultiplyAssign, xtkNotEqual, xtkPoint, xtkQuestion,
    xtkRoundClose, xtkRoundOpen, xtkScopeResolution, xtkSemiColon, xtkShiftLeft,
    xtkShiftLeftAssign, xtkShiftRight, xtkShiftRightAssign, xtkSquareClose,
    xtkSquareOpen, xtkStar, xtkSubtract, xtkSubtractAssign, xtkXor,
    xtkXorAssign);

  TRangeState = (rsUnknown, rsAnsiC, rsAnsiCAsm, rsAnsiCAsmBlock, rsAsm,
    rsAsmBlock, rsDirective, rsDirectiveComment, rsString34, rsString39,
    rsMultiLineString, rsMultiLineDirective);

  TProcTableProc = procedure of object;

  PIdentFuncTableFunc = ^TIdentFuncTableFunc;
  TIdentFuncTableFunc = function: TtkTokenKind of object;

  TSynCppSyn = class(TSynCustomHighlighter)
  private
    fAsmStart: Boolean;
    fRange: TRangeState;
    fLine: PChar;
    fProcTable: array[#0..#255] of TProcTableProc;
    Run: LongInt;
    fStringLen: Integer;
    fToIdent: PChar;
    fTokenPos: Integer;
    fTokenID: TtkTokenKind;
    fExtTokenID: TxtkTokenKind;
    fLineNumber: Integer;
    fIdentFuncTable: array[0..206] of TIdentFuncTableFunc;
    fAsmAttri: TSynHighlighterAttributes;
    fCommentAttri: TSynHighlighterAttributes;
    fDirecAttri: TSynHighlighterAttributes;
    fIdentifierAttri: TSynHighlighterAttributes;
    fInvalidAttri: TSynHighlighterAttributes;
    fKeyAttri: TSynHighlighterAttributes;
    fNumberAttri: TSynHighlighterAttributes;
    fFloatAttri: TSynHighlighterAttributes;
    fHexAttri: TSynHighlighterAttributes;
    fOctalAttri: TSynHighlighterAttributes;
    fSpaceAttri: TSynHighlighterAttributes;
    fStringAttri: TSynHighlighterAttributes;
    fCharAttri: TSynHighlighterAttributes;
    fSymbolAttri: TSynHighlighterAttributes;
    function KeyHash(ToHash: PChar): Integer;
    function KeyComp(const aKey: string): Boolean;
    function Func17: TtkTokenKind;
    function Func21: TtkTokenKind;
    function Func32: TtkTokenKind;
    function Func34: TtkTokenKind;
    function Func36: TtkTokenKind;
    function Func40: TtkTokenKind;
    function Func42: TtkTokenKind;
    function Func45: TtkTokenKind;
    function Func46: TtkTokenKind;
    function Func48: TtkTokenKind;
    function Func52: TtkTokenKind;
    function Func54: TtkTokenKind;
    function Func57: TtkTokenKind;
    function Func58: TtkTokenKind;
    function Func59: TtkTokenKind;
    function Func60: TtkTokenKind;
    function Func61: TtkTokenKind;
    function Func62: TtkTokenKind;
    function Func64: TtkTokenKind;
    function Func65: TtkTokenKind;
    function Func66: TtkTokenKind;
    function Func67: TtkTokenKind;
    function Func68: TtkTokenKind;
    function Func69: TtkTokenKind;
    function Func71: TtkTokenKind;
    function Func74: TtkTokenKind;
    function Func75: TtkTokenKind;
    function Func76: TtkTokenKind;
    function Func78: TtkTokenKind;
    function Func79: TtkTokenKind;
    function Func81: TtkTokenKind;
    function Func82: TtkTokenKind;
    function Func85: TtkTokenKind;
    function Func86: TtkTokenKind;
    function Func88: TtkTokenKind;
    function Func89: TtkTokenKind;
    function Func90: TtkTokenKind;
    function Func92: TtkTokenKind;
    function Func97: TtkTokenKind;
    function Func98: TtkTokenKind;
    function Func100: TtkTokenKind;
    function Func101: TtkTokenKind;
    function Func102: TtkTokenKind;
    function Func104: TtkTokenKind;
    function Func105: TtkTokenKind;
    function Func106: TtkTokenKind;
    function Func107: TtkTokenKind;
    function Func109: TtkTokenKind;
    function Func110: TtkTokenKind;
    function Func115: TtkTokenKind;
    function Func116: TtkTokenKind;
    function Func123: TtkTokenKind;
    function Func125: TtkTokenKind;
    function Func141: TtkTokenKind;
    function Func206: TtkTokenKind;
    function AltFunc: TtkTokenKind;
    procedure InitIdent;
    function IdentKind(MayBe: PChar): TtkTokenKind;
    procedure MakeMethodTables;
    procedure AnsiCProc;
    procedure AndSymbolProc;
    procedure AsciiCharProc;
    procedure AtSymbolProc;
    procedure BraceCloseProc;
    procedure BraceOpenProc;
    procedure CRProc;
    procedure ColonProc;
    procedure CommaProc;
    procedure DirectiveProc;
    procedure DirectiveEndProc;
    procedure EqualProc;
    procedure GreaterProc;
    procedure QuestionProc;
    procedure IdentProc;
    procedure LFProc;
    procedure LowerProc;
    procedure MinusProc;
    procedure ModSymbolProc;
    procedure NotSymbolProc;
    procedure NullProc;
    procedure NumberProc;
    procedure OrSymbolProc;
    procedure PlusProc;
    procedure PointProc;
    procedure RoundCloseProc;
    procedure RoundOpenProc;
    procedure SemiColonProc;
    procedure SlashProc;
    procedure SpaceProc;
    procedure SquareCloseProc;
    procedure SquareOpenProc;
    procedure StarProc;
    procedure StringProc;
    procedure StringEndProc;
    procedure TildeProc;
    procedure XOrSymbolProc;
    procedure UnknownProc;
  protected
    function GetExtTokenID: TxtkTokenKind;
    function GetIdentChars: TSynIdentChars; override;
    function GetSampleSource: string; override;
    function IsFilterStored: Boolean; override;
  public
    class function GetCapabilities: TSynHighlighterCapabilities; override;
    class function GetLanguageName: string; override;
  public
    constructor Create(AOwner: TComponent); override;
    function GetDefaultAttribute(Index: integer): TSynHighlighterAttributes;
      override;
    function GetEol: Boolean; override;
    function GetRange: Pointer; override;
    function GetToken: string; override;
    function GetTokenID: TtkTokenKind;
    function GetTokenAttribute: TSynHighlighterAttributes; override;
    function GetTokenKind: integer; override;
    function GetTokenPos: Integer; override;
    procedure Next; override;
    procedure ResetRange; override;
    procedure SetLine(NewValue: string; LineNumber: Integer); override;
    procedure SetRange(Value: Pointer); override;
    function UseUserSettings(settingIndex: integer): boolean; override;
    procedure EnumUserSettings(settings: TStrings); override;
    property ExtTokenID: TxtkTokenKind read GetExtTokenID;
  published
    property AsmAttri: TSynHighlighterAttributes read fAsmAttri write fAsmAttri;
    property CommentAttri: TSynHighlighterAttributes read fCommentAttri
      write fCommentAttri;
    property DirecAttri: TSynHighlighterAttributes read fDirecAttri
      write fDirecAttri;
    property IdentifierAttri: TSynHighlighterAttributes read fIdentifierAttri
      write fIdentifierAttri;
    property InvalidAttri: TSynHighlighterAttributes read fInvalidAttri
      write fInvalidAttri;
    property KeyAttri: TSynHighlighterAttributes read fKeyAttri write fKeyAttri;
    property NumberAttri: TSynHighlighterAttributes read fNumberAttri
      write fNumberAttri;
    property FloatAttri: TSynHighlighterAttributes read fFloatAttri
      write fFloatAttri;
    property HexAttri: TSynHighlighterAttributes read fHexAttri
      write fHexAttri;
    property OctalAttri: TSynHighlighterAttributes read fOctalAttri
      write fOctalAttri;
    property SpaceAttri: TSynHighlighterAttributes read fSpaceAttri
      write fSpaceAttri;
    property StringAttri: TSynHighlighterAttributes read fStringAttri
      write fStringAttri;
    property CharAttri: TSynHighlighterAttributes read fCharAttri
      write fCharAttri;
    property SymbolAttri: TSynHighlighterAttributes read fSymbolAttri
      write fSymbolAttri;
  end;

implementation

uses
  Registry, SynEditStrConst;

var
  Identifiers: array[#0..#255] of ByteBool;
  mHashTable: array[#0..#255] of Integer;

procedure MakeIdentTable;
var
  I: Char;
begin
  for I := #0 to #255 do
  begin
    case I of
      '_', '0'..'9', 'a'..'z', 'A'..'Z': Identifiers[I] := True;
    else
      Identifiers[I] := False;
    end;
    case I in ['_', 'a'..'z', 'A'..'Z'] of
      True:
        begin
          if (I > #64) and (I < #91) then
            mHashTable[I] := Ord(I) - 64
          else if (I > #96) then
            mHashTable[I] := Ord(I) - 95;
        end;
    else
      mHashTable[I] := 0;
    end;
  end;
end;

procedure TSynCppSyn.InitIdent;
var
  I: Integer;
  pF: PIdentFuncTableFunc;
begin
  pF := PIdentFuncTableFunc(@fIdentFuncTable);
  for I := Low(fIdentFuncTable) to High(fIdentFuncTable) do
  begin
    pF^ := AltFunc;
    Inc(pF);
  end;
  fIdentFuncTable[17] := Func17;
  fIdentFuncTable[21] := Func21;
  fIdentFuncTable[32] := Func32;
  fIdentFuncTable[34] := Func34;
  fIdentFuncTable[36] := Func36;
  fIdentFuncTable[40] := Func40;
  fIdentFuncTable[42] := Func42;
  fIdentFuncTable[45] := Func45;
  fIdentFuncTable[46] := Func46;
  fIdentFuncTable[48] := Func48;
  fIdentFuncTable[52] := Func52;
  fIdentFuncTable[54] := Func54;
  fIdentFuncTable[57] := Func57;
  fIdentFuncTable[58] := Func58;
  fIdentFuncTable[59] := Func59;
  fIdentFuncTable[60] := Func60;
  fIdentFuncTable[61] := Func61;
  fIdentFuncTable[62] := Func62;
  fIdentFuncTable[64] := Func64;
  fIdentFuncTable[65] := Func65;
  fIdentFuncTable[66] := Func66;
  fIdentFuncTable[67] := Func67;
  fIdentFuncTable[68] := Func68;
  fIdentFuncTable[69] := Func69;
  fIdentFuncTable[71] := Func71;
  fIdentFuncTable[74] := Func74;
  fIdentFuncTable[75] := Func75;
  fIdentFuncTable[76] := Func76;
  fIdentFuncTable[78] := Func78;
  fIdentFuncTable[79] := Func79;
  fIdentFuncTable[81] := Func81;
  fIdentFuncTable[82] := Func82;
  fIdentFuncTable[85] := Func85;
  fIdentFuncTable[86] := Func86;
  fIdentFuncTable[88] := Func88;
  fIdentFuncTable[89] := Func89;
  fIdentFuncTable[90] := Func90;
  fIdentFuncTable[92] := Func92;
  fIdentFuncTable[97] := Func97;
  fIdentFuncTable[98] := Func98;
  fIdentFuncTable[100] := Func100;
  fIdentFuncTable[101] := Func101;
  fIdentFuncTable[102] := Func102;
  fIdentFuncTable[104] := Func104;
  fIdentFuncTable[105] := Func105;
  fIdentFuncTable[106] := Func106;
  fIdentFuncTable[107] := Func107;
  fIdentFuncTable[109] := Func109;
  fIdentFuncTable[110] := Func110;
  fIdentFuncTable[115] := Func115;
  fIdentFuncTable[116] := Func116;
  fIdentFuncTable[123] := Func123;
  fIdentFuncTable[125] := Func125;
  fIdentFuncTable[141] := Func141;
  fIdentFuncTable[206] := Func206;
end;

function TSynCppSyn.KeyHash(ToHash: PChar): Integer;
begin
  Result := 0;
  while ToHash^ in ['_', '0'..'9', 'a'..'z', 'A'..'Z'] do
  begin
    Inc(Result, mHashTable[ToHash^]);
    Inc(ToHash);
  end;
  fStringLen := ToHash - fToIdent;
end;

function TSynCppSyn.KeyComp(const aKey: string): Boolean;
var
  I: Integer;
  Temp: PChar;
begin
  Temp := fToIdent;
  if Length(aKey) = fStringLen then
  begin
    Result := True;
    for I := 1 to fStringLen do
    begin
      if Temp^ <> aKey[I] then
      begin
        Result := False;
        Break;
      end;
      Inc(Temp);
    end;
  end
  else
    Result := False;
end;

function TSynCppSyn.Func17: TtkTokenKind;
begin
  if KeyComp('if') then
    Result := tkKey
  else
    Result := tkIdentifier;
end;

function TSynCppSyn.Func21: TtkTokenKind;
begin
  if KeyComp('do') then
    Result := tkKey
  else
    Result := tkIdentifier;
end;

function TSynCppSyn.Func32: TtkTokenKind;
begin
  if KeyComp('cdecl') then
    Result := tkKey
  else if KeyComp('case') then
    Result := tkKey
  else if KeyComp('_cdecl') then
    Result := tkKey
  else if KeyComp('__cdecl') then
    Result := tkKey
  else
    Result := tkIdentifier;
end;

function TSynCppSyn.Func34: TtkTokenKind;
begin
  if KeyComp('char') then
    Result := tkKey
  else
    Result := tkIdentifier;
end;

function TSynCppSyn.Func36: TtkTokenKind;
begin
  if KeyComp('asm') or KeyComp('_asm') or KeyComp('__asm') then
  begin
    Result := tkKey;
    fRange := rsAsm;
    fAsmStart := True;
  end
  else
    Result := tkIdentifier;
end;

function TSynCppSyn.Func40: TtkTokenKind;
begin
  if KeyComp('catch') then
    Result := tkKey
  else
    Result := tkIdentifier;
end;

function TSynCppSyn.Func42: TtkTokenKind;
begin
  if KeyComp('for') then
    Result := tkKey
  else if KeyComp('break') then
    Result := tkKey
  else
    Result := tkIdentifier;
end;

function TSynCppSyn.Func45: TtkTokenKind;
begin
  if KeyComp('else') then
    Result := tkKey
  else if KeyComp('new') then
    Result := tkKey
  else
    Result := tkIdentifier;
end;

function TSynCppSyn.Func46: TtkTokenKind;
begin
  if KeyComp('__int8') then
    Result := tkKey
  else if KeyComp('__int16') then
    Result := tkKey
  else if KeyComp('int') then
    Result := tkKey
  else if KeyComp('__int32') then
    Result := tkKey
  else if KeyComp('__int64') then
    Result := tkKey
  else
    Result := tkIdentifier;
end;

function TSynCppSyn.Func48: TtkTokenKind;
begin
  if KeyComp('false') then
    Result := tkKey
  else if KeyComp('bool') then
    Result := tkKey
  else
    Result := tkIdentifier;
end;

function TSynCppSyn.Func52: TtkTokenKind;
begin
  if KeyComp('long') then
    Result := tkKey
  else
    Result := tkIdentifier;
end;

function TSynCppSyn.Func54: TtkTokenKind;
begin
  if KeyComp('void') then
    Result := tkKey
  else
    Result := tkIdentifier;
end;

function TSynCppSyn.Func57: TtkTokenKind;
begin
  if KeyComp('enum') then
    Result := tkKey
  else if KeyComp('delete') then
    Result := tkKey
  else
    Result := tkIdentifier;
end;

function TSynCppSyn.Func58: TtkTokenKind;
begin
  if KeyComp('_pascal') then
    Result := tkKey
  else if KeyComp('__pascal') then
    Result := tkKey
  else if KeyComp('pascal') then
    Result := tkKey
  else
    Result := tkIdentifier;
end;

function TSynCppSyn.Func59: TtkTokenKind;
begin
  if KeyComp('class') then
    Result := tkKey
  else if KeyComp('float') then
    Result := tkKey
  else
    Result := tkIdentifier;
end;

function TSynCppSyn.Func60: TtkTokenKind;
begin
  if KeyComp('this') then
    Result := tkKey
  else
    Result := tkIdentifier;
end;

function TSynCppSyn.Func61: TtkTokenKind;
begin
  if KeyComp('goto') then
    Result := tkKey
  else if KeyComp('auto') then
    Result := tkKey
  else
    Result := tkIdentifier;
end;

function TSynCppSyn.Func62: TtkTokenKind;
begin
  if KeyComp('__thread') then
    Result := tkKey
  else if KeyComp('while') then
    Result := tkKey
  else if KeyComp('friend') then
    Result := tkKey
  else
    Result := tkIdentifier;
end;

function TSynCppSyn.Func64: TtkTokenKind;
begin
  if KeyComp('signed') then
    Result := tkKey
  else
    Result := tkIdentifier;
end;

function TSynCppSyn.Func65: TtkTokenKind;
begin
  if KeyComp('double') then
    Result := tkKey
  else
    Result := tkIdentifier;
end;

function TSynCppSyn.Func66: TtkTokenKind;
begin
  if KeyComp('__try') then
    Result := tkKey
  else if KeyComp('try') then
    Result := tkKey
  else
    Result := tkIdentifier;
end;

function TSynCppSyn.Func67: TtkTokenKind;
begin
  if KeyComp('__dispid') then
    Result := tkKey
  else
    Result := tkIdentifier;
end;

function TSynCppSyn.Func68: TtkTokenKind;
begin
  if KeyComp('true') then
    Result := tkKey
  else
    Result := tkIdentifier;
end;

function TSynCppSyn.Func69: TtkTokenKind;
begin
  if KeyComp('public') then
    Result := tkKey
  else if KeyComp('inline') then
    Result := tkKey
  else
    Result := tkIdentifier;
end;

function TSynCppSyn.Func71: TtkTokenKind;
begin
  if KeyComp('__rtti') then
    Result := tkKey
  else
    Result := tkIdentifier;
end;

function TSynCppSyn.Func74: TtkTokenKind;
begin
  if KeyComp('__classid') then
    Result := tkKey
  else
    Result := tkIdentifier;
end;

function TSynCppSyn.Func75: TtkTokenKind;
begin
  if KeyComp('__declspec') then
    Result := tkKey
  else if KeyComp('using') then
    Result := tkKey
  else
    Result := tkIdentifier;
end;

function TSynCppSyn.Func76: TtkTokenKind;
begin
  if KeyComp('const') then
    Result := tkKey
  else if KeyComp('default') then
    Result := tkKey
  else
    Result := tkIdentifier;
end;

function TSynCppSyn.Func78: TtkTokenKind;
begin
  if KeyComp('_stdcall') then
    Result := tkKey
  else if KeyComp('union') then
    Result := tkKey
  else if KeyComp('__stdcall') then
    Result := tkKey
  else if KeyComp('static') then
    Result := tkKey
  else
    Result := tkIdentifier;
end;

function TSynCppSyn.Func79: TtkTokenKind;
begin
  if KeyComp('__except') then
    Result := tkKey
  else if KeyComp('wchar_t') then
    Result := tkKey
  else
    Result := tkIdentifier;
end;

function TSynCppSyn.Func81: TtkTokenKind;
begin
  if KeyComp('mutable') then
    Result := tkKey
  else
    Result := tkIdentifier;
end;

function TSynCppSyn.Func82: TtkTokenKind;
begin
  if KeyComp('_fastcall') then
    Result := tkKey
  else if KeyComp('__fastcall') then
    Result := tkKey
  else
    Result := tkIdentifier;
end;

function TSynCppSyn.Func85: TtkTokenKind;
begin
  if KeyComp('short') then
    Result := tkKey
  else if KeyComp('typeid') then
    Result := tkKey
  else
    Result := tkIdentifier;
end;

function TSynCppSyn.Func86: TtkTokenKind;
begin
  if KeyComp('sizeof') then
    Result := tkKey
  else if KeyComp('__finally') then
    Result := tkKey
  else if KeyComp('namespace') then
    Result := tkKey
  else
    Result := tkIdentifier;
end;

function TSynCppSyn.Func88: TtkTokenKind;
begin
  if KeyComp('switch') then
    Result := tkKey
  else if KeyComp('typedef') then
    Result := tkKey
  else
    Result := tkIdentifier;
end;

function TSynCppSyn.Func89: TtkTokenKind;
begin
  if KeyComp('throw') then
    Result := tkKey
  else
    Result := tkIdentifier;
end;

function TSynCppSyn.Func90: TtkTokenKind;
begin
  if KeyComp('interface') then
    Result := tkKey
  else
    Result := tkIdentifier;
end;

function TSynCppSyn.Func92: TtkTokenKind;
begin
  if KeyComp('extern') then
    Result := tkKey
  else
    Result := tkIdentifier;
end;

function TSynCppSyn.Func97: TtkTokenKind;
begin
  if KeyComp('__import') then
    Result := tkKey
  else if KeyComp('_import') then
    Result := tkKey
  else
    Result := tkIdentifier;
end;

function TSynCppSyn.Func98: TtkTokenKind;
begin
  if KeyComp('private') then
    Result := tkKey
  else
    Result := tkIdentifier;
end;

function TSynCppSyn.Func100: TtkTokenKind;
begin
  if KeyComp('template') then
    Result := tkKey
  else if KeyComp('__closure') then
    Result := tkKey
  else
    Result := tkIdentifier;
end;

function TSynCppSyn.Func101: TtkTokenKind;
begin
  if KeyComp('unsigned') then
    Result := tkKey
  else
    Result := tkIdentifier;
end;

function TSynCppSyn.Func102: TtkTokenKind;
begin
  if KeyComp('return') then
    Result := tkKey
  else
    Result := tkIdentifier;
end;

function TSynCppSyn.Func104: TtkTokenKind;
begin
  if KeyComp('volatile') then
    Result := tkKey
  else if KeyComp('_export') then
    Result := tkKey
  else if KeyComp('__export') then
    Result := tkKey
  else
    Result := tkIdentifier;
end;

function TSynCppSyn.Func105: TtkTokenKind;
begin
  if KeyComp('__published') then
    Result := tkKey
  else
    Result := tkIdentifier;
end;

function TSynCppSyn.Func106: TtkTokenKind;
begin
  if KeyComp('explicit') then
    Result := tkKey
  else
    Result := tkIdentifier;
end;

function TSynCppSyn.Func107: TtkTokenKind;
begin
  if KeyComp('typename') then
    Result := tkKey
  else if KeyComp('struct') then
    Result := tkKey
  else
    Result := tkIdentifier;
end;

function TSynCppSyn.Func109: TtkTokenKind;
begin
  if KeyComp('register') then
    Result := tkKey
  else if KeyComp('continue') then
    Result := tkKey
  else if KeyComp('__automated') then
    Result := tkKey
  else
    Result := tkIdentifier;
end;

function TSynCppSyn.Func110: TtkTokenKind;
begin
  if KeyComp('virtual') then
    Result := tkKey
  else
    Result := tkIdentifier;
end;

function TSynCppSyn.Func115: TtkTokenKind;
begin
  if KeyComp('protected') then
    Result := tkKey
  else
    Result := tkIdentifier;
end;

function TSynCppSyn.Func116: TtkTokenKind;
begin
  if KeyComp('operator') then
    Result := tkKey
  else
    Result := tkIdentifier;
end;

function TSynCppSyn.Func123: TtkTokenKind;
begin
  if KeyComp('dynamic_cast') then
    Result := tkKey
  else if KeyComp('const_cast') then
    Result := tkKey
  else
    Result := tkIdentifier;
end;

function TSynCppSyn.Func125: TtkTokenKind;
begin
  if KeyComp('static_cast') then
    Result := tkKey
  else
    Result := tkIdentifier;
end;

function TSynCppSyn.Func141: TtkTokenKind;
begin
  if KeyComp('__property') then
    Result := tkKey
  else
    Result := tkIdentifier;
end;

function TSynCppSyn.Func206: TtkTokenKind;
begin
  if KeyComp('reinterpret_cast') then
    Result := tkKey
  else
    Result := tkIdentifier;
end;

function TSynCppSyn.AltFunc: TtkTokenKind;
begin
  Result := tkIdentifier;
end;

function TSynCppSyn.IdentKind(MayBe: PChar): TtkTokenKind;
var
  HashKey: Integer;
begin
  fToIdent := MayBe;
  HashKey := KeyHash(MayBe);
  if HashKey < 207 then
    Result := fIdentFuncTable[HashKey]
  else
    Result := tkIdentifier;
end;

procedure TSynCppSyn.MakeMethodTables;
var
  I: Char;
begin
  for I := #0 to #255 do
    case I of
      '&': fProcTable[I] := AndSymbolProc;
      #39: fProcTable[I] := AsciiCharProc;
      '@': fProcTable[I] := AtSymbolProc;
      '}': fProcTable[I] := BraceCloseProc;
      '{': fProcTable[I] := BraceOpenProc;
      #13: fProcTable[I] := CRProc;
      ':': fProcTable[I] := ColonProc;
      ',': fProcTable[I] := CommaProc;
      '#': fProcTable[I] := DirectiveProc;
      '=': fProcTable[I] := EqualProc;
      '>': fProcTable[I] := GreaterProc;
      '?': fProcTable[I] := QuestionProc;
      'A'..'Z', 'a'..'z', '_': fProcTable[I] := IdentProc;
      #10: fProcTable[I] := LFProc;
      '<': fProcTable[I] := LowerProc;
      '-': fProcTable[I] := MinusProc;
      '%': fProcTable[I] := ModSymbolProc;
      '!': fProcTable[I] := NotSymbolProc;
      #0: fProcTable[I] := NullProc;
      '0'..'9': fProcTable[I] := NumberProc;
      '|': fProcTable[I] := OrSymbolProc;
      '+': fProcTable[I] := PlusProc;
      '.': fProcTable[I] := PointProc;
      ')': fProcTable[I] := RoundCloseProc;
      '(': fProcTable[I] := RoundOpenProc;
      ';': fProcTable[I] := SemiColonProc;
      '/': fProcTable[I] := SlashProc;
      #1..#9, #11, #12, #14..#32: fProcTable[I] := SpaceProc;
      ']': fProcTable[I] := SquareCloseProc;
      '[': fProcTable[I] := SquareOpenProc;
      '*': fProcTable[I] := StarProc;
      #34: fProcTable[I] := StringProc;
      '~': fProcTable[I] := TildeProc;
      '^': fProcTable[I] := XOrSymbolProc;
    else
      fProcTable[I] := UnknownProc;
    end;
end;

constructor TSynCppSyn.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  fAsmAttri := TSynHighlighterAttributes.Create(SYNS_AttrAssembler);
  AddAttribute(fAsmAttri);
  fCommentAttri := TSynHighlighterAttributes.Create(SYNS_AttrComment);
  fCommentAttri.Style := [fsItalic];
  AddAttribute(fCommentAttri);
  fIdentifierAttri := TSynHighlighterAttributes.Create(SYNS_AttrIdentifier);
  AddAttribute(fIdentifierAttri);
  fInvalidAttri := TSynHighlighterAttributes.Create(SYNS_AttrIllegalChar);
  AddAttribute(fInvalidAttri);
  fKeyAttri := TSynHighlighterAttributes.Create(SYNS_AttrReservedWord);
  fKeyAttri.Style := [fsBold];
  AddAttribute(fKeyAttri);
  fNumberAttri := TSynHighlighterAttributes.Create(SYNS_AttrNumber);
  AddAttribute(fNumberAttri);
  fCharAttri := TSynHighlighterAttributes.Create(SYNS_AttrCharacter);
  AddAttribute(fCharAttri);
  fFloatAttri := TSynHighlighterAttributes.Create(SYNS_AttrFloat);
  AddAttribute(fFloatAttri);
  fHexAttri := TSynHighlighterAttributes.Create(SYNS_AttrHexadecimal);
  AddAttribute(fHexAttri);
  fOctalAttri := TSynHighlighterAttributes.Create(SYNS_AttrOctal);
  AddAttribute(fOctalAttri);
  fSpaceAttri := TSynHighlighterAttributes.Create(SYNS_AttrSpace);
  fSpaceAttri.Foreground := clWindow;
  AddAttribute(fSpaceAttri);
  fStringAttri := TSynHighlighterAttributes.Create(SYNS_AttrString);
  AddAttribute(fStringAttri);
  fSymbolAttri := TSynHighlighterAttributes.Create(SYNS_AttrSymbol);
  AddAttribute(fSymbolAttri);
  fDirecAttri := TSynHighlighterAttributes.Create(SYNS_AttrPreprocessor);
  AddAttribute(fDirecAttri);
  SetAttributesOnChange(DefHighlightChange);
  InitIdent;
  MakeMethodTables;
  fRange := rsUnknown;
  fAsmStart := False;
  fDefaultFilter := SYNS_FilterCPP;
end;

procedure TSynCppSyn.SetLine(NewValue: string; LineNumber: Integer);
begin
  fLine := PChar(NewValue);
  Run := 0;
  fLineNumber := LineNumber;
  Next;
end;

procedure TSynCppSyn.AnsiCProc;
begin
  fTokenID := tkComment;
  case fLine[Run] of
    #0:
      begin
        NullProc;
        Exit;
      end;
    #10:
      begin
        LFProc;
        Exit;
      end;
    #13:
      begin
        CRProc;
        Exit;
      end;
  end;

  while fLine[Run] <> #0 do
    case fLine[Run] of
      '*':
        if fLine[Run + 1] = '/' then
        begin
          Inc(Run, 2);
          if fRange = rsAnsiCAsm then
            fRange := rsAsm
          else if fRange = rsAnsiCAsmBlock then
            fRange := rsAsmBlock
          else if (fRange = rsDirectiveComment) and
            not (fLine[Run] in [#0, #10, #13]) then
            fRange := rsMultiLineDirective
          else
            fRange := rsUnknown;
          Break;
        end
        else
          Inc(Run);
      #10: Break;
      #13: Break;
    else
      Inc(Run);
    end;
end;

procedure TSynCppSyn.AndSymbolProc;
begin
  fTokenID := tkSymbol;
  case fLine[Run + 1] of
    '=':
      begin
        Inc(Run, 2);
        fExtTokenID := xtkAndAssign;
      end;
    '&':
      begin
        Inc(Run, 2);
        fExtTokenID := xtkLogAnd;
      end;
  else
    begin
      Inc(Run);
      fExtTokenID := xtkAnd;
    end;
  end;
end;

procedure TSynCppSyn.AsciiCharProc;
begin
  fTokenID := tkChar;
  repeat
    if fLine[Run] = '\' then
    begin
      if fLine[Run + 1] in [#39, '\'] then
        Inc(Run);
    end;
    Inc(Run);
  until fLine[Run] in [#0, #10, #13, #39];
  if fLine[Run] = #39 then
    Inc(Run);
end;

procedure TSynCppSyn.AtSymbolProc;
begin
  fTokenID := tkUnknown;
  Inc(Run);
end;

procedure TSynCppSyn.BraceCloseProc;
begin
  Inc(Run);
  fTokenID := tkSymbol;
  fExtTokenID := xtkBraceClose;
  if fRange = rsAsmBlock then
    fRange := rsUnknown;
end;

procedure TSynCppSyn.BraceOpenProc;
begin
  Inc(Run);
  fTokenID := tkSymbol;
  fExtTokenID := xtkBraceOpen;
  if fRange = rsAsm then
  begin
    fRange := rsAsmBlock;
    fAsmStart := True;
  end;
end;

procedure TSynCppSyn.CRProc;
begin
  fTokenID := tkSpace;
  Inc(Run);
  if fLine[Run + 1] = #10 then
    Inc(Run);
end;

procedure TSynCppSyn.ColonProc;
begin
  fTokenID := tkSymbol;
  case fLine[Run + 1] of
    ':':
      begin
        Inc(Run, 2);
        fExtTokenID := xtkScopeResolution;
      end;
  else
    begin
      Inc(Run);
      fExtTokenID := xtkColon;
    end;
  end;
end;

procedure TSynCppSyn.CommaProc;
begin
  Inc(Run);
  fTokenID := tkSymbol;
  fExtTokenID := xtkComma;
end;

procedure TSynCppSyn.DirectiveProc;
begin
  if Trim(fLine)[1] <> '#' then // '#' is not the first char on the line, treat it as an invalid char
  begin
    fTokenID := tkUnknown;
    Inc(Run);
    Exit;
  end;
  fTokenID := tkDirective;
  repeat
    if fLine[Run] = '/' then // comment?
    begin
      if fLine[Run + 1] = '/' then // is end of directive as well
      begin
        fRange := rsUnknown;
        Exit;
      end
      else if fLine[Run + 1] = '*' then // might be embedded only
      begin
        fRange := rsDirectiveComment;
        Exit;
      end;
    end;
    if (fLine[Run] = '\') and (fLine[Run + 1] = #0) then // the directive goes on in the next line
    begin
      Inc(Run);
      fRange := rsMultiLineDirective;
      Exit;
    end;
    Inc(Run);
  until fLine[Run] in [#0, #10, #13];
end;

procedure TSynCppSyn.DirectiveEndProc;
begin
  fTokenID := tkDirective;
  case fLine[Run] of
    #0:
      begin
        NullProc;
        Exit;
      end;
    #10:
      begin
        LFProc;
        Exit;
      end;
    #13:
      begin
        CRProc;
        Exit;
      end;
  end;
  fRange := rsUnknown;
  repeat
    case fLine[Run] of
      #0, #10, #13: Break;
      '/': // comment?
        begin
          case fLine[Run + 1] of
            '/': // is end of directive as well
              begin
                fRange := rsUnknown;
                Exit;
              end;
            '*': // might be embedded only
              begin
                fRange := rsDirectiveComment;
                Exit;
              end;
          end;
        end;
      '\': // the directive goes on in the next line
        begin
          if fLine[Run + 1] = #0 then
          begin
            Inc(Run);
            fRange := rsMultiLineDirective;
            Exit;
          end;
        end;
    end;
    Inc(Run);
  until fLine[Run] in [#0, #10, #13];
end;

procedure TSynCppSyn.EqualProc;
begin
  fTokenID := tkSymbol;
  case fLine[Run + 1] of
    '=':
      begin
        Inc(Run, 2);
        fExtTokenID := xtkLogEqual;
      end;
  else
    begin
      Inc(Run);
      fExtTokenID := xtkAssign;
    end;
  end;
end;

procedure TSynCppSyn.GreaterProc;
begin
  fTokenID := tkSymbol;
  case fLine[Run + 1] of
    '=':
      begin
        Inc(Run, 2);
        fExtTokenID := xtkGreaterThanEqual;
      end;
    '>':
      begin
        if fLine[Run + 2] = '=' then
        begin
          Inc(Run, 3);
          fExtTokenID := xtkShiftRightAssign;
        end
        else
        begin
          Inc(Run, 2);
          fExtTokenID := xtkShiftRight;
        end;
      end;
  else
    begin
      Inc(Run);
      fExtTokenID := xtkGreaterThan;
    end;
  end;
end;

procedure TSynCppSyn.QuestionProc;
begin
  fTokenID := tkSymbol;
  fExtTokenID := xtkQuestion;
  Inc(Run);
end;

procedure TSynCppSyn.IdentProc;
begin
  fTokenID := IdentKind((fLine + Run));
  Inc(Run, fStringLen);
  while Identifiers[fLine[Run]] do
    Inc(Run);
end;

procedure TSynCppSyn.LFProc;
begin
  fTokenID := tkSpace;
  Inc(Run);
end;

procedure TSynCppSyn.LowerProc;
begin
  fTokenID := tkSymbol;
  case fLine[Run + 1] of
    '=':
      begin
        Inc(Run, 2);
        fExtTokenID := xtkLessThanEqual;
      end;
    '<':
      begin
        if fLine[Run + 2] = '=' then
        begin
          Inc(Run, 3);
          fExtTokenID := xtkShiftLeftAssign;
        end
        else
        begin
          Inc(Run, 2);
          fExtTokenID := xtkShiftLeft;
        end;
      end;
  else
    begin
      Inc(Run);
      fExtTokenID := xtkLessThan;
    end;
  end;
end;

procedure TSynCppSyn.MinusProc;
begin
  fTokenID := tkSymbol;
  case fLine[Run + 1] of
    '=':
      begin
        Inc(Run, 2);
        fExtTokenID := xtkSubtractAssign;
      end;
    '-':
      begin
        Inc(Run, 2);
        fExtTokenID := xtkDecrement;
      end;
    '>':
      begin
        Inc(Run, 2);
        fExtTokenID := xtkArrow;
      end;
  else
    begin
      Inc(Run);
      fExtTokenID := xtkSubtract;
    end;
  end;
end;

procedure TSynCppSyn.ModSymbolProc;
begin
  fTokenID := tkSymbol;
  case fLine[Run + 1] of
    '=':
      begin
        Inc(Run, 2);
        fExtTokenID := xtkModAssign;
      end;
  else
    begin
      Inc(Run);
      fExtTokenID := xtkMod;
    end;
  end;
end;

procedure TSynCppSyn.NotSymbolProc;
begin
  fTokenID := tkSymbol;
  case fLine[Run + 1] of
    '=':
      begin
        Inc(Run, 2);
        fExtTokenID := xtkNotEqual;
      end;
  else
    begin
      Inc(Run);
      fExtTokenID := xtkLogComplement;
    end;
  end;
end;

procedure TSynCppSyn.NullProc;
begin
  fTokenID := tkNull;
end;

procedure TSynCppSyn.NumberProc;
var
  idx1: Integer; // token[1]
  i: Integer;
begin
  idx1 := Run;
  Inc(Run);
  fTokenID := tkNumber;
  while fLine[Run] in ['0'..'9', 'a'..'f', 'A'..'F', '.', 'u', 'U', 'l', 'L',
    'x', 'X', '-', '+'] do
  begin
    case fLine[Run] of
      '.':
        if fLine[Succ(Run)] = '.' then
          Break
        else if fTokenID <> tkHex then
          fTokenID := tkFloat
        else // invalid
        begin
          fTokenID := tkUnknown;
          Exit;
        end;
      '-', '+':
        begin
          if fTokenID <> tkFloat then // number <> float. an arithmetic operator
            Exit;
          if not (fLine[Pred(Run)] in ['e', 'E']) then
            Exit; // number = float, but no exponent. an arithmetic operator
          if not (fLine[Succ(Run)] in ['0'..'9', '+', '-']) then // invalid
          begin
            Inc(Run);
            fTokenID := tkUnknown;
            Exit;
          end;
        end;
      '0'..'7':
        if (Run = Succ(idx1)) and (fLine[idx1] = '0') then // octal number
          fTokenID := tkOctal;
      '8', '9':
        if (fLine[idx1] = '0') and
          ((fTokenID <> tkHex) and (fTokenID <> tkFloat)) then // invalid octal char
          fTokenID := tkUnknown;
      'a'..'d', 'A'..'D':
        if fTokenID <> tkHex then // invalid char
          Break;
      'e', 'E':
        if fTokenID <> tkHex then
          if fLine[Pred(Run)] in ['0'..'9'] then // exponent
          begin
            for i := idx1 to Pred(Run) do
              if fLine[i] in ['e', 'E'] then // too many exponents
              begin
                fTokenID := tkUnknown;
                Exit;
              end;
            if not (fLine[Succ(Run)] in ['0'..'9', '+', '-']) then
              Break
            else
              fTokenID := tkFloat;
          end
          else // invalid char
            Break;
      'f', 'F':
        if fTokenID <> tkHex then
        begin
          for i := idx1 to Pred(Run) do
            if fLine[i] in ['f', 'F'] then // declaration syntax error
            begin
              fTokenID := tkUnknown;
              Exit;
            end;
          if fTokenID = tkFloat then
          begin
            if fLine[Pred(Run)] in ['l', 'L'] then // can't mix
              Break;
          end
          else
            fTokenID := tkFloat;
        end;
      'l', 'L':
        begin
          for i := idx1 to Run - 2 do
            if fLine[i] in ['l', 'L'] then // declaration syntax error
            begin
              fTokenID := tkUnknown;
              Exit;
            end;
          if fTokenID = tkFloat then
            if fLine[Pred(Run)] in ['f', 'F'] then // can't mix
              Break;
        end;
      'u', 'U':
        if fTokenID = tkFloat then // not allowed
          Break
        else
          for i := idx1 to Pred(Run) do
            if fLine[i] in ['u', 'U'] then // declaration syntax error
            begin
              fTokenID := tkUnknown;
              Exit;
            end;
      'x', 'X':
        if (Run = Succ(idx1)) and // 0x... 'x' must be second char
          (fLine[idx1] = '0') and // 0x...
          (fLine[Succ(Run)] in ['0'..'9', 'a'..'f', 'A'..'F']) then // 0x... must be continued with a number
          fTokenID := tkHex
        else // invalid char
        begin
          if not Identifiers[fLine[Succ(Run)]] and
            (fLine[Succ(idx1)] in ['x', 'X']) then
          begin
            Inc(Run); // highlight 'x' too
            fTokenID := tkUnknown;
          end;
          Break;
        end;
    end;
    Inc(Run);
  end;
  if fLine[Run] in ['A'..'Z', 'a'..'z', '_'] then
    fTokenID := tkUnknown;
end;

procedure TSynCppSyn.OrSymbolProc;
begin
  fTokenID := tkSymbol;
  case fLine[Run + 1] of
    '=':
      begin
        Inc(Run, 2);
        fExtTokenID := xtkIncOrAssign;
      end;
    '|':
      begin
        Inc(Run, 2);
        fExtTokenID := xtkLogOr;
      end;
  else
    begin
      Inc(Run);
      fExtTokenID := xtkIncOr;
    end;
  end;
end;

procedure TSynCppSyn.PlusProc;
begin
  fTokenID := tkSymbol;
  case fLine[Run + 1] of
    '=':
      begin
        Inc(Run, 2);
        fExtTokenID := xtkAddAssign;
      end;
    '+':
      begin
        Inc(Run, 2);
        fExtTokenID := xtkIncrement;
      end;
  else
    begin
      Inc(Run);
      fExtTokenID := xtkAdd;
    end;
  end;
end;

procedure TSynCppSyn.PointProc;
begin
  fTokenID := tkSymbol;
  if (fLine[Run + 1] = '.') and (fLine[Run + 2] = '.') then
  begin
    Inc(Run, 3);
    fExtTokenID := xtkEllipse;
  end
  else if fLine[Run + 1] in ['0'..'9'] then
  begin
    Dec(Run); // the number starts with the point
    NumberProc;
  end
  else
  begin
    Inc(Run);
    fExtTokenID := xtkPoint;
  end;
end;

procedure TSynCppSyn.RoundCloseProc;
begin
  Inc(Run);
  fTokenID := tkSymbol;
  fExtTokenID := xtkRoundClose;
end;

procedure TSynCppSyn.RoundOpenProc;
begin
  Inc(Run);
  fTokenID := tkSymbol;
  fExtTokenID := xtkRoundOpen;
end;

procedure TSynCppSyn.SemiColonProc;
begin
  Inc(Run);
  fTokenID := tkSymbol;
  fExtTokenID := xtkSemiColon;
  if fRange = rsAsm then
    fRange := rsUnknown;
end;

procedure TSynCppSyn.SlashProc;
begin
  case fLine[Run + 1] of
    '/':
      begin
        fTokenID := tkComment;
        Inc(Run, 2);
        while not (fLine[Run] in [#0, #10, #13]) do
          Inc(Run);
      end;
    '*':
      begin
        fTokenID := tkComment;
        if fRange = rsAsm then
          fRange := rsAnsiCAsm
        else if fRange = rsAsmBlock then
          fRange := rsAnsiCAsmBlock
        else if fRange <> rsDirectiveComment then
          fRange := rsAnsiC;
        Inc(Run, 2);
        while fLine[Run] <> #0 do
          case fLine[Run] of
            '*':
              if fLine[Run + 1] = '/' then
              begin
                Inc(Run, 2);
                if fRange = rsDirectiveComment then
                  fRange := rsMultiLineDirective
                else if fRange = rsAnsiCAsm then
                  fRange := rsAsm
                else if fRange = rsAnsiCAsmBlock then
                  fRange := rsAsmBlock
                else
                  fRange := rsUnknown;
                Break;
              end
              else
                Inc(Run);
            #10, #13:
              begin
                if fRange = rsDirectiveComment then
                  fRange := rsAnsiC;
                Break;
              end;
          else
            Inc(Run);
          end;
      end;
    '=':
      begin
        Inc(Run, 2);
        fTokenID := tkSymbol;
        fExtTokenID := xtkDivideAssign;
      end;
  else
    begin
      Inc(Run);
      fTokenID := tkSymbol;
      fExtTokenID := xtkDivide;
    end;
  end;
end;

procedure TSynCppSyn.SpaceProc;
begin
  Inc(Run);
  fTokenID := tkSpace;
  while fLine[Run] in [#1..#9, #11, #12, #14..#32] do
    Inc(Run);
end;

procedure TSynCppSyn.SquareCloseProc;
begin
  Inc(Run);
  fTokenID := tkSymbol;
  fExtTokenID := xtkSquareClose;
end;

procedure TSynCppSyn.SquareOpenProc;
begin
  Inc(Run);
  fTokenID := tkSymbol;
  fExtTokenID := xtkSquareOpen;
end;

procedure TSynCppSyn.StarProc;
begin
  fTokenID := tkSymbol;
  case fLine[Run + 1] of
    '=':
      begin
        Inc(Run, 2);
        fExtTokenID := xtkMultiplyAssign;
      end;
  else
    begin
      Inc(Run);
      fExtTokenID := xtkStar;
    end;
  end;
end;

procedure TSynCppSyn.StringProc;
begin
  fTokenID := tkString;
  repeat
    if fLine[Run] = '\' then
      case fLine[Run + 1] of
        #34, '\': Inc(Run);
        #0:
          begin
            Inc(Run);
            fRange := rsMultiLineString;
            Exit;
          end;
      end;
    Inc(Run);
  until fLine[Run] in [#0, #10, #13, #34];
  if fLine[Run] = #34 then
    Inc(Run);
end;

procedure TSynCppSyn.StringEndProc;
begin
  fTokenID := tkString;
  case fLine[Run] of
    #0:
      begin
        NullProc;
        Exit;
      end;
    #10:
      begin
        LFProc;
        Exit;
      end;
    #13:
      begin
        CRProc;
        Exit;
      end;
  end;
  fRange := rsUnknown;
  repeat
    case fLine[Run] of
      #0, #10, #13, #34: Break;
      '\':
        case fLine[Run + 1] of
          #34, '\': Inc(Run);
          #0:
            begin
              Inc(Run);
              fRange := rsMultiLineString;
              Exit;
            end;
        end;
    end;
    Inc(Run);
  until fLine[Run] in [#0, #10, #13, #34];
  if fLine[Run] = #34 then
    Inc(Run);
end;

procedure TSynCppSyn.TildeProc;
begin
  Inc(Run);
  fTokenID := tkSymbol;
  fExtTokenID := xtkBitComplement;
end;

procedure TSynCppSyn.XOrSymbolProc;
begin
  fTokenID := tkSymbol;
  case fLine[Run + 1] of
    '=':
      begin
        Inc(Run, 2);
        fExtTokenID := xtkXorAssign;
      end;
  else
    begin
      Inc(Run);
      fExtTokenID := xtkXor;
    end;
  end;
end;

procedure TSynCppSyn.UnknownProc;
begin
{$IFDEF SYN_MBCSSUPPORT}
  if fLine[Run] in LeadBytes then
    Inc(Run, 2)
  else
{$ENDIF}
    Inc(Run);
  fTokenID := tkUnknown;
end;

procedure TSynCppSyn.Next;
begin
  fAsmStart := False;
  fTokenPos := Run;
  case fRange of
    rsAnsiC, rsAnsiCAsm, rsAnsiCAsmBlock, rsDirectiveComment: AnsiCProc;
    rsMultiLineDirective: DirectiveEndProc;
    rsMultiLineString: StringEndProc;
  else
    begin
      fRange := rsUnknown;
      fProcTable[fLine[Run]];
    end;
  end;
end;

function TSynCppSyn.GetDefaultAttribute(Index: integer): TSynHighlighterAttributes;
begin
  case Index of
    SYN_ATTR_COMMENT: Result := fCommentAttri;
    SYN_ATTR_IDENTIFIER: Result := fIdentifierAttri;
    SYN_ATTR_KEYWORD: Result := fKeyAttri;
    SYN_ATTR_STRING: Result := fStringAttri;
    SYN_ATTR_WHITESPACE: Result := fSpaceAttri;
    SYN_ATTR_SYMBOL: Result := fSymbolAttri;
  else
    Result := nil;
  end;
end;

function TSynCppSyn.GetEol: Boolean;
begin
  Result := fTokenID = tkNull;
end;

function TSynCppSyn.GetRange: Pointer;
begin
  Result := Pointer(fRange);
end;

function TSynCppSyn.GetToken: string;
var
  Len: LongInt;
begin
  Len := Run - fTokenPos;
  SetString(Result, (fLine + fTokenPos), Len);
end;

function TSynCppSyn.GetExtTokenID: TxtkTokenKind;
begin
  Result := fExtTokenID;
end;

function TSynCppSyn.GetTokenID: TtkTokenKind;
begin
  Result := fTokenID;
  if ((fRange = rsAsm) or (fRange = rsAsmBlock)) and not fAsmStart and
    not (fTokenID in [tkComment, tkSpace, tkNull]) then
    Result := tkAsm;
end;

function TSynCppSyn.GetTokenAttribute: TSynHighlighterAttributes;
begin
  case fTokenID of
    tkAsm: Result := fAsmAttri;
    tkComment: Result := fCommentAttri;
    tkDirective: Result := fDirecAttri;
    tkIdentifier: Result := fIdentifierAttri;
    tkKey: Result := fKeyAttri;
    tkNumber: Result := fNumberAttri;
    tkFloat: Result := fFloatAttri;
    tkHex: Result := fHexAttri;
    tkOctal: Result := fOctalAttri;
    tkSpace: Result := fSpaceAttri;
    tkString: Result := fStringAttri;
    tkChar: Result := fCharAttri;
    tkSymbol: Result := fSymbolAttri;
    tkUnknown: Result := fInvalidAttri;
  else
    Result := nil;
  end;
end;

function TSynCppSyn.GetTokenKind: integer;
begin
  Result := Ord(GetTokenID);
end;

function TSynCppSyn.GetTokenPos: Integer;
begin
  Result := fTokenPos;
end;

procedure TSynCppSyn.ResetRange;
begin
  fRange := rsUnknown;
end;

procedure TSynCppSyn.SetRange(Value: Pointer);
begin
  fRange := TRangeState(Value);
end;

procedure TSynCppSyn.EnumUserSettings(settings: TStrings);
begin
  { returns the user settings that exist in the registry }
  with TRegistry.Create do
  begin
    try
      RootKey := HKEY_LOCAL_MACHINE;
      if OpenKeyReadOnly('\SOFTWARE\Borland\C++Builder') then
      begin
        try
          GetKeyNames(settings);
        finally
          CloseKey;
        end;
      end;
    finally
      Free;
    end;
  end;
end;

function TSynCppSyn.UseUserSettings(settingIndex: integer): boolean;
// Possible parameter values:
//   index into TStrings returned by EnumUserSettings
// Possible return values:
//   true : settings were read and used
//   false: problem reading settings or invalid version specified - old settings
//          were preserved

  function ReadCPPBSettings(settingIndex: integer): boolean;

    function ReadCPPBSetting(settingTag: string; attri: TSynHighlighterAttributes; key: string): boolean;

      function ReadCPPB1(settingTag: string; attri: TSynHighlighterAttributes; name: string): boolean;
      var
        i: integer;
      begin
        for i := 1 to Length(name) do
          if name[i] = ' ' then
            name[i] := '_';
        Result := attri.LoadFromBorlandRegistry(HKEY_CURRENT_USER,
          '\SOFTWARE\Borland\C++Builder\' + settingTag + '\Highlight', name, true);
      end;

      function ReadCPPB3OrMore(settingTag: string; attri: TSynHighlighterAttributes; key: string): boolean;
      begin
        Result := attri.LoadFromBorlandRegistry(HKEY_CURRENT_USER,
          '\Software\Borland\C++Builder\' + settingTag + '\Editor\Highlight', key, false);
      end;

    begin
      try
        if settingTag[1] = '1' then
          Result := ReadCPPB1(settingTag, attri, key)
        else
          Result := ReadCPPB3OrMore(settingTag, attri, key);
      except
        Result := false;
      end;
    end;

  var
    tmpStringAttri: TSynHighlighterAttributes;
    tmpCharAttri: TSynHighlighterAttributes;
    tmpNumberAttri: TSynHighlighterAttributes;
    tmpFloatAttri: TSynHighlighterAttributes;
    tmpHexAttri: TSynHighlighterAttributes;
    tmpOctalAttri: TSynHighlighterAttributes;
    tmpKeyAttri: TSynHighlighterAttributes;
    tmpSymbolAttri: TSynHighlighterAttributes;
    tmpAsmAttri: TSynHighlighterAttributes;
    tmpCommentAttri: TSynHighlighterAttributes;
    tmpIdentifierAttri: TSynHighlighterAttributes;
    tmpInvalidAttri: TSynHighlighterAttributes;
    tmpSpaceAttri: TSynHighlighterAttributes;
    tmpDirecAttri: TSynHighlighterAttributes;
    s: TStringList;

  begin
    s := TStringList.Create;
    try
      EnumUserSettings(s);
      if settingIndex >= s.Count then
        Result := false
      else
      begin
        tmpStringAttri := TSynHighlighterAttributes.Create('');
        tmpCharAttri := TSynHighlighterAttributes.Create('');
        tmpNumberAttri := TSynHighlighterAttributes.Create('');
        tmpFloatAttri := TSynHighlighterAttributes.Create('');
        tmpHexAttri := TSynHighlighterAttributes.Create('');
        tmpOctalAttri := TSynHighlighterAttributes.Create('');
        tmpKeyAttri := TSynHighlighterAttributes.Create('');
        tmpSymbolAttri := TSynHighlighterAttributes.Create('');
        tmpAsmAttri := TSynHighlighterAttributes.Create('');
        tmpCommentAttri := TSynHighlighterAttributes.Create('');
        tmpIdentifierAttri := TSynHighlighterAttributes.Create('');
        tmpInvalidAttri := TSynHighlighterAttributes.Create('');
        tmpSpaceAttri := TSynHighlighterAttributes.Create('');
        tmpDirecAttri := TSynHighlighterAttributes.Create('');
        tmpStringAttri.Assign(fStringAttri);
        tmpCharAttri.Assign(fCharAttri);
        tmpNumberAttri.Assign(fNumberAttri);
        tmpFloatAttri.Assign(fFloatAttri);
        tmpHexAttri.Assign(fHexAttri);
        tmpOctalAttri.Assign(fOctalAttri);
        tmpKeyAttri.Assign(fKeyAttri);
        tmpSymbolAttri.Assign(fSymbolAttri);
        tmpAsmAttri.Assign(fAsmAttri);
        tmpCommentAttri.Assign(fCommentAttri);
        tmpIdentifierAttri.Assign(fIdentifierAttri);
        tmpInvalidAttri.Assign(fInvalidAttri);
        tmpSpaceAttri.Assign(fSpaceAttri);
        tmpDirecAttri.Assign(fDirecAttri);
        if s[settingIndex][1] = '1' then
          Result := ReadCPPBSetting(s[settingIndex], fAsmAttri, 'Plain text')
        else
          Result := ReadCPPBSetting(s[settingIndex], fAsmAttri, 'Assembler');
        Result := Result and
          ReadCPPBSetting(s[settingIndex], fCommentAttri, 'Comment') and
          ReadCPPBSetting(s[settingIndex], fIdentifierAttri, 'Identifier') and
          ReadCPPBSetting(s[settingIndex], fInvalidAttri, 'Illegal Char') and
          ReadCPPBSetting(s[settingIndex], fKeyAttri, 'Reserved word') and
          ReadCPPBSetting(s[settingIndex], fNumberAttri, 'Integer') and
          ReadCPPBSetting(s[settingIndex], fFloatAttri, 'Float') and
          ReadCPPBSetting(s[settingIndex], fHexAttri, 'Hex') and
          ReadCPPBSetting(s[settingIndex], fOctalAttri, 'Octal') and
          ReadCPPBSetting(s[settingIndex], fSpaceAttri, 'Whitespace') and
          ReadCPPBSetting(s[settingIndex], fStringAttri, 'String') and
          ReadCPPBSetting(s[settingIndex], fCharAttri, 'Character') and
          ReadCPPBSetting(s[settingIndex], fSymbolAttri, 'Symbol') and
          ReadCPPBSetting(s[settingIndex], fDirecAttri, 'Preprocessor');
        if not Result then
        begin
          fStringAttri.Assign(tmpStringAttri);
          fCharAttri.Assign(tmpCharAttri);
          fNumberAttri.Assign(tmpNumberAttri);
          fFloatAttri.Assign(tmpFloatAttri);
          fHexAttri.Assign(tmpHexAttri);
          fOctalAttri.Assign(tmpOctalAttri);
          fKeyAttri.Assign(tmpKeyAttri);
          fSymbolAttri.Assign(tmpSymbolAttri);
          fAsmAttri.Assign(tmpAsmAttri);
          fCommentAttri.Assign(tmpCommentAttri);
          fIdentifierAttri.Assign(tmpIdentifierAttri);
          fInvalidAttri.Assign(tmpInvalidAttri);
          fSpaceAttri.Assign(tmpSpaceAttri);
          fDirecAttri.Assign(tmpDirecAttri);
        end;
        tmpStringAttri.Free;
        tmpCharAttri.Free;
        tmpNumberAttri.Free;
        tmpFloatAttri.Free;
        tmpHexAttri.Free;
        tmpOctalAttri.Free;
        tmpKeyAttri.Free;
        tmpSymbolAttri.Free;
        tmpAsmAttri.Free;
        tmpCommentAttri.Free;
        tmpIdentifierAttri.Free;
        tmpInvalidAttri.Free;
        tmpSpaceAttri.Free;
        tmpDirecAttri.Free;
      end;
    finally
      s.Free;
    end;
  end;

begin
  Result := ReadCPPBSettings(settingIndex);
end;

function TSynCppSyn.GetIdentChars: TSynIdentChars;
begin
  Result := TSynValidStringChars;
end;

function TSynCppSyn.IsFilterStored: Boolean;
begin
  Result := fDefaultFilter <> SYNS_FilterCPP;
end;

class function TSynCppSyn.GetLanguageName: string;
begin
  Result := SYNS_LangCPP;
end;

class function TSynCppSyn.GetCapabilities: TSynHighlighterCapabilities;
begin
  Result := inherited GetCapabilities + [hcUserSettings];
end;

function TSynCppSyn.GetSampleSource: string;
begin
  Result := '// Syntax Highlighting'#13#10 +
    'void __fastcall TForm1::Button1Click(TObject *Sender)'#13#10 +
    '{'#13#10 +
    '  int number = 123456;'#13#10 +
    '  char c = ''a'';'#13#10 +
    '  Caption = "The number is " + IntToStr(i);'#13#10 +
    '  for (int i = 0; i <= number; i++)'#13#10 +
    '  {'#13#10 +
    '    x -= 0xff;'#13#10 +
    '    x -= 023;'#13#10 +
    '    x += 1.0;'#13#10 +
    '    x += @; /* illegal character */'#13#10 +
    '  }'#13#10 +
    '  #ifdef USE_ASM'#13#10 +
    '    asm'#13#10 +
    '    {'#13#10 +
    '      ASM MOV AX, 0x1234'#13#10 +
    '      ASM MOV i, AX'#13#10 +
    '    }'#13#10 +
    '  #endif'#13#10 +
    '}';
end;

initialization
  MakeIdentTable;
  RegisterPlaceableHighlighter(TSynCppSyn);
end.
