{$H+}
unit GB0040F438_V1;
interface
uses Windows, SysUtils;
var
  dep_008FF8AD: Char;
  dep_008FF8B0: string;
  dep_008FF8B4: string;
  dep_008FF8B8: Char;
  dep_008FF8BC: string;
  dep_008FF8C0: string;
  dep_008FF8C4: string;
  dep_008FF8C8: string;
  dep_008FF8CC: array[1..12] of string;
  dep_008FF8FC: array[1..12] of string;
  dep_008FF92C: array[1..7] of string;
  dep_008FF948: array[1..7] of string;
  dep_008F2838: set of Char = [];
  dep_008FF964: TSysLocale;
function dep_004119F4(const Str: PChar): Integer;
function dep_00411A14(const Str: PChar): PChar;
function dep_0040EF98(const DateTime: TDateTime): Word;
function dep_0040D828(const Str1, Str2: PChar; MaxLen: Cardinal): Integer;
function dep_00411994(const S: string; MaxLen: Integer): Integer;
function dep_0041181C(const S: string; MaxLen: Integer): Integer;
function dep_00411930(const S: string; Index: Integer): Integer;
procedure dep_0040EF78(const DateTime: TDateTime; var Year, Month, Day: Word);
procedure dep_0040EC90(const DateTime: TDateTime; var Hour, Min, Sec, MSec: Word);
function dep_0040D9E8(var Buffer; BufLen: Cardinal; const Format;
  FmtLen: Cardinal; const Args: array of const): Cardinal;
procedure DateTimeToString(var Result: string; const Format: string;
  DateTime: TDateTime);
implementation
function dep_004119F4(const Str: PChar): Integer;
begin
  Result := 0;
end;
function dep_00411A14(const Str: PChar): PChar;
begin
  Result := nil;
end;
function dep_0040EF98(const DateTime: TDateTime): Word;
begin
  Result := 0;
end;
function dep_0040D828(const Str1, Str2: PChar; MaxLen: Cardinal): Integer;
begin
  Result := 0;
end;
function dep_00411994(const S: string; MaxLen: Integer): Integer;
begin
  Result := 0;
end;
function dep_0041181C(const S: string; MaxLen: Integer): Integer;
begin
  Result := 0;
end;
function dep_00411930(const S: string; Index: Integer): Integer;
begin
  Result := 0;
end;
procedure dep_0040EF78(const DateTime: TDateTime; var Year, Month, Day: Word);
begin
end;
procedure dep_0040EC90(const DateTime: TDateTime; var Hour, Min, Sec, MSec: Word);
begin
end;
function dep_0040D9E8(var Buffer; BufLen: Cardinal; const Format;
  FmtLen: Cardinal; const Args: array of const): Cardinal;
begin
  Result := 0;
end;

procedure DateTimeToString(var Result: string; const Format: string;
  DateTime: TDateTime);
var
  BufPos, AppendLevel: Integer;
  Buffer: array[0..255] of Char;

  procedure AppendChars(P: PChar; Count: Integer);
  var
    N: Integer;
  begin
    N := SizeOf(Buffer) - BufPos;
    if N > Count then N := Count;
    if N <> 0 then Move(P[0], Buffer[BufPos], N);
    Inc(BufPos, N);
  end;

  procedure AppendString(const S: string);
  begin
    AppendChars(Pointer(S), Length(S));
  end;

  procedure AppendNumber(Number, Digits: Integer);
  const
    Format: array[0..3] of Char = '%.*d';
  var
    NumBuf: array[0..15] of Char;
  begin
    AppendChars(NumBuf, dep_0040D9E8(NumBuf, SizeOf(NumBuf), Format,
      SizeOf(Format), [Digits, Number]));
  end;

  procedure AppendFormat(Format: PChar);
  var
    Starter, Token, LastToken: Char;
    DateDecoded, TimeDecoded, Use12HourClock,
    BetweenQuotes: Boolean;
    P: PChar;
    Count: Integer;
    Year, Month, Day, Hour, Min, Sec, MSec, H: Word;

    procedure GetCount;
    var
      P: PChar;
    begin
      P := Format;
      while Format^ = Starter do Inc(Format);
      Count := Format - P + 1;
    end;

    procedure GetDate;
    begin
      if not DateDecoded then
      begin
        dep_0040EF78(DateTime, Year, Month, Day);
        DateDecoded := True;
      end;
    end;

    procedure GetTime;
    begin
      if not TimeDecoded then
      begin
        dep_0040EC90(DateTime, Hour, Min, Sec, MSec);
        TimeDecoded := True;
      end;
    end;

