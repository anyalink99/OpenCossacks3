{$MODE DELPHI}
{$H+}
unit ScktComp;

{ Win64 FPC compatibility implementation of Delphi 7 ScktComp backed by WinSock2.
  Provides real non-blocking WinSock2 TCP client/server sockets using WSAAsyncSelect
  and a 64-bit safe hidden Win32 message window so socket callbacks fire on the
  main message-loop thread just like Delphi 7 ScktComp. }

interface

uses
  Windows, SysUtils, Classes, SyncObjs, WinSock;

const
  CM_SOCKETMESSAGE = WM_USER + $0001;

type
  ESocketError = class(Exception);

  TCustomWinSocket = class;
  TClientWinSocket = class;
  TServerWinSocket = class;
  TServerClientWinSocket = class;

  TServerType = (stNonBlocking, stThreadBlocking);
  TClientType = (ctNonBlocking, ctBlocking);
  TAsyncStyle = (asRead, asWrite, asOOB, asAccept, asConnect, asClose);
  TAsyncStyles = set of TAsyncStyle;
  TSocketEvent = (seLookup, seConnecting, seConnect, seDisconnect, seListen,
    seAccept, seWrite, seRead);
  TErrorEvent = (eeGeneral, eeSend, eeReceive, eeConnect, eeDisconnect,
    eeAccept, eeLookup);

  TSocketNotifyEvent = procedure(Sender: TObject; Socket: TCustomWinSocket) of object;
  TSocketErrorEvent = procedure(Sender: TObject; Socket: TCustomWinSocket;
    ErrorEvent: TErrorEvent; var ErrorCode: Integer) of object;
  TSocketEventEvent = procedure(Sender: TObject; Socket: TCustomWinSocket;
    SocketEvent: TSocketEvent) of object;
  TGetSocketEvent = procedure(Sender: TObject; Socket: TSocket;
    var ClientSocket: TServerClientWinSocket) of object;

  TCustomWinSocket = class(TObject)
  private
    FSocket: TSocket;
    FConnected: Boolean;
    FData: Pointer;
    FLocalAddr: WinSock.TSockAddrIn;
    FRemoteAddr: WinSock.TSockAddrIn;
    FAsyncStyles: TAsyncStyles;
    FLock: TCriticalSection;
    FHandle: HWND;
    FOnSocketEvent: TSocketEventEvent;
    FOnErrorEvent: TSocketErrorEvent;
    function GetLocalAddress: string;
    function GetLocalHost: string;
    function GetLocalPort: Integer;
    function GetLocalAddr: WinSock.TSockAddrIn;
    function GetRemoteAddress: string;
    function GetRemoteHost: string;
    function GetRemotePort: Integer;
    function GetRemoteAddr: WinSock.TSockAddrIn;
    procedure SetAsyncStyles(Value: TAsyncStyles);
  protected
    procedure EnsureWindow;
    procedure DestroyWindowHandle;
    procedure UpdateAddresses;
    procedure Event(Socket: TCustomWinSocket; SocketEvent: TSocketEvent); virtual;
    procedure Error(Socket: TCustomWinSocket; ErrorEvent: TErrorEvent;
      var ErrorCode: Integer); virtual;
    procedure HandleSocketMessage(ASocket: TSocket; AEvent, AErrorCode: Word); virtual;
    procedure DoSetAsyncStyles; virtual;
    property Handle: HWND read FHandle;
  public
    constructor Create(ASocket: TSocket);
    destructor Destroy; override;
    procedure Close; virtual;
    procedure Lock;
    procedure Unlock;
    function SendBuf(var Buf; Count: Integer): Integer;
    function SendText(const S: string): Integer;
    function ReceiveBuf(var Buf; Count: Integer): Integer;
    function ReceiveLength: Integer;
    function ReceiveText: string;
    property SocketHandle: TSocket read FSocket;
    property Connected: Boolean read FConnected;
    property Data: Pointer read FData write FData;
    property LocalAddress: string read GetLocalAddress;
    property LocalHost: string read GetLocalHost;
    property LocalPort: Integer read GetLocalPort;
    property LocalAddr: WinSock.TSockAddrIn read GetLocalAddr;
    property RemoteAddress: string read GetRemoteAddress;
    property RemoteHost: string read GetRemoteHost;
    property RemotePort: Integer read GetRemotePort;
    property RemoteAddr: WinSock.TSockAddrIn read GetRemoteAddr;
    property ASyncStyles: TAsyncStyles read FAsyncStyles write SetAsyncStyles;
    property OnSocketEvent: TSocketEventEvent read FOnSocketEvent write FOnSocketEvent;
    property OnErrorEvent: TSocketErrorEvent read FOnErrorEvent write FOnErrorEvent;
  end;

  TClientWinSocket = class(TCustomWinSocket)
  private
    FClientType: TClientType;
    FConnecting: Boolean;
    procedure SetClientType(Value: TClientType);
  protected
    procedure HandleSocketMessage(ASocket: TSocket; AEvent, AErrorCode: Word); override;
  public
    constructor Create(ASocket: TSocket);
    procedure Open(const AHost, AAddress, AService: string; APort: Word;
      ClientType: TClientType);
    procedure Close; override;
    property ClientType: TClientType read FClientType write SetClientType;
    property Connecting: Boolean read FConnecting;
  end;

  TServerClientWinSocket = class(TCustomWinSocket)
  private
    FServerWinSocket: TServerWinSocket;
    FInDispatch: Integer;
    FPendingFree: Boolean;
  public
    constructor Create(ASocket: TSocket; ServerWinSocket: TServerWinSocket);
    destructor Destroy; override;
    procedure Close; override;
    property ServerWinSocket: TServerWinSocket read FServerWinSocket;
  end;

  TServerWinSocket = class(TCustomWinSocket)
  private
    FServerType: TServerType;
    FConnections: TList;
    FThreadCacheSize: Integer;
    FOnGetSocket: TGetSocketEvent;
    FOnClientConnect: TSocketNotifyEvent;
    FOnClientDisconnect: TSocketNotifyEvent;
    FOnClientRead: TSocketNotifyEvent;
    FOnClientWrite: TSocketNotifyEvent;
    FOnClientError: TSocketErrorEvent;
    function GetActiveConnections: Integer;
    function GetConnections(Index: Integer): TCustomWinSocket;
    function FindClientByHandle(ASocket: TSocket): TServerClientWinSocket;
  protected
    procedure AddClient(AClient: TServerClientWinSocket);
    procedure RemoveClient(AClient: TServerClientWinSocket);
    procedure ClientEvent(Sender: TObject; Socket: TCustomWinSocket;
      SocketEvent: TSocketEvent);
    procedure ClientError(Sender: TObject; Socket: TCustomWinSocket;
      ErrorEvent: TErrorEvent; var ErrorCode: Integer);
    procedure HandleSocketMessage(ASocket: TSocket; AEvent, AErrorCode: Word); override;
    function GetClientSocket(Socket: TSocket): TServerClientWinSocket; virtual;
  public
    constructor Create(ASocket: TSocket);
    destructor Destroy; override;
    procedure Listen(const AHost, AAddress, AService: string; APort: Word;
      QueueSize: Integer = 5);
    procedure Close; override;
    property ActiveConnections: Integer read GetActiveConnections;
    property Connections[Index: Integer]: TCustomWinSocket read GetConnections;
    property ServerType: TServerType read FServerType write FServerType;
    property ThreadCacheSize: Integer read FThreadCacheSize write FThreadCacheSize;
    property OnGetSocket: TGetSocketEvent read FOnGetSocket write FOnGetSocket;
    property OnClientConnect: TSocketNotifyEvent read FOnClientConnect write FOnClientConnect;
    property OnClientDisconnect: TSocketNotifyEvent read FOnClientDisconnect write FOnClientDisconnect;
    property OnClientRead: TSocketNotifyEvent read FOnClientRead write FOnClientRead;
    property OnClientWrite: TSocketNotifyEvent read FOnClientWrite write FOnClientWrite;
    property OnClientError: TSocketErrorEvent read FOnClientError write FOnClientError;
  end;

  TAbstractSocket = class(TComponent)
  private
    FActive: Boolean;
    FPort: Integer;
    FAddress: string;
    FHost: string;
    FService: string;
    procedure DoEvent(Sender: TObject; Socket: TCustomWinSocket;
      SocketEvent: TSocketEvent);
    procedure DoError(Sender: TObject; Socket: TCustomWinSocket;
      ErrorEvent: TErrorEvent; var ErrorCode: Integer);
  protected
    procedure Event(Socket: TCustomWinSocket; SocketEvent: TSocketEvent); virtual; abstract;
    procedure Error(Socket: TCustomWinSocket; ErrorEvent: TErrorEvent;
      var ErrorCode: Integer); virtual; abstract;
    procedure DoActivate(Value: Boolean); virtual; abstract;
    procedure InitSocket(Socket: TCustomWinSocket);
    function GetActive: Boolean; virtual;
    procedure SetActive(Value: Boolean); virtual;
    procedure SetAddress(const Value: string);
    procedure SetHost(const Value: string);
    procedure SetPort(Value: Integer);
    procedure SetService(const Value: string);
    property Active: Boolean read GetActive write SetActive;
    property Address: string read FAddress write SetAddress;
    property Host: string read FHost write SetHost;
    property Port: Integer read FPort write SetPort;
    property Service: string read FService write SetService;
  public
    procedure Open;
    procedure Close;
  end;

  TCustomSocket = class(TAbstractSocket)
  private
    FOnLookup: TSocketNotifyEvent;
    FOnConnect: TSocketNotifyEvent;
    FOnConnecting: TSocketNotifyEvent;
    FOnDisconnect: TSocketNotifyEvent;
    FOnListen: TSocketNotifyEvent;
    FOnAccept: TSocketNotifyEvent;
    FOnWrite: TSocketNotifyEvent;
    FOnRead: TSocketNotifyEvent;
    FOnError: TSocketErrorEvent;
  protected
    procedure Event(Socket: TCustomWinSocket; SocketEvent: TSocketEvent); override;
    procedure Error(Socket: TCustomWinSocket; ErrorEvent: TErrorEvent;
      var ErrorCode: Integer); override;
    property OnLookup: TSocketNotifyEvent read FOnLookup write FOnLookup;
    property OnConnecting: TSocketNotifyEvent read FOnConnecting write FOnConnecting;
    property OnConnect: TSocketNotifyEvent read FOnConnect write FOnConnect;
    property OnDisconnect: TSocketNotifyEvent read FOnDisconnect write FOnDisconnect;
    property OnListen: TSocketNotifyEvent read FOnListen write FOnListen;
    property OnAccept: TSocketNotifyEvent read FOnAccept write FOnAccept;
    property OnWrite: TSocketNotifyEvent read FOnWrite write FOnWrite;
    property OnRead: TSocketNotifyEvent read FOnRead write FOnRead;
    property OnError: TSocketErrorEvent read FOnError write FOnError;
  end;

  TClientSocket = class(TCustomSocket)
  private
    FClientSocket: TClientWinSocket;
    function GetClientType: TClientType;
    procedure SetClientType(Value: TClientType);
  protected
    function GetActive: Boolean; override;
    procedure DoActivate(Value: Boolean); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    property Socket: TClientWinSocket read FClientSocket;
    property Active;
    property Address;
    property ClientType: TClientType read GetClientType write SetClientType;
    property Host;
    property Port;
    property Service;
    property OnLookup;
    property OnConnecting;
    property OnConnect;
    property OnDisconnect;
    property OnRead;
    property OnWrite;
    property OnError;
  end;

  TCustomServerSocket = class(TCustomSocket)
  protected
    FServerSocket: TServerWinSocket;
    function GetServerType: TServerType;
    procedure SetServerType(Value: TServerType);
    function GetThreadCacheSize: Integer;
    procedure SetThreadCacheSize(Value: Integer);
    function GetOnGetSocket: TGetSocketEvent;
    procedure SetOnGetSocket(Value: TGetSocketEvent);
    function GetOnClientEvent(Index: Integer): TSocketNotifyEvent;
    procedure SetOnClientEvent(Index: Integer; Value: TSocketNotifyEvent);
    function GetOnClientError: TSocketErrorEvent;
    procedure SetOnClientError(Value: TSocketErrorEvent);
    function GetActive: Boolean; override;
    procedure DoActivate(Value: Boolean); override;
    property ServerType: TServerType read GetServerType write SetServerType;
    property ThreadCacheSize: Integer read GetThreadCacheSize write SetThreadCacheSize;
    property OnGetSocket: TGetSocketEvent read GetOnGetSocket write SetOnGetSocket;
    property OnClientConnect: TSocketNotifyEvent index 2 read GetOnClientEvent write SetOnClientEvent;
    property OnClientDisconnect: TSocketNotifyEvent index 3 read GetOnClientEvent write SetOnClientEvent;
    property OnClientRead: TSocketNotifyEvent index 0 read GetOnClientEvent write SetOnClientEvent;
    property OnClientWrite: TSocketNotifyEvent index 1 read GetOnClientEvent write SetOnClientEvent;
    property OnClientError: TSocketErrorEvent read GetOnClientError write SetOnClientError;
  public
    destructor Destroy; override;
  end;

  TServerSocket = class(TCustomServerSocket)
  public
    constructor Create(AOwner: TComponent); override;
    property Socket: TServerWinSocket read FServerSocket;
    property Active;
    property Address;
    property Port;
    property Service;
    property ServerType;
    property ThreadCacheSize;
    property OnListen;
    property OnAccept;
    property OnGetSocket;
    property OnClientConnect;
    property OnClientDisconnect;
    property OnClientRead;
    property OnClientWrite;
    property OnClientError;
  end;

