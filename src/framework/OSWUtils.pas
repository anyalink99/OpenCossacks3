unit OSWUtils;

interface

uses Classes, SysUtils, OSWGeometry, OSWVectorLists;

type
  TSqrt255Array = array[0..255] of Byte; // @size $100
  PSqrt255Array = ^TSqrt255Array;

procedure WordToIntegerArray(Source: PWordArray; Dest: PIntegerVector; Count: Cardinal); // @unbound

function RoundUpToPowerOf2(Value: Integer): Integer; // @addr $89A218

function RoundDownToPowerOf2(Value: Integer): Integer; // @unbound
function IsPowerOf2(Value: Integer): Boolean; // @unbound
function TryStrToFloat(const Text: AnsiString; var Value: Extended): Boolean; // @addr $89A3C0

function StrToFloatDef(const Text: AnsiString; Default: Extended): Extended; // @addr $89A5D4

function FloatToStrDot(Value: Extended): AnsiString; // @addr $89A60C

function ParseInteger(var Cursor: PChar): Integer; // @unbound
function ParseFloat(var Cursor: PChar): Extended; // @unbound
function GetSqrt255Array: PSqrt255Array; // @addr $89A6B8

procedure SaveStringToFile(const FileName, Data: AnsiString); // @addr $89A704

function LoadStringFromFile(const FileName: AnsiString): AnsiString; // @addr $89A764

procedure SaveWideStringToFile(const FileName, Data: WideString); // @unbound
function LoadWideStringFromFile(const FileName: AnsiString): WideString; // @unbound
function SizeOfFile(const FileName: AnsiString): Integer; // @unbound

procedure WriteCRLFString(Stream: TStream; const Line: AnsiString); // @addr $89A38C

function ReadCRLFWideString(Stream: TStream): WideString; // @unbound
procedure WriteUnicodeHeader(Stream: TStream); // @unbound
procedure WriteCRLFWideString(Stream: TStream; const Line: WideString); // @unbound
function ReadCRLFString(Stream: TStream): AnsiString; // @addr $89A22C

function GetAppParamExist: Boolean; // @addr $89B514

function GetAppParamCom(Name: AnsiString; First: Integer): Integer; // @addr $89B520

function GetAppParamVal(Index, Offset: Integer): AnsiString; // @addr $89B5E4

function GetAppParamDef(Name, Default: AnsiString): AnsiString; overload; // @addr $89B5FC @identity GetAppParamDefString

function GetAppParamDef(Name: AnsiString; Default: Boolean): Boolean; overload; // @addr $89B680 @identity GetAppParamDefBoolean
function GetAppParamDef(Name: AnsiString; Default: Integer): Integer; overload; // @addr $89B700 @identity GetAppParamDefInteger

function GetAppParamDef(Name: AnsiString; Default: Single): Single; overload; // @unbound

function HexChar(C: Char): Byte; // @unbound
function IsHexChar(C: Char): Boolean; // @addr $89A850

function HexTrim(Text: AnsiString): AnsiString; // @addr $89A868

function HexByteCount(Text: AnsiString): Integer; // @addr $89A980

function HexToColor4(Text: AnsiString; Default: TVector): TVector; // @addr $89ACB0 @ida "void __usercall $name(char *Text@<eax>, const TVector *Default@<edx>, TVector *Result@<ecx>);"

function IsHexString(Text: AnsiString): Boolean; // @addr $89A8E8

function ColorToHex(Color: TAffineVector): AnsiString; overload; // @unbound @identity ColorToHexRGB
function ColorToHex(Color: TVector): AnsiString; overload; // @addr $89AA14 @ida "void __usercall $name(const TVector *Color@<eax>, char **Result@<edx>);"

function HexToColor3(Text: AnsiString; Default: TAffineVector): TAffineVector; // @addr $89AB14 @ida "void __usercall $name(char *Text@<eax>, const TAffineVector *Default@<edx>, TAffineVector *Result@<ecx>);"

function CharNext(Cursor: PChar): PChar; // @addr $89AF7C
function IsDelimiterCharExists(const Text: AnsiString; Target: Char): Boolean; // @addr $89AF80
function GetDelimiterStringCount(const Text: AnsiString; Separator, Quote: Char): Integer; // @addr $89AFC0
function GetDelimiterStringByIndex(const Text: AnsiString; Separator, Quote: Char; Index: Integer): AnsiString; // @addr $89B0B8

