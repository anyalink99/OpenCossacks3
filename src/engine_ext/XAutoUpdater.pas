unit XAutoUpdater;

{===============================================================================
  OpenCossacks3 Engine Extension: Background GitHub Releases Auto-Updater
  File: src/engine_ext/XAutoUpdater.pas

  Compatibility:
    - Free Pascal Compiler 3.2.2 (x86_64-win64, -Mdelphi, -O3)
    - Borland Delphi 7.1 (DCC32.EXE, i386-win32) via clean no-op stub

  Overview:
    Checks GitHub Releases API asynchronously using dynamically loaded
    winhttp.dll (native Windows TLS 1.2/1.3, zero static imports, zero third-
    party DLLs, completely silent when offline or blocked). When the user
    confirms an update, downloads the release zip with live progress, verifies
    the ZIP signature and minimum size, stages a PowerShell + CMD update
    script in <ExeDir>\_oc3_update_tmp\, and triggers a clean restart.
===============================================================================}

{$IFDEF FPC}
  {$MODE DELPHI}
  {$H+}
{$ELSE}
  {$H+}
{$ENDIF}
{$R-}
{$Q-}

interface

uses
  SysUtils;

type
  TUpdaterState = (
    usIdle,
    usChecking,
    usUpToDate,
    usUpdateAvailable,
    usDownloading,
    usReadyToApply,
    usError
  );

  TUpdaterSnapshot = record
    State: TUpdaterState;
    CurrentVersion: AnsiString;
    LatestVersion: AnsiString;
    ReleaseNotes: AnsiString;
    AssetName: AnsiString;
    AssetUrl: AnsiString;
    ErrorText: AnsiString;
    DownloadPercent: Integer;
    BytesDownloaded: Int64;
    BytesTotal: Int64;
    Dismissed: Boolean;
  end;

procedure UpdaterStartCheck(AutoApplyOnDetect: Boolean = False);
procedure UpdaterStartDownloadAndApply;
function UpdaterGetSnapshot: TUpdaterSnapshot;
procedure UpdaterDismiss;
function UpdaterShouldExitProcess: Boolean;
function UpdaterCompareSemVer(const VerA, VerB: AnsiString): Integer;

implementation

{$IFDEF CPUX86_64}
{$IFNDEF LINUX}
  {$DEFINE UPDATER_WIN64}
{$ENDIF}
{$ENDIF}

{$IFDEF UPDATER_WIN64}
uses
  Windows, XDiagnostics;

const
  cUpdaterCodePageUtf8                   = 65001;
  cUpdaterMinZipBytes                    = 100 * 1024;
  cUpdaterMaxApiBytes                    = 512 * 1024;
  cUpdaterReadChunkBytes                 = 64 * 1024;

  WINHTTP_ACCESS_TYPE_DEFAULT_PROXY      = 0;
  WINHTTP_ACCESS_TYPE_AUTOMATIC_PROXY    = 4;
  WINHTTP_FLAG_SECURE                    = $00800000;
  WINHTTP_OPTION_REDIRECT_POLICY         = 88;
  WINHTTP_OPTION_REDIRECT_POLICY_ALWAYS  = 2;
  WINHTTP_OPTION_SECURE_PROTOCOLS        = 84;
  WINHTTP_FLAG_SECURE_PROTOCOL_TLS1_2    = $00000800;
  WINHTTP_FLAG_SECURE_PROTOCOL_TLS1_3    = $00002000;
  WINHTTP_QUERY_CONTENT_LENGTH           = 5;
  WINHTTP_QUERY_STATUS_CODE              = 19;
  WINHTTP_QUERY_FLAG_NUMBER              = $20000000;
  WINHTTP_ADDREQ_FLAG_ADD                = $20000000;
  WINHTTP_ADDREQ_FLAG_REPLACE            = $80000000;
  INTERNET_DEFAULT_HTTP_PORT             = 80;
  INTERNET_DEFAULT_HTTPS_PORT            = 443;
  CREATE_NO_WINDOW_FLAG                  = $08000000;

type
  HINTERNET = Pointer;
  INTERNET_PORT = Word;

  TWinHttpOpenFn = function(pszAgentW: PWideChar; dwAccessType: DWORD;
    pszProxyW, pszProxyBypassW: PWideChar; dwFlags: DWORD): HINTERNET; stdcall;
  TWinHttpCloseHandleFn = function(hInternet: HINTERNET): BOOL; stdcall;
  TWinHttpSetTimeoutsFn = function(hInternet: HINTERNET;
    nResolveTimeout, nConnectTimeout, nSendTimeout, nReceiveTimeout: Integer): BOOL; stdcall;
  TWinHttpSetOptionFn = function(hInternet: HINTERNET; dwOption: DWORD;
    lpBuffer: Pointer; dwBufferLength: DWORD): BOOL; stdcall;
  TWinHttpConnectFn = function(hSession: HINTERNET; pswzServerName: PWideChar;
    nServerPort: INTERNET_PORT; dwReserved: DWORD): HINTERNET; stdcall;
  TWinHttpOpenRequestFn = function(hConnect: HINTERNET; pwszVerb, pwszObjectName,
    pwszVersion, pwszReferrer: PWideChar; ppwszAcceptTypes: Pointer;
    dwFlags: DWORD): HINTERNET; stdcall;
  TWinHttpAddRequestHeadersFn = function(hRequest: HINTERNET; pwszHeaders: PWideChar;
    dwHeadersLength: DWORD; dwModifiers: DWORD): BOOL; stdcall;
  TWinHttpSendRequestFn = function(hRequest: HINTERNET; pwszHeaders: PWideChar;
    dwHeadersLength: DWORD; lpOptional: Pointer; dwOptionalLength,
    dwTotalLength: DWORD; dwContext: PtrUInt): BOOL; stdcall;
  TWinHttpReceiveResponseFn = function(hRequest: HINTERNET; lpReserved: Pointer): BOOL; stdcall;
  TWinHttpQueryHeadersFn = function(hRequest: HINTERNET; dwInfoLevel: DWORD;
    pwszName: PWideChar; lpBuffer: Pointer; var lpdwBufferLength: DWORD;
    lpdwIndex: PDWORD): BOOL; stdcall;
  TWinHttpQueryDataAvailableFn = function(hRequest: HINTERNET;
    var lpdwNumberOfBytesAvailable: DWORD): BOOL; stdcall;
  TWinHttpReadDataFn = function(hRequest: HINTERNET; lpBuffer: Pointer;
    dwNumberOfBytesToRead: DWORD; var lpdwNumberOfBytesRead: DWORD): BOOL; stdcall;

  TWinHttpApi = record
    Loaded: Boolean;
    LibHandle: HMODULE;
    Open: TWinHttpOpenFn;
    CloseHandle: TWinHttpCloseHandleFn;
    SetTimeouts: TWinHttpSetTimeoutsFn;
    SetOption: TWinHttpSetOptionFn;
    Connect: TWinHttpConnectFn;
    OpenRequest: TWinHttpOpenRequestFn;
    AddRequestHeaders: TWinHttpAddRequestHeadersFn;
    SendRequest: TWinHttpSendRequestFn;
    ReceiveResponse: TWinHttpReceiveResponseFn;
    QueryHeaders: TWinHttpQueryHeadersFn;
    QueryDataAvailable: TWinHttpQueryDataAvailableFn;
    ReadData: TWinHttpReadDataFn;
  end;

  TSemVer = record
    Major: Integer;
    Minor: Integer;
    Patch: Integer;
    HasPreRelease: Boolean;
    Valid: Boolean;
  end;

  TParsedUrl = record
    IsHttps: Boolean;
    Host: AnsiString;
    Port: Word;
    ObjectPath: AnsiString;
    Valid: Boolean;
  end;