implementation

uses
  WinSock2;

const
  SOCKET_WND_CLASS = 'CossacksScktCompHiddenWnd';
  HWND_MESSAGE_VAL = HWND(-3);

var
  WSAInitialized: Boolean = False;
  SocketWndClassRegistered: Boolean = False;
  SocketWndClassLock: TRTLCriticalSection;

function SockAddr2To1(const Src: WinSock2.TSockAddrIn): WinSock.TSockAddrIn;
begin
  FillChar(Result, SizeOf(Result), 0);
  Result.sin_family := SmallInt(Src.sin_family);
  Result.sin_port := Src.sin_port;
  Result.sin_addr.S_addr := Src.sin_addr.S_addr;
end;

function SockAddr1To2(const Src: WinSock.TSockAddrIn): WinSock2.TSockAddrIn;
begin
  FillChar(Result, SizeOf(Result), 0);
  Result.sin_family := Word(Src.sin_family);
  Result.sin_port := Src.sin_port;
  Result.sin_addr.S_addr := Src.sin_addr.S_addr;
end;

function AsyncStylesToMask(Styles: TAsyncStyles): LongInt;
begin
  Result := 0;
  if asRead in Styles then Result := Result or WinSock2.FD_READ;
  if asWrite in Styles then Result := Result or WinSock2.FD_WRITE;
  if asOOB in Styles then Result := Result or WinSock2.FD_OOB;
  if asAccept in Styles then Result := Result or WinSock2.FD_ACCEPT;
  if asConnect in Styles then Result := Result or WinSock2.FD_CONNECT;
  if asClose in Styles then Result := Result or WinSock2.FD_CLOSE;