{$IFDEF MSWINDOWS}
    function ConvertEraString(const Count: Integer) : string;
    var
      FormatStr: string;
      SystemTime: TSystemTime;
      Buffer: array[Byte] of Char;
      P: PChar;
    begin
      Result := '';
      with SystemTime do
      begin
        wYear  := Year;
        wMonth := Month;
        wDay   := Day;
      end;

      FormatStr := 'gg';
      if GetDateFormat(GetThreadLocale, DATE_USE_ALT_CALENDAR, @SystemTime,
        PChar(FormatStr), Buffer, SizeOf(Buffer)) <> 0 then
      begin
        Result := Buffer;
        if Count = 1 then
        begin
          case dep_008FF964.PriLangID of
            LANG_JAPANESE:
              Result := Copy(Result, 1, dep_00411994(Result, 1));
            LANG_CHINESE:
              if (dep_008FF964.SubLangID = SUBLANG_CHINESE_TRADITIONAL)
                and (dep_0041181C(Result, Length(Result)) = 4) then
              begin
                P := Buffer + dep_00411930(Result, 3) - 1;
                SetString(Result, P, dep_00411994(P, 2));
              end;
          end;
        end;
      end;
    end;

    function ConvertYearString(const Count: Integer): string;
    var
      FormatStr: string;
      SystemTime: TSystemTime;
      Buffer: array[Byte] of Char;
    begin
      Result := '';
      with SystemTime do
      begin
        wYear  := Year;
        wMonth := Month;
        wDay   := Day;
      end;

      if Count <= 2 then
        FormatStr := 'yy' // avoid Win95 bug.
      else
        FormatStr := 'yyyy';

      if GetDateFormat(GetThreadLocale, DATE_USE_ALT_CALENDAR, @SystemTime,
        PChar(FormatStr), Buffer, SizeOf(Buffer)) <> 0 then
      begin
        Result := Buffer;
        if (Count = 1) and (Result[1] = '0') then
          Result := Copy(Result, 2, Length(Result)-1);
      end;
    end;
{$ENDIF}

