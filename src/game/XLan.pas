unit XLan;

interface

uses Classes, SyncObjs, OSWSerializer, {$IFDEF LINUX}lNet, Sockets{$ELSE}ScktComp, WinSock{$ENDIF},
  XRecordPackage, XLanPublicServer, OSWPersistentClasses,
  {$IFNDEF LINUX}IdSocketHandle, IdUDPBase, IdUDPClient, IdUDPServer, {$ENDIF}XLanCommands;

type
  TXLanMode = (lmNone, lmClient, lmOpenServer, lmCloseServer); // @size $01
  TXLan = class;
  TXLanClientInfoBase = class;

  TXLanServerInfoBase = class(TObject) // @size $2C
  public
    GameName: AnsiString; // @offset $04
    MapFile: AnsiString; // @offset $08
    MaxPlayers: Integer; // @offset $0C
    Host: AnsiString; // @offset $10
    Secured: Boolean; // @offset $14
    Password: AnsiString; // @offset $18
    ID: Integer; // @offset $1C
    ProtocolVersion: Integer; // @offset $20
    BattleFieldMode: Byte; // @offset $24
    FogOfWar: Boolean; // @offset $25
    Money: Integer; // @offset $28
    procedure ReadFromPackage(Packet: TXPackage); virtual; // @addr $5B4E18 @slot $00
    procedure WriteToPackage(Packet: TXPackageWriter); virtual; // @addr $5B4E7C @slot $04
    constructor Create; virtual; // @addr $5B4DC8 @slot $08
    procedure Reset; virtual; // @addr $5B4EE0 @slot $0C
    procedure WriteToParser(Node: TOSWParserStruct); virtual; // @addr $5B4EF0 @slot $10
    destructor Destroy; override; // @addr $5B4DF0
  end;

  TXLanClientInfoBase = class(TObject) // @size $1C
  public
    Name: AnsiString; // @offset $04
    Nick: AnsiString; // @offset $08
    Spectator: Boolean; // @offset $0C
    ID: Integer; // @offset $10
    Team: ShortInt; // @offset $14
    Score: Integer; // @offset $18
    procedure ReadFromPackage(Packet: TXPackage); virtual; // @addr $5B4D28 @slot $00
    procedure WriteToPackage(Packet: TXPackageWriter); virtual; // @addr $5B4D70 @slot $04
    procedure Reset; virtual; // @addr $5B4DB8 @slot $08
    constructor Create; virtual; // @addr $5B4CE0 @slot $0C
    destructor Destroy; override; // @addr $5B4D00
  end;

  TXLanClientNotify = procedure(sender: TXLan; user: TXLanClientInfoBase) of object;
  TXLanSendNotify = procedure(sender: TXLan; user: TXLanClientInfoBase; userpackage: TXPackage) of object;
  TXLanClientTerminated = procedure(sender: TXLan; code: Integer) of object;

  TSendDataThread = class;

  TXLan = class(TObject) // @size $E4
  public
    function GetClientInfoByID(ID: Integer): TXLanClientInfoBase; // @addr $5BAB04
    function GetClientInfo(Index: Integer): TXLanClientInfoBase; // @addr $5BAAE0
  public
{$IFDEF LINUX}
    FServerSocket, FPublicServerSocket: TLTCP;
{$ELSE}
    FServerSocket: TServerSocket; // @offset $04
    FPublicServerSocket: TClientSocket; // @offset $08
    FDiscoveryServer: TIdUDPServer; // @offset $0C
    FDiscoveryClient: TIdUDPClient; // @offset $10
{$ENDIF}
    FDiscoveredServers: TPersistentObjectList; // @offset $14
    FClients: TPersistentObjectList; // @offset $18
    FMode: TXLanMode; // @offset $1C
    FMyClientInfo: TXLanClientInfoBase; // @offset $20
    FServerInfo: TXLanServerInfoBase; // @offset $24
    FDisconnectEvent: TXLanClientNotify; // @offset $28
    FConnectEvent: TXLanClientNotify; // @offset $30
    FPacketEvent: TXLanSendNotify; // @offset $38
    FErrorEvent: TXLanClientNotify; // @offset $40
    FTerminatedEvent: TXLanClientTerminated; // @offset $48
    FClientInfoChangedEvent: TXLanClientNotify; // @offset $50
    FServersChangedEvent: TNotifyEvent; // @offset $58
    BytesReceived: Int64; // @offset $60
    BytesSent: Int64; // @offset $68
    FProject: TObject; // @offset $70
    FSelectParser: TOSWParserStruct; // @offset $74
    FParserID: Integer; // @offset $78
    FPublicServer: TXLanPublicServer; // @offset $7C
    FMyInfoID: Integer; // @offset $80
    FMyInfoName: AnsiString; // @offset $84
    FMyEmail: AnsiString; // @offset $88
    FMyPassword: AnsiString; // @offset $8C
    FMyCountry: AnsiString; // @offset $90
    FMyCDKey: AnsiString; // @offset $94
    FPublicServerGetRegIDFrom: Integer; // @offset $98
    FPublicServerGetRegIDTo: Integer; // @offset $9C
    FPublicServerGetRegMessage: AnsiString; // @offset $A0
    FClientBuildVersion: AnsiString; // @offset $A4
    FPublicServerProfScore: Integer; // @offset $A8
    FPublicServerProfGamesPlayed: Integer; // @offset $AC
    FPublicServerProfGamesWin: Integer; // @offset $B0
    FPublicServerProfLastGame: TDateTime; // @offset $B8
    FMyProfInfo: AnsiString; // @offset $C0
    FUpdateThread: TSendDataThread; // @offset $C4
    FNoDelayOption: Boolean; // @offset $C8
    FCustErrHandler: Boolean; // @offset $C9
    FCustErrEvent: Integer; // @offset $CC
    FCustErrCode: Integer; // @offset $D0
    FPublicServerIsReconnection: Boolean; // @offset $D4
    FReconnectMasterID: Integer; // @offset $D8
    FReconnectSessionID: Integer; // @offset $DC
    FPendingServerEvent: Integer; // @offset $E0
    procedure PublicSrvReconDone; // @addr $5B5CC8
    procedure ShutDown(Tag: Integer); // @addr $5B5CA8
    procedure PublicSrvEnter(const Host: AnsiString; Port: Integer); // @addr $5B5DB8
    function CreateGame(const Password: AnsiString): Boolean; // @addr $5B53A8
    procedure TerminateGame(Tag: Integer); // @addr $5B58A4
    procedure ClearClients; // @addr $5BAB3C
    function GetLanPort: Integer; // @unbound
    procedure SetLanPort(Port: Integer); // @addr $5B7278
    function GetServerInfo(Index: Integer): TXLanServerInfoBase; // @addr $5BAA84
    function GetServersCount: Integer; // @addr $5BAAA8
    function GetServerInfoByID(ID: Integer): TXLanServerInfoBase; // @addr $5BAAB0
{$IFDEF LINUX}
    procedure OnSocketError(const Message: AnsiString; Socket: TLSocket);
    procedure OnSocketConnect(Socket: TLSocket);
    procedure OnSocketDisconnect(Socket: TLSocket);
    procedure OnSocketRead(Socket: TLSocket);
    procedure OnCanSend(Socket: TLSocket);
    procedure ClientCallAction;
    procedure ServerCallAction;
    procedure PublicCallAction;
{$ELSE}
    procedure SetUDPPort(Port: Integer); // @addr $5B7298
    procedure OnSocketError(Sender: TObject; Socket: TCustomWinSocket;
      ErrorEvent: TErrorEvent; var ErrorCode: Integer); // @addr $5B72EC
    procedure OnSocketConnect(Sender: TObject; Socket: TCustomWinSocket); // @addr $5B73E4
    procedure OnSocketDisconnect(Sender: TObject; Socket: TCustomWinSocket); // @addr $5B7528
    procedure OnSocketRead(Sender: TObject; Socket: TCustomWinSocket); // @addr $5B7674
    procedure OnDiscoveryRead(Sender: TObject; Data: TStream; Binding: TIdSocketHandle); // @addr $5BA80C
{$ENDIF}
    procedure OnPackageRead(Sender: TXLanClientInfoBase; Packet: TXPackage); // @addr $5B77E4
    procedure OnServerPackageRead(Packet: TXPackage; Sender: TXLanClientInfoBase); // @addr $5B784C
    procedure OnClientPackageRead(Packet: TXPackage; Sender: TXLanClientInfoBase); // @addr $5B7BE0
    procedure OnPublicSrvPackageRead(Packet: TXPackage; Sender: TXLanClientInfoBase); // @addr $5B7F58
    procedure SendDataFrom(Packet: TXPackage; Sender, Receiver: TXLanClientInfoBase; IncludeSelf: Boolean); // @addr $5BA194
    procedure SendDataThreadedFrom(Packet: TXPackage; Sender, Receiver: TXLanClientInfoBase; IncludeSelf: Boolean); // @addr $5BA3A4
    procedure SendPackage(Packet: TXPackage; Receiver: TXLanClientInfoBase; IncludeSelf: Boolean); // @addr $5BA5C8
    procedure SendPackageThreaded(Packet: TXPackage; Receiver: TXLanClientInfoBase; IncludeSelf: Boolean); // @addr $5BA5E4
    procedure SendPackageToServer(Packet: TXPackage); // @addr $5BADD0
    procedure SendPackageToServerThreaded(Packet: TXPackage); // @addr $5BADFC
    procedure DoLanClientConnect(Info: TXLanClientInfoBase); virtual; // @addr $5BA600 @slot $00
    procedure SendDataThreadTerminate; // @addr $5B5190
    function ConnectGame(const agamepsw, ahost: AnsiString; bspec: Boolean): Boolean; // @addr $5B5254
    procedure SrvSetMapFile(const amap: AnsiString); // @addr $5B5664
    procedure SrvSetBattleFieldMode(const amode: Byte); // @addr $5B5684
    procedure SrvSetFogOfWarMode(const amode: Boolean); // @addr $5B5690
    procedure SrvSetMoney(const amoney: Integer); // @addr $5B569C
    procedure SrvSetClientScore(aclientid, ascore: Integer); // @addr $5B56A8
    procedure SetMyScore(const ascore: Integer); // @addr $5B5754
    procedure SetMyTeam(const ateam: ShortInt); // @addr $5B575C
    procedure LockServer; // @addr $5B5768
    procedure KillClient(aip: Integer); // @addr $5B5BA0
    procedure PublicSrvReconnect(masterid: Integer); // @addr $5B5CE0
    procedure PublicSrvReconnectBySID(sid: Integer); // @addr $5B5D4C
    procedure PublicSrvLeave; // @addr $5B5E20
    procedure PublicSrvCloseSession; // @addr $5B5E88
    procedure PublicSrvWrongCloseSession; // @addr $5B5F08
    procedure PublicSrvExistUser(const semail: AnsiString); // @addr $5B5F80
    procedure PublicSrvForgotPassword(const semail: AnsiString); // @addr $5B5FF8
    procedure PublicSrvSendMessage(idprivate: Integer; const smsg: AnsiString); // @addr $5B6070
    procedure PublicSrvSendSessionMessage(idprivate: Integer; const smsg: AnsiString); // @addr $5B6114
    procedure PublicSrvSendSessionParser(idprivate, idparser: Integer; Parser: TOSWParserStruct); // @addr $5B61B8
    procedure PublicSrvUpdateServerInfo; // @addr $5B63D4
    procedure PublicSrvUpdateClientInfo(idclient: Integer); // @addr $5B6448
    procedure PublicSrvUpdateMySessionInfo; // @addr $5B64C0
    procedure PublicSrvUpdateTopUsers(acount: Integer); // @addr $5B652C
    procedure PublicSrvSelectFriends(limit, offset: Integer); // @addr $5B65A4
    procedure PublicSrvUpdateFriends(AFriend, status: Integer); // @addr $5B662C
    procedure PublicSrvDeleteFriends(AFriend: Integer); // @addr $5B66B4
    procedure PublicSrvSelectChats(AFriend, limit, offset, stat: Integer); // @addr $5B672C
    procedure PublicSrvUpdateChats(id, stat: Integer); // @addr $5B6894
    procedure PublicSrvDeleteChats(id: Integer); // @addr $5B691C
    procedure PublicSrvSelectClans(id, limit, offset, order: Integer); // @addr $5B6994
    procedure PublicSrvDeleteClans(id: Integer); // @addr $5B6BB8
    procedure PublicSrvSelectMembers(userid, clanid, limit, offset: Integer); // @addr $5B6C30
    procedure PublicSrvInsertMembers(clanid, userid: Integer); // @addr $5B6CD0
    procedure PublicSrvDeleteMembers(clanid, userid: Integer); // @addr $5B6D58
    procedure PublicSrvSelectAdmins; // @addr $5B6DE0
    procedure PublicSrvUpdateAdmins(userid, status: Integer); // @addr $5B6E4C
    procedure PublicSrvDeleteAdmins(userid: Integer); // @addr $5B6ED4
    procedure PublicSrvBanningAdmins(userid, ban: Integer); // @addr $5B6F4C
    procedure PublicSrvSelectStats; // @addr $5B6FD4
    procedure PublicSrvDeleteStats; // @addr $5B70C8
    procedure PublicSrvGetSessions; // @addr $5B7134
    procedure PublicSrvPingLock; // @addr $5B71A0
    procedure PublicSrvPingUnlock; // @addr $5B720C
    function GetPublicSrvMode: Boolean; // @addr $5B72C0
    procedure SetMyNick(const anick: AnsiString); // @addr $5B72C8
    procedure SetNoDelayOption(opt: Boolean); // @addr $5BA098
    function SetSockOptNoDelay(Option: Boolean): Integer; overload; // @addr $5BA0AC
{$IFDEF LINUX}
    function SetSockOptNoDelay(Option: Boolean; Socket: TLSocket): Integer; overload;
{$ELSE}
    function SetSockOptNoDelay(Option: Boolean; Socket: TCustomWinSocket): Integer; overload;
    function SetSockOptKeepAlive(Option: Boolean; Socket: TCustomWinSocket): Integer;
{$ENDIF}
    procedure RefreshServersList; // @addr $5BA9D0
    function GetClientsCount: Integer; // @addr $5BAB34
    procedure SendParser(const aid: Integer; Parser: TOSWParserStruct); // @addr $5BAE28
    function GetMyIPAddress: Integer; // @addr $5BAF04
    procedure PublicSrvLogin; // @addr $5BAF0C
    procedure PublicSrvRegister; // @addr $5BAFC8
    function GetClientSocketHost: AnsiString; // @addr $5BB11C
    procedure SetClientSocketHost(const val: AnsiString); // @addr $5BB144
    function GetClientSocketPort: Word; // @addr $5BB154
    procedure SetClientSocketPort(val: Word); // @addr $5BB164
    procedure PublicSrvInsertChats(recid, stat: Integer; mess: AnsiString); // @addr $5B67CC
    procedure PublicSrvInsertClans(clname: AnsiString; status: Integer); // @addr $5B6A34
    procedure PublicSrvUpdateClans(id, status: Integer; clname: AnsiString); // @addr $5B6AF0
    procedure UpdateMyServerInfo; // @addr $5BAC08
    procedure UpdateMyInfo; // @addr $5BAB54
    procedure DoLanClientDisconnect(Info: TXLanClientInfoBase); virtual; // @addr $5BA670 @slot $04
    procedure DoLanError(Info: TXLanClientInfoBase); virtual; // @addr $5BA718 @slot $08
    procedure DoLanTerminated(Tag: Integer); virtual; // @addr $5BA784 @slot $0C
    procedure DoLanClientInfoChanged(Info: TXLanClientInfoBase); virtual; // @addr $5BA7F4 @slot $10
    procedure DoLanClientRead(Info: TXLanClientInfoBase; Packet: TXPackage); virtual; // @addr $5BA6E4 @slot $14
    procedure DoOnChangeServersList; virtual; // @addr $5BA6FC @slot $18
    procedure DoLanOnParserReceive(Info: TXLanClientInfoBase); virtual; // @addr $5BA710 @slot $1C
    procedure DoLanOnCommand(Event: TLanEvent); virtual; // @addr $5BA714 @slot $20
    procedure DoCreateLan; virtual; // @addr $5BAD70 @slot $24
    procedure DoBeforeOpenConnection; virtual; // @addr $5BAD74 @slot $28
    function CreateClientInfo: TXLanClientInfoBase; virtual; // @addr $5BAEE4 @slot $2C
    function CreateServerInfo: TXLanServerInfoBase; virtual; // @addr $5BAEF4 @slot $30
    function GetChecksum: AnsiString; virtual; // @addr $5BA188 @slot $34
    constructor Create(Project: TObject); virtual; // @addr $5B4FDC @slot $38
    procedure PublicSrvSendChecksum; virtual; // @addr $5B6320 @slot $3C
    destructor Destroy; override; // @addr $5B51C4
    procedure PublicSrvSendPingTest; // @addr $5B62B4
    procedure PublicSrvUpdateStats(const UserIds: array of Integer); // @addr $5B7040
  end;

  TSendData = class(TObject) // @size $14
  public
    SenderID: Integer; // @offset $04
    ReceiverID: Integer; // @offset $08
    Socket: {$IFDEF LINUX}TLSocket{$ELSE}TCustomWinSocket{$ENDIF}; // @offset $0C
    Packet: TXPackage; // @offset $10
  end;

  TSendDataThread = class(TThread) // @size $4C
  private
    FPendingSends: TPersistentObjectList; // @offset $40
    FCurrentSend: TSendData; // @offset $44
    FPriorityQueueScale: Integer; // @offset $48
    FLock: SyncObjs.TCriticalSection;
    FWakeEvent: SyncObjs.TEvent;
    procedure SafeClean; // @addr $5BB178
    procedure SafeDelete; // @addr $5BB184
    procedure ChangePriority; // @addr $5BB1F0
  protected
    procedure Execute; override; // @addr $5BB19C @slot $04
  public
    constructor Create; virtual; // @addr $5BB228 @slot $08
    destructor Destroy; override; // @addr $5BB294
    function GetDataListCount: Integer; // @addr $5BB308
    procedure Send(Packet: TXPackage; SenderID, ReceiverID: Integer; Socket: {$IFDEF LINUX}TLSocket{$ELSE}TCustomWinSocket{$ENDIF}); // @addr $5BB2C4
    procedure CancelSocket(Socket: {$IFDEF LINUX}TLSocket{$ELSE}TCustomWinSocket{$ENDIF});
    procedure CancelAll;
    procedure Wake;
    property PriorityQueueScale: Integer read FPriorityQueueScale write FPriorityQueueScale;
  end;