end;

function ResolveSockAddr(const AHost, AAddress, AService: string; APort: Word;
  out Addr: WinSock2.TSockAddrIn; out ErrCode: Integer): Boolean;
var
  Target: string;
  IPAddr: WinSock2.u_long;
  HostEnt: WinSock2.PHostEnt;
  ServEnt: WinSock2.PServEnt;
begin
  Result := False;
  ErrCode := 0;
  FillChar(Addr, SizeOf(Addr), 0);
  Addr.sin_family := WinSock2.AF_INET;

  if (APort = 0) and (AService <> '') then
  begin
    ServEnt := WinSock2.getservbyname(PAnsiChar(AService), 'tcp');
    if ServEnt <> nil then
      Addr.sin_port := Word(ServEnt^.s_port);
  end
  else
    Addr.sin_port := WinSock2.htons(APort);

  if AAddress <> '' then
    Target := AAddress
  else
    Target := AHost;

  if Target = '' then
  begin
    Addr.sin_addr.S_addr := WinSock2.INADDR_ANY;
    Result := True;
    Exit;
  end;

  if Target = '255.255.255.255' then
  begin
    Addr.sin_addr.S_addr := WinSock2.INADDR_BROADCAST;
    Result := True;
    Exit;
  end;

  IPAddr := WinSock2.inet_addr(PAnsiChar(Target));
  if IPAddr <> WinSock2.INADDR_NONE then
  begin
    Addr.sin_addr.S_addr := IPAddr;
    Result := True;
    Exit;
  end;

  HostEnt := WinSock2.gethostbyname(PAnsiChar(Target));
  if (HostEnt <> nil) and (HostEnt^.h_addr_list <> nil) and (HostEnt^.h_addr_list^ <> nil) then
  begin
    Move(HostEnt^.h_addr_list^^, Addr.sin_addr.S_addr, SizeOf(Addr.sin_addr.S_addr));
    Result := True;
    Exit;
  end;

  ErrCode := WinSock2.WSAGetLastError;
  if ErrCode = 0 then
    ErrCode := WinSock2.WSAHOST_NOT_FOUND;
end;

function SocketWndProc(hWnd: HWND; uMsg: UINT; wParam: WPARAM; lParam: LPARAM): LRESULT; stdcall;
var
  SockObj: TCustomWinSocket;
begin
  if uMsg = CM_SOCKETMESSAGE then
  begin
    SockObj := TCustomWinSocket(Pointer(GetWindowLongPtr(hWnd, GWLP_USERDATA)));
    if SockObj <> nil then
    begin
      try
        SockObj.HandleSocketMessage(
          TSocket(wParam),
          WinSock2.WSAGetSelectEvent(LongInt(lParam)),
          WinSock2.WSAGetSelectError(LongInt(lParam))
        );
      except
        { Keep Win32 message dispatch alive if a callback raises }
      end;
    end;
    Result := 0;
  end
  else
    Result := DefWindowProcA(hWnd, uMsg, wParam, lParam);
end;

procedure EnsureSocketWndClass;
var
  WC: TWndClassA;
begin
  EnterCriticalSection(SocketWndClassLock);
  try
    if not SocketWndClassRegistered then
    begin
      FillChar(WC, SizeOf(WC), 0);
      WC.lpfnWndProc := @SocketWndProc;
      WC.hInstance := HInstance;
      WC.lpszClassName := SOCKET_WND_CLASS;
      if (RegisterClassA(WC) <> 0) or (GetLastError = ERROR_CLASS_ALREADY_EXISTS) then
        SocketWndClassRegistered := True;
    end;
  finally
    LeaveCriticalSection(SocketWndClassLock);
  end;
end;

{ TCustomWinSocket }

constructor TCustomWinSocket.Create(ASocket: TSocket);
begin
  inherited Create;
  FLock := TCriticalSection.Create;
  FSocket := ASocket;
  FConnected := (ASocket <> WinSock.INVALID_SOCKET);
  FData := nil;
  FHandle := 0;
  FAsyncStyles := [asRead, asWrite, asConnect, asClose];
  FillChar(FLocalAddr, SizeOf(FLocalAddr), 0);
  FillChar(FRemoteAddr, SizeOf(FRemoteAddr), 0);
  if FConnected then
    UpdateAddresses;
