unit GB005AB07C_X2;
{ SYM TCustomWinSocket.AsyncInitSocket }
{ KEEP TCustomWinSocket.Open }
{ BIND SysUtils.AllocMem=40BC58 }
{ BIND SysUtils.Exception.CreateRes=410E90 }
{ BIND WinSock.WSAAsyncGetHostByName=5A2FF8 }
{ BIND WinSock.WSAAsyncGetServByName=5A3000 }
{ BIND WinSock.inet_addr=5A2F88 }
{ BIND WinSock.htons=5A2F80 }
interface
uses SysUtils, Windows, Messages, Classes, WinSock, SyncObjs, RTLConsts;

{ Delphi 7 VCL ScktComp (reference decomp/reference/delphi7/Source/Vcl/ScktComp.pas): the TCustomWinSocket
  declaration as written; the private/protected statics AsyncInitSocket calls keep their native addresses
  (GetHandle 0x5AB608, DoOpen 0x5AB59C, DoListen 0x5AB51C) }
const
  CM_SOCKETMESSAGE = WM_USER + $0001;
  CM_DEFERFREE = WM_USER + $0002;
  CM_LOOKUPCOMPLETE = WM_USER + $0003;

type
  { ScktComp.ESocketError (VMT 0x5A9EC0; the TC<VMT-76 slot> name binds its class reference) }
  TC005A9E74 = class(Exception);
  ESocketError = TC005A9E74;

  TCMSocketMessage = record
    Msg: Cardinal;
    Socket: TSocket;
    SelectEvent: Word;
    SelectError: Word;
    Result: Longint;
  end;

  TCMLookupComplete = record
    Msg: Cardinal;
    LookupHandle: THandle;
    AsyncBufLen: Word;
    AsyncError: Word;
    Result: Longint;
  end;
  TCustomWinSocket = class;

  TServerType = (stNonBlocking, stThreadBlocking);
  TClientType = (ctNonBlocking, ctBlocking);
  TAsyncStyle = (asRead, asWrite, asOOB, asAccept, asConnect, asClose);
  TAsyncStyles = set of TAsyncStyle;
  TSocketEvent = (seLookup, seConnecting, seConnect, seDisconnect, seListen,
    seAccept, seWrite, seRead);
  TLookupState = (lsIdle, lsLookupAddress, lsLookupService);
  TErrorEvent = (eeGeneral, eeSend, eeReceive, eeConnect, eeDisconnect, eeAccept, eeLookup);

  TSocketEventEvent = procedure (Sender: TObject; Socket: TCustomWinSocket;
    SocketEvent: TSocketEvent) of object;
  TSocketErrorEvent = procedure (Sender: TObject; Socket: TCustomWinSocket;
    ErrorEvent: TErrorEvent; var ErrorCode: Integer) of object;
  TSocketNotifyEvent = procedure (Sender: TObject; Socket: TCustomWinSocket) of object;

  TCustomWinSocket = class
  private
    FSocket: TSocket;
    FConnected: Boolean;
    FSendStream: TStream;
    FDropAfterSend: Boolean;
    FHandle: HWnd;
    FAddr: TSockAddrIn;
    FAsyncStyles: TASyncStyles;
    FLookupState: TLookupState;
    FLookupHandle: THandle;
    FOnSocketEvent: TSocketEventEvent;
    FOnErrorEvent: TSocketErrorEvent;
    FSocketLock: TCriticalSection;
    FGetHostData: Pointer;
    FData: Pointer;
    // Used during non-blocking host and service lookups
    FService: string;
    FPort: Word;
    FClient: Boolean;
    FQueueSize: Integer;
    function SendStreamPiece: Boolean;
    procedure WndProc(var Message: TMessage);
    procedure CMLookupComplete(var Message: TCMLookupComplete); message CM_LOOKUPCOMPLETE;
    procedure CMSocketMessage(var Message: TCMSocketMessage); message CM_SOCKETMESSAGE;
    procedure CMDeferFree(var Message); message CM_DEFERFREE;
    procedure DeferFree;
    procedure DoSetAsyncStyles;
    function dep_005AB608: HWnd;
    function GetLocalHost: string;
    function GetLocalAddress: string;
    function GetLocalPort: Integer;
    function GetRemoteHost: string;
    function GetRemoteAddress: string;
    function GetRemotePort: Integer;
    function GetRemoteAddr: TSockAddrIn;
  protected
    procedure AsyncInitSocket(const Name, Address, Service: string; Port: Word;
      QueueSize: Integer; Client: Boolean);
    procedure dep_005AB59C;
    procedure dep_005AB51C(QueueSize: Integer);
    function InitSocket(const Name, Address, Service: string; Port: Word;
      Client: Boolean): TSockAddrIn;
    procedure Event(Socket: TCustomWinSocket; SocketEvent: TSocketEvent); dynamic;
    procedure Error(Socket: TCustomWinSocket; ErrorEvent: TErrorEvent;
      var ErrorCode: Integer); dynamic;
    procedure SetAsyncStyles(Value: TASyncStyles);
  public
    constructor Create(ASocket: TSocket);
    destructor Destroy; override;
    procedure Close;
    procedure DefaultHandler(var Message); override;
    procedure Lock;
    procedure Unlock;
    procedure Listen(const Name, Address, Service: string; Port: Word;
      QueueSize: Integer; Block: Boolean = True);
    procedure Open(const Name, Address, Service: string; Port: Word; Block: Boolean = True);
    procedure Accept(Socket: TSocket); virtual;
    procedure Connect(Socket: TSocket); virtual;
    procedure Disconnect(Socket: TSocket); virtual;
    procedure Read(Socket: TSocket); virtual;
    procedure Write(Socket: TSocket); virtual;
    function LookupName(const name: string): TInAddr;
    function LookupService(const service: string): Integer;

    function ReceiveLength: Integer;
    function ReceiveBuf(var Buf; Count: Integer): Integer;
    function ReceiveText: string;
    function SendBuf(var Buf; Count: Integer): Integer;
    function SendStream(AStream: TStream): Boolean;
    function SendStreamThenDrop(AStream: TStream): Boolean;
    function SendText(const S: string): Integer;

    property LocalHost: string read GetLocalHost;
    property LocalAddress: string read GetLocalAddress;
    property LocalPort: Integer read GetLocalPort;

    property RemoteHost: string read GetRemoteHost;
    property RemoteAddress: string read GetRemoteAddress;
    property RemotePort: Integer read GetRemotePort;
    property RemoteAddr: TSockAddrIn read GetRemoteAddr;

    property Connected: Boolean read FConnected;
    property Addr: TSockAddrIn read FAddr;
    property ASyncStyles: TAsyncStyles read FAsyncStyles write SetAsyncStyles;
    property Handle: HWnd read dep_005AB608;
    property SocketHandle: TSocket read FSocket;
    property LookupState: TLookupState read FLookupState;

    property OnSocketEvent: TSocketEventEvent read FOnSocketEvent write FOnSocketEvent;
    property OnErrorEvent: TSocketErrorEvent read FOnErrorEvent write FOnErrorEvent;

    property Data: Pointer read FData write FData;
  end;