function IPIntToStr(Address: Integer): AnsiString; // @addr $5B4CC4
function IPStrToInt(const Address: AnsiString): Integer; // @addr $5B4CB0

implementation

uses SysUtils, {$IFDEF FPC}{$IFNDEF LINUX}XPortSettings, {$ENDIF}{$ENDIF}{$IFNDEF LINUX}Windows, {$ENDIF}{$IFDEF LINUX}lCommon, lEvents, {$ENDIF}debug;

{$IFNDEF LINUX}
const
  cSIOKeepAliveVals = LongWord($98000004);
  cTcpKeepAliveIdleMs = LongWord(15000);
  cTcpKeepAliveIntervalMs = LongWord(3000);

type
  TTcpKeepAliveVals = record
    OnOff: LongWord;
    KeepAliveTime: LongWord;
    KeepAliveInterval: LongWord;
  end;

  TWSAIoctlProc = function(s: TSocket; dwIoControlCode: LongWord;
    lpvInBuffer: Pointer; cbInBuffer: LongWord;
    lpvOutBuffer: Pointer; cbOutBuffer: LongWord;
    var lpcbBytesReturned: LongWord;
    lpOverlapped: Pointer; lpCompletionRoutine: Pointer): Integer; stdcall;

var
  gWSAIoctlResolved: Boolean = False;
  gWSAIoctlProc: TWSAIoctlProc = nil;

procedure ResolveWSAIoctlProc;
var
  ModHandle: HMODULE;
begin
  if not gWSAIoctlResolved then
  begin
    gWSAIoctlResolved := True;
    ModHandle := GetModuleHandle('ws2_32.dll');
    if ModHandle <> 0 then
      @gWSAIoctlProc := GetProcAddress(ModHandle, 'WSAIoctl');
  end;
end;
{$ENDIF}

{ @routine $5B4CB0 IPStrToInt }
function IPStrToInt(const Address: AnsiString): Integer;
begin
  Result := {$IFDEF LINUX}Sockets.StrToHostAddr(Address).s_addr{$ELSE}inet_addr(PAnsiChar(Address)){$ENDIF};
end;
{ @end $5B4CB0 }

{ @routine $5B4CC4 IPIntToStr }
function IPIntToStr(Address: Integer): AnsiString;
{$IFDEF LINUX}
begin
  Result := Sockets.HostAddrToStr(TInAddr(Address));
{$ELSE}
var
  IP: TInAddr;
begin
  IP.S_addr := Address;
  Result := inet_ntoa(IP);
{$ENDIF}
end;
{ @end $5B4CC4 }

{ @routine $5B4CE0 TXLanClientInfoBase_Create }
constructor TXLanClientInfoBase.Create;
begin
end;
{ @end $5B4CE0 }

{ @routine $5B4D00 TXLanClientInfoBase_Destroy }
destructor TXLanClientInfoBase.Destroy;
begin
  inherited Destroy;
end;
{ @end $5B4D00 }

{ @routine $5B4D28 TXLanClientInfoBase_ReadFromPackage }
procedure TXLanClientInfoBase.ReadFromPackage(Packet: TXPackage);
begin
  Packet.ReadString(Name);
  Packet.ReadString(Nick);
  Packet.ReadBoolean(Spectator);
  Packet.ReadInteger(ID);
  Packet.ReadShortInt(Team);
  Packet.ReadInteger(Score);
end;
{ @end $5B4D28 }

{ @routine $5B4D70 TXLanClientInfoBase_WriteToPackage }
procedure TXLanClientInfoBase.WriteToPackage(Packet: TXPackageWriter);
begin
  Packet.WriteString(Name);
  Packet.WriteString(Nick);
  Packet.WriteBoolean(Spectator);
  Packet.WriteInteger(ID);
  Packet.WriteShortInt(Byte(Team));
  Packet.WriteInteger(Score);
end;
{ @end $5B4D70 }

{ @routine $5B4DB8 TXLanClientInfoBase_Reset }
procedure TXLanClientInfoBase.Reset;
begin
  Name := '';
end;
{ @end $5B4DB8 }

{ @routine $5B4DC8 TXLanServerInfoBase_Create }
constructor TXLanServerInfoBase.Create;
begin
  ProtocolVersion := 200002;
end;
{ @end $5B4DC8 }

{ @routine $5B4DF0 TXLanServerInfoBase_Destroy }
destructor TXLanServerInfoBase.Destroy;
begin
  inherited Destroy;
end;
{ @end $5B4DF0 }

{ @routine $5B4E18 TXLanServerInfoBase_ReadFromPackage }
procedure TXLanServerInfoBase.ReadFromPackage(Packet: TXPackage);
begin
  Packet.ReadString(GameName);
  Packet.ReadString(MapFile);
  Packet.ReadInteger(MaxPlayers);
  Packet.ReadInteger(ProtocolVersion);
  Packet.ReadString(Host);
  Packet.ReadBoolean(Secured);
  Packet.ReadByte(BattleFieldMode);
  Packet.ReadBoolean(FogOfWar);
  Packet.ReadInteger(Money);
end;
{ @end $5B4E18 }

{ @routine $5B4E7C TXLanServerInfoBase_WriteToPackage }
procedure TXLanServerInfoBase.WriteToPackage(Packet: TXPackageWriter);
begin
  Packet.WriteString(GameName);
  Packet.WriteString(MapFile);
  Packet.WriteInteger(MaxPlayers);
  Packet.WriteInteger(ProtocolVersion);
  Packet.WriteString(Host);
  Packet.WriteBoolean(Secured);
  Packet.WriteByte(BattleFieldMode);
  Packet.WriteBoolean(FogOfWar);
  Packet.WriteInteger(Money);
end;
{ @end $5B4E7C }

{ @routine $5B4EE0 TXLanServerInfoBase_Reset }
procedure TXLanServerInfoBase.Reset;
begin
  MapFile := '';
end;
{ @end $5B4EE0 }

{ @routine $5B4EF0 TXLanServerInfoBase_WriteToParser }
procedure TXLanServerInfoBase.WriteToParser(Node: TOSWParserStruct);
begin
  if Node <> nil then
  begin
    Node.WriteAsString('Name', GameName);
    Node.WriteAsString('MapFile', MapFile);
    Node.WriteAsInteger('MaxPlayers', MaxPlayers);
    Node.WriteAsInteger('ProtocolVer', ProtocolVersion);
    Node.WriteAsString('Host', Host);
    Node.WriteAsInteger('ID', ID);
    Node.WriteAsBoolean('Secured', Secured);
  end;
end;
{ @end $5B4EF0 }

{ @routine $5B4FDC TXLan_Create }
constructor TXLan.Create(Project: TObject);
begin
  FProject := Project;
  FMyClientInfo := CreateClientInfo;
  FServerInfo := CreateServerInfo;
  FMode := lmNone;
  FDiscoveredServers := TPersistentObjectList.Create;
  FClients := TPersistentObjectList.Create;
{$IFDEF LINUX}
  FServerSocket := TLTCP.Create(nil);
  FServerSocket.ReuseAddress := True;
  FPublicServerSocket := TLTCP.Create(nil);
  SetLanPort(31523);
  FPublicServerSocket.OnError := OnSocketError;
  FServerSocket.OnError := OnSocketError;
{$ELSE}
  FDiscoveryServer := TIdUDPServer.Create(nil);
  FDiscoveryClient := TIdUDPClient.Create(nil);
  FServerSocket := TServerSocket.Create(nil);
  FPublicServerSocket := TClientSocket.Create(nil);
  SetLanPort(31523);
  SetUDPPort(31524);
  FDiscoveryServer.OnUDPRead := OnDiscoveryRead;
  FPublicServerSocket.OnError := OnSocketError;
  FServerSocket.OnClientError := OnSocketError;
{$ENDIF}
  FMyClientInfo.ID := LocalIPAddress;
  FServerInfo.ID := LocalIPAddress;
  FServerInfo.Host := LocalHost;
  FSelectParser := TOSWParserStruct.Create(nil);
  FUpdateThread := TSendDataThread.Create;
  FNoDelayOption := True;
  FCustErrHandler := False;
  FCustErrEvent := 0;
  FCustErrCode := 0;
  FPublicServerIsReconnection := False;
  FReconnectMasterID := 0;
  FReconnectSessionID := 0;
  FPendingServerEvent := 0;
end;
{ @end $5B4FDC }

{ @routine $5B5190 TXLan_SendDataThreadTerminate }
procedure TXLan.SendDataThreadTerminate;
begin
  if not FUpdateThread.Terminated then
  begin
    FUpdateThread.Terminate;
    FUpdateThread.Wake;
    if FUpdateThread.Suspended then
      FUpdateThread.Resume;
    FUpdateThread.WaitFor;
  end;
end;
{ @end $5B5190 }

{ @routine $5B51C4 TXLan_Destroy }
destructor TXLan.Destroy;
begin
  SendDataThreadTerminate;
  FUpdateThread.Free;
  TerminateGame(0);
  ClearClients;
  FPublicServerSocket.Free;
  FServerSocket.Free;
  {$IFNDEF LINUX}FDiscoveryServer.Free;{$ENDIF}
  FDiscoveredServers.CleanFree;
  FClients.Free;
  FMyClientInfo.Free;
  FServerInfo.Free;
  FSelectParser.Free;
  {$IFNDEF LINUX}FDiscoveryClient.Free;{$ENDIF}
  inherited Destroy;
end;
{ @end $5B51C4 }

{ @routine $5B5254 TXLan_ConnectGame }
function TXLan.ConnectGame(const agamepsw, ahost: AnsiString; bspec: Boolean): Boolean;
var
  Writer: TXPackageWriter;
begin
  TerminateGame(0);
  FMode := lmClient;
  {$IFDEF FPC}{$IFNDEF LINUX}BlockLocalSimulationShortcuts;{$ENDIF}{$ENDIF}
  FServerInfo.Password := agamepsw;
  FMyClientInfo.Spectator := bspec;
  Writer := nil;
  if GetPublicSrvMode then
  begin
    FServerInfo.ID := StrToIntDef(ahost, 0);
    FMyClientInfo.ID := FMyInfoID;
    try
      Writer := CreatePackage;
      Writer.MakePackage(414);
      Writer.WriteInteger(FServerInfo.ID);
      Writer.WriteDataToSocket(FMyInfoID, 0, FPublicServerSocket.{$IFDEF LINUX}Iterator{$ELSE}Socket{$ENDIF});
      Writer.MakePackage(101);
      Writer.WriteString(agamepsw);
      FMyClientInfo.WriteToPackage(Writer);
      Writer.WriteDataToSocket(FMyInfoID, 0, FPublicServerSocket.{$IFDEF LINUX}Iterator{$ELSE}Socket{$ENDIF});
      DoCreateLan;
    finally
      FreePackage(Writer);
    end;
  end
  else
  begin
    FMyInfoID := LocalIPAddress;
    FServerInfo.ID := 0;
    FMyClientInfo.ID := FMyInfoID;
    FPublicServerSocket.Host := ahost;
    DoBeforeOpenConnection;
    FPublicServerSocket.{$IFDEF LINUX}Connect(FPublicServerSocket.Host, FPublicServerSocket.Port){$ELSE}Open{$ENDIF};
    DoCreateLan;
  end;
  Result := True;
end;
{ @end $5B5254 }

{ @routine $5B53A8 TXLan_CreateGame }
function TXLan.CreateGame(const Password: AnsiString): Boolean;
var
  Writer: TXPackageWriter;
begin
  TerminateGame(0);
  Writer := nil;
  try
    Writer := CreatePackage;
    FMode := lmOpenServer;
    {$IFDEF FPC}{$IFNDEF LINUX}BlockLocalSimulationShortcuts;{$ENDIF}{$ENDIF}
    FServerInfo.Host := LocalHost;
    FMyClientInfo.Spectator := False;
    FClients.Add(FMyClientInfo);
    if GetPublicSrvMode then
    begin
      FServerInfo.Secured := False;
      FServerInfo.Password := '';
      FServerInfo.ID := FMyInfoID;
      FMyClientInfo.ID := FMyInfoID;
      Writer.MakePackage(412);
      Writer.WriteInteger(FServerInfo.MaxPlayers);
      Writer.WriteShortString(Password);
      Writer.WriteShortString(FServerInfo.GameName);
      Writer.WriteShortString(FServerInfo.MapFile);
      Writer.WriteInteger(FServerInfo.Money);
      Writer.WriteBoolean(FServerInfo.FogOfWar);
      Writer.WriteByte(FServerInfo.BattleFieldMode);
      Writer.WriteDataToSocket(FMyInfoID, 0, FPublicServerSocket.{$IFDEF LINUX}Iterator{$ELSE}Socket{$ENDIF});
      DoCreateLan;
      DoLanClientConnect(FMyClientInfo);
    end
    else
    begin
      FServerInfo.Secured := Password <> '';
      FServerInfo.Password := Password;
      FMyInfoID := LocalIPAddress;
      FServerInfo.ID := FMyInfoID;
      FMyClientInfo.ID := FMyInfoID;
      DoBeforeOpenConnection;
      FServerSocket.{$IFDEF LINUX}Listen(FServerSocket.Port){$ELSE}Open{$ENDIF};
      DoCreateLan;
      DoLanClientConnect(FMyClientInfo);
      Writer.MakePackage(2);
      FServerInfo.WriteToPackage(Writer);
{$IFNDEF LINUX}
      FDiscoveryClient.Host := '255.255.255.255';
      FDiscoveryClient.Active := True;
      FDiscoveryClient.BroadcastEnabled := True;
      Writer.WriteDataToSocket(FServerInfo.ID, 0, FDiscoveryClient);
      FDiscoveryClient.BroadcastEnabled := False;
{$ENDIF}
    end;
  finally
    FreePackage(Writer);
  end;
  Result := FMode in [lmOpenServer, lmCloseServer];
end;
{ @end $5B53A8 }

{ @routine $5B5664 TXLan_SrvSetMapFile }
procedure TXLan.SrvSetMapFile(const amap: AnsiString);
begin
  FServerInfo.MapFile := amap;
  UpdateMyServerInfo;
end;
{ @end $5B5664 }

{ @routine $5B5684 TXLan_SrvSetBattleFieldMode }
procedure TXLan.SrvSetBattleFieldMode(const amode: Byte);
begin
  FServerInfo.BattleFieldMode := amode;
  UpdateMyServerInfo;
end;
{ @end $5B5684 }

{ @routine $5B5690 TXLan_SrvSetFogOfWarMode }
procedure TXLan.SrvSetFogOfWarMode(const amode: Boolean);
begin
  FServerInfo.FogOfWar := amode;
  UpdateMyServerInfo;
end;
{ @end $5B5690 }

{ @routine $5B569C TXLan_SrvSetMoney }
procedure TXLan.SrvSetMoney(const amoney: Integer);
begin
  FServerInfo.Money := amoney;
  UpdateMyServerInfo;
end;
{ @end $5B569C }

{ @routine $5B56A8 TXLan_SrvSetClientScore }
procedure TXLan.SrvSetClientScore(aclientid, ascore: Integer);
var
  Client: TXLanClientInfoBase;
  Writer: TXPackageWriter;
begin
  Client := GetClientInfoByID(aclientid);
  if Client <> nil then Client.Score := ascore;
  Writer := nil;
  if (FMode in [lmOpenServer, lmCloseServer]) and GetPublicSrvMode then
    try
      Writer := CreatePackage;
      Writer.MakePackage($1B7);
      Writer.WriteInteger(aclientid);
      Writer.WriteInteger(ascore);
      Writer.WriteDataToSocket(FMyInfoID, 0, FPublicServerSocket.{$IFDEF LINUX}Iterator{$ELSE}Socket{$ENDIF});
    finally
      FreePackage(Writer);
    end;
end;
{ @end $5B56A8 }

{ @routine $5B5754 TXLan_SetMyScore }
procedure TXLan.SetMyScore(const ascore: Integer);
begin
  FMyClientInfo.Score := ascore;
end;
{ @end $5B5754 }

{ @routine $5B575C TXLan_SetMyTeam }
procedure TXLan.SetMyTeam(const ateam: ShortInt);
begin
  FMyClientInfo.Team := ateam;
  UpdateMyInfo;
end;
{ @end $5B575C }

{ @routine $5B5768 TXLan_LockServer }
procedure TXLan.LockServer;
var
  Writer: TXPackageWriter;
  I: Integer;
begin
  if FMode = lmOpenServer then
  begin
    FMode := lmCloseServer;
    Writer := CreatePackage;
    try
      if not GetPublicSrvMode then
      begin
        Writer.MakePackage(3);
{$IFNDEF LINUX}
        FDiscoveryClient.Host := '255.255.255.255';
        FDiscoveryClient.Active := True;
        FDiscoveryClient.BroadcastEnabled := True;
        Writer.WriteDataToSocket(FServerInfo.ID, 0, FDiscoveryClient);
        FDiscoveryClient.BroadcastEnabled := False;
{$ENDIF}
      end
      else
      begin
        Writer.MakePackage(418);
        Writer.WriteInteger(GetClientsCount);
        for I := 0 to GetClientsCount - 1 do
        begin
          Writer.WriteInteger(GetClientInfo(I).ID);
          Writer.WriteShortInt(Byte(GetClientInfo(I).Team));
        end;
        Writer.WriteDataToSocket(FMyInfoID, 0, FPublicServerSocket.{$IFDEF LINUX}Iterator{$ELSE}Socket{$ENDIF});
      end;
    finally
      FreePackage(Writer);
    end;
  end;
end;
{ @end $5B5768 }

{ @routine $5B58A4 TXLan_TerminateGame }
procedure TXLan.TerminateGame(Tag: Integer);
var
  PreviousMode: TXLanMode;
  I: Integer;
  Writer: TXPackageWriter;
