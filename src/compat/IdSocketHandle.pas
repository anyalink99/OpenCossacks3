{$MODE DELPHI}
{$H+}
unit IdSocketHandle;

{ Win64 FPC compatibility implementation of Indy 9 IdSocketHandle backed by WinSock2. }

interface

uses
  Windows, SysUtils, Classes, WinSock2;

type
  EIdSocketError = class(Exception)
  private
    FLastError: Integer;
  public
    constructor CreateError(const AErr: Integer; const AMsg: string);
    property LastError: Integer read FLastError;
  end;

  TIdSocketHandle = class(TCollectionItem)
  private
    FHandle: TSocket;
    FHandleAllocated: Boolean;
    FIP: string;
    FPort: Integer;
    FPeerIP: string;
    FPeerPort: Integer;
    FClientPortMin: Integer;
    FClientPortMax: Integer;
    FBound: Boolean;
  public
    constructor Create(ACollection: TCollection); override;
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
    procedure AllocateSocket(const ASocketType: Integer = SOCK_DGRAM;
      const AProtocol: Integer = IPPROTO_UDP);
    procedure CloseSocket;
    procedure Reset(const AResetLocal: Boolean = True);
    procedure Bind;
    procedure SetBinding(const AIP: string; const APort: Integer);
    procedure SetPeer(const AIP: string; const APort: Integer);
    procedure SetSockOpt(ALevel, AOptName: Integer; AOptVal: PAnsiChar; AOptLen: Integer); overload;
    procedure SetSockOpt(ALevel, AOptName: Integer; AOptVal: Integer); overload;
    function SendTo(const AHost: string; const APort: Integer;
      const ABuffer; const AByteCount: Integer): Integer;
    function RecvFrom(var ABuffer; const AByteCount: Integer;
      var VPeerIP: string; var VPeerPort: Integer): Integer;
    function Readable(AMSec: Integer = 0): Boolean;
    property Handle: TSocket read FHandle;
    property HandleAllocated: Boolean read FHandleAllocated;
    property Bound: Boolean read FBound;
    property IP: string read FIP write FIP;
    property Port: Integer read FPort write FPort;
    property PeerIP: string read FPeerIP write FPeerIP;
    property PeerPort: Integer read FPeerPort write FPeerPort;
    property ClientPortMin: Integer read FClientPortMin write FClientPortMin default 0;
    property ClientPortMax: Integer read FClientPortMax write FClientPortMax default 0;
  end;

  TIdSocketHandles = class(TOwnedCollection)
  private
    FDefaultPort: Integer;
    function GetHandle(Index: Integer): TIdSocketHandle;
    procedure SetHandle(Index: Integer; Value: TIdSocketHandle);
  public
    constructor Create(AOwner: TComponent); reintroduce;
    function Add: TIdSocketHandle;
    function BindingByHandle(const AHandle: TSocket): TIdSocketHandle;
    property Items[Index: Integer]: TIdSocketHandle read GetHandle write SetHandle; default;
    property DefaultPort: Integer read FDefaultPort write FDefaultPort;
  end;

function ResolveIPv4Address(const AHost: string; out Addr: u_long): Boolean;

implementation

var
  IdWSAInitialized: Boolean = False;
  IdWSAData: TWSAData;

function ResolveIPv4Address(const AHost: string; out Addr: u_long): Boolean;
var
  HE: PHostEnt;
begin
  Result := False;
  Addr := INADDR_ANY;

  if (AHost = '') or (AHost = '0.0.0.0') then
  begin
    Addr := INADDR_ANY;
    Result := True;
    Exit;
  end;

  if AHost = '255.255.255.255' then
  begin
    Addr := INADDR_BROADCAST;
    Result := True;
    Exit;
  end;

  Addr := inet_addr(PAnsiChar(AHost));
  if Addr <> INADDR_NONE then
  begin
    Result := True;
    Exit;
  end;

  HE := gethostbyname(PAnsiChar(AHost));
  if (HE <> nil) and (HE^.h_addr_list <> nil) and (HE^.h_addr_list^ <> nil) then
  begin
    Move(HE^.h_addr_list^^, Addr, SizeOf(Addr));
    Result := True;
  end;
end;

{ EIdSocketError }

