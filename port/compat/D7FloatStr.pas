unit D7FloatStr;
{ Delphi 7 SysUtils.FloatToStr (FloatToText, ffGeneral, precision 15, digits 0) for Extended values, written from
  the disassembly of the game executable:
    SysUtils.FloatToStr     0x40EA70  FloatToText(Buffer, Value, fvExtended, ffGeneral, 15, 0)
    SysUtils.FloatToText    0x40E45C  general format 0x40E565, exponent writer 0x40E418, 'INF'/'NAN' 0x40E54C
    SysUtils.FloatToDecimal 0x40E730  Extended branch 0x40E75D: 18 BCD digits through FBSTP, then decimal rounding
    System.@Pow10           0x4040BC  scaling by the three power-of-ten tables at 0x404177 / 0x4042AD / 0x404343
  FPC's FloatToStr differs in two ways that change the text the game writes into its parser structs (network
  packets, saved games, replays, .osw files):
    - values in [1E-5, 1E-4) are written fixed ('0.0000123') where Delphi 7 switches to 'E' notation ('1.23E-5');
    - the 15th digit is rounded from the exact binary value, Delphi rounds the 18 BCD digits (double rounding),
      so about 1 value in 60000 differs in the last digit;
    - FloatToStr(Single) is an own FPC overload that prints at most 9 digits ('0.1000000015' instead of
      '0.100000001490116'); Delphi 7 widens the Single to Extended.
  The x87 sequence (FABS, scaling, FRNDINT, compare with 1E18, FBSTP) is reproduced, so the digits are the same
  under the game's control word. On win64 (compile check only) the FPC routine is used. }
{$I oc3.inc}

interface