begin
  PreviousMode := FMode;
  if PreviousMode <> lmNone then
  begin
    {$IFNDEF UTILITY}debug.Info('TXLan.Terminate'){$ENDIF};
    Writer := nil;
    FMode := lmNone;
    try
      if not GetPublicSrvMode then
      begin
        FPublicServerSocket.OnConnect := nil;
        FPublicServerSocket.OnDisconnect := nil;
        FPublicServerSocket.{$IFDEF LINUX}OnReceive{$ELSE}OnRead{$ENDIF} := nil;
        {$IFDEF LINUX}FPublicServerSocket.OnCanSend := nil;{$ENDIF}
        FServerSocket.{$IFDEF LINUX}OnAccept{$ELSE}OnClientConnect{$ENDIF} := nil;
        FServerSocket.{$IFDEF LINUX}OnDisconnect{$ELSE}OnClientDisconnect{$ENDIF} := nil;
        FServerSocket.{$IFDEF LINUX}OnReceive{$ELSE}OnClientRead{$ENDIF} := nil;
        {$IFDEF LINUX}FServerSocket.OnCanSend := nil;{$ENDIF}
      end
      else
        FPublicServer.LeaveSession(FPublicServer.GetClientByID(FMyInfoID));
      DoLanTerminated(Tag);
      Writer := CreatePackage;
      for I := 0 to GetClientsCount - 1 do
        DoLanClientDisconnect(GetClientInfo(I));
      if GetPublicSrvMode then
      begin
        ClearClients;
        Writer.MakePackage(416);
        Writer.WriteDataToSocket(FMyInfoID, 0, FPublicServerSocket.{$IFDEF LINUX}Iterator{$ELSE}Socket{$ENDIF});
      end
      else
      begin
        case PreviousMode of
          lmClient: ClearClients;
          lmOpenServer, lmCloseServer:
            begin
              ClearClients;
              if not GetPublicSrvMode then
              begin
                Writer.MakePackage(3);
{$IFNDEF LINUX}
                FDiscoveryClient.Host := '255.255.255.255';
                FDiscoveryClient.Active := True;
                FDiscoveryClient.BroadcastEnabled := True;
                Writer.WriteDataToSocket(FServerInfo.ID, 0, FDiscoveryClient);
                FDiscoveryClient.BroadcastEnabled := False;
{$ENDIF}
              end;
            end;
        end;
        FMyInfoID := 0;
      end;
    finally
      FreePackage(Writer);
      FMode := lmNone;
    end;
    FMyClientInfo.Reset;
    FServerInfo.Reset;
    if not GetPublicSrvMode then
    begin
      if FUpdateThread <> nil then FUpdateThread.CancelAll;
      FPublicServerSocket.{$IFDEF LINUX}Disconnect{$ELSE}Close{$ENDIF};
      FServerSocket.{$IFDEF LINUX}Disconnect{$ELSE}Close{$ENDIF};
      {$IFNDEF LINUX}
      with FPublicServerSocket do
      begin
        OnConnect := nil;
        OnDisconnect := nil;
        OnRead := nil;
      end;
      FServerSocket.OnClientConnect := nil;
      FServerSocket.OnClientDisconnect := nil;
      FServerSocket.OnClientRead := nil;
      {$ENDIF}
    end;
  end;
end;
{ @end $5B58A4 }

{ @routine $5B5BA0 TXLan_KillClient }
procedure TXLan.KillClient(aip: Integer);
var
  Client: TXLanClientInfoBase;
  I: Integer;
  Writer: TXPackageWriter;
{$IFNDEF LINUX}
  RemoteAddr: TSockAddrIn;
{$ENDIF}
begin
  if FMode in [lmOpenServer, lmCloseServer] then
  begin
    Client := GetClientInfoByID(aip);
    if Client = nil then Exit;
    if GetPublicSrvMode then
    begin
      Writer := CreatePackage;
      try
        Writer.MakePackage(437);
        Writer.WriteInteger(aip);
        Writer.WriteDataToSocket(FMyInfoID, 0, FPublicServerSocket.{$IFDEF LINUX}Iterator{$ELSE}Socket{$ENDIF});
      finally
        FreePackage(Writer);
      end;
    end
    else
{$IFDEF LINUX}
    begin
      FServerSocket.IterReset;
      while FServerSocket.IterNext do
        if (FServerSocket.Iterator.UserData <> nil) and
           (FServerSocket.Iterator.NetAddress.s_addr = aip) then
        begin
          FServerSocket.Iterator.Disconnect;
          Break;
        end;
    end;
{$ELSE}
      for I := FServerSocket.Socket.ActiveConnections - 1 downto 0 do
        if FServerSocket.Socket.Connections[I].Data <> nil then
        begin
          RemoteAddr := FServerSocket.Socket.Connections[I].RemoteAddr;
          if aip = Integer(RemoteAddr.sin_addr.S_addr) then
          begin
            FServerSocket.Socket.Connections[I].Close;
            Break;
          end;
        end;
{$ENDIF}
  end;
end;
{ @end $5B5BA0 }

{ @routine $5B5CA8 TXLan_ShutDown }
procedure TXLan.ShutDown(Tag: Integer);
begin
  TerminateGame(Tag);
  if GetPublicSrvMode then PublicSrvLeave;
end;
{ @end $5B5CA8 }

{ @routine $5B5CC8 TXLan_PublicSrvReconDone }
procedure TXLan.PublicSrvReconDone;
begin
  FPublicServerIsReconnection := False;
  FReconnectMasterID := 0;
  FReconnectSessionID := 0;
end;
{ @end $5B5CC8 }

{ @routine $5B5CE0 TXLan_PublicSrvReconnect }
procedure TXLan.PublicSrvReconnect(masterid: Integer);
begin
  FPublicServerIsReconnection := True;
  FReconnectMasterID := masterid;
  FReconnectSessionID := 0;
  PublicSrvEnter(GetClientSocketHost, GetClientSocketPort);
end;
{ @end $5B5CE0 }

{ @routine $5B5D4C TXLan_PublicSrvReconnectBySID }
procedure TXLan.PublicSrvReconnectBySID(sid: Integer);
begin
  FPublicServerIsReconnection := True;
  FReconnectMasterID := 0;
  FReconnectSessionID := sid;
  PublicSrvEnter(GetClientSocketHost, GetClientSocketPort);
end;
{ @end $5B5D4C }

{ @routine $5B5DB8 TXLan_PublicSrvEnter }
procedure TXLan.PublicSrvEnter(const Host: AnsiString; Port: Integer);
begin
  ShutDown(0);
  SetLanPort(Port);
  {$IFNDEF UTILITY}debug.Assert(FPublicServer = nil, ''){$ENDIF};
  FPublicServer := TXLanPublicServer.Create;
  FPublicServerSocket.Host := Host;
  DoBeforeOpenConnection;
  FPublicServerSocket.{$IFDEF LINUX}Connect(FPublicServerSocket.Host, FPublicServerSocket.Port){$ELSE}Open{$ENDIF};
  {$IFNDEF LINUX}if FNoDelayOption then SetSockOptNoDelay(FNoDelayOption);{$ENDIF}
end;
{ @end $5B5DB8 }

{ @routine $5B5E20 TXLan_PublicSrvLeave }
procedure TXLan.PublicSrvLeave;
begin
  if GetPublicSrvMode then
  begin
    TerminateGame(0);
    DoLanOnCommand(leShutdown);
    {$IFNDEF UTILITY}debug.Assert(FPublicServer <> nil, ''){$ENDIF};
    FPublicServer.Free;
    FPublicServer := nil;
    if FUpdateThread <> nil then FUpdateThread.CancelAll;
    FPublicServerSocket.{$IFDEF LINUX}Disconnect{$ELSE}Close{$ENDIF};
    {$IFNDEF LINUX}
    with FPublicServerSocket do
    begin
      OnConnect := nil;
      OnDisconnect := nil;
      OnRead := nil;
    end;
    {$ENDIF}
    FMyInfoID := 0;
  end;
end;
{ @end $5B5E20 }

{ @routine $5B5E88 TXLan_PublicSrvCloseSession }
procedure TXLan.PublicSrvCloseSession;
var
  Writer: TXPackageWriter;
  UnreferencedSessionData: Int64;
begin
  if GetPublicSrvMode and (FMode in [lmOpenServer, lmCloseServer]) then
  begin
    Writer := nil;
    try
      Writer := CreatePackage;
      Writer.MakePackage($1AF);
      Writer.WriteDataToSocket(FMyInfoID, 0, FPublicServerSocket.{$IFDEF LINUX}Iterator{$ELSE}Socket{$ENDIF});
    finally
      FreePackage(Writer);
    end;
  end;
end;
{ @end $5B5E88 }

{ @routine $5B5F08 TXLan_PublicSrvWrongCloseSession }
procedure TXLan.PublicSrvWrongCloseSession;
var
  Writer: TXPackageWriter;
begin
  if GetPublicSrvMode then
  begin
    Writer := nil;
    try
      Writer := CreatePackage;
      Writer.MakePackage($1BA);
      Writer.WriteDataToSocket(FMyInfoID, 0, FPublicServerSocket.{$IFDEF LINUX}Iterator{$ELSE}Socket{$ENDIF});
    finally
      FreePackage(Writer);
    end;
  end;
end;
{ @end $5B5F08 }

{ @routine $5B5F80 TXLan_PublicSrvExistUser }
procedure TXLan.PublicSrvExistUser(const semail: AnsiString);
var
  Writer: TXPackageWriter;
begin
  Writer := nil;
  try
    Writer := CreatePackage;
    Writer.MakePackage($1A8);
    Writer.WriteShortString(semail);
    Writer.WriteDataToSocket(FMyInfoID, 0, FPublicServerSocket.{$IFDEF LINUX}Iterator{$ELSE}Socket{$ENDIF});
  finally
    FreePackage(Writer);
  end;
end;
{ @end $5B5F80 }

{ @routine $5B5FF8 TXLan_PublicSrvForgotPassword }
procedure TXLan.PublicSrvForgotPassword(const semail: AnsiString);
var
  Writer: TXPackageWriter;
begin
  Writer := nil;
  try
    Writer := CreatePackage;
    Writer.MakePackage($1B9);
    Writer.WriteShortString(semail);
    Writer.WriteDataToSocket(FMyInfoID, 0, FPublicServerSocket.{$IFDEF LINUX}Iterator{$ELSE}Socket{$ENDIF});
  finally
    FreePackage(Writer);
  end;
end;
{ @end $5B5FF8 }

{ @routine $5B6070 TXLan_PublicSrvSendMessage }
procedure TXLan.PublicSrvSendMessage(idprivate: Integer; const smsg: AnsiString);
var
  Writer: TXPackageWriter;
begin
  Writer := nil;
  FPublicServerGetRegIDFrom := FMyInfoID;
  FPublicServerGetRegIDTo := idprivate;
  FPublicServerGetRegMessage := smsg;
  DoLanOnCommand(leShellMessage);
  try
    Writer := CreatePackage;
    Writer.MakePackage($196);
    Writer.WriteShortString(smsg);
    Writer.WriteDataToSocket(FMyInfoID, idprivate, FPublicServerSocket.{$IFDEF LINUX}Iterator{$ELSE}Socket{$ENDIF});
  finally
    FreePackage(Writer);
  end;
end;
{ @end $5B6070 }

{ @routine $5B6114 TXLan_PublicSrvSendSessionMessage }
procedure TXLan.PublicSrvSendSessionMessage(idprivate: Integer; const smsg: AnsiString);
var
  Writer: TXPackageWriter;
begin
  Writer := nil;
  FPublicServerGetRegIDFrom := FMyInfoID;
  FPublicServerGetRegIDTo := idprivate;
  FPublicServerGetRegMessage := smsg;
  DoLanOnCommand(leShellSessionMessage);
  try
    Writer := CreatePackage;
    Writer.MakePackage($194);
    Writer.WriteShortString(smsg);
    Writer.WriteDataToSocket(FMyInfoID, idprivate, FPublicServerSocket.{$IFDEF LINUX}Iterator{$ELSE}Socket{$ENDIF});
  finally
    FreePackage(Writer);
  end;
end;
{ @end $5B6114 }

{ @routine $5B61B8 TXLan_PublicSrvSendSessionParser }
procedure TXLan.PublicSrvSendSessionParser(idprivate, idparser: Integer; Parser: TOSWParserStruct);
var
  Writer: TXPackageWriter;
  Stream: TMemoryStream;
begin
  if (FMode <> lmNone) and (Parser <> nil) then
  begin
    Writer := nil;
    FParserID := idparser;
    FPublicServerGetRegIDFrom := FMyInfoID;
    FPublicServerGetRegIDTo := idprivate;
    DoLanOnCommand(leSessionParser);
    try
      Stream := TMemoryStream.Create;
      Writer := CreatePackage;
      Parser.SaveToBinStream(Stream);
      FSelectParser.LoadFromBinStream(Stream);
      Writer.MakePackage($1BB);
      Writer.WriteInteger(idparser);
      Writer.WriteBuffer(Stream.Memory^, Stream.Size);
      Writer.WriteDataToSocket(FMyInfoID, idprivate, FPublicServerSocket.{$IFDEF LINUX}Iterator{$ELSE}Socket{$ENDIF});
    finally
      FreePackage(Writer);
      Stream.Free;
    end;
  end;
end;
{ @end $5B61B8 }

{ @routine $5B62B4 TXLan_PublicSrvSendPingTest }
procedure TXLan.PublicSrvSendPingTest;
var
  Writer: TXPackageWriter;
begin
  Writer := nil;
  try
    Writer := CreatePackage;
    Writer.MakePackage($1BF);
    Writer.WriteDataToSocket(FMyInfoID, 0, FPublicServerSocket.{$IFDEF LINUX}Iterator{$ELSE}Socket{$ENDIF});
  finally
    FreePackage(Writer);
  end;
end;
{ @end $5B62B4 }

{ @routine $5B6320 TXLan_PublicSrvSendChecksum }
procedure TXLan.PublicSrvSendChecksum;
var
  Writer: TXPackageWriter;
begin
  Writer := nil;
  try
    Writer := CreatePackage;
    Writer.MakePackage(484);
    Writer.WriteString(GetChecksum);
    Writer.WriteDataToSocket(FMyInfoID, 0, FPublicServerSocket.{$IFDEF LINUX}Iterator{$ELSE}Socket{$ENDIF});
  finally
    FreePackage(Writer);
  end;
end;
{ @end $5B6320 }

{ @routine $5B63D4 TXLan_PublicSrvUpdateServerInfo }
procedure TXLan.PublicSrvUpdateServerInfo;
var
  Writer: TXPackageWriter;
begin
  Writer := nil;
  try
    Writer := CreatePackage;
    Writer.MakePackage($1AD);
    Writer.WriteShortString(FClientBuildVersion);
    Writer.WriteDataToSocket(0, 0, FPublicServerSocket.{$IFDEF LINUX}Iterator{$ELSE}Socket{$ENDIF});
  finally
    FreePackage(Writer);
  end;
end;
{ @end $5B63D4 }

{ @routine $5B6448 TXLan_PublicSrvUpdateClientInfo }
procedure TXLan.PublicSrvUpdateClientInfo(idclient: Integer);
var
  Writer: TXPackageWriter;
begin
  Writer := nil;
  try
    Writer := CreatePackage;
    Writer.MakePackage($192);
    Writer.WriteInteger(idclient);
    Writer.WriteDataToSocket(FMyInfoID, 0, FPublicServerSocket.{$IFDEF LINUX}Iterator{$ELSE}Socket{$ENDIF});
  finally
    FreePackage(Writer);
  end;
end;
{ @end $5B6448 }

{ @routine $5B64C0 TXLan_PublicSrvUpdateMySessionInfo }
procedure TXLan.PublicSrvUpdateMySessionInfo;
var
  Writer: TXPackageWriter;
begin
  Writer := nil;
  try
    Writer := CreatePackage;
    Writer.MakePackage($1A4);
    Writer.WriteDataToSocket(FMyInfoID, 0, FPublicServerSocket.{$IFDEF LINUX}Iterator{$ELSE}Socket{$ENDIF});
  finally
    FreePackage(Writer);
  end;
end;
{ @end $5B64C0 }

{ @routine $5B652C TXLan_PublicSrvUpdateTopUsers }
procedure TXLan.PublicSrvUpdateTopUsers(acount: Integer);
var
  Writer: TXPackageWriter;
begin
  Writer := nil;
  try
    Writer := CreatePackage;
    Writer.MakePackage($1B1);
    Writer.WriteInteger(acount);
    Writer.WriteDataToSocket(FMyInfoID, 0, FPublicServerSocket.{$IFDEF LINUX}Iterator{$ELSE}Socket{$ENDIF});
  finally
    FreePackage(Writer);
  end;
end;
{ @end $5B652C }

{ @routine $5B65A4 TXLan_PublicSrvSelectFriends }
procedure TXLan.PublicSrvSelectFriends(limit, offset: Integer);
var
  Writer: TXPackageWriter;
begin
  Writer := nil;
  try
    Writer := CreatePackage;
    Writer.MakePackage($1C2);
    Writer.WriteInteger(limit);
    Writer.WriteInteger(offset);
    Writer.WriteDataToSocket(FMyInfoID, 0, FPublicServerSocket.{$IFDEF LINUX}Iterator{$ELSE}Socket{$ENDIF});
  finally
    FreePackage(Writer);
  end;
end;
{ @end $5B65A4 }

{ @routine $5B662C TXLan_PublicSrvUpdateFriends }
procedure TXLan.PublicSrvUpdateFriends(AFriend, status: Integer);
var
  Writer: TXPackageWriter;
begin
  Writer := nil;
  try
    Writer := CreatePackage;
    Writer.MakePackage($1C4);
    Writer.WriteInteger(AFriend);
    Writer.WriteInteger(status);
    Writer.WriteDataToSocket(FMyInfoID, 0, FPublicServerSocket.{$IFDEF LINUX}Iterator{$ELSE}Socket{$ENDIF});
  finally
    FreePackage(Writer);
  end;
end;
{ @end $5B662C }

{ @routine $5B66B4 TXLan_PublicSrvDeleteFriends }
procedure TXLan.PublicSrvDeleteFriends(AFriend: Integer);
var
  Writer: TXPackageWriter;
begin
  Writer := nil;
  try
    Writer := CreatePackage;
    Writer.MakePackage($1C5);
    Writer.WriteInteger(AFriend);
    Writer.WriteDataToSocket(FMyInfoID, 0, FPublicServerSocket.{$IFDEF LINUX}Iterator{$ELSE}Socket{$ENDIF});
  finally
    FreePackage(Writer);
  end;
