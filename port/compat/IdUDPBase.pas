unit IdUDPBase;
{$I oc3.inc}

{ Compat: Indy 9 UDP components used by XLan / XRecordPackage (TIdUDPBase, TIdUDPServer, TIdUDPClient), on
  WinSock 2. Same datagrams as the original: only the caller's buffers are sent.
  Native layout notes: TIdUDPBase +$68 FBinding, +$70 FActive, +$74 (client) FHost, +$78 (client) FPort,
  +$80 FBroadcastEnabled; TIdUDPServer +$88 FBindings, +$98 OnUDPRead. }

interface

uses Windows, SysUtils, Classes, WinSock2, IdComponent, IdSocketHandle;

const
  ID_UDP_BUFFERSIZE = 8192;

type
  TIdUDPBase = class(TIdComponent)
  protected
    FBinding: TIdSocketHandle;
    FBufferSize: Integer;
    FReceiveTimeout: Integer;
    FActive: Boolean;
    FBroadcastEnabled: Boolean;
    procedure BroadcastEnabledChanged; dynamic;
    procedure CloseBinding; virtual;
    function GetActive: Boolean; virtual;
    procedure SetActive(const Value: Boolean);
    procedure SetBroadcastFlag(const Enabled: Boolean; ABinding: TIdSocketHandle = nil);
    procedure SetBroadcastEnabled(const Value: Boolean);
    function GetBinding: TIdSocketHandle; virtual;
    procedure Loaded; override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Send(AHost: string; const APort: Integer; const AData: string);
    procedure SendBuffer(AHost: string; const APort: Integer; var ABuffer; const AByteCount: Integer); overload;
    function ReceiveBuffer(var ABuffer; const ABufferSize: Integer; const AMSec: Integer = -1): Integer; overload;
    function ReceiveBuffer(var ABuffer; const ABufferSize: Integer; var VPeerIP: string; var VPeerPort: Integer;
      AMSec: Integer = -1): Integer; overload;
    property Binding: TIdSocketHandle read GetBinding;
  published
    property Active: Boolean read GetActive write SetActive default False;
    property BufferSize: Integer read FBufferSize write FBufferSize default ID_UDP_BUFFERSIZE;
    property ReceiveTimeout: Integer read FReceiveTimeout write FReceiveTimeout default -2;
    property BroadcastEnabled: Boolean read FBroadcastEnabled write SetBroadcastEnabled default False;
  end;

implementation

constructor TIdUDPBase.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FBufferSize := ID_UDP_BUFFERSIZE;
  FReceiveTimeout := -2;
end;

destructor TIdUDPBase.Destroy;
begin
  Active := False;
  inherited Destroy;
end;

procedure TIdUDPBase.BroadcastEnabledChanged;
begin
  SetBroadcastFlag(BroadcastEnabled);
end;

procedure TIdUDPBase.CloseBinding;
begin
  FreeAndNil(FBinding);
end;

function TIdUDPBase.GetActive: Boolean;
begin
  Result := FActive or (Assigned(FBinding) and FBinding.HandleAllocated);
end;

function TIdUDPBase.GetBinding: TIdSocketHandle;
begin
  if FBinding = nil then
    FBinding := TIdSocketHandle.Create(nil);
  if not FBinding.HandleAllocated then
  begin
    FBinding.AllocateSocket(SOCK_DGRAM, IPPROTO_UDP);
    FBinding.Bind;
    BroadcastEnabledChanged;
  end;
  Result := FBinding;
end;

procedure TIdUDPBase.Loaded;
var
  B: Boolean;
begin
  inherited Loaded;
  B := FActive;
  FActive := False;
  Active := B;
end;

procedure TIdUDPBase.SetActive(const Value: Boolean);
begin
  if Active <> Value then
  begin
    if not ((csDesigning in ComponentState) or (csLoading in ComponentState)) then
    begin
      if Value then
        GetBinding
      else
        CloseBinding;
    end;
    FActive := Value;
  end;
end;

procedure TIdUDPBase.SetBroadcastEnabled(const Value: Boolean);
begin
  if FBroadcastEnabled <> Value then
  begin
    FBroadcastEnabled := Value;
    if Active then
      BroadcastEnabledChanged;
  end;
end;

procedure TIdUDPBase.SetBroadcastFlag(const Enabled: Boolean; ABinding: TIdSocketHandle);
var
  V: LongInt;
begin
  if ABinding = nil then
    ABinding := Binding;
  V := Ord(Enabled);
  ABinding.SetSockOpt(SOL_SOCKET, SO_BROADCAST, PAnsiChar(@V), SizeOf(V));
end;

procedure TIdUDPBase.Send(AHost: string; const APort: Integer; const AData: string);
var
  S: AnsiString;
begin
  S := AnsiString(AData);
  SendBuffer(AHost, APort, PAnsiChar(S)^, Length(S));
end;

procedure TIdUDPBase.SendBuffer(AHost: string; const APort: Integer; var ABuffer; const AByteCount: Integer);
begin
  Binding.SendTo(AHost, APort, ABuffer, AByteCount);
end;

function TIdUDPBase.ReceiveBuffer(var ABuffer; const ABufferSize: Integer; const AMSec: Integer): Integer;
var
  IP: string;
  Port: Integer;
begin
  Result := ReceiveBuffer(ABuffer, ABufferSize, IP, Port, AMSec);
end;

function TIdUDPBase.ReceiveBuffer(var ABuffer; const ABufferSize: Integer; var VPeerIP: string;
  var VPeerPort: Integer; AMSec: Integer): Integer;
var
  FDs: TFDSet;
  TV: TTimeVal;
  PTV: PTimeVal;
begin
  if AMSec = -2 then AMSec := FReceiveTimeout;
  if AMSec = -2 then AMSec := -1;
  FD_ZERO(FDs);
  FD_SET(Binding.Handle, FDs);
  if AMSec >= 0 then
  begin
    TV.tv_sec := AMSec div 1000;
    TV.tv_usec := (AMSec mod 1000) * 1000;
    PTV := @TV;
  end
  else
    PTV := nil;
  if WinSock2.select(0, @FDs, nil, nil, PTV) > 0 then
    Result := Binding.RecvFrom(ABuffer, ABufferSize, 0, VPeerIP, VPeerPort)
  else
    Result := 0;
end;

end.
