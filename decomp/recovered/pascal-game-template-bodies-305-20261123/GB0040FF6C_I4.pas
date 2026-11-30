{$H+}
unit GB0040FF6C_I4;
interface
uses Windows, SysUtils;
type
  TDateOrder = (doMDY, doDMY, doYMD);
var
  dep_008FF8AD: Char;
  dep_008FF990: array [1..MaxEraCount] of Integer;
  dep_008FF8B0: string;
  dep_008FF8C4: string;
  dep_008FF964: TSysLocale;
  dep_008FF8BC: string;
  dep_008FF8C0: string;
const
  dep_008F2804: Word = 50;
function dep_0040BEF4(const S1, S2: string): Integer;
function dep_00411B90(const Substr, S: string): Integer;
function dep_0040F058: Word;
function dep_0040FE28(const DateFormat: string): TDateOrder;
function dep_0040FEBC(const Name: string): Integer;
procedure dep_0040FCAC(const S: string; var Pos: Integer);
function dep_0040FDF0(const S: string; var Pos: Integer; Ch: Char): Boolean;
function dep_0040FCD0(const S: string; var Pos: Integer;
  var Number: Word; var CharCount: Byte): Boolean;
procedure dep_0040FE74(const S: string; var Pos: Integer);
function dep_0040C138(const S: string): string;
function dep_0040ED28(Year, Month, Day: Word; out Date: TDateTime): Boolean;
function ScanDate(const S: string; var Pos: Integer;
  var Date: TDateTime): Boolean; overload;
implementation
function dep_0040BEF4(const S1, S2: string): Integer;
begin
  Result := 0;
end;
function dep_00411B90(const Substr, S: string): Integer;
begin
  Result := 0;
end;
function dep_0040F058: Word;
begin
  Result := 0;
end;
function dep_0040FE28(const DateFormat: string): TDateOrder;
begin
  Result := doMDY;
end;
function dep_0040FEBC(const Name: string): Integer;
begin
  Result := 0;
end;
procedure dep_0040FCAC(const S: string; var Pos: Integer);
begin
end;
function dep_0040FDF0(const S: string; var Pos: Integer; Ch: Char): Boolean;
begin
  Result := False;
end;
function dep_0040FCD0(const S: string; var Pos: Integer;
  var Number: Word; var CharCount: Byte): Boolean;
begin
  Result := False;
end;
procedure dep_0040FE74(const S: string; var Pos: Integer);
begin
end;
function dep_0040C138(const S: string): string;
begin
end;
function dep_0040ED28(Year, Month, Day: Word; out Date: TDateTime): Boolean;
begin
  Result := False;
end;

function ScanDate(const S: string; var Pos: Integer;
  var Date: TDateTime): Boolean; overload;
var
  DateOrder: TDateOrder;
  N1, N2, N3, Y, M, D: Word;
  L1, L2, L3, YearLen: Byte;
  CenturyBase: Integer;
  EraName : string;
  EraYearOffset: Integer;

  function EraToYear(Year: Integer): Integer;
  begin
{$IFDEF MSWINDOWS}
    if dep_008FF964.PriLangID = LANG_KOREAN then
    begin
      if Year <= 99 then
        Inc(Year, (dep_0040F058 + Abs(EraYearOffset)) div 100 * 100);
      if EraYearOffset > 0 then
        EraYearOffset := -EraYearOffset;
    end
    else
      Dec(EraYearOffset);
{$ENDIF}
    Result := Year + EraYearOffset;
  end;

begin
  Y := 0;
  M := 0;
  D := 0;
  YearLen := 0;
  Result := False;
  DateOrder := dep_0040FE28(dep_008FF8B0);
  EraYearOffset := 0;
  if (dep_008FF8B0 <> '') and (dep_008FF8B0[1] = 'g') then  // skip over prefix text
  begin
    dep_0040FE74(S, Pos);
    EraName := dep_0040C138(Copy(S, 1, Pos-1));
    EraYearOffset := dep_0040FEBC(EraName);
  end
  else
    if dep_00411B90('e', dep_008FF8B0) > 0 then
      EraYearOffset := dep_008FF990[1];
  if not (dep_0040FCD0(S, Pos, N1, L1) and dep_0040FDF0(S, Pos, dep_008FF8AD) and
    dep_0040FCD0(S, Pos, N2, L2)) then Exit;
  if dep_0040FDF0(S, Pos, dep_008FF8AD) then
  begin
    if not dep_0040FCD0(S, Pos, N3, L3) then Exit;
    case DateOrder of
      doMDY: begin Y := N3; YearLen := L3; M := N1; D := N2; end;
      doDMY: begin Y := N3; YearLen := L3; M := N2; D := N1; end;
      doYMD: begin Y := N1; YearLen := L1; M := N2; D := N3; end;
    end;
    if EraYearOffset > 0 then
      Y := EraToYear(Y)
    else
    if (YearLen <= 2) then
    begin
      CenturyBase := dep_0040F058 - dep_008F2804;
      Inc(Y, CenturyBase div 100 * 100);
      if (dep_008F2804 > 0) and (Y < CenturyBase) then
        Inc(Y, 100);
    end;
  end else
  begin
    Y := dep_0040F058;
    if DateOrder = doDMY then
    begin
      D := N1; M := N2;
    end else
    begin
      M := N1; D := N2;
    end;
  end;
  dep_0040FDF0(S, Pos, dep_008FF8AD);
  dep_0040FCAC(S, Pos);
  if dep_008FF964.FarEast and (System.Pos('ddd', dep_008FF8B0) <> 0) then
  begin     // ignore trailing text
    if dep_008FF8C4[1] in ['0'..'9'] then  // stop at time digit
      dep_0040FE74(S, Pos)
    else  // stop at time prefix
      repeat
        while (Pos <= Length(S)) and (S[Pos] <> ' ') do Inc(Pos);
        dep_0040FCAC(S, Pos);
      until (Pos > Length(S)) or
        (dep_0040BEF4(dep_008FF8BC, Copy(S, Pos, Length(dep_008FF8BC))) = 0) or
        (dep_0040BEF4(dep_008FF8C0, Copy(S, Pos, Length(dep_008FF8C0))) = 0);
  end;
  Result := dep_0040ED28(Y, M, D, Date);
end;
end.