end;
{ @end $5B66B4 }

{ @routine $5B672C TXLan_PublicSrvSelectChats }
procedure TXLan.PublicSrvSelectChats(AFriend, limit, offset, stat: Integer);
var
  Writer: TXPackageWriter;
begin
  Writer := nil;
  try
    Writer := CreatePackage;
    Writer.MakePackage($1C6);
    Writer.WriteInteger(AFriend);
    Writer.WriteInteger(limit);
    Writer.WriteInteger(offset);
    Writer.WriteInteger(stat);
    Writer.WriteDataToSocket(FMyInfoID, 0, FPublicServerSocket.{$IFDEF LINUX}Iterator{$ELSE}Socket{$ENDIF});
  finally
    FreePackage(Writer);
  end;
end;
{ @end $5B672C }

{ @routine $5B67CC TXLan_PublicSrvInsertChats }
procedure TXLan.PublicSrvInsertChats(recid, stat: Integer; mess: AnsiString);
var
  Writer: TXPackageWriter;
begin
  Writer := nil;
  try
    Writer := CreatePackage;
    Writer.MakePackage($1C8);
    Writer.WriteInteger(recid);
    Writer.WriteShortString(mess);
    Writer.WriteInteger(stat);
    Writer.WriteDataToSocket(FMyInfoID, 0, FPublicServerSocket.{$IFDEF LINUX}Iterator{$ELSE}Socket{$ENDIF});
  finally
    FreePackage(Writer);
  end;
end;
{ @end $5B67CC }

{ @routine $5B6894 TXLan_PublicSrvUpdateChats }
procedure TXLan.PublicSrvUpdateChats(id, stat: Integer);
var
  Writer: TXPackageWriter;
begin
  Writer := nil;
  try
    Writer := CreatePackage;
    Writer.MakePackage($1C9);
    Writer.WriteInteger(id);
    Writer.WriteInteger(stat);
    Writer.WriteDataToSocket(FMyInfoID, 0, FPublicServerSocket.{$IFDEF LINUX}Iterator{$ELSE}Socket{$ENDIF});
  finally
    FreePackage(Writer);
  end;
end;
{ @end $5B6894 }

{ @routine $5B691C TXLan_PublicSrvDeleteChats }
procedure TXLan.PublicSrvDeleteChats(id: Integer);
var
  Writer: TXPackageWriter;
begin
  Writer := nil;
  try
    Writer := CreatePackage;
    Writer.MakePackage($1CA);
    Writer.WriteInteger(id);
    Writer.WriteDataToSocket(FMyInfoID, 0, FPublicServerSocket.{$IFDEF LINUX}Iterator{$ELSE}Socket{$ENDIF});
  finally
    FreePackage(Writer);
  end;
end;
{ @end $5B691C }

{ @routine $5B6994 TXLan_PublicSrvSelectClans }
procedure TXLan.PublicSrvSelectClans(id, limit, offset, order: Integer);
var
  Writer: TXPackageWriter;
begin
  Writer := nil;
  try
    Writer := CreatePackage;
    Writer.MakePackage($1CB);
    Writer.WriteInteger(id);
    Writer.WriteInteger(limit);
    Writer.WriteInteger(offset);
    Writer.WriteInteger(order);
    Writer.WriteDataToSocket(FMyInfoID, 0, FPublicServerSocket.{$IFDEF LINUX}Iterator{$ELSE}Socket{$ENDIF});
  finally
    FreePackage(Writer);
  end;
end;
{ @end $5B6994 }

{ @routine $5B6A34 TXLan_PublicSrvInsertClans }
procedure TXLan.PublicSrvInsertClans(clname: AnsiString; status: Integer);
var
  Writer: TXPackageWriter;
begin
  Writer := nil;
  try
    Writer := CreatePackage;
    Writer.MakePackage($1CD);
    Writer.WriteShortString(clname);
    Writer.WriteInteger(status);
    Writer.WriteDataToSocket(FMyInfoID, 0, FPublicServerSocket.{$IFDEF LINUX}Iterator{$ELSE}Socket{$ENDIF});
  finally
    FreePackage(Writer);
  end;
end;
{ @end $5B6A34 }

{ @routine $5B6AF0 TXLan_PublicSrvUpdateClans }
procedure TXLan.PublicSrvUpdateClans(id, status: Integer; clname: AnsiString);
var
  Writer: TXPackageWriter;
begin
  Writer := nil;
  try
    Writer := CreatePackage;
    Writer.MakePackage($1CE);
    Writer.WriteInteger(id);
    Writer.WriteInteger(status);
    Writer.WriteShortString(clname);
    Writer.WriteDataToSocket(FMyInfoID, 0, FPublicServerSocket.{$IFDEF LINUX}Iterator{$ELSE}Socket{$ENDIF});
  finally
    FreePackage(Writer);
  end;
end;
{ @end $5B6AF0 }

{ @routine $5B6BB8 TXLan_PublicSrvDeleteClans }
procedure TXLan.PublicSrvDeleteClans(id: Integer);
var
  Writer: TXPackageWriter;
begin
  Writer := nil;
  try
    Writer := CreatePackage;
    Writer.MakePackage($1CF);
    Writer.WriteInteger(id);
    Writer.WriteDataToSocket(FMyInfoID, 0, FPublicServerSocket.{$IFDEF LINUX}Iterator{$ELSE}Socket{$ENDIF});
  finally
    FreePackage(Writer);
  end;
end;
{ @end $5B6BB8 }

{ @routine $5B6C30 TXLan_PublicSrvSelectMembers }
procedure TXLan.PublicSrvSelectMembers(userid, clanid, limit, offset: Integer);
var
  Writer: TXPackageWriter;
begin
  Writer := nil;
  try
    Writer := CreatePackage;
    Writer.MakePackage($1D0);
    Writer.WriteInteger(userid);
    Writer.WriteInteger(clanid);
    Writer.WriteInteger(limit);
    Writer.WriteInteger(offset);
    Writer.WriteDataToSocket(FMyInfoID, 0, FPublicServerSocket.{$IFDEF LINUX}Iterator{$ELSE}Socket{$ENDIF});
  finally
    FreePackage(Writer);
  end;
end;
{ @end $5B6C30 }

{ @routine $5B6CD0 TXLan_PublicSrvInsertMembers }
procedure TXLan.PublicSrvInsertMembers(clanid, userid: Integer);
var
  Writer: TXPackageWriter;
begin
  Writer := nil;
  try
    Writer := CreatePackage;
    Writer.MakePackage($1D2);
    Writer.WriteInteger(clanid);
    Writer.WriteInteger(userid);
    Writer.WriteDataToSocket(FMyInfoID, 0, FPublicServerSocket.{$IFDEF LINUX}Iterator{$ELSE}Socket{$ENDIF});
  finally
    FreePackage(Writer);
  end;
end;
{ @end $5B6CD0 }

{ @routine $5B6D58 TXLan_PublicSrvDeleteMembers }
procedure TXLan.PublicSrvDeleteMembers(clanid, userid: Integer);
var
  Writer: TXPackageWriter;
begin
  Writer := nil;
  try
    Writer := CreatePackage;
    Writer.MakePackage($1D3);
    Writer.WriteInteger(clanid);
    Writer.WriteInteger(userid);
    Writer.WriteDataToSocket(FMyInfoID, 0, FPublicServerSocket.{$IFDEF LINUX}Iterator{$ELSE}Socket{$ENDIF});
  finally
    FreePackage(Writer);
  end;
end;
{ @end $5B6D58 }

{ @routine $5B6DE0 TXLan_PublicSrvSelectAdmins }
procedure TXLan.PublicSrvSelectAdmins;
var
  Writer: TXPackageWriter;
begin
  Writer := nil;
  try
    Writer := CreatePackage;
    Writer.MakePackage($1D4);
    Writer.WriteDataToSocket(FMyInfoID, 0, FPublicServerSocket.{$IFDEF LINUX}Iterator{$ELSE}Socket{$ENDIF});
  finally
    FreePackage(Writer);
  end;
end;
{ @end $5B6DE0 }

{ @routine $5B6E4C TXLan_PublicSrvUpdateAdmins }
procedure TXLan.PublicSrvUpdateAdmins(userid, status: Integer);
var
  Writer: TXPackageWriter;
begin
  Writer := nil;
  try
    Writer := CreatePackage;
    Writer.MakePackage($1D6);
    Writer.WriteInteger(userid);
    Writer.WriteInteger(status);
    Writer.WriteDataToSocket(FMyInfoID, 0, FPublicServerSocket.{$IFDEF LINUX}Iterator{$ELSE}Socket{$ENDIF});
  finally
    FreePackage(Writer);
  end;
end;
{ @end $5B6E4C }

{ @routine $5B6ED4 TXLan_PublicSrvDeleteAdmins }
procedure TXLan.PublicSrvDeleteAdmins(userid: Integer);
var
  Writer: TXPackageWriter;
begin
  Writer := nil;
  try
    Writer := CreatePackage;
    Writer.MakePackage($1D7);
    Writer.WriteInteger(userid);
    Writer.WriteDataToSocket(FMyInfoID, 0, FPublicServerSocket.{$IFDEF LINUX}Iterator{$ELSE}Socket{$ENDIF});
  finally
    FreePackage(Writer);
  end;
end;
{ @end $5B6ED4 }

{ @routine $5B6F4C TXLan_PublicSrvBanningAdmins }
procedure TXLan.PublicSrvBanningAdmins(userid, ban: Integer);
var
  Writer: TXPackageWriter;
begin
  Writer := nil;
  try
    Writer := CreatePackage;
    Writer.MakePackage($1D8);
    Writer.WriteInteger(userid);
    Writer.WriteInteger(ban);
    Writer.WriteDataToSocket(FMyInfoID, 0, FPublicServerSocket.{$IFDEF LINUX}Iterator{$ELSE}Socket{$ENDIF});
  finally
    FreePackage(Writer);
  end;
end;
{ @end $5B6F4C }

{ @routine $5B6FD4 TXLan_PublicSrvSelectStats }
procedure TXLan.PublicSrvSelectStats;
var
  Writer: TXPackageWriter;
begin
  Writer := nil;
  try
    Writer := CreatePackage;
    Writer.MakePackage($1DC);
    Writer.WriteDataToSocket(FMyInfoID, 0, FPublicServerSocket.{$IFDEF LINUX}Iterator{$ELSE}Socket{$ENDIF});
  finally
    FreePackage(Writer);
  end;
end;
{ @end $5B6FD4 }

{ @routine $5B7040 TXLan_PublicSrvUpdateStats }
procedure TXLan.PublicSrvUpdateStats(const UserIds: array of Integer);
var
  Index: Integer;
  Writer: TXPackageWriter;
begin
  Writer := nil;
  try
    Writer := CreatePackage;
    Writer.MakePackage($1DE);
    for Index := Low(UserIds) to High(UserIds) do
      Writer.WriteInteger(UserIds[Index]);
    Writer.WriteDataToSocket(FMyInfoID, 0, FPublicServerSocket.{$IFDEF LINUX}Iterator{$ELSE}Socket{$ENDIF});
  finally
    FreePackage(Writer);
  end;
end;
{ @end $5B7040 }

{ @routine $5B70C8 TXLan_PublicSrvDeleteStats }
procedure TXLan.PublicSrvDeleteStats;
var
  Writer: TXPackageWriter;
begin
  Writer := nil;
  try
    Writer := CreatePackage;
    Writer.MakePackage($1DF);
    Writer.WriteDataToSocket(FMyInfoID, 0, FPublicServerSocket.{$IFDEF LINUX}Iterator{$ELSE}Socket{$ENDIF});
  finally
    FreePackage(Writer);
  end;
end;
{ @end $5B70C8 }

{ @routine $5B7134 TXLan_PublicSrvGetSessions }
procedure TXLan.PublicSrvGetSessions;
var
  Writer: TXPackageWriter;
begin
  Writer := nil;
  try
    Writer := CreatePackage;
    Writer.MakePackage($1E0);
    Writer.WriteDataToSocket(FMyInfoID, 0, FPublicServerSocket.{$IFDEF LINUX}Iterator{$ELSE}Socket{$ENDIF});
  finally
    FreePackage(Writer);
  end;
end;
{ @end $5B7134 }

{ @routine $5B71A0 TXLan_PublicSrvPingLock }
procedure TXLan.PublicSrvPingLock;
var
  Writer: TXPackageWriter;
begin
  Writer := nil;
  try
    Writer := CreatePackage;
    Writer.MakePackage($1E2);
    Writer.WriteDataToSocket(FMyInfoID, 0, FPublicServerSocket.{$IFDEF LINUX}Iterator{$ELSE}Socket{$ENDIF});
  finally
    FreePackage(Writer);
  end;
end;
{ @end $5B71A0 }

{ @routine $5B720C TXLan_PublicSrvPingUnlock }
procedure TXLan.PublicSrvPingUnlock;
var
  Writer: TXPackageWriter;
begin
  Writer := nil;
  try
    Writer := CreatePackage;
    Writer.MakePackage($1E3);
    Writer.WriteDataToSocket(FMyInfoID, 0, FPublicServerSocket.{$IFDEF LINUX}Iterator{$ELSE}Socket{$ENDIF});
  finally
    FreePackage(Writer);
  end;
end;
{ @end $5B720C }

function TXLan.GetLanPort: Integer;
begin
  Result := FServerSocket.Port;
end;

{ @routine $5B7278 TXLan_SetLanPort }
procedure TXLan.SetLanPort(Port: Integer);
begin
  FServerSocket.Port := Port;
  FPublicServerSocket.Port := Port;
end;
{ @end $5B7278 }

{$IFNDEF LINUX}
{ @routine $5B7298 TXLan_SetUDPPort }
procedure TXLan.SetUDPPort(Port: Integer);
begin
  FDiscoveryServer.DefaultPort := Port;
  FDiscoveryClient.Port := Port;
  FDiscoveryClient.Binding.Port := Port;
end;
{ @end $5B7298 }
{$ENDIF}

{ @routine $5B72C0 TXLan_GetPublicSrvMode }
function TXLan.GetPublicSrvMode: Boolean;
begin
  Result := FPublicServer <> nil;
end;
{ @end $5B72C0 }

{ @routine $5B72C8 TXLan_SetMyNick }
procedure TXLan.SetMyNick(const anick: AnsiString);
begin
  FMyClientInfo.Nick := anick;
  FMyInfoName := anick;
end;
{ @end $5B72C8 }

{ @routine $5B72EC TXLan_OnSocketError }
{$IFDEF LINUX}
procedure TXLan.OnSocketError(const Message: AnsiString; Socket: TLSocket);
begin
  eLog(Format('TXLan.OnSocketError: %d - %s', [LSocketError, Message]));
  FCustErrCode := LSocketError;
  if not FCustErrHandler then TerminateGame(0);
  DoLanError(nil);
end;
{$ELSE}
procedure TXLan.OnSocketError(Sender: TObject; Socket: TCustomWinSocket;
  ErrorEvent: TErrorEvent; var ErrorCode: Integer);
begin
  eLog(Format('TXLan.OnSocketError: %d - %d', [Ord(ErrorEvent), ErrorCode]));
  FCustErrCode := ErrorCode;
  FCustErrEvent := Ord(ErrorEvent);
  if not FCustErrHandler then ErrorCode := 0;
  if not FCustErrHandler then
  begin
    { On a direct LAN host, isolate a single client socket error instead of
      tearing down the entire session for all other healthy players. }
    if (not GetPublicSrvMode) and (FMode in [lmOpenServer, lmCloseServer]) and
       (Socket <> nil) and
       ((FServerSocket = nil) or (Socket <> FServerSocket.Socket)) and
       ((FPublicServerSocket = nil) or (Socket <> FPublicServerSocket.Socket)) then
    begin
      if FUpdateThread <> nil then FUpdateThread.CancelSocket(Socket);
      try
        Socket.Close;
      except
      end;
    end
    else
      TerminateGame(0);
  end;
  DoLanError(nil);
  if FCustErrHandler then ErrorCode := FCustErrCode;
end;
{$ENDIF}
{ @end $5B72EC }

{ @routine $5B73E4 TXLan_OnSocketConnect }
procedure TXLan.OnSocketConnect({$IFNDEF LINUX}Sender: TObject; {$ENDIF}Socket: {$IFDEF LINUX}TLSocket{$ELSE}TCustomWinSocket{$ENDIF});
var
  Writer: TXPackageWriter;
begin
  debug.Info('TXLan.OnSocketConnect');
  Socket.{$IFDEF LINUX}UserData{$ELSE}Data{$ENDIF} := TXPackage.Create;
  if FNoDelayOption then SetSockOptNoDelay(FNoDelayOption, Socket);
  {$IFNDEF LINUX}
  SetSockOptKeepAlive(True, Socket);
  {$ENDIF}
  Writer := nil;
  if GetPublicSrvMode then
  begin
    DoLanOnCommand(leShellGetAuth);
    if FPublicServerIsReconnection then PublicSrvLogin;
  end
  else
  begin
    FMyClientInfo.ID := {$IFDEF LINUX}Integer(Socket.NetAddress.s_addr){$ELSE}IPStrToInt(Socket.LocalAddress){$ENDIF};
    if FMode = lmClient then
      try
        Writer := CreatePackage;
        Writer.MakePackage(101);
        Writer.WriteString(FServerInfo.Password);
        FMyClientInfo.WriteToPackage(Writer);
        Writer.WriteDataToSocket(FMyClientInfo.ID, 0, FPublicServerSocket.{$IFDEF LINUX}Iterator{$ELSE}Socket{$ENDIF});
      finally
        FreePackage(Writer);
      end;
  end;
end;
{ @end $5B73E4 }

{ @routine $5B7528 TXLan_OnSocketDisconnect }
procedure TXLan.OnSocketDisconnect({$IFNDEF LINUX}Sender: TObject; {$ENDIF}Socket: {$IFDEF LINUX}TLSocket{$ELSE}TCustomWinSocket{$ENDIF});
var
  Info: TXLanClientInfoBase;
  Writer: TXPackageWriter;