end;

destructor TCustomWinSocket.Destroy;
begin
  Close;
  DestroyWindowHandle;
  FLock.Free;
  inherited Destroy;
end;

procedure TCustomWinSocket.EnsureWindow;
begin
  if FHandle <> 0 then
    Exit;
  EnsureSocketWndClass;
  FHandle := CreateWindowExA(0, SOCKET_WND_CLASS, '', 0, 0, 0, 0, 0,
    HWND_MESSAGE_VAL, 0, HInstance, nil);
  if FHandle = 0 then
    FHandle := CreateWindowExA(0, SOCKET_WND_CLASS, '', 0, 0, 0, 0, 0,
      0, 0, HInstance, nil);
  if FHandle <> 0 then
    SetWindowLongPtr(FHandle, GWLP_USERDATA, LONG_PTR(Self));
end;

procedure TCustomWinSocket.DestroyWindowHandle;
begin
  if FHandle <> 0 then
  begin
    SetWindowLongPtr(FHandle, GWLP_USERDATA, 0);
    DestroyWindow(FHandle);
    FHandle := 0;
  end;
end;

procedure TCustomWinSocket.UpdateAddresses;
var
  Addr2: WinSock2.TSockAddrIn;
  Len: LongInt;
begin
  if FSocket = WinSock.INVALID_SOCKET then
    Exit;

  FillChar(Addr2, SizeOf(Addr2), 0);
  Len := SizeOf(Addr2);
  if WinSock2.getsockname(FSocket, Addr2, Len) = 0 then
    FLocalAddr := SockAddr2To1(Addr2);

  FillChar(Addr2, SizeOf(Addr2), 0);
  Len := SizeOf(Addr2);
  if WinSock2.getpeername(FSocket, Addr2, Len) = 0 then
    FRemoteAddr := SockAddr2To1(Addr2);
end;

procedure TCustomWinSocket.Event(Socket: TCustomWinSocket; SocketEvent: TSocketEvent);
begin
  if Assigned(FOnSocketEvent) then
    FOnSocketEvent(Self, Socket, SocketEvent);
end;

procedure TCustomWinSocket.Error(Socket: TCustomWinSocket; ErrorEvent: TErrorEvent;
  var ErrorCode: Integer);
begin
  if Assigned(FOnErrorEvent) then
    FOnErrorEvent(Self, Socket, ErrorEvent, ErrorCode);
end;

procedure TCustomWinSocket.HandleSocketMessage(ASocket: TSocket; AEvent, AErrorCode: Word);
begin
  { Overridden in client and server subclasses }
end;

procedure TCustomWinSocket.DoSetAsyncStyles;
begin
  if (FSocket <> WinSock.INVALID_SOCKET) and (FHandle <> 0) then
    WinSock2.WSAAsyncSelect(FSocket, FHandle, CM_SOCKETMESSAGE, AsyncStylesToMask(FAsyncStyles));
end;

procedure TCustomWinSocket.SetAsyncStyles(Value: TAsyncStyles);
begin
  if Value <> FAsyncStyles then
  begin
    FAsyncStyles := Value;
    if FSocket <> WinSock.INVALID_SOCKET then
      DoSetAsyncStyles;
  end;
end;

procedure TCustomWinSocket.Close;
var
  OldSock: TSocket;
  WasConnected: Boolean;
begin
  Lock;
  try
    OldSock := FSocket;
    WasConnected := FConnected;
    if OldSock = WinSock.INVALID_SOCKET then
      Exit;
    FSocket := WinSock.INVALID_SOCKET;
    FConnected := False;
  finally
    Unlock;
  end;

  if FHandle <> 0 then
    WinSock2.WSAAsyncSelect(OldSock, FHandle, 0, 0);
  WinSock2.closesocket(OldSock);

  if WasConnected then
    Event(Self, seDisconnect);
end;

procedure TCustomWinSocket.Lock;
begin
  if FLock <> nil then
    FLock.Acquire;
end;

procedure TCustomWinSocket.Unlock;
begin
  if FLock <> nil then
    FLock.Release;
end;

function TCustomWinSocket.SendBuf(var Buf; Count: Integer): Integer;
var
  Err: Integer;
  WriteSet: WinSock2.TFDSet;
  TV: WinSock2.TTimeVal;
  Sock: TSocket;
begin
  Result := -1;
  if Count <= 0 then
  begin
    Result := 0;
    Exit;
  end;

  Lock;
  try
    Sock := FSocket;
    if (not FConnected) or (Sock = WinSock.INVALID_SOCKET) then
      Exit;
    Result := WinSock2.send(Sock, Buf, Count, 0);
  finally
    Unlock;
  end;

  if Result = WinSock2.SOCKET_ERROR then
  begin
    Err := WinSock2.WSAGetLastError;
    if Err = WinSock2.WSAEWOULDBLOCK then
    begin
      { Briefly wait for send buffer space so non-blocking spin-loops do not burn CPU }
      WinSock2.FD_ZERO(WriteSet);
      WinSock2.FD_SET(Sock, WriteSet);
      TV.tv_sec := 0;
      TV.tv_usec := 5000;
      WinSock2.select(0, nil, @WriteSet, nil, @TV);
      Result := -1;
      Exit;
    end;

    Error(Self, eeSend, Err);
    { Ensure send loops checking Socket.Connected terminate on fatal send failure }
    if (Err = WinSock2.WSAECONNRESET) or (Err = WinSock2.WSAECONNABORTED) or
       (Err = WinSock2.WSAENOTCONN) or (Err = WinSock2.WSAENETRESET) or
       (Err = WinSock2.WSAESHUTDOWN) or (Err = WinSock2.WSAENOTSOCK) or
       (Err <> 0) then
      Close;
    Result := -1;
  end;
end;

function TCustomWinSocket.SendText(const S: string): Integer;
begin
  if Length(S) = 0 then
    Result := 0
  else
    Result := SendBuf(Pointer(S)^, Length(S));
end;

function TCustomWinSocket.ReceiveLength: Integer;
var
  Avail: WinSock2.u_long;
begin
  Result := 0;
  if FSocket = WinSock.INVALID_SOCKET then
    Exit;
  Avail := 0;
  if WinSock2.ioctlsocket(FSocket, LongInt(WinSock2.FIONREAD), Avail) = 0 then
    Result := Integer(Avail);
end;

function TCustomWinSocket.ReceiveBuf(var Buf; Count: Integer): Integer;
var
  Err: Integer;
  Sock: TSocket;
