{$MODE DELPHI}
{$H+}
unit IdUDPBase;

{ Win64 FPC compatibility implementation of Indy 9 IdUDPBase backed by WinSock2. }

interface

uses
  Windows, SysUtils, Classes, WinSock2, IdSocketHandle;

const
  ID_UDP_BUFFERSIZE = 8192;
  IdTimeoutDefault = -1;
  IdTimeoutInfinite = -2;

type
  TIdUDPBase = class(TComponent)
  protected
    FBinding: TIdSocketHandle;
    FBufferSize: Integer;
    FBroadcastEnabled: Boolean;
    FHost: string;
    FPort: Integer;
    FReceiveTimeout: Integer;
    procedure BroadcastEnabledChanged; virtual;
    procedure CloseBinding; virtual;
    function GetActive: Boolean; virtual;
    function GetBinding: TIdSocketHandle; virtual;
    procedure SetActive(const Value: Boolean); virtual;
    procedure SetBroadcastEnabled(const Value: Boolean); virtual;
    property Host: string read FHost write FHost;
    property Port: Integer read FPort write FPort;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Broadcast(const AData: string; const APort: Integer);
    function ReceiveBuffer(var ABuffer; const ABufferSize: Integer;
      const AMSec: Integer = IdTimeoutDefault): Integer; overload;
    function ReceiveBuffer(var ABuffer; const ABufferSize: Integer;
      var VPeerIP: string; var VPeerPort: Integer;
      AMSec: Integer = IdTimeoutDefault): Integer; overload;
    function ReceiveString(const AMSec: Integer = IdTimeoutDefault): string; overload;
    function ReceiveString(var VPeerIP: string; var VPeerPort: Integer;
      const AMSec: Integer = IdTimeoutDefault): string; overload;
    procedure Send(AHost: string; const APort: Integer; const AData: string); overload;
    procedure SendBuffer(AHost: string; const APort: Integer;
      var ABuffer; const AByteCount: Integer); overload;
    property Binding: TIdSocketHandle read GetBinding;
    property Active: Boolean read GetActive write SetActive default False;
    property BufferSize: Integer read FBufferSize write FBufferSize default ID_UDP_BUFFERSIZE;
    property BroadcastEnabled: Boolean read FBroadcastEnabled write SetBroadcastEnabled default False;
    property ReceiveTimeout: Integer read FReceiveTimeout write FReceiveTimeout default IdTimeoutInfinite;
  end;

implementation

{ TIdUDPBase }

constructor TIdUDPBase.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FBinding := nil;
  FBufferSize := ID_UDP_BUFFERSIZE;
  FBroadcastEnabled := False;
  FHost := '';
  FPort := 0;
  FReceiveTimeout := IdTimeoutInfinite;
end;

destructor TIdUDPBase.Destroy;
begin
  Active := False;
  FBinding.Free;
  FBinding := nil;
  inherited Destroy;
end;

procedure TIdUDPBase.BroadcastEnabledChanged;
var
  OptVal: Integer;
begin
  if (FBinding <> nil) and FBinding.HandleAllocated then
  begin
    OptVal := Ord(FBroadcastEnabled);
    FBinding.SetSockOpt(SOL_SOCKET, SO_BROADCAST, OptVal);
  end;
end;

procedure TIdUDPBase.CloseBinding;
begin
  if FBinding <> nil then
    FBinding.CloseSocket;
end;

function TIdUDPBase.GetActive: Boolean;
begin
  Result := (FBinding <> nil) and FBinding.HandleAllocated;
end;

function TIdUDPBase.GetBinding: TIdSocketHandle;
begin
  if FBinding = nil then
    FBinding := TIdSocketHandle.Create(nil);
  if not FBinding.HandleAllocated then
  begin
    FBinding.AllocateSocket(SOCK_DGRAM, IPPROTO_UDP);
    BroadcastEnabledChanged;
  end;
  Result := FBinding;
end;

procedure TIdUDPBase.SetActive(const Value: Boolean);
begin
  if Value <> GetActive then
  begin
    if Value then
      GetBinding
    else
      CloseBinding;
  end;
end;

procedure TIdUDPBase.SetBroadcastEnabled(const Value: Boolean);
begin
  if FBroadcastEnabled <> Value then
  begin
    FBroadcastEnabled := Value;
    BroadcastEnabledChanged;
  end;
end;

procedure TIdUDPBase.Broadcast(const AData: string; const APort: Integer);
var
  PrevBroadcast: Boolean;
begin
  PrevBroadcast := BroadcastEnabled;
  try
    BroadcastEnabled := True;
    Send('255.255.255.255', APort, AData);
  finally
    BroadcastEnabled := PrevBroadcast;
  end;
end;

function TIdUDPBase.ReceiveBuffer(var ABuffer; const ABufferSize: Integer;
  const AMSec: Integer): Integer;
var
  PeerIP: string;
  PeerPort: Integer;
begin
  PeerIP := '';
  PeerPort := 0;
  Result := ReceiveBuffer(ABuffer, ABufferSize, PeerIP, PeerPort, AMSec);
end;

function TIdUDPBase.ReceiveBuffer(var ABuffer; const ABufferSize: Integer;
  var VPeerIP: string; var VPeerPort: Integer; AMSec: Integer): Integer;
var
  WaitMS: Integer;
  B: TIdSocketHandle;
begin
  Result := 0;
  if AMSec = IdTimeoutDefault then
    WaitMS := FReceiveTimeout
  else
    WaitMS := AMSec;

  B := Binding;
  if B.Readable(WaitMS) then
    Result := B.RecvFrom(ABuffer, ABufferSize, VPeerIP, VPeerPort);
end;

function TIdUDPBase.ReceiveString(const AMSec: Integer): string;
var
  PeerIP: string;
  PeerPort: Integer;
begin
  PeerIP := '';
  PeerPort := 0;
  Result := ReceiveString(PeerIP, PeerPort, AMSec);
end;

function TIdUDPBase.ReceiveString(var VPeerIP: string; var VPeerPort: Integer;
  const AMSec: Integer): string;
var
  Got: Integer;
begin
  SetLength(Result, FBufferSize);
  Got := ReceiveBuffer(Result[1], FBufferSize, VPeerIP, VPeerPort, AMSec);
  if Got > 0 then
    SetLength(Result, Got)
  else
    Result := '';
end;

procedure TIdUDPBase.Send(AHost: string; const APort: Integer; const AData: string);
var
  Buf: AnsiString;
begin
  Buf := AData;
  if Length(Buf) > 0 then
    SendBuffer(AHost, APort, Buf[1], Length(Buf));
end;

procedure TIdUDPBase.SendBuffer(AHost: string; const APort: Integer;
  var ABuffer; const AByteCount: Integer);
var
  B: TIdSocketHandle;
  TempBroadcast: Boolean;
begin
  if AByteCount <= 0 then
    Exit;

  B := Binding;
  TempBroadcast := (AHost = '255.255.255.255') and (not FBroadcastEnabled);
  if TempBroadcast then
    B.SetSockOpt(SOL_SOCKET, SO_BROADCAST, 1);
  try
    B.SendTo(AHost, APort, ABuffer, AByteCount);
  finally
    if TempBroadcast then
      B.SetSockOpt(SOL_SOCKET, SO_BROADCAST, 0);
  end;
end;

end.