begin
  debug.Info('TXLan.OnSocketDisconnect');
  if FUpdateThread <> nil then FUpdateThread.CancelSocket(Socket);
  if Socket <> nil then
  begin
    TObject(Socket.{$IFDEF LINUX}UserData{$ELSE}Data{$ENDIF}).Free;
    Socket.{$IFDEF LINUX}UserData{$ELSE}Data{$ENDIF} := nil;
  end;
  Writer := nil;
  if GetPublicSrvMode then ShutDown(0)
  else if FMode in [lmOpenServer, lmCloseServer] then
  begin
    Info := GetClientInfoByID(Integer({$IFDEF LINUX}Socket.NetAddress.s_addr{$ELSE}Socket.RemoteAddr.sin_addr.S_addr{$ENDIF}));
    if Info <> nil then
    begin
      try
        Writer := CreatePackage;
        Writer.MakePackage(103);
        SendDataFrom(Writer, Info, nil, False);
        FClients.Remove(Info);
      finally
        FreePackage(Writer);
      end;
      DoLanClientDisconnect(Info);
      Info.Free;
    end;
  end
  else TerminateGame(0);
end;
{ @end $5B7528 }

{ @routine $5B7674 TXLan_OnSocketRead }
procedure TXLan.OnSocketRead({$IFNDEF LINUX}Sender: TObject; {$ENDIF}Socket: {$IFDEF LINUX}TLSocket{$ELSE}TCustomWinSocket{$ENDIF});
var
  Packet: {$IFDEF LINUX}TXPackageWriter{$ELSE}TXPackage{$ENDIF};
  Session: TXLanPublicServerSession;
  Info: TXLanClientInfoBase;
begin
  debug.Assert(Socket.{$IFDEF LINUX}UserData{$ELSE}Data{$ENDIF} <> nil, '');
  Packet := {$IFDEF LINUX}TXPackageWriter(Socket.UserData){$ELSE}TXPackage(Socket.Data){$ENDIF};
  while Packet.ReadDataFromSocket(Socket) do
  begin
    BytesReceived := BytesReceived + Packet.GetSize;
    Info := GetClientInfoByID(Packet.GetIDFrom);
    OnPackageRead(Info, Packet);
    if Socket.{$IFDEF LINUX}UserData{$ELSE}Data{$ENDIF} = nil then Break;
    Packet.PrepareToRead;
  end;
  if FPublicServerIsReconnection and (FPendingServerEvent = 422) then
  begin
    FPendingServerEvent := 0;
    if (FReconnectMasterID > 0) or (FReconnectSessionID > 0) then
      if FReconnectMasterID > 0 then ConnectGame('', IntToStr(FReconnectMasterID), False)
      else
      begin
        Session := FPublicServer.GetSessionByID(FReconnectSessionID);
        if (Session <> nil) and (Session.GetMaster <> nil) then
          ConnectGame('', IntToStr(Session.GetMaster.ID), False);
      end;
    PublicSrvReconDone;
  end;
  if FPendingServerEvent = 448 then
  begin
    FPendingServerEvent := 0;
    PublicSrvSendPingTest;
  end;
  if FPendingServerEvent = 485 then
  begin
    FPendingServerEvent := 0;
    PublicSrvSendChecksum;
  end;
end;
{ @end $5B7674 }

{$IFDEF LINUX}
procedure TXLan.OnCanSend(Socket: TLSocket);
var
  Packet: TXPackageWriter;
begin
  if Socket.UserData = nil then
  begin
    CleanSendingPackages(Socket);
    debug.Info('TXLan.OnCanSend: CleanSendingPackages()');
    Exit;
  end;
  Packet := GetSendingPackage(Socket);
  if Packet <> nil then
  begin
    if Packet.ResumeDataToSocket(Socket) then
    begin
      FreeSendingPackage(Packet);
      debug.Info('TXLan.OnCanSend: ResumeDataToSocket() one more package sent');
      OnCanSend(Socket);
    end
    else
      debug.Info('TXLan.OnCanSend: ResumeDataToSocket() package waiting for sending');
  end
  else
    debug.Info('TXLan.OnCanSend: package sent successfuly');
end;
{$ENDIF}

{ @routine $5B77E4 TXLan_OnPackageRead }
procedure TXLan.OnPackageRead(Sender: TXLanClientInfoBase; Packet: TXPackage);
begin
  if GetPublicSrvMode and (Packet.GetCommand >= 400) and (Packet.GetCommand <= 487) then
    OnPublicSrvPackageRead(Packet, Sender);
  if FMode in [lmOpenServer, lmCloseServer] then OnServerPackageRead(Packet, Sender)
  else if FMode = lmClient then OnClientPackageRead(Packet, Sender);
end;
{ @end $5B77E4 }

{ @routine $5B784C TXLan_OnServerPackageRead }
procedure TXLan.OnServerPackageRead(Packet: TXPackage; Sender: TXLanClientInfoBase);
var
  Password: AnsiString;
  I, SenderID: Integer;
  Writer: TXPackageWriter;
  Stream: TMemoryStream;
begin
  try
    Writer := nil;
    if Packet.GetCommand > 1000 then
    begin
      if Sender = nil then Exit;
      if (Packet.GetIDTo <> 0) and (Packet.GetIDTo <> FMyClientInfo.ID) then
        SendDataFrom(Packet, Sender, nil, False);
      DoLanClientRead(Sender, Packet);
      Exit;
    end;
    if Packet.GetCommand = 100 then
    begin
      if Sender = nil then Exit;
      Sender.ReadFromPackage(Packet);
      DoLanClientInfoChanged(Sender);
      Exit;
    end;
    if Packet.GetCommand = 101 then
    begin
      Packet.ReadString(Password);
      if (Sender <> nil) or (Password = FServerInfo.Password) then
      begin
        if Sender = nil then
        begin
          SenderID := Packet.GetIDFrom;
          Sender := CreateClientInfo;
          Sender.ID := SenderID;
          FClients.Add(Sender);
          Sender.ReadFromPackage(Packet);
          DoLanClientConnect(Sender);
          if GetClientInfoByID(SenderID) = nil then Sender := nil;
        end
        else Sender.ReadFromPackage(Packet);
        if Sender <> nil then
        begin
          try
            Writer := CreatePackage;
            Writer.MakePackage(201);
            Writer.WriteInteger(FServerInfo.ID);
            FServerInfo.WriteToPackage(Writer);
            Writer.WriteInteger(GetClientsCount - 1);
            for I := 0 to GetClientsCount - 1 do
              if Sender <> GetClientInfo(I) then
              begin
                Writer.WriteInteger(GetClientInfo(I).ID);
                GetClientInfo(I).WriteToPackage(Writer);
              end;
            SendDataFrom(Writer, nil, Sender, False);
            Writer.MakePackage(102);
            Sender.WriteToPackage(Writer);
            SendDataFrom(Writer, Sender, nil, False);
          finally
            FreePackage(Writer);
          end;
        end;
      end
      else
      begin
        try
          Writer := CreatePackage;
          Writer.MakePackage(202);
          SendDataFrom(Writer, nil, Sender, False);
        finally
          FreePackage(Writer);
        end;
      end;
      Exit;
    end;
    if Packet.GetCommand = 50 then
    begin
      FPublicServerGetRegIDFrom := Packet.GetIDFrom;
      FPublicServerGetRegIDTo := Packet.GetIDTo;
      Stream := TMemoryStream.Create;
      try
        FParserID := Packet.ReadInteger;
        if Packet.GetSize > Packet.FReadPosition then
          Stream.WriteBuffer(Packet.GetData^[Packet.FReadPosition], Packet.GetSize - Packet.FReadPosition);
        Stream.Position := 0;
        FSelectParser.LoadFromBinStream(Stream);
        DoLanOnParserReceive(Sender);
      finally
        Stream.Free;
      end;
      Exit;
    end;
  except
  end;
end;
{ @end $5B784C }

{ @routine $5B7BE0 TXLan_OnClientPackageRead }
procedure TXLan.OnClientPackageRead(Packet: TXPackage; Sender: TXLanClientInfoBase);
var
  I, Value: Integer;
  Stream: TMemoryStream;
begin
  try
    if Packet.GetCommand > 1000 then
    begin
      if Sender <> nil then DoLanClientRead(Sender, Packet);
      Exit;
    end;
    if Packet.GetCommand = 100 then
    begin
      if Sender <> nil then Sender.ReadFromPackage(Packet);
      DoLanClientInfoChanged(Sender);
      Exit;
    end;
    if Packet.GetCommand = 201 then
    begin
      if Packet.GetIDTo <> FMyClientInfo.ID then Exit;
      Packet.ReadInteger(Value);
      FServerInfo.ID := Value;
      FServerInfo.ReadFromPackage(Packet);
      if FClients.IndexOf(FMyClientInfo) < 0 then
      begin
        FClients.Add(FMyClientInfo);
        DoLanClientConnect(FMyClientInfo);
      end;
      Packet.ReadInteger(Value);
      for I := Value - 1 downto 0 do
      begin
        Packet.ReadInteger(Value);
        {$IFNDEF UTILITY}debug.Assert(FMyClientInfo.ID <> Value, ''){$ENDIF};
        Sender := GetClientInfoByID(Value);
        if Sender = nil then
        begin
          Sender := CreateClientInfo;
          Sender.ID := Value;
          FClients.Add(Sender);
          Sender.ReadFromPackage(Packet);
          DoLanClientConnect(Sender);
        end
        else Sender.ReadFromPackage(Packet);
      end;
      Exit;
    end;
    if Packet.GetCommand = 202 then
    begin
      TerminateGame(1);
      Exit;
    end;
    if Packet.GetCommand = 203 then
    begin
      TerminateGame(0);
      Exit;
    end;
    if Packet.GetCommand = 102 then
    begin
      if Packet.GetIDFrom = FMyClientInfo.ID then Exit;
      if Sender = nil then
      begin
        Sender := CreateClientInfo;
        Sender.ID := Packet.GetIDFrom;
        FClients.Add(Sender);
        Sender.ReadFromPackage(Packet);
        DoLanClientConnect(Sender);
      end
      else Sender.ReadFromPackage(Packet);
      Exit;
    end;
    if Packet.GetCommand = 103 then
    begin
      if Packet.GetIDFrom = FMyClientInfo.ID then Exit;
      if Sender <> nil then
      begin
        FClients.Remove(Sender);
        DoLanClientDisconnect(Sender);
        Sender.Free;
      end;
      Exit;
    end;
    if Packet.GetCommand = 200 then
    begin
      FServerInfo.ReadFromPackage(Packet);
      DoLanOnCommand(leServerInfo);
      Exit;
    end;
    if Packet.GetCommand = 50 then
    begin
      FPublicServerGetRegIDFrom := Packet.GetIDFrom;
      FPublicServerGetRegIDTo := Packet.GetIDTo;
      Stream := TMemoryStream.Create;
      try
        FParserID := Packet.ReadInteger;
        if Packet.GetSize > Packet.FReadPosition then
          Stream.WriteBuffer(Packet.GetData^[Packet.FReadPosition], Packet.GetSize - Packet.FReadPosition);
        Stream.Position := 0;
        FSelectParser.LoadFromBinStream(Stream);
        DoLanOnParserReceive(Sender);
      finally
        Stream.Free;
      end;
      Exit;
    end;
  except
  end;
end;
{ @end $5B7BE0 }

{ @routine $5B7F58 TXLan_OnPublicSrvPackageRead }
procedure TXLan.OnPublicSrvPackageRead(Packet: TXPackage; Sender: TXLanClientInfoBase);
var
  Marker: Byte;
  Accepted, SessionClosed: Boolean;
  Stream: TMemoryStream;
  CoreName, DataName: AnsiString;
  Rows: TOSWParserStruct;
  LastGame, PingTime: TDateTime;
  MemberID, PacketCount, I, SessionMemberIndex, ID: Integer;
  States: TServerClientStates;
  Score, GamesPlayed, GamesWin: Integer;
  Nick, Country, Profile, MessageText: AnsiString;
  Client, Host: TXLanPublicServerClient;
  Session: TXLanPublicServerSession;
  Status: TAuthenticationResult;
  RemovedClient: TXLanClientInfoBase;