var
  GUpdaterLock: TRTLCriticalSection;
  GUpdaterLockReady: Boolean = False;
  GWinHttp: TWinHttpApi;
  GWinHttpChecked: Boolean = False;

  GSnap: TUpdaterSnapshot;
  GCheckInProgress: Boolean = False;
  GDownloadInProgress: Boolean = False;
  GShouldExitProcess: Boolean = False;

procedure EnsureUpdaterLock;
begin
  if not GUpdaterLockReady then
  begin
    InitializeCriticalSection(GUpdaterLock);
    GUpdaterLockReady := True;
    GSnap.State := usIdle;
    GSnap.CurrentVersion := cOpenCossacks3Version;
    GSnap.LatestVersion := '';
    GSnap.ReleaseNotes := '';
    GSnap.AssetName := '';
    GSnap.AssetUrl := '';
    GSnap.ErrorText := '';
    GSnap.DownloadPercent := 0;
    GSnap.BytesDownloaded := 0;
    GSnap.BytesTotal := 0;
    GSnap.Dismissed := False;
  end;
end;

function Utf8ToWide(const S: AnsiString): UnicodeString;
var
  Need: Integer;
begin
  Result := '';
  if S = '' then
    Exit;
  Need := MultiByteToWideChar(cUpdaterCodePageUtf8, 0, PAnsiChar(S), Length(S), nil, 0);
  if Need <= 0 then
    Exit;
  SetLength(Result, Need);
  MultiByteToWideChar(cUpdaterCodePageUtf8, 0, PAnsiChar(S), Length(S),
    PWideChar(Result), Need);
end;

function EnsureWinHttpLoaded: Boolean;
var
  H: HMODULE;
begin
  EnsureUpdaterLock;
  EnterCriticalSection(GUpdaterLock);
  try
    if GWinHttpChecked then
    begin
      Result := GWinHttp.Loaded;
      Exit;
    end;
    GWinHttpChecked := True;
    FillChar(GWinHttp, SizeOf(GWinHttp), 0);

    H := LoadLibraryA('winhttp.dll');
    if H = 0 then
    begin
      Result := False;
      Exit;
    end;

    GWinHttp.LibHandle := H;
    @GWinHttp.Open := GetProcAddress(H, 'WinHttpOpen');
    @GWinHttp.CloseHandle := GetProcAddress(H, 'WinHttpCloseHandle');
    @GWinHttp.SetTimeouts := GetProcAddress(H, 'WinHttpSetTimeouts');
    @GWinHttp.SetOption := GetProcAddress(H, 'WinHttpSetOption');
    @GWinHttp.Connect := GetProcAddress(H, 'WinHttpConnect');
    @GWinHttp.OpenRequest := GetProcAddress(H, 'WinHttpOpenRequest');
    @GWinHttp.AddRequestHeaders := GetProcAddress(H, 'WinHttpAddRequestHeaders');
    @GWinHttp.SendRequest := GetProcAddress(H, 'WinHttpSendRequest');
    @GWinHttp.ReceiveResponse := GetProcAddress(H, 'WinHttpReceiveResponse');
    @GWinHttp.QueryHeaders := GetProcAddress(H, 'WinHttpQueryHeaders');
    @GWinHttp.QueryDataAvailable := GetProcAddress(H, 'WinHttpQueryDataAvailable');
    @GWinHttp.ReadData := GetProcAddress(H, 'WinHttpReadData');

    GWinHttp.Loaded :=
      Assigned(GWinHttp.Open) and
      Assigned(GWinHttp.CloseHandle) and
      Assigned(GWinHttp.SetTimeouts) and
      Assigned(GWinHttp.SetOption) and
      Assigned(GWinHttp.Connect) and
      Assigned(GWinHttp.OpenRequest) and
      Assigned(GWinHttp.AddRequestHeaders) and
      Assigned(GWinHttp.SendRequest) and
      Assigned(GWinHttp.ReceiveResponse) and
      Assigned(GWinHttp.QueryHeaders) and
      Assigned(GWinHttp.QueryDataAvailable) and
      Assigned(GWinHttp.ReadData);

    if not GWinHttp.Loaded then
    begin
      FreeLibrary(H);
      GWinHttp.LibHandle := 0;
    end;
    Result := GWinHttp.Loaded;
  finally
    LeaveCriticalSection(GUpdaterLock);
  end;
end;

function ParseSemVer(const RawVer: AnsiString): TSemVer;
var
  S: AnsiString;
  I, Len, PartIdx, Val, Digits: Integer;
begin
  Result.Major := 0;
  Result.Minor := 0;
  Result.Patch := 0;
  Result.HasPreRelease := False;
  Result.Valid := False;

  S := Trim(RawVer);
  if (Length(S) > 0) and ((S[1] = 'v') or (S[1] = 'V')) then
    Delete(S, 1, 1);
  Len := Length(S);
  if Len = 0 then
    Exit;

  PartIdx := 0;
  I := 1;
  while (I <= Len) and (PartIdx < 3) do
  begin
    Val := 0;
    Digits := 0;
    while (I <= Len) and (S[I] >= '0') and (S[I] <= '9') do
    begin
      Val := Val * 10 + (Ord(S[I]) - Ord('0'));
      Inc(Digits);
      Inc(I);
    end;
    if Digits = 0 then
      Break;
    case PartIdx of
      0: Result.Major := Val;
      1: Result.Minor := Val;
      2: Result.Patch := Val;
    end;
    Result.Valid := True;
    Inc(PartIdx);
    if (I <= Len) and (S[I] = '.') then
      Inc(I)
    else
    begin
      if (I <= Len) and (S[I] = '-') then
        Result.HasPreRelease := True;
      Break;
    end;
  end;
end;

function UpdaterCompareSemVer(const VerA, VerB: AnsiString): Integer;
var
  A, B: TSemVer;
begin
  A := ParseSemVer(VerA);
  B := ParseSemVer(VerB);
  if (not A.Valid) or (not B.Valid) then
  begin
    Result := 0;
    Exit;
  end;
  if A.Major <> B.Major then
  begin
    if A.Major > B.Major then Result := 1 else Result := -1;
    Exit;
  end;
  if A.Minor <> B.Minor then
  begin
    if A.Minor > B.Minor then Result := 1 else Result := -1;
    Exit;
  end;
  if A.Patch <> B.Patch then
  begin
    if A.Patch > B.Patch then Result := 1 else Result := -1;
    Exit;
  end;
  if A.HasPreRelease <> B.HasPreRelease then
  begin
    if A.HasPreRelease then Result := -1 else Result := 1;
    Exit;
  end;
  Result := 0;
end;

function StripLeadingV(const S: AnsiString): AnsiString;
begin
  Result := Trim(S);
  if (Length(Result) > 0) and ((Result[1] = 'v') or (Result[1] = 'V')) then
    Delete(Result, 1, 1);
end;

function ParseHttpUrl(const Url: AnsiString): TParsedUrl;
var
  Rest, HostPort, PortStr: AnsiString;
  SlashPos, ColonPos, PortVal: Integer;
