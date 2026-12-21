unit OSWUtils;
{$I oc3.inc}

{ Ported from this repository's decomp/ recovery and the game binary (0x89A218..0x89B7B4).
  Every body was checked against the disassembly. Exported as Sub_<VA8>; names of the routines in the
  game's Linux build are given as aliases. }

interface

uses Classes, SysUtils, OSWVectorTypes;

type
  TSqrt255Array = array[0..255] of Byte;
  PSqrt255Array = ^TSqrt255Array;

const
  { 0x8FB308 }
  cCRLF: array[0..1] of AnsiChar = (#13, #10);

function Sub_0089A218(Value: Integer): Integer;                             { RoundUpToPowerOf2 }
function Sub_0089A22C(Stream: TStream): AnsiString;                          { ReadCRLFString }
procedure Sub_0089A38C(Stream: TStream; const S: AnsiString);                { WriteCRLFString }
function Sub_0089A3C0(const Text: AnsiString; var Value: Extended): Boolean; { TryStrToFloat (game parser) }
function Sub_0089A5D4(const Text: AnsiString; Default: Extended): Extended;  { StrToFloatDef }
function Sub_0089A60C(Value: Extended): AnsiString;                          { FloatToStrDot }
function Sub_0089A6B8: PSqrt255Array;                                        { GetSqrt255Array }
procedure Sub_0089A704(const FileName, Data: AnsiString);                    { SaveStringToFile }
function Sub_0089A764(const FileName: AnsiString): AnsiString;               { LoadStringFromFile }
procedure Sub_0089A7EC(const S: WideString; var AMin, AMax: Integer);        { GetWideCharacterRange }
function Sub_0089A850(C: AnsiChar): Boolean;                                 { IsHexChar }
function Sub_0089A868(const S: AnsiString): AnsiString;                      { HexTrim }
function Sub_0089A8E8(const S: AnsiString): Boolean;                         { IsHexString }
function Sub_0089A980(const S: AnsiString): Integer;                         { HexByteCount }
function Sub_0089AA14(const Color: TVector): AnsiString;                     { ColorToHex (4 components) }
function Sub_0089AB14(const S: AnsiString; const Default: TAffineVector): TAffineVector; { HexToColor3 }
function Sub_0089ACB0(const S: AnsiString; const Default: TVector): TVector; { HexToColor4 }
function Sub_0089AF7C(P: PAnsiChar): PAnsiChar;                              { CharNext }
function Sub_0089AF80(const S: AnsiString; Delimiter: AnsiChar): Boolean;    { IsDelimiterCharExists }
function Sub_0089AFC0(const S: AnsiString; Delimiter, Quote: AnsiChar): Integer; { GetDelimiterStringCount }
function Sub_0089B0B8(const S: AnsiString; Delimiter, Quote: AnsiChar; Index: Integer): AnsiString; { GetDelimiterStringByIndex }
function Sub_0089B208(const S: AnsiString; var Base, Extra: AnsiString): Integer; { DoParseKeyIndices }
function Sub_0089B514: Boolean;                                              { GetAppParamExist }
function Sub_0089B520(const Name: AnsiString; Start: Integer): Integer;     { GetAppParamCom }
function Sub_0089B5E4(Index, Offset: Integer): AnsiString;                   { GetAppParamVal }
function Sub_0089B5FC(const Name, Default: AnsiString): AnsiString;          { GetAppParamDef (string) }
function Sub_0089B680(const Name: AnsiString; Default: Boolean): Boolean;    { GetAppParamDef (boolean) }
function Sub_0089B700(const Name: AnsiString; Default: Integer): Integer;   { GetAppParamDef (integer) }

function RoundUpToPowerOf2(Value: Integer): Integer;
function ReadCRLFString(Stream: TStream): AnsiString;
procedure WriteCRLFString(Stream: TStream; const S: AnsiString);
function StrToFloatDef(const Text: AnsiString; Default: Extended): Extended; overload;
function FloatToStrDot(Value: Extended): AnsiString;
function GetAppParamExist: Boolean;
function GetAppParamCom(const Name: AnsiString; Start: Integer): Integer;
function GetAppParamVal(Index, Offset: Integer): AnsiString;
function GetAppParamDef(const Name, Default: AnsiString): AnsiString; overload;
function GetAppParamDef(const Name: AnsiString; Default: Boolean): Boolean; overload;
function GetAppParamDef(const Name: AnsiString; Default: Integer): Integer; overload;

var
  vSqrt255Array: TSqrt255Array;                     { 0x905328 }

implementation

uses
  D7StrFloat, OSWGeometry, OSWApplicationFileIO, D7FloatStr, D7StrUtils;

{ 0x89A218 }
function Sub_0089A218(Value: Integer): Integer;
begin
  Result := 1;
  while Value > Result do
    Result := Result + Result;
end;

{ 0x89A22C }
function Sub_0089A22C(Stream: TStream): AnsiString;
var
  StartPos, EndPos: Int64;
  C, LastC: AnsiChar;
begin
  StartPos := Stream.Position;
  C := #0;
  Stream.Read(C, 1);
  repeat
    LastC := C;
    if Stream.Read(C, 1) = 0 then
    begin
      EndPos := Stream.Position;
      SetLength(Result, Integer(EndPos - StartPos));
      Stream.Seek(StartPos, soBeginning);
      Stream.Read(PAnsiChar(Pointer(Result))^, Length(Result));
      Stream.Seek(EndPos, soBeginning);
      Exit;
    end;
  until (C = #13) or (C = #10);
  EndPos := Stream.Position;
  SetLength(Result, Integer(EndPos - StartPos - 1));
  Stream.Seek(StartPos, soBeginning);
  Stream.Read(PAnsiChar(Pointer(Result))^, Length(Result));
  Stream.Seek(EndPos, soBeginning);
  Stream.Read(LastC, 1);
  if not (((C = #10) and (LastC = #13)) or ((C = #13) and (LastC = #10))) then
    Stream.Seek(Int64(-1), soCurrent);
end;

{ 0x89A38C }
procedure Sub_0089A38C(Stream: TStream; const S: AnsiString);
begin
  Stream.Write(PAnsiChar(S)^, Length(S));
  Stream.Write(cCRLF, 2);
end;

{ Ln(10) * K followed by the Delphi 7 System.@EXP sequence (0x403414), as 0x89A56C..0x89A58D computes it }
function Pow10Factor(K: Integer): Extended;
{$IFDEF CPUI386}
var
  KK, Ten: Integer;
begin
  KK := K;
  Ten := 10;
  asm
    fild    dword ptr [Ten]
    fldln2
    fxch    st(1)
    fyl2x
    fild    dword ptr [KK]
    fmulp   st(1), st
    fldl2e
    fmulp   st(1), st
    fld     st(0)
    frndint
    fsub    st(1), st
    fxch    st(1)
    f2xm1
    fld1
    faddp   st(1), st
    fscale
    fstp    st(1)
    fstp    tbyte ptr [Result]
  end;
end;
{$ELSE}
begin
  Result := Exp(Ln(10.0) * K);   // PORT: win64 has no x87 path; not bit-identical
end;
{$ENDIF}

{ 0x89A3C0 }
function Sub_0089A3C0(const Text: AnsiString; var Value: Extended): Boolean;
var
  Number: Extended;
  N, Point, Exponent, I, J: Integer;
  C: AnsiChar;
begin
  Result := False;
  if Pointer(Text) = nil then Exit;
  Number := 0;
  N := Length(Text);
  while (N > 0) and (Text[N] = ' ') do Dec(N);
  Point := N + 1;
  Exponent := 0;
  I := 1;
  while I <= N do
  begin
    C := Text[I];
    case Ord(C) of
      $20:
        if Number <> 0 then Exit;
      $30..$39:
        Number := Number * 10 + Ord(C) - 48;
      $2E, $2C:
        if N < Point then
          Point := I + 1
        else
          Exit;
      $2B, $2D:
        if I > 1 then Exit;
      $45, $65:
        begin
          if N < I + 1 then Exit;
          for J := I + 1 to N do
          begin
            C := Text[J];
            case C of
              '+', '-':
                if J <> I + 1 then Exit;
              '0'..'9':
                Exponent := Exponent * 10 + Ord(C) - 48;
            else
              Exit;
            end;
          end;
          if Text[I + 1] <> '-' then
            Exponent := -Exponent;
          Dec(Exponent);
          N := I;
          if N < Point then
            Point := N;
          Break;
        end;
    else
      Exit;
    end;
    Inc(I);
  end;
  Point := N - Point + Exponent + 1;
  if Text[1] = '-' then
    Number := -Number;
  if Point <> 0 then
    Number := Number * Pow10Factor(-Point);
  Value := Number;
  Result := True;
end;

{ 0x89A5D4 }
function Sub_0089A5D4(const Text: AnsiString; Default: Extended): Extended;
var
  V: Extended;
begin
  if not Sub_0089A3C0(Text, V) then
    V := Default;
  Result := V;
end;

{ 0x89A60C }
function Sub_0089A60C(Value: Extended): AnsiString;
var
  S: AnsiString;
  P: Byte;
begin
  S := D7FloatToStr(Value);
  P := Byte(Pos(',', S));
  if P <> 0 then
  begin
    Delete(S, P, 1);
    Insert('.', S, P);
  end;
  Result := S;
end;

{ 0x89A6B8 }
function Sub_0089A6B8: PSqrt255Array;
var
  I: Integer;
  F: Single;
begin
  if vSqrt255Array[255] <> 255 then
    for I := 0 to 255 do
    begin
      F := Sqrt(I / 255) * 255;
      vSqrt255Array[I] := Byte(Sub_004A698C(F));
    end;
  Result := @vSqrt255Array;
end;

{ 0x89A704 }
procedure Sub_0089A704(const FileName, Data: AnsiString);
var
  Stream: TStream;
begin
  Stream := Sub_004C32FC(FileName, $FFFF, False);
  try
    Stream.Write(PAnsiChar(Data)^, Length(Data));
  finally
    Stream.Free;
  end;
end;

{ 0x89A764 }
function Sub_0089A764(const FileName: AnsiString): AnsiString;
var
  Stream: TStream;
begin
  if Sub_004C3618(FileName) then
  begin
    Stream := Sub_004C32FC(FileName, $40, False);
    try
      SetLength(Result, Integer(Stream.Size));
      Stream.Read(PAnsiChar(Pointer(Result))^, Integer(Stream.Size));
    finally
      Stream.Free;
    end;
  end
  else
    Result := '';
end;

{ 0x89A7EC }
procedure Sub_0089A7EC(const S: WideString; var AMin, AMax: Integer);
var
  I, C: Integer;
begin
  if Length(S) > 0 then
  begin
    AMin := MaxInt;
    AMax := -MaxInt;
    for I := 1 to Length(S) do
    begin
      C := Ord(S[I]);
      if C < AMin then AMin := C;
      if C > AMax then AMax := C;
    end;
  end
  else
  begin
    AMin := 0;
    AMax := 0;
  end;
end;

{ 0x89A850 }
function Sub_0089A850(C: AnsiChar): Boolean;
begin
  Result := C in ['0'..'9', 'A'..'F', 'a'..'f'];
end;

{ 0x89A868 }
function Sub_0089A868(const S: AnsiString): AnsiString;
begin
  Result := Trim(S);
  if (Length(Result) > 0) and ((Result[1] = '#') or (Result[1] = '$')) then
    Result := Copy(Result, 2, Length(Result) - 1);
end;

{ 0x89A8E8 }
function Sub_0089A8E8(const S: AnsiString): Boolean;
var
  T: AnsiString;
  I: Integer;
begin
  T := Sub_0089A868(S);
  Result := Length(T) > 0;
  for I := 1 to Length(T) do
    if not Sub_0089A850(T[I]) then
    begin
      Result := False;
      Break;
    end;
end;

{ 0x89A980 }
function Sub_0089A980(const S: AnsiString): Integer;
var
  T: AnsiString;
  I: Integer;
begin
  Result := 0;
  T := Sub_0089A868(S);
  for I := 1 to Length(T) do
    if Sub_0089A850(T[I]) then
      Inc(Result)
    else
    begin
      Result := 0;
      Break;
    end;
  Result := Result div 2;
end;

function Round255(V: Single): Integer;
var
  F: Single;
begin
  F := V * 255;
  Result := Sub_004A698C(F);
end;

{ 0x89AA14 }
function Sub_0089AA14(const Color: TVector): AnsiString;
var
  C: TVector;
begin
  C := Color;
  Result := IntToHex(Round255(C[0]), 2) + IntToHex(Round255(C[1]), 2) + IntToHex(Round255(C[2]), 2) +
    IntToHex(Round255(C[3]), 2);
end;

function HexComponent(const T: AnsiString; Index: Integer): Single;
begin
  Result := D7StrToInt('$' + Copy(T, Index, 2)) / 255;
end;

{ 0x89AB14 }
function Sub_0089AB14(const S: AnsiString; const Default: TAffineVector): TAffineVector;
var
  D: TAffineVector;
  T: AnsiString;
  R, G, B: Single;
begin
  D := Default;
  T := Sub_0089A868(S);
  if Sub_0089A980(T) > 2 then
  begin
    R := HexComponent(T, 1);
    G := HexComponent(T, 3);
    B := HexComponent(T, 5);
    Result := Sub_004A2144(R, G, B);
  end
  else
    Result := D;
end;

{ 0x89ACB0 }
function Sub_0089ACB0(const S: AnsiString; const Default: TVector): TVector;
var
  D: TVector;
  T: AnsiString;
  R, G, B, A: Single;
begin
  D := Default;
  T := Sub_0089A868(S);
  if Sub_0089A980(T) > 3 then
  begin
    R := HexComponent(T, 1);
    G := HexComponent(T, 3);
    B := HexComponent(T, 5);
    A := HexComponent(T, 7);
    Result := Sub_004A21E8(R, G, B, A);
  end
  else if Sub_0089A980(T) > 2 then
  begin
    R := HexComponent(T, 1);
    G := HexComponent(T, 3);
    B := HexComponent(T, 5);
    Result := Sub_004A21E8(R, G, B, D[3]);
  end
  else
    Result := D;
end;

{ 0x89AF7C }
function Sub_0089AF7C(P: PAnsiChar): PAnsiChar;
begin
  Result := P + 1;
end;

{ 0x89AF80 }
function Sub_0089AF80(const S: AnsiString; Delimiter: AnsiChar): Boolean;
var
  P: PAnsiChar;
begin
  P := PAnsiChar(S);
  while P^ in [#1..#32] do P := Sub_0089AF7C(P);
  while P^ <> #0 do
  begin
    if P^ = Delimiter then
    begin
      Result := True;
      Exit;
    end;
    P := Sub_0089AF7C(P);
  end;
  Result := False;
end;

{ 0x89AFC0 }
function Sub_0089AFC0(const S: AnsiString; Delimiter, Quote: AnsiChar): Integer;
var
  P, Start: PAnsiChar;
  Token: AnsiString;
begin
  Result := 0;
  P := PAnsiChar(S);
  while P^ in [#1..#32] do P := Sub_0089AF7C(P);
  while P^ <> #0 do
  begin
    if P^ = Quote then
      Token := D7AnsiExtractQuotedStr(P, Quote)
    else
    begin
      Start := P;
      while (P^ > #32) and (P^ <> Delimiter) do P := Sub_0089AF7C(P);
      SetString(Token, Start, P - Start);
    end;
    Inc(Result);
    while P^ in [#1..#32] do P := Sub_0089AF7C(P);
    if P^ = Delimiter then
    begin
      Start := P;
      if Sub_0089AF7C(Start)^ = #0 then
        Inc(Result);
      repeat
        P := Sub_0089AF7C(P);
      until not (P^ in [#1..#32]);
    end;
  end;
end;

{ 0x89B0B8 }
function Sub_0089B0B8(const S: AnsiString; Delimiter, Quote: AnsiChar; Index: Integer): AnsiString;
var
  P, Start: PAnsiChar;
  Token: AnsiString;
  I: Integer;
begin
  I := 0;
  Result := '';
  P := PAnsiChar(S);
  while P^ in [#1..#32] do P := Sub_0089AF7C(P);
  while P^ <> #0 do
  begin
    if P^ = Quote then
      Token := D7AnsiExtractQuotedStr(P, Quote)
    else
    begin
      Start := P;
      while (P^ > #32) and (P^ <> Delimiter) do P := Sub_0089AF7C(P);
      SetString(Token, Start, P - Start);
    end;
    if I = Index then
    begin
      Result := Token;
      Exit;
    end;
    Inc(I);
    while P^ in [#1..#32] do P := Sub_0089AF7C(P);
    if P^ = Delimiter then
    begin
      Start := P;
      if Sub_0089AF7C(Start)^ = #0 then
      begin
        if I = Index then
        begin
          Result := '';
          Exit;
        end;
        Inc(I);
      end;
      repeat
        P := Sub_0089AF7C(P);
      until not (P^ in [#1..#32]);
    end;
  end;
end;

{ 0x89B208 }
function Sub_0089B208(const S: AnsiString; var Base, Extra: AnsiString): Integer;
var
  Part, Token: AnsiString;
  Indices: array of Integer;
  I, J, N, M, At: Integer;
begin
  if Sub_0089AF80(S, '[') and (Sub_0089AFC0(S, '[', '"') - 1 > 0) then
  begin
    Base := Sub_0089B0B8(S, '[', '"', 0);
    N := Sub_0089AFC0(S, '[', '"');
    SetLength(Indices, N - 1);
    At := 0;
    for I := 1 to N - 1 do
    begin
      Part := Sub_0089B0B8(S, '[', '"', I);
      Part := StringReplace(Part, ']', '', [rfReplaceAll]);
      Part := Trim(Part);
      if Sub_0089AF80(Part, ',') then
      begin
        M := Sub_0089AFC0(Part, ',', '"');
        if M > 1 then
          SetLength(Indices, Length(Indices) + M - 1);
        for J := 0 to M - 1 do
        begin
          Token := Sub_0089B0B8(Part, ',', '"', J);
          Token := Trim(Token);
          Indices[At] := D7StrToIntDef(Token, 0);
          Inc(At);
        end;
      end
      else
      begin
        Indices[At] := D7StrToIntDef(Part, 0);
        Inc(At);
      end;
    end;
  end
  else
  begin
    Base := S;
    SetLength(Indices, 1);
    Indices[0] := 0;
  end;
  if Length(Indices) - 1 > 0 then
  begin
    Extra := '';
    for I := 1 to Length(Indices) - 1 do
      if Extra = '' then
        Extra := IntToStr(Indices[I])
      else
        Extra := Extra + ',' + IntToStr(Indices[I]);
    Extra := Base + '[' + Extra + ']';
  end
  else
    Extra := Base;
  Result := Indices[0];
  Indices := nil;
end;

{ 0x89B514 }
function Sub_0089B514: Boolean;
begin
  Result := ParamCount > 0;
end;

{ 0x89B520 }
function Sub_0089B520(const Name: AnsiString; Start: Integer): Integer;
var
  I: Integer;
  P: AnsiString;
begin
  if ParamCount > Start - 1 then
  begin
    Result := -1;
    for I := Start to ParamCount do
    begin
      P := ParamStr(I);
      if (PAnsiChar(P)^ = '-') or (PAnsiChar(P)^ = '+') then
      begin
        Delete(P, 1, 1);
        if SameText(P, Name) then
        begin
          Result := I;
          Exit;
        end;
      end;
    end;
  end
  else
    Result := -1;
end;

{ 0x89B5E4 }
function Sub_0089B5E4(Index, Offset: Integer): AnsiString;
begin
  Result := ParamStr(Index + Offset);
end;

{ 0x89B5FC }
function Sub_0089B5FC(const Name, Default: AnsiString): AnsiString;
var
  N: Integer;
begin
  N := Sub_0089B520(Name, 1);
  if N > 0 then
    Result := Sub_0089B5E4(N, 1)
  else
    Result := Default;
end;

{ 0x89B680 }
function Sub_0089B680(const Name: AnsiString; Default: Boolean): Boolean;
var
  N: Integer;
begin
  N := Sub_0089B520(Name, 1);
  if N > 0 then
    Default := StrToBoolDef(Sub_0089B5E4(N, 1), Default);
  Result := Default;
end;

{ 0x89B700 }
function Sub_0089B700(const Name: AnsiString; Default: Integer): Integer;
var
  N: Integer;
begin
  N := Sub_0089B520(Name, 1);
  if N > 0 then
    Result := D7StrToIntDef(Sub_0089B5E4(N, 1), Default)
  else
    Result := Default;
end;

{ aliases }

function RoundUpToPowerOf2(Value: Integer): Integer;
begin
  Result := Sub_0089A218(Value);
end;

function ReadCRLFString(Stream: TStream): AnsiString;
begin
  Result := Sub_0089A22C(Stream);
end;

procedure WriteCRLFString(Stream: TStream; const S: AnsiString);
begin
  Sub_0089A38C(Stream, S);
end;

function StrToFloatDef(const Text: AnsiString; Default: Extended): Extended;
begin
  Result := Sub_0089A5D4(Text, Default);
end;

function FloatToStrDot(Value: Extended): AnsiString;
begin
  Result := Sub_0089A60C(Value);
end;

function GetAppParamExist: Boolean;
begin
  Result := Sub_0089B514;
end;

function GetAppParamCom(const Name: AnsiString; Start: Integer): Integer;
begin
  Result := Sub_0089B520(Name, Start);
end;

function GetAppParamVal(Index, Offset: Integer): AnsiString;
begin
  Result := Sub_0089B5E4(Index, Offset);
end;

function GetAppParamDef(const Name, Default: AnsiString): AnsiString;
begin
  Result := Sub_0089B5FC(Name, Default);
end;

function GetAppParamDef(const Name: AnsiString; Default: Boolean): Boolean;
begin
  Result := Sub_0089B680(Name, Default);
end;

function GetAppParamDef(const Name: AnsiString; Default: Integer): Integer;
begin
  Result := Sub_0089B700(Name, Default);
end;

end.