begin
  if Count = -1 then
  begin
    Result := ReceiveLength;
    Exit;
  end;
  if Count <= 0 then
  begin
    Result := 0;
    Exit;
  end;

  Lock;
  try
    Sock := FSocket;
    if (not FConnected) or (Sock = WinSock.INVALID_SOCKET) then
    begin
      Result := -1;
      Exit;
    end;
    Result := WinSock2.recv(Sock, Buf, Count, 0);
  finally
    Unlock;
  end;

  if Result = 0 then
  begin
    { Peer closed connection gracefully }
    Close;
    Exit;
  end;

  if Result = WinSock2.SOCKET_ERROR then
  begin
    Err := WinSock2.WSAGetLastError;
    if Err = WinSock2.WSAEWOULDBLOCK then
    begin
      Result := -1;
      Exit;
    end;
    Error(Self, eeReceive, Err);
    if (Err = WinSock2.WSAECONNRESET) or (Err = WinSock2.WSAECONNABORTED) or
       (Err = WinSock2.WSAENOTCONN) or (Err = WinSock2.WSAENETRESET) or
       (Err = WinSock2.WSAENOTSOCK) or (Err <> 0) then
      Close;
    Result := -1;
  end;
end;

function TCustomWinSocket.ReceiveText: string;
var
  Len, Got: Integer;
begin
  Result := '';
  Len := ReceiveLength;
  if Len > 0 then
  begin
    SetLength(Result, Len);
    Got := ReceiveBuf(Result[1], Len);
    if Got > 0 then
      SetLength(Result, Got)
    else
      Result := '';
  end;
end;

function TCustomWinSocket.GetLocalAddr: WinSock.TSockAddrIn;
begin
  if (FLocalAddr.sin_family = 0) and (FSocket <> WinSock.INVALID_SOCKET) then
    UpdateAddresses;
  Result := FLocalAddr;
end;

function TCustomWinSocket.GetRemoteAddr: WinSock.TSockAddrIn;
begin
  if (FRemoteAddr.sin_family = 0) and (FSocket <> WinSock.INVALID_SOCKET) then
    UpdateAddresses;
  Result := FRemoteAddr;
end;

function TCustomWinSocket.GetLocalAddress: string;
var
  Addr: WinSock2.TSockAddrIn;
  P: PAnsiChar;
begin
  Addr := SockAddr1To2(GetLocalAddr);
  P := WinSock2.inet_ntoa(Addr.sin_addr);
  if P <> nil then
    Result := string(P)
  else
    Result := '';
end;

function TCustomWinSocket.GetLocalHost: string;
var
  Buf: array[0..255] of AnsiChar;
begin
  FillChar(Buf, SizeOf(Buf), 0);
  if WinSock2.gethostname(@Buf[0], SizeOf(Buf) - 1) = 0 then
    Result := string(PAnsiChar(@Buf[0]))
  else
    Result := GetLocalAddress;
end;

function TCustomWinSocket.GetLocalPort: Integer;
begin
  Result := WinSock2.ntohs(GetLocalAddr.sin_port);
end;

function TCustomWinSocket.GetRemoteAddress: string;
var
  Addr: WinSock2.TSockAddrIn;
  P: PAnsiChar;
begin
  Addr := SockAddr1To2(GetRemoteAddr);
  P := WinSock2.inet_ntoa(Addr.sin_addr);
  if P <> nil then
    Result := string(P)
  else
    Result := '';
end;

function TCustomWinSocket.GetRemoteHost: string;
var
  Addr: WinSock2.TSockAddrIn;
  HE: WinSock2.PHostEnt;
begin
  Addr := SockAddr1To2(GetRemoteAddr);
  HE := WinSock2.gethostbyaddr(@Addr.sin_addr, SizeOf(Addr.sin_addr), WinSock2.AF_INET);
  if (HE <> nil) and (HE^.h_name <> nil) then
    Result := string(HE^.h_name)
  else
    Result := GetRemoteAddress;
end;

function TCustomWinSocket.GetRemotePort: Integer;
begin
  Result := WinSock2.ntohs(GetRemoteAddr.sin_port);
end;

{ TClientWinSocket }

constructor TClientWinSocket.Create(ASocket: TSocket);
begin
  inherited Create(ASocket);
  FClientType := ctNonBlocking;
  FConnecting := False;
end;

procedure TClientWinSocket.SetClientType(Value: TClientType);
var
  NonBlock: WinSock2.u_long;
begin
  if Value <> FClientType then
  begin
    FClientType := Value;
    if FSocket <> WinSock.INVALID_SOCKET then
    begin
      if FClientType = ctNonBlocking then
      begin
        EnsureWindow;
        DoSetAsyncStyles;
      end
      else
      begin
        if FHandle <> 0 then
          WinSock2.WSAAsyncSelect(FSocket, FHandle, 0, 0);
        NonBlock := 0;
        WinSock2.ioctlsocket(FSocket, LongInt(WinSock2.FIONBIO), NonBlock);
      end;
    end;
  end;
end;

procedure TClientWinSocket.Open(const AHost, AAddress, AService: string;
  APort: Word; ClientType: TClientType);
var
  TargetAddr: WinSock2.TSockAddrIn;
  Err, Res: Integer;
begin
  Close;
  FClientType := ClientType;

  Event(Self, seLookup);
  if not ResolveSockAddr(AHost, AAddress, AService, APort, TargetAddr, Err) then
  begin
    Error(Self, eeLookup, Err);
    if Err <> 0 then
      raise ESocketError.CreateFmt('Socket lookup failed (error %d)', [Err]);
    Exit;
  end;

  FSocket := WinSock2.socket(WinSock2.AF_INET, WinSock2.SOCK_STREAM, WinSock2.IPPROTO_TCP);
  if FSocket = WinSock.INVALID_SOCKET then
  begin
    Err := WinSock2.WSAGetLastError;
    Error(Self, eeGeneral, Err);
    if Err <> 0 then
      raise ESocketError.CreateFmt('Socket creation failed (error %d)', [Err]);
    Exit;
  end;

  FRemoteAddr := SockAddr2To1(TargetAddr);

  if FClientType = ctNonBlocking then
  begin
    EnsureWindow;
    FAsyncStyles := [asRead, asWrite, asConnect, asClose];
    if WinSock2.WSAAsyncSelect(FSocket, FHandle, CM_SOCKETMESSAGE,
      AsyncStylesToMask(FAsyncStyles)) = WinSock2.SOCKET_ERROR then
    begin
      Err := WinSock2.WSAGetLastError;
      Close;
      Error(Self, eeConnect, Err);
      if Err <> 0 then
        raise ESocketError.CreateFmt('WSAAsyncSelect failed (error %d)', [Err]);
      Exit;
    end;
  end;

  Event(Self, seConnecting);
  FConnecting := True;
  Res := WinSock2.connect(FSocket, @TargetAddr, SizeOf(TargetAddr));
  if Res = 0 then
  begin
    FConnecting := False;
    FConnected := True;
    UpdateAddresses;
    Event(Self, seConnect);
  end
  else
  begin
    Err := WinSock2.WSAGetLastError;
    if (FClientType = ctNonBlocking) and (Err = WinSock2.WSAEWOULDBLOCK) then
    begin
      { Async connect in progress; FD_CONNECT will complete it }
      Exit;
    end;
    FConnecting := False;
    Close;
    Error(Self, eeConnect, Err);
    if Err <> 0 then
      raise ESocketError.CreateFmt('Socket connect failed (error %d)', [Err]);
  end;
