unit D7StrFloat;
{ Delphi 7 text -> number conversions, written from the disassembly of the game executable:
    SysUtils.TextToFloat    0x40E95C  skip blanks 0x40EA13, digit scan 0x40EA1E, exponent scan 0x40EA3A,
                                      scaling System.@Pow10 0x4040BC (D7Val.D7Pow10)
    SysUtils.StrToFloatDef  0x40EAD0  TryStrToFloat (Extended) 0x40EB0C, (Double) 0x40EB28, (Single) 0x40EB54
    System.@ValLong         0x403C80  behind Val(S, Integer, Code), StrToInt, StrToIntDef 0x40C9B4,
                                      TryStrToInt 0x40C9CC
  FPC's routines accept another syntax:
    - TextToFloat: FPC trims every character <= ' ' (tabs, CR, LF), rejects any string containing the thousand
      separator or a '.' when the separator is another character, and parses 'INF' / 'NAN'. Delphi 7 skips only
      blanks (#32), accepts '.' or '1E' or '1E+' (value 0 / 1), stops reading the exponent at 500 or more, and
      fails when the scaling overflows (x87 status IE or OE);
    - the value is built digit by digit on the x87 (x*10 + d at 64-bit precision, then one @Pow10 scaling), so the
      last bits differ from FPC's Val;
    - @ValLong skips only blanks (FPC also tabs), knows '$', 'x', 'X', '0x', '0X' (FPC also '%' binary and '&'
      octal), stops at a #0 inside the string and has no 255 character limit; on failure Val's Code is the
      1-based position after the bad character as the original computes it, and TryStrToInt still stores the
      value read so far.
  The game's DecimalSeparator is the global of DefaultFormatSettings (the original reads the SysUtils global). }
{$I oc3.inc}

interface

{ TextToFloat(Buffer, Value, fvExtended) of Delphi 7. Value is written on success and on an overflow (then False). }
function D7TextToFloat(Buffer: PAnsiChar; var Value: Extended; DecSep: AnsiChar): Boolean; overload;
function D7TextToFloat(Buffer: PAnsiChar; var Value: Extended): Boolean; overload;

function D7StrToFloat(const S: AnsiString): Extended;
function D7StrToFloatDef(const S: AnsiString; const Default: Extended): Extended;
function D7TryStrToFloat(const S: AnsiString; out Value: Extended): Boolean; overload;
function D7TryStrToFloat(const S: AnsiString; out Value: Double): Boolean; overload;
function D7TryStrToFloat(const S: AnsiString; out Value: Single): Boolean; overload;

{ System.@ValLong: Val(S, Integer, Code) }
function D7ValLong(const S: AnsiString; out Code: Integer): Integer;
function D7StrToInt(const S: AnsiString): Integer;
function D7StrToIntDef(const S: AnsiString; Default: Integer): Integer;
function D7TryStrToInt(const S: AnsiString; out Value: Integer): Boolean;

implementation

uses
  SysUtils, D7Val;

const
  SD7InvalidFloat = '''%s'' is not a valid floating point value';
  SD7InvalidInteger = '''%s'' is not a valid integer value';
  cTextToFloatCW: Word = $133F;   { 0x8F28A4: all exceptions masked, 64-bit precision, round to nearest }

{$IFDEF CPUI386}
function GetCW: Word; assembler; nostackframe;
asm
        push    eax
        fnstcw  word ptr [esp]
        pop     eax
end;

procedure ClearAndLoadCW(CW: Word); assembler; nostackframe;
asm
        push    eax
        fnclex
        fldcw   word ptr [esp]
        pop     eax
end;

function GetSW: Word; assembler; nostackframe;
asm
        fnstsw  ax
end;
{$ELSE}
function GetCW: Word; begin Result := 0; end;
procedure ClearAndLoadCW(CW: Word); begin end;
function GetSW: Word; begin Result := 0; end;
{$ENDIF}

{ 0x40E95C }
function D7TextToFloat(Buffer: PAnsiChar; var Value: Extended; DecSep: AnsiChar): Boolean;
var
  P, Start: PAnsiChar;
  R: Extended;
  Sign, ESign: AnsiChar;
  E, X, N: Integer;
  SavedCW: Word;
  D: Byte;
begin
  Result := False;
  SavedCW := GetCW;
  ClearAndLoadCW(cTextToFloatCW);
  R := 0;
  P := Buffer;
  while P^ = ' ' do                                { 0x40EA13 }
    Inc(P);
  Sign := P^;
  if (Sign = '+') or (Sign = '-') then
    Inc(P);
  Start := P;
  while True do                                    { 0x40EA1E: integer digits, the count is dropped }
  begin
    D := Byte(Ord(P^) - Ord('0'));
    if D > 9 then
      Break;
    R := R * 10;
    R := R + D;
    Inc(P);
  end;
  E := 0;
  if P^ = DecSep then
  begin
    Inc(P);
    N := 0;
    while True do
    begin
      D := Byte(Ord(P^) - Ord('0'));
      if D > 9 then
        Break;
      R := R * 10;
      R := R + D;
      Inc(N);
      Inc(P);
    end;
    E := -N;
  end;
  if P <> Start then
  begin
    if (Byte(P^) and $DF) = $45 then              { 'E' / 'e' }
    begin
      Inc(P);
      ESign := P^;                                 { 0x40EA3A }
      if (ESign = '+') or (ESign = '-') then
        Inc(P);
      X := 0;
      repeat
        D := Byte(Ord(P^) - Ord('0'));
        if D > 9 then
          Break;
        Inc(P);
        X := X * 10 + D;
      until Cardinal(X) >= 500;
      if ESign = '-' then
        X := -X;
      E := E + X;
    end;
    while P^ = ' ' do
      Inc(P);
    if P^ = #0 then
    begin
      R := D7Pow10(R, E);
      if Sign = '-' then
        R := -R;
      Value := R;
      Result := (GetSW and 9) = 0;                  { IE or OE }
    end;
  end;
  ClearAndLoadCW(SavedCW);
end;

function D7TextToFloat(Buffer: PAnsiChar; var Value: Extended): Boolean;
begin
  Result := D7TextToFloat(Buffer, Value, AnsiChar(DefaultFormatSettings.DecimalSeparator));
end;

{ 0x4058C0: nil -> '' }
function CStr(const S: AnsiString): PAnsiChar; inline;
begin
  if Pointer(S) = nil then
    Result := ''
  else
    Result := PAnsiChar(Pointer(S));
end;

function D7StrToFloat(const S: AnsiString): Extended;
begin
  if not D7TextToFloat(CStr(S), Result) then
    raise EConvertError.CreateFmt(SD7InvalidFloat, [S]);
end;

{ 0x40EAD0 }
function D7StrToFloatDef(const S: AnsiString; const Default: Extended): Extended;
var
  V: Extended;
begin
  V := 0;
  if not D7TextToFloat(CStr(S), V) then
    V := Default;
  Result := V;
end;

{ 0x40EB0C: the Extended overload converts straight into Value }
function D7TryStrToFloat(const S: AnsiString; out Value: Extended): Boolean;
begin
  Result := D7TextToFloat(CStr(S), Value);
end;

{ 0x40EB28 }
function D7TryStrToFloat(const S: AnsiString; out Value: Double): Boolean;
var
  V: Extended;
begin
  V := 0;
  Result := D7TextToFloat(CStr(S), V);
  if Result then
    Value := V;
end;

{ 0x40EB54 }
function D7TryStrToFloat(const S: AnsiString; out Value: Single): Boolean;
var
  V: Extended;
begin
  V := 0;
  Result := D7TextToFloat(CStr(S), V);
  if Result then
    Value := V;
end;

{ 0x403C80 }
{$PUSH}{$Q-}{$R-}  { wraps as in the original (negation of $80000000, digit by subtraction) }
function D7ValLong(const S: AnsiString; out Code: Integer): Integer;
var
  Start, P: PAnsiChar;
  V, Limit: Cardinal;
  C, D: Byte;
  Neg: Boolean;

  function Next: Byte; inline;
  begin
    Result := Byte(P^);
    Inc(P);
  end;

label
  Digits, EndDigits, Hex, Empty, Fail, Success;
begin
  V := 0;
  Start := PAnsiChar(Pointer(S));
  P := Start;
  if P = nil then
    goto Empty;
  Limit := $0CCCCCCC;
  repeat
    C := Next;
  until C <> $20;
  Neg := False;
  if C = Ord('-') then
  begin
    Neg := True;
    C := Next;
  end
  else if C = Ord('+') then
    C := Next;
  if (C = Ord('$')) or (C = Ord('x')) or (C = Ord('X')) then
    goto Hex;
  if C = Ord('0') then
  begin
    C := Next;
    if (C = Ord('x')) or (C = Ord('X')) then
      goto Hex;
    if C = 0 then
      goto EndDigits;
  end
  else if C = 0 then
    goto Fail;
Digits:
  D := Byte(C - $30);
  if D > 9 then
    goto Fail;
  if V > Limit then
    goto Fail;
  V := V * 10 + D;
  C := Next;
  if C <> 0 then
    goto Digits;
EndDigits:
  if Neg then
  begin
    V := Cardinal(-Integer(V));
    if Integer(V) <= 0 then
      goto Success;
    goto Fail;
  end;
  if Integer(V) >= 0 then
    goto Success;
  goto Fail;
Hex:
  Limit := $0FFFFFFF;
  C := Next;
  if C = 0 then
    goto Empty;
  repeat
    if C >= Ord('a') then
      Dec(C, $20);
    D := Byte(C - $30);
    if D > 9 then
    begin
      D := Byte(D - $11);
      if D > 5 then
        goto Fail;
      Inc(D, 10);
    end;
    if V > Limit then
      goto Fail;
    V := (V shl 4) + D;
    C := Next;
  until C = 0;
  if Neg then
    V := Cardinal(-Integer(V));
  goto Success;
Empty:
  Inc(P);
Fail:
  Code := P - Start;
  Result := Integer(V);
  Exit;
Success:
  Code := 0;
  Result := Integer(V);
end;
{$POP}

function D7StrToInt(const S: AnsiString): Integer;
var
  E: Integer;
begin
  Result := D7ValLong(S, E);
  if E <> 0 then
    raise EConvertError.CreateFmt(SD7InvalidInteger, [S]);
end;

{ 0x40C9B4 }
function D7StrToIntDef(const S: AnsiString; Default: Integer): Integer;
var
  E: Integer;
begin
  Result := D7ValLong(S, E);
  if E <> 0 then
    Result := Default;
end;

{ 0x40C9CC: Value is stored also on failure }
function D7TryStrToInt(const S: AnsiString; out Value: Integer): Boolean;
var
  E: Integer;
begin
  Value := D7ValLong(S, E);
  Result := E = 0;
end;

end.