constructor EIdSocketError.CreateError(const AErr: Integer; const AMsg: string);
begin
  FLastError := AErr;
  inherited CreateFmt('%s (WinSock error %d)', [AMsg, AErr]);
end;

{ TIdSocketHandle }

constructor TIdSocketHandle.Create(ACollection: TCollection);
begin
  inherited Create(ACollection);
  FHandle := INVALID_SOCKET;
  FHandleAllocated := False;
  FBound := False;
  FIP := '';
  FPort := 0;
  FPeerIP := '';
  FPeerPort := 0;
  FClientPortMin := 0;
  FClientPortMax := 0;
  if Assigned(ACollection) and (ACollection is TIdSocketHandles) then
    FPort := TIdSocketHandles(ACollection).DefaultPort;
end;

destructor TIdSocketHandle.Destroy;
begin
  CloseSocket;
  inherited Destroy;
end;

procedure TIdSocketHandle.Assign(Source: TPersistent);
var
  Src: TIdSocketHandle;
begin
  if Source is TIdSocketHandle then
  begin
    Src := TIdSocketHandle(Source);
    FIP := Src.IP;
    FPort := Src.Port;
    FClientPortMin := Src.ClientPortMin;
    FClientPortMax := Src.ClientPortMax;
  end
  else
    inherited Assign(Source);
end;

procedure TIdSocketHandle.AllocateSocket(const ASocketType: Integer;
  const AProtocol: Integer);
var
  ReuseVal: LongInt;
  Err: Integer;
begin
  if FHandleAllocated and (FHandle <> INVALID_SOCKET) then
    Exit;

  FHandle := socket(AF_INET, ASocketType, AProtocol);
  if FHandle = INVALID_SOCKET then
  begin
    Err := WSAGetLastError;
    raise EIdSocketError.CreateError(Err, 'Failed to allocate socket');
  end;
  FHandleAllocated := True;
  FBound := False;

  if ASocketType = SOCK_DGRAM then
  begin
    ReuseVal := 1;
    WinSock2.setsockopt(FHandle, SOL_SOCKET, SO_REUSEADDR, PAnsiChar(@ReuseVal), SizeOf(ReuseVal));
  end;
end;

procedure TIdSocketHandle.CloseSocket;
begin
  if FHandle <> INVALID_SOCKET then
  begin
    WinSock2.closesocket(FHandle);
    FHandle := INVALID_SOCKET;
  end;
  FHandleAllocated := False;
  FBound := False;
end;

procedure TIdSocketHandle.Reset(const AResetLocal: Boolean);
begin
  CloseSocket;
  FPeerIP := '';
  FPeerPort := 0;
  if AResetLocal then
  begin
    FIP := '';
    FPort := 0;
  end;
end;

procedure TIdSocketHandle.Bind;
var
  Addr: TSockAddrIn;
  AddrLen: LongInt;
  IPVal: u_long;
  Err: Integer;
begin
  if not FHandleAllocated then
    AllocateSocket(SOCK_DGRAM, IPPROTO_UDP);

  FillChar(Addr, SizeOf(Addr), 0);
  Addr.sin_family := AF_INET;
  Addr.sin_port := htons(Word(FPort));
  if not ResolveIPv4Address(FIP, IPVal) then
    IPVal := INADDR_ANY;
  Addr.sin_addr.S_addr := IPVal;

  if WinSock2.bind(FHandle, @Addr, SizeOf(Addr)) = SOCKET_ERROR then
  begin
    Err := WSAGetLastError;
    raise EIdSocketError.CreateError(Err, Format('Could not bind socket on %s:%d', [FIP, FPort]));
  end;

  FBound := True;
  AddrLen := SizeOf(Addr);
  if getsockname(FHandle, Addr, AddrLen) = 0 then
    FPort := ntohs(Addr.sin_port);
end;

procedure TIdSocketHandle.SetBinding(const AIP: string; const APort: Integer);
begin
  FIP := AIP;
  FPort := APort;
end;

procedure TIdSocketHandle.SetPeer(const AIP: string; const APort: Integer);
begin
  FPeerIP := AIP;
  FPeerPort := APort;
end;

procedure TIdSocketHandle.SetSockOpt(ALevel, AOptName: Integer;
  AOptVal: PAnsiChar; AOptLen: Integer);
