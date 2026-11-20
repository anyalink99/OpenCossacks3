library RTLAnsiCopiesProbe;

uses
  SysUtils in '..\pascal-fast-rtl-123\SysUtils.pas';

function AnsiLastChar(const S: string): PChar;
var
  LastByte: Integer;
  Saved: record P: PChar end;
begin
  LastByte := Length(S);
  if LastByte <> 0 then
  begin
    while ByteType(S, LastByte) = mbTrailByte do Dec(LastByte);
    Saved.P := @S[LastByte];
  end
  else
    Saved.P := nil;
  Result := Saved.P;
end;

function LastDelimiter(const Delimiters, S: string): Integer;
var
  DelimiterBytes: record P: PChar end;
begin
  Result := Length(S);
  DelimiterBytes.P := PChar(Delimiters);
  while Result > 0 do
  begin
    if (S[Result] <> #0) and (StrScan(DelimiterBytes.P, S[Result]) <> nil) then
      if ByteType(S, Result) = mbTrailByte then
        Dec(Result)
      else
        Exit;
    Dec(Result);
  end;
end;

function StrNew(const Str: PChar): PChar;
var
  Size: Cardinal;
  Saved: record P: PChar end;
begin
  if Str = nil then
    Saved.P := nil
  else
  begin
    Size := StrLen(Str) + 1;
    Saved.P := StrMove(StrAlloc(Size), Str, Size);
  end;
  Result := Saved.P;
end;

exports AnsiLastChar, LastDelimiter, StrNew;

begin
end.
