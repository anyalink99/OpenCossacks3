unit XInternet;

interface

function WinHTTPGet(const URL: AnsiString;
  const ConnectTimeout, ReceiveTimeout, SendTimeout, MaxFileSize: Integer): AnsiString; // @addr $67E180

implementation

uses Classes, SysUtils, Windows, WinInet;

{ @routine $67E180 WinHTTPGet }
function WinHTTPGet(const URL: AnsiString;
  const ConnectTimeout, ReceiveTimeout, SendTimeout, MaxFileSize: Integer): AnsiString;
var
  Internet, Request: HINTERNET;
  BytesRead, HeaderIndex: DWORD;
  ConnectOption, SendOption, ReceiveOption: Integer;
  Data: TStringStream;
  Agent: AnsiString;
  Failed: Boolean;
  Buffer: array[0..1024] of AnsiChar;
  ContentLength: Integer;
begin
  Result := '';
  Failed := False;
  ContentLength := 0;
  Internet := nil;
  Request := nil;
  Agent := 'WinHTTPGet';
  try
    Data := TStringStream.Create('');
    ConnectOption := ConnectTimeout;
    SendOption := SendTimeout;
    ReceiveOption := ReceiveTimeout;
    InternetSetOption(nil, INTERNET_OPTION_CONNECT_TIMEOUT, @ConnectOption, SizeOf(ConnectOption));
    InternetSetOption(nil, INTERNET_OPTION_SEND_TIMEOUT, @SendOption, SizeOf(SendOption));
    InternetSetOption(nil, INTERNET_OPTION_RECEIVE_TIMEOUT, @ReceiveOption, SizeOf(ReceiveOption));
    Internet := InternetOpen(PChar(Agent), INTERNET_OPEN_TYPE_PRECONFIG, nil, nil, 0);
    Request := InternetOpenUrl(Internet, PChar(URL), nil, 0, INTERNET_FLAG_RELOAD, 0);
    if Request = nil then
    begin
      Failed := True;
      Exit;
    end;
    BytesRead := 1023;
    HeaderIndex := 0;
    if HttpQueryInfo(Request, HTTP_QUERY_CONTENT_LENGTH, @Buffer, BytesRead, HeaderIndex) then
      ContentLength := StrToIntDef(PChar(@Buffer), 0);
    if (ContentLength < 1) or ((MaxFileSize <> 0) and (ContentLength > MaxFileSize)) then
    begin
      Failed := True;
      Exit;
    end;
    InternetSetOption(Internet, INTERNET_OPTION_CONNECT_TIMEOUT, @ConnectOption, SizeOf(ConnectOption));
    InternetSetOption(Internet, INTERNET_OPTION_SEND_TIMEOUT, @SendOption, SizeOf(SendOption));
    InternetSetOption(Internet, INTERNET_OPTION_RECEIVE_TIMEOUT, @ReceiveOption, SizeOf(ReceiveOption));
    while BytesRead > 0 do
    begin
      if not InternetReadFile(Request, @Buffer, 1023, BytesRead) then
      begin
        Failed := True;
        Break;
      end;
      Data.WriteBuffer(Buffer, BytesRead);
      Dec(ContentLength, BytesRead);
    end;
  finally
    if Internet <> nil then InternetCloseHandle(Internet);
    if Request <> nil then InternetCloseHandle(Request);
    if not Failed then Result := Data.DataString;
    Data.Free;
  end;
end;
{ @end $67E180 }

// @unit-initialization $67E418
// @unit-finalization $67E3E8
initialization
end.
