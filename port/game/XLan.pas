unit XLan;
{$I oc3.inc}

{ LAN / online session transport (native unit XLan, VA $5B4CB0..$5BB347).
  TCP: TServerSocket (host) / TClientSocket (client or public server); UDP: TIdUDPServer (listen) and
  TIdUDPClient (broadcast to 255.255.255.255) for the game list. Every message is a TXPackage
  (14-byte header + payload, see XRecordPackage); kinds, field order and sizes are those of the original.
  Kinds used here: 1..4 UDP game list; 50 parser data; 100 client info; 101 join; 102 new client; 103 client left;
  200 server info; 201 join accepted; 202 join refused; 203 kicked; 400..487 public-server protocol; >1000 game data.
  Layout of TXLan is the 32-bit native one (InstanceSize $E4). }

interface

uses
  Classes, SysUtils, WinSock2, OSWPersistentClasses, OSWSerializer, XRecordPackage, XLanPublicServer,
  ScktComp, IdSocketHandle, IdUDPBase, IdUDPClient, IdUDPServer;

type
  TDateTimeSlot = record
    Value: Double;
  end;

  { client (player) description, InstanceSize $1C }
  TXLanClientInfoBase = class(TObject)
  public
    FName: AnsiString;       { 04 }
    FField08: AnsiString;    { 08 }
    FField0C: Boolean;       { 0C }
    FID: Integer;            { 10 }
    FField14: AnsiChar;      { 14 }
    FField18: Integer;       { 18 }
    procedure Sub_005B4D28(P: TXPackage); virtual;                 { 0 read }
    procedure Sub_005B4D70(P: TXPackage); virtual;                 { 1 write }
    procedure Sub_005B4DB8; virtual;                               { 2 clear }
    constructor Create; virtual;                                   { 3 }
    destructor Destroy; override;
  end;
  TXLanClientInfoBaseClass = class of TXLanClientInfoBase;

  { game (server) description, InstanceSize $2C }
  TXLanServerInfoBase = class(TObject)
  public
    FName: AnsiString;       { 04 }
    FMapFile: AnsiString;    { 08 }
    FMaxPlayers: Integer;    { 0C }
    FHost: AnsiString;       { 10 }
    FSecured: Boolean;       { 14 }
    FPassword: AnsiString;   { 18 }
    FID: Integer;            { 1C }
    FProtocolVer: Integer;   { 20 }
    FField24: Byte;          { 24 }
    FField25: Boolean;       { 25 }
    FField28: Integer;       { 28 }
    procedure Sub_005B4E18(P: TXPackage); virtual;                 { 0 read }
    procedure Sub_005B4E7C(P: TXPackage); virtual;                 { 1 write }
    constructor Create; virtual;                                   { 2 }
    procedure Sub_005B4EE0; virtual;                               { 3 clear }
    procedure Sub_005B4EF0(A: TOSWParserStruct); virtual;          { 4 save to parser }
    destructor Destroy; override;
  end;

  { queued TCP send, InstanceSize $14 }
  TSendData = class(TObject)
  public
    FRouteA: Integer;                 { 04 }
    FRouteB: Integer;                 { 08 }
    FSocket: TCustomWinSocket;        { 0C }
    FPackage: TXPackage;              { 10 }
  end;

  { PORT: SingleSendQueue: what waits for one socket }
  TSyncLine = class
    Socket: TCustomWinSocket;
    Items: TList;                                          { of TXPackageWriter, copies with their routes }
    Done: Integer;                                         { bytes of the first one that are out }
    constructor Create(ASocket: TCustomWinSocket);
    destructor Destroy; override;
  end;

  TSendDataThread = class(TThread)
  public
    FQueue: TPersistentObjectList;    { 40 }
    FCurrent: TSendData;              { 44 }
    FDivider: Integer;                { 48 }
    constructor Create;
    destructor Destroy; override;
    procedure Execute; override;
    procedure Sub_005BB178;
    procedure Sub_005BB184;
    procedure Sub_005BB1F0;
    procedure Sub_005BB2C4(P: TXPackage; ARouteA, ARouteB: Integer; ASocket: TCustomWinSocket);
    function Sub_005BB308: Integer;
  public   { PORT: SingleSendQueue. Every TCP package of the program goes through here. Each socket has its own line, in
             the order in which the game wrote; only this thread writes to a socket. A line whose buffer is full does not
             hold up the others }
    FSyncLock: TRTLCriticalSection;
    FSyncWake: PRTLEvent;
    FSyncLines: TList;                                     { of TSyncLine }
    FSyncNow: TCustomWinSocket;                            { the one that is being written to, outside of the lock }
    FSyncNext: Integer;                                    { the line whose turn it is }
    procedure SyncPut(P: TXPackage; ARouteA, ARouteB: Integer; ASocket: TCustomWinSocket);
    function SyncSendRound: Integer;                       { every line once; 0: nothing to do, 1: sent, 2: only full lines }
    { the socket is closed or freed: nothing is sent to it from now on, a running send has ended }
    procedure SyncDrop(ASocket: TCustomWinSocket);
    function SyncWaiting(ASocket: TCustomWinSocket): Integer;         { packages; nil: of all }
    { waits until everything (or all of one socket) is out, MaxMs at most: before a socket is closed }
    procedure SyncFlush(MaxMs: Integer; ASocket: TCustomWinSocket = nil);
  end;

  TXLanClientEvent = procedure(Sender: TObject; AClient: TObject) of object;
  TXLanPacketEvent = procedure(Sender: TObject; AClient: TObject; P: TXPackage) of object;

  TXLan = class(TObject)
  public
    FServerSocket: TServerSocket;         { 04 }
    FField0666: TClientSocket;            { 08 }
    FField0233: TIdUDPServer;             { 0C }
    FField0232: TIdUDPClient;             { 10 }
    FField0231: TPersistentObjectList;    { 14 server list }
    FClients: TPersistentObjectList;      { 18 }
    FMode: Byte;                          { 1C 0 none, 1 client, 2 host (open), 3 host (started) }
    FField0517: TXLanClientInfoBase;      { 20 own client info }
    FServerInfo: TXLanServerInfoBase;     { 24 }
    FDisconnectEvent: TXLanClientEvent;   { 28 }
    FConnectEvent: TXLanClientEvent;      { 30 }
    FField0578: TXLanPacketEvent;         { 38 }
    FErrorEvent: TXLanClientEvent;        { 40 }
    FField0850: TXLanClientEvent;         { 48 terminated }
    FField0160: TXLanClientEvent;         { 50 client info changed }
    FField0767: TNotifyEvent;             { 58 server list changed }
    BytesReceived: array[0..1] of Integer; { 60 }
    BytesSent: array[0..1] of Integer;    { 68 }
    FProject: TObject;                    { 70 }
    FField0765: TOSWParserStruct;         { 74 }
    FField0579: Integer;                  { 78 }
    FPublicServer: TXLanPublicServer;     { 7C }
    FField0520: Integer;                  { 80 own id on the public server }
    FField0521: AnsiString;               { 84 }
    FField0519: AnsiString;               { 88 }
    FField0522: AnsiString;               { 8C }
    FField0518: AnsiString;               { 90 }
    FField0516: AnsiString;               { 94 }
    FField0658: Integer;                  { 98 }
    FField0659: Integer;                  { 9C }
    FField0660: AnsiString;               { A0 }
    FField0159: AnsiString;               { A4 }
    FField0665: Integer;                  { A8 }
    FField0662: Integer;                  { AC }
    FField0663: Integer;                  { B0 }
    FField0664: TDateTimeSlot;            { B8 }
    FField0523: AnsiString;               { C0 }
    FField0977: TSendDataThread;          { C4 }
    FField0530: Boolean;                  { C8 TCP_NODELAY }
    FField0202: Boolean;                  { C9 }
    FField0201: Integer;                  { CC }
    FField0200: Integer;                  { D0 }
    FField0661: Boolean;                  { D4 auto join pending }
    FField0677: Integer;                  { D8 }
    FField0678: Integer;                  { DC }
    FField0596: Integer;                  { E0 last public-server answer }
  public
    { virtual slots in native order }
    procedure Sub_005BA600(AClient: TObject); virtual;             { 0 connect }
    procedure Sub_005BA670(AClient: TObject); virtual;             { 1 disconnect }
    procedure Sub_005BA718(AClient: TObject); virtual;             { 2 error }
    procedure Sub_005BA784(AClient: TObject); virtual;             { 3 terminated }
    procedure Sub_005BA7F4(AClient: TObject); virtual;             { 4 client info changed }
    procedure Sub_005BA6E4(AClient: TObject; P: TXPackage); virtual; { 5 game data }
    procedure Sub_005BA6FC; virtual;                               { 6 server list changed }
    procedure Sub_005BA710(AClient: TObject); virtual;             { 7 parser data received }
    procedure Sub_005BA714(Code: Integer); virtual;                { 8 public server notification }
    procedure Sub_005BAD70; virtual;                               { 9 }
    procedure Sub_005BAD74; virtual;                               { 10 attach socket events }
    function Sub_005BAEE4: TXLanClientInfoBase; virtual;           { 11 }
    function Sub_005BAEF4: TXLanServerInfoBase; virtual;           { 12 }
    function Sub_005BA188: AnsiString; virtual;                    { 13 }
    constructor Create(AOwner: TObject); virtual;                  { 14 }
    procedure Sub_005B6320; virtual;                               { 15 }
    destructor Destroy; override;

    procedure Sub_005B5190;
    function Sub_005B5254(const AName, AHost: AnsiString; AByte: Byte): Boolean;
    function Sub_005B53A8(const APassword: AnsiString): Boolean;
    procedure Sub_005B5664(const AMapFile: AnsiString);
    procedure Sub_005B569C(A: Integer);
    procedure Sub_005B56A8(AID, AValue: Integer);
    procedure Sub_005B5754(Value: Integer);
    procedure Sub_005B5768;
    procedure Sub_005B58A4(AReason: TObject);
    procedure Sub_005B5BA0(AID: Integer);
    procedure Sub_005B5CA8(AReason: TObject);
    procedure Sub_005B5CC8;
    procedure Sub_005B5CE0(A: Integer);
    procedure Sub_005B5D4C(A: Integer);
    procedure Sub_005B5DB8(const AHost: AnsiString; APort: Word);
    procedure Sub_005B5E20;
    procedure Sub_005B5E88;
    procedure Sub_005B5F08;
    procedure Sub_005B5F80(const S: AnsiString);
    procedure Sub_005B5FF8(const S: AnsiString);
    procedure Sub_005B6070(A: Integer; const S: AnsiString);
    procedure Sub_005B6114(A: Integer; const S: AnsiString);
    procedure Sub_005B61B8(ARoute, AValue: Integer; AData: TOSWParserStruct);
    procedure Sub_005B62B4;
    procedure Sub_005B63D4;
    procedure Sub_005B6448(A: Integer);
    procedure Sub_005B64C0;
    procedure Sub_005B652C(A: Integer);
    procedure Sub_005B65A4(A, B: Integer);
    procedure Sub_005B662C(A, B: Integer);
    procedure Sub_005B66B4(A: Integer);
    procedure Sub_005B672C(A, B, C, D: Integer);
    procedure Sub_005B67CC(A, B: Integer; const S: AnsiString);
    procedure Sub_005B6894(A, B: Integer);
    procedure Sub_005B691C(A: Integer);
    procedure Sub_005B6994(A, B, C, D: Integer);
    procedure Sub_005B6AF0(A, B: Integer; const S: AnsiString);
    procedure Sub_005B6BB8(A: Integer);
    procedure Sub_005B6C30(A, B, C, D: Integer);
    procedure Sub_005B6CD0(A, B: Integer);
    procedure Sub_005B6D58(A, B: Integer);
    procedure Sub_005B6DE0;
    procedure Sub_005B6E4C(A, B: Integer);
    procedure Sub_005B6ED4(A: Integer);
    procedure Sub_005B6F4C(A, B: Integer);
    procedure Sub_005B6FD4;
    procedure Sub_005B7040(const A: array of Integer);
    procedure Sub_005B70C8;
    procedure Sub_005B7134;
    procedure Sub_005B71A0;
    procedure Sub_005B720C;
    procedure Sub_005B7278(APort: Integer);
    procedure Sub_005B7298(APort: Integer);
    function Sub_005B72C0: Boolean;                                { online (public server) }
    procedure Sub_005B72C8(const A: AnsiString);
    procedure Sub_005B72EC(Sender: TObject; Socket: TCustomWinSocket; ErrorEvent: TErrorEvent;
      var ErrorCode: Integer);
    procedure Sub_005B73E4(Sender: TObject; Socket: TCustomWinSocket);
    procedure Sub_005B7528(Sender: TObject; Socket: TCustomWinSocket);
    procedure Sub_005B7674(Sender: TObject; Socket: TCustomWinSocket);
    procedure Sub_005B77E4(AClient: TObject; P: TXPackage);
    procedure Sub_005B784C(P: TXPackage; AClient: TObject);
    procedure Sub_005B7BE0(P: TXPackage; AClient: TObject);
    procedure Sub_005B7F58(P: TXPackage; AClient: TObject);
    procedure Sub_005BA098(Value: Boolean);
    function Sub_005BA0AC(Value: Boolean): Integer;
    procedure Sub_005BA194(P: TXPackage; AFrom, ATo: TXLanClientInfoBase; ALoopback: Boolean);
    procedure Sub_005BA3A4(P: TXPackage; AFrom, ATo: TXLanClientInfoBase; ALoopback: Boolean);
    procedure Sub_005BA5C8(P: TXPackage; ATo: TXLanClientInfoBase; ALoopback: Boolean);
    procedure Sub_005BA5E4(P: TXPackage; ATo: TXLanClientInfoBase; ALoopback: Boolean);
    procedure Sub_005BA80C(Sender: TObject; AData: TStream; ABinding: TIdSocketHandle);
    procedure Sub_005BA9D0;
    function Sub_005BAA84(I: Integer): TXLanServerInfoBase;
    function Sub_005BAAA8: Integer;
    function Sub_005BAAB0(AID: Integer): TXLanServerInfoBase;
    function Sub_005BAAE0(I: Integer): TXLanClientInfoBase;
    function Sub_005BAB04(AID: Integer): TXLanClientInfoBase;
    function Sub_005BAB34: Integer;
    procedure Sub_005BAB3C;
    procedure Sub_005BAB54;
    procedure Sub_005BAC08;
    procedure Sub_005BADD0(P: TXPackage);
    procedure Sub_005BADFC(P: TXPackage);
    procedure Sub_005BAE28(ARoute: Integer; AData: TOSWParserStruct);
  public   { PORT: SendTimeOften }
    { the host's time message (gc_LAN_GAME_SYNC_GAMETIME) once more, if it is due; Late: a long frame is over }
    procedure SyncSendTime(ATime, ASpeed: Single; Late: Boolean);
    function Sub_005BAF04: Integer;
    procedure Sub_005BAF0C;
    procedure Sub_005BAFC8;
    function Sub_005BB11C: AnsiString;
    procedure Sub_005BB144(const AHost: AnsiString);
    function Sub_005BB154: Word;
    procedure Sub_005BB164(APort: Word);
    property Mode: Byte read FMode;
  end;

{ the byte counters (+60 received, +68 sent) are Int64: the size is added with its sign (cdq) and the carry
  (0x5B76AA..0x5B76B4) }
procedure PortAddBytes(var Counter: array of Integer; Size: Integer);
function Sub_005B4CB0(const S: AnsiString): Integer;               { inet_addr }
procedure Sub_005B4CC4(Addr: Integer; var S: AnsiString);         { inet_ntoa }
function Sub_005B5684(V, Lo, Hi: Integer): Integer;
function Sub_005B5690(V, Lo, Hi: Integer): Integer;
function Sub_005B575C(V, Lo, Hi: Integer): Integer;

var
  { PORT: SendTimeOften. Not fields of TXLan: the harness of the comparison reaches the fields of the derived classes by
    the places of the original }
  SyncTimeSent: QWord = 0;                                 { the last time message of the host, GetTickCount64 }
  SyncTimeScript: QWord = 0;                               { the last one that the scripts sent }

implementation

uses
  D7StrFloat, debug, GameUnit205, OC3SyncGuard;

procedure PortAddBytes(var Counter: array of Integer; Size: Integer);
begin
  PInt64(@Counter[0])^ := PInt64(@Counter[0])^ + Size;
end;

const
  cBroadcast = '255.255.255.255';
  cClientVersion = '1.0.0.7';

function Sub_005B4CB0(const S: AnsiString): Integer;
begin
  Result := Integer(inet_addr(PAnsiChar(S)));
end;

procedure Sub_005B4CC4(Addr: Integer; var S: AnsiString);
var
  A: TInAddr;
begin
  A.S_addr := Cardinal(Addr);
  S := AnsiString(inet_ntoa(A));
end;

function Sub_005B5684(V, Lo, Hi: Integer): Integer;
begin
  if V < Lo then Result := Lo else if V > Hi then Result := Hi else Result := V;
end;

function Sub_005B5690(V, Lo, Hi: Integer): Integer;
begin
  if V < Lo then Result := Lo else if V > Hi then Result := Hi else Result := V;
end;

function Sub_005B575C(V, Lo, Hi: Integer): Integer;
begin
  if V < Lo then Result := Lo else if V > Hi then Result := Hi else Result := V;
end;

{ TXLanClientInfoBase }

constructor TXLanClientInfoBase.Create;
begin
  inherited Create;
end;

destructor TXLanClientInfoBase.Destroy;
begin
  inherited Destroy;
end;

procedure TXLanClientInfoBase.Sub_005B4D28(P: TXPackage);
begin
  P.Sub_005B3FC8(FName);
  P.Sub_005B3FC8(FField08);
  P.Sub_005B406C(FField0C);
  P.Sub_005B3FA4(FID);
  P.Sub_005B4078(FField14);
  P.Sub_005B3FA4(FField18);
end;

procedure TXLanClientInfoBase.Sub_005B4D70(P: TXPackage);
begin
  P.Sub_005B47B0(FName);
  P.Sub_005B47B0(FField08);
  P.Sub_005B4760(FField0C);
  P.Sub_005B4774(FID);
  P.Sub_005B484C(FField14);
  P.Sub_005B4774(FField18);
end;

procedure TXLanClientInfoBase.Sub_005B4DB8;
begin
  FName := '';
end;

{ TXLanServerInfoBase }

constructor TXLanServerInfoBase.Create;
begin
  inherited Create;
  FProtocolVer := 200002;
end;

destructor TXLanServerInfoBase.Destroy;
begin
  inherited Destroy;
end;

procedure TXLanServerInfoBase.Sub_005B4E18(P: TXPackage);
begin
  P.Sub_005B3FC8(FName);
  P.Sub_005B3FC8(FMapFile);
  P.Sub_005B3FA4(FMaxPlayers);
  P.Sub_005B3FA4(FProtocolVer);
  P.Sub_005B3FC8(FHost);
  P.Sub_005B406C(FSecured);
  P.Sub_005B4060(FField24);
  P.Sub_005B406C(FField25);
  P.Sub_005B3FA4(FField28);
end;

procedure TXLanServerInfoBase.Sub_005B4E7C(P: TXPackage);
begin
  P.Sub_005B47B0(FName);
  P.Sub_005B47B0(FMapFile);
  P.Sub_005B4774(FMaxPlayers);
  P.Sub_005B4774(FProtocolVer);
  P.Sub_005B47B0(FHost);
  P.Sub_005B4760(FSecured);
  P.Sub_005B4838(FField24);
  P.Sub_005B4760(FField25);
  P.Sub_005B4774(FField28);
end;

procedure TXLanServerInfoBase.Sub_005B4EE0;
begin
  FMapFile := '';
end;

procedure TXLanServerInfoBase.Sub_005B4EF0(A: TOSWParserStruct);
begin
  if A = nil then Exit;
  A.Sub_008971C4('Name', FName);
  A.Sub_008971C4('MapFile', FMapFile);
  A.Sub_008970B0('MaxPlayers', FMaxPlayers);
  A.Sub_008970B0('ProtocolVer', FProtocolVer);
  A.Sub_008971C4('Host', FHost);
  A.Sub_008970B0('ID', FID);
  A.Sub_00896E90('Secured', FSecured);
end;

{ TSendDataThread }

const
  cSyncTimeMessage = 16;                                   { PORT: gc_LAN_GAME_SYNC_GAMETIME }

var
  SyncSendThread: TSendDataThread = nil;                   { PORT: SingleSendQueue; nil while it is off }

function SyncQueuePackage(P: TXPackage; ARouteA, ARouteB: Integer; ASocket: TCustomWinSocket): Boolean; forward;
procedure SyncSocketGone(ASocket: TCustomWinSocket); forward;

constructor TSendDataThread.Create;
begin
  inherited Create(True);
  InitCriticalSection(FSyncLock);   { PORT }
  FSyncWake := RTLEventCreate;
  FSyncLines := TList.Create;
  if SyncGuardOn[sgSingleSendQueue] then
  begin
    SyncSendThread := Self;
    SendQueueHook := @SyncQueuePackage;
    SocketGoneHook := @SyncSocketGone;
  end;
  FQueue := TPersistentObjectList.Create;
  FQueue.OwnsItems := False;
  if not SyncGuardOn[sgSingleSendQueue] then   { PORT: the original raises it with its queue, here it sleeps most of the time }
  Priority := tpLowest;
  FreeOnTerminate := False;
  FDivider := 10;
  Resume;
end;

destructor TSendDataThread.Destroy;
var
  I: Integer;
begin
  FQueue.Sub_0089E1B4;
  if SyncSendThread = Self then   { PORT }
  begin
    SendQueueHook := nil;
    SocketGoneHook := nil;
    SyncSendThread := nil;
  end;
  inherited Destroy;
  for I := 0 to FSyncLines.Count - 1 do TSyncLine(FSyncLines[I]).Free;   { PORT }
  FSyncLines.Free;
  RTLEventDestroy(FSyncWake);
  DoneCriticalSection(FSyncLock);
end;

{ ---- PORT: SingleSendQueue }

{ TXPackage.Sub_005B41B8 of any thread but the send thread ends here }
function SyncQueuePackage(P: TXPackage; ARouteA, ARouteB: Integer; ASocket: TCustomWinSocket): Boolean;
begin
  Result := (SyncSendThread <> nil) and not SyncSendThread.Terminated
    and (GetCurrentThreadId <> SyncSendThread.ThreadID) and (ASocket <> nil);
  if not Result then Exit;
  SyncSendThread.SyncPut(P, ARouteA, ARouteB, ASocket);
  if P.Sub_005B3DE8 <> 1200 then
    Inc(SyncGuardCount[sgSingleSendQueue].Acted);
end;

procedure SyncSocketGone(ASocket: TCustomWinSocket);
begin
  if SyncSendThread <> nil then SyncSendThread.SyncDrop(ASocket);
end;

constructor TSyncLine.Create(ASocket: TCustomWinSocket);
begin
  Socket := ASocket;
  Items := TList.Create;
end;

destructor TSyncLine.Destroy;
var
  I: Integer;
begin
  for I := 0 to Items.Count - 1 do TXPackageWriter(Items[I]).Free;
  Items.Free;
  inherited Destroy;
end;

procedure TSendDataThread.SyncPut(P: TXPackage; ARouteA, ARouteB: Integer; ASocket: TCustomWinSocket);
var
  C: TXPackageWriter;
  L: TSyncLine;
  I: Integer;
begin
  if (ASocket = nil) or not ASocket.Connected or not P.Sub_005B3E48 then Exit;     { as the original: nothing is sent }
  C := TXPackageWriter.Create;                             { a copy: the pool and the replay keep the package }
  C.Sub_005B48D8(P);
  C.Sub_005B3E08(Cardinal(ARouteA));
  C.Sub_005B3E24(Cardinal(ARouteB));
  L := nil;
  EnterCriticalSection(FSyncLock);
  try
    for I := 0 to FSyncLines.Count - 1 do
      if TSyncLine(FSyncLines[I]).Socket = ASocket then L := TSyncLine(FSyncLines[I]);
    if L = nil then
    begin
      L := TSyncLine.Create(ASocket);
      FSyncLines.Add(L);
    end;
    L.Items.Add(C);
  finally
    LeaveCriticalSection(FSyncLock);
  end;
  RTLEventSetEvent(FSyncWake);
end;

{ One package or a part of it for each line. The socket is written to outside of the lock, so the game never waits for a
  slow line. While FSyncNow holds the socket, SyncDrop waits, so line, package and socket stay. An error other than "the
  buffer is full" ends the line; the socket itself is closed by the main thread, which gets the message of the lost
  connection. (SendBuf would close it here, and the events of the scripts would run in this thread.) }
function TSendDataThread.SyncSendRound: Integer;
var
  L: TSyncLine;
  C: TXPackageWriter;
  Turn, Turns, N, Err: Integer;
begin
  Result := 0;
  C := nil;
  EnterCriticalSection(FSyncLock);
  Turns := FSyncLines.Count;
  LeaveCriticalSection(FSyncLock);
  for Turn := 1 to Turns do
  begin
    L := nil;
    EnterCriticalSection(FSyncLock);
    if FSyncLines.Count > 0 then
    begin
      FSyncNext := (FSyncNext + 1) mod FSyncLines.Count;
      L := TSyncLine(FSyncLines[FSyncNext]);
      if L.Items.Count = 0 then
        L := nil
      else
      begin
        FSyncNow := L.Socket;
        C := TXPackageWriter(L.Items[0]);                  { the list may grow while this thread sends }
      end;
    end;
    LeaveCriticalSection(FSyncLock);
    if L = nil then Continue;
    N := send(L.Socket.SocketHandle, C.FBuffer[L.Done], C.FPosition - L.Done, 0);
    if N = SOCKET_ERROR then Err := WSAGetLastError else Err := 0;
    EnterCriticalSection(FSyncLock);
    if N > 0 then
    begin
      Inc(L.Done, N);
      Result := 1;
      if L.Done >= C.FPosition then
      begin
        L.Items.Delete(0);
        L.Done := 0;
        C.Free;
      end;
    end
    else if (Err = WSAEWOULDBLOCK) or (Err = 0) then
    begin
      Inc(SyncGuardCount[sgSingleSendQueue].Second);
      if Result = 0 then Result := 2;
    end
    else
    begin
      FSyncLines.Remove(L);
      L.Free;
    end;
    FSyncNow := nil;
    LeaveCriticalSection(FSyncLock);
  end;
end;

procedure TSendDataThread.SyncDrop(ASocket: TCustomWinSocket);
var
  I: Integer;
  Busy: Boolean;
begin
  repeat
    EnterCriticalSection(FSyncLock);
    Busy := (FSyncNow = ASocket) and (GetCurrentThreadId <> ThreadID);
    if not Busy then
      for I := FSyncLines.Count - 1 downto 0 do
        if TSyncLine(FSyncLines[I]).Socket = ASocket then
        begin
          TSyncLine(FSyncLines[I]).Free;
          FSyncLines.Delete(I);
        end;
    LeaveCriticalSection(FSyncLock);
    if Busy then Sleep(0);                                 { a send of this kind never waits: some microseconds }
  until not Busy;
end;

function TSendDataThread.SyncWaiting(ASocket: TCustomWinSocket): Integer;
var
  I: Integer;
begin
  Result := 0;
  EnterCriticalSection(FSyncLock);
  for I := 0 to FSyncLines.Count - 1 do
    if (ASocket = nil) or (TSyncLine(FSyncLines[I]).Socket = ASocket) then Inc(Result, TSyncLine(FSyncLines[I]).Items.Count);
  LeaveCriticalSection(FSyncLock);
end;

procedure TSendDataThread.SyncFlush(MaxMs: Integer; ASocket: TCustomWinSocket);
var
  Till: QWord;
begin
  Till := GetTickCount64 + QWord(MaxMs);
  while (SyncWaiting(ASocket) > 0) and not Terminated and (GetTickCount64 < Till) do Sleep(1);
end;

procedure TSendDataThread.Sub_005BB178;
begin
  FQueue.Clean;
end;

procedure TSendDataThread.Sub_005BB184;
begin
  FCurrent := TSendData(FQueue.List^[0]);
  FQueue.Sub_0089DE54(0);
end;

procedure TSendDataThread.Execute;
begin
  if SyncGuardOn[sgSingleSendQueue] then   { PORT }
  begin
    while not Terminated do
      case SyncSendRound of
        0: RTLEventWaitFor(FSyncWake, 50);
        2: Sleep(1);                                       { the original tries again at once and keeps a processor busy }
      end;
    Synchronize(Sub_005BB178);
    Exit;
  end;
  while not Terminated do
    if FQueue.Count > 0 then
    begin
      Synchronize(Sub_005BB184);
      FCurrent.FPackage.Sub_005B41B8(FCurrent.FRouteA, FCurrent.FRouteB, FCurrent.FSocket);
      FCurrent.Free;
      Sub_005BB1F0;
    end;
  Synchronize(Sub_005BB178);
end;

procedure TSendDataThread.Sub_005BB1F0;
var
  N: Integer;
begin
  N := FQueue.Count div FDivider + 3;
  if N > 5 then N := 5;
  if Ord(Priority) <> Byte(N) then Priority := TThreadPriority(Byte(N));
end;

procedure TSendDataThread.Sub_005BB2C4(P: TXPackage; ARouteA, ARouteB: Integer; ASocket: TCustomWinSocket);
var
  D: TSendData;
begin
  if Terminated then Exit;
  if SyncGuardOn[sgSingleSendQueue] then   { PORT }
  begin
    SyncPut(P, ARouteA, ARouteB, ASocket);
    Exit;
  end;
  D := TSendData.Create;
  D.FRouteA := ARouteA;
  D.FRouteB := ARouteB;
  D.FSocket := ASocket;
  D.FPackage := P;
  FQueue.Sub_0089DD90(D);
end;

function TSendDataThread.Sub_005BB308: Integer;
begin
  Result := FQueue.Count + SyncWaiting(nil);   { PORT: SingleSendQueue }
end;

{ TXLan }

constructor TXLan.Create(AOwner: TObject);
begin
  inherited Create;
  FProject := AOwner;
  FField0517 := Sub_005BAEE4;
  FServerInfo := Sub_005BAEF4;
  FMode := 0;
  FField0231 := TPersistentObjectList.Create;
  FClients := TPersistentObjectList.Create;
  FField0233 := TIdUDPServer.Create(nil);
  FField0232 := TIdUDPClient.Create(nil);
  FServerSocket := TServerSocket.Create(nil);
  FField0666 := TClientSocket.Create(nil);
  Sub_005B7278($7B23);
  Sub_005B7298($7B24);
  FField0233.OnUDPRead := Sub_005BA80C;
  FField0666.OnError := Sub_005B72EC;
  FServerSocket.OnClientError := Sub_005B72EC;
  FField0517.FID := GameUnit205.Sub_005A3D98;
  FServerInfo.FID := GameUnit205.Sub_005A3D98;
  FServerInfo.FHost := GameUnit205.Sub_005A3DA0;
  FField0765 := TOSWParserStruct.Create(nil);
  FField0977 := TSendDataThread.Create;
  FField0530 := True;
  FField0202 := False;
  FField0201 := 0;
  FField0200 := 0;
  FField0661 := False;
  FField0677 := 0;
  FField0678 := 0;
  FField0596 := 0;
end;

destructor TXLan.Destroy;
begin
  Sub_005B5190;
  FField0977.Free;
  Sub_005B58A4(nil);
  Sub_005BAB3C;
  FField0666.Free;
  FServerSocket.Free;
  FField0233.Free;
  FField0231.Sub_0089E1B4;
  FClients.Free;
  FField0517.Free;
  FServerInfo.Free;
  FField0765.Free;
  FField0232.Free;
  inherited Destroy;
end;

procedure TXLan.Sub_005B5190;
begin
  if FField0977.Terminated then Exit;
  FField0977.SyncFlush(1000);   { PORT }
  FField0977.Terminate;
  if FField0977.Suspended then FField0977.Resume;
  FField0977.WaitFor;
end;

function TXLan.Sub_005B5254(const AName, AHost: AnsiString; AByte: Byte): Boolean;
var
  L: TXPackageWriter;
begin
  Sub_005B58A4(nil);
  FMode := 1;
  FServerInfo.FPassword := AName;
  FField0517.FField0C := Boolean(AByte);
  L := nil;
  if Sub_005B72C0 then
  begin
    FServerInfo.FID := D7StrToIntDef(AHost, 0);
    FField0517.FID := FField0520;
    try
      L := XRecordPackage.Sub_005B3D08;
      L.Sub_005B4544($19E);
      L.Sub_005B4774(FServerInfo.FID);
      L.Sub_005B41B8(FField0520, 0, FField0666.Socket);
      L.Sub_005B4544($65);
      L.Sub_005B47B0(AName);
      FField0517.Sub_005B4D70(L);
      L.Sub_005B41B8(FField0520, 0, FField0666.Socket);
      Sub_005BAD70;
    finally
      XRecordPackage.Sub_005B3D2C(L);
    end;
  end
  else
  begin
    FField0520 := GameUnit205.Sub_005A3D98;
    FServerInfo.FID := 0;
    FField0517.FID := FField0520;
    FField0666.Host := AHost;
    Sub_005BAD74;
    FField0666.Open;
    Sub_005BAD70;
  end;
  Result := True;
end;

function TXLan.Sub_005B53A8(const APassword: AnsiString): Boolean;
var
  O: TXPackageWriter;
begin
  Sub_005B58A4(nil);
  O := nil;
  try
    O := XRecordPackage.Sub_005B3D08;
    FMode := 2;
    FServerInfo.FHost := GameUnit205.Sub_005A3DA0;
    FField0517.FField0C := False;
    FClients.Sub_0089DD90(FField0517);
    if Sub_005B72C0 then
    begin
      FServerInfo.FSecured := False;
      FServerInfo.FPassword := '';
      FServerInfo.FID := FField0520;
      FField0517.FID := FField0520;
      O.Sub_005B4544($19C);
      O.Sub_005B4774(FServerInfo.FMaxPlayers);
      O.Sub_005B47F4(APassword);
      O.Sub_005B47F4(FServerInfo.FName);
      O.Sub_005B47F4(FServerInfo.FMapFile);
      O.Sub_005B4774(FServerInfo.FField28);
      O.Sub_005B4760(FServerInfo.FField25);
      O.Sub_005B4838(FServerInfo.FField24);
      O.Sub_005B41B8(FField0520, 0, FField0666.Socket);
      Sub_005BAD70;
      Sub_005BA600(FField0517);
    end
    else
    begin
      FServerInfo.FSecured := APassword <> '';
      FServerInfo.FPassword := APassword;
      FField0520 := GameUnit205.Sub_005A3D98;
      FServerInfo.FID := FField0520;
      FField0517.FID := FField0520;
      Sub_005BAD74;
      FServerSocket.Open;
      Sub_005BAD70;
      Sub_005BA600(FField0517);
      O.Sub_005B4544(2);
      FServerInfo.Sub_005B4E7C(O);
      FField0232.Host := cBroadcast;
      FField0232.Active := True;
      FField0232.BroadcastEnabled := True;
      O.Sub_005B426C(FServerInfo.FID, 0, FField0232);
      FField0232.BroadcastEnabled := False;
    end;
  finally
    XRecordPackage.Sub_005B3D2C(O);
  end;
  Result := FMode in [2, 3];
end;

procedure TXLan.Sub_005B5664(const AMapFile: AnsiString);
begin
  FServerInfo.FMapFile := AMapFile;
  Sub_005BAC08;
end;

procedure TXLan.Sub_005B569C(A: Integer);
begin
  FServerInfo.FField28 := A;
  Sub_005BAC08;
end;

procedure TXLan.Sub_005B56A8(AID, AValue: Integer);
var
  O: TXPackageWriter;
  Q: TXLanClientInfoBase;
begin
  Q := Sub_005BAB04(AID);
  if Q <> nil then Q.FField18 := AValue;
  O := nil;
  if (FMode in [2..3]) and Sub_005B72C0 then
  begin
    try
      O := XRecordPackage.Sub_005B3D08;
      O.Sub_005B4544($1B7);
      O.Sub_005B4774(AID);
      O.Sub_005B4774(AValue);
      O.Sub_005B41B8(FField0520, 0, FField0666.Socket);
    finally
      XRecordPackage.Sub_005B3D2C(O);
    end;
  end;
end;

procedure TXLan.Sub_005B5754(Value: Integer);
begin
  FField0517.FField18 := Value;
end;

procedure TXLan.Sub_005B5768;
var
  L: TXPackageWriter;
  I: Integer;
begin
  if FMode = 2 then
  begin
    FMode := 3;
    L := XRecordPackage.Sub_005B3D08;
    try
      if not Sub_005B72C0 then
      begin
        L.Sub_005B4544(3);
        FField0232.Host := cBroadcast;
        FField0232.Active := True;
        FField0232.BroadcastEnabled := True;
        L.Sub_005B426C(FServerInfo.FID, 0, FField0232);
        FField0232.BroadcastEnabled := False;
      end
      else
      begin
        L.Sub_005B4544($1A2);
        L.Sub_005B4774(Sub_005BAB34);
        for I := 0 to Sub_005BAB34 - 1 do
        begin
          L.Sub_005B4774(Sub_005BAAE0(I).FID);
          L.Sub_005B484C(Sub_005BAAE0(I).FField14);
        end;
        L.Sub_005B41B8(FField0520, 0, FField0666.Socket);
      end;
    finally
      XRecordPackage.Sub_005B3D2C(L);
    end;
  end;
end;

procedure TXLan.Sub_005B58A4(AReason: TObject);
var
  Ctx: TXPackageWriter;
  Mode: Byte;
  I: Integer;
begin
  Mode := FMode;
  if Mode = 0 then Exit;
  debug.Sub_008CE8D0('TXLan.Terminate');
  Ctx := nil;
  FMode := 0;
  try
    if not Sub_005B72C0 then
    begin
      FField0666.OnConnect := nil;
      FField0666.OnDisconnect := nil;
      FField0666.OnRead := nil;
      FServerSocket.SetOnClientEvent(2, nil);
      FServerSocket.SetOnClientEvent(3, nil);
      FServerSocket.SetOnClientEvent(0, nil);
    end
    else
      FPublicServer.Sub_005B34BC(FPublicServer.Sub_005B35D8(FField0520));
    Sub_005BA784(AReason);
    Ctx := XRecordPackage.Sub_005B3D08;
    for I := 0 to Sub_005BAB34 - 1 do Sub_005BA670(Sub_005BAAE0(I));
    if Sub_005B72C0 then
    begin
      Sub_005BAB3C;
      Ctx.Sub_005B4544($1A0);
      Ctx.Sub_005B41B8(FField0520, 0, FField0666.Socket);
    end
    else
    begin
      case Mode of
        1: Sub_005BAB3C;
        2, 3:
          begin
            Sub_005BAB3C;
            if not Sub_005B72C0 then
            begin
              Ctx.Sub_005B4544(3);
              FField0232.Host := cBroadcast;
              FField0232.Active := True;
              FField0232.BroadcastEnabled := True;
              Ctx.Sub_005B426C(FServerInfo.FID, 0, FField0232);
              FField0232.BroadcastEnabled := False;
            end;
          end;
      end;
      FField0520 := 0;
    end;
  finally
    XRecordPackage.Sub_005B3D2C(Ctx);
    FMode := 0;
  end;
  FField0517.Sub_005B4DB8;
  FServerInfo.Sub_005B4EE0;
  if not Sub_005B72C0 then
  begin
    FField0977.SyncFlush(1000);   { PORT }
    FField0666.Close;
    FServerSocket.Close;
    FField0666.OnConnect := nil;
    FField0666.OnDisconnect := nil;
    FField0666.OnRead := nil;
    FServerSocket.SetOnClientEvent(2, nil);
    FServerSocket.SetOnClientEvent(3, nil);
    FServerSocket.SetOnClientEvent(0, nil);
  end;
end;

procedure TXLan.Sub_005B5BA0(AID: Integer);
var
  L: TXPackageWriter;
  I: Integer;
  S: TCustomWinSocket;
begin
  if not (FMode in [2..3]) then Exit;
  if Sub_005BAB04(AID) = nil then Exit;
  if Sub_005B72C0 then
  begin
    L := XRecordPackage.Sub_005B3D08;
    try
      L.Sub_005B4544($1B5);
      L.Sub_005B4774(AID);
      L.Sub_005B41B8(FField0520, 0, FField0666.Socket);
    finally
      XRecordPackage.Sub_005B3D2C(L);
    end;
  end
  else
    for I := FServerSocket.Socket.ActiveConnections - 1 downto 0 do
    begin
      S := FServerSocket.Socket.Connections[I];
      if S.Data <> nil then
        if Integer(S.RemoteAddr.sin_addr.S_addr) = AID then
        begin
          FField0977.SyncFlush(250, S);   { PORT: what was written before, for example the reason }
          S.Close;
          Exit;
        end;
    end;
end;

procedure TXLan.Sub_005B5CA8(AReason: TObject);
begin
  Sub_005B58A4(AReason);
  if not Sub_005B72C0 then Exit;
  Sub_005B5E20;
end;

procedure TXLan.Sub_005B5CC8;
begin
  FField0661 := False;
  FField0677 := 0;
  FField0678 := 0;
end;

procedure TXLan.Sub_005B5CE0(A: Integer);
begin
  FField0661 := True;
  FField0677 := A;
  FField0678 := 0;
  Sub_005B5DB8(Sub_005BB11C, Sub_005BB154);
end;

procedure TXLan.Sub_005B5D4C(A: Integer);
begin
  FField0661 := True;
  FField0677 := 0;
  FField0678 := A;
  Sub_005B5DB8(Sub_005BB11C, Sub_005BB154);
end;

procedure TXLan.Sub_005B5DB8(const AHost: AnsiString; APort: Word);
begin
  Sub_005B5CA8(nil);
  Sub_005B7278(APort);
  debug.Sub_008CE250(FPublicServer = nil, '');
  FPublicServer := TXLanPublicServer.Create;
  FField0666.Host := AHost;
  Sub_005BAD74;
  FField0666.Open;
  if FField0530 then Sub_005BA0AC(FField0530);
end;

procedure TXLan.Sub_005B5E20;
begin
  if not Sub_005B72C0 then Exit;
  Sub_005B58A4(nil);
  Sub_005BA714(10);
  debug.Sub_008CE250(FPublicServer <> nil, '');
  FPublicServer.Free;
  FPublicServer := nil;
  FField0977.SyncFlush(1000);   { PORT }
  FField0666.Close;
  FField0666.OnConnect := nil;
  FField0666.OnDisconnect := nil;
  FField0666.OnRead := nil;
  FField0520 := 0;
end;

{ Simple public-server requests: kind, then fields in the listed order. }

procedure TXLan.Sub_005B5E88;
var
  O: TXPackageWriter;
begin
  if Sub_005B72C0 and (FMode in [2..3]) then
  begin
    O := nil;
    try
      O := XRecordPackage.Sub_005B3D08;
      O.Sub_005B4544($1AF);
      O.Sub_005B41B8(FField0520, 0, FField0666.Socket);
    finally
      XRecordPackage.Sub_005B3D2C(O);
    end;
  end;
end;

procedure TXLan.Sub_005B5F08;
var
  O: TXPackageWriter;
begin
  if not Sub_005B72C0 then Exit;
  O := nil;
  try
    O := XRecordPackage.Sub_005B3D08;
    O.Sub_005B4544(442);
    O.Sub_005B41B8(FField0520, 0, FField0666.Socket);
  finally
    XRecordPackage.Sub_005B3D2C(O);
  end;
end;

procedure TXLan.Sub_005B5F80(const S: AnsiString);
var
  O: TXPackageWriter;
begin
  O := nil;
  try
    O := XRecordPackage.Sub_005B3D08;
    O.Sub_005B4544(424);
    O.Sub_005B47F4(S);
    O.Sub_005B41B8(FField0520, 0, FField0666.Socket);
  finally
    XRecordPackage.Sub_005B3D2C(O);
  end;
end;

procedure TXLan.Sub_005B5FF8(const S: AnsiString);
var
  O: TXPackageWriter;
begin
  O := nil;
  try
    O := XRecordPackage.Sub_005B3D08;
    O.Sub_005B4544(441);
    O.Sub_005B47F4(S);
    O.Sub_005B41B8(FField0520, 0, FField0666.Socket);
  finally
    XRecordPackage.Sub_005B3D2C(O);
  end;
end;

procedure TXLan.Sub_005B6070(A: Integer; const S: AnsiString);
var
  O: TXPackageWriter;
begin
  O := nil;
  FField0658 := FField0520;
  FField0659 := A;
  FField0660 := S;
  Sub_005BA714(23);
  try
    O := XRecordPackage.Sub_005B3D08;
    O.Sub_005B4544(406);
    O.Sub_005B47F4(S);
    O.Sub_005B41B8(FField0520, A, FField0666.Socket);
  finally
    XRecordPackage.Sub_005B3D2C(O);
  end;
end;

procedure TXLan.Sub_005B6114(A: Integer; const S: AnsiString);
var
  O: TXPackageWriter;
begin
  O := nil;
  FField0658 := FField0520;
  FField0659 := A;
  FField0660 := S;
  Sub_005BA714(24);
  try
    O := XRecordPackage.Sub_005B3D08;
    O.Sub_005B4544(404);
    O.Sub_005B47F4(S);
    O.Sub_005B41B8(FField0520, A, FField0666.Socket);
  finally
    XRecordPackage.Sub_005B3D2C(O);
  end;
end;

procedure TXLan.Sub_005B61B8(ARoute, AValue: Integer; AData: TOSWParserStruct);
var
  O: TXPackageWriter;
  L: TMemoryStream;
begin
  if (FMode <> 0) and (AData <> nil) then
  begin
    O := nil;
    FField0579 := AValue;
    FField0658 := FField0520;
    FField0659 := ARoute;
    Sub_005BA714($25);
    L := TMemoryStream.Create;
    try
      O := XRecordPackage.Sub_005B3D08;
      AData.Sub_008982D4(L);
      FField0765.Sub_008983A4(L);
      O.Sub_005B4544($1BB);
      O.Sub_005B4774(AValue);
      O.Sub_005B4620(L.Memory^, L.Size);
      O.Sub_005B41B8(FField0520, ARoute, FField0666.Socket);
    finally
      XRecordPackage.Sub_005B3D2C(O);
      L.Free;
    end;
  end;
end;

procedure TXLan.Sub_005B62B4;
var
  O: TXPackageWriter;
begin
  O := nil;
  try
    O := XRecordPackage.Sub_005B3D08;
    O.Sub_005B4544(447);
    O.Sub_005B41B8(FField0520, 0, FField0666.Socket);
  finally
    XRecordPackage.Sub_005B3D2C(O);
  end;
end;

procedure TXLan.Sub_005B6320;
var
  O: TXPackageWriter;
  S: AnsiString;
begin
  O := nil;
  try
    O := XRecordPackage.Sub_005B3D08;
    O.Sub_005B4544($1E4);
    S := Sub_005BA188;
    O.Sub_005B47B0(S);
    O.Sub_005B41B8(FField0520, 0, FField0666.Socket);
  finally
    XRecordPackage.Sub_005B3D2C(O);
  end;
end;

procedure TXLan.Sub_005B63D4;
var
  O: TXPackageWriter;
begin
  O := nil;
  try
    O := XRecordPackage.Sub_005B3D08;
    O.Sub_005B4544(429);
    O.Sub_005B47F4(FField0159);
    O.Sub_005B41B8(0, 0, FField0666.Socket);
  finally
    XRecordPackage.Sub_005B3D2C(O);
  end;
end;

{ one-shot requests: Kind [, Integer ...] }
procedure SendInts(Self: TXLan; Kind: Integer; const V: array of Integer);
var
  O: TXPackageWriter;
  I: Integer;
begin
  O := nil;
  try
    O := XRecordPackage.Sub_005B3D08;
    O.Sub_005B4544(Kind);
    for I := 0 to High(V) do O.Sub_005B4774(V[I]);
    O.Sub_005B41B8(Self.FField0520, 0, Self.FField0666.Socket);
  finally
    XRecordPackage.Sub_005B3D2C(O);
  end;
end;

procedure TXLan.Sub_005B6448(A: Integer); begin SendInts(Self, 402, [A]); end;
procedure TXLan.Sub_005B64C0; begin SendInts(Self, 420, []); end;
procedure TXLan.Sub_005B652C(A: Integer); begin SendInts(Self, 433, [A]); end;
procedure TXLan.Sub_005B65A4(A, B: Integer); begin SendInts(Self, 450, [A, B]); end;
procedure TXLan.Sub_005B662C(A, B: Integer); begin SendInts(Self, 452, [A, B]); end;
procedure TXLan.Sub_005B66B4(A: Integer); begin SendInts(Self, 453, [A]); end;
procedure TXLan.Sub_005B672C(A, B, C, D: Integer); begin SendInts(Self, 454, [A, B, C, D]); end;
procedure TXLan.Sub_005B6894(A, B: Integer); begin SendInts(Self, 457, [A, B]); end;
procedure TXLan.Sub_005B691C(A: Integer); begin SendInts(Self, 458, [A]); end;
procedure TXLan.Sub_005B6994(A, B, C, D: Integer); begin SendInts(Self, 459, [A, B, C, D]); end;
procedure TXLan.Sub_005B6BB8(A: Integer); begin SendInts(Self, 463, [A]); end;
procedure TXLan.Sub_005B6C30(A, B, C, D: Integer); begin SendInts(Self, 464, [A, B, C, D]); end;
procedure TXLan.Sub_005B6CD0(A, B: Integer); begin SendInts(Self, 466, [A, B]); end;
procedure TXLan.Sub_005B6D58(A, B: Integer); begin SendInts(Self, 467, [A, B]); end;
procedure TXLan.Sub_005B6DE0; begin SendInts(Self, 468, []); end;
procedure TXLan.Sub_005B6E4C(A, B: Integer); begin SendInts(Self, 470, [A, B]); end;
procedure TXLan.Sub_005B6ED4(A: Integer); begin SendInts(Self, 471, [A]); end;
procedure TXLan.Sub_005B6F4C(A, B: Integer); begin SendInts(Self, 472, [A, B]); end;
procedure TXLan.Sub_005B6FD4; begin SendInts(Self, 476, []); end;
procedure TXLan.Sub_005B7040(const A: array of Integer); begin SendInts(Self, $1DE, A); end;
procedure TXLan.Sub_005B70C8; begin SendInts(Self, 479, []); end;
procedure TXLan.Sub_005B7134; begin SendInts(Self, 480, []); end;
procedure TXLan.Sub_005B71A0; begin SendInts(Self, 482, []); end;
procedure TXLan.Sub_005B720C; begin SendInts(Self, 483, []); end;

procedure TXLan.Sub_005B67CC(A, B: Integer; const S: AnsiString);
var
  W: TXPackageWriter;
begin
  W := nil;
  try
    W := XRecordPackage.Sub_005B3D08;
    W.Sub_005B4544($1C8);
    W.Sub_005B4774(A);
    W.Sub_005B47F4(S);
    W.Sub_005B4774(B);
    W.Sub_005B41B8(FField0520, 0, FField0666.Socket);
  finally
    XRecordPackage.Sub_005B3D2C(W);
  end;
end;

procedure TXLan.Sub_005B6AF0(A, B: Integer; const S: AnsiString);
var
  M: TXPackageWriter;
begin
  M := nil;
  try
    M := XRecordPackage.Sub_005B3D08;
    M.Sub_005B4544(462);
    M.Sub_005B4774(A);
    M.Sub_005B4774(B);
    M.Sub_005B47F4(S);
    M.Sub_005B41B8(FField0520, 0, FField0666.Socket);
  finally
    XRecordPackage.Sub_005B3D2C(M);
  end;
end;

procedure TXLan.Sub_005B7278(APort: Integer);
begin
  FServerSocket.Port := APort;
  FField0666.Port := APort;
end;

procedure TXLan.Sub_005B7298(APort: Integer);
begin
  FField0233.DefaultPort := APort;
  FField0232.Port := APort;
  FField0232.Binding.Port := APort;
end;

function TXLan.Sub_005B72C0: Boolean;
begin
  Result := FPublicServer <> nil;
end;

procedure TXLan.Sub_005B72C8(const A: AnsiString);
begin
  FField0517.FField08 := A;
  FField0521 := A;
end;

procedure TXLan.Sub_005B72EC(Sender: TObject; Socket: TCustomWinSocket; ErrorEvent: TErrorEvent;
  var ErrorCode: Integer);
var
  L: Boolean;
begin
  debug.Sub_008CECB0(Format('TXLan.OnSocketError: %d - %d', [Ord(ErrorEvent), ErrorCode]));
  FField0200 := ErrorCode;
  FField0201 := Ord(ErrorEvent);
  L := not FField0202;
  if L then ErrorCode := 0;
  if L then Sub_005B58A4(nil);
  Sub_005BA718(nil);
  if FField0202 then ErrorCode := FField0200;
end;

procedure TXLan.Sub_005B73E4(Sender: TObject; Socket: TCustomWinSocket);
var
  W: TXPackageWriter;
begin
  debug.Sub_008CE8D0('TXLan.OnSocketConnect');
  Socket.Data := TXPackageWriter.Create;
  W := nil;
  if Sub_005B72C0 then
  begin
    Sub_005BA714($B);
    if FField0661 then Sub_005BAF0C;
  end
  else
  begin
    FField0517.FID := Sub_005B4CB0(Socket.LocalAddress);
    if FMode = 1 then
    begin
      try
        W := XRecordPackage.Sub_005B3D08;
        W.Sub_005B4544($65);
        W.Sub_005B47B0(FServerInfo.FPassword);
        FField0517.Sub_005B4D70(W);
        W.Sub_005B41B8(FField0517.FID, 0, FField0666.Socket);
      finally
        XRecordPackage.Sub_005B3D2C(W);
      end;
    end;
  end;
end;

procedure TXLan.Sub_005B7528(Sender: TObject; Socket: TCustomWinSocket);
var
  O: TXLanClientInfoBase;
  C: TXPackageWriter;
begin
  debug.Sub_008CE8D0('TXLan.OnSocketDisconnect');
  TObject(Socket.Data).Free;
  Socket.Data := nil;
  C := nil;
  if Sub_005B72C0 then
    Sub_005B5CA8(nil)
  else if FMode in [2..3] then
  begin
    O := Sub_005BAB04(Integer(Socket.RemoteAddr.sin_addr.S_addr));
    if O <> nil then
    begin
      try
        C := XRecordPackage.Sub_005B3D08;
        C.Sub_005B4544($67);
        Sub_005BA194(C, O, nil, False);
        FClients.Sub_0089E038(O);
      finally
        XRecordPackage.Sub_005B3D2C(C);
      end;
      Sub_005BA670(O);
      O.Free;
    end;
  end
  else
    Sub_005B58A4(nil);
end;

procedure TXLan.Sub_005B7674(Sender: TObject; Socket: TCustomWinSocket);
var
  M: TXPackage;
  N: Integer;
  G: TXLanPublicServerSession;
begin
  debug.Sub_008CE250(Socket.Data <> nil, '');
  M := TXPackage(Socket.Data);
  while M.Sub_005B4458(Socket) do
  begin
    PortAddBytes(BytesReceived, M.Sub_005B3E30);
    Sub_005B77E4(Sub_005BAB04(Integer(M.Sub_005B3DF8)), M);
    if Socket.Data = nil then Break;
    M.Sub_005B48B4;
  end;
  if FField0661 and (FField0596 = $1A6) then
  begin
    FField0596 := 0;
    N := FField0677;
    if (N > 0) or (FField0678 > 0) then
    begin
      if N > 0 then
        Sub_005B5254('', IntToStr(N), 0)
      else
      begin
        G := FPublicServer.Sub_005B366C(FField0678);
        if (G <> nil) and (G.Sub_005B3980 <> nil) then
          Sub_005B5254('', IntToStr(G.Sub_005B3980.FID), 0);
      end;
    end;
    Sub_005B5CC8;
  end;
  if FField0596 = $1C0 then
  begin
    FField0596 := 0;
    Sub_005B62B4;
  end;
  if FField0596 = $1E5 then
  begin
    FField0596 := 0;
    Sub_005B6320;
  end;
end;

procedure TXLan.Sub_005B77E4(AClient: TObject; P: TXPackage);
begin
  if Sub_005B72C0 and (P.Sub_005B3DE8 >= 400) and (P.Sub_005B3DE8 <= 487) then
    Sub_005B7F58(P, AClient);
  if FMode in [2..3] then
    Sub_005B784C(P, AClient)
  else if FMode = 1 then
    Sub_005B7BE0(P, AClient);
end;

procedure TXLan.Sub_005B784C(P: TXPackage; AClient: TObject);
var
  S: AnsiString;
  V, I: Integer;
  M: TXPackageWriter;
  Strm: TMemoryStream;
  C: TXLanClientInfoBase;
begin
  C := TXLanClientInfoBase(AClient);
  try
    M := nil;
    if P.Sub_005B3DE8 > 1000 then
    begin
      if C = nil then Exit;
      if (P.Sub_005B3E14 <> 0) and (Integer(P.Sub_005B3E14) <> FField0517.FID) then
        Sub_005BA194(P, C, nil, False);
      Sub_005BA6E4(C, P);
      Exit;
    end;
    if P.Sub_005B3DE8 = 100 then
    begin
      if C = nil then Exit;
      C.Sub_005B4D28(P);
      Sub_005BA7F4(C);
      Exit;
    end;
    if P.Sub_005B3DE8 = 101 then
    begin
      P.Sub_005B3FC8(S);
      if (C <> nil) or (S = FServerInfo.FPassword) then
      begin
        if C = nil then
        begin
          V := Integer(P.Sub_005B3DF8);
          C := Sub_005BAEE4;
          C.FID := V;
          FClients.Sub_0089DD90(C);
          C.Sub_005B4D28(P);
          Sub_005BA600(C);
          if Sub_005BAB04(V) = nil then C := nil;
        end
        else
          C.Sub_005B4D28(P);
        if C <> nil then
        begin
          try
            M := XRecordPackage.Sub_005B3D08;
            M.Sub_005B4544(201);
            M.Sub_005B4774(FServerInfo.FID);
            FServerInfo.Sub_005B4E7C(M);
            M.Sub_005B4774(Sub_005BAB34 - 1);
            for I := 0 to Sub_005BAB34 - 1 do
              if C <> Sub_005BAAE0(I) then
              begin
                M.Sub_005B4774(Sub_005BAAE0(I).FID);
                Sub_005BAAE0(I).Sub_005B4D70(M);
              end;
            Sub_005BA194(M, nil, C, False);
            M.Sub_005B4544(102);
            C.Sub_005B4D70(M);
            Sub_005BA194(M, C, nil, False);
          finally
            XRecordPackage.Sub_005B3D2C(M);
          end;
        end;
      end
      else
      begin
        try
          M := XRecordPackage.Sub_005B3D08;
          M.Sub_005B4544(202);
          Sub_005BA194(M, nil, C, False);
        finally
          XRecordPackage.Sub_005B3D2C(M);
        end;
      end;
      Exit;
    end;
    if P.Sub_005B3DE8 = 50 then
    begin
      FField0658 := Integer(P.Sub_005B3DF8);
      FField0659 := Integer(P.Sub_005B3E14);
      Strm := TMemoryStream.Create;
      try
        FField0579 := P.Sub_005B415C;
        Strm.WriteBuffer(PByte(PtrUInt(P.Sub_005B3E40) + PtrUInt(P.FReadPosition))^, P.Sub_005B3E30);
        Strm.Position := 0;
        FField0765.Sub_008983A4(Strm);
        Sub_005BA710(C);
      finally
        Strm.Free;
      end;
      Exit;
    end;
  except
  end;
end;

procedure TXLan.Sub_005B7BE0(P: TXPackage; AClient: TObject);
var
  I, L: Integer;
  S: TMemoryStream;
  C: TXLanClientInfoBase;
begin
  C := TXLanClientInfoBase(AClient);
  try
    if P.Sub_005B3DE8 > 1000 then
    begin
      if C <> nil then Sub_005BA6E4(C, P);
      Exit;
    end;
    if P.Sub_005B3DE8 = 100 then
    begin
      if C <> nil then C.Sub_005B4D28(P);
      Sub_005BA7F4(C);
      Exit;
    end;
    if P.Sub_005B3DE8 = 201 then
    begin
      if Integer(P.Sub_005B3E14) <> FField0517.FID then Exit;
      L := 0;
      P.Sub_005B3FA4(L);
      FServerInfo.FID := L;
      FServerInfo.Sub_005B4E18(P);
      if FClients.Sub_0089DF38(FField0517) < 0 then
      begin
        FClients.Sub_0089DD90(FField0517);
        Sub_005BA600(FField0517);
      end;
      P.Sub_005B3FA4(L);
      for I := L - 1 downto 0 do
      begin
        P.Sub_005B3FA4(L);
        debug.Sub_008CE250(FField0517.FID <> L, '');
        C := Sub_005BAB04(L);
        if C = nil then
        begin
          C := Sub_005BAEE4;
          C.FID := L;
          FClients.Sub_0089DD90(C);
          C.Sub_005B4D28(P);
          Sub_005BA600(C);
        end
        else
          C.Sub_005B4D28(P);
      end;
      Exit;
    end;
    if P.Sub_005B3DE8 = 202 then
    begin
      Sub_005B58A4(TObject(PtrInt(1)));
      Exit;
    end;
    if P.Sub_005B3DE8 = 203 then
    begin
      Sub_005B58A4(nil);
      Exit;
    end;
    if P.Sub_005B3DE8 = 102 then
    begin
      if Integer(P.Sub_005B3DF8) = FField0517.FID then Exit;
      if C = nil then
      begin
        C := Sub_005BAEE4;
        C.FID := Integer(P.Sub_005B3DF8);
        FClients.Sub_0089DD90(C);
        C.Sub_005B4D28(P);
        Sub_005BA600(C);
      end
      else
        C.Sub_005B4D28(P);
      Exit;
    end;
    if P.Sub_005B3DE8 = 103 then
    begin
      if Integer(P.Sub_005B3DF8) = FField0517.FID then Exit;
      if C <> nil then
      begin
        FClients.Sub_0089E038(C);
        Sub_005BA670(C);
        C.Free;
      end;
      Exit;
    end;
    if P.Sub_005B3DE8 = 200 then
    begin
      FServerInfo.Sub_005B4E18(P);
      Sub_005BA714(8);
      Exit;
    end;
    if P.Sub_005B3DE8 = 50 then
    begin
      FField0658 := Integer(P.Sub_005B3DF8);
      FField0659 := Integer(P.Sub_005B3E14);
      S := TMemoryStream.Create;
      try
        FField0579 := P.Sub_005B415C;
        S.WriteBuffer(PByte(PtrUInt(P.Sub_005B3E40) + PtrUInt(P.FReadPosition))^, P.Sub_005B3E30);
        S.Position := 0;
        FField0765.Sub_008983A4(S);
        Sub_005BA710(C);
      finally
        S.Free;
      end;
      Exit;
    end;
  except
  end;
end;

{ Public-server answers (kinds 400..487). Reads are in the original order; notifications go to VMT slot 8. }

procedure ReadClientInfo(P: TXPackage; C: TXLanPublicServerClient);
var
  B: Byte;
  D: Double;
begin
  P.Sub_005B3E84(B, 1);
  C.FStates.Value := TServerClientStates(B);
  C.FNick := P.Sub_005B419C;
  C.FCountry := P.Sub_005B419C;
  C.FInfo := P.Sub_005B419C;
  C.FScore := P.Sub_005B415C;
  C.FGamesPlayed := P.Sub_005B415C;
  C.FGamesWin := P.Sub_005B415C;
  P.Sub_005B3E84(D, 8);
  C.FLastGame := D;
  P.Sub_005B3E84(D, 8);
  C.FPingTime := D;
end;

procedure ReadSessionInfo(P: TXPackage; S: TXLanPublicServerSession);
begin
  S.FMaxPlayers := P.Sub_005B415C;
  S.FGameName := P.Sub_005B419C;
  S.FMapName := P.Sub_005B419C;
  S.FMoney := P.Sub_005B415C;
  S.FFogOfWar := P.Sub_005B40A8;
  S.FBattleField := P.Sub_005B40BC;
end;

{ full state after login (411) or registration (409) }
procedure ReadLoginState(Self: TXLan; P: TXPackage);
var
  I, ID: Integer;
  C: TXLanPublicServerClient;
  S: TXLanPublicServerSession;
begin
  with Self do
  begin
    Sub_005B72C8(P.Sub_005B419C);
    FField0518 := P.Sub_005B419C;
    FField0665 := P.Sub_005B415C;
    FField0662 := P.Sub_005B415C;
    FField0663 := P.Sub_005B415C;
    P.Sub_005B3E84(FField0664, 8);
    FField0523 := P.Sub_005B419C;
    ID := P.Sub_005B415C;
    while ID <> 0 do
    begin
      C := FPublicServer.Sub_005B3408(ID);
      ReadClientInfo(P, C);
      ID := P.Sub_005B415C;
    end;
    ID := P.Sub_005B415C;
    while ID <> 0 do
    begin
      S := FPublicServer.Sub_005B344C(FPublicServer.Sub_005B3408(ID));
      ReadSessionInfo(P, S);
      for I := 0 to P.BoundCount(4) - 1 do   { PORT }
        S.Sub_005B3994(FPublicServer.Sub_005B3408(P.Sub_005B415C));
      ID := P.Sub_005B415C;
    end;
  end;
end;

procedure TXLan.Sub_005B7F58(P: TXPackage; AClient: TObject);
var
  B5, B2D, B55: Byte;
  B6: Boolean;
  LC: TMemoryStream;
  S10, S14, S3C, S40, S44, S48: AnsiString;
  N18, N60: TOSWParserStruct;
  D20, D28: Double;
  I, I2C, I30, I34, I38, X: Integer;
  P4C, P50: TXLanPublicServerClient;
  P54: TXLanPublicServerSession;
  P5C: TXLanClientInfoBase;
  Kind: Integer;
begin
  try
    Kind := P.Sub_005B3DE8;
    if Kind = 411 then
    begin
      FField0520 := Integer(P.Sub_005B3DF8);
      B55 := 0;
      P.Sub_005B3E84(B55, 1);
      if (FField0520 <> 0) and (B55 = 0) then
      begin
        ReadLoginState(Self, P);
        Sub_005BA714(14);
      end
      else if B55 = 2 then begin Sub_005B5CC8; Sub_005BA714(18); end
      else if B55 = 3 then begin Sub_005B5CC8; Sub_005BA714(19); end
      else if B55 = 4 then begin Sub_005B5CC8; Sub_005BA714(15); end
      else if B55 = 5 then begin Sub_005B5CC8; Sub_005BA714(16); end
      else begin Sub_005B5CC8; Sub_005BA714(17); end;
      Exit;
    end;
    if Kind = 409 then
    begin
      FField0520 := Integer(P.Sub_005B3DF8);
      B55 := 0;
      P.Sub_005B3E84(B55, 1);
      if (FField0520 <> 0) and (B55 = 0) then
      begin
        ReadLoginState(Self, P);
        Sub_005BA714(14);
      end
      else if B55 = 6 then Sub_005BA714(22)
      else if B55 = 3 then Sub_005BA714(21)
      else if B55 = 4 then Sub_005BA714(15)
      else if B55 = 5 then Sub_005BA714(16)
      else Sub_005BA714(20);
      Exit;
    end;
    if Kind = 413 then
    begin
      FField0658 := Integer(P.Sub_005B3DF8);
      P4C := FPublicServer.Sub_005B3408(FField0658);
      P54 := FPublicServer.Sub_005B344C(P4C);
      B2D := 0;
      P.Sub_005B3E84(B2D, 1);
      P4C.FStates.Value := TServerClientStates(B2D);
      ReadSessionInfo(P, P54);
      Sub_005BA714(25);
      Exit;
    end;
    if Kind = 417 then
    begin
      I30 := Integer(P.Sub_005B3DF8);
      FField0658 := I30;
      FField0659 := I30;
      P4C := FPublicServer.Sub_005B35D8(FField0658);
      if P4C <> nil then
      begin
        if (P4C.FSession <> nil) and (P4C.FSession.Sub_005B3980 <> nil) then
          FField0659 := P4C.FSession.Sub_005B3980.FID
        else
          FField0659 := 0;
        B6 := P.Sub_005B40A8;
        if B6 then
        begin
          I30 := FPublicServer.Sub_005B35B8(FField0520);
          if (I30 >= 0) and (FPublicServer.Sub_005B3634(Cardinal(I30)) = P4C.FSession) then
            Sub_005B58A4(nil);
          FPublicServer.Sub_005B3508(P4C.FSession);
        end
        else
        begin
          FPublicServer.Sub_005B34BC(P4C);
          if FField0659 = FField0520 then
          begin
            P5C := Sub_005BAB04(FField0658);
            if P5C <> nil then
            begin
              FClients.Sub_0089E038(P5C);
              P5C.Free;
            end;
          end;
        end;
        for I := 0 to P.BoundCount(5) - 1 do   { PORT }
        begin
          P4C := FPublicServer.Sub_005B35D8(P.Sub_005B415C);
          B2D := 0;
          P.Sub_005B3E84(B2D, 1);
          if P4C <> nil then P4C.FStates.Value := TServerClientStates(B2D);
        end;
        Sub_005BA714(29);
      end;
      Exit;
    end;
    if Kind = 438 then
    begin
      FField0658 := Integer(P.Sub_005B3DF8);
      if FField0658 <> FField0520 then Exit;
      FField0659 := P.Sub_005B415C;
      P4C := FPublicServer.Sub_005B35D8(FField0659);
      if (P4C <> nil) and (P4C.FSession <> nil) and (P4C.FSession.Sub_005B3980 <> nil) and
        (P4C.FSession.Sub_005B3980.FID = FField0520) then
      begin
        P5C := Sub_005BAB04(FField0659);
        if P5C <> nil then
        begin
          FClients.Sub_0089E038(P5C);
          P5C.Free;
        end;
      end;
      Exit;
    end;
    if Kind = 415 then
    begin
      FField0658 := Integer(P.Sub_005B3DF8);
      P4C := FPublicServer.Sub_005B35D8(FField0658);
      if P4C <> nil then
      begin
        FPublicServer.Sub_005B34BC(P4C);
        FField0659 := P.Sub_005B415C;
        P50 := FPublicServer.Sub_005B35D8(FField0659);
        if (P50 <> nil) and (P50.FSession <> nil) then
          P50.FSession.Sub_005B3994(P4C);
        B2D := 0;
        P.Sub_005B3E84(B2D, 1);
        P4C.FStates.Value := TServerClientStates(B2D);
        Sub_005BA714(26);
      end;
      Exit;
    end;
    if Kind = 419 then
    begin
      FField0658 := Integer(P.Sub_005B3DF8);
      P50 := FPublicServer.Sub_005B35D8(FField0658);
      if P50 <> nil then
      begin
        if P50.FSession <> nil then P50.FSession.FLocked := True;
        for I := 0 to P.BoundCount(5) - 1 do   { PORT }
        begin
          I2C := P.Sub_005B415C;
          if I2C > 0 then
          begin
            P4C := FPublicServer.Sub_005B35D8(I2C);
            B2D := 0;
            P.Sub_005B3E84(B2D, 1);
            if P4C <> nil then P4C.FStates.Value := TServerClientStates(B2D);
          end
          else if P50.FSession <> nil then
            P50.FSession.FSessionID := P.Sub_005B415C
          else
            P.Sub_005B415C;
        end;
        Sub_005BA714(27);
      end;
      Exit;
    end;
    if Kind = 421 then
    begin
      FField0658 := Integer(P.Sub_005B3DF8);
      P50 := FPublicServer.Sub_005B3408(FField0658);
      if P50.FSession = nil then FPublicServer.Sub_005B344C(P50);
      ReadSessionInfo(P, P50.FSession);
      for I := 0 to P.BoundCount(5) - 1 do   { PORT }
      begin
        X := P.Sub_005B415C;
        P4C := FPublicServer.Sub_005B35D8(X);
        B2D := 0;
        P.Sub_005B3E84(B2D, 1);
        if P4C <> nil then
        begin
          P4C.FStates.Value := TServerClientStates(B2D);
          P50.FSession.Sub_005B3994(P4C);
        end;
      end;
      Sub_005BA714(30);
      Exit;
    end;
    if Kind = 428 then
    begin
      FField0658 := Integer(P.Sub_005B3DF8);
      if AClient <> nil then TXLanClientInfoBase(AClient).FField14 := P.Sub_005B40D0;
      Exit;
    end;
    if Kind = 430 then
    begin
      S10 := P.Sub_005B419C;
      S14 := P.Sub_005B419C;
      LC := TMemoryStream.Create;
      try
        I30 := P.Sub_005B415C;
        if I30 > 0 then
        begin
          LC.WriteBuffer(PByte(PtrUInt(P.Sub_005B3E40) + PtrUInt(P.FReadPosition))^, I30);
          LC.Position := 0;
          FField0765.Sub_008983A4(LC);
        end
        else
          FField0765.Sub_00895878;
        FField0765.Sub_008971C4('core', S10);
        FField0765.Sub_008971C4('data', S14);
        Sub_005BA714(38);
      finally
        LC.Free;
      end;
      Exit;
    end;
    if Kind = 403 then
    begin
      FField0658 := P.Sub_005B415C;
      P4C := FPublicServer.Sub_005B35D8(FField0658);
      if P4C <> nil then
      begin
        B2D := 0;
        P.Sub_005B3E84(B2D, 1);
        P4C.FStates.Value := TServerClientStates(B2D);
        P4C.FNick := P.Sub_005B419C;
        P4C.FCountry := P.Sub_005B419C;
        P4C.FScore := P.Sub_005B415C;
        P4C.FGamesPlayed := P.Sub_005B415C;
        P4C.FGamesWin := P.Sub_005B415C;
        P.Sub_005B3E84(D20, 8);
        P4C.FLastGame := D20;
        P4C.FInfo := P.Sub_005B419C;
        P.Sub_005B3E84(D28, 8);
        P4C.FPingTime := D28;
        if P4C.FID = FField0520 then
        begin
          Sub_005B72C8(P4C.FNick);
          FField0518 := P4C.FCountry;
          FField0665 := P4C.FScore;
          FField0662 := P4C.FGamesPlayed;
          FField0663 := P4C.FGamesWin;
          FField0664.Value := P4C.FLastGame;
          FField0523 := P4C.FInfo;
        end;
        Sub_005BA714(32);
      end;
      Exit;
    end;
    if (Kind = 422) or (Kind = 436) then
    begin
      FField0658 := Integer(P.Sub_005B3DF8);
      S3C := P.Sub_005B419C;
      S40 := P.Sub_005B419C;
      S44 := P.Sub_005B419C;
      B2D := 0;
      P.Sub_005B3E84(B2D, 1);
      I30 := P.Sub_005B415C;
      I34 := P.Sub_005B415C;
      I38 := P.Sub_005B415C;
      P.Sub_005B3E84(D20, 8);
      P.Sub_005B3E84(D28, 8);
      P4C := FPublicServer.Sub_005B3408(FField0658);
      P4C.FNick := S3C;
      P4C.FCountry := S40;
      P4C.FInfo := S44;
      if Kind = 422 then P4C.FID := FField0658;
      P4C.FStates.Value := TServerClientStates(B2D);
      P4C.FScore := I30;
      P4C.FGamesPlayed := I34;
      P4C.FGamesWin := I38;
      P4C.FLastGame := D20;
      P4C.FPingTime := D28;
      if Kind = 422 then
      begin
        if FField0661 then
          if (FField0677 = 0) and (FField0678 = 0) then
            Sub_005B5CC8
          else
            FField0596 := 422;
        Sub_005BA714(33);
      end
      else
        Sub_005BA714(35);
      Exit;
    end;
    if Kind = 423 then
    begin
      FField0658 := Integer(P.Sub_005B3DF8);
      P4C := FPublicServer.Sub_005B35D8(FField0658);
      Sub_005BA714(34);
      FPublicServer.Sub_005B3494(P4C);
      Exit;
    end;
    if (Kind = 407) or (Kind = 405) then
    begin
      FField0658 := Integer(P.Sub_005B3DF8);
      FField0659 := Integer(P.Sub_005B3E14);
      FField0660 := P.Sub_005B419C;
      if FField0658 <> FField0520 then
        if Kind = 407 then Sub_005BA714(23) else Sub_005BA714(24);
      Exit;
    end;
    if Kind = 444 then
    begin
      FField0658 := Integer(P.Sub_005B3DF8);
      FField0659 := Integer(P.Sub_005B3E14);
      LC := TMemoryStream.Create;
      try
        FField0579 := P.Sub_005B415C;
        LC.WriteBuffer(PByte(PtrUInt(P.Sub_005B3E40) + PtrUInt(P.FReadPosition))^, P.Sub_005B3E30);
        LC.Position := 0;
        FField0765.Sub_008983A4(LC);
        if FField0658 <> FField0520 then Sub_005BA714(37);
      finally
        LC.Free;
      end;
      Exit;
    end;
    if Kind = 425 then
    begin
      S48 := P.Sub_005B419C;
      if P.Sub_005B40A8 then Sub_005BA714(12) else Sub_005BA714(13);
      Exit;
    end;
    if Kind = 432 then
    begin
      FField0658 := Integer(P.Sub_005B3DF8);
      P50 := FPublicServer.Sub_005B35D8(FField0658);
      if (P50 <> nil) and (P50.FSession <> nil) then
      begin
        P50.FSession.FClosed := True;
        P.Sub_005B3E84(D20, 8);
        for I := 0 to P.BoundCount(4) - 1 do   { PORT }
        begin
          P4C := FPublicServer.Sub_005B35D8(P.Sub_005B415C);
          if P4C <> nil then P4C.FScore := P.Sub_005B415C;
        end;
        Sub_005BA714(28);
      end;
      Exit;
    end;
    if Kind = 434 then
    begin
      FField0765.Sub_00895878;
      B5 := P.Sub_005B40BC;
      while B5 > 0 do
      begin
        N60 := FField0765.Sub_00895430('*');
        N60.Sub_008971C4('nick', P.Sub_005B419C);
        N60.Sub_008971C4('country', P.Sub_005B419C);
        N60.Sub_008970B0('score', P.Sub_005B415C);
        N60.Sub_008970B0('games', P.Sub_005B415C);
        N60.Sub_008970B0('wins', P.Sub_005B415C);
        P.Sub_005B3E84(D20, 8);
        N60.Sub_008971C4('lasttime', AnsiString(DateToStr(D20)));
        if B5 > 1 then N60.Sub_008970B0('lanid', P.Sub_005B415C);
        B5 := P.Sub_005B40BC;
      end;
      Sub_005BA714(36);
      Exit;
    end;
    if Kind = 445 then
    begin
      LC := TMemoryStream.Create;
      try
        FField0658 := Integer(P.Sub_005B3DF8);
        FField0659 := Integer(P.Sub_005B3E14);
        I30 := P.Sub_005B415C;
        if I30 > 0 then
        begin
          LC.WriteBuffer(PByte(PtrUInt(P.Sub_005B3E40) + PtrUInt(P.FReadPosition))^, I30);
          LC.Position := 0;
          FField0765.Sub_008983A4(LC);
        end
        else
          FField0765.Sub_00895878;
        Sub_005BA714(42);
      finally
        LC.Free;
      end;
      Exit;
    end;
    if Kind = 446 then
    begin
      FField0658 := Integer(P.Sub_005B3DF8);
      FField0659 := Integer(P.Sub_005B3E14);
      Sub_005BA714(43);
      Exit;
    end;
    if Kind = 448 then
    begin
      FField0596 := 448;
      Exit;
    end;
    if Kind = 401 then
    begin
      FField0658 := Integer(P.Sub_005B3DF8);
      FField0659 := Integer(P.Sub_005B3E14);
      if FField0658 <> 0 then
      begin
        P.Sub_005B3E84(D28, 8);
        P4C := FPublicServer.Sub_005B35D8(FField0658);
        if P4C <> nil then P4C.FPingTime := D28;
      end
      else
        for I := 0 to P.BoundCount(12) - 1 do   { PORT }
        begin
          P4C := FPublicServer.Sub_005B35D8(P.Sub_005B415C);
          P.Sub_005B3E84(D28, 8);
          if P4C <> nil then P4C.FPingTime := D28;
        end;
      Sub_005BA714(44);
      Exit;
    end;
    if Kind = 451 then
    begin
      FField0765.Sub_00895878;
      N18 := FField0765.Sub_00895430('friends');
      N18.Sub_008970B0('total', P.Sub_005B415C);
      N18 := N18.Sub_00895430('rows');
      B5 := P.Sub_005B40BC;
      while B5 > 0 do
      begin
        N60 := N18.Sub_00895430('*');
        N60.Sub_008970B0('friend', P.Sub_005B415C);
        N60.Sub_008970B0('status', P.Sub_005B415C);
        N60.Sub_008971C4('nick', P.Sub_005B419C);
        B5 := P.Sub_005B40BC;
      end;
      Sub_005BA714(45);
      Exit;
    end;
    if Kind = 455 then
    begin
      FField0765.Sub_00895878;
      N18 := FField0765.Sub_00895430('chats');
      I30 := P.Sub_005B415C;
      if I30 = 0 then
      begin
        B5 := P.Sub_005B40BC;
        while B5 > 0 do
        begin
          N60 := N18.Sub_00895430('*');
          N60.Sub_008970B0('senid', P.Sub_005B415C);
          N60.Sub_008971C4('nick', P.Sub_005B419C);
          N60.Sub_008970B0('count', P.Sub_005B415C);
          B5 := P.Sub_005B40BC;
        end;
      end
      else
      begin
        N18.Sub_008970B0('total', P.Sub_005B415C);
        N18 := N18.Sub_00895430('rows');
        B5 := P.Sub_005B40BC;
        while B5 > 0 do
        begin
          N60 := N18.Sub_00895430('*');
          N60.Sub_008970B0('id', P.Sub_005B415C);
          N60.Sub_008970B0('senid', P.Sub_005B415C);
          N60.Sub_008970B0('recid', P.Sub_005B415C);
          N60.Sub_008971C4('mess', P.Sub_005B4194);
          P.Sub_005B3E84(D20, 8);
          N60.Sub_008971C4('sent', AnsiString(DateTimeToStr(D20)));
          N60.Sub_008970B0('stat', P.Sub_005B415C);
          B5 := P.Sub_005B40BC;
        end;
      end;
      Sub_005BA714(46);
      Exit;
    end;
    if Kind = 460 then
    begin
      FField0765.Sub_00895878;
      N18 := FField0765.Sub_00895430('clans');
      N18.Sub_008970B0('total', P.Sub_005B415C);
      N18 := N18.Sub_00895430('rows');
      B5 := P.Sub_005B40BC;
      while B5 > 0 do
      begin
        N60 := N18.Sub_00895430('*');
        N60.Sub_008970B0('id', P.Sub_005B415C);
        N60.Sub_008970B0('userid', P.Sub_005B415C);
        N60.Sub_008971C4('clname', P.Sub_005B419C);
        N60.Sub_008970B0('status', P.Sub_005B415C);
        N60.Sub_008970B0('score', P.Sub_005B415C);
        P.Sub_005B3E84(D20, 8);
        N60.Sub_008971C4('owned', AnsiString(DateTimeToStr(D20)));
        B5 := P.Sub_005B40BC;
      end;
      Sub_005BA714(47);
      Exit;
    end;
    if Kind = 465 then
    begin
      FField0765.Sub_00895878;
      N18 := FField0765.Sub_00895430('members');
      I30 := P.Sub_005B415C;
      N18.Sub_008970B0('total', I30);
      N18 := N18.Sub_00895430('rows');
      B5 := P.Sub_005B40BC;
      while B5 > 0 do
      begin
        N60 := N18.Sub_00895430('*');
        N60.Sub_008970B0('id', P.Sub_005B415C);
        N60.Sub_008970B0('clanid', P.Sub_005B415C);
        N60.Sub_008970B0('userid', P.Sub_005B415C);
        P.Sub_005B3E84(D20, 8);
        N60.Sub_008971C4('accept', AnsiString(DateTimeToStr(D20)));
        if I30 > 0 then
        begin
          N60.Sub_008971C4('clname', P.Sub_005B419C);
          N60.Sub_008971C4('nick', P.Sub_005B419C);
        end;
        B5 := P.Sub_005B40BC;
      end;
      Sub_005BA714(48);
      Exit;
    end;
    if Kind = 469 then
    begin
      FField0765.Sub_00895878;
      B5 := P.Sub_005B40BC;
      if B5 > 0 then
      begin
        N18 := FField0765.Sub_00895430('admins');
        N18.Sub_008970B0('id', P.Sub_005B415C);
        N18.Sub_008970B0('userid', P.Sub_005B415C);
        N18.Sub_008970B0('status', P.Sub_005B415C);
      end;
      Sub_005BA714(49);
      Exit;
    end;
    if Kind = 477 then
    begin
      FField0765.Sub_00895878;
      N18 := FField0765.Sub_00895430('stats');
      B5 := P.Sub_005B40BC;
      for I := 0 to Integer(B5) - 1 do
        N18.Sub_00895430('*').Sub_008957BC(P.Sub_005B415C);
      Sub_005BA714(50);
      Exit;
    end;
    if Kind = 481 then
    begin
      for I := FPublicServer.Sub_005B36B4 - 1 downto 0 do
        FPublicServer.Sub_005B3508(FPublicServer.Sub_005B3634(Cardinal(I)));
      I2C := P.Sub_005B415C;
      while I2C <> 0 do
      begin
        P54 := FPublicServer.Sub_005B344C(FPublicServer.Sub_005B3408(I2C));
        ReadSessionInfo(P, P54);
        for I := 0 to P.BoundCount(4) - 1 do   { PORT }
          P54.Sub_005B3994(FPublicServer.Sub_005B3408(P.Sub_005B415C));
        I2C := P.Sub_005B415C;
      end;
      Sub_005BA714(51);
      Exit;
    end;
    if Kind = 485 then
    begin
      FField0596 := 485;
      Exit;
    end;
    if Kind = 486 then
    begin
      Sub_005BA714(52);
      Exit;
    end;
  except
  end;
end;

procedure TXLan.Sub_005BA098(Value: Boolean);
begin
  if Value = FField0530 then Exit;
  FField0530 := Value;
  Sub_005BA0AC(Value);
end;

function TXLan.Sub_005BA0AC(Value: Boolean): Integer;
var
  V: Integer;
begin
  if (FField0666 <> nil) and FField0666.Active and (FField0666.Socket <> nil) then
  begin
    V := Ord(Value) and $7F;
    Result := setsockopt(FField0666.Socket.SocketHandle, IPPROTO_TCP, TCP_NODELAY, @V, 4);
    if Result < 0 then
      debug.Sub_008CECB0(Format('setsockopt TCP_NODELAY error: %d', [Result]));
  end
  else
    Result := -1;
end;

function TXLan.Sub_005BA188: AnsiString;
begin
  Result := '';
end;

{ Route a package: AFrom = sender (nil = self), ATo = receiver (nil = everybody). }
procedure TXLan.Sub_005BA194(P: TXPackage; AFrom, ATo: TXLanClientInfoBase; ALoopback: Boolean);
var
  I, L, M: Integer;
  S: TCustomWinSocket;
begin
  if AFrom = nil then L := FField0517.FID else L := AFrom.FID;
  if ATo = nil then M := 0 else M := ATo.FID;
  if M <> FField0517.FID then
    case FMode of
      1:
        begin
          P.Sub_005B41B8(L, M, FField0666.Socket);
          PortAddBytes(BytesSent, P.Sub_005B3E30);
        end;
      2..3:
        if Sub_005B72C0 then
        begin
          P.Sub_005B41B8(L, M, FField0666.Socket);
          PortAddBytes(BytesSent, P.Sub_005B3E30);
        end
        else if M = 0 then
        begin
          for I := FServerSocket.Socket.ActiveConnections - 1 downto 0 do
            if FServerSocket.Socket.Connections[I].Data <> nil then
            begin
              P.Sub_005B41B8(L, M, FServerSocket.Socket.Connections[I]);
              PortAddBytes(BytesSent, P.Sub_005B3E30);
            end;
        end
        else
          for I := FServerSocket.Socket.ActiveConnections - 1 downto 0 do
          begin
            S := FServerSocket.Socket.Connections[I];
            if S.Data <> nil then
              if M = Integer(S.RemoteAddr.sin_addr.S_addr) then
              begin
                P.Sub_005B41B8(L, M, S);
                PortAddBytes(BytesSent, P.Sub_005B3E30);
                Break;
              end;
          end;
    end;
  if (M = FField0517.FID) or ALoopback then
  begin
    P.Sub_005B4084(0);
    P.Sub_005B3E08(Cardinal(L));
    P.Sub_005B3E24(Cardinal(M));
    if AFrom = nil then Sub_005B77E4(FField0517, P) else Sub_005B77E4(AFrom, P);
  end;
end;

{ Same routing through the send thread. }
procedure TXLan.Sub_005BA3A4(P: TXPackage; AFrom, ATo: TXLanClientInfoBase; ALoopback: Boolean);
var
  I, L, M: Integer;
  S: TCustomWinSocket;
begin
  if AFrom = nil then L := FField0517.FID else L := AFrom.FID;
  if ATo = nil then M := 0 else M := ATo.FID;
  if M <> FField0517.FID then
    case FMode of
      1:
        begin
          FField0977.Sub_005BB2C4(P, L, M, FField0666.Socket);
          PortAddBytes(BytesSent, P.Sub_005B3E30);
        end;
      2..3:
        if Sub_005B72C0 then
        begin
          FField0977.Sub_005BB2C4(P, L, M, FField0666.Socket);
          PortAddBytes(BytesSent, P.Sub_005B3E30);
        end
        else if M = 0 then
        begin
          for I := FServerSocket.Socket.ActiveConnections - 1 downto 0 do
            if FServerSocket.Socket.Connections[I].Data <> nil then
            begin
              FField0977.Sub_005BB2C4(P, L, M, FServerSocket.Socket.Connections[I]);
              PortAddBytes(BytesSent, P.Sub_005B3E30);
            end;
        end
        else
          for I := FServerSocket.Socket.ActiveConnections - 1 downto 0 do
          begin
            S := FServerSocket.Socket.Connections[I];
            if (S.Data <> nil) and (M = Integer(S.RemoteAddr.sin_addr.S_addr)) then
            begin
              FField0977.Sub_005BB2C4(P, L, M, S);
              PortAddBytes(BytesSent, P.Sub_005B3E30);
              Break;
            end;
          end;
    end;
  if (M = FField0517.FID) or ALoopback then
  begin
    P.Sub_005B4084(0);
    P.Sub_005B3E08(Cardinal(L));
    P.Sub_005B3E24(Cardinal(M));
    if AFrom = nil then Sub_005B77E4(FField0517, P) else Sub_005B77E4(AFrom, P);
  end;
end;

procedure TXLan.Sub_005BA5C8(P: TXPackage; ATo: TXLanClientInfoBase; ALoopback: Boolean);
begin
  if FMode = 0 then Exit;
  Sub_005BA194(P, nil, ATo, ALoopback);
end;

procedure TXLan.Sub_005BA5E4(P: TXPackage; ATo: TXLanClientInfoBase; ALoopback: Boolean);
begin
  if FMode = 0 then Exit;
  Sub_005BA3A4(P, nil, ATo, ALoopback);
end;

procedure TXLan.Sub_005BA600(AClient: TObject);
begin
  debug.Sub_008CEBEC('Connecting');
  if not Assigned(FConnectEvent) then Exit;
  FConnectEvent(Self, AClient);
end;

procedure TXLan.Sub_005BA670(AClient: TObject);
begin
  debug.Sub_008CEBEC('Disconnecting');
  if not Assigned(FDisconnectEvent) then Exit;
  FDisconnectEvent(Self, AClient);
end;

procedure TXLan.Sub_005BA6E4(AClient: TObject; P: TXPackage);
begin
  if Assigned(FField0578) then FField0578(Self, AClient, P);
end;

procedure TXLan.Sub_005BA6FC;
begin
  if not Assigned(FField0767) then Exit;
  FField0767(Self);
end;

procedure TXLan.Sub_005BA710(AClient: TObject);
begin
end;

procedure TXLan.Sub_005BA714(Code: Integer);
begin
end;

procedure TXLan.Sub_005BA718(AClient: TObject);
begin
  debug.Sub_008CEBEC('Error');
  if not Assigned(FErrorEvent) then Exit;
  FErrorEvent(Self, AClient);
end;

procedure TXLan.Sub_005BA784(AClient: TObject);
begin
  debug.Sub_008CEBEC('Terminated');
  if not Assigned(FField0850) then Exit;
  FField0850(Self, AClient);
end;

procedure TXLan.Sub_005BA7F4(AClient: TObject);
begin
  if not Assigned(FField0160) then Exit;
  FField0160(Self, AClient);
end;

{ UDP game list: 1 = query (host answers 2), 2/4 = game announce/update, 3 = game closed }
procedure TXLan.Sub_005BA80C(Sender: TObject; AData: TStream; ABinding: TIdSocketHandle);
var
  X: TXPackageWriter;
  I: Integer;
  O: TXLanServerInfoBase;
begin
  X := nil;
  try
    X := XRecordPackage.Sub_005B3D08;
    X.Sub_005B48B4;
    if not X.Sub_005B4368(AData) then
    begin
      XRecordPackage.Sub_005B3D2C(X);
      X := nil;  { PORT: the native code keeps X and releases it again in the finally (0x5BA99A): a double free once the pool is full }
      debug.Sub_008CE250(False, 'UDP Internal error');
      Exit;
    end;
    case X.Sub_005B3DE8 of
      1:
        if (FMode = 2) and not Sub_005B72C0 then
        begin
          X.Sub_005B4544(2);
          FServerInfo.Sub_005B4E7C(X);
          FField0232.Host := ABinding.PeerIP;
          FField0232.Active := True;
          X.Sub_005B426C(FServerInfo.FID, 0, FField0232);
        end;
      2, 4:
        begin
          I := Integer(X.Sub_005B3DF8);
          if I <> Sub_005BAF04 then
          begin
            O := Sub_005BAAB0(Sub_005B4CB0(ABinding.PeerIP));
            if O = nil then
            begin
              O := Sub_005BAEF4;
              O.FID := Sub_005B4CB0(ABinding.PeerIP);
              FField0231.Sub_0089DD90(O);
            end;
            O.Sub_005B4E18(X);
            Sub_005BA6FC;
          end;
        end;
      3:
        begin
          I := Integer(X.Sub_005B3DF8);
          if I <> Sub_005BAF04 then
          begin
            O := Sub_005BAAB0(Sub_005B4CB0(ABinding.PeerIP));
            if O <> nil then
            begin
              FField0231.Sub_0089E150(O);
              Sub_005BA6FC;
            end;
          end;
        end;
    end;
  finally
    XRecordPackage.Sub_005B3D2C(X);
  end;
end;

procedure TXLan.Sub_005BA9D0;
var
  L: TXPackageWriter;
begin
  FField0231.Clean;
  L := nil;
  try
    L := XRecordPackage.Sub_005B3D08;
    L.Sub_005B4544(1);
    FField0232.Host := cBroadcast;
    FField0232.Active := True;
    FField0232.BroadcastEnabled := True;
    L.Sub_005B426C(FField0517.FID, 0, FField0232);
    FField0232.BroadcastEnabled := False;
  finally
    XRecordPackage.Sub_005B3D2C(L);
  end;
end;

function TXLan.Sub_005BAA84(I: Integer): TXLanServerInfoBase;
begin
  if (I >= 0) and (I < FField0231.Count) then
    Result := TXLanServerInfoBase(FField0231.Sub_0089DF30(I))
  else
    Result := nil;
end;

function TXLan.Sub_005BAAA8: Integer;
begin
  Result := FField0231.Count;
end;

function TXLan.Sub_005BAAB0(AID: Integer): TXLanServerInfoBase;
var
  I: Integer;
begin
  for I := Sub_005BAAA8 - 1 downto 0 do
  begin
    Result := Sub_005BAA84(I);
    if Result.FID = AID then Exit;
  end;
  Result := nil;
end;

function TXLan.Sub_005BAAE0(I: Integer): TXLanClientInfoBase;
begin
  if (I >= 0) and (I < FClients.Count) then
    Result := TXLanClientInfoBase(FClients.Sub_0089DF30(I))
  else
    Result := nil;
end;

function TXLan.Sub_005BAB04(AID: Integer): TXLanClientInfoBase;
var
  I: Integer;
begin
  for I := Sub_005BAB34 - 1 downto 0 do
  begin
    Result := Sub_005BAAE0(I);
    if Result.FID = AID then Exit;
  end;
  Result := nil;
end;

function TXLan.Sub_005BAB34: Integer;
begin
  Result := FClients.Count;
end;

procedure TXLan.Sub_005BAB3C;
begin
  FClients.Sub_0089E038(FField0517);
  FClients.Clean;
end;

procedure TXLan.Sub_005BAB54;
var
  O: TXPackageWriter;
begin
  if FMode <> 0 then
  begin
    O := nil;
    try
      O := XRecordPackage.Sub_005B3D08;
      O.Sub_005B4544($64);
      FField0517.Sub_005B4D70(O);
      Sub_005BA5C8(O, nil, True);
      if Sub_005B72C0 then
      begin
        O.Sub_005B4544($1AB);
        O.Sub_005B484C(FField0517.FField14);
        O.Sub_005B41B8(FField0520, 0, FField0666.Socket);
      end;
    finally
      XRecordPackage.Sub_005B3D2C(O);
    end;
  end;
end;

procedure TXLan.Sub_005BAC08;
var
  L: TXPackageWriter;
begin
  if FMode in [2..3] then
  begin
    L := nil;
    try
      L := XRecordPackage.Sub_005B3D08;
      if FMode = 2 then
      begin
        L.Sub_005B4544(4);
        FServerInfo.Sub_005B4E7C(L);
        FField0232.Host := cBroadcast;
        FField0232.Active := True;
        FField0232.BroadcastEnabled := True;
        L.Sub_005B426C(FServerInfo.FID, 0, FField0232);
        FField0232.BroadcastEnabled := False;
      end;
      L.Sub_005B4544($C8);
      FServerInfo.Sub_005B4E7C(L);
      Sub_005BA5C8(L, nil, False);
      if Sub_005B72C0 then
      begin
        L.Sub_005B4544($1AA);
        L.Sub_005B47F4(FServerInfo.FName);
        L.Sub_005B47F4(FServerInfo.FMapFile);
        L.Sub_005B4774(FServerInfo.FField28);
        L.Sub_005B4760(FServerInfo.FField25);
        L.Sub_005B4838(FServerInfo.FField24);
        L.Sub_005B41B8(FField0520, 0, FField0666.Socket);
      end;
    finally
      XRecordPackage.Sub_005B3D2C(L);
    end;
  end;
end;

procedure TXLan.Sub_005BAD70;
begin
end;

procedure TXLan.Sub_005BAD74;
begin
  FField0666.OnConnect := Sub_005B73E4;
  FField0666.OnDisconnect := Sub_005B7528;
  FField0666.OnRead := Sub_005B7674;
  FServerSocket.SetOnClientEvent(2, Sub_005B73E4);
  FServerSocket.SetOnClientEvent(3, Sub_005B7528);
  FServerSocket.SetOnClientEvent(0, Sub_005B7674);
end;

procedure TXLan.Sub_005BADD0(P: TXPackage);
begin
  if FMode = 0 then Exit;
  Sub_005BA194(P, nil, Sub_005BAB04(FServerInfo.FID), False);
end;

procedure TXLan.Sub_005BADFC(P: TXPackage);
begin
  if FMode = 0 then Exit;
  Sub_005BA3A4(P, nil, Sub_005BAB04(FServerInfo.FID), False);
end;

procedure TXLan.Sub_005BAE28(ARoute: Integer; AData: TOSWParserStruct);
var
  O: TXPackageWriter;
  L: TMemoryStream;
begin
  if (FMode <> 0) and (AData <> nil) then
  begin
    if ARoute = cSyncTimeMessage then   { PORT: SendTimeOften }
    begin
      SyncTimeSent := GetTickCount64;
      SyncTimeScript := SyncTimeSent;
    end;
    L := TMemoryStream.Create;
    O := XRecordPackage.Sub_005B3D08;
    try
      O.Sub_005B4544($32);
      O.Sub_005B4774(ARoute);
      AData.Sub_008982D4(L);
      O.Sub_005B4620(L.Memory^, L.Size);
      Sub_005BA194(O, FField0517, nil, False);
    finally
      XRecordPackage.Sub_005B3D2C(O);
      L.Free;
    end;
  end;
end;

{ PORT. The scripts send the host's time every 5 s; the clients then change their speed for the next time (4.6). Sent
  more often, a client that ran ahead during a stall of the host is held back sooner. The client's formula sets the
  speed anew with each message, it does not add up. The message is sent only while the scripts send theirs, but
  also after a long stall of the host: then the clients need it most. }
procedure TXLan.SyncSendTime(ATime, ASpeed: Single; Late: Boolean);
var
  Data: TOSWParserStruct;
  Now_, Script: QWord;
  Before: Integer;
begin
  Now_ := GetTickCount64;
  if not (FMode in [2..3]) or (SyncTimeScript = 0) or (Now_ - SyncTimeScript > 60000) then Exit;
  if Now_ - SyncTimeSent < cSyncTimeMs then
    if not Late or (Now_ - SyncTimeSent < cSyncTimeMs div 4) then Exit;
  Script := SyncTimeScript;
  Before := BytesSent[0];
  Data := TOSWParserStruct.Create(nil);
  try
    Data.Sub_0089713C('t', ATime);
    Data.Sub_0089713C('s', ASpeed);
    Sub_005BAE28(cSyncTimeMessage, Data);
  finally
    Data.Free;
  end;
  SyncTimeScript := Script;
  with SyncGuardCount[sgSendTimeOften] do
  begin
    Inc(Acted);
    Inc(Packages);
    Inc(Bytes, BytesSent[0] - Before + 14);
  end;
end;

function TXLan.Sub_005BAEE4: TXLanClientInfoBase;
begin
  Result := TXLanClientInfoBase.Create;
end;

function TXLan.Sub_005BAEF4: TXLanServerInfoBase;
begin
  Result := TXLanServerInfoBase.Create;
end;

function TXLan.Sub_005BAF04: Integer;
begin
  Result := GameUnit205.Sub_005A3D98;
end;

procedure TXLan.Sub_005BAF0C;
var
  L: TXPackageWriter;
begin
  L := nil;
  try
    L := XRecordPackage.Sub_005B3D08;
    L.Sub_005B4544($19A);
    L.Sub_005B47F4(cClientVersion);
    L.Sub_005B47F4(FField0159);
    L.Sub_005B47F4(FField0519);
    L.Sub_005B47F4(FField0522);
    L.Sub_005B47F4(FField0516);
    L.Sub_005B41B8(0, 0, FField0666.Socket);
  finally
    XRecordPackage.Sub_005B3D2C(L);
  end;
end;

procedure TXLan.Sub_005BAFC8;
var
  L: TXPackageWriter;
begin
  L := nil;
  try
    L := XRecordPackage.Sub_005B3D08;
    if FField0520 = 0 then
    begin
      L.Sub_005B4544($198);
      L.Sub_005B47F4(cClientVersion);
      L.Sub_005B47F4(FField0159);
      L.Sub_005B47F4(FField0519);
      L.Sub_005B47F4(FField0522);
      L.Sub_005B47F4(FField0516);
      L.Sub_005B47F4(FField0521);
      L.Sub_005B47F4(FField0518);
      L.Sub_005B47F4(FField0523);
      L.Sub_005B41B8(0, 0, FField0666.Socket);
    end
    else
    begin
      L.Sub_005B4544($1B3);
      L.Sub_005B47F4(FField0522);
      L.Sub_005B47F4(FField0521);
      L.Sub_005B47F4(FField0518);
      L.Sub_005B47F4(FField0523);
      L.Sub_005B41B8(FField0520, 0, FField0666.Socket);
    end;
  finally
    XRecordPackage.Sub_005B3D2C(L);
  end;
end;

function TXLan.Sub_005BB11C: AnsiString;
begin
  if FField0666 <> nil then Result := FField0666.Host else Result := '';
end;

procedure TXLan.Sub_005BB144(const AHost: AnsiString);
begin
  if FField0666 <> nil then FField0666.Host := AHost;
end;

function TXLan.Sub_005BB154: Word;
begin
  if FField0666 <> nil then Result := Word(FField0666.Port) else Result := 0;
end;

procedure TXLan.Sub_005BB164(APort: Word);
begin
  if FField0666 <> nil then FField0666.Port := APort;
end;

end.