begin
  if FHandleAllocated and (FHandle <> INVALID_SOCKET) then
    WinSock2.setsockopt(FHandle, ALevel, AOptName, AOptVal, AOptLen);
end;

procedure TIdSocketHandle.SetSockOpt(ALevel, AOptName: Integer; AOptVal: Integer);
var
  Val: LongInt;
begin
  Val := AOptVal;
  SetSockOpt(ALevel, AOptName, PAnsiChar(@Val), SizeOf(Val));
end;

function TIdSocketHandle.SendTo(const AHost: string; const APort: Integer;
  const ABuffer; const AByteCount: Integer): Integer;
var
  DestAddr: TSockAddrIn;
  IPVal: u_long;
begin
  Result := -1;
  if AByteCount <= 0 then
  begin
    Result := 0;
    Exit;
  end;
  if not FHandleAllocated then
    AllocateSocket(SOCK_DGRAM, IPPROTO_UDP);

  FillChar(DestAddr, SizeOf(DestAddr), 0);
  DestAddr.sin_family := AF_INET;
  DestAddr.sin_port := htons(Word(APort));
  if not ResolveIPv4Address(AHost, IPVal) then
    Exit;
  DestAddr.sin_addr.S_addr := IPVal;

  Result := WinSock2.sendto(FHandle, ABuffer, AByteCount, 0, DestAddr, SizeOf(DestAddr));
end;

function TIdSocketHandle.RecvFrom(var ABuffer; const AByteCount: Integer;
  var VPeerIP: string; var VPeerPort: Integer): Integer;
var
  SrcAddr: TSockAddrIn;
  SrcLen: LongInt;
  P: PAnsiChar;
begin
  Result := -1;
  if (not FHandleAllocated) or (FHandle = INVALID_SOCKET) or (AByteCount <= 0) then
    Exit;

  FillChar(SrcAddr, SizeOf(SrcAddr), 0);
  SrcLen := SizeOf(SrcAddr);
  Result := WinSock2.recvfrom(FHandle, @ABuffer, AByteCount, 0, @SrcAddr, @SrcLen);
  if Result >= 0 then
  begin
    P := inet_ntoa(SrcAddr.sin_addr);
    if P <> nil then
      VPeerIP := string(P)
    else
      VPeerIP := '';
    VPeerPort := ntohs(SrcAddr.sin_port);
    FPeerIP := VPeerIP;
    FPeerPort := VPeerPort;
  end;
end;

function TIdSocketHandle.Readable(AMSec: Integer): Boolean;
var
  ReadSet: TFDSet;
  TV: TTimeVal;
  PTV: PTimeVal;
  Res: LongInt;
begin
  Result := False;
  if (not FHandleAllocated) or (FHandle = INVALID_SOCKET) then
    Exit;

  FD_ZERO(ReadSet);
  FD_SET(FHandle, ReadSet);
  if AMSec < 0 then
    PTV := nil
  else
  begin
    TV.tv_sec := AMSec div 1000;
    TV.tv_usec := (AMSec mod 1000) * 1000;
    PTV := @TV;
  end;

  Res := select(0, @ReadSet, nil, nil, PTV);
  Result := (Res > 0) and FD_ISSET(FHandle, ReadSet);
end;

{ TIdSocketHandles }

constructor TIdSocketHandles.Create(AOwner: TComponent);
begin
  inherited Create(AOwner, TIdSocketHandle);
  FDefaultPort := 0;
end;

function TIdSocketHandles.Add: TIdSocketHandle;
begin
  Result := TIdSocketHandle(inherited Add);
  Result.Port := FDefaultPort;
end;

function TIdSocketHandles.BindingByHandle(const AHandle: TSocket): TIdSocketHandle;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if Items[I].Handle = AHandle then
    begin
      Result := Items[I];
      Exit;
    end;
end;

function TIdSocketHandles.GetHandle(Index: Integer): TIdSocketHandle;
begin
  Result := TIdSocketHandle(inherited Items[Index]);
end;

procedure TIdSocketHandles.SetHandle(Index: Integer; Value: TIdSocketHandle);
begin
  inherited Items[Index] := Value;
end;

initialization
  IdWSAInitialized := (WSAStartup(WINSOCK_VERSION, IdWSAData) = 0);

finalization
  if IdWSAInitialized then
  begin
    WSACleanup;
    IdWSAInitialized := False;
  end;

end.