{ ScktComp.CheckSocketResult (0x5AAD90) }
function dep_005AAD90(ResultCode: Integer; const Op: string): Integer;

implementation

function dep_005AAD90(ResultCode: Integer; const Op: string): Integer; begin Result := 0; end;
function TCustomWinSocket.SendStreamPiece: Boolean; begin end;
procedure TCustomWinSocket.WndProc(var Message: TMessage); begin end;
procedure TCustomWinSocket.CMLookupComplete(var Message: TCMLookupComplete); begin end;
procedure TCustomWinSocket.CMSocketMessage(var Message: TCMSocketMessage); begin end;
procedure TCustomWinSocket.CMDeferFree(var Message); begin end;
procedure TCustomWinSocket.DeferFree; begin end;
procedure TCustomWinSocket.DoSetAsyncStyles; begin end;
function TCustomWinSocket.dep_005AB608: HWnd; begin end;
function TCustomWinSocket.GetLocalHost: string; begin end;
function TCustomWinSocket.GetLocalAddress: string; begin end;
function TCustomWinSocket.GetLocalPort: Integer; begin end;
function TCustomWinSocket.GetRemoteHost: string; begin end;
function TCustomWinSocket.GetRemoteAddress: string; begin end;
function TCustomWinSocket.GetRemotePort: Integer; begin end;
function TCustomWinSocket.GetRemoteAddr: TSockAddrIn; begin end;
procedure TCustomWinSocket.dep_005AB59C; begin end;
procedure TCustomWinSocket.dep_005AB51C(QueueSize: Integer); begin end;
function TCustomWinSocket.InitSocket(const Name, Address, Service: string; Port: Word;
      Client: Boolean): TSockAddrIn; begin end;
procedure TCustomWinSocket.Event(Socket: TCustomWinSocket; SocketEvent: TSocketEvent); begin end;
procedure TCustomWinSocket.Error(Socket: TCustomWinSocket; ErrorEvent: TErrorEvent;
      var ErrorCode: Integer); begin end;
