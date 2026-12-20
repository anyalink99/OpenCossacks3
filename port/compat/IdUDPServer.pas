unit IdUDPServer;
{$I oc3.inc}

{ Compat: Indy 9 TIdUDPServer (see IdUDPBase). A listener thread per binding receives datagrams and, unless
  ThreadedEvent is set, calls OnUDPRead synchronized with the main thread, as Indy 9 does. }

interface

uses Windows, SysUtils, Classes, WinSock2, IdUDPBase, IdSocketHandle;

type
  TUDPReadEvent = procedure(Sender: TObject; AData: TStream; ABinding: TIdSocketHandle) of object;

  TIdUDPServer = class;

  TIdUDPListenerThread = class(TThread)
  protected
    FBinding: TIdSocketHandle;
    FAcceptWait: Integer;
    FBuffer: TMemoryStream;
    FCurrentException: string;
    FServer: TIdUDPServer;
    procedure Execute; override;
  public
    constructor Create(const ABufferSize: Integer; Owner: TIdUDPServer); reintroduce;
    destructor Destroy; override;
    procedure UDPRead;
    property AcceptWait: Integer read FAcceptWait write FAcceptWait;
    property Binding: TIdSocketHandle read FBinding write FBinding;
  end;

  TIdUDPServer = class(TIdUDPBase)
  protected
    FBindings: TIdSocketHandles;
    FCurrentBinding: TIdSocketHandle;
    FListenerThreads: TList;
    FOnUDPRead: TUDPReadEvent;
    FThreadedEvent: Boolean;
    procedure BroadcastEnabledChanged; override;
    procedure CloseBinding; override;
    procedure DoUDPRead(AData: TStream; ABinding: TIdSocketHandle); virtual;
    function GetActive: Boolean; override;
    function GetBinding: TIdSocketHandle; override;
    function GetDefaultPort: Integer;
    procedure PacketReceived(AData: TStream; ABinding: TIdSocketHandle);
    procedure SetBindings(const Value: TIdSocketHandles);
    procedure SetDefaultPort(const AValue: Integer);
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
  published
    property Bindings: TIdSocketHandles read FBindings write SetBindings;
    property DefaultPort: Integer read GetDefaultPort write SetDefaultPort;
    property OnUDPRead: TUDPReadEvent read FOnUDPRead write FOnUDPRead;
    property ThreadedEvent: Boolean read FThreadedEvent write FThreadedEvent default False;
  end;

implementation

{ TIdUDPServer }

constructor TIdUDPServer.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FBindings := TIdSocketHandles.Create(Self);
  FListenerThreads := TList.Create;
end;

destructor TIdUDPServer.Destroy;
begin
  Active := False;
  FreeAndNil(FBindings);
  FreeAndNil(FListenerThreads);
  inherited Destroy;
end;

procedure TIdUDPServer.BroadcastEnabledChanged;
var
  I: Integer;
begin
  if Assigned(FCurrentBinding) then
    for I := 0 to Bindings.Count - 1 do
      SetBroadcastFlag(BroadcastEnabled, Bindings[I]);
end;

procedure TIdUDPServer.CloseBinding;
var
  I: Integer;
  T: TIdUDPListenerThread;
begin
  if Assigned(FCurrentBinding) then
  begin
    for I := 0 to Bindings.Count - 1 do
      Bindings[I].CloseSocket;
    for I := 0 to FListenerThreads.Count - 1 do
    begin
      T := TIdUDPListenerThread(FListenerThreads[I]);
      T.Terminate;
      T.WaitFor;
      T.Free;
    end;
    FListenerThreads.Clear;
    FCurrentBinding := nil;
  end;
end;

procedure TIdUDPServer.DoUDPRead(AData: TStream; ABinding: TIdSocketHandle);
begin
  if Assigned(FOnUDPRead) then
    FOnUDPRead(Self, AData, ABinding);
end;

function TIdUDPServer.GetActive: Boolean;
begin
  Result := inherited GetActive or (Assigned(FCurrentBinding) and FCurrentBinding.HandleAllocated);
end;

function TIdUDPServer.GetBinding: TIdSocketHandle;
var
  I: Integer;
  T: TIdUDPListenerThread;
begin
  if not Assigned(FCurrentBinding) then
  begin
    if Bindings.Count < 1 then
      Bindings.Add;
    for I := 0 to Bindings.Count - 1 do
    begin
      Bindings[I].AllocateSocket(SOCK_DGRAM, IPPROTO_UDP);
      Bindings[I].Bind;
    end;
    FCurrentBinding := Bindings[0];
    for I := 0 to Bindings.Count - 1 do
    begin
      T := TIdUDPListenerThread.Create(BufferSize, Self);
      T.Binding := Bindings[I];
      FListenerThreads.Add(T);
      T.Start;
    end;
    BroadcastEnabledChanged;
  end;
  Result := FCurrentBinding;
end;

function TIdUDPServer.GetDefaultPort: Integer;
begin
  Result := FBindings.DefaultPort;
end;

procedure TIdUDPServer.PacketReceived(AData: TStream; ABinding: TIdSocketHandle);
begin
  FCurrentBinding := ABinding;
  DoUDPRead(AData, ABinding);
end;

procedure TIdUDPServer.SetBindings(const Value: TIdSocketHandles);
begin
  FBindings.Assign(Value);
end;

procedure TIdUDPServer.SetDefaultPort(const AValue: Integer);
begin
  FBindings.DefaultPort := AValue;
end;

{ TIdUDPListenerThread }

constructor TIdUDPListenerThread.Create(const ABufferSize: Integer; Owner: TIdUDPServer);
begin
  inherited Create(True);
  FAcceptWait := 1000;
  FBuffer := TMemoryStream.Create;
  FBuffer.SetSize(ABufferSize);
  FServer := Owner;
end;

destructor TIdUDPListenerThread.Destroy;
begin
  FBuffer.Free;
  inherited Destroy;
end;

procedure TIdUDPListenerThread.Execute;
var
  FDs: TFDSet;
  TV: TTimeVal;
  PeerIP: string;
  PeerPort, ByteCount: Integer;
begin
  while not Terminated do
  begin
    if (FBinding = nil) or not FBinding.HandleAllocated then Break;
    FD_ZERO(FDs);
    FD_SET(FBinding.Handle, FDs);
    TV.tv_sec := FAcceptWait div 1000;
    TV.tv_usec := (FAcceptWait mod 1000) * 1000;
    if WinSock2.select(0, @FDs, nil, nil, @TV) <= 0 then Continue;
    if Terminated or not FBinding.HandleAllocated then Break;
    FBuffer.SetSize(FServer.BufferSize);
    ByteCount := FBinding.RecvFrom(FBuffer.Memory^, FBuffer.Size, 0, PeerIP, PeerPort);
    if ByteCount > 0 then
    begin
      FBinding.SetPeer(PeerIP, PeerPort);
      FBuffer.SetSize(ByteCount);
      FBuffer.Position := 0;
      if FServer.ThreadedEvent then
        UDPRead
      else
        Synchronize(UDPRead);
    end;
  end;
end;

procedure TIdUDPListenerThread.UDPRead;
begin
  FServer.PacketReceived(FBuffer, FBinding);
end;

end.