end;

procedure TClientWinSocket.Close;
begin
  FConnecting := False;
  inherited Close;
end;

procedure TClientWinSocket.HandleSocketMessage(ASocket: TSocket; AEvent, AErrorCode: Word);
var
  Err: Integer;
begin
  if (ASocket <> FSocket) or (FSocket = WinSock.INVALID_SOCKET) then
    Exit;

  case AEvent of
    WinSock2.FD_CONNECT:
      begin
        FConnecting := False;
        if AErrorCode <> 0 then
        begin
          Err := Integer(AErrorCode);
          Close;
          Error(Self, eeConnect, Err);
        end
        else
        begin
          FConnected := True;
          UpdateAddresses;
          Event(Self, seConnect);
        end;
      end;

    WinSock2.FD_READ:
      begin
        if AErrorCode <> 0 then
        begin
          Err := Integer(AErrorCode);
          Error(Self, eeReceive, Err);
        end
        else if FConnected then
          Event(Self, seRead);
      end;

    WinSock2.FD_WRITE:
      begin
        if AErrorCode <> 0 then
        begin
          Err := Integer(AErrorCode);
          Error(Self, eeSend, Err);
        end
        else if FConnected then
          Event(Self, seWrite);
      end;

    WinSock2.FD_CLOSE:
      begin
        if AErrorCode <> 0 then
        begin
          Err := Integer(AErrorCode);
          Error(Self, eeDisconnect, Err);
        end;
        if (FSocket <> WinSock.INVALID_SOCKET) and FConnected and (ReceiveLength > 0) then
          Event(Self, seRead);
        if FSocket <> WinSock.INVALID_SOCKET then
          Close;
      end;
  end;
end;

{ TServerClientWinSocket }

constructor TServerClientWinSocket.Create(ASocket: TSocket;
  ServerWinSocket: TServerWinSocket);
begin
  inherited Create(ASocket);
  FServerWinSocket := ServerWinSocket;
  FInDispatch := 0;
  FPendingFree := False;
  if FServerWinSocket <> nil then
  begin
    OnSocketEvent := FServerWinSocket.ClientEvent;
    OnErrorEvent := FServerWinSocket.ClientError;
    FServerWinSocket.AddClient(Self);
  end;
end;

destructor TServerClientWinSocket.Destroy;
begin
  if FServerWinSocket <> nil then
    FServerWinSocket.RemoveClient(Self);
  inherited Destroy;
end;

procedure TServerClientWinSocket.Close;
var
  Server: TServerWinSocket;
  ShouldFree: Boolean;
begin
  Server := FServerWinSocket;
  if FSocket = WinSock.INVALID_SOCKET then
    Exit;

  if (Server <> nil) and (Server.Handle <> 0) then
    WinSock2.WSAAsyncSelect(FSocket, Server.Handle, 0, 0);

  if Server <> nil then
    Server.RemoveClient(Self);
  FServerWinSocket := nil;

  inherited Close;

  ShouldFree := (FInDispatch = 0);
  if ShouldFree then
    Free
  else
    FPendingFree := True;
end;

{ TServerWinSocket }

constructor TServerWinSocket.Create(ASocket: TSocket);
begin
  inherited Create(ASocket);
  FConnections := TList.Create;
  FServerType := stNonBlocking;
  FThreadCacheSize := 10;
end;

destructor TServerWinSocket.Destroy;
begin
  Close;
  FreeAndNil(FConnections);
  inherited Destroy;
end;

function TServerWinSocket.GetActiveConnections: Integer;
begin
  Result := FConnections.Count;
end;

function TServerWinSocket.GetConnections(Index: Integer): TCustomWinSocket;
begin
  Result := TCustomWinSocket(FConnections[Index]);
end;

function TServerWinSocket.FindClientByHandle(ASocket: TSocket): TServerClientWinSocket;
var
  I: Integer;
  Client: TServerClientWinSocket;
begin
  Result := nil;
  for I := 0 to FConnections.Count - 1 do
  begin
    Client := TServerClientWinSocket(FConnections[I]);
    if Client.SocketHandle = ASocket then
    begin
      Result := Client;
      Exit;
    end;
  end;
end;

procedure TServerWinSocket.AddClient(AClient: TServerClientWinSocket);
begin
  if FConnections.IndexOf(AClient) < 0 then
    FConnections.Add(AClient);
end;

procedure TServerWinSocket.RemoveClient(AClient: TServerClientWinSocket);
begin
  FConnections.Remove(AClient);
end;

procedure TServerWinSocket.ClientEvent(Sender: TObject; Socket: TCustomWinSocket;
  SocketEvent: TSocketEvent);
begin
  case SocketEvent of
    seConnect:
      if Assigned(FOnClientConnect) then
        FOnClientConnect(Self, Socket);
    seDisconnect:
      if Assigned(FOnClientDisconnect) then
        FOnClientDisconnect(Self, Socket);
    seRead:
      if Assigned(FOnClientRead) then
        FOnClientRead(Self, Socket);
    seWrite:
      if Assigned(FOnClientWrite) then
        FOnClientWrite(Self, Socket);
  end;
end;

procedure TServerWinSocket.ClientError(Sender: TObject; Socket: TCustomWinSocket;
  ErrorEvent: TErrorEvent; var ErrorCode: Integer);
begin
  if Assigned(FOnClientError) then
    FOnClientError(Self, Socket, ErrorEvent, ErrorCode);
end;

function TServerWinSocket.GetClientSocket(Socket: TSocket): TServerClientWinSocket;
begin
  Result := nil;
  if Assigned(FOnGetSocket) then
    FOnGetSocket(Self, Socket, Result);
  if Result = nil then
    Result := TServerClientWinSocket.Create(Socket, Self);
