unit D7Val;
{$I oc3.inc}
{$GOTO ON}

{ Delphi 7 compatible text -> Extended conversion: the System routine behind Val(S, X, Code) for real X
  (0x403FB8 in the game image, with its power-of-ten scaling 0x4040C4). FPC's Val uses another algorithm and can
  differ in the last bit, so units that parse numbers from game data (model files, scripts) call this one to get
  the original values. Written from the disassembly; the power tables are the 80-bit constants of the image.
  On the i386 target (x87 extended precision, as the original) the results are identical; on win64 Extended is
  Double and the tables are converted (compile check only). }

interface

{ Val(S, Result, Code) of Delphi 7: Code = 0 on success, else the 1-based position of the first bad character
  (1 for an empty string). On failure Result is the unscaled, unsigned value read so far, as in the original. }
function D7ValExt(const S: AnsiString; out Code: Integer): Extended;

{ System.@Pow10 (0x4040BC -> 0x4040C4): R * 10^E with the image's power tables, under the current control word }
function D7Pow10(R: Extended; E: Integer): Extended;

implementation

type
  TExt10 = array[0..9] of Byte;

const
  cPow10Lo: array[0..31] of TExt10 = (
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
  cPow10Mid: array[0..15] of TExt10 = (
    ($96, $22, $81, $45, $40, $7C, $6F, $FC, $65, $40),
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
  cPow10Hi: array[0..9] of TExt10 = (
    ($62, $A2, $95, $07, $DC, $D8, $3E, $B8, $39, $46),
    ($C7, $91, $0E, $A6, $AE, $A0, $19, $E3, $A3, $46),
    ($17, $0C, $75, $81, $86, $75, $76, $C9, $48, $4D),
    ($E4, $A7, $93, $39, $3B, $35, $B8, $B2, $ED, $53),
    ($E5, $5D, $3D, $C5, $5D, $3B, $8B, $9E, $92, $5A),
    ($A6, $F0, $A1, $20, $C0, $54, $A5, $8C, $37, $61),
    ($8B, $5A, $8B, $D8, $25, $5D, $89, $F9, $DB, $67),
    ($F8, $F3, $27, $BF, $A2, $C8, $5D, $DD, $80, $6E),
    ($9B, $97, $20, $8A, $02, $52, $60, $C4, $25, $75),
    ($F0, $59, $D5, $6E, $62, $11, $35, $AE, $CA, $7B));

  cInfinity: TExt10 = ($00, $00, $00, $00, $00, $00, $00, $80, $FF, $7F);

{$IFDEF OC3_EXTENDED_IS_DOUBLE}
function X10(const B: TExt10): Extended;
var
  M: QWord;
  E: Integer;
  I: Integer;
begin
  M := 0;
  for I := 7 downto 0 do
    M := (M shl 8) or B[I];
  E := (B[9] and $7F) shl 8 or B[8];
  if E = $7FFF then
    Result := 1.0 / 0.0
  else
    Result := M / 9223372036854775808.0 * Exp((E - 16383) * Ln(2.0));
end;
{$ELSE}
function X10(const B: TExt10): Extended; inline;
begin
  Result := PExtended(@B)^;
end;
{$ENDIF}

{ 0x4040C4: R * 10^E }
function D7Pow10(R: Extended; E: Integer): Extended;
var
  N: Cardinal;
begin
  if E < 0 then
  begin
{$PUSH}{$Q-}{$R-}
    E := -E;
{$POP}
    if E = Low(Integer) then
    begin
      { the original goes on with $80000000 and divides by a value far behind its table, by 0 where the memory
        is empty }
      N := 0;
      R := R / N;
      Result := R;
      Exit;
    end;
    if E >= $1400 then
    begin
      Result := 0;
      Exit;
    end;
    N := Cardinal(E);
    R := R / X10(cPow10Lo[N and $1F]);
    N := N shr 5;
    if N <> 0 then
    begin
      if (N and $F) <> 0 then
        R := R / X10(cPow10Mid[N and $F]);
      N := N shr 4;
      if N <> 0 then
        R := R / X10(cPow10Hi[N]);
    end;
  end
  else if E > 0 then
  begin
    if E >= $1400 then
    begin
      Result := X10(cInfinity);
      Exit;
    end;
    N := Cardinal(E);
    R := R * X10(cPow10Lo[N and $1F]);
    N := N shr 5;
    if N <> 0 then
    begin
      if (N and $F) <> 0 then
        R := R * X10(cPow10Mid[N and $F]);
      N := N shr 4;
      if N <> 0 then
        R := R * X10(cPow10Hi[N]);
    end;
  end;
  Result := R;
end;

{ 0x403FB8 }
function D7ValExt(const S: AnsiString; out Code: Integer): Extended;
var
  P, Start: PAnsiChar;
  C, D: Byte;
  R: Extended;
  E, EV: Integer;
  Neg, ENeg: Boolean;

  function Next: Byte;
  begin
    Result := Byte(P^);
    Inc(P);
  end;

label
  Done, Scale, Fail;
begin
  R := 0;
  E := 0;
  EV := 0;
  D := 0;
  Start := PAnsiChar(Pointer(S));
  P := Start;
  if P = nil then
  begin
    Code := 1;
    Result := 0;
    Exit;
  end;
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
  if C = 0 then
    goto Fail;
  { integer digits }
  while True do
  begin
    D := Byte(C - $30);
    if D > 9 then
      Break;
    R := R * 10.0;
    R := R + D;
    C := Next;
    if C = 0 then
      goto Done;
  end;
  if D = $FE then                     { '.' }
  begin
    C := Next;
    if C = 0 then
      goto Done;
    while True do
    begin
      D := Byte(C - $30);
      if D > 9 then
        Break;
      R := R * 10.0;
      R := R + D;
      Dec(E);
      C := Next;
      if C = 0 then
        goto Done;
    end;
  end;
  if (D <> $15) and (D <> $35) then   { 'E' / 'e' }
    goto Fail;
  C := Next;
  ENeg := False;
  if C = Ord('-') then
  begin
    ENeg := True;
    C := Next;
  end
  else if C = Ord('+') then
    C := Next;
  D := Byte(C - $30);
  if D > 9 then
    goto Fail;
  EV := D;
  while True do
  begin
    C := Next;
    if C = 0 then
      Break;
    D := Byte(C - $30);
    if D > 9 then
      goto Fail;
    EV := EV * 10 + D;
  end;
  if ENeg then
    EV := -EV;
  { the original keeps the exponent sign in AH: only the low byte of the decimal count survives }
  E := ShortInt(E and $FF);
  goto Scale;
Done:
  EV := 0;
Scale:
  R := D7Pow10(R, E + EV);
  if Neg then
    R := -R;
  Code := 0;
  Result := R;
  Exit;
Fail:
  Code := P - Start;
  Result := R;
end;

end.