begin
  try
    if Packet.GetCommand = 411 then
    begin
      FMyInfoID := Packet.GetIDFrom;
      Packet.ReadBuffer(Status, SizeOf(Status));
      if (FMyInfoID <> 0) and (Status = arOk) then
      begin
        SetMyNick(Packet.ReadShortString);
        FMyCountry := Packet.ReadShortString;
        FPublicServerProfScore := Packet.ReadInteger;
        FPublicServerProfGamesPlayed := Packet.ReadInteger;
        FPublicServerProfGamesWin := Packet.ReadInteger;
        Packet.ReadBuffer(FPublicServerProfLastGame, SizeOf(FPublicServerProfLastGame));
        FMyProfInfo := Packet.ReadShortString;
        ID := Packet.ReadInteger;
        while ID <> 0 do
        begin
          Client := FPublicServer.GetOrCreateClient(ID);
          Packet.ReadBuffer(States, SizeOf(States));
          Client.States := States;
          Client.Nick := Packet.ReadShortString;
          Client.Country := Packet.ReadShortString;
          Client.Info := Packet.ReadShortString;
          Client.Score := Packet.ReadInteger;
          Client.GamesPlayed := Packet.ReadInteger;
          Client.GamesWin := Packet.ReadInteger;
          Packet.ReadBuffer(LastGame, SizeOf(LastGame));
          Client.LastGame := LastGame;
          Packet.ReadBuffer(PingTime, SizeOf(PingTime));
          Client.PingTime := PingTime;
          ID := Packet.ReadInteger;
        end;
        ID := Packet.ReadInteger;
        while ID <> 0 do
        begin
          Session := FPublicServer.CreateSession(FPublicServer.GetOrCreateClient(ID));
          Session.MaxPlayers := Packet.ReadInteger;
          Session.GameName := Packet.ReadShortString;
          Session.MapName := Packet.ReadShortString;
          Session.Money := Packet.ReadInteger;
          Session.FogOfWar := Packet.ReadBoolean;
          Session.BattleField := Packet.ReadByte;
          PacketCount := Packet.ReadInteger;
          for SessionMemberIndex := 0 to PacketCount - 1 do
            Session.AddClient(FPublicServer.GetOrCreateClient(Packet.ReadInteger));
          ID := Packet.ReadInteger;
        end;
        DoLanOnCommand(leShellLogged);
      end
      else if Status = arBanned then
      begin
        PublicSrvReconDone;
        DoLanOnCommand(leShellAuthBannedFailed);
      end
      else if Status = arInvCDKey then
      begin
        PublicSrvReconDone;
        DoLanOnCommand(leShellAuthCDKeyFailed);
      end
      else if Status = arInvCoreVersion then
      begin
        PublicSrvReconDone;
        DoLanOnCommand(leShellCoreVersionFailed);
      end
      else if Status = arInvDataVersion then
      begin
        PublicSrvReconDone;
        DoLanOnCommand(leShellDataVersionFailed);
      end
      else
      begin
        PublicSrvReconDone;
        DoLanOnCommand(leShellAuthClientFailed);
      end;
      Exit;
    end;
    if Packet.GetCommand = 409 then
    begin
      FMyInfoID := Packet.GetIDFrom;
      Packet.ReadBuffer(Status, SizeOf(Status));
      if (FMyInfoID <> 0) and (Status = arOk) then
      begin
        SetMyNick(Packet.ReadShortString);
        FMyCountry := Packet.ReadShortString;
        FPublicServerProfScore := Packet.ReadInteger;
        FPublicServerProfGamesPlayed := Packet.ReadInteger;
        FPublicServerProfGamesWin := Packet.ReadInteger;
        Packet.ReadBuffer(FPublicServerProfLastGame, SizeOf(FPublicServerProfLastGame));
        FMyProfInfo := Packet.ReadShortString;
        ID := Packet.ReadInteger;
        while ID <> 0 do
        begin
          Client := FPublicServer.GetOrCreateClient(ID);
          Packet.ReadBuffer(States, SizeOf(States));
          Client.States := States;
          Client.Nick := Packet.ReadShortString;
          Client.Country := Packet.ReadShortString;
          Client.Info := Packet.ReadShortString;
          Client.Score := Packet.ReadInteger;
          Client.GamesPlayed := Packet.ReadInteger;
          Client.GamesWin := Packet.ReadInteger;
          Packet.ReadBuffer(LastGame, SizeOf(LastGame));
          Client.LastGame := LastGame;
          Packet.ReadBuffer(PingTime, SizeOf(PingTime));
          Client.PingTime := PingTime;
          ID := Packet.ReadInteger;
        end;
        ID := Packet.ReadInteger;
        while ID <> 0 do
        begin
          Session := FPublicServer.CreateSession(FPublicServer.GetOrCreateClient(ID));
          Session.MaxPlayers := Packet.ReadInteger;
          Session.GameName := Packet.ReadShortString;
          Session.MapName := Packet.ReadShortString;
          Session.Money := Packet.ReadInteger;
          Session.FogOfWar := Packet.ReadBoolean;
          Session.BattleField := Packet.ReadByte;
          PacketCount := Packet.ReadInteger;
          for SessionMemberIndex := 0 to PacketCount - 1 do
            Session.AddClient(FPublicServer.GetOrCreateClient(Packet.ReadInteger));
          ID := Packet.ReadInteger;
        end;
        DoLanOnCommand(leShellLogged);
      end
      else if Status = arInvData then DoLanOnCommand(leShellRegDataFailed)
      else if Status = arInvCDKey then DoLanOnCommand(leShellRegCDKeyFailed)
      else if Status = arInvCoreVersion then DoLanOnCommand(leShellCoreVersionFailed)
      else if Status = arInvDataVersion then DoLanOnCommand(leShellDataVersionFailed)
      else DoLanOnCommand(leShellRegClientFailed);
      Exit;
    end;
    if Packet.GetCommand = 413 then
    begin
      FPublicServerGetRegIDFrom := Packet.GetIDFrom;
      Client := FPublicServer.GetOrCreateClient(FPublicServerGetRegIDFrom);
      Session := FPublicServer.CreateSession(Client);
      Packet.ReadBuffer(States, SizeOf(States));
      Client.States := States;
      Session.MaxPlayers := Packet.ReadInteger;
      Session.GameName := Packet.ReadShortString;
      Session.MapName := Packet.ReadShortString;
      Session.Money := Packet.ReadInteger;
      Session.FogOfWar := Packet.ReadBoolean;
      Session.BattleField := Packet.ReadByte;
      DoLanOnCommand(leShellSessionCreate);
      Exit;
    end;
    if Packet.GetCommand = 417 then
    begin
      FPublicServerGetRegIDFrom := Packet.GetIDFrom;
      FPublicServerGetRegIDTo := FPublicServerGetRegIDFrom;
      Client := FPublicServer.GetClientByID(FPublicServerGetRegIDFrom);
      if Client <> nil then
      begin
        if (Client.Session <> nil) and (Client.Session.GetMaster <> nil) then
          FPublicServerGetRegIDTo := Client.Session.GetMaster.ID
        else
          FPublicServerGetRegIDTo := 0;
        SessionClosed := Packet.ReadBoolean;
        if SessionClosed then
        begin
          I := FPublicServer.SessionIndexByClientID(FMyInfoID);
          if (I >= 0) and (FPublicServer.GetSessionByIndex(I) = Client.Session) then
            TerminateGame(0);
          FPublicServer.RemoveSession(Client.Session);
        end
        else
        begin
          FPublicServer.LeaveSession(Client);
          if FPublicServerGetRegIDTo = FMyInfoID then
          begin
            RemovedClient := GetClientInfoByID(FPublicServerGetRegIDFrom);
            if RemovedClient <> nil then
            begin
              FClients.Remove(RemovedClient);
              RemovedClient.Free;
            end;
          end;
        end;
        PacketCount := Packet.ReadInteger;
        for I := 0 to PacketCount - 1 do
        begin
          Client := FPublicServer.GetClientByID(Packet.ReadInteger);
          Packet.ReadBuffer(States, SizeOf(States));
          if Client <> nil then Client.States := States;
        end;
        DoLanOnCommand(leShellSessionLeave);
      end;
      Exit;
    end;
    if Packet.GetCommand = 438 then
    begin
      FPublicServerGetRegIDFrom := Packet.GetIDFrom;
      if FPublicServerGetRegIDFrom <> FMyInfoID then Exit;
      FPublicServerGetRegIDTo := Packet.ReadInteger;
      Client := FPublicServer.GetClientByID(FPublicServerGetRegIDTo);
      if (Client <> nil) and (Client.Session <> nil) and
        (Client.Session.GetMaster <> nil) and (Client.Session.GetMaster.ID = FMyInfoID) then
      begin
        RemovedClient := GetClientInfoByID(FPublicServerGetRegIDTo);
        if RemovedClient <> nil then
        begin
          FClients.Remove(RemovedClient);
          RemovedClient.Free;
        end;
      end;
      Exit;
    end;
    if Packet.GetCommand = 415 then
    begin
      FPublicServerGetRegIDFrom := Packet.GetIDFrom;
      Client := FPublicServer.GetClientByID(FPublicServerGetRegIDFrom);
      if Client <> nil then
      begin
        FPublicServer.LeaveSession(Client);
        FPublicServerGetRegIDTo := Packet.ReadInteger;
        Host := FPublicServer.GetClientByID(FPublicServerGetRegIDTo);
        if (Host <> nil) and (Host.Session <> nil) then Host.Session.AddClient(Client);
        Packet.ReadBuffer(States, SizeOf(States));
        Client.States := States;
        DoLanOnCommand(leShellSessionJoin);
      end;
      Exit;
    end;
    if Packet.GetCommand = 419 then
    begin
      FPublicServerGetRegIDFrom := Packet.GetIDFrom;
      Host := FPublicServer.GetClientByID(FPublicServerGetRegIDFrom);
      if Host <> nil then
      begin
        if Host.Session <> nil then Host.Session.Locked := True;
        PacketCount := Packet.ReadInteger;
        for I := 0 to PacketCount - 1 do
        begin
          ID := Packet.ReadInteger;
          if ID > 0 then
          begin
            Client := FPublicServer.GetClientByID(ID);
            Packet.ReadBuffer(States, SizeOf(States));
            if Client <> nil then Client.States := States;
          end
          else if Host.Session <> nil then Host.Session.SessionID := Packet.ReadInteger
          else Packet.ReadInteger;
        end;
        DoLanOnCommand(leShellSessionLock);
      end;
      Exit;
    end;
    if Packet.GetCommand = 421 then
    begin
      FPublicServerGetRegIDFrom := Packet.GetIDFrom;
      Host := FPublicServer.GetOrCreateClient(FPublicServerGetRegIDFrom);
      if Host.Session = nil then FPublicServer.CreateSession(Host);
      Host.Session.MaxPlayers := Packet.ReadInteger;
      Host.Session.GameName := Packet.ReadShortString;
      Host.Session.MapName := Packet.ReadShortString;
      Host.Session.Money := Packet.ReadInteger;
      Host.Session.FogOfWar := Packet.ReadBoolean;
      Host.Session.BattleField := Packet.ReadByte;
      PacketCount := Packet.ReadInteger;
      for I := 0 to PacketCount - 1 do
      begin
        MemberID := Packet.ReadInteger;
        Client := FPublicServer.GetClientByID(MemberID);
        Packet.ReadBuffer(States, SizeOf(States));
        if Client <> nil then
        begin
          Client.States := States;
          Host.Session.AddClient(Client);
        end;
      end;
      DoLanOnCommand(leShellSessionInfo);
      Exit;
    end;
    if Packet.GetCommand = 428 then
    begin
      FPublicServerGetRegIDFrom := Packet.GetIDFrom;
      if Sender <> nil then Sender.Team := Packet.ReadShortInt;
      Exit;
    end;
    if Packet.GetCommand = 430 then
    begin
      CoreName := Packet.ReadShortString;
      DataName := Packet.ReadShortString;
      Stream := TMemoryStream.Create;
      try
        PacketCount := Packet.ReadInteger;
        if PacketCount > 0 then
        begin
          Stream.WriteBuffer(Packet.GetData^[Packet.FReadPosition], PacketCount);
          Stream.Position := 0;
          FSelectParser.LoadFromBinStream(Stream);
        end
        else FSelectParser.Clear;
        FSelectParser.WriteAsString('core', CoreName);
        FSelectParser.WriteAsString('data', DataName);
        DoLanOnCommand(leShellServerInfo);
      finally
        Stream.Free;
      end;
      Exit;
    end;
    if Packet.GetCommand = 403 then
    begin
      FPublicServerGetRegIDFrom := Packet.ReadInteger;
      Client := FPublicServer.GetClientByID(FPublicServerGetRegIDFrom);
      if Client <> nil then
      begin
        Packet.ReadBuffer(States, SizeOf(States));
        Client.States := States;
        Client.Nick := Packet.ReadShortString;
        Client.Country := Packet.ReadShortString;
        Client.Score := Packet.ReadInteger;
        Client.GamesPlayed := Packet.ReadInteger;
        Client.GamesWin := Packet.ReadInteger;
        Packet.ReadBuffer(LastGame, SizeOf(LastGame));
        Client.LastGame := LastGame;
        Client.Info := Packet.ReadShortString;
        Packet.ReadBuffer(PingTime, SizeOf(PingTime));
        Client.PingTime := PingTime;
        if Client.ID = FMyInfoID then
        begin
          SetMyNick(Client.Nick);
          FMyCountry := Client.Country;
          FPublicServerProfScore := Client.Score;
          FPublicServerProfGamesPlayed := Client.GamesPlayed;
          FPublicServerProfGamesWin := Client.GamesWin;
          FPublicServerProfLastGame := Client.LastGame;
          FMyProfInfo := Client.Info;
        end;
        DoLanOnCommand(leShellClientInfo);
      end;
      Exit;
    end;
    if Packet.GetCommand = 422 then
    begin
      FPublicServerGetRegIDFrom := Packet.GetIDFrom;
      Nick := Packet.ReadShortString;
      Country := Packet.ReadShortString;
      Profile := Packet.ReadShortString;
      Packet.ReadBuffer(States, SizeOf(States));
      Score := Packet.ReadInteger;
      GamesPlayed := Packet.ReadInteger;
      GamesWin := Packet.ReadInteger;
      Packet.ReadBuffer(LastGame, SizeOf(LastGame));
      Packet.ReadBuffer(PingTime, SizeOf(PingTime));
      Client := FPublicServer.GetOrCreateClient(FPublicServerGetRegIDFrom);
      Client.Nick := Nick;
      Client.Country := Country;
      Client.Info := Profile;
      Client.ID := FPublicServerGetRegIDFrom;
      Client.States := States;
      Client.Score := Score;
      Client.GamesPlayed := GamesPlayed;
      Client.GamesWin := GamesWin;
      Client.LastGame := LastGame;
      Client.PingTime := PingTime;
      if FPublicServerIsReconnection then
      begin
        if (FReconnectMasterID = 0) and (FReconnectSessionID = 0) then
          PublicSrvReconDone
        else FPendingServerEvent := 422;
      end;
      DoLanOnCommand(leShellClientConnected);
      Exit;
    end;
    if Packet.GetCommand = 436 then
    begin
      FPublicServerGetRegIDFrom := Packet.GetIDFrom;
      Nick := Packet.ReadShortString;
      Country := Packet.ReadShortString;
      Profile := Packet.ReadShortString;
      Packet.ReadBuffer(States, SizeOf(States));
      Score := Packet.ReadInteger;
      GamesPlayed := Packet.ReadInteger;
      GamesWin := Packet.ReadInteger;
      Packet.ReadBuffer(LastGame, SizeOf(LastGame));
      Packet.ReadBuffer(PingTime, SizeOf(PingTime));
      Client := FPublicServer.GetOrCreateClient(FPublicServerGetRegIDFrom);
      Client.Nick := Nick;
      Client.Country := Country;
      Client.Info := Profile;
      Client.States := States;
      Client.Score := Score;
      Client.GamesPlayed := GamesPlayed;
      Client.GamesWin := GamesWin;
      Client.LastGame := LastGame;
      Client.PingTime := PingTime;
      DoLanOnCommand(leShellClientUpdateInfo);
      Exit;
    end;
    if Packet.GetCommand = 423 then
    begin
      FPublicServerGetRegIDFrom := Packet.GetIDFrom;
      Client := FPublicServer.GetClientByID(FPublicServerGetRegIDFrom);
      DoLanOnCommand(leShellClientDisconnected);
      FPublicServer.RemoveClient(Client);
      Exit;
    end;
    if Packet.GetCommand = 407 then
    begin
      FPublicServerGetRegIDFrom := Packet.GetIDFrom;
      FPublicServerGetRegIDTo := Packet.GetIDTo;
      FPublicServerGetRegMessage := Packet.ReadShortString;
      if FPublicServerGetRegIDFrom <> FMyInfoID then DoLanOnCommand(leShellMessage);
      Exit;
    end;
    if Packet.GetCommand = 405 then
    begin
      FPublicServerGetRegIDFrom := Packet.GetIDFrom;
      FPublicServerGetRegIDTo := Packet.GetIDTo;
      FPublicServerGetRegMessage := Packet.ReadShortString;
      if FPublicServerGetRegIDFrom <> FMyInfoID then DoLanOnCommand(leShellSessionMessage);
      Exit;
    end;
    if Packet.GetCommand = 444 then
    begin
      FPublicServerGetRegIDFrom := Packet.GetIDFrom;
      FPublicServerGetRegIDTo := Packet.GetIDTo;
      try
        Stream := TMemoryStream.Create;
        FParserID := Packet.ReadInteger;
        if Packet.GetSize > Packet.FReadPosition then
          Stream.WriteBuffer(Packet.GetData^[Packet.FReadPosition], Packet.GetSize - Packet.FReadPosition);
        Stream.Position := 0;
        FSelectParser.LoadFromBinStream(Stream);
        if FPublicServerGetRegIDFrom <> FMyInfoID then DoLanOnCommand(leSessionParser);
      finally
        Stream.Free;
      end;
      Exit;
    end;
    if Packet.GetCommand = 425 then
    begin
      MessageText := Packet.ReadShortString;
      Accepted := Packet.ReadBoolean;
      if Accepted then DoLanOnCommand(leShellValidEmail)
      else DoLanOnCommand(leShellInvalidEmail);
      Exit;
    end;
    if Packet.GetCommand = 432 then
    begin
      FPublicServerGetRegIDFrom := Packet.GetIDFrom;
      Host := FPublicServer.GetClientByID(FPublicServerGetRegIDFrom);
      if (Host <> nil) and (Host.Session <> nil) then
      begin
        Host.Session.Closed := True;
        Packet.ReadBuffer(LastGame, SizeOf(LastGame));
        PacketCount := Packet.ReadInteger;
        for I := 0 to PacketCount - 1 do
        begin
          Client := FPublicServer.GetClientByID(Packet.ReadInteger);
          if Client <> nil then Client.Score := Packet.ReadInteger;
        end;
        DoLanOnCommand(leShellSessionClose);
      end;
      Exit;
    end;
    if Packet.GetCommand = 434 then
    begin
      FSelectParser.Clear;
      Marker := Packet.ReadByte;
      while Marker > 0 do
      begin
        with FSelectParser.AddChild('*') do
        begin
          WriteAsString('nick', Packet.ReadShortString);
          WriteAsString('country', Packet.ReadShortString);
          WriteAsInteger('score', Packet.ReadInteger);
          WriteAsInteger('games', Packet.ReadInteger);
          WriteAsInteger('wins', Packet.ReadInteger);
          Packet.ReadBuffer(LastGame, SizeOf(LastGame));
          WriteAsString('lasttime', TimeToStr(LastGame));
          if Marker > 1 then WriteAsInteger('lanid', Packet.ReadInteger);
        end;
        Marker := Packet.ReadByte;
      end;
      DoLanOnCommand(leShellUpdateTopList);
      Exit;
    end;
    if Packet.GetCommand = 445 then
    begin
      try
        Stream := TMemoryStream.Create;
        FPublicServerGetRegIDFrom := Packet.GetIDFrom;
        FPublicServerGetRegIDTo := Packet.GetIDTo;
        PacketCount := Packet.ReadInteger;
        if PacketCount > 0 then
        begin
          Stream.WriteBuffer(Packet.GetData^[Packet.FReadPosition], PacketCount);
          Stream.Position := 0;
          FSelectParser.LoadFromBinStream(Stream);
        end
        else FSelectParser.Clear;
        DoLanOnCommand(leSessionRecreate);
      finally
        Stream.Free;
      end;
      Exit;
    end;
    if Packet.GetCommand = 446 then
    begin
      FPublicServerGetRegIDFrom := Packet.GetIDFrom;
      FPublicServerGetRegIDTo := Packet.GetIDTo;
      DoLanOnCommand(leSessionRejoin);
      Exit;
    end;
    if Packet.GetCommand = 448 then
    begin
      FPendingServerEvent := 448;
      Exit;
    end;
    if Packet.GetCommand = 401 then
    begin
      FPublicServerGetRegIDFrom := Packet.GetIDFrom;
      FPublicServerGetRegIDTo := Packet.GetIDTo;
      if FPublicServerGetRegIDFrom <> 0 then
      begin
        Packet.ReadBuffer(PingTime, SizeOf(PingTime));
        Client := FPublicServer.GetClientByID(FPublicServerGetRegIDFrom);
        if Client <> nil then Client.PingTime := PingTime;
      end
      else
      begin
        PacketCount := Packet.ReadInteger;
        for I := 0 to PacketCount - 1 do
        begin
          Client := FPublicServer.GetClientByID(Packet.ReadInteger);
          Packet.ReadBuffer(PingTime, SizeOf(PingTime));
          if Client <> nil then Client.PingTime := PingTime;
        end;
      end;
      DoLanOnCommand(lePingInfo);
      Exit;
    end;
    if Packet.GetCommand = 451 then
    begin
      FSelectParser.Clear;
      Rows := FSelectParser.AddChild('friends');
      Rows.WriteAsInteger('total', Packet.ReadInteger);
      Rows := Rows.AddChild('rows');
      Marker := Packet.ReadByte;
      while Marker > 0 do
      begin
        with Rows.AddChild('*') do
        begin
          WriteAsInteger('friend', Packet.ReadInteger);
          WriteAsInteger('status', Packet.ReadInteger);
          WriteAsString('nick', Packet.ReadShortString);
        end;
        Marker := Packet.ReadByte;
      end;
      DoLanOnCommand(leSelectFriends);
      Exit;
    end;
    if Packet.GetCommand = 455 then
    begin
      FSelectParser.Clear;
      Rows := FSelectParser.AddChild('chats');
      PacketCount := Packet.ReadInteger;
      if PacketCount = 0 then
      begin
        Marker := Packet.ReadByte;
        while Marker > 0 do
        begin
          with Rows.AddChild('*') do
          begin
            WriteAsInteger('senid', Packet.ReadInteger);
            WriteAsString('nick', Packet.ReadShortString);
            WriteAsInteger('count', Packet.ReadInteger);
          end;
          Marker := Packet.ReadByte;
        end;
      end
      else
      begin
        Rows.WriteAsInteger('total', Packet.ReadInteger);
        Rows := Rows.AddChild('rows');
        Marker := Packet.ReadByte;
        while Marker > 0 do
        begin
          with Rows.AddChild('*') do
          begin
            WriteAsInteger('id', Packet.ReadInteger);
            WriteAsInteger('senid', Packet.ReadInteger);
            WriteAsInteger('recid', Packet.ReadInteger);
            WriteAsString('mess', Packet.ReadString);
            Packet.ReadBuffer(LastGame, SizeOf(LastGame));
            WriteAsString('sent', DateTimeToStr(LastGame));
            WriteAsInteger('stat', Packet.ReadInteger);
          end;
          Marker := Packet.ReadByte;
        end;
      end;
      DoLanOnCommand(leSelectChats);
      Exit;
    end;
    if Packet.GetCommand = 460 then
    begin
      FSelectParser.Clear;
      Rows := FSelectParser.AddChild('clans');
      Rows.WriteAsInteger('total', Packet.ReadInteger);
      Rows := Rows.AddChild('rows');
      Marker := Packet.ReadByte;
      while Marker > 0 do
      begin
        with Rows.AddChild('*') do
        begin
          WriteAsInteger('id', Packet.ReadInteger);
          WriteAsInteger('userid', Packet.ReadInteger);
          WriteAsString('clname', Packet.ReadShortString);
          WriteAsInteger('status', Packet.ReadInteger);
          WriteAsInteger('score', Packet.ReadInteger);
          Packet.ReadBuffer(LastGame, SizeOf(LastGame));
          WriteAsString('owned', DateTimeToStr(LastGame));
        end;
        Marker := Packet.ReadByte;
      end;
      DoLanOnCommand(leSelectClans);
      Exit;
    end;
    if Packet.GetCommand = 465 then
    begin
      FSelectParser.Clear;
      Rows := FSelectParser.AddChild('members');
      PacketCount := Packet.ReadInteger;
      Rows.WriteAsInteger('total', PacketCount);
      Rows := Rows.AddChild('rows');
      Marker := Packet.ReadByte;
      while Marker > 0 do
      begin
        with Rows.AddChild('*') do
        begin
          WriteAsInteger('id', Packet.ReadInteger);
          WriteAsInteger('clanid', Packet.ReadInteger);
          WriteAsInteger('userid', Packet.ReadInteger);
          Packet.ReadBuffer(LastGame, SizeOf(LastGame));
          WriteAsString('accept', DateTimeToStr(LastGame));
          if PacketCount > 0 then
          begin
            WriteAsString('clname', Packet.ReadShortString);
            WriteAsString('nick', Packet.ReadShortString);
          end;
        end;
        Marker := Packet.ReadByte;
      end;
      DoLanOnCommand(leSelectMembers);
      Exit;
    end;
    if Packet.GetCommand = 469 then
    begin
      FSelectParser.Clear;
      Marker := Packet.ReadByte;
      if Marker > 0 then
      begin
        Rows := FSelectParser.AddChild('admins');
        Rows.WriteAsInteger('id', Packet.ReadInteger);
        Rows.WriteAsInteger('userid', Packet.ReadInteger);
        Rows.WriteAsInteger('status', Packet.ReadInteger);
      end;
      DoLanOnCommand(leSelectAdmins);
      Exit;
    end;
    if Packet.GetCommand = 477 then
    begin
      FSelectParser.Clear;
      Rows := FSelectParser.AddChild('stats');
      Marker := Packet.ReadByte;
      for I := 0 to Marker - 1 do Rows.AddChild('*').SetAsInteger(Packet.ReadInteger);
      DoLanOnCommand(leSelectStats);
      Exit;
    end;
    if Packet.GetCommand = 481 then
    begin
      for I := FPublicServer.GetSessionsCount - 1 downto 0 do
        FPublicServer.RemoveSession(FPublicServer.GetSessionByIndex(I));
      ID := Packet.ReadInteger;
      while ID <> 0 do
      begin
        Session := FPublicServer.CreateSession(FPublicServer.GetOrCreateClient(ID));
        Session.MaxPlayers := Packet.ReadInteger;
        Session.GameName := Packet.ReadShortString;
        Session.MapName := Packet.ReadShortString;
        Session.Money := Packet.ReadInteger;
        Session.FogOfWar := Packet.ReadBoolean;
        Session.BattleField := Packet.ReadByte;
        PacketCount := Packet.ReadInteger;
        for I := 0 to PacketCount - 1 do
          Session.AddClient(FPublicServer.GetOrCreateClient(Packet.ReadInteger));
        ID := Packet.ReadInteger;
      end;
      DoLanOnCommand(leGetSessions);
      Exit;
    end;
    if Packet.GetCommand = 485 then
    begin
      FPendingServerEvent := 485;
      Exit;
    end;
    if Packet.GetCommand = 486 then
    begin
      DoLanOnCommand(leChecksumFailed);
      Exit;
    end;
  except
  end;