end;

procedure TServerWinSocket.Listen(const AHost, AAddress, AService: string;
  APort: Word; QueueSize: Integer);
var
  BindAddr: WinSock2.TSockAddrIn;
  ReuseVal: LongInt;
  Err: Integer;
begin
  Close;

  if not ResolveSockAddr(AHost, AAddress, AService, APort, BindAddr, Err) then
  begin
    Error(Self, eeLookup, Err);
    if Err <> 0 then
      raise ESocketError.CreateFmt('Server socket lookup failed (error %d)', [Err]);
    Exit;
  end;

  FSocket := WinSock2.socket(WinSock2.AF_INET, WinSock2.SOCK_STREAM, WinSock2.IPPROTO_TCP);
  if FSocket = WinSock.INVALID_SOCKET then
  begin
    Err := WinSock2.WSAGetLastError;
    Error(Self, eeGeneral, Err);
    if Err <> 0 then
      raise ESocketError.CreateFmt('Server socket creation failed (error %d)', [Err]);
    Exit;
  end;

  ReuseVal := 1;
  WinSock2.setsockopt(FSocket, WinSock2.SOL_SOCKET, WinSock2.SO_REUSEADDR,
    PAnsiChar(@ReuseVal), SizeOf(ReuseVal));

  if WinSock2.bind(FSocket, @BindAddr, SizeOf(BindAddr)) = WinSock2.SOCKET_ERROR then
  begin
    Err := WinSock2.WSAGetLastError;
    Close;
    Error(Self, eeGeneral, Err);
    if Err <> 0 then
      raise ESocketError.CreateFmt('Server socket bind failed (error %d)', [Err]);
    Exit;
  end;

  if QueueSize <= 0 then
    QueueSize := WinSock2.SOMAXCONN;
  if WinSock2.listen(FSocket, QueueSize) = WinSock2.SOCKET_ERROR then
  begin
    Err := WinSock2.WSAGetLastError;
    Close;
    Error(Self, eeGeneral, Err);
    if Err <> 0 then
      raise ESocketError.CreateFmt('Server socket listen failed (error %d)', [Err]);
    Exit;
  end;

  EnsureWindow;
  FAsyncStyles := [asAccept, asClose];
  if WinSock2.WSAAsyncSelect(FSocket, FHandle, CM_SOCKETMESSAGE,
    AsyncStylesToMask(FAsyncStyles)) = WinSock2.SOCKET_ERROR then
  begin
    Err := WinSock2.WSAGetLastError;
    Close;
    Error(Self, eeGeneral, Err);
    if Err <> 0 then
      raise ESocketError.CreateFmt('Server WSAAsyncSelect failed (error %d)', [Err]);
    Exit;
  end;

  FConnected := True;
  UpdateAddresses;
  Event(Self, seListen);
end;

procedure TServerWinSocket.Close;
var
  Client: TServerClientWinSocket;
begin
  if FConnections <> nil then
    while FConnections.Count > 0 do
    begin
      Client := TServerClientWinSocket(FConnections[FConnections.Count - 1]);
      Client.Close;
    end;
  inherited Close;
end;

procedure TServerWinSocket.HandleSocketMessage(ASocket: TSocket; AEvent, AErrorCode: Word);
var
  ClientSock: TSocket;
  ClientAddr: WinSock2.TSockAddrIn;
  AddrLen: LongInt;
  Client: TServerClientWinSocket;
  Err: Integer;
begin
  if ASocket = FSocket then
  begin
    if AEvent = WinSock2.FD_ACCEPT then
    begin
      if AErrorCode <> 0 then
      begin
        Err := Integer(AErrorCode);
        Error(Self, eeAccept, Err);
        Exit;
      end;
      while FSocket <> WinSock.INVALID_SOCKET do
      begin
        FillChar(ClientAddr, SizeOf(ClientAddr), 0);
        AddrLen := SizeOf(ClientAddr);
        ClientSock := WinSock2.accept(FSocket, @ClientAddr, @AddrLen);
        if ClientSock = WinSock.INVALID_SOCKET then
          Break;
        Client := GetClientSocket(ClientSock);
        if Client <> nil then
        begin
          Client.FRemoteAddr := SockAddr2To1(ClientAddr);
          Client.UpdateAddresses;
          WinSock2.WSAAsyncSelect(ClientSock, FHandle, CM_SOCKETMESSAGE,
            WinSock2.FD_READ or WinSock2.FD_WRITE or WinSock2.FD_CLOSE);
          Event(Client, seAccept);
          if FConnections.IndexOf(Client) >= 0 then
            Client.Event(Client, seConnect);
        end
        else
          WinSock2.closesocket(ClientSock);
      end;
    end
    else if AEvent = WinSock2.FD_CLOSE then
    begin
      Close;
    end;
    Exit;
  end;

  Client := FindClientByHandle(ASocket);
  if Client = nil then
    Exit;

  Inc(Client.FInDispatch);
  try
    case AEvent of
      WinSock2.FD_READ:
        begin
          if AErrorCode <> 0 then
          begin
            Err := Integer(AErrorCode);
            Client.Error(Client, eeReceive, Err);
          end
          else if Client.Connected then
            Client.Event(Client, seRead);
        end;

      WinSock2.FD_WRITE:
        begin
          if AErrorCode <> 0 then
          begin
            Err := Integer(AErrorCode);
            Client.Error(Client, eeSend, Err);
          end
          else if Client.Connected then
            Client.Event(Client, seWrite);
        end;

      WinSock2.FD_CLOSE:
        begin
          if AErrorCode <> 0 then
          begin
            Err := Integer(AErrorCode);
            Client.Error(Client, eeDisconnect, Err);
          end;
          if (Client.SocketHandle <> WinSock.INVALID_SOCKET) and Client.Connected and
             (Client.ReceiveLength > 0) then
            Client.Event(Client, seRead);
          if Client.SocketHandle <> WinSock.INVALID_SOCKET then
            Client.Close;
        end;
    end;
  finally
    Dec(Client.FInDispatch);
    if Client.FPendingFree and (Client.FInDispatch = 0) then
      Client.Free;
  end;
end;

{ TAbstractSocket }

procedure TAbstractSocket.DoEvent(Sender: TObject; Socket: TCustomWinSocket;
  SocketEvent: TSocketEvent);
begin
  Event(Socket, SocketEvent);
end;

procedure TAbstractSocket.DoError(Sender: TObject; Socket: TCustomWinSocket;
  ErrorEvent: TErrorEvent; var ErrorCode: Integer);
begin
  Error(Socket, ErrorEvent, ErrorCode);