procedure GetWideCharacterRange(const Text: WideString; var MinCode, MaxCode: Integer); // @addr $89A7EC

function DoParseKeyIndices(const Key: AnsiString; var Name, Tail: AnsiString): Integer; // @addr $89B208

implementation

uses OSWApplicationFileIO;

var
  SqrtTable: TSqrt255Array; // @addr $905328

procedure WordToIntegerArray(Source: PWordArray; Dest: PIntegerVector; Count: Cardinal); {$IFNDEF CPUX86_64}assembler;{$ENDIF}
{$IFDEF CPUX86_64}
var
  I: Integer;
begin
  for I := 0 to Integer(Count) - 1 do
    Dest^[I] := Source^[I];
end;
{$ELSE}
asm
  JECXZ @@Done
  PUSH ESI
  PUSH EDI
  MOV ESI, EAX
  MOV EDI, EDX
  XOR EAX, EAX
@@Copy:
  LODSW
  STOSD
  DEC ECX
  JNZ @@Copy
  POP EDI
  POP ESI
@@Done:
end;
{$ENDIF}

{ @routine $89A218 RoundUpToPowerOf2 }
function RoundUpToPowerOf2(Value: Integer): Integer;
begin
  Result := 1;
  while Result < Value do Result := Result shl 1;
end;
{ @end $89A218 }

function RoundDownToPowerOf2(Value: Integer): Integer;
var
  Exponent: Extended;
begin
  Exponent := Log2(Value);
  if Exponent > System.Trunc(Exponent) then
    Result := OSWGeometry.Trunc(OSWGeometry.Power(2, OSWGeometry.Trunc(Exponent)))
  else Result := Value;
end;

function IsPowerOf2(Value: Integer): Boolean;
begin
  Result := Trunc(Log2(Value)) = Log2(Value);
end;

{ @routine $89A22C ReadCRLFString }
function ReadCRLFString(Stream: TStream): AnsiString;
var
  StartPos, EndPos: Int64;
  C, Next: Char;
