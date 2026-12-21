unit GameUnit368;
{$I oc3.inc}

{ Tokenizer of the script compiler's opcode library (native unit at 0x5214D8..0x521FCB): TX64_Token (VMT 0x52145C,
  parent dsCommon.TDSToken, InstanceSize $2C) carries an operand descriptor (+20, six bytes) and a value (+28);
  TX64_Tokenizer (VMT 0x5214BC, parent TDSTokenizer, InstanceSize $30) creates TX64_Token objects and decodes every
  identifier as an operand descriptor (Sub_005214D8: register classes gr/mm/xmm/st/dr with optional index, 'm'
  memory, 'c_' constant, named registers eax..bh, 'f'/'i' type prefix, _8/_16/_32/_64/_80 sizes).
  Bodies from the game disassembly (the native quirks are kept: the xmm<n> form reads the index from the 'm',
  and the _128 test compares one character with three different digits, so it never matches). }

interface

uses
  SysUtils, dsCommon, GameUnit181, X64_Argument;

type
  PX64ArgumentInfo = ^TX64ArgumentInfo;

{$A-}
  TX64_Token = class(TDSToken)
  public
    FPad1D: array[0..2] of Byte;                 { 1D alignment of the native layout }
    FInfo: TX64ArgumentInfo;                     { 20 operand descriptor: +20 kind, +21 type, +22 size,
                                                   +24 register class, +25 register set }
    FPad26: array[0..1] of Byte;                 { 26 }
    FValue: Integer;                             { 28 }
    procedure Sub_00517300; override;            { 0x521D8C  Clear }
    procedure Sub_0051732C(Source: TDSToken); override; { 0x521DA8  Assign }
    procedure Sub_005214D8;                      { decode the identifier text into FInfo }
    function Sub_00521DC8: Byte;                 { ModR/M form of a string token: '/0'..'/7' = 1..8, '/r' 9, '/+' 10, else 0 }
    function Sub_00521F30: PX64ArgumentInfo;     { @FInfo }
  end;
{$A8}  // Delphi 7 {$A+}; in FPC {$A+} would select the default C alignment

  TX64_Tokenizer = class(TDSTokenizer)
  public
    FPrevX64: TX64_Token;                        { 24 }
    FTokenX64: TX64_Token;                       { 28 }
    FNextX64: TX64_Token;                        { 2C }
    procedure Sub_00517E00; override;            { 0x521F34  create the token objects }
    procedure Sub_00517458; override;            { 0x521F78  scan; identifiers are decoded }
  end;

implementation

{ 0x521D8C }
procedure TX64_Token.Sub_00517300;
begin
  Sub_0051B5B0(FInfo);
  FValue := 0;
  inherited Sub_00517300;
end;

{ 0x521DA8 }
procedure TX64_Token.Sub_0051732C(Source: TDSToken);
begin
  FInfo := TX64_Token(Source).FInfo;
  FValue := TX64_Token(Source).FValue;
  inherited Sub_0051732C(Source);
end;

{ 0x5214D8 }
procedure TX64_Token.Sub_005214D8;
var
  Len, I, R: Integer;
  Cont, SizeOpen, TypeOpen: Boolean;
  Ch: Char;

  procedure AddReg(C: Char);
  begin
    R := Sub_0051B28C(Ord(C) - $30);
    if Byte(R) <= 7 then
      FInfo.F5 := FInfo.F5 or (1 shl (R and $7F));
  end;

  { register class with optional index digit at S[I + IdxOfs]; the index value is read from S[I + ValOfs] }
  procedure RegClass(Cls: Byte; IdxOfs, ValOfs: Integer);
  begin
    Cont := False;
    if (Len - I >= IdxOfs) and (FText[I + IdxOfs] in ['0'..'7']) then
    begin
      FInfo.F4 := Cls;
      FInfo.F0 := 1;
      AddReg(FText[I + ValOfs]);
      Inc(I, IdxOfs + 1);
    end
    else
    begin
      FInfo.F4 := Cls;
      FInfo.F0 := 1;
      FInfo.F5 := $FF;
      Inc(I, IdxOfs);
    end;
  end;

  procedure Named(const N: AnsiString; Bit: Byte; W: Integer);
  begin
    if Cont and SameText(FText, N) then
    begin
      FInfo.F5 := FInfo.F5 or Bit;
      Cont := False;
      Inc(I, W);
    end;
  end;

label
  LLoop, LCond, LTail;
begin
  Len := Length(FText);
  I := 1;
  Cont := True;
  SizeOpen := True;
  TypeOpen := True;
  if Len < I then goto LTail;