begin
  Result.IsHttps := False;
  Result.Host := '';
  Result.Port := 0;
  Result.ObjectPath := '/';
  Result.Valid := False;

  Rest := Trim(Url);
  if AnsiCompareText(Copy(Rest, 1, 8), 'https://') = 0 then
  begin
    Result.IsHttps := True;
    Result.Port := INTERNET_DEFAULT_HTTPS_PORT;
    Delete(Rest, 1, 8);
  end
  else if AnsiCompareText(Copy(Rest, 1, 7), 'http://') = 0 then
  begin
    Result.IsHttps := False;
    Result.Port := INTERNET_DEFAULT_HTTP_PORT;
    Delete(Rest, 1, 7);
  end
  else
    Exit;

  SlashPos := Pos('/', Rest);
  if SlashPos > 0 then
  begin
    HostPort := Copy(Rest, 1, SlashPos - 1);
    Result.ObjectPath := Copy(Rest, SlashPos, Length(Rest) - SlashPos + 1);
  end
  else
  begin
    HostPort := Rest;
    Result.ObjectPath := '/';
  end;

  ColonPos := Pos(':', HostPort);
  if ColonPos > 0 then
  begin
    Result.Host := Copy(HostPort, 1, ColonPos - 1);
    PortStr := Copy(HostPort, ColonPos + 1, Length(HostPort) - ColonPos);
    PortVal := StrToIntDef(string(PortStr), 0);
    if (PortVal > 0) and (PortVal <= 65535) then
      Result.Port := Word(PortVal)
    else
      Exit;
  end
  else
    Result.Host := HostPort;

  Result.Valid := (Result.Host <> '') and (Result.ObjectPath <> '');
end;

function OpenWinHttpSession(TimeoutResolveMs, TimeoutConnectMs,
  TimeoutSendMs, TimeoutReceiveMs: Integer): HINTERNET;
var
  AgentW: UnicodeString;
  Protocols: DWORD;
begin
  Result := nil;
  if not EnsureWinHttpLoaded then
    Exit;
  AgentW := Utf8ToWide('OpenCossacks3/' + cOpenCossacks3Version);
  Result := GWinHttp.Open(PWideChar(AgentW), WINHTTP_ACCESS_TYPE_AUTOMATIC_PROXY,
    nil, nil, 0);
  if Result = nil then
    Result := GWinHttp.Open(PWideChar(AgentW), WINHTTP_ACCESS_TYPE_DEFAULT_PROXY,
      nil, nil, 0);
  if Result = nil then
    Exit;

  GWinHttp.SetTimeouts(Result, TimeoutResolveMs, TimeoutConnectMs,
    TimeoutSendMs, TimeoutReceiveMs);

  { Prefer TLS 1.2/1.3; silently fall back to TLS 1.2 on older Windows 7/8 builds }
  Protocols := WINHTTP_FLAG_SECURE_PROTOCOL_TLS1_2 or WINHTTP_FLAG_SECURE_PROTOCOL_TLS1_3;
  if not GWinHttp.SetOption(Result, WINHTTP_OPTION_SECURE_PROTOCOLS, @Protocols, SizeOf(Protocols)) then
  begin
    Protocols := WINHTTP_FLAG_SECURE_PROTOCOL_TLS1_2;
    GWinHttp.SetOption(Result, WINHTTP_OPTION_SECURE_PROTOCOLS, @Protocols, SizeOf(Protocols));
  end;
end;

function QueryHttpStatusCode(hRequest: HINTERNET): DWORD;
var
  StatusCode, BufLen: DWORD;
begin
  StatusCode := 0;
  BufLen := SizeOf(StatusCode);
  if GWinHttp.QueryHeaders(hRequest,
       WINHTTP_QUERY_STATUS_CODE or WINHTTP_QUERY_FLAG_NUMBER,
       nil, @StatusCode, BufLen, nil) then
    Result := StatusCode
  else
    Result := 0;
end;

function QueryHttpContentLength(hRequest: HINTERNET): Int64;
var
  BufW: array[0..63] of WideChar;
  BufLen: DWORD;
  S: AnsiString;
begin
  Result := 0;
  FillChar(BufW, SizeOf(BufW), 0);
  BufLen := SizeOf(BufW) - SizeOf(WideChar);
  if GWinHttp.QueryHeaders(hRequest, WINHTTP_QUERY_CONTENT_LENGTH,
       nil, @BufW[0], BufLen, nil) then
  begin
    S := AnsiString(UnicodeString(PWideChar(@BufW[0])));
    Result := StrToInt64Def(string(Trim(S)), 0);
  end;
end;

function HttpGetSmallBody(const Url, ExtraHeaders: AnsiString; TimeoutMs: Integer;
  out StatusCode: DWORD; out Body: AnsiString): Boolean;
var
  Parsed: TParsedUrl;
  hSession, hConnect, hRequest: HINTERNET;
  HostW, PathW, VerbW, HeadersW: UnicodeString;
  Flags, RedirectPolicy, Avail, ToRead, BytesRead: DWORD;
  Chunk: AnsiString;
begin
  Result := False;
  StatusCode := 0;
  Body := '';

  Parsed := ParseHttpUrl(Url);
  if not Parsed.Valid then
    Exit;

  hSession := OpenWinHttpSession(TimeoutMs, TimeoutMs, TimeoutMs, TimeoutMs);
  if hSession = nil then
    Exit;
  hConnect := nil;
  hRequest := nil;
  try
    HostW := Utf8ToWide(Parsed.Host);
    hConnect := GWinHttp.Connect(hSession, PWideChar(HostW), Parsed.Port, 0);
    if hConnect = nil then
      Exit;

    VerbW := 'GET';
    PathW := Utf8ToWide(Parsed.ObjectPath);
    if Parsed.IsHttps then
      Flags := WINHTTP_FLAG_SECURE
    else
      Flags := 0;

    hRequest := GWinHttp.OpenRequest(hConnect, PWideChar(VerbW), PWideChar(PathW),
      nil, nil, nil, Flags);
    if hRequest = nil then
      Exit;

    RedirectPolicy := WINHTTP_OPTION_REDIRECT_POLICY_ALWAYS;
    GWinHttp.SetOption(hRequest, WINHTTP_OPTION_REDIRECT_POLICY,
      @RedirectPolicy, SizeOf(RedirectPolicy));

    if ExtraHeaders <> '' then
    begin
      HeadersW := Utf8ToWide(ExtraHeaders);
      GWinHttp.AddRequestHeaders(hRequest, PWideChar(HeadersW), DWORD(Length(HeadersW)),
        WINHTTP_ADDREQ_FLAG_ADD or WINHTTP_ADDREQ_FLAG_REPLACE);
    end;

    if not GWinHttp.SendRequest(hRequest, nil, 0, nil, 0, 0, 0) then
      Exit;
    if not GWinHttp.ReceiveResponse(hRequest, nil) then
      Exit;

    StatusCode := QueryHttpStatusCode(hRequest);
    if StatusCode <> 200 then
      Exit;

    repeat
      Avail := 0;
      if not GWinHttp.QueryDataAvailable(hRequest, Avail) then
        Exit;
      if Avail = 0 then
        Break;
      if Avail > cUpdaterReadChunkBytes then
        ToRead := cUpdaterReadChunkBytes
      else
        ToRead := Avail;
      SetLength(Chunk, ToRead);
      BytesRead := 0;
      if not GWinHttp.ReadData(hRequest, Pointer(PAnsiChar(Chunk)), ToRead, BytesRead) then
        Exit;
      if BytesRead = 0 then
        Break;
      if BytesRead < ToRead then
        SetLength(Chunk, BytesRead);
      Body := Body + Chunk;
      if Length(Body) > cUpdaterMaxApiBytes then
        Break;
    until False;

    Result := Length(Body) > 0;
  finally
    if hRequest <> nil then GWinHttp.CloseHandle(hRequest);
    if hConnect <> nil then GWinHttp.CloseHandle(hConnect);
    if hSession <> nil then GWinHttp.CloseHandle(hSession);
  end;
end;

{ Minimal, allocation-light JSON scanner for GitHub Releases API payload }