{ Delphi 7 FloatToStr(Value): DecimalSeparator of DefaultFormatSettings, as the original's global }
function D7FloatToStr(const Value: Extended): AnsiString;
{ FloatToText(ffGeneral, Precision, Digits): Digits is the least number of exponent digits }
function D7FloatToTextGeneral(const Value: Extended; Precision, Digits: Integer): AnsiString;
{ Delphi 7 Format('%g') / Format('%.<Precision>g') (SysUtils.Format 0x40DDF8: ffGeneral, precision 15 when none
  is given, 3 exponent digits): FPC's Format writes 17 digits and the shortest exponent }
function D7FormatG(const Value: Extended; Precision: Integer = 15): AnsiString;
{ FloatToText(ffFixed / ffNumber, 18, Digits) (0x40E5F8): Digits decimals (at most 18); a value of more than 18
  integer digits is written general. Thousands: ffNumber, the ThousandSeparator between groups of three. }
function D7FloatToTextFixed(const Value: Extended; Digits: Integer; Thousands: Boolean = False): AnsiString;
{ FloatToText(ffExponent, Precision, Digits) (0x40E5C1): Precision digits (2..18, zeros added), 'E', the sign
  of the exponent always, at least Digits exponent digits (Digits above 4: none) }
function D7FloatToTextExponent(const Value: Extended; Precision, Digits: Integer): AnsiString;
{ Delphi 7 SysUtils.Format (0x40DDF8) for the floating point types ('e', 'f', 'g', 'n'; dispatch 0x40E297):
  'f'/'n' are FloatToText(18, the given precision or 2), 'e'/'g' FloatToText(the given precision or 15, 3).
  The other specifiers and 'm' go to FPC's Format one by one; '*' widths: the whole text to FPC's Format. }
function D7Format(const Fmt: AnsiString; const Args: array of const): AnsiString;

implementation

uses
  SysUtils;

{$IFDEF CPUI386}

type
  TD7Ext80 = array[0..9] of Byte;
  TD7FloatRec = record
    Exponent: SmallInt;
    Negative: Boolean;
    Digits: array[0..20] of AnsiChar;   { NUL terminated }
  end;

const
  cInfinity: TD7Ext80 = ($00, $00, $00, $00, $00, $00, $00, $80, $FF, $7F);   { 0x40416D }
  { 10^0 .. 10^31 }
  cPow10Lo: array[0..31] of TD7Ext80 = (
    ($00, $00, $00, $00, $00, $00, $00, $80, $FF, $3F),
    ($00, $00, $00, $00, $00, $00, $00, $A0, $02, $40),
    ($00, $00, $00, $00, $00, $00, $00, $C8, $05, $40),
    ($00, $00, $00, $00, $00, $00, $00, $FA, $08, $40),
    ($00, $00, $00, $00, $00, $00, $40, $9C, $0C, $40),
    ($00, $00, $00, $00, $00, $00, $50, $C3, $0F, $40),
    ($00, $00, $00, $00, $00, $00, $24, $F4, $12, $40),
    ($00, $00, $00, $00, $00, $80, $96, $98, $16, $40),
    ($00, $00, $00, $00, $00, $20, $BC, $BE, $19, $40),
    ($00, $00, $00, $00, $00, $28, $6B, $EE, $1C, $40),
    ($00, $00, $00, $00, $00, $F9, $02, $95, $20, $40),
    ($00, $00, $00, $00, $40, $B7, $43, $BA, $23, $40),
    ($00, $00, $00, $00, $10, $A5, $D4, $E8, $26, $40),
    ($00, $00, $00, $00, $2A, $E7, $84, $91, $2A, $40),
    ($00, $00, $00, $80, $F4, $20, $E6, $B5, $2D, $40),
    ($00, $00, $00, $A0, $31, $A9, $5F, $E3, $30, $40),
    ($00, $00, $00, $04, $BF, $C9, $1B, $8E, $34, $40),
    ($00, $00, $00, $C5, $2E, $BC, $A2, $B1, $37, $40),
    ($00, $00, $40, $76, $3A, $6B, $0B, $DE, $3A, $40),
    ($00, $00, $E8, $89, $04, $23, $C7, $8A, $3E, $40),
    ($00, $00, $62, $AC, $C5, $EB, $78, $AD, $41, $40),
    ($00, $80, $7A, $17, $B7, $26, $D7, $D8, $44, $40),
    ($00, $90, $AC, $6E, $32, $78, $86, $87, $48, $40),
    ($00, $B4, $57, $0A, $3F, $16, $68, $A9, $4B, $40),
    ($00, $A1, $ED, $CC, $CE, $1B, $C2, $D3, $4E, $40),
    ($A0, $84, $14, $40, $61, $51, $59, $84, $52, $40),
    ($C8, $A5, $19, $90, $B9, $A5, $6F, $A5, $55, $40),
    ($3A, $0F, $20, $F4, $27, $8F, $CB, $CE, $58, $40),
    ($84, $09, $94, $F8, $78, $39, $3F, $81, $5C, $40),
    ($E5, $0B, $B9, $36, $D7, $07, $8F, $A1, $5F, $40),
    ($DF, $4E, $67, $04, $CD, $C9, $F2, $C9, $62, $40),
    ($96, $22, $81, $45, $40, $7C, $6F, $FC, $65, $40));
  { 10^32 .. 10^480 in steps of 32 }
  cPow10Mid: array[1..15] of TD7Ext80 = (
    ($9E, $B5, $70, $2B, $A8, $AD, $C5, $9D, $69, $40),
    ($D5, $A6, $CF, $FF, $49, $1F, $78, $C2, $D3, $40),
    ($A3, $14, $9B, $C5, $16, $AB, $B3, $EF, $3D, $41),
    ($E0, $8C, $E9, $80, $C9, $47, $BA, $93, $A8, $41),
    ($AA, $17, $E6, $7F, $2B, $A1, $16, $B6, $12, $42),
    ($6B, $55, $27, $39, $8D, $F7, $70, $E0, $7C, $42),
    ($30, $C9, $3C, $E3, $FF, $96, $52, $8A, $E7, $42),
    ($8E, $DE, $F9, $9D, $FB, $EB, $7E, $AA, $51, $43),
    ($8C, $2F, $6A, $5C, $19, $FC, $26, $D2, $BB, $43),
    ($76, $E3, $CC, $F2, $29, $2F, $84, $81, $26, $44),
    ($D2, $0A, $90, $DB, $00, $27, $A4, $9F, $90, $44),
    ($17, $AA, $F8, $AE, $10, $E3, $C5, $C4, $FA, $44),
    ($59, $9C, $B0, $E9, $07, $9C, $8A, $F2, $64, $45),
    ($D4, $F3, $F7, $EB, $E1, $4A, $7A, $95, $CF, $45),
    ($62, $A2, $95, $07, $DC, $D8, $3E, $B8, $39, $46));
  { 10^512 .. 10^4608 in steps of 512 }
  cPow10Hi: array[1..9] of TD7Ext80 = (
    ($C7, $91, $0E, $A6, $AE, $A0, $19, $E3, $A3, $46),
    ($17, $0C, $75, $81, $86, $75, $76, $C9, $48, $4D),
    ($E4, $A7, $93, $39, $3B, $35, $B8, $B2, $ED, $53),
    ($E5, $5D, $3D, $C5, $5D, $3B, $8B, $9E, $92, $5A),
    ($A6, $F0, $A1, $20, $C0, $54, $A5, $8C, $37, $61),
    ($8B, $5A, $8B, $D8, $25, $5D, $89, $F9, $DB, $67),
    ($F8, $F3, $27, $BF, $A2, $C8, $5D, $DD, $80, $6E),
    ($9B, $97, $20, $8A, $02, $52, $60, $C4, $25, $75),
    ($F0, $59, $D5, $6E, $62, $11, $35, $AE, $CA, $7B));


{ System.@Pow10 0x4040BC: X * 10^E (X / 10^-E for E < 0); |E| >= 5120 gives INF / 0 }
function D7Pow10(const X: Extended; E: Integer): Extended;
var
  N: Integer;
begin
  Result := X;
  if E = 0 then Exit;
  if E > 0 then
  begin
    if E >= $1400 then
    begin
      Result := PExtended(@cInfinity)^;
      Exit;
    end;
    Result := Result * PExtended(@cPow10Lo[E and $1F])^;
    N := E shr 5;
    if N = 0 then Exit;
    if (N and $F) <> 0 then Result := Result * PExtended(@cPow10Mid[N and $F])^;
    N := N shr 4;
    if N <> 0 then Result := Result * PExtended(@cPow10Hi[N])^;
  end
  else
  begin
    E := -E;
    if E >= $1400 then
    begin
      Result := 0;
      Exit;
    end;
    Result := Result / PExtended(@cPow10Lo[E and $1F])^;
    N := E shr 5;
    if N = 0 then Exit;
    if (N and $F) <> 0 then Result := Result / PExtended(@cPow10Mid[N and $F])^;
    N := N shr 4;
    if N <> 0 then Result := Result / PExtended(@cPow10Hi[N])^;
  end;
end;

{ FRNDINT under the current control word }
function D7RoundInt(X: Extended): Extended; assembler;
asm
        fld     tbyte ptr [X]
        frndint
end;

{ 0x40E7C0: FLD 1E18 / FCOMP X / test C3|C0, so an unordered compare (an unnormal value) also divides }
function D7NotBelow(X: Extended; Limit: Pointer): Boolean; assembler;
asm
        fld     tbyte ptr [X]
        fld     tbyte ptr [eax]
        fcompp
        fnstsw  ax
        test    ax, $4100
        setnz   al
end;

{ FBSTP: 18 packed BCD digits (bytes 0..8, low digits first) and the sign byte 9 }
procedure D7StoreBCD(X: Extended; BCD: Pointer); assembler;
asm
        mov     eax, BCD
        fld     tbyte ptr [X]
        fbstp   tbyte ptr [eax]
        fwait
end;

{ SysUtils.FloatToDecimal 0x40E730, the Extended branch 0x40E75D }
procedure D7FloatToDecimal(var Rec: TD7FloatRec; const Value: Extended; Precision, Decimals: Integer);
var
  W: Word;
  ExpField, E, I, D: Integer;
  Mant: QWord;
  X: Extended;
  BCD: TD7Ext80;
begin
  W := PWord(PByte(@Value) + 8)^;
  ExpField := W and $7FFF;
  Rec.Digits[0] := #0;
  if ExpField = 0 then
  begin
    Rec.Exponent := 0;                                   { zero and denormals }
    Rec.Negative := False;
    Exit;
  end;
  if ExpField = $7FFF then
  begin
    Mant := PQWord(@Value)^;
    if ((Mant shr 63) = 0) or (Mant = QWord($8000000000000000)) then
    begin
      Rec.Exponent := $7FFF;                             { INF, signed }
      Rec.Negative := (W shr 15) <> 0;
    end
    else
    begin
      Rec.Exponent := SmallInt($8000);                   { NAN }
      Rec.Negative := False;
    end;
    Exit;
  end;
  E := SarLongint((ExpField - $3FFF) * $4D10, 16) + 1;
  X := D7RoundInt(D7Pow10(Abs(Value), 18 - E));
  if D7NotBelow(X, @cPow10Lo[18]) then                { 1E18 <= X }
  begin
    X := X / 10;
    Inc(E);
  end;
  D7StoreBCD(X, @BCD);
  for I := 0 to 8 do
  begin
    Rec.Digits[I * 2] := AnsiChar(Ord('0') + (BCD[8 - I] shr 4));
    Rec.Digits[I * 2 + 1] := AnsiChar(Ord('0') + (BCD[8 - I] and $F));
  end;
  Rec.Digits[18] := #0;
  D := E + Decimals;
  if D < 0 then
  begin
    Rec.Digits[0] := #0;
    Rec.Exponent := 0;
    Rec.Negative := False;
    Exit;
  end;
  if Cardinal(D) >= Cardinal(Precision) then D := Precision;
  if (D < 18) and (Rec.Digits[D] >= '5') then
  begin
    repeat                                               { round up }
      Rec.Digits[D] := #0;
      Dec(D);
      if D < 0 then
      begin
        Rec.Digits[0] := '1';
        Rec.Digits[1] := #0;
        Inc(E);
        Break;
      end;
      Inc(Rec.Digits[D]);
    until Rec.Digits[D] <= '9';
  end
  else
  begin
    if D >= 18 then D := 18;
    repeat                                               { cut and drop trailing zeros }
      Rec.Digits[D] := #0;
      Dec(D);
      if D < 0 then
      begin
        Rec.Exponent := E;
        Rec.Negative := False;
        Exit;
      end;
    until Rec.Digits[D] <> '0';
  end;
  Rec.Exponent := E;
  Rec.Negative := (W shr 15) <> 0;
end;

function D7FloatToStr(const Value: Extended): AnsiString;
begin
  Result := D7FloatToTextGeneral(Value, 15, 0);
end;

function D7FloatToTextGeneral(const Value: Extended; Precision, Digits: Integer): AnsiString;
var
  Rec: TD7FloatRec;
  DS: AnsiChar;
  P, N, Ex: Integer;
  UseExp: Boolean;
  S: AnsiString;
begin
  { 0x40E4A4: the precision is held in 2..18 }
  if Precision < 2 then
    Precision := 2
  else if Precision > 18 then
    Precision := 18;
  DS := DefaultFormatSettings.DecimalSeparator;
  D7FloatToDecimal(Rec, Value, Precision, 9999);
  Result := '';
  if (Rec.Exponent = $7FFF) or (Rec.Exponent = SmallInt($8000)) then
  begin
    if Rec.Negative then Result := '-';
    if Rec.Exponent = $7FFF then Result := Result + 'INF' else Result := Result + 'NAN';
    Exit;
  end;
  if Rec.Negative then Result := '-';
  P := 0;
  N := Rec.Exponent;
  UseExp := False;
  if (N > Precision) or (N < -3) then
  begin
    N := 1;
    UseExp := True;
  end;
  if N <= 0 then
  begin
    Result := Result + '0';
    if Rec.Digits[0] = #0 then Exit;
    Result := Result + DS + StringOfChar('0', -N);
  end
  else
  begin
    while (N > 0) and (Rec.Digits[P] <> #0) do           { integer digits }
    begin
      Result := Result + Rec.Digits[P];
      Inc(P);
      Dec(N);
    end;
    if N > 0 then
      Result := Result + StringOfChar('0', N)
    else if Rec.Digits[P] <> #0 then
      Result := Result + DS;
  end;
  while Rec.Digits[P] <> #0 do                           { fraction digits }
  begin
    Result := Result + Rec.Digits[P];
    Inc(P);
  end;
  if UseExp then
  begin
    Result := Result + 'E';
    if Rec.Digits[0] = #0 then
      Ex := 0
    else
      Ex := Rec.Exponent - 1;
    if Ex < 0 then
    begin
      Result := Result + '-';
      Ex := -Ex;
    end;
    if Cardinal(Digits) > 4 then                          { 0x40E5DE: more than 4 exponent digits are none }
      Digits := 0;
    Str(Ex, S);
    while Length(S) < Digits do
      S := '0' + S;
    Result := Result + S;
  end;
end;

function D7FloatToTextFixed(const Value: Extended; Digits: Integer; Thousands: Boolean): AnsiString;
var
  Rec: TD7FloatRec;
  DS, TS: AnsiChar;
  P, N, Group: Integer;
begin
  if Digits >= 18 then
    Digits := 18;
  D7FloatToDecimal(Rec, Value, 18, Digits);
  if (Rec.Exponent = $7FFF) or (Rec.Exponent = SmallInt($8000)) or (Rec.Exponent > 18) then
    Exit(D7FloatToTextGeneral(Value, 18, Digits));       { INF / NAN, and more than 18 integer digits }
  DS := DefaultFormatSettings.DecimalSeparator;
  TS := DefaultFormatSettings.ThousandSeparator;
  if Rec.Negative then Result := '-' else Result := '';
  P := 0;
  N := Rec.Exponent;
  if N <= 0 then
    Result := Result + '0'
  else
  begin
    if Thousands then
      Group := (N - 1) mod 3 + 1
    else
      Group := 0;
    repeat
      if Rec.Digits[P] <> #0 then
      begin
        Result := Result + Rec.Digits[P];
        Inc(P);
      end
      else
        Result := Result + '0';
      Dec(N);
      if N = 0 then Break;
      Dec(Group);
      if (Group = 0) and (TS <> #0) then
      begin
        Result := Result + TS;
        Group := 3;
      end;
    until False;
    N := 0;
  end;
  if Digits = 0 then Exit;
  if DS <> #0 then
    Result := Result + DS;
  while (N < 0) and (Digits > 0) do                      { the zeros after the separator }
  begin
    Result := Result + '0';
    Dec(Digits);
    Inc(N);
  end;
  while Digits > 0 do
  begin
    if Rec.Digits[P] <> #0 then
    begin
      Result := Result + Rec.Digits[P];
      Inc(P);
    end
    else
      Result := Result + '0';
    Dec(Digits);
  end;
end;

function D7FloatToTextExponent(const Value: Extended; Precision, Digits: Integer): AnsiString;
var
  Rec: TD7FloatRec;
  P, I, Ex: Integer;
  S: AnsiString;

  function Next: AnsiChar;
  begin
    if Rec.Digits[P] <> #0 then
    begin
      Result := Rec.Digits[P];
      Inc(P);
    end
    else
      Result := '0';
  end;

begin
  if Precision < 2 then
    Precision := 2
  else if Precision > 18 then
    Precision := 18;
  D7FloatToDecimal(Rec, Value, Precision, 9999);
  if (Rec.Exponent = $7FFF) or (Rec.Exponent = SmallInt($8000)) then
  begin
    if Rec.Negative then Result := '-' else Result := '';
    if Rec.Exponent = $7FFF then Result := Result + 'INF' else Result := Result + 'NAN';
    Exit;
  end;
  if Rec.Negative then Result := '-' else Result := '';
  P := 0;
  Result := Result + Next + DefaultFormatSettings.DecimalSeparator;
  for I := 1 to Precision - 1 do
    Result := Result + Next;
  Result := Result + 'E';
  if Rec.Digits[0] = #0 then
    Ex := 0
  else
    Ex := Rec.Exponent - 1;
  if Ex < 0 then
  begin
    Result := Result + '-';
    Ex := -Ex;
  end
  else
    Result := Result + '+';
  if Cardinal(Digits) > 4 then
    Digits := 0;
  Str(Ex, S);
  while Length(S) < Digits do
    S := '0' + S;
  Result := Result + S;
end;

{$ELSE}

function D7FloatToStr(const Value: Extended): AnsiString;
begin
  Result := FloatToStr(Value);
end;

function D7FloatToTextFixed(const Value: Extended; Digits: Integer; Thousands: Boolean): AnsiString;
begin
  if Thousands then
    Result := FloatToStrF(Value, ffNumber, 18, Digits)
  else
    Result := FloatToStrF(Value, ffFixed, 18, Digits);
end;

function D7FloatToTextExponent(const Value: Extended; Precision, Digits: Integer): AnsiString;
begin
  Result := FloatToStrF(Value, ffExponent, Precision, Digits);
end;

function D7FloatToTextGeneral(const Value: Extended; Precision, Digits: Integer): AnsiString;
begin
  Result := FloatToStrF(Value, ffGeneral, Precision, Digits);
end;

{$ENDIF}

function D7FormatG(const Value: Extended; Precision: Integer): AnsiString;
begin
  { 0x40E2DB: a precision above 18 (none given is -1) is 15, three exponent digits }
  if Cardinal(Precision) > 18 then
    Precision := 15;
  Result := D7FloatToTextGeneral(Value, Precision, 3);
end;

function D7Format(const Fmt: AnsiString; const Args: array of const): AnsiString;
var
  I, J, K, ArgIndex, Index, Width, Prec: Integer;
  One: array[0..0] of TVarRec;
  Left: Boolean;
  C: AnsiChar;
  Spec, S: AnsiString;
  V: Extended;
begin
  if Pos('*', Fmt) > 0 then
    Exit(SysUtils.Format(Fmt, Args));
  Result := '';
  ArgIndex := 0;
  I := 1;
  while I <= Length(Fmt) do
  begin
    if Fmt[I] <> '%' then
    begin
      Result := Result + Fmt[I];
      Inc(I);
      Continue;
    end;
    if (I < Length(Fmt)) and (Fmt[I + 1] = '%') then
    begin
      Result := Result + '%';
      Inc(I, 2);
      Continue;
    end;
    { % [index :] [-] [width] [. prec] type }
    J := I + 1;
    Index := -1;
    Left := False;
    Width := -1;
    Prec := -1;
    S := '';
    while (J <= Length(Fmt)) and (Fmt[J] in ['0'..'9']) do
    begin
      S := S + Fmt[J];
      Inc(J);
    end;
    if (J <= Length(Fmt)) and (Fmt[J] = ':') then
    begin
      Index := StrToIntDef(string(S), 0);
      S := '';
      Inc(J);
    end;
    K := J;                                              { the specifier without its index }
    if (S = '') and (J <= Length(Fmt)) and (Fmt[J] = '-') then
    begin
      Left := True;
      Inc(J);
    end;
    if S = '' then
      while (J <= Length(Fmt)) and (Fmt[J] in ['0'..'9']) do
      begin
        S := S + Fmt[J];
        Inc(J);
      end;
    if S <> '' then
      Width := StrToIntDef(string(S), 0);
    if (J <= Length(Fmt)) and (Fmt[J] = '.') then
    begin
      Inc(J);
      S := '';
      while (J <= Length(Fmt)) and (Fmt[J] in ['0'..'9']) do
      begin
        S := S + Fmt[J];
        Inc(J);
      end;
      Prec := StrToIntDef(string(S), 0);
    end;
    if J > Length(Fmt) then
      Exit(SysUtils.Format(Fmt, Args));                  { FPC raises as Delphi does }
    C := UpCase(Fmt[J]);
    if Index < 0 then K := I + 1;
    Spec := '%' + Copy(Fmt, K, J - K + 1);
    if Index >= 0 then
      ArgIndex := Index;
    if ArgIndex > High(Args) then
      Exit(SysUtils.Format(Fmt, Args));
    if (C in ['E', 'F', 'G', 'N']) and (Args[ArgIndex].VType in [vtExtended, vtCurrency]) then
    begin
      if Args[ArgIndex].VType = vtExtended then
        V := Args[ArgIndex].VExtended^
      else
        V := Args[ArgIndex].VCurrency^;
      case C of
        'E', 'G':
          begin
            if Cardinal(Prec) > 18 then Prec := 15;
            if C = 'E' then
              S := D7FloatToTextExponent(V, Prec, 3)
            else
              S := D7FloatToTextGeneral(V, Prec, 3);
          end;
      else
        if Cardinal(Prec) > 18 then Prec := 2;
        S := D7FloatToTextFixed(V, Prec, C = 'N');
      end;
      if Length(S) < Width then
        if Left then
          S := S + StringOfChar(' ', Width - Length(S))
        else
          S := StringOfChar(' ', Width - Length(S)) + S;
    end
    else
    begin
      One[0] := Args[ArgIndex];
      S := SysUtils.Format(Spec, One);
    end;
    Result := Result + S;
    Inc(ArgIndex);
    I := J + 1;
  end;
end;

end.
