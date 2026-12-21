unit GameUnit296;
{$I oc3.inc}

{ HTTP download helper of the native unit at 0x67E180 (WinINet): reads a URL into a string. Ported from this
  repository's decomp/ recovery and the disassembly of decomp/game-g/cossacks.exe. }

interface

{ URL into a string; ConnectTimeout/ReceiveTimeout/SendTimeout are the WinINet options 2/6/5; MaxSize = 0 means no
  limit. Result is '' on failure. }
function Sub_0067E180(const URL: AnsiString; ConnectTimeout, ReceiveTimeout, SendTimeout, MaxSize: Integer): AnsiString;

implementation

uses
  D7StrFloat,
  Windows, SysUtils, Classes, WinInet;

function Sub_0067E180(const URL: AnsiString; ConnectTimeout, ReceiveTimeout, SendTimeout, MaxSize: Integer): AnsiString;
var
  hSession, hUrl: HINTERNET;
  BytesRead, Index: DWORD;
  T1, T2, T3: Integer;
  Stream: TStringStream;
  Agent: AnsiString;
  Failed: Boolean;
  Buf: array[0..1025] of AnsiChar;
  Size: Integer;
begin
  Result := '';
  Failed := False;
  Size := 0;
  hSession := nil;
  hUrl := nil;
  Agent := 'WinHTTPGet';
  Stream := nil;
  try
    Stream := TStringStream.Create('');
    T1 := ConnectTimeout;
    T2 := SendTimeout;
    T3 := ReceiveTimeout;
    InternetSetOptionA(nil, 2, @T1, 4);
    InternetSetOptionA(nil, 5, @T2, 4);
    InternetSetOptionA(nil, 6, @T3, 4);
    hSession := InternetOpenA(PAnsiChar(Agent), 0, nil, nil, 0);
    hUrl := InternetOpenUrlA(hSession, PAnsiChar(URL), nil, 0, $80000000, 0);
    if hUrl = nil then
    begin
      Failed := True;
      Exit;
    end;
    BytesRead := 1023;
    Index := 0;
    if HttpQueryInfoA(hUrl, 5, @Buf, BytesRead, Index) then
      Size := D7StrToIntDef(AnsiString(PAnsiChar(@Buf)), 0);
    if (Size < 1) or ((MaxSize <> 0) and (MaxSize < Size)) then
    begin
      Failed := True;
      Exit;
    end;
    InternetSetOptionA(hSession, 2, @T1, 4);
    InternetSetOptionA(hSession, 5, @T2, 4);
    InternetSetOptionA(hSession, 6, @T3, 4);
    while BytesRead > 0 do
    begin
      if not InternetReadFile(hUrl, @Buf, 1023, BytesRead) then
      begin
        Failed := True;
        Break;
      end;
      Stream.WriteBuffer(Buf, BytesRead);
    end;
  finally
    if hSession <> nil then InternetCloseHandle(hSession);
    if hUrl <> nil then InternetCloseHandle(hUrl);
    if not Failed then Result := Stream.DataString;
    Stream.Free;
  end;
end;

end.