LLoop:
  if Cont then
  begin
    case UpCase(FText[I]) of
      'S':
        if (Len - I >= 1) and (UpCase(FText[I + 1]) = 'T') then
          RegClass(4, 2, 2);
      'X':
        if (Len - I >= 2) and (UpCase(FText[I + 1]) = 'M') and (UpCase(FText[I + 2]) = 'M') then
          RegClass(3, 3, 2);
      'D':
        if (Len - I >= 1) and (UpCase(FText[I + 1]) = 'R') then
          RegClass(7, 2, 2);
      'M':
        begin
          if (Len - I >= 1) and (UpCase(FText[I + 1]) = 'M') then
            RegClass(2, 2, 2);
          if Cont then
          begin
            FInfo.F0 := 2;
            Inc(I);
            Cont := False;
          end;
        end;
      'G':
        if (Len - I >= 1) and (UpCase(FText[I + 1]) = 'R') then
          RegClass(1, 2, 2);
      'C':
        if (Len - I >= 1) and (FText[I + 1] = '_') then
        begin
          FInfo.F0 := 3;
          Inc(I);
          Cont := False;
        end;
    end;
    if not Cont then goto LCond;
    if Len - I + 1 >= 3 then
    begin
      Named('eax', $01, 3); Named('ecx', $02, 3); Named('edx', $04, 3); Named('ebx', $08, 3);
      Named('esp', $10, 3); Named('ebp', $20, 3); Named('esi', $40, 3); Named('edi', $80, 3);
      if not Cont then FInfo.F2 := 3;
    end;
    if Cont and (Len - I + 1 >= 2) then
    begin
      Named('ax', $01, 2); Named('cx', $02, 2); Named('dx', $04, 2); Named('bx', $08, 2);
      Named('sp', $10, 2); Named('bp', $20, 2); Named('si', $40, 2); Named('di', $80, 2);
      if not Cont then FInfo.F2 := 2;
    end;
    if Cont and (Len - I + 1 >= 2) then
    begin
      Named('al', $01, 2); Named('cl', $02, 2); Named('dl', $04, 2); Named('bl', $08, 2);
      Named('ah', $10, 2); Named('ch', $20, 2); Named('dh', $40, 2); Named('bh', $80, 2);
      if not Cont then FInfo.F2 := 1;
    end;
    if not Cont then
    begin
      SizeOpen := False;
      TypeOpen := False;
      FInfo.F0 := 1;
      FInfo.F4 := 1;
      goto LCond;
    end;
  end;
  if TypeOpen then
  begin
    Ch := FText[I];
    if Ch = 'f' then
    begin
      FInfo.F1 := 2;
      Inc(I);
      TypeOpen := False;
    end
    else if Ch = 'i' then
    begin
      FInfo.F1 := 1;
      Inc(I);
      TypeOpen := False;
    end;
    if not TypeOpen then
    begin
      if Cont then Exit;
      goto LCond;
    end;
  end;
  if not SizeOpen then goto LTail;
  if FText[I] = '_' then
  begin
    if Len - I >= 2 then
    begin
      if (FText[I + 1] = '1') and (FText[I + 2] = '6') then
      begin
        FInfo.F2 := 2; SizeOpen := False; Inc(I, 3);
      end
      else if (FText[I + 1] = '3') and (FText[I + 2] = '2') then
      begin
        FInfo.F2 := 3; SizeOpen := False; Inc(I, 3);
      end
      else if (FText[I + 1] = '6') and (FText[I + 2] = '4') then
      begin
        FInfo.F2 := 4; SizeOpen := False; Inc(I, 3);
      end
      else if (FText[I + 1] = '8') and (FText[I + 2] = '0') then
      begin
        FInfo.F2 := 5; SizeOpen := False; Inc(I, 3);
      end;
    end;
    if SizeOpen and (Len - I >= 1) and (FText[I + 1] = '8') then
    begin
      FInfo.F2 := 1; SizeOpen := False; Inc(I, 2);
    end;
    if SizeOpen and (Len - I >= 3) then
    begin
      Ch := FText[I + 1];
      if (Ch = '1') and (Ch = '2') and (Ch = '8') then
      begin
        FInfo.F2 := 6; SizeOpen := False; Inc(I, 4);
      end;
    end;
  end;
  if SizeOpen then goto LTail;
  TypeOpen := False;
  if Cont then Exit;
LCond:
  if Len >= I then goto LLoop;
LTail:
  if Cont then Exit;
  Dec(I);
  if Len = I then
    FKind := 6;
end;

{ 0x521DC8 }
function TX64_Token.Sub_00521DC8: Byte;
begin
  Result := 0;
  if FKind = 2 then
    if SameText(FText, '/r') then Result := 9
    else if SameText(FText, '/+') then Result := 10
    else if SameText(FText, '/0') then Result := 1
    else if SameText(FText, '/1') then Result := 2
    else if SameText(FText, '/2') then Result := 3
    else if SameText(FText, '/3') then Result := 4
    else if SameText(FText, '/4') then Result := 5
    else if SameText(FText, '/5') then Result := 6
    else if SameText(FText, '/6') then Result := 7
    else if SameText(FText, '/7') then Result := 8;
end;

{ 0x521F30 }
function TX64_Token.Sub_00521F30: PX64ArgumentInfo;
begin
  Result := @FInfo;
end;

{ 0x521F34 }
procedure TX64_Tokenizer.Sub_00517E00;
begin
  FPrevX64 := TX64_Token.Create;
  FTokenX64 := TX64_Token.Create;
  FNextX64 := TX64_Token.Create;
  FPrevToken := FPrevX64;
  FToken := FTokenX64;
  FNextToken := FNextX64;
end;

{ 0x521F78 }
procedure TX64_Tokenizer.Sub_00517458;
begin
  inherited Sub_00517458;
  if FNextX64.FKind = 5 then
    FNextX64.Sub_005214D8;
end;

initialization
  { 0x521FC4: unit init counter only }

finalization
  { 0x521F94: nothing }

end.