end;

procedure TAbstractSocket.InitSocket(Socket: TCustomWinSocket);
begin
  Socket.OnSocketEvent := DoEvent;
  Socket.OnErrorEvent := DoError;
end;

function TAbstractSocket.GetActive: Boolean;
begin
  Result := FActive;
end;

procedure TAbstractSocket.SetActive(Value: Boolean);
begin
  if Value <> GetActive then
  begin
    FActive := Value;
    DoActivate(Value);
  end;
end;

procedure TAbstractSocket.SetAddress(const Value: string);
begin
  if Value <> FAddress then
  begin
    if GetActive then
      Close;
    FAddress := Value;
  end;
end;

procedure TAbstractSocket.SetHost(const Value: string);
begin
  if Value <> FHost then
  begin
    if GetActive then
      Close;
    FHost := Value;
  end;
end;

procedure TAbstractSocket.SetPort(Value: Integer);
begin
  if Value <> FPort then
  begin
    if GetActive then
      Close;
    FPort := Value;
  end;
end;

procedure TAbstractSocket.SetService(const Value: string);
begin
  if Value <> FService then
  begin
    if GetActive then
      Close;
    FService := Value;
  end;
end;

procedure TAbstractSocket.Open;
begin
  SetActive(True);
end;

procedure TAbstractSocket.Close;
begin
  SetActive(False);
end;

{ TCustomSocket }

procedure TCustomSocket.Event(Socket: TCustomWinSocket; SocketEvent: TSocketEvent);
begin
  case SocketEvent of
    seLookup: if Assigned(FOnLookup) then FOnLookup(Self, Socket);
    seConnecting: if Assigned(FOnConnecting) then FOnConnecting(Self, Socket);
    seConnect: if Assigned(FOnConnect) then FOnConnect(Self, Socket);
    seDisconnect: if Assigned(FOnDisconnect) then FOnDisconnect(Self, Socket);
    seListen: if Assigned(FOnListen) then FOnListen(Self, Socket);
    seAccept: if Assigned(FOnAccept) then FOnAccept(Self, Socket);
    seWrite: if Assigned(FOnWrite) then FOnWrite(Self, Socket);
    seRead: if Assigned(FOnRead) then FOnRead(Self, Socket);
  end;
end;

procedure TCustomSocket.Error(Socket: TCustomWinSocket; ErrorEvent: TErrorEvent;
  var ErrorCode: Integer);
begin
  if Assigned(FOnError) then
    FOnError(Self, Socket, ErrorEvent, ErrorCode);
end;

{ TClientSocket }

constructor TClientSocket.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FClientSocket := TClientWinSocket.Create(WinSock.INVALID_SOCKET);
  InitSocket(FClientSocket);
end;

destructor TClientSocket.Destroy;
begin
  FClientSocket.Free;
  inherited Destroy;
end;

function TClientSocket.GetClientType: TClientType;
begin
  Result := FClientSocket.ClientType;
end;

procedure TClientSocket.SetClientType(Value: TClientType);
begin
  FClientSocket.ClientType := Value;
end;

function TClientSocket.GetActive: Boolean;
begin
  Result := (FClientSocket <> nil) and
    (FClientSocket.Connected or FClientSocket.Connecting or
     (FClientSocket.SocketHandle <> WinSock.INVALID_SOCKET));
end;

procedure TClientSocket.DoActivate(Value: Boolean);
begin
  if Value then
    FClientSocket.Open(FHost, FAddress, FService, Word(FPort), FClientSocket.ClientType)
  else
    FClientSocket.Close;
end;

{ TCustomServerSocket }

destructor TCustomServerSocket.Destroy;
begin
  FServerSocket.Free;
  inherited Destroy;
end;

function TCustomServerSocket.GetServerType: TServerType;
begin
  Result := FServerSocket.ServerType;
end;

procedure TCustomServerSocket.SetServerType(Value: TServerType);
begin
  FServerSocket.ServerType := Value;
end;

function TCustomServerSocket.GetThreadCacheSize: Integer;
begin
  Result := FServerSocket.ThreadCacheSize;
end;

procedure TCustomServerSocket.SetThreadCacheSize(Value: Integer);
begin
  FServerSocket.ThreadCacheSize := Value;
end;

function TCustomServerSocket.GetOnGetSocket: TGetSocketEvent;
begin
  Result := FServerSocket.OnGetSocket;
end;

procedure TCustomServerSocket.SetOnGetSocket(Value: TGetSocketEvent);
begin
  FServerSocket.OnGetSocket := Value;
end;

function TCustomServerSocket.GetOnClientEvent(Index: Integer): TSocketNotifyEvent;
begin
  case Index of
    0: Result := FServerSocket.OnClientRead;
    1: Result := FServerSocket.OnClientWrite;
    2: Result := FServerSocket.OnClientConnect;
    3: Result := FServerSocket.OnClientDisconnect;
  else
    Result := nil;
  end;
end;

procedure TCustomServerSocket.SetOnClientEvent(Index: Integer; Value: TSocketNotifyEvent);
begin
  case Index of
    0: FServerSocket.OnClientRead := Value;
    1: FServerSocket.OnClientWrite := Value;
    2: FServerSocket.OnClientConnect := Value;
    3: FServerSocket.OnClientDisconnect := Value;
  end;
end;

function TCustomServerSocket.GetOnClientError: TSocketErrorEvent;
begin
  Result := FServerSocket.OnClientError;
end;

procedure TCustomServerSocket.SetOnClientError(Value: TSocketErrorEvent);
begin
  FServerSocket.OnClientError := Value;
end;

function TCustomServerSocket.GetActive: Boolean;
begin
  Result := (FServerSocket <> nil) and FServerSocket.Connected;
end;

procedure TCustomServerSocket.DoActivate(Value: Boolean);
begin
  if Value then
    FServerSocket.Listen(FHost, FAddress, FService, Word(FPort), WinSock2.SOMAXCONN)
  else
    FServerSocket.Close;
end;

{ TServerSocket }

constructor TServerSocket.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FServerSocket := TServerWinSocket.Create(WinSock.INVALID_SOCKET);
  InitSocket(FServerSocket);
end;

var
  StartupData: WinSock2.TWSAData;

initialization
  InitializeCriticalSection(SocketWndClassLock);
  WSAInitialized := (WinSock2.WSAStartup(WinSock2.WINSOCK_VERSION, StartupData) = 0);

finalization
  if WSAInitialized then
  begin
    WinSock2.WSACleanup;
    WSAInitialized := False;
  end;
  DeleteCriticalSection(SocketWndClassLock);

end.
