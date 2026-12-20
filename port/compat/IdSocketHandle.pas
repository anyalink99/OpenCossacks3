unit IdSocketHandle;
{$I oc3.inc}

{ Compat: Indy 9 TIdSocketHandle / TIdSocketHandles on WinSock 2 (UDP use by XLan).
  Native layout notes: +$0C FHandle, +$10 FHandleAllocated, +$14 FIP, +$18 FPeerIP, +$1C FPort, +$20 FPeerPort. }

interface

uses Windows, SysUtils, Classes, WinSock2;

type
  TIdSocketHandle = class(TCollectionItem)
  private
    FHandle: TSocket;
    FHandleAllocated: Boolean;
    FIP: string;
    FPeerIP: string;
    FPort: Integer;
    FPeerPort: Integer;
  public
    constructor Create(ACollection: TCollection); override;
    destructor Destroy; override;
    procedure AllocateSocket(const ASocketType: Integer = SOCK_DGRAM; const AProtocol: Integer = IPPROTO_UDP);
    procedure Bind;
    procedure CloseSocket;
    procedure Reset;
    procedure SetPeer(const AIP: string; const APort: Integer);
    procedure SetSockOpt(ALevel, AOptName: Integer; AOptVal: PAnsiChar; AOptLen: Integer);
    function SendTo(const AIP: string; const APort: Integer; const ABuffer; const ABufferSize: Integer): Integer;
    function RecvFrom(var ABuffer; const ALength, AFlags: Integer; var VIP: string; var VPort: Integer): Integer;
    procedure UpdateBindingLocal;
    property HandleAllocated: Boolean read FHandleAllocated;
    property Handle: TSocket read FHandle;
    property PeerIP: string read FPeerIP;
    property PeerPort: Integer read FPeerPort;
    property IP: string read FIP write FIP;
    property Port: Integer read FPort write FPort;
  end;

  TIdSocketHandles = class(TOwnedCollection)
  private
    FDefaultPort: Integer;
    function GetItem(Index: Integer): TIdSocketHandle;
    procedure SetItem(Index: Integer; const Value: TIdSocketHandle);
  public
    constructor Create(AOwner: TComponent); reintroduce;
    function Add: TIdSocketHandle;
    function BindingByHandle(const AHandle: TSocket): TIdSocketHandle;
    property Items[Index: Integer]: TIdSocketHandle read GetItem write SetItem; default;
    property DefaultPort: Integer read FDefaultPort write FDefaultPort;
  end;

  EIdSocketError = class(Exception);

implementation

var
  WSAData: TWSAData;

procedure CheckSock(R: Integer; const Op: string);
begin
  if R = SOCKET_ERROR then
    raise EIdSocketError.CreateFmt('Socket Error # %d (%s)', [WSAGetLastError, Op]);
end;

constructor TIdSocketHandle.Create(ACollection: TCollection);
begin
  inherited Create(ACollection);
  Reset;
  if ACollection is TIdSocketHandles then
    FPort := TIdSocketHandles(ACollection).DefaultPort;
end;

destructor TIdSocketHandle.Destroy;
begin
  CloseSocket;
  inherited Destroy;
end;

procedure TIdSocketHandle.Reset;
begin
  FHandleAllocated := False;
  FHandle := INVALID_SOCKET;
  FIP := '';
  FPeerIP := '';
  FPort := 0;
  FPeerPort := 0;
end;

procedure TIdSocketHandle.AllocateSocket(const ASocketType, AProtocol: Integer);
begin
  CloseSocket;
  FHandle := WinSock2.socket(PF_INET, ASocketType, AProtocol);
  if FHandle = INVALID_SOCKET then
    raise EIdSocketError.CreateFmt('Socket Error # %d (socket)', [WSAGetLastError]);
  FHandleAllocated := True;
end;

