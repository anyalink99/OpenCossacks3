{$MODE DELPHI}
{$H+}
unit IdUDPServer;

{ Win64 FPC compatibility implementation of Indy 9 IdUDPServer backed by WinSock2. }

interface

uses
  Windows, SysUtils, Classes, WinSock2, IdUDPBase, IdSocketHandle;

type
  TIdUDPServer = class;

  TUDPReadEvent = procedure(Sender: TObject; AData: TStream;
    ABinding: TIdSocketHandle) of object;

  TIdUDPListenerThread = class(TThread)
  private
    FServer: TIdUDPServer;
    FIncomingData: TMemoryStream;
    FIncomingBinding: TIdSocketHandle;
    procedure DispatchUDPRead;
  protected
    procedure Execute; override;
  public
    constructor Create(AServer: TIdUDPServer);
    destructor Destroy; override;
  end;

  TIdUDPServer = class(TIdUDPBase)
  private
    FBindings: TIdSocketHandles;
    FListenerThread: TIdUDPListenerThread;
    FThreadedEvent: Boolean;
    FOnUDPRead: TUDPReadEvent;
    function GetDefaultPort: Integer;
    procedure SetDefaultPort(const Value: Integer);
    procedure SetBindings(const Value: TIdSocketHandles);
  protected
    procedure BroadcastEnabledChanged; override;
    procedure CloseBinding; override;
    function GetActive: Boolean; override;
    function GetBinding: TIdSocketHandle; override;
    procedure SetActive(const Value: Boolean); override;
    procedure DoUDPRead(AData: TStream; ABinding: TIdSocketHandle); virtual;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    property Active;
    property Bindings: TIdSocketHandles read FBindings write SetBindings;
    property BroadcastEnabled;
    property BufferSize;
    property DefaultPort: Integer read GetDefaultPort write SetDefaultPort default 0;
    property ThreadedEvent: Boolean read FThreadedEvent write FThreadedEvent default False;
    property OnUDPRead: TUDPReadEvent read FOnUDPRead write FOnUDPRead;
  end;

implementation

{ TIdUDPListenerThread }

constructor TIdUDPListenerThread.Create(AServer: TIdUDPServer);
begin
  FServer := AServer;
  FIncomingData := TMemoryStream.Create;
  FIncomingBinding := nil;
  FreeOnTerminate := False;
  inherited Create(False);
end;

destructor TIdUDPListenerThread.Destroy;
begin
  FIncomingData.Free;
  inherited Destroy;
end;

procedure TIdUDPListenerThread.DispatchUDPRead;
begin
  if (FServer <> nil) and (FIncomingBinding <> nil) then
    FServer.DoUDPRead(FIncomingData, FIncomingBinding);
end;

procedure TIdUDPListenerThread.Execute;
var
  ReadSet: TFDSet;
  TV: TTimeVal;
  I, Res, BytesRead, PeerPort, BufSize: Integer;
  Binding: TIdSocketHandle;
  PeerIP: string;
  Buffer: array of Byte;
begin
  BufSize := FServer.BufferSize;
  if BufSize < 512 then
    BufSize := ID_UDP_BUFFERSIZE;
  SetLength(Buffer, BufSize);

  while not Terminated do
  begin
    FD_ZERO(ReadSet);
    for I := 0 to FServer.Bindings.Count - 1 do
    begin
      Binding := FServer.Bindings[I];
      if Binding.HandleAllocated and (Binding.Handle <> INVALID_SOCKET) then
        FD_SET(Binding.Handle, ReadSet);
    end;

    if ReadSet.fd_count = 0 then
    begin
      Sleep(20);
      Continue;
    end;

    TV.tv_sec := 0;
    TV.tv_usec := 50000; { 50 ms poll interval for responsive shutdown }
    Res := select(0, @ReadSet, nil, nil, @TV);
    if Terminated then
      Break;

    if Res > 0 then
    begin
      for I := 0 to FServer.Bindings.Count - 1 do
      begin
        if Terminated then
          Break;
        Binding := FServer.Bindings[I];
        if Binding.HandleAllocated and FD_ISSET(Binding.Handle, ReadSet) then
        begin
          PeerIP := '';
          PeerPort := 0;
          BytesRead := Binding.RecvFrom(Buffer[0], Length(Buffer), PeerIP, PeerPort);
          if (BytesRead > 0) and (not Terminated) then
          begin
            FIncomingData.Clear;
            FIncomingData.WriteBuffer(Buffer[0], BytesRead);
            FIncomingData.Position := 0;
            FIncomingBinding := Binding;
            try
              if FServer.ThreadedEvent then
                DispatchUDPRead
              else
                Synchronize(DispatchUDPRead);
            except
              { Keep listener thread alive if handler raises }
            end;
          end;
        end;
      end;
    end;
  end;
end;

{ TIdUDPServer }

constructor TIdUDPServer.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FBindings := TIdSocketHandles.Create(Self);
  FListenerThread := nil;
  FThreadedEvent := False;
end;

destructor TIdUDPServer.Destroy;
begin
  Active := False;
  FBindings.Free;
  FBindings := nil;
  inherited Destroy;
end;

function TIdUDPServer.GetDefaultPort: Integer;
begin
  Result := FBindings.DefaultPort;
end;

procedure TIdUDPServer.SetDefaultPort(const Value: Integer);
begin
  FBindings.DefaultPort := Value;
end;

procedure TIdUDPServer.SetBindings(const Value: TIdSocketHandles);
begin
  FBindings.Assign(Value);
end;

procedure TIdUDPServer.BroadcastEnabledChanged;
var
  I, OptVal: Integer;
begin
  if FBindings = nil then
    Exit;
  OptVal := Ord(FBroadcastEnabled);
  for I := 0 to FBindings.Count - 1 do
    if FBindings[I].HandleAllocated then
      FBindings[I].SetSockOpt(SOL_SOCKET, SO_BROADCAST, OptVal);
end;

procedure TIdUDPServer.CloseBinding;
var
  I: Integer;
begin
  if FListenerThread <> nil then
  begin
    FListenerThread.Terminate;
    FListenerThread.WaitFor;
    FListenerThread.Free;
    FListenerThread := nil;
  end;
  if FBindings <> nil then
    for I := 0 to FBindings.Count - 1 do
      FBindings[I].CloseSocket;
end;

function TIdUDPServer.GetActive: Boolean;
begin
  Result := (FListenerThread <> nil) or
    ((FBindings <> nil) and (FBindings.Count > 0) and FBindings[0].HandleAllocated);
end;

function TIdUDPServer.GetBinding: TIdSocketHandle;
var
  I: Integer;
begin
  if FBindings.Count = 0 then
    FBindings.Add;

  for I := 0 to FBindings.Count - 1 do
  begin
    if not FBindings[I].HandleAllocated then
      FBindings[I].AllocateSocket(SOCK_DGRAM, IPPROTO_UDP);
    if not FBindings[I].Bound then
      FBindings[I].Bind;
  end;

  BroadcastEnabledChanged;

  if FListenerThread = nil then
    FListenerThread := TIdUDPListenerThread.Create(Self);

  Result := FBindings[0];
end;

procedure TIdUDPServer.SetActive(const Value: Boolean);
begin
  if Value <> GetActive then
  begin
    if Value then
      GetBinding
    else
      CloseBinding;
  end;
end;

procedure TIdUDPServer.DoUDPRead(AData: TStream; ABinding: TIdSocketHandle);
begin
  if Assigned(FOnUDPRead) then
    FOnUDPRead(Self, AData, ABinding);
end;

end.
