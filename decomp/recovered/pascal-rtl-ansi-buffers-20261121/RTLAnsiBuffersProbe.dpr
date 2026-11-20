library RTLAnsiBuffersProbe;

uses
  SysUtils in '..\pascal-fast-rtl-123\SysUtils.pas';

function KeepWideTrim(const S: WideString): WideString;
begin
  Result := SysUtils.Trim(S);
end;

function StrBufSize(const Str: PChar): Cardinal;
var
  Buffer: record P: PChar end;
begin
  Buffer.P := Str;
  Dec(Buffer.P, SizeOf(Cardinal));
  Result := Cardinal(Pointer(Buffer.P)^) - SizeOf(Cardinal);
end;

function StrScan(const Str: PChar; Chr: Char): PChar;
var
  Cursor: record P: PChar end;
begin
  with Cursor do
  begin
    P := Str;
    while P^ <> Chr do
    begin
      if P^ = #0 then
      begin
        P := nil;
        Break;
      end;
      Inc(P);
    end;
    Result := P;
  end;
end;

function UpperCase(const S: string): string;
var
  Ch: Char;
  L: Integer;
  SourceCursor, DestCursor: record P: PChar end;
begin
  L := Length(S);
  SetLength(Result, L);
  SourceCursor.P := Pointer(S);
  DestCursor.P := Pointer(Result);
  while L <> 0 do
  begin
    Ch := SourceCursor.P^;
    if (Ch >= 'a') and (Ch <= 'z') then Dec(Ch, 32);
    DestCursor.P^ := Ch;
    Inc(SourceCursor.P);
    Inc(DestCursor.P);
    Dec(L);
  end;
end;

exports KeepWideTrim, StrBufSize, StrScan, UpperCase;

begin
end.
