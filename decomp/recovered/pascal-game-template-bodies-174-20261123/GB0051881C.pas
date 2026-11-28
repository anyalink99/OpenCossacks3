unit GB0051881C;
//! TDSPasTokenizer.sub_0051881C @TDSPasTokenizer.sub_0051881C
interface
type
TToken = class(TObject)
  F4: Integer;
  Text: string;
  Pad0: array[0..$13-$C] of Byte;
  Kind: Byte;
  Pad1: array[0..$1F-$15] of Byte;
  F20: Byte;
end;
TDSPasTokenizer = class(TObject)
  Pad0: array[0..$2B-4] of Byte;
  FToken: TToken;
  procedure dep_00517458;
  procedure sub_0051881C;
end;
function dep_0040BE30(const S1, S2: string): Boolean;
function dep_004033E0(Ch: Char): Char;
implementation
function dep_0040BE30(const S1, S2: string): Boolean; begin Result := False; end;
function dep_004033E0(Ch: Char): Char; begin Result := Ch; end;
procedure TDSPasTokenizer.dep_00517458; begin end;
procedure TDSPasTokenizer.sub_0051881C;
var K: Byte;
begin
  dep_00517458;
  K := 0;
  if FToken.Kind = 27 then
  begin
    dep_00517458;
    if (FToken.Kind = 5) and dep_0040BE30(FToken.Text, 'debug') then K := $30;
    FToken.Kind := 27;
  end
  else if FToken.Kind = 5 then
    case dep_004033E0(FToken.Text[1]) of
      'A':
        if dep_0040BE30(FToken.Text, 'and') then K := $1D
        else if dep_0040BE30(FToken.Text, 'array') then K := $1C
        else if dep_0040BE30(FToken.Text, 'args') then K := $14;
      'B':
        if dep_0040BE30(FToken.Text, 'break') then K := $C
        else if dep_0040BE30(FToken.Text, 'begin') then K := $1A;
      'C':
        if dep_0040BE30(FToken.Text, 'case') then K := $2
        else if dep_0040BE30(FToken.Text, 'const') then K := $17
        else if dep_0040BE30(FToken.Text, 'continue') then K := $D
        else if dep_0040BE30(FToken.Text, 'class') then K := $2A
        else if dep_0040BE30(FToken.Text, 'constructor') then K := $6;
      'D':
        if dep_0040BE30(FToken.Text, 'do') then K := $E
        else if dep_0040BE30(FToken.Text, 'div') then K := $21
        else if dep_0040BE30(FToken.Text, 'downto') then K := $10
        else if dep_0040BE30(FToken.Text, 'destructor') then K := $7;
      'E':
        if dep_0040BE30(FToken.Text, 'exit') then K := $1
        else if dep_0040BE30(FToken.Text, 'else') then K := $13
        else if dep_0040BE30(FToken.Text, 'end') then K := $1B
        else if dep_0040BE30(FToken.Text, 'except') then K := $26;
      'F':
        if dep_0040BE30(FToken.Text, 'for') then K := $B
        else if dep_0040BE30(FToken.Text, 'false') then K := $19
        else if dep_0040BE30(FToken.Text, 'function') then K := $4
        else if dep_0040BE30(FToken.Text, 'finally') then K := $27;
      'G':
        if dep_0040BE30(FToken.Text, 'global') then K := $15;
      'I':
        if dep_0040BE30(FToken.Text, 'if') then K := $11;
      'N':
        if dep_0040BE30(FToken.Text, 'not') then K := $20;
      'M':
        if dep_0040BE30(FToken.Text, 'mod') then K := $22;
      'O':
        if dep_0040BE30(FToken.Text, 'or') then K := $1E
        else if dep_0040BE30(FToken.Text, 'of') then K := $3;
      'P':
        if dep_0040BE30(FToken.Text, 'procedure') then K := $5
        else if dep_0040BE30(FToken.Text, 'packed') then K := $2B
        else if dep_0040BE30(FToken.Text, 'private') then K := $2C
        else if dep_0040BE30(FToken.Text, 'protected') then K := $2D
        else if dep_0040BE30(FToken.Text, 'public') then K := $2E;
      'R':
        if dep_0040BE30(FToken.Text, 'repeat') then K := $9
        else if dep_0040BE30(FToken.Text, 'record') then K := $29;
      'S':
        if dep_0040BE30(FToken.Text, 'shl') then K := $23
        else if dep_0040BE30(FToken.Text, 'shr') then K := $24
        else if dep_0040BE30(FToken.Text, 'self') then K := $2F;
      'T':
        if dep_0040BE30(FToken.Text, 'to') then K := $F
        else if dep_0040BE30(FToken.Text, 'then') then K := $12
        else if dep_0040BE30(FToken.Text, 'true') then K := $18
        else if dep_0040BE30(FToken.Text, 'type') then K := $28
        else if dep_0040BE30(FToken.Text, 'try') then K := $25;
      'V':
        if dep_0040BE30(FToken.Text, 'var') then K := $16;
      'U':
        if dep_0040BE30(FToken.Text, 'until') then K := $A;
      'W':
        if dep_0040BE30(FToken.Text, 'while') then K := $8;
      'X':
        if dep_0040BE30(FToken.Text, 'xor') then K := $1F;
    end;
  if K <> 0 then
  begin
    FToken.Kind := 6;
    FToken.F20 := K;
  end;
end;
end.