{$IFDEF LINUX}
    function FindEra(Date: Integer): Byte;
    var
      I : Byte;
    begin
      Result := 0;
      for I := 1 to EraCount do
      begin
        if (EraRanges[I].StartDate <= Date) and
          (EraRanges[I].EndDate >= Date) then
        begin
          Result := I;
          Exit;
        end;
      end;
    end;

    function ConvertEraString(const Count: Integer) : String;
    var
      I : Byte;
    begin
      Result := '';
      I := FindEra(Trunc(DateTime));
      if I > 0 then
        Result := EraNames[I];
    end;

    function ConvertYearString(const Count: Integer) : String;
    var
      I : Byte;
      S : string;
    begin
      I := FindEra(Trunc(DateTime));
      if I > 0 then
        S := IntToStr(Year - EraYearOffsets[I])
      else
        S := IntToStr(Year);
      while Length(S) < Count do
        S := '0' + S;
      if Length(S) > Count then
        S := Copy(S, Length(S) - (Count - 1), Count);
      Result := S;
    end;
{$ENDIF}

  begin
    if (Format <> nil) and (AppendLevel < 2) then
    begin
      Inc(AppendLevel);
      LastToken := ' ';
      DateDecoded := False;
      TimeDecoded := False;
      Use12HourClock := False;
      while Format^ <> #0 do
      begin
        Starter := Format^;
        if Starter in dep_008F2838 then
        begin
          AppendChars(Format, dep_004119F4(Format));
          Format := dep_00411A14(Format);
          LastToken := ' ';
          Continue;
        end;
        Format := dep_00411A14(Format);
        Token := Starter;
        if Token in ['a'..'z'] then Dec(Token, 32);
        if Token in ['A'..'Z'] then
        begin
          if (Token = 'M') and (LastToken = 'H') then Token := 'N';
          LastToken := Token;
        end;
        case Token of
          'Y':
            begin
              GetCount;
              GetDate;
              if Count <= 2 then
                AppendNumber(Year mod 100, 2) else
                AppendNumber(Year, 4);
            end;
          'G':
            begin
              GetCount;
              GetDate;
              AppendString(ConvertEraString(Count));
            end;
          'E':
            begin
              GetCount;
              GetDate;
              AppendString(ConvertYearString(Count));
            end;
          'M':
            begin
              GetCount;
              GetDate;
              case Count of
                1, 2: AppendNumber(Month, Count);
                3: AppendString(dep_008FF8CC[Month]);
              else
                AppendString(dep_008FF8FC[Month]);
              end;
            end;
          'D':
            begin
              GetCount;
              case Count of
                1, 2:
                  begin
                    GetDate;
                    AppendNumber(Day, Count);
                  end;
                3: AppendString(dep_008FF92C[dep_0040EF98(DateTime)]);
                4: AppendString(dep_008FF948[dep_0040EF98(DateTime)]);
                5: AppendFormat(Pointer(dep_008FF8B0));
              else
                AppendFormat(Pointer(dep_008FF8B4));
              end;
            end;
          'H':
            begin
              GetCount;
              GetTime;
              BetweenQuotes := False;
              P := Format;
              while P^ <> #0 do
              begin
                if P^ in dep_008F2838 then
                begin
                  P := dep_00411A14(P);
                  Continue;
                end;
                case P^ of
                  'A', 'a':
                    if not BetweenQuotes then
                    begin
                      if ( (dep_0040D828(P, 'AM/PM', 5) = 0)
                        or (dep_0040D828(P, 'A/P',   3) = 0)
                        or (dep_0040D828(P, 'AMPM',  4) = 0) ) then
                        Use12HourClock := True;
                      Break;
                    end;
                  'H', 'h':
                    Break;
                  '''', '"': BetweenQuotes := not BetweenQuotes;
                end;
                Inc(P);
              end;
              H := Hour;
              if Use12HourClock then
                if H = 0 then H := 12 else if H > 12 then Dec(H, 12);
              if Count > 2 then Count := 2;
              AppendNumber(H, Count);
            end;
          'N':
            begin
              GetCount;
              GetTime;
              if Count > 2 then Count := 2;
              AppendNumber(Min, Count);
            end;
          'S':
            begin
              GetCount;
              GetTime;
              if Count > 2 then Count := 2;
              AppendNumber(Sec, Count);
            end;
          'T':
            begin
              GetCount;
              if Count = 1 then
                AppendFormat(Pointer(dep_008FF8C4)) else
                AppendFormat(Pointer(dep_008FF8C8));
            end;
          'Z':
            begin
              GetCount;
              GetTime;
              if Count > 3 then Count := 3;
              AppendNumber(MSec, Count);
            end;
          'A':
            begin
              GetTime;
              P := Format - 1;
              if dep_0040D828(P, 'AM/PM', 5) = 0 then
              begin
                if Hour >= 12 then Inc(P, 3);
                AppendChars(P, 2);
                Inc(Format, 4);
                Use12HourClock := TRUE;
              end else
              if dep_0040D828(P, 'A/P', 3) = 0 then
              begin
                if Hour >= 12 then Inc(P, 2);
                AppendChars(P, 1);
                Inc(Format, 2);
                Use12HourClock := TRUE;
              end else
              if dep_0040D828(P, 'AMPM', 4) = 0 then
              begin
                if Hour < 12 then
                  AppendString(dep_008FF8BC) else
                  AppendString(dep_008FF8C0);
                Inc(Format, 3);
                Use12HourClock := TRUE;
              end else
              if dep_0040D828(P, 'AAAA', 4) = 0 then
              begin
                GetDate;
                AppendString(dep_008FF948[dep_0040EF98(DateTime)]);
                Inc(Format, 3);
              end else
              if dep_0040D828(P, 'AAA', 3) = 0 then
              begin
                GetDate;
                AppendString(dep_008FF92C[dep_0040EF98(DateTime)]);
                Inc(Format, 2);
              end else
              AppendChars(@Starter, 1);
            end;
          'C':
            begin
              GetCount;
              AppendFormat(Pointer(dep_008FF8B0));
              GetTime;
              if (Hour <> 0) or (Min <> 0) or (Sec <> 0) then
              begin
                AppendChars(' ', 1);
                AppendFormat(Pointer(dep_008FF8C8));
              end;
            end;
          '/':
            if dep_008FF8AD <> #0 then
              AppendChars(@dep_008FF8AD, 1);
          ':':
            if dep_008FF8B8 <> #0 then
              AppendChars(@dep_008FF8B8, 1);
          '''', '"':
            begin
              P := Format;
              while (Format^ <> #0) and (Format^ <> Starter) do
              begin
                if Format^ in dep_008F2838 then
                  Format := dep_00411A14(Format)
                else
                  Inc(Format);
              end;
              AppendChars(P, Format - P);
              if Format^ <> #0 then Inc(Format);
            end;
        else
          AppendChars(@Starter, 1);
        end;
      end;
      Dec(AppendLevel);
    end;
  end;

begin
  BufPos := 0;
  AppendLevel := 0;
  if Format <> '' then AppendFormat(Pointer(Format)) else AppendFormat('C');
  SetString(Result, Buffer, BufPos);
end;

end.