procedure JsonSkipWs(const S: AnsiString; var Idx: Integer);
var
  Len: Integer;
begin
  Len := Length(S);
  while (Idx <= Len) and (S[Idx] in [' ', #9, #10, #13]) do
    Inc(Idx);
end;

function JsonReadString(const S: AnsiString; var Idx: Integer; out Value: AnsiString): Boolean;
var
  Len: Integer;
  Ch: AnsiChar;
begin
  Result := False;
  Value := '';
  Len := Length(S);
  JsonSkipWs(S, Idx);
  if (Idx > Len) or (S[Idx] <> '"') then
    Exit;
  Inc(Idx);
  while Idx <= Len do
  begin
    Ch := S[Idx];
    Inc(Idx);
    if Ch = '"' then
    begin
      Result := True;
      Exit;
    end;
    if Ch = '\' then
    begin
      if Idx > Len then
        Exit;
      Ch := S[Idx];
      Inc(Idx);
      case Ch of
        '"', '\', '/': Value := Value + Ch;
        'n': Value := Value + #10;
        'r': ; { normalize CRLF to LF }
        't': Value := Value + ' ';
        'u':
          begin
            if Idx + 3 <= Len then
              Inc(Idx, 4);
            Value := Value + ' ';
          end;
      else
        Value := Value + Ch;
      end;
    end
    else
      Value := Value + Ch;
  end;
end;

procedure JsonSkipValue(const S: AnsiString; var Idx: Integer);
var
  Len, Depth: Integer;
  Dummy: AnsiString;
begin
  Len := Length(S);
  JsonSkipWs(S, Idx);
  if Idx > Len then
    Exit;
  if S[Idx] = '"' then
  begin
    JsonReadString(S, Idx, Dummy);
    Exit;
  end;
  if (S[Idx] = '{') or (S[Idx] = '[') then
  begin
    Depth := 0;
    while Idx <= Len do
    begin
      if S[Idx] = '"' then
        JsonReadString(S, Idx, Dummy)
      else if (S[Idx] = '{') or (S[Idx] = '[') then
      begin
        Inc(Depth);
        Inc(Idx);
      end
      else if (S[Idx] = '}') or (S[Idx] = ']') then
      begin
        Dec(Depth);
        Inc(Idx);
        if Depth <= 0 then
          Exit;
      end
      else
        Inc(Idx);
    end;
    Exit;
  end;
  while (Idx <= Len) and (not (S[Idx] in [',', '}', ']', ' ', #9, #10, #13])) do
    Inc(Idx);
end;

function EndsWithText(const S, Suffix: AnsiString): Boolean;
var
  SLen, SufLen: Integer;
begin
  SLen := Length(S);
  SufLen := Length(Suffix);
  if SLen < SufLen then
    Result := False
  else
    Result := AnsiCompareText(Copy(S, SLen - SufLen + 1, SufLen), Suffix) = 0;
end;

function StartsWithText(const S, Prefix: AnsiString): Boolean;
var
  PreLen: Integer;
begin
  PreLen := Length(Prefix);
  if Length(S) < PreLen then
    Result := False
  else
    Result := AnsiCompareText(Copy(S, 1, PreLen), Prefix) = 0;
end;

function TrimReleaseNotes(const RawBody: AnsiString): AnsiString;
var
  I, LineCount: Integer;
  Ch: AnsiChar;
begin
  Result := '';
  LineCount := 0;
  for I := 1 to Length(RawBody) do
  begin
    Ch := RawBody[I];
    if Ch = #10 then
    begin
      Inc(LineCount);
      if LineCount >= 6 then
        Break;
      Result := Result + #10;
    end
    else if (Ord(Ch) >= 32) then
      Result := Result + Ch;
    if Length(Result) >= 320 then
      Break;
  end;
  Result := Trim(Result);
end;

procedure ParseGitHubAssetsArray(const S: AnsiString; var Idx: Integer;
  out BestName, BestUrl: AnsiString);
var
  Len: Integer;
  Key, CurName, CurUrl, FirstZipName, FirstZipUrl: AnsiString;
begin
  BestName := '';
  BestUrl := '';
  FirstZipName := '';
  FirstZipUrl := '';

  Len := Length(S);
  JsonSkipWs(S, Idx);
  if (Idx > Len) or (S[Idx] <> '[') then
  begin
    JsonSkipValue(S, Idx);
    Exit;
  end;
  Inc(Idx);

  while Idx <= Len do
  begin
    JsonSkipWs(S, Idx);
    if (Idx > Len) or (S[Idx] = ']') then
    begin
      if Idx <= Len then Inc(Idx);
      Break;
    end;
    if S[Idx] = ',' then
    begin
      Inc(Idx);
      Continue;
    end;
    if S[Idx] <> '{' then
    begin
      JsonSkipValue(S, Idx);
      Continue;
    end;

    { Parse one asset object }
    Inc(Idx);
    CurName := '';
    CurUrl := '';
    while Idx <= Len do
    begin
      JsonSkipWs(S, Idx);
      if (Idx > Len) or (S[Idx] = '}') then
      begin
        if Idx <= Len then Inc(Idx);
        Break;
      end;
      if S[Idx] = ',' then
      begin
        Inc(Idx);
        Continue;
      end;
      if not JsonReadString(S, Idx, Key) then
      begin
        Inc(Idx);
        Continue;
      end;
      JsonSkipWs(S, Idx);
      if (Idx <= Len) and (S[Idx] = ':') then
        Inc(Idx);
      if Key = 'name' then
      begin
        if not JsonReadString(S, Idx, CurName) then
          JsonSkipValue(S, Idx);
      end
      else if Key = 'browser_download_url' then
      begin
        if not JsonReadString(S, Idx, CurUrl) then
          JsonSkipValue(S, Idx);
      end
      else
        JsonSkipValue(S, Idx);
    end;

    if (CurName <> '') and (CurUrl <> '') and EndsWithText(CurName, '.zip') then
    begin
      if (BestName = '') and StartsWithText(CurName, 'OpenCossacks3-Win64-') then
      begin
        BestName := CurName;
        BestUrl := CurUrl;
      end;
      if FirstZipName = '' then
      begin
        FirstZipName := CurName;
        FirstZipUrl := CurUrl;
      end;
    end;
  end;

  if BestName = '' then
  begin
    BestName := FirstZipName;
    BestUrl := FirstZipUrl;
  end;
end;

function ParseGitHubReleaseJson(const Json: AnsiString;
  out TagName, BodyText, AssetName, AssetUrl: AnsiString): Boolean;
var
  Idx, Len: Integer;
  Key, ValStr: AnsiString;
begin
  Result := False;
  TagName := '';
  BodyText := '';
  AssetName := '';
  AssetUrl := '';

  Len := Length(Json);
  Idx := 1;
  JsonSkipWs(Json, Idx);
  if (Idx > Len) or (Json[Idx] <> '{') then
    Exit;
  Inc(Idx);

  while Idx <= Len do
  begin
    JsonSkipWs(Json, Idx);
    if (Idx > Len) or (Json[Idx] = '}') then
      Break;
    if Json[Idx] = ',' then
    begin
      Inc(Idx);
      Continue;
    end;
    if not JsonReadString(Json, Idx, Key) then
    begin
      Inc(Idx);
      Continue;
    end;
    JsonSkipWs(Json, Idx);
    if (Idx <= Len) and (Json[Idx] = ':') then
      Inc(Idx);

    if Key = 'tag_name' then
    begin
      if JsonReadString(Json, Idx, ValStr) then
        TagName := ValStr
      else
        JsonSkipValue(Json, Idx);
    end
    else if Key = 'body' then
    begin
      if JsonReadString(Json, Idx, ValStr) then
        BodyText := TrimReleaseNotes(ValStr)
      else
        JsonSkipValue(Json, Idx);
    end
    else if Key = 'assets' then
      ParseGitHubAssetsArray(Json, Idx, AssetName, AssetUrl)
    else
      JsonSkipValue(Json, Idx);
  end;

  Result := (TagName <> '') and (AssetUrl <> '');
end;

function WriteFileBytesW(const PathW: UnicodeString; const Data: AnsiString): Boolean;
var
  hFile: THandle;
  Written: DWORD;
begin
  Result := False;
  if PathW = '' then
    Exit;
  hFile := CreateFileW(PWideChar(PathW), GENERIC_WRITE, FILE_SHARE_READ,
    nil, CREATE_ALWAYS, FILE_ATTRIBUTE_NORMAL, 0);
  if hFile = INVALID_HANDLE_VALUE then
    Exit;
  try
    Written := 0;
    if Length(Data) = 0 then
      Result := True
    else
      Result := WriteFile(hFile, Pointer(PAnsiChar(Data))^, DWORD(Length(Data)),
        Written, nil) and (Written = DWORD(Length(Data)));
  finally
    CloseHandle(hFile);
  end;
end;

function ValidateZipPackageW(const ZipPathW: UnicodeString; out ErrMsg: AnsiString): Boolean;
var
  hFile: THandle;
  LoSize, HiSize, BytesRead: DWORD;
  FileSize: Int64;
  Sig: array[0..3] of Byte;
begin
  Result := False;
  ErrMsg := '';
  hFile := CreateFileW(PWideChar(ZipPathW), GENERIC_READ, FILE_SHARE_READ,
    nil, OPEN_EXISTING, FILE_ATTRIBUTE_NORMAL, 0);
  if hFile = INVALID_HANDLE_VALUE then
  begin
    ErrMsg := 'Could not read downloaded archive';
    Exit;
  end;
  try
    HiSize := 0;
    LoSize := GetFileSize(hFile, @HiSize);
    if (LoSize = DWORD($FFFFFFFF)) and (GetLastError <> NO_ERROR) then
    begin
      ErrMsg := 'Could not determine archive size';
      Exit;
    end;
    FileSize := (Int64(HiSize) shl 32) or Int64(LoSize);
    if FileSize <= cUpdaterMinZipBytes then
    begin
      ErrMsg := 'Downloaded update archive is too small';
      Exit;
    end;
    BytesRead := 0;
    if (not ReadFile(hFile, Sig, 4, BytesRead, nil)) or (BytesRead < 4) then
    begin
      ErrMsg := 'Could not read ZIP header';
      Exit;
    end;
    if (Sig[0] <> $50) or (Sig[1] <> $4B) or (Sig[2] <> $03) or (Sig[3] <> $04) then
    begin
      ErrMsg := 'Invalid ZIP archive header';
      Exit;
    end;
    Result := True;
  finally
    CloseHandle(hFile);
  end;
end;

function BuildApplyPowerShellScript(TargetPid: DWORD): AnsiString;
const
  NL = #13#10;
var
  ExeName: AnsiString;
  ModBuf: array[0..1023] of WideChar;
  ModLen, I, LastSlash: Integer;
begin
  ExeName := 'cossacks.exe';
  FillChar(ModBuf, SizeOf(ModBuf), 0);
  ModLen := Integer(GetModuleFileNameW(0, @ModBuf[0], 1023));
  if ModLen > 0 then
  begin
    LastSlash := 0;
    for I := 0 to ModLen - 1 do
      if (ModBuf[I] = '\') or (ModBuf[I] = '/') then
        LastSlash := I + 1;
    if LastSlash < ModLen then
      ExeName := AnsiString(UnicodeString(PWideChar(@ModBuf[LastSlash])));
  end;
  if (ExeName = '') or (Pos('''', string(ExeName)) > 0) then
    ExeName := 'cossacks.exe';

  { UTF-8 BOM ($EF $BB $BF) so Windows PowerShell 5.1 handles Cyrillic/Unicode paths cleanly }
  Result := #$EF#$BB#$BF +
    '$ErrorActionPreference = ''Stop''' + NL +
    '$TargetPid = ' + AnsiString(IntToStr(TargetPid)) + NL +
    '$TargetExeName = ''' + ExeName + '''' + NL +
    '$TmpDir = $PSScriptRoot' + NL +
    '$ExeDir = Split-Path -Parent $TmpDir' + NL +
    '$ZipPath = Join-Path $TmpDir ''update.zip''' + NL +
    '$StageDir = Join-Path $TmpDir ''stage''' + NL +
    '' + NL +
    'for ($i = 0; $i -lt 60; $i++) {' + NL +
    '  $p = Get-Process -Id $TargetPid -ErrorAction SilentlyContinue' + NL +
    '  if (-not $p) { break }' + NL +
    '  Start-Sleep -Milliseconds 250' + NL +
    '}' + NL +
    'Start-Sleep -Milliseconds 350' + NL +
    '' + NL +
    'if (-not (Test-Path -LiteralPath $ZipPath)) { exit 1 }' + NL +
    'if (Test-Path -LiteralPath $StageDir) { Remove-Item -LiteralPath $StageDir -Recurse -Force -ErrorAction SilentlyContinue }' + NL +
    'Expand-Archive -LiteralPath $ZipPath -DestinationPath $StageDir -Force' + NL +
    '' + NL +
    'function Find-PayloadRoot([string]$Dir) {' + NL +
    '  $hasWin64 = Test-Path -LiteralPath (Join-Path $Dir ''win64'')' + NL +
    '  if ($hasWin64 -and (Test-Path -LiteralPath (Join-Path $Dir ''cossacks64.exe''))) { return @{ Root = $Dir; Exe = (Join-Path $Dir ''cossacks64.exe'') } }' + NL +
    '  if ($hasWin64 -and (Test-Path -LiteralPath (Join-Path $Dir ''cossacks.exe''))) { return @{ Root = $Dir; Exe = (Join-Path $Dir ''cossacks.exe'') } }' + NL +
    '  return $null' + NL +
    '}' + NL +
    '$Payload = Find-PayloadRoot $StageDir' + NL +
    'if (-not $Payload) {' + NL +
    '  $SubDirs = @(Get-ChildItem -LiteralPath $StageDir -Directory -ErrorAction SilentlyContinue)' + NL +
    '  if ($SubDirs.Count -eq 1) { $Payload = Find-PayloadRoot $SubDirs[0].FullName }' + NL +
    '}' + NL +
    'if (-not $Payload) { exit 2 }' + NL +
    '' + NL +
    '$PayloadRoot = $Payload.Root' + NL +
    '$SrcExe = $Payload.Exe' + NL +
    '$DstExe = Join-Path $ExeDir $TargetExeName' + NL +
    '$Copied = $false' + NL +
    'for ($r = 0; $r -lt 12; $r++) {' + NL +
    '  try {' + NL +
    '    Copy-Item -LiteralPath $SrcExe -Destination $DstExe -Force' + NL +
    '    $Copied = $true' + NL +
    '    break' + NL +
    '  } catch {' + NL +
    '    Start-Sleep -Milliseconds 300' + NL +
    '  }' + NL +
    '}' + NL +
    'if (-not $Copied) { exit 3 }' + NL +
    '' + NL +
    '$SrcWin64 = Join-Path $PayloadRoot ''win64''' + NL +
    '$DstWin64 = Join-Path $ExeDir ''win64''' + NL +
    'if (-not (Test-Path -LiteralPath $DstWin64)) { New-Item -ItemType Directory -Path $DstWin64 -Force | Out-Null }' + NL +
    'Get-ChildItem -LiteralPath $SrcWin64 -Recurse -File | ForEach-Object {' + NL +
    '  $Rel = $_.FullName.Substring($SrcWin64.Length).TrimStart(''\'', ''/'')' + NL +
    '  $DstFile = Join-Path $DstWin64 $Rel' + NL +
    '  $DstParent = Split-Path -Parent $DstFile' + NL +
    '  if (-not (Test-Path -LiteralPath $DstParent)) { New-Item -ItemType Directory -Path $DstParent -Force | Out-Null }' + NL +
    '  Copy-Item -LiteralPath $_.FullName -Destination $DstFile -Force' + NL +
    '}' + NL +
    '$SrcInstaller = Join-Path $PayloadRoot ''OpenCossacks3Updater.exe''' + NL +
    'if (Test-Path -LiteralPath $SrcInstaller) { Copy-Item -LiteralPath $SrcInstaller -Destination (Join-Path $DstWin64 ''OpenCossacks3Updater.exe'') -Force -ErrorAction SilentlyContinue }' + NL +
    '' + NL +
    'Set-Location -LiteralPath $ExeDir' + NL +
    'Start-Process -FilePath $DstExe -WorkingDirectory $ExeDir' + NL +
    'Remove-Item -LiteralPath $StageDir -Recurse -Force -ErrorAction SilentlyContinue' + NL +
    'Remove-Item -LiteralPath $ZipPath -Force -ErrorAction SilentlyContinue' + NL +
    'Remove-Item -LiteralPath (Join-Path $TmpDir ''apply_update.cmd'') -Force -ErrorAction SilentlyContinue' + NL +
    'Remove-Item -LiteralPath (Join-Path $TmpDir ''apply_update.ps1'') -Force -ErrorAction SilentlyContinue' + NL +
    'Remove-Item -LiteralPath $TmpDir -Recurse -Force -ErrorAction SilentlyContinue' + NL;
end;

function BuildApplyCmdLauncher: AnsiString;
const
  NL = #13#10;
begin
  Result :=
    '@echo off' + NL +
    'powershell.exe -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File "%~dp0apply_update.ps1"' + NL;
end;

function LaunchHiddenUpdaterW(const Ps1PathW, CmdPathW, ExeDirW: UnicodeString): Boolean;
var
  SI: TStartupInfoW;
  PI: TProcessInformation;
  CmdLineW: UnicodeString;
begin
  Result := False;
  FillChar(SI, SizeOf(SI), 0);
  SI.cb := SizeOf(SI);
  SI.dwFlags := STARTF_USESHOWWINDOW;
  SI.wShowWindow := SW_HIDE;
  FillChar(PI, SizeOf(PI), 0);

  { Launch PowerShell directly with full UTF-16 path so Cyrillic directories never fail }
  CmdLineW := 'powershell.exe -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File "' +
    Ps1PathW + '"';
  UniqueString(CmdLineW);
  if CreateProcessW(nil, PWideChar(CmdLineW), nil, nil, False,
       CREATE_NO_WINDOW_FLAG, nil, PWideChar(ExeDirW), SI, PI) then
  begin
    CloseHandle(PI.hThread);
    CloseHandle(PI.hProcess);
    Result := True;
    Exit;
  end;

  { Fallback via cmd.exe launcher }
  FillChar(PI, SizeOf(PI), 0);
  CmdLineW := 'cmd.exe /c "' + CmdPathW + '"';
  UniqueString(CmdLineW);
  if CreateProcessW(nil, PWideChar(CmdLineW), nil, nil, False,
       CREATE_NO_WINDOW_FLAG, nil, PWideChar(ExeDirW), SI, PI) then
  begin
    CloseHandle(PI.hThread);
    CloseHandle(PI.hProcess);
    Result := True;
  end;
end;

{ Hands the update over to <ExeDir>\win64\OpenCossacks3Updater.exe when the installer
  left a copy there: it downloads the release, waits for the game to close, installs it
  and starts the game again. Without that copy the built-in script below is used. }
function LaunchInstallerHandoff: Boolean;
var
  ExeDirW, DirW, InstallerW, CmdLineW: UnicodeString;
  SI: TStartupInfoW;
  PI: TProcessInformation;
begin
  Result := False;
  ExeDirW := DiagGetExeDirWide;
  if ExeDirW = '' then
    Exit;
  InstallerW := ExeDirW + 'win64\OpenCossacks3Updater.exe';
  if GetFileAttributesW(PWideChar(InstallerW)) = DWORD($FFFFFFFF) then
    Exit;
  DirW := ExeDirW;
  if (DirW <> '') and (DirW[Length(DirW)] = '\') then
    SetLength(DirW, Length(DirW) - 1);
  CmdLineW := '"' + InstallerW + '" --update --dir "' + DirW + '"';
  UniqueString(CmdLineW);
  FillChar(SI, SizeOf(SI), 0);
  SI.cb := SizeOf(SI);
  FillChar(PI, SizeOf(PI), 0);
  if CreateProcessW(nil, PWideChar(CmdLineW), nil, nil, False, 0, nil,
       PWideChar(DirW), SI, PI) then
  begin
    CloseHandle(PI.hThread);
    CloseHandle(PI.hProcess);
    Result := True;
  end
  else
    DiagLog('UPDATER', 'Installer hand-off failed (error ' +
      AnsiString(IntToStr(GetLastError)) + '), using the built-in updater');
end;

procedure SetErrorState(const Msg: AnsiString);
begin
  EnterCriticalSection(GUpdaterLock);
  try
    GSnap.State := usError;
    GSnap.ErrorText := Msg;
    GSnap.Dismissed := False;
  finally
    LeaveCriticalSection(GUpdaterLock);
  end;
  DiagLog('UPDATER', 'Error: ' + Msg);
end;

procedure RunDownloadAndApplySync;
var
  AssetUrl, ErrMsg: AnsiString;
  Parsed: TParsedUrl;
  ExeDirW, TmpDirW, ZipPathW, Ps1PathW, CmdPathW: UnicodeString;
  hSession, hConnect, hRequest: HINTERNET;
  HostW, PathW, VerbW: UnicodeString;
  Flags, RedirectPolicy, StatusCode, Avail, ToRead, BytesRead, Written: DWORD;
  hOutFile: THandle;
  TotalLen, Downloaded: Int64;
  Pct: Integer;
  Buf: array of Byte;
begin
  try
    EnterCriticalSection(GUpdaterLock);
    try
      AssetUrl := GSnap.AssetUrl;
      GSnap.State := usDownloading;
      GSnap.ErrorText := '';
      GSnap.DownloadPercent := 0;
      GSnap.BytesDownloaded := 0;
      GSnap.BytesTotal := 0;
      GSnap.Dismissed := False;
    finally
      LeaveCriticalSection(GUpdaterLock);
    end;

    if (AssetUrl = '') or (not StartsWithText(AssetUrl, 'https://')) then
    begin
      SetErrorState('Invalid update URL');
      Exit;
    end;

    Parsed := ParseHttpUrl(AssetUrl);
    if not Parsed.Valid then
    begin
      SetErrorState('Malformed update URL');
      Exit;
    end;

    ExeDirW := DiagGetExeDirWide;
    if ExeDirW = '' then
    begin
      SetErrorState('Could not determine game folder');
      Exit;
    end;

    TmpDirW := ExeDirW + '_oc3_update_tmp\';
    CreateDirectoryW(PWideChar(TmpDirW), nil);
    ZipPathW := TmpDirW + 'update.zip';
    Ps1PathW := TmpDirW + 'apply_update.ps1';
    CmdPathW := TmpDirW + 'apply_update.cmd';

    DiagLog('UPDATER', 'Downloading release asset: ' + AssetUrl);

    hSession := OpenWinHttpSession(10000, 15000, 15000, 30000);
    if hSession = nil then
    begin
      SetErrorState('WinHTTP unavailable');
      Exit;
    end;

    hConnect := nil;
    hRequest := nil;
    hOutFile := INVALID_HANDLE_VALUE;
    try
      HostW := Utf8ToWide(Parsed.Host);
      hConnect := GWinHttp.Connect(hSession, PWideChar(HostW), Parsed.Port, 0);
      if hConnect = nil then
      begin
        SetErrorState('Connection failed');
        Exit;
      end;

      VerbW := 'GET';
      PathW := Utf8ToWide(Parsed.ObjectPath);
      if Parsed.IsHttps then Flags := WINHTTP_FLAG_SECURE else Flags := 0;
      hRequest := GWinHttp.OpenRequest(hConnect, PWideChar(VerbW), PWideChar(PathW),
        nil, nil, nil, Flags);
      if hRequest = nil then
      begin
        SetErrorState('Request initialization failed');
        Exit;
      end;

      RedirectPolicy := WINHTTP_OPTION_REDIRECT_POLICY_ALWAYS;
      GWinHttp.SetOption(hRequest, WINHTTP_OPTION_REDIRECT_POLICY,
        @RedirectPolicy, SizeOf(RedirectPolicy));

      if not GWinHttp.SendRequest(hRequest, nil, 0, nil, 0, 0, 0) then
      begin
        SetErrorState('Download request failed');
        Exit;
      end;
      if not GWinHttp.ReceiveResponse(hRequest, nil) then
      begin
        SetErrorState('No response from download server');
        Exit;
      end;

      StatusCode := QueryHttpStatusCode(hRequest);
      if StatusCode <> 200 then
      begin
        SetErrorState('Download HTTP ' + AnsiString(IntToStr(StatusCode)));
        Exit;
      end;

      TotalLen := QueryHttpContentLength(hRequest);
      EnterCriticalSection(GUpdaterLock);
      try
        GSnap.BytesTotal := TotalLen;
      finally
        LeaveCriticalSection(GUpdaterLock);
      end;

      hOutFile := CreateFileW(PWideChar(ZipPathW), GENERIC_WRITE, 0, nil,
        CREATE_ALWAYS, FILE_ATTRIBUTE_NORMAL, 0);
      if hOutFile = INVALID_HANDLE_VALUE then
      begin
        SetErrorState('Cannot write to game folder');
        Exit;
      end;

      SetLength(Buf, cUpdaterReadChunkBytes);
      Downloaded := 0;
      repeat
        Avail := 0;
        if not GWinHttp.QueryDataAvailable(hRequest, Avail) then
        begin
          SetErrorState('Download interrupted');
          Exit;
        end;
        if Avail = 0 then
          Break;
        if Avail > cUpdaterReadChunkBytes then
          ToRead := cUpdaterReadChunkBytes
        else
          ToRead := Avail;
        BytesRead := 0;
        if not GWinHttp.ReadData(hRequest, @Buf[0], ToRead, BytesRead) then
        begin
          SetErrorState('Read error during download');
          Exit;
        end;
        if BytesRead = 0 then
          Break;

        Written := 0;
        if (not WriteFile(hOutFile, Buf[0], BytesRead, Written, nil)) or
           (Written <> BytesRead) then
        begin
          SetErrorState('Disk write error during download');
          Exit;
        end;

        Inc(Downloaded, BytesRead);
        if TotalLen > 0 then
        begin
          Pct := Integer((Downloaded * 100) div TotalLen);
          if Pct < 0 then Pct := 0
          else if Pct > 100 then Pct := 100;
        end
        else
          Pct := 0;

        EnterCriticalSection(GUpdaterLock);
        try
          GSnap.BytesDownloaded := Downloaded;
          GSnap.DownloadPercent := Pct;
        finally
          LeaveCriticalSection(GUpdaterLock);
        end;
      until False;

      CloseHandle(hOutFile);
      hOutFile := INVALID_HANDLE_VALUE;
    finally
      if hOutFile <> INVALID_HANDLE_VALUE then
        CloseHandle(hOutFile);
      if hRequest <> nil then GWinHttp.CloseHandle(hRequest);
      if hConnect <> nil then GWinHttp.CloseHandle(hConnect);
      if hSession <> nil then GWinHttp.CloseHandle(hSession);
    end;

    if not ValidateZipPackageW(ZipPathW, ErrMsg) then
    begin
      DeleteFileW(PWideChar(ZipPathW));
      SetErrorState(ErrMsg);
      Exit;
    end;

    if not WriteFileBytesW(Ps1PathW, BuildApplyPowerShellScript(GetCurrentProcessId)) then
    begin
      SetErrorState('Failed to write update script');
      Exit;
    end;
    WriteFileBytesW(CmdPathW, BuildApplyCmdLauncher);

    EnterCriticalSection(GUpdaterLock);
    try
      GSnap.DownloadPercent := 100;
      GSnap.State := usReadyToApply;
      GShouldExitProcess := True;
    finally
      LeaveCriticalSection(GUpdaterLock);
    end;

    DiagLog('UPDATER', 'Package verified; launching updater script and exiting');
    DiagFlushLog;

    if not LaunchHiddenUpdaterW(Ps1PathW, CmdPathW, ExeDirW) then
    begin
      EnterCriticalSection(GUpdaterLock);
      try
        GShouldExitProcess := False;
      finally
        LeaveCriticalSection(GUpdaterLock);
      end;
      SetErrorState('Failed to launch updater script');
      Exit;
    end;

    { Give WinMain a brief window to observe UpdaterShouldExitProcess and shut down cleanly,
      then enforce process exit so the updater script can replace cossacks.exe. }
    Sleep(2200);
    Windows.ExitProcess(0);
  except
    on E: Exception do
      SetErrorState('Update exception: ' + AnsiString(E.Message));
  end;
end;

function UpdaterDownloadThreadEntry(Param: Pointer): PtrInt;
begin
  if Param <> nil then
    Result := 0
  else
    Result := 0;
  try
    RunDownloadAndApplySync;
  finally
    EnterCriticalSection(GUpdaterLock);
    try
      GDownloadInProgress := False;
    finally
      LeaveCriticalSection(GUpdaterLock);
    end;
  end;
end;

function UpdaterCheckThreadEntry(Param: Pointer): PtrInt;
var
  AutoApply: Boolean;
  ApiUrl, Headers, Body: AnsiString;
  StatusCode: DWORD;
  TagName, Notes, AssetName, AssetUrl, CleanVer: AnsiString;
  Cmp: Integer;
begin
  Result := 0;
  AutoApply := (Param <> nil);
  try
    try
      if not EnsureWinHttpLoaded then
      begin
        DiagLog('UPDATER', 'Check skipped: winhttp.dll unavailable');
        EnterCriticalSection(GUpdaterLock);
        try
          GSnap.State := usIdle;
        finally
          LeaveCriticalSection(GUpdaterLock);
        end;
        Exit;
      end;

      ApiUrl := 'https://api.github.com/repos/' + cOpenCossacks3Repo + '/releases/latest';
      Headers := 'Accept: application/vnd.github+json' + #13#10;
      if not HttpGetSmallBody(ApiUrl, Headers, 6000, StatusCode, Body) then
      begin
        { Completely silent when offline or blocked }
        DiagLog('UPDATER', 'Check silent fail (offline/blocked, http=' +
          AnsiString(IntToStr(StatusCode)) + ')');
        EnterCriticalSection(GUpdaterLock);
        try
          GSnap.State := usIdle;
        finally
          LeaveCriticalSection(GUpdaterLock);
        end;
        Exit;
      end;

      if not ParseGitHubReleaseJson(Body, TagName, Notes, AssetName, AssetUrl) then
      begin
        DiagLog('UPDATER', 'Check returned no installable zip asset');
        EnterCriticalSection(GUpdaterLock);
        try
          GSnap.State := usIdle;
        finally
          LeaveCriticalSection(GUpdaterLock);
        end;
        Exit;
      end;

      CleanVer := StripLeadingV(TagName);
      Cmp := UpdaterCompareSemVer(CleanVer, cOpenCossacks3Version);
      if Cmp > 0 then
      begin
        EnterCriticalSection(GUpdaterLock);
        try
          GSnap.LatestVersion := CleanVer;
          GSnap.ReleaseNotes := Notes;
          GSnap.AssetName := AssetName;
          GSnap.AssetUrl := AssetUrl;
          GSnap.ErrorText := '';
          GSnap.Dismissed := False;
          GSnap.State := usUpdateAvailable;
        finally
          LeaveCriticalSection(GUpdaterLock);
        end;
        DiagLog('UPDATER', 'Update available: v' + CleanVer + ' (' + AssetName + ')');
        if AutoApply then
          UpdaterStartDownloadAndApply;
      end
      else
      begin
        EnterCriticalSection(GUpdaterLock);
        try
          GSnap.LatestVersion := CleanVer;
          GSnap.State := usUpToDate;
        finally
          LeaveCriticalSection(GUpdaterLock);
        end;
        DiagLog('UPDATER', 'Up to date (current=' + cOpenCossacks3Version +
          ', latest=' + CleanVer + ')');
      end;
    except
      on E: Exception do
      begin
        DiagLog('UPDATER', 'Check exception (silent): ' + AnsiString(E.Message));
        EnterCriticalSection(GUpdaterLock);
        try
          GSnap.State := usIdle;
        finally
          LeaveCriticalSection(GUpdaterLock);
        end;
      end;
    end;
  finally
    EnterCriticalSection(GUpdaterLock);
    try
      GCheckInProgress := False;
    finally
      LeaveCriticalSection(GUpdaterLock);
    end;
  end;
end;

procedure UpdaterStartCheck(AutoApplyOnDetect: Boolean);
var
  Tid: TThreadID;
  H: THandle;
  Arg: Pointer;
begin
  EnsureUpdaterLock;
  EnterCriticalSection(GUpdaterLock);
  try
    if GCheckInProgress or GDownloadInProgress then
      Exit;
    if GSnap.State in [usDownloading, usReadyToApply] then
      Exit;
    GCheckInProgress := True;
    GSnap.State := usChecking;
    GSnap.CurrentVersion := cOpenCossacks3Version;
    GSnap.ErrorText := '';
  finally
    LeaveCriticalSection(GUpdaterLock);
  end;

  if AutoApplyOnDetect then Arg := Pointer(1) else Arg := nil;
  Tid := 0;
  H := THandle(BeginThread(nil, 0, @UpdaterCheckThreadEntry, Arg, 0, Tid));
  if (H <> 0) and (H <> INVALID_HANDLE_VALUE) then
    CloseHandle(H)
  else
  begin
    EnterCriticalSection(GUpdaterLock);
    try
      GCheckInProgress := False;
      GSnap.State := usIdle;
    finally
      LeaveCriticalSection(GUpdaterLock);
    end;
  end;
end;

procedure UpdaterStartDownloadAndApply;
var
  Tid: TThreadID;
  H: THandle;
begin
  EnsureUpdaterLock;
  EnterCriticalSection(GUpdaterLock);
  try
    if GDownloadInProgress then
      Exit;
    if (GSnap.AssetUrl = '') or (GSnap.State in [usDownloading, usReadyToApply]) then
      Exit;
    if LaunchInstallerHandoff then
    begin
      GSnap.State := usReadyToApply;
      GSnap.DownloadPercent := 100;
      GShouldExitProcess := True;
      DiagLog('UPDATER', 'Update handed over to OpenCossacks3Updater.exe; exiting');
      DiagFlushLog;
      Exit;
    end;
    GDownloadInProgress := True;
    GSnap.State := usDownloading;
    GSnap.DownloadPercent := 0;
    GSnap.BytesDownloaded := 0;
    GSnap.BytesTotal := 0;
    GSnap.ErrorText := '';
    GSnap.Dismissed := False;
  finally
    LeaveCriticalSection(GUpdaterLock);
  end;

  Tid := 0;
  H := THandle(BeginThread(nil, 0, @UpdaterDownloadThreadEntry, nil, 0, Tid));
  if (H <> 0) and (H <> INVALID_HANDLE_VALUE) then
    CloseHandle(H)
  else
  begin
    EnterCriticalSection(GUpdaterLock);
    try
      GDownloadInProgress := False;
      GSnap.State := usError;
      GSnap.ErrorText := 'Could not start download thread';
    finally
      LeaveCriticalSection(GUpdaterLock);
    end;
  end;
end;

function UpdaterGetSnapshot: TUpdaterSnapshot;
begin
  EnsureUpdaterLock;
  EnterCriticalSection(GUpdaterLock);
  try
    Result := GSnap;
  finally
    LeaveCriticalSection(GUpdaterLock);
  end;
end;

procedure UpdaterDismiss;
begin
  EnsureUpdaterLock;
  EnterCriticalSection(GUpdaterLock);
  try
    GSnap.Dismissed := True;
  finally
    LeaveCriticalSection(GUpdaterLock);
  end;
end;

function UpdaterShouldExitProcess: Boolean;
begin
  if not GUpdaterLockReady then
  begin
    Result := False;
    Exit;
  end;
  EnterCriticalSection(GUpdaterLock);
  try
    Result := GShouldExitProcess;
  finally
    LeaveCriticalSection(GUpdaterLock);
  end;
end;

initialization
  EnsureUpdaterLock;

finalization
  if GWinHttp.LibHandle <> 0 then
  begin
    FreeLibrary(GWinHttp.LibHandle);
    GWinHttp.LibHandle := 0;
    GWinHttp.Loaded := False;
  end;
  if GUpdaterLockReady then
  begin
    DeleteCriticalSection(GUpdaterLock);
    GUpdaterLockReady := False;
  end;

{$ELSE}
{ ============================================================================
  WIN32 / NON-WIN64 CLEAN NO-OP STUB (Delphi 7.1 compatible, 0 warnings)
  ============================================================================ }

procedure UpdaterStartCheck(AutoApplyOnDetect: Boolean);
begin
  if AutoApplyOnDetect then Exit;
end;

procedure UpdaterStartDownloadAndApply;
begin
end;

function UpdaterGetSnapshot: TUpdaterSnapshot;
begin
  Result.State := usIdle;
  Result.CurrentVersion := '0.3.0';
  Result.LatestVersion := '';
  Result.ReleaseNotes := '';
  Result.AssetName := '';
  Result.AssetUrl := '';
  Result.ErrorText := '';
  Result.DownloadPercent := 0;
  Result.BytesDownloaded := 0;
  Result.BytesTotal := 0;
  Result.Dismissed := False;
end;

procedure UpdaterDismiss;
begin
end;

function UpdaterShouldExitProcess: Boolean;
begin
  Result := False;
end;

function UpdaterCompareSemVer(const VerA, VerB: AnsiString): Integer;
begin
  if (VerA <> '') and (VerB <> '') then
    Result := 0
  else
    Result := 0;
end;

{$ENDIF}

end.
