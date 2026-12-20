unit GameUnit177;
{$I oc3.inc}

{ Pascal tokenizer of the script compiler (native code 0x518804..0x519184): TDSPasToken adds the keyword code to
  the base token, TDSPasTokenizer classifies identifiers as keywords. Both classes live in this native code range
  (VMTs 0x518788 and 0x5187E8). Ported from this repository's decomp/ recovery and the disassembly of
  decomp/game-g/cossacks.exe. Overrides keep the names of the base virtuals of dsCommon (slots 0 and 1). }

interface

uses
  SysUtils, dsCommon;

type
  TDSPasToken = class(TDSToken)
  public
    FOperator: Byte;                                  { 20  keyword code, 0 = none }
    procedure Sub_00517300; override;                 { 0x518804  Clear }
    procedure Sub_0051732C(Source: TDSToken); override; { 0x518810  Assign }
  end;

  TDSPasTokenizer = class(TDSTokenizer)
  public
    FPasPrevToken: TDSPasToken;                       { 24 }
    FPasToken: TDSPasToken;                           { 28 }
    FPasNextToken: TDSPasToken;                       { 2C }
    procedure Sub_00517E00; override;                 { 0x5190F0  create the token objects }
    procedure Sub_00517458; override;                 { 0x51881C  next token, keyword classification }
  end;

{ current token is keyword Keyword: then advance }
function Sub_00519134(Parser: TDSPasTokenizer; Keyword: Byte): Boolean;

implementation

procedure TDSPasToken.Sub_00517300;
begin
  FOperator := 0;
  inherited Sub_00517300;
end;

procedure TDSPasToken.Sub_0051732C(Source: TDSToken);
var
  K: Byte;
begin
  K := TDSPasToken(Source).FOperator;
  FOperator := K;
  inherited Sub_0051732C(Source);
end;

procedure TDSPasTokenizer.Sub_00517E00;
begin
  FPasPrevToken := TDSPasToken.Create;
  FPasToken := TDSPasToken.Create;
  FPasNextToken := TDSPasToken.Create;
  FPrevToken := FPasPrevToken;
  FToken := FPasToken;
  FNextToken := FPasNextToken;
end;

procedure TDSPasTokenizer.Sub_00517458;
var
  K: Byte;
  T: AnsiString;
begin
  inherited Sub_00517458;
  K := 0;
  if FPasNextToken.FKind = 27 then
  begin
    inherited Sub_00517458;
    if (FPasNextToken.FKind = 5) and SameText(FPasNextToken.FText, 'debug') then K := $30;
    FPasNextToken.FKind := 27;
  end
  else if FPasNextToken.FKind = 5 then
  begin
    T := FPasNextToken.FText;
    case UpCase(T[1]) of
      'A':
        if SameText(T, 'and') then K := $1D
        else if SameText(T, 'array') then K := $1C
        else if SameText(T, 'args') then K := $14;
      'B':
        if SameText(T, 'break') then K := $C
        else if SameText(T, 'begin') then K := $1A;
      'C':
        if SameText(T, 'case') then K := $2
        else if SameText(T, 'const') then K := $17
        else if SameText(T, 'continue') then K := $D
        else if SameText(T, 'class') then K := $2A
        else if SameText(T, 'constructor') then K := $6;
      'D':
        if SameText(T, 'do') then K := $E
        else if SameText(T, 'div') then K := $21
        else if SameText(T, 'downto') then K := $10
        else if SameText(T, 'destructor') then K := $7;
      'E':
        if SameText(T, 'exit') then K := $1
        else if SameText(T, 'else') then K := $13
        else if SameText(T, 'end') then K := $1B
        else if SameText(T, 'except') then K := $26;
      'F':
        if SameText(T, 'for') then K := $B
        else if SameText(T, 'false') then K := $19
        else if SameText(T, 'function') then K := $4
        else if SameText(T, 'finally') then K := $27;
      'G':
        if SameText(T, 'global') then K := $15;
      'I':
        if SameText(T, 'if') then K := $11;
      'M':
        if SameText(T, 'mod') then K := $22;
      'N':
        if SameText(T, 'not') then K := $20;
      'O':
        if SameText(T, 'or') then K := $1E
        else if SameText(T, 'of') then K := $3;
      'P':
        if SameText(T, 'procedure') then K := $5
        else if SameText(T, 'packed') then K := $2B
        else if SameText(T, 'private') then K := $2C
        else if SameText(T, 'protected') then K := $2D
        else if SameText(T, 'public') then K := $2E;
      'R':
        if SameText(T, 'repeat') then K := $9
        else if SameText(T, 'record') then K := $29;
      'S':
        if SameText(T, 'shl') then K := $23
        else if SameText(T, 'shr') then K := $24
        else if SameText(T, 'self') then K := $2F;
      'T':
        if SameText(T, 'to') then K := $F
        else if SameText(T, 'then') then K := $12
        else if SameText(T, 'true') then K := $18
        else if SameText(T, 'type') then K := $28
        else if SameText(T, 'try') then K := $25;
      'U':
        if SameText(T, 'until') then K := $A;
      'V':
        if SameText(T, 'var') then K := $16;
      'W':
        if SameText(T, 'while') then K := $8;
      'X':
        if SameText(T, 'xor') then K := $1F;
    end;
  end;
  if K <> 0 then
  begin
    FPasNextToken.FKind := 6;
    FPasNextToken.FOperator := K;
  end;
end;

function Sub_00519134(Parser: TDSPasTokenizer; Keyword: Byte): Boolean;
begin
  Result := Keyword = TDSPasToken(Parser.FToken).FOperator;
  if Result then
    Parser.Sub_00517C98;
end;

end.