procedure TIdSocketHandle.CloseSocket;
begin
  if FHandleAllocated then
  begin
    FHandleAllocated := False;
    shutdown(FHandle, SD_BOTH);
    WinSock2.closesocket(FHandle);
    FHandle := INVALID_SOCKET;
  end;
end;

procedure TIdSocketHandle.Bind;
var
  Addr: TSockAddrIn;
begin
  FillChar(Addr, SizeOf(Addr), 0);
  Addr.sin_family := AF_INET;
  if FIP = '' then
    Addr.sin_addr.s_addr := INADDR_ANY
  else
    Addr.sin_addr.s_addr := inet_addr(PAnsiChar(AnsiString(FIP)));
  Addr.sin_port := htons(FPort);
  CheckSock(WinSock2.bind(FHandle, @Addr, SizeOf(Addr)), 'bind');
  UpdateBindingLocal;
end;

procedure TIdSocketHandle.UpdateBindingLocal;
var
  Addr: TSockAddrIn;
  Len: Integer;
begin
  Len := SizeOf(Addr);
  if getsockname(FHandle, Addr, Len) = 0 then
  begin
    FIP := string(AnsiString(inet_ntoa(Addr.sin_addr)));
    FPort := ntohs(Addr.sin_port);
  end;
end;

procedure TIdSocketHandle.SetPeer(const AIP: string; const APort: Integer);
begin
  FPeerIP := AIP;
  FPeerPort := APort;
end;

procedure TIdSocketHandle.SetSockOpt(ALevel, AOptName: Integer; AOptVal: PAnsiChar; AOptLen: Integer);
begin
  CheckSock(WinSock2.setsockopt(FHandle, ALevel, AOptName, AOptVal, AOptLen), 'setsockopt');
end;

function TIdSocketHandle.SendTo(const AIP: string; const APort: Integer; const ABuffer;
  const ABufferSize: Integer): Integer;
var
  Addr: TSockAddrIn;
begin
  FillChar(Addr, SizeOf(Addr), 0);
  Addr.sin_family := AF_INET;
  Addr.sin_addr.s_addr := inet_addr(PAnsiChar(AnsiString(AIP)));
  Addr.sin_port := htons(APort);
  Result := WinSock2.sendto(FHandle, @ABuffer, ABufferSize, 0, @Addr, SizeOf(Addr));
  CheckSock(Result, 'sendto');
end;

function TIdSocketHandle.RecvFrom(var ABuffer; const ALength, AFlags: Integer; var VIP: string;
  var VPort: Integer): Integer;
var
  Addr: TSockAddrIn;
  Len: Integer;
begin
  Len := SizeOf(Addr);
  FillChar(Addr, SizeOf(Addr), 0);
  Result := WinSock2.recvfrom(FHandle, ABuffer, ALength, AFlags, Addr, Len);
  VIP := string(AnsiString(inet_ntoa(Addr.sin_addr)));
  VPort := ntohs(Addr.sin_port);
end;

{ TIdSocketHandles }

constructor TIdSocketHandles.Create(AOwner: TComponent);
begin
  inherited Create(AOwner, TIdSocketHandle);
end;

function TIdSocketHandles.Add: TIdSocketHandle;
begin
  Result := TIdSocketHandle(inherited Add);
  Result.Port := DefaultPort;
end;

function TIdSocketHandles.BindingByHandle(const AHandle: TSocket): TIdSocketHandle;
var
  I: Integer;
begin
  Result := nil;
  for I := Count - 1 downto 0 do
    if Items[I].Handle = AHandle then
    begin
      Result := Items[I];
      Exit;
    end;
end;

function TIdSocketHandles.GetItem(Index: Integer): TIdSocketHandle;
begin
  Result := TIdSocketHandle(inherited Items[Index]);
end;

procedure TIdSocketHandles.SetItem(Index: Integer; const Value: TIdSocketHandle);
begin
  inherited SetItem(Index, Value);
end;

initialization
  WSAStartup($0202, WSAData);
finalization
  WSACleanup;
end.
