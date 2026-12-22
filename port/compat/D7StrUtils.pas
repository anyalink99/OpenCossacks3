unit D7StrUtils;
{ Delphi 7 SysUtils string routines whose results differ from FPC's, as the original exe has them:
    SysUtils.AnsiExtractQuotedStr  0x40C38C  an unterminated quoted string loses its last character (the length
                                             is taken as if the closing quote were there), one character gives ''
    SysUtils.AnsiUpperCase         0x40BE54  CharUpperBuffA of the system's ANSI code page; FPC's goes through the
    SysUtils.AnsiLowerCase         0x40BE88  widestring manager, which the LCL makes UTF-8 (no change of a byte
    SysUtils.AnsiCompareText       0x40BEF4  above $7F that is not valid UTF-8)
    SysUtils.AnsiSameText          0x40BF2C  CompareStringA(LOCALE_USER_DEFAULT, NORM_IGNORECASE, ...) - 2 = 0
    SysUtils.SameText              0x40BE30  the same answer as FPC's, but strings of different length are not read
  Single-byte locale (SysLocale.FarEast False, as the game's): AnsiStrScan 0x411DE0 is StrScan there. }

{$mode delphi}

interface

function D7AnsiExtractQuotedStr(var Src: PAnsiChar; Quote: AnsiChar): AnsiString;
function D7AnsiUpperCase(const S: AnsiString): AnsiString;
function D7AnsiLowerCase(const S: AnsiString): AnsiString;
function D7AnsiCompareText(const S1, S2: AnsiString): Integer;
function D7AnsiSameText(const S1, S2: AnsiString): Boolean;
function D7SameText(const S1, S2: AnsiString): Boolean;

implementation

{$IFDEF MSWINDOWS}
uses
  Windows;
{$ELSE}
uses
  SysUtils;
{$ENDIF}

{ 0x40BE54 }
function D7AnsiUpperCase(const S: AnsiString): AnsiString;
var
  Len: Integer;
begin
  Len := Length(S);
  SetString(Result, PAnsiChar(S), Len);
{$IFDEF MSWINDOWS}
  if Len > 0 then
    CharUpperBuffA(PAnsiChar(Pointer(Result)), Len);
{$ELSE}
  Result := UpperCase(Result);
{$ENDIF}
end;

{ 0x40BE88 }
function D7AnsiLowerCase(const S: AnsiString): AnsiString;
var
  Len: Integer;
begin
  Len := Length(S);
  SetString(Result, PAnsiChar(S), Len);
{$IFDEF MSWINDOWS}
  if Len > 0 then
    CharLowerBuffA(PAnsiChar(Pointer(Result)), Len);
{$ELSE}
  Result := LowerCase(Result);
{$ENDIF}
end;

{ 0x40BEF4 }
function D7AnsiCompareText(const S1, S2: AnsiString): Integer;
begin
{$IFDEF MSWINDOWS}
  Result := CompareStringA(LOCALE_USER_DEFAULT, NORM_IGNORECASE, PAnsiChar(S1), Length(S1), PAnsiChar(S2),
    Length(S2)) - 2;
{$ELSE}
  Result := CompareText(S1, S2);
{$ENDIF}
end;

{ 0x40BF2C }
function D7AnsiSameText(const S1, S2: AnsiString): Boolean;
begin
  Result := D7AnsiCompareText(S1, S2) = 0;
end;

{ 0x411DE0 (no lead bytes): the first Chr in Str, nil when there is none }
function ScanChar(Str: PAnsiChar; Chr: AnsiChar): PAnsiChar;
begin
  Result := Str;
  while Result^ <> Chr do
  begin
    if Result^ = #0 then
      Exit(nil);
    Inc(Result);
  end;
end;

function StrEndOf(Str: PAnsiChar): PAnsiChar;
begin
  Result := Str;
  while Result^ <> #0 do
    Inc(Result);
end;

{ 0x40C38C. With an unterminated string holding doubled quotes the original copies past the length it set (a
  write into the empty-string constant when that length is 0: an access violation in the game); here the copies
  stop at the end of the result. }
function D7AnsiExtractQuotedStr(var Src: PAnsiChar; Quote: AnsiChar): AnsiString;
var
  P, Dest, DestEnd: PAnsiChar;
  DropCount, N: Integer;

  procedure Put(From: PAnsiChar; Count: Integer);
  begin
    if Count > DestEnd - Dest then
      Count := DestEnd - Dest;
    if Count > 0 then
    begin
      Move(From^, Dest^, Count);
      Inc(Dest, Count);
    end;
  end;

begin
  Result := '';
  if (Src = nil) or (Src^ <> Quote) then
    Exit;
  Inc(Src);
  DropCount := 1;
  P := Src;
  Src := ScanChar(Src, Quote);
  while Src <> nil do
  begin
    Inc(Src);
    if Src^ <> Quote then
      Break;
    Inc(Src);
    Inc(DropCount);
    Src := ScanChar(Src, Quote);
  end;
  if Src = nil then
    Src := StrEndOf(P);
  if Src - P <= 1 then
    Exit;
  if DropCount = 1 then
    SetString(Result, P, Src - P - 1)
  else
  begin
    N := Src - P - DropCount;
    if N < 0 then
      N := 0;
    SetLength(Result, N);
    Dest := PAnsiChar(Pointer(Result));
    DestEnd := Dest + N;
    Src := ScanChar(P, Quote);
    while Src <> nil do
    begin
      Inc(Src);
      if Src^ <> Quote then
        Break;
      Put(P, Src - P);
      Inc(Src);
      P := Src;
      Src := ScanChar(Src, Quote);
    end;
    if Src = nil then
      Src := StrEndOf(P);
    Put(P, Src - P - 1);
  end;
end;

{ 0x40BE30: the lengths first, then the letters, a-z as A-Z (0x40BDDC). FPC's SameText compares the letters of any two
  strings; the script compiler and the patterns look names up in long lists with it. }
function D7SameText(const S1, S2: AnsiString): Boolean;
var
  P, Q: PAnsiChar;
  N: Integer;
  A, B: Byte;
begin
  P := Pointer(S1);
  Q := Pointer(S2);
  Result := P = Q;
  if Result or (P = nil) or (Q = nil) then
    Exit;
  N := Length(S1);
  if N <> Length(S2) then
    Exit;
  while N > 0 do
  begin
    A := Byte(P^);
    B := Byte(Q^);
    if A <> B then
    begin
      if A in [97..122] then
        Dec(A, 32);
      if B in [97..122] then
        Dec(B, 32);
      if A <> B then
        Exit;
    end;
    Inc(P);
    Inc(Q);
    Dec(N);
  end;
  Result := True;
end;

end.