end;
{ @end $5B7F58 }

{ @routine $5BA098 TXLan_SetNoDelayOption }
procedure TXLan.SetNoDelayOption(opt: Boolean);
begin
  if FNoDelayOption <> opt then
  begin
    FNoDelayOption := opt;
    SetSockOptNoDelay(opt);
  end;
end;
{ @end $5BA098 }

{$IFDEF LINUX}
{$I xlanlinuxpoll.inc}
{$ELSE}
{ @routine $5BA0AC TXLan_SetSockOptNoDelay }
function TXLan.SetSockOptNoDelay(Option: Boolean; Socket: TCustomWinSocket): Integer;
var
  Value: Integer;
begin
  if (Socket <> nil) and (Socket.SocketHandle <> INVALID_SOCKET) then
  begin
    Value := Ord(Option);
    Result := setsockopt(Socket.SocketHandle, IPPROTO_TCP,
      TCP_NODELAY, PAnsiChar(@Value), SizeOf(Value));
    {$IFNDEF UTILITY}if Result < 0 then eLog(Format('setsockopt TCP_NODELAY error: %d', [Result])){$ENDIF};
  end
  else
    Result := -1;
end;

function TXLan.SetSockOptNoDelay(Option: Boolean): Integer;
var
  I, PeerResult: Integer;
begin
  Result := -1;
  if (FPublicServerSocket <> nil) and FPublicServerSocket.Active and
    (FPublicServerSocket.Socket <> nil) then
    Result := SetSockOptNoDelay(Option, FPublicServerSocket.Socket);
  if (FServerSocket <> nil) and FServerSocket.Active and
    (FServerSocket.Socket <> nil) then
    for I := FServerSocket.Socket.ActiveConnections - 1 downto 0 do
    begin
      PeerResult := SetSockOptNoDelay(Option, FServerSocket.Socket.Connections[I]);
      if Result < 0 then Result := PeerResult;
    end;
end;

function TXLan.SetSockOptKeepAlive(Option: Boolean; Socket: TCustomWinSocket): Integer;
var
  Value: Integer;
  KeepAliveCfg: TTcpKeepAliveVals;
  BytesReturned: LongWord;
begin
  if (Socket <> nil) and (Socket.SocketHandle <> INVALID_SOCKET) then
  begin
    Value := Ord(Option);
    Result := setsockopt(Socket.SocketHandle, SOL_SOCKET,
      SO_KEEPALIVE, PAnsiChar(@Value), SizeOf(Value));
    if (Result = 0) and Option then
    begin
      ResolveWSAIoctlProc;
      if Assigned(gWSAIoctlProc) then
      begin
        KeepAliveCfg.OnOff := 1;
        KeepAliveCfg.KeepAliveTime := cTcpKeepAliveIdleMs;
        KeepAliveCfg.KeepAliveInterval := cTcpKeepAliveIntervalMs;
        BytesReturned := 0;
        gWSAIoctlProc(Socket.SocketHandle, cSIOKeepAliveVals,
          @KeepAliveCfg, SizeOf(KeepAliveCfg), nil, 0, BytesReturned, nil, nil);
      end;
    end;
  end
  else
    Result := -1;
end;
{ @end $5BA0AC }

{$ENDIF}

{ @routine $5BA188 TXLan_GetChecksum }
function TXLan.GetChecksum: AnsiString;
begin
  Result := '';
end;
{ @end $5BA188 }

{ @routine $5BA194 TXLan_SendDataFrom }
procedure TXLan.SendDataFrom(Packet: TXPackage; Sender, Receiver: TXLanClientInfoBase; IncludeSelf: Boolean);
var
{$IFNDEF LINUX}
  I: Integer;
{$ENDIF}
  SenderID, ReceiverID: Integer;
{$IFNDEF LINUX}
  RemoteAddr: TSockAddrIn;
{$ENDIF}
begin
  if Sender = nil then SenderID := FMyClientInfo.ID
  else SenderID := Sender.ID;
  if Receiver = nil then ReceiverID := 0
  else ReceiverID := Receiver.ID;
  if ReceiverID <> FMyClientInfo.ID then
    case FMode of
      lmClient:
        begin
          Packet.WriteDataToSocket(SenderID, ReceiverID, FPublicServerSocket.{$IFDEF LINUX}Iterator{$ELSE}Socket{$ENDIF});
          BytesSent := BytesSent + Packet.GetSize;
        end;
      lmOpenServer, lmCloseServer:
        if GetPublicSrvMode then
        begin
          Packet.WriteDataToSocket(SenderID, ReceiverID, FPublicServerSocket.{$IFDEF LINUX}Iterator{$ELSE}Socket{$ENDIF});
          BytesSent := BytesSent + Packet.GetSize;
        end
        else if ReceiverID = 0 then
        begin
          {$IFDEF LINUX}
          FServerSocket.IterReset;
          while FServerSocket.IterNext do
            if FServerSocket.Iterator.UserData <> nil then
          {$ELSE}
          for I := FServerSocket.Socket.ActiveConnections - 1 downto 0 do
            if FServerSocket.Socket.Connections[I].Data <> nil then
          {$ENDIF}
            begin
              Packet.WriteDataToSocket(SenderID, ReceiverID, FServerSocket.{$IFDEF LINUX}Iterator{$ELSE}Socket.Connections[I]{$ENDIF});
              BytesSent := BytesSent + Packet.GetSize;
            end;
        end
        else
        begin
          {$IFDEF LINUX}
          FServerSocket.IterReset;
          while FServerSocket.IterNext do
            if FServerSocket.Iterator.UserData <> nil then
          {$ELSE}
          for I := FServerSocket.Socket.ActiveConnections - 1 downto 0 do
            if FServerSocket.Socket.Connections[I].Data <> nil then
          {$ENDIF}
            begin
              {$IFDEF LINUX}
              if ReceiverID = FServerSocket.Iterator.NetAddress.s_addr then
              {$ELSE}
              RemoteAddr := FServerSocket.Socket.Connections[I].RemoteAddr;
              if ReceiverID = Integer(RemoteAddr.sin_addr.S_addr) then
              {$ENDIF}
              begin
                Packet.WriteDataToSocket(SenderID, ReceiverID, FServerSocket.{$IFDEF LINUX}Iterator{$ELSE}Socket.Connections[I]{$ENDIF});
                BytesSent := BytesSent + Packet.GetSize;
                Break;
              end;
            end;
        end;
    end;
  if (ReceiverID = FMyClientInfo.ID) or (IncludeSelf) then
  begin
    Packet.SetPosition(0);
    Packet.SetIDFrom(SenderID);
    Packet.SetIDTo(ReceiverID);
    if Sender = nil then OnPackageRead(FMyClientInfo, Packet)
    else OnPackageRead(Sender, Packet);
  end;
end;
{ @end $5BA194 }

{ @routine $5BA3A4 TXLan_SendDataThreadedFrom }
procedure TXLan.SendDataThreadedFrom(Packet: TXPackage; Sender, Receiver: TXLanClientInfoBase; IncludeSelf: Boolean);
var
{$IFNDEF LINUX}
  I: Integer;
{$ENDIF}
  SenderID, ReceiverID: Integer;
{$IFNDEF LINUX}
  RemoteAddr: TSockAddrIn;
{$ENDIF}
begin
  if Sender = nil then SenderID := FMyClientInfo.ID
  else SenderID := Sender.ID;
  if Receiver = nil then ReceiverID := 0
  else ReceiverID := Receiver.ID;
  if ReceiverID <> FMyClientInfo.ID then
    case FMode of
      lmClient:
        begin
          FUpdateThread.Send(Packet, SenderID, ReceiverID, FPublicServerSocket.{$IFDEF LINUX}Iterator{$ELSE}Socket{$ENDIF});
          BytesSent := BytesSent + Packet.GetSize;
        end;
      lmOpenServer, lmCloseServer:
        if GetPublicSrvMode then
        begin
          FUpdateThread.Send(Packet, SenderID, ReceiverID, FPublicServerSocket.{$IFDEF LINUX}Iterator{$ELSE}Socket{$ENDIF});
          BytesSent := BytesSent + Packet.GetSize;
        end
        else if ReceiverID = 0 then
        begin
          {$IFDEF LINUX}
          FServerSocket.IterReset;
          while FServerSocket.IterNext do
            if FServerSocket.Iterator.UserData <> nil then
          {$ELSE}
          for I := FServerSocket.Socket.ActiveConnections - 1 downto 0 do
            if FServerSocket.Socket.Connections[I].Data <> nil then
          {$ENDIF}
            begin
              FUpdateThread.Send(Packet, SenderID, ReceiverID, FServerSocket.{$IFDEF LINUX}Iterator{$ELSE}Socket.Connections[I]{$ENDIF});
              BytesSent := BytesSent + Packet.GetSize;
            end;
        end
        else
        begin
          {$IFDEF LINUX}
          FServerSocket.IterReset;
          while FServerSocket.IterNext do
            if FServerSocket.Iterator.UserData <> nil then
          {$ELSE}
          for I := FServerSocket.Socket.ActiveConnections - 1 downto 0 do
            if FServerSocket.Socket.Connections[I].Data <> nil then
          {$ENDIF}
            begin
              {$IFDEF LINUX}
              if FServerSocket.Iterator.NetAddress.s_addr = ReceiverID then
              {$ELSE}
              RemoteAddr := FServerSocket.Socket.Connections[I].RemoteAddr;
              if ReceiverID = Integer(RemoteAddr.sin_addr.S_addr) then
              {$ENDIF}
              begin
                FUpdateThread.Send(Packet, SenderID, ReceiverID, FServerSocket.{$IFDEF LINUX}Iterator{$ELSE}Socket.Connections[I]{$ENDIF});
                BytesSent := BytesSent + Packet.GetSize;
                Break;
              end;
            end;
        end;
    end;
  if (ReceiverID = FMyClientInfo.ID) or (IncludeSelf) then
  begin
    Packet.SetPosition(0);
    Packet.SetIDFrom(SenderID);
    Packet.SetIDTo(ReceiverID);
    if Sender = nil then OnPackageRead(FMyClientInfo, Packet)
    else OnPackageRead(Sender, Packet);
  end;
end;
{ @end $5BA3A4 }

{ @routine $5BA5C8 TXLan_SendPackage }
procedure TXLan.SendPackage(Packet: TXPackage; Receiver: TXLanClientInfoBase; IncludeSelf: Boolean);
begin
  if FMode <> lmNone then SendDataFrom(Packet, nil, Receiver, IncludeSelf);
end;
{ @end $5BA5C8 }

{ @routine $5BA5E4 TXLan_SendPackageThreaded }
procedure TXLan.SendPackageThreaded(Packet: TXPackage; Receiver: TXLanClientInfoBase; IncludeSelf: Boolean);
begin
  if FMode <> lmNone then SendDataThreadedFrom(Packet, nil, Receiver, IncludeSelf);
end;
{ @end $5BA5E4 }

{ @routine $5BA600 TXLan_DoLanClientConnect }
procedure TXLan.DoLanClientConnect(Info: TXLanClientInfoBase);
begin
  Log('Connecting');
  if Assigned(FConnectEvent) then
    FConnectEvent(Self, Info);
end;
{ @end $5BA600 }

{ @routine $5BA670 TXLan_DoLanClientDisconnect }
procedure TXLan.DoLanClientDisconnect(Info: TXLanClientInfoBase);
begin
  Log('Disconnecting');
  if Assigned(FDisconnectEvent) then
    FDisconnectEvent(Self, Info);
end;
{ @end $5BA670 }

{ @routine $5BA6E4 TXLan_DoLanClientRead }
procedure TXLan.DoLanClientRead(Info: TXLanClientInfoBase; Packet: TXPackage);
begin
  if Assigned(FPacketEvent) then FPacketEvent(Self, Info, Packet);
end;
{ @end $5BA6E4 }

{ @routine $5BA6FC TXLan_DoOnChangeServersList }
procedure TXLan.DoOnChangeServersList;
begin
  if Assigned(FServersChangedEvent) then
    FServersChangedEvent(Self);
end;
{ @end $5BA6FC }

{ @routine $5BA710 TXLan_DoLanOnParserReceive }
procedure TXLan.DoLanOnParserReceive(Info: TXLanClientInfoBase);
begin
end;
{ @end $5BA710 }

{ @routine $5BA714 TXLan_DoLanOnCommand }
procedure TXLan.DoLanOnCommand(Event: TLanEvent);
begin
end;
{ @end $5BA714 }

{ @routine $5BA718 TXLan_DoLanError }
procedure TXLan.DoLanError(Info: TXLanClientInfoBase);
begin
  Log('Error');
  if Assigned(FErrorEvent) then
    FErrorEvent(Self, Info);
end;
{ @end $5BA718 }

{ @routine $5BA784 TXLan_DoLanTerminated }
procedure TXLan.DoLanTerminated(Tag: Integer);
begin
  Log('Terminated');
  if Assigned(FTerminatedEvent) then
    FTerminatedEvent(Self, Tag);
end;
{ @end $5BA784 }

{ @routine $5BA7F4 TXLan_DoLanClientInfoChanged }
procedure TXLan.DoLanClientInfoChanged(Info: TXLanClientInfoBase);
begin
  if Assigned(FClientInfoChangedEvent) then
    FClientInfoChangedEvent(Self, Info);
end;
{ @end $5BA7F4 }

{$IFNDEF LINUX}
{ @routine $5BA80C TXLan_OnDiscoveryRead }
procedure TXLan.OnDiscoveryRead(Sender: TObject; Data: TStream; Binding: TIdSocketHandle);
var
  Writer: TXPackageWriter;
  Server: TXLanServerInfoBase;
begin
  Writer := nil;
  try
    Writer := CreatePackage;
    Writer.PrepareToRead;
    if not Writer.ReadDataFromStream(Data) then
    begin
      FreePackage(Writer);
      debug.Assert(False, 'UDP Internal error');
      Exit;
    end;
    case Writer.GetCommand of
      1:
        if (FMode = lmOpenServer) and (not GetPublicSrvMode) then
        begin
          Writer.MakePackage(2);
          FServerInfo.WriteToPackage(Writer);
          FDiscoveryClient.Host := Binding.PeerIP;
          FDiscoveryClient.Active := True;
          Writer.WriteDataToSocket(FServerInfo.ID, 0, FDiscoveryClient);
        end;
      2, 4:
        if Writer.GetIDFrom <> GetMyIPAddress then
        begin
          Server := GetServerInfoByID(IPStrToInt(Binding.PeerIP));
          if Server = nil then
          begin
            Server := CreateServerInfo;
            Server.ID := IPStrToInt(Binding.PeerIP);
            FDiscoveredServers.Add(Server);
          end;
          Server.ReadFromPackage(Writer);
          DoOnChangeServersList;
        end;
      3:
        if Writer.GetIDFrom <> GetMyIPAddress then
        begin
          Server := GetServerInfoByID(IPStrToInt(Binding.PeerIP));
          if Server <> nil then
          begin
            FDiscoveredServers.RemoveAndFree(Server);
            DoOnChangeServersList;
          end;
        end;
    end;
  finally
    FreePackage(Writer);
  end;
end;
{ @end $5BA80C }
{$ENDIF}