begin
  StartPos := Stream.Position;
  C := #0;
  Stream.Read(C, 1);
  repeat
    Next := C;
    if Stream.Read(C, 1) = 0 then
    begin
      EndPos := Stream.Position;
      SetLength(Result, EndPos - StartPos);
      Stream.Seek(StartPos, soBeginning);
      Stream.Read(Result[1], Length(Result));
      Stream.Seek(EndPos, soBeginning);
      Exit;
    end;
  until (C = #13) or (C = #10);
  EndPos := Stream.Position;
  SetLength(Result, EndPos - StartPos - 1);
  Stream.Seek(StartPos, soBeginning);
  Stream.Read(Result[1], Length(Result));
  Stream.Seek(EndPos, soBeginning);
  Stream.Read(Next, 1);
  if not (((C = #10) and (Next = #13)) or ((C = #13) and (Next = #10))) then
    Stream.Seek(Int64(-1), soCurrent);
end;
{ @end $89A22C }

{ @routine $89A38C WriteCRLFString }
procedure WriteCRLFString(Stream: TStream; const Line: AnsiString);
const
  LineEnding: Integer = $0A0D; // @addr $8FB308
begin
  Stream.Write(Line[1], Length(Line));
  Stream.Write(LineEnding, 2);
end;
{ @end $89A38C }

function ReadCRLFWideString(Stream: TStream): WideString;
const
  Header: WideChar = #$FEFF;
var
  StartPos, EndPos: Int64;
  C, Next: WideChar;
begin
  StartPos := Stream.Position;
  C := #0;
  Stream.Read(C, SizeOf(C));
  if Header = C then
  begin
    StartPos := Stream.Position;
    Stream.Read(C, SizeOf(C));
  end;
  repeat
    Next := C;
    if Stream.Read(C, SizeOf(C)) = 0 then
    begin
      EndPos := Stream.Position;
      SetLength(Result, (EndPos - StartPos) div SizeOf(WideChar));
      Stream.Seek(StartPos, soBeginning);
      Stream.Read(Result[1], Length(Result) * SizeOf(WideChar));
      Stream.Seek(EndPos, soBeginning);
      Exit;
    end;
  until (C = #13) or (C = #10);
  EndPos := Stream.Position;
  SetLength(Result, (EndPos - StartPos - SizeOf(WideChar)) div SizeOf(WideChar));
  Stream.Seek(StartPos, soBeginning);
  Stream.Read(Result[1], Length(Result) * SizeOf(WideChar));
  Stream.Seek(EndPos, soBeginning);
  Stream.Read(Next, SizeOf(Next));
  if not (((C = #10) and (Next = #13)) or ((C = #13) and (Next = #10))) then
    Stream.Seek(Int64(-SizeOf(WideChar)), soCurrent);
end;

procedure WriteUnicodeHeader(Stream: TStream);
const
  Header: WideChar = #$FEFF;
begin
  Stream.Write(Header, SizeOf(Header));
end;

procedure WriteCRLFWideString(Stream: TStream; const Line: WideString);
const
  LineEnding: array[0..1] of WideChar = (#13, #10);
begin
  Stream.Write(Line[1], Length(Line) * SizeOf(WideChar));
  Stream.Write(LineEnding, SizeOf(LineEnding));
end;

{ @routine $89A3C0 TryStrToFloat }
function TryStrToFloat(const Text: AnsiString; var Value: Extended): Boolean;
var
  C: Char;
  Number: Extended;
  I, J, Divider, Last, Exponent: Integer;
begin
  if Text = '' then
  begin
    Result := False;
    Exit;
  end
  else Number := 0;
  Last := Length(Text);
  while (Last > 0) and (Text[Last] = ' ') do Dec(Last);
  Divider := Last + 1;
  Exponent := 0;
  for I := 1 to Last do
  begin
    C := Text[I];
    case C of
      ' ':
        if Number <> 0 then
        begin
          Result := False;
          Exit;
        end;
      '0'..'9': Number := Number * 10 + Integer(C) - Integer('0');
      ',', '.':
        if Divider > Last then Divider := I + 1
        else
        begin
          Result := False;
          Exit;
        end;
      '-', '+':
        if I > 1 then
        begin
          Result := False;
          Exit;
        end;
      'e', 'E':
        begin
          if I + 1 > Last then
          begin
            Result := False;
            Exit;
          end;
          for J := I + 1 to Last do
          begin
            C := Text[J];
            case C of
              '-', '+':
                if J <> I + 1 then
                begin
                  Result := False;
                  Exit;
                end;
              '0'..'9': Exponent := Exponent * 10 + Integer(C) - Integer('0');
            else
              Result := False;
              Exit;
            end;
          end;
          if Text[I + 1] <> '-' then Exponent := -Exponent;
          Exponent := Exponent - 1;
          Last := I;
          if Divider > Last then Divider := Last;
          Break;
        end;
    else
      Result := False;
      Exit;
    end;
  end;
  Divider := Last - Divider + Exponent + 1;
  if Text[1] = '-' then Number := -Number;
  if Divider <> 0 then Number := Number * Exp(-Divider * Ln(10));
  Value := Number;
  Result := True;
end;
{ @end $89A3C0 }

{ @routine $89A5D4 StrToFloatDef }
function StrToFloatDef(const Text: AnsiString; Default: Extended): Extended;
begin
  if not TryStrToFloat(Text, Result) then Result := Default;
end;
{ @end $89A5D4 }

{ @routine $89A60C FloatToStrDot }
function FloatToStrDot(Value: Extended): AnsiString;
var
  Text: AnsiString;
  Index: Byte;
begin
  Text := FloatToStr(Value);
  Index := Pos(',', Text);
  if Index <> 0 then
  begin
    Delete(Text, Index, 1);
    Insert('.', Text, Index);
  end;
  Result := Text;
end;
{ @end $89A60C }

function ParseInteger(var Cursor: PChar): Integer;
var
  Negative: Boolean;
  C: Char;
begin
  Result := 0;
  if Cursor = nil then Exit;
  Negative := False;
  while not (Cursor^ in [#0, '0'..'9', '+', '-']) do Inc(Cursor);
  C := Cursor^;
  if C = '+' then Inc(Cursor)
  else if C = '-' then
  begin
    Negative := True;
    Inc(Cursor);
  end;
  while True do
  begin
    C := Cursor^;
    if not (C in ['0'..'9']) then Break;
    Result := Result * 10 + Ord(C) - Ord('0');
    Inc(Cursor);
  end;
  if Negative then Result := -Result;
end;

function ParseFloat(var Cursor: PChar): Extended;
var
  Decimals, ExponentSign, Exponent: Integer;
  C: Char;
  Negative: Boolean;
begin
  Result := 0;
  if Cursor = nil then Exit;
  while not (Cursor^ in [#0, '0'..'9', '+', '-']) do Inc(Cursor);
  C := Cursor^;
  if C = '+' then
  begin
    Negative := False;
    Inc(Cursor);
  end
  else if C = '-' then
  begin
    Negative := True;
    Inc(Cursor);
  end
  else Negative := False;
  while Cursor^ in ['0'..'9'] do
  begin
    Result := Result * 10 + (Ord(Cursor^) - Ord('0'));
    Inc(Cursor);
  end;
  Decimals := 0;
  if Cursor^ = '.' then
  begin
    Inc(Cursor);
    while Cursor^ in ['0'..'9'] do
    begin
      Result := Result * 10 + (Ord(Cursor^) - Ord('0'));
      Inc(Cursor);
      Dec(Decimals);
    end;
  end;
  if Cursor^ in ['e', 'E'] then
  begin
    Inc(Cursor);
    C := Cursor^;
    if C = '-' then
    begin
      ExponentSign := -1;
      Inc(Cursor);
    end
    else if C = '+' then
    begin
      ExponentSign := 1;
      Inc(Cursor);
    end
    else ExponentSign := 1;
    Exponent := 0;
    while Cursor^ in ['0'..'9'] do
    begin
      Exponent := Exponent * 10 + (Ord(Cursor^) - Ord('0'));
      Inc(Cursor);
    end;
    Decimals := Decimals + ExponentSign * Exponent;
  end;
  if Decimals <> 0 then Result := Result * Exp(Decimals * Ln(10));
  if Negative then Result := -Result;
end;

{ @routine $89A6B8 GetSqrt255Array }
function GetSqrt255Array: PSqrt255Array;
var
  I: Integer;
begin
  if SqrtTable[255] <> 255 then
    for I := 0 to 255 do
      SqrtTable[I] := Trunc(255 * Sqrt(I / 255));
  Result := @SqrtTable;
end;
{ @end $89A6B8 }

{ @routine $89A704 SaveStringToFile }
procedure SaveStringToFile(const FileName, Data: AnsiString);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(FileName, fmCreate, False);
  try
    Stream.Write(Data[1], Length(Data));
  finally
    Stream.Free;
  end;
end;
{ @end $89A704 }

{ @routine $89A764 LoadStringFromFile }
function LoadStringFromFile(const FileName: AnsiString): AnsiString;
var
  Stream: TStream;
begin
  if FileStreamExists(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyNone, False);
    try
      SetLength(Result, Stream.Size);
      Stream.Read(Result[1], Stream.Size);
    finally
      Stream.Free;
    end;
  end
  else Result := '';
end;
{ @end $89A764 }

procedure SaveWideStringToFile(const FileName, Data: WideString);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(FileName, fmCreate, False);
  try
    WriteUnicodeHeader(Stream);
    Stream.Write(Data[1], Length(Data) * SizeOf(WideChar));
  finally
    Stream.Free;
  end;
end;

function LoadWideStringFromFile(const FileName: AnsiString): WideString;
const
  Header: WideChar = #$FEFF;
var
  Stream: TStream;
  C: WideChar;
begin
  if FileStreamExists(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyNone, False);
    try
      Stream.Read(C, SizeOf(C));
      if Header <> C then Stream.Seek(Int64(0), soBeginning);
      SetLength(Result, (Stream.Size - Stream.Position) div SizeOf(WideChar));
      Stream.Read(Result[1], Length(Result) * SizeOf(WideChar));
    finally
      Stream.Free;
    end;
  end
  else Result := '';
end;

{ @routine $89A7EC GetWideCharacterRange }
procedure GetWideCharacterRange(const Text: WideString; var MinCode, MaxCode: Integer);
var
  I: Integer;
begin
  if Length(Text) > 0 then
  begin
    MinCode := MaxInt;
    MaxCode := -MaxInt;
    for I := 1 to Length(Text) do
    begin
      if Ord(Text[I]) < MinCode then MinCode := Ord(Text[I]);
      if Ord(Text[I]) > MaxCode then MaxCode := Ord(Text[I]);
    end;
  end
  else
  begin
    MinCode := 0;
    MaxCode := 0;
  end;
end;
{ @end $89A7EC }

function SizeOfFile(const FileName: AnsiString): Integer;
var
  Stream: TStream;
begin
  if FileStreamExists(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyNone, False);
    try
      Result := Stream.Size;
    finally
      Stream.Free;
    end;
  end
  else Result := 0;
end;

function HexChar(C: Char): Byte;
begin
  case C of
    '0'..'9': Result := Ord(C) - Ord('0');
    'a'..'f': Result := Ord(C) - Ord('a') + 10;
    'A'..'F': Result := Ord(C) - Ord('A') + 10;
  else Result := 0;
  end;
end;

{ @routine $89A850 IsHexChar }
function IsHexChar(C: Char): Boolean;
begin
  case C of
    '0'..'9', 'A'..'F', 'a'..'f': Result := True;
  else
    Result := False;
  end;
end;
{ @end $89A850 }

{ @routine $89A868 HexTrim }
function HexTrim(Text: AnsiString): AnsiString;
begin
  Result := Trim(Text);
  if (Length(Result) > 0) and ((Result[1] = '#') or (Result[1] = '$')) then
    Result := Copy(Result, 2, Length(Result) - 1);
end;
{ @end $89A868 }

{ @routine $89A8E8 IsHexString }
function IsHexString(Text: AnsiString): Boolean;
var
  Digits: AnsiString;
  I: Integer;
begin
  Digits := HexTrim(Text);
  Result := Length(Digits) > 0;
  for I := 1 to Length(Digits) do
    if not IsHexChar(Digits[I]) then
    begin
      Result := False;
      Break;
    end;
end;
{ @end $89A8E8 }

{ @routine $89A980 HexByteCount }
function HexByteCount(Text: AnsiString): Integer;
var
  Digits: AnsiString;
  I: Integer;
begin
  Result := 0;
  Digits := HexTrim(Text);
  for I := 1 to Length(Digits) do
    if IsHexChar(Digits[I]) then
      Result := Result + 1
    else
    begin
      Result := 0;
      Break;
    end;
  Result := Result div 2;
end;
{ @end $89A980 }

function ColorToHex(Color: TAffineVector): AnsiString; // @identity ColorToHexRGB
begin
  Result := IntToHex(OSWGeometry.Trunc(Color[0] * 255), 2) +
    IntToHex(OSWGeometry.Trunc(Color[1] * 255), 2) +
    IntToHex(OSWGeometry.Trunc(Color[2] * 255), 2);
end;

{ @routine $89AA14 ColorToHex }
function ColorToHex(Color: TVector): AnsiString;
begin
  Result := IntToHex(OSWGeometry.Trunc(Color[0] * 255), 2) +
    IntToHex(OSWGeometry.Trunc(Color[1] * 255), 2) +
    IntToHex(OSWGeometry.Trunc(Color[2] * 255), 2) +
    IntToHex(OSWGeometry.Trunc(Color[3] * 255), 2);
end;
{ @end $89AA14 }

{ @routine $89AB14 HexToColor3 }
function HexToColor3(Text: AnsiString; Default: TAffineVector): TAffineVector;
var
  Digits: AnsiString;
begin
  Digits := HexTrim(Text);
  if HexByteCount(Digits) > 2 then
    Result := AffineVectorMake(StrToInt('$' + Copy(Digits, 1, 2)) / 255,
      StrToInt('$' + Copy(Digits, 3, 2)) / 255,
      StrToInt('$' + Copy(Digits, 5, 2)) / 255)
  else
    Result := Default;
end;
{ @end $89AB14 }

{ @routine $89ACB0 HexToColor4 }
function HexToColor4(Text: AnsiString; Default: TVector): TVector;
var
  Digits: AnsiString;
begin
  Digits := HexTrim(Text);
  if HexByteCount(Digits) > 3 then
    Result := VectorMake(StrToInt('$' + Copy(Digits, 1, 2)) / 255,
      StrToInt('$' + Copy(Digits, 3, 2)) / 255,
      StrToInt('$' + Copy(Digits, 5, 2)) / 255,
      StrToInt('$' + Copy(Digits, 7, 2)) / 255)
  else if HexByteCount(Digits) > 2 then
    Result := VectorMake(StrToInt('$' + Copy(Digits, 1, 2)) / 255,
      StrToInt('$' + Copy(Digits, 3, 2)) / 255,
      StrToInt('$' + Copy(Digits, 5, 2)) / 255, Default[3])
  else
    Result := Default;
end;
{ @end $89ACB0 }

{ @routine $89AF7C CharNext }
function CharNext(Cursor: PChar): PChar;
begin
  Result := Cursor + 1;
end;
{ @end $89AF7C }

{ @routine $89AF80 IsDelimiterCharExists }
function IsDelimiterCharExists(const Text: AnsiString; Target: Char): Boolean;
var
  Cursor: PChar;
begin
  Cursor := PChar(Text);
  while Cursor^ in [#1..' '] do
    Cursor := CharNext(Cursor);
  while Cursor^ <> #0 do
  begin
    if Cursor^ = Target then
    begin
      Result := True;
      Exit;
    end;
    Cursor := CharNext(Cursor);
  end;
  Result := False;
end;
{ @end $89AF80 }

{ @routine $89AFC0 GetDelimiterStringCount }
function GetDelimiterStringCount(const Text: AnsiString; Separator, Quote: Char): Integer;
var
  Cursor, Start: PChar;
  Item: AnsiString;
begin
  Result := 0;
  Cursor := PChar(Text);
  while Cursor^ in [#1..' '] do Cursor := CharNext(Cursor);
  while Cursor^ <> #0 do
  begin
    if Cursor^ = Quote then
      Item := AnsiExtractQuotedStr(Cursor, Quote)
    else
    begin
      Start := Cursor;
      while (Cursor^ > ' ') and (Cursor^ <> Separator) do
        Cursor := CharNext(Cursor);
      SetString(Item, Start, Cursor - Start);
    end;
    Result := Result + 1;
    while Cursor^ in [#1..' '] do Cursor := CharNext(Cursor);
    if Cursor^ = Separator then
    begin
      Start := Cursor;
      if CharNext(Start)^ = #0 then Result := Result + 1;
      repeat
        Cursor := CharNext(Cursor);
      until not (Cursor^ in [#1..' ']);
    end;
  end;
end;
{ @end $89AFC0 }

{ @routine $89B0B8 GetDelimiterStringByIndex }
function GetDelimiterStringByIndex(const Text: AnsiString; Separator, Quote: Char; Index: Integer): AnsiString;
var
  Cursor, Start: PChar;
  Item: AnsiString;
  ItemIndex: Integer;
begin
  ItemIndex := 0;
  Result := '';
  Cursor := PChar(Text);
  while Cursor^ in [#1..' '] do Cursor := CharNext(Cursor);
  while Cursor^ <> #0 do
  begin
    if Cursor^ = Quote then
      Item := AnsiExtractQuotedStr(Cursor, Quote)
    else
    begin
      Start := Cursor;
      while (Cursor^ > ' ') and (Cursor^ <> Separator) do
        Cursor := CharNext(Cursor);
      SetString(Item, Start, Cursor - Start);
    end;
    if ItemIndex = Index then
    begin
      Result := Item;
      Break;
    end;
    ItemIndex := ItemIndex + 1;
    while Cursor^ in [#1..' '] do Cursor := CharNext(Cursor);
    if Cursor^ = Separator then
    begin
      Start := Cursor;
      if CharNext(Start)^ = #0 then
      begin
        if ItemIndex = Index then
        begin
          Result := '';
          Break;
        end;
        ItemIndex := ItemIndex + 1;
      end;
      repeat
        Cursor := CharNext(Cursor);
      until not (Cursor^ in [#1..' ']);
    end;
  end;
end;
{ @end $89B0B8 }

{ @routine $89B208 DoParseKeyIndices }
function DoParseKeyIndices(const Key: AnsiString; var Name, Tail: AnsiString): Integer;
var
  Segment, IndexText: AnsiString;
  SegmentCount, IndexCount, I, J, NextIndex: Integer;
  Indices: array of Integer;
begin
  if IsDelimiterCharExists(Key, '[') and (GetDelimiterStringCount(Key, '[', '"') > 1) then
  begin
    Name := GetDelimiterStringByIndex(Key, '[', '"', 0);
    SegmentCount := GetDelimiterStringCount(Key, '[', '"');
    SetLength(Indices, SegmentCount - 1);
    NextIndex := 0;
    for I := 1 to SegmentCount - 1 do
    begin
      Segment := GetDelimiterStringByIndex(Key, '[', '"', I);
      Segment := StringReplace(Segment, ']', '', [rfReplaceAll]);
      Segment := Trim(Segment);
      if IsDelimiterCharExists(Segment, ',') then
      begin
        IndexCount := GetDelimiterStringCount(Segment, ',', '"');
        if IndexCount > 1 then
          SetLength(Indices, Length(Indices) + IndexCount - 1);
        for J := 0 to IndexCount - 1 do
        begin
          IndexText := GetDelimiterStringByIndex(Segment, ',', '"', J);
          IndexText := Trim(IndexText);
          Indices[NextIndex] := StrToIntDef(IndexText, 0);
          NextIndex := NextIndex + 1;
        end;
      end
      else
      begin
        Indices[NextIndex] := StrToIntDef(Segment, 0);
        NextIndex := NextIndex + 1;
      end;
    end;
  end
  else
  begin
    Name := Key;
    SetLength(Indices, 1);
    Indices[0] := 0;
  end;
  if Length(Indices) > 1 then
  begin
    Tail := '';
    for I := 1 to Length(Indices) - 1 do
      if Tail = '' then
        Tail := IntToStr(Indices[I])
      else
        Tail := Tail + ',' + IntToStr(Indices[I]);
    Tail := Name + '[' + Tail + ']';
  end
  else
    Tail := Name;
  Result := Indices[0];
  Indices := nil;
end;
{ @end $89B208 }

{ @routine $89B514 GetAppParamExist }
function GetAppParamExist: Boolean;
begin
  Result := ParamCount > 0;
end;
{ @end $89B514 }

{ @routine $89B520 GetAppParamCom }
function GetAppParamCom(Name: AnsiString; First: Integer): Integer;
var
  I: Integer;
  S: AnsiString;
begin
  if ParamCount > First - 1 then
  begin
    Result := -1;
    for I := First to ParamCount do
    begin
      S := ParamStr(I);
      if (S[1] = '-') or (S[1] = '+') then
      begin
        Delete(S, 1, 1);
        if SameText(S, Name) then
        begin
          Result := I;
          Break;
        end;
      end;
    end;
  end
  else
    Result := -1;
end;
{ @end $89B520 }

{ @routine $89B5E4 GetAppParamVal }
function GetAppParamVal(Index, Offset: Integer): AnsiString;
begin
  Result := ParamStr(Index + Offset);
end;
{ @end $89B5E4 }

{ @routine $89B5FC GetAppParamDefString }
function GetAppParamDef(Name, Default: AnsiString): AnsiString; // @identity GetAppParamDefString
var
  I: Integer;
begin
  I := GetAppParamCom(Name, 1);
  if I > 0 then
    Result := GetAppParamVal(I, 1)
  else
    Result := Default;
end;
{ @end $89B5FC }

{ @routine $89B680 GetAppParamDefBoolean }
function GetAppParamDef(Name: AnsiString; Default: Boolean): Boolean; // @identity GetAppParamDefBoolean
var
  I: Integer;
begin
  I := GetAppParamCom(Name, 1);
  if I > 0 then
    Result := StrToBoolDef(GetAppParamVal(I, 1), Default)
  else
    Result := Default;
end;
{ @end $89B680 }

{ @routine $89B700 GetAppParamDefInteger }
function GetAppParamDef(Name: AnsiString; Default: Integer): Integer; // @identity GetAppParamDefInteger
var
  Index: Integer;
begin
  Index := GetAppParamCom(Name, 1);
  if Index > 0 then Result := StrToIntDef(GetAppParamVal(Index, 1), Default)
  else Result := Default;
end;
{ @end $89B700 }

function GetAppParamDef(Name: AnsiString; Default: Single): Single;
var
  Index: Integer;
begin
  Index := GetAppParamCom(Name, 1);
  if Index > 0 then
    Result := StrToFloatDef(GetAppParamVal(Index, 1), Default)
  else
    Result := Default;
end;

// @unit-initialization $89B7B4
// @unit-finalization $89B784
initialization
finalization
end.