procedure TCustomWinSocket.SetAsyncStyles(Value: TASyncStyles); begin end;
constructor TCustomWinSocket.Create(ASocket: TSocket); begin end;
destructor TCustomWinSocket.Destroy; begin end;
procedure TCustomWinSocket.Close; begin end;
procedure TCustomWinSocket.DefaultHandler(var Message); begin end;
procedure TCustomWinSocket.Lock; begin end;
procedure TCustomWinSocket.Unlock; begin end;
procedure TCustomWinSocket.Listen(const Name, Address, Service: string; Port: Word;
      QueueSize: Integer; Block: Boolean); begin end;
procedure TCustomWinSocket.Accept(Socket: TSocket); begin end;
procedure TCustomWinSocket.Connect(Socket: TSocket); begin end;
procedure TCustomWinSocket.Disconnect(Socket: TSocket); begin end;
procedure TCustomWinSocket.Read(Socket: TSocket); begin end;
procedure TCustomWinSocket.Write(Socket: TSocket); begin end;
function TCustomWinSocket.LookupName(const name: string): TInAddr; begin end;
function TCustomWinSocket.LookupService(const service: string): Integer; begin end;
function TCustomWinSocket.ReceiveLength: Integer; begin end;
function TCustomWinSocket.ReceiveBuf(var Buf; Count: Integer): Integer; begin end;
function TCustomWinSocket.ReceiveText: string; begin end;
function TCustomWinSocket.SendBuf(var Buf; Count: Integer): Integer; begin end;
function TCustomWinSocket.SendStream(AStream: TStream): Boolean; begin end;
function TCustomWinSocket.SendStreamThenDrop(AStream: TStream): Boolean; begin end;
function TCustomWinSocket.SendText(const S: string): Integer; begin end;

procedure TCustomWinSocket.Open(const Name, Address, Service: string; Port: Word; Block: Boolean);
begin
  if FConnected then raise ESocketError.CreateRes(@sSocketAlreadyOpen);
  FSocket := socket(PF_INET, SOCK_STREAM, IPPROTO_IP);
  if FSocket = INVALID_SOCKET then raise ESocketError.CreateRes(@sCannotCreateSocket);
  try
    Event(Self, seLookUp);
    if Block then
    begin
      FAddr := InitSocket(Name, Address, Service, Port, True);
      dep_005AB59C;
    end else
      AsyncInitSocket(Name, Address, Service, Port, 0, True);
  except
    Disconnect(FSocket);
    raise;
  end;
end;

procedure TCustomWinSocket.AsyncInitSocket(const Name, Address,
  Service: string; Port: Word; QueueSize: Integer; Client: Boolean);
var
  ErrorCode: Integer;
begin
  try
    case FLookupState of
      lsIdle:
        begin
          if not Client then
          begin
            FLookupState := lsLookupAddress;
            FAddr.sin_addr.S_addr := INADDR_ANY;
          end else if Name <> '' then
          begin
            if FGetHostData = nil then
              FGetHostData := AllocMem(MAXGETHOSTSTRUCT);
            FLookupHandle := WSAAsyncGetHostByName(Handle, CM_LOOKUPCOMPLETE,
              PChar(Name), FGetHostData, MAXGETHOSTSTRUCT);
            dep_005AAD90(Ord(FLookupHandle = 0), 'WSAASyncGetHostByName');
            FService := Service;
            FPort := Port;
            FQueueSize := QueueSize;
            FClient := Client;
            FLookupState := lsLookupAddress;
            Exit;
          end else if Address <> '' then
          begin
            FLookupState := lsLookupAddress;
            FAddr.sin_addr.S_addr := inet_addr(PChar(Address));
          end else
          begin
            ErrorCode := 1110;
            Error(Self, eeLookup, ErrorCode);
            Disconnect(FSocket);
            if ErrorCode <> 0 then
              raise ESocketError.CreateRes(@sNoAddress);
            Exit;
          end;
        end;
      lsLookupAddress:
        begin
          if Service <> '' then
          begin
            if FGetHostData = nil then
              FGetHostData := AllocMem(MAXGETHOSTSTRUCT);
            FLookupHandle := WSAASyncGetServByName(Handle, CM_LOOKUPCOMPLETE,
              PChar(Service), 'tcp' , FGetHostData, MAXGETHOSTSTRUCT);
            dep_005AAD90(Ord(FLookupHandle = 0), 'WSAASyncGetServByName');
            FLookupState := lsLookupService;
            Exit;
          end else
          begin
            FLookupState := lsLookupService;
            FAddr.sin_port := htons(Port);
          end;
        end;
      lsLookupService:
        begin
          FLookupState := lsIdle;
          if Client then
            dep_005AB59C
          else dep_005AB51C(QueueSize);
        end;
    end;
    if FLookupState <> lsIdle then
      ASyncInitSocket(Name, Address, Service, Port, QueueSize, Client);
  except
    Disconnect(FSocket);
    raise;
  end;
end;

end.