{ @routine $5BA9D0 TXLan_RefreshServersList }
procedure TXLan.RefreshServersList;
var
  Writer: TXPackageWriter;
begin
  FDiscoveredServers.Clean;
  Writer := nil;
  try
    Writer := CreatePackage;
    Writer.MakePackage(1);
{$IFNDEF LINUX}
    FDiscoveryClient.Host := '255.255.255.255';
    FDiscoveryClient.Active := True;
    FDiscoveryClient.BroadcastEnabled := True;
    Writer.WriteDataToSocket(FMyClientInfo.ID, 0, FDiscoveryClient);
    FDiscoveryClient.BroadcastEnabled := False;
{$ENDIF}
  finally
    FreePackage(Writer);
  end;
end;
{ @end $5BA9D0 }

{ @routine $5BAA84 TXLan_GetServerInfo }
function TXLan.GetServerInfo(Index: Integer): TXLanServerInfoBase;
begin
  if (Index >= 0) and (Index < FDiscoveredServers.Count) then
    Result := TXLanServerInfoBase(FDiscoveredServers.Get(Index))
  else Result := nil;
end;
{ @end $5BAA84 }

{ @routine $5BAAA8 TXLan_GetServersCount }
function TXLan.GetServersCount: Integer;
begin
  Result := FDiscoveredServers.Count;
end;
{ @end $5BAAA8 }

{ @routine $5BAAB0 TXLan_GetServerInfoByID }
function TXLan.GetServerInfoByID(ID: Integer): TXLanServerInfoBase;
var
  I: Integer;
begin
  for I := GetServersCount - 1 downto 0 do
  begin
    Result := GetServerInfo(I);
    if Result.ID = ID then Exit;
  end;
  Result := nil;
end;
{ @end $5BAAB0 }

{ @routine $5BAAE0 TXLan_GetClientInfo }
function TXLan.GetClientInfo(Index: Integer): TXLanClientInfoBase;
begin
  if (Index >= 0) and (Index < FClients.Count) then
    Result := TXLanClientInfoBase(FClients.Get(Index))
  else Result := nil;
end;
{ @end $5BAAE0 }

{ @routine $5BAB04 TXLan_GetClientInfoByID }
function TXLan.GetClientInfoByID(ID: Integer): TXLanClientInfoBase;
var
  I: Integer;
begin
  for I := GetClientsCount - 1 downto 0 do
  begin
    Result := GetClientInfo(I);
    if ID = Result.ID then Exit;
  end;
  Result := nil;
end;
{ @end $5BAB04 }

{ @routine $5BAB34 TXLan_GetClientsCount }
function TXLan.GetClientsCount: Integer;
begin
  Result := FClients.Count;
end;
{ @end $5BAB34 }

{ @routine $5BAB3C TXLan_ClearClients }
procedure TXLan.ClearClients;
begin
  FClients.Remove(FMyClientInfo);
  FClients.Clean;
end;
{ @end $5BAB3C }

{ @routine $5BAB54 TXLan_UpdateMyInfo }
procedure TXLan.UpdateMyInfo;
var
  Writer: TXPackageWriter;
begin
  if FMode <> lmNone then
  begin
    Writer := nil;
    try
      Writer := CreatePackage;
      Writer.MakePackage(100);
      FMyClientInfo.WriteToPackage(Writer);
      SendPackage(Writer, nil, True);
      if GetPublicSrvMode then
      begin
        Writer.MakePackage(427);
        Writer.WriteShortInt(Byte(FMyClientInfo.Team));
        Writer.WriteDataToSocket(FMyInfoID, 0, FPublicServerSocket.{$IFDEF LINUX}Iterator{$ELSE}Socket{$ENDIF});
      end;
    finally
      FreePackage(Writer);
    end;
  end;
end;
{ @end $5BAB54 }

{ @routine $5BAC08 TXLan_UpdateMyServerInfo }
procedure TXLan.UpdateMyServerInfo;
var
  Writer: TXPackageWriter;
begin
  if FMode in [lmOpenServer, lmCloseServer] then
  begin
    Writer := nil;
    try
      Writer := CreatePackage;
      if FMode = lmOpenServer then
      begin
        Writer.MakePackage(4);
        FServerInfo.WriteToPackage(Writer);
{$IFNDEF LINUX}
        FDiscoveryClient.Host := '255.255.255.255';
        FDiscoveryClient.Active := True;
        FDiscoveryClient.BroadcastEnabled := True;
        Writer.WriteDataToSocket(FServerInfo.ID, 0, FDiscoveryClient);
        FDiscoveryClient.BroadcastEnabled := False;
{$ENDIF}
      end;
      Writer.MakePackage(200);
      FServerInfo.WriteToPackage(Writer);
      SendPackage(Writer, nil, False);
      if GetPublicSrvMode then
      begin
        Writer.MakePackage(426);
        Writer.WriteShortString(FServerInfo.GameName);
        Writer.WriteShortString(FServerInfo.MapFile);
        Writer.WriteInteger(FServerInfo.Money);
        Writer.WriteBoolean(FServerInfo.FogOfWar);
        Writer.WriteByte(FServerInfo.BattleFieldMode);
        Writer.WriteDataToSocket(FMyInfoID, 0, FPublicServerSocket.{$IFDEF LINUX}Iterator{$ELSE}Socket{$ENDIF});
      end;
    finally
      FreePackage(Writer);
    end;
  end;
end;
{ @end $5BAC08 }

{ @routine $5BAD70 TXLan_DoCreateLan }
procedure TXLan.DoCreateLan;
begin
end;
{ @end $5BAD70 }

{ @routine $5BAD74 TXLan_DoBeforeOpenConnection }
procedure TXLan.DoBeforeOpenConnection;
begin
  FPublicServerSocket.OnConnect := OnSocketConnect;
  FPublicServerSocket.OnDisconnect := OnSocketDisconnect;
  FPublicServerSocket.{$IFDEF LINUX}OnReceive{$ELSE}OnRead{$ENDIF} := OnSocketRead;
  {$IFDEF LINUX}FPublicServerSocket.OnCanSend := OnCanSend;{$ENDIF}
  FServerSocket.{$IFDEF LINUX}OnAccept{$ELSE}OnClientConnect{$ENDIF} := OnSocketConnect;
  FServerSocket.{$IFDEF LINUX}OnDisconnect{$ELSE}OnClientDisconnect{$ENDIF} := OnSocketDisconnect;
  FServerSocket.{$IFDEF LINUX}OnReceive{$ELSE}OnClientRead{$ENDIF} := OnSocketRead;
  {$IFDEF LINUX}FServerSocket.OnCanSend := OnCanSend;{$ENDIF}
end;
{ @end $5BAD74 }

{ @routine $5BADD0 TXLan_SendPackageToServer }
procedure TXLan.SendPackageToServer(Packet: TXPackage);
begin
  if FMode <> lmNone then SendDataFrom(Packet, nil, GetClientInfoByID(FServerInfo.ID), False);
end;
{ @end $5BADD0 }

{ @routine $5BADFC TXLan_SendPackageToServerThreaded }
procedure TXLan.SendPackageToServerThreaded(Packet: TXPackage);
begin
  if FMode <> lmNone then SendDataThreadedFrom(Packet, nil, GetClientInfoByID(FServerInfo.ID), False);
end;
{ @end $5BADFC }

{ @routine $5BAE28 TXLan_SendParser }
procedure TXLan.SendParser(const aid: Integer; Parser: TOSWParserStruct);
var
  Writer: TXPackageWriter;
  Stream: TMemoryStream;
begin
  if (FMode <> lmNone) and (Parser <> nil) then
  begin
    Stream := TMemoryStream.Create;
    Writer := CreatePackage;
    try
      Writer.MakePackage(50);
      Writer.WriteInteger(aid);
      Parser.SaveToBinStream(Stream);
      Writer.WriteBuffer(Stream.Memory^, Stream.Size);
      SendDataFrom(Writer, FMyClientInfo, nil, False);
    finally
      FreePackage(Writer);
      Stream.Free;
    end;
  end;
end;
{ @end $5BAE28 }

{ @routine $5BAEE4 TXLan_CreateClientInfo }
function TXLan.CreateClientInfo: TXLanClientInfoBase;
begin
  Result := TXLanClientInfoBase.Create;
end;
{ @end $5BAEE4 }

{ @routine $5BAEF4 TXLan_CreateServerInfo }
function TXLan.CreateServerInfo: TXLanServerInfoBase;
begin
  Result := TXLanServerInfoBase.Create;
end;
{ @end $5BAEF4 }

{ @routine $5BAF04 TXLan_GetMyIPAddress }
function TXLan.GetMyIPAddress: Integer;
begin
  Result := LocalIPAddress;
end;
{ @end $5BAF04 }

{ @routine $5BAF0C TXLan_PublicSrvLogin }
procedure TXLan.PublicSrvLogin;
var
  Writer: TXPackageWriter;
begin
  Writer := nil;
  try
    Writer := CreatePackage;
    Writer.MakePackage($19A);
    Writer.WriteShortString('1.0.0.7');
    Writer.WriteShortString(FClientBuildVersion);
    Writer.WriteShortString(FMyEmail);
    Writer.WriteShortString(FMyPassword);
    Writer.WriteShortString(FMyCDKey);
    Writer.WriteDataToSocket(0, 0, FPublicServerSocket.{$IFDEF LINUX}Iterator{$ELSE}Socket{$ENDIF});
  finally
    FreePackage(Writer);
  end;
end;
{ @end $5BAF0C }

{ @routine $5BAFC8 TXLan_PublicSrvRegister }
procedure TXLan.PublicSrvRegister;
var
  Writer: TXPackageWriter;
begin
  Writer := nil;
  try
    Writer := CreatePackage;
    if FMyInfoID = 0 then
    begin
      Writer.MakePackage($198);
      Writer.WriteShortString('1.0.0.7');
      Writer.WriteShortString(FClientBuildVersion);
      Writer.WriteShortString(FMyEmail);
      Writer.WriteShortString(FMyPassword);
      Writer.WriteShortString(FMyCDKey);
      Writer.WriteShortString(FMyInfoName);
      Writer.WriteShortString(FMyCountry);
      Writer.WriteShortString(FMyProfInfo);
      Writer.WriteDataToSocket(0, 0, FPublicServerSocket.{$IFDEF LINUX}Iterator{$ELSE}Socket{$ENDIF});
    end
    else
    begin
      Writer.MakePackage($1B3);
      Writer.WriteShortString(FMyPassword);
      Writer.WriteShortString(FMyInfoName);
      Writer.WriteShortString(FMyCountry);
      Writer.WriteShortString(FMyProfInfo);
      Writer.WriteDataToSocket(FMyInfoID, 0, FPublicServerSocket.{$IFDEF LINUX}Iterator{$ELSE}Socket{$ENDIF});
    end;
  finally
    FreePackage(Writer);
  end;
end;
{ @end $5BAFC8 }

{$IFDEF LINUX}
procedure TXLan.ClientCallAction;
begin
  try
    if FPublicServerSocket <> nil then
    try
      FPublicServerSocket.CallAction;
    finally
      if Assigned(FPublicServerSocket.Eventer) and FPublicServerSocket.Eventer.InLoop then
      begin
        FPublicServerSocket.Eventer.InLoop := False;
        eLog('OnError: ClientCallAction still in the loop');
      end;
    end;
  except
    on E: Exception do
    begin
      eLog('OnException: ClientCallAction ' + E.Message);
      if Assigned(FPublicServerSocket.Eventer) then FPublicServerSocket.Eventer.InLoop := False;
    end;
  end;
end;

procedure TXLan.ServerCallAction;
begin
  try
    if FServerSocket <> nil then
    try
      FServerSocket.CallAction;
    finally
      if Assigned(FServerSocket.Eventer) and FServerSocket.Eventer.InLoop then
      begin
        FServerSocket.Eventer.InLoop := False;
        eLog('OnError: ServerCallAction still in the loop');
      end;
    end;
  except
    on E: Exception do
    begin
      eLog('OnException: ServerCallAction ' + E.Message);
      if Assigned(FServerSocket.Eventer) then FServerSocket.Eventer.InLoop := False;
    end;
  end;
end;

procedure TXLan.PublicCallAction;
begin
  ClientCallAction;
end;
{$ENDIF}

{ @routine $5BB11C TXLan_GetClientSocketHost }
function TXLan.GetClientSocketHost: AnsiString;
begin
  if Assigned(FPublicServerSocket) then
    Result := FPublicServerSocket.Host
  else
    Result := '';
end;
{ @end $5BB11C }

{ @routine $5BB144 TXLan_SetClientSocketHost }
procedure TXLan.SetClientSocketHost(const val: AnsiString);
begin
  if Assigned(FPublicServerSocket) then
    FPublicServerSocket.Host := val;
end;
{ @end $5BB144 }

{ @routine $5BB154 TXLan_GetClientSocketPort }
function TXLan.GetClientSocketPort: Word;
begin
  if FPublicServerSocket <> nil then Result := FPublicServerSocket.Port
  else Result := 0;
end;
{ @end $5BB154 }

{ @routine $5BB164 TXLan_SetClientSocketPort }
procedure TXLan.SetClientSocketPort(val: Word);
begin
  if Assigned(FPublicServerSocket) then
    FPublicServerSocket.Port := val;
end;
{ @end $5BB164 }

{ @routine $5BB178 TSendDataThread_SafeClean }
procedure TSendDataThread.SafeClean;
begin
  FLock.Acquire;
  try
    FPendingSends.Clean;
  finally
    FLock.Release;
  end;
end;
{ @end $5BB178 }

{ @routine $5BB184 TSendDataThread_SafeDelete }
procedure TSendDataThread.SafeDelete;
begin
  FLock.Acquire;
  try
    if FPendingSends.Count > 0 then
    begin
      FCurrentSend := TSendData(FPendingSends.List^[0]);
      FPendingSends.Delete(0);
    end
    else
      FCurrentSend := nil;
  finally
    FLock.Release;
  end;
end;
{ @end $5BB184 }

{ @routine $5BB19C TSendDataThread_Execute }
procedure TSendDataThread.Execute;
var
  SendItem: TSendData;
begin
  while not Terminated do
  begin
    SafeDelete;
    SendItem := FCurrentSend;
    if SendItem <> nil then
    begin
      try
        if (SendItem.Packet <> nil) and (SendItem.Socket <> nil) and
           SendItem.Socket.Connected then
          SendItem.Packet.WriteDataToSocket(SendItem.SenderID,
            SendItem.ReceiverID, SendItem.Socket);
      finally
        FLock.Acquire;
        try
          if FCurrentSend = SendItem then
            FCurrentSend := nil;
        finally
          FLock.Release;
        end;
        SendItem.Free;
      end;
      ChangePriority;
    end
    else if FWakeEvent <> nil then
      FWakeEvent.WaitFor(50)
    else
      SysUtils.Sleep(1);
  end;
  SafeClean;
end;
{ @end $5BB19C }

{ @routine $5BB1F0 TSendDataThread_ChangePriority }
procedure TSendDataThread.ChangePriority;
var
  NewPriority, PendingCount, Scale: Integer;
begin
  PendingCount := GetDataListCount;
  if PendingCount = 0 then
    NewPriority := Ord(tpLowest)
  else
  begin
    Scale := FPriorityQueueScale;
    if Scale < 1 then Scale := 1;
    NewPriority := PendingCount div Scale + Ord(tpNormal);
    if NewPriority > Ord(tpHighest) then NewPriority := Ord(tpHighest);
  end;
  if Priority <> TThreadPriority(NewPriority) then Priority := TThreadPriority(NewPriority);
end;
{ @end $5BB1F0 }

{ @routine $5BB228 TSendDataThread_Create }
constructor TSendDataThread.Create;
begin
  inherited Create(True);
  FLock := SyncObjs.TCriticalSection.Create;
  FWakeEvent := SyncObjs.TEvent.Create(nil, False, False, '');
  FPendingSends := TPersistentObjectList.Create;
  FPendingSends.ReleaseStorageOnClear := False;
  Priority := tpLowest;
  FreeOnTerminate := False;
  FPriorityQueueScale := 10;
  Resume;
end;
{ @end $5BB228 }

{ @routine $5BB294 TSendDataThread_Destroy }
destructor TSendDataThread.Destroy;
begin
  FPendingSends.CleanFree;
  FWakeEvent.Free;
  FLock.Free;
  inherited Destroy;
end;
{ @end $5BB294 }

{ @routine $5BB2C4 TSendDataThread_Send }
procedure TSendDataThread.Send(Packet: TXPackage; SenderID, ReceiverID: Integer; Socket: {$IFDEF LINUX}TLSocket{$ELSE}TCustomWinSocket{$ENDIF});
var
  Data: TSendData;
begin
  if (not Terminated) and (Packet <> nil) and (Socket <> nil) then
  begin
    Data := TSendData.Create;
    Data.SenderID := SenderID;
    Data.ReceiverID := ReceiverID;
    Data.Socket := Socket;
    Data.Packet := Packet;
    FLock.Acquire;
    try
      FPendingSends.Add(Data);
    finally
      FLock.Release;
    end;
    if FWakeEvent <> nil then
      FWakeEvent.SetEvent;
  end;
end;
{ @end $5BB2C4 }

procedure TSendDataThread.Wake;
begin
  if FWakeEvent <> nil then
    FWakeEvent.SetEvent;
end;

procedure TSendDataThread.CancelSocket(Socket: {$IFDEF LINUX}TLSocket{$ELSE}TCustomWinSocket{$ENDIF});
var
  I: Integer;
  Item: TSendData;
begin
  if Socket = nil then Exit;
  FLock.Acquire;
  try
    for I := FPendingSends.Count - 1 downto 0 do
    begin
      Item := TSendData(FPendingSends.List^[I]);
      if (Item <> nil) and (Item.Socket = Socket) then
      begin
        FPendingSends.Delete(I);
        Item.Free;
      end;
    end;
  finally
    FLock.Release;
  end;
end;

procedure TSendDataThread.CancelAll;
begin
  SafeClean;
end;

{ @routine $5BB308 TSendDataThread_GetDataListCount }
function TSendDataThread.GetDataListCount: Integer;
begin
  FLock.Acquire;
  try
    Result := FPendingSends.Count;
  finally
    FLock.Release;
  end;
end;
{ @end $5BB308 }

// @unit-initialization $5BB340
// @unit-finalization $5BB310
initialization
finalization
end.
