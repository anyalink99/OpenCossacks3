unit XLanPublicServer;

interface

uses OSWPersistentClasses, OSWSerializer, XLanCommands;

type
  TXLanPublicServerSession = class;

  TXLanPublicServerClient = class;

  TXLanPublicServer = class(TObject) // @size $0C
  public
    FClients: TPersistentObjectList; // @offset $04
    FSessions: TPersistentObjectList; // @offset $08
    constructor Create; virtual; // @addr $5B3384 @slot $00
    destructor Destroy; override; // @addr $5B33D0
    function GetOrCreateClient(ID: Integer): TXLanPublicServerClient; // @addr $5B3408
    function CreateClient: TXLanPublicServerClient; // @addr $5B3428
    function CreateSession(Client: TXLanPublicServerClient): TXLanPublicServerSession; // @addr $5B344C
    procedure RemoveClient(Client: TXLanPublicServerClient); // @addr $5B3494
    procedure LeaveSession(Client: TXLanPublicServerClient); // @addr $5B34BC
    procedure RemoveSession(Session: TXLanPublicServerSession); // @addr $5B3508
    function ClientIndexByClientID(ID: Integer): Integer; // @addr $5B354C
    function ClientIndexByClientNick(const Nick: AnsiString): Integer; // @addr $5B357C
    function SessionIndexByClientID(ID: Integer): Integer; // @addr $5B35B8
    function GetClientByID(ID: Integer): TXLanPublicServerClient; // @addr $5B35D8
    function GetClientByIndex(Index: Integer): TXLanPublicServerClient; // @addr $5B35F4
    function GetClientsCount: Integer; // @addr $5B362C
    function GetSessionByIndex(Index: Integer): TXLanPublicServerSession; // @addr $5B3634
    function GetSessionByID(ID: Integer): TXLanPublicServerSession; // @addr $5B366C
    function GetSessionsCount: Integer; // @addr $5B36B4
  end;

  TXLanPublicServerClient = class(TObject) // @size $40
  public
    Session: TXLanPublicServerSession; // @offset $04
    Nick: AnsiString; // @offset $08
    Country: AnsiString; // @offset $0C
    ID: Integer; // @offset $10
    Score: Integer; // @offset $14
    States: TServerClientStates; // @offset $18
    GamesPlayed: Integer; // @offset $1C
    GamesWin: Integer; // @offset $20
    LastGame: TDateTime; // @offset $28
    Info: AnsiString; // @offset $30
    PingTime: TDateTime; // @offset $38
    constructor Create; virtual; // @addr $5B36BC @slot $00
    destructor Destroy; override; // @addr $5B36DC
    procedure WriteToParser(Node: TOSWParserStruct); // @addr $5B3704
  end;

  TXLanPublicServerSession = class(TObject) // @size $24
  public
    GameName: AnsiString; // @offset $04
    MapName: AnsiString; // @offset $08
    FClients: TPersistentObjectList; // @offset $0C
    MaxPlayers: Integer; // @offset $10
    BattleField: Byte; // @offset $14
    FogOfWar: Boolean; // @offset $15
    Money: Integer; // @offset $18
    Locked: Boolean; // @offset $1C
    Closed: Boolean; // @offset $1D
    SessionID: Integer; // @offset $20
    constructor Create; virtual; // @addr $5B38AC @slot $00
    destructor Destroy; override; // @addr $5B3918
    function GetClientByIndex(Index: Integer): TXLanPublicServerClient; // @addr $5B3948
    function GetClientsCount: Integer; // @addr $5B395C
    procedure RemoveClient(Client: TXLanPublicServerClient); // @addr $5B3964
    function GetMaster: TXLanPublicServerClient; // @addr $5B3980
    procedure AddClient(Client: TXLanPublicServerClient); // @addr $5B3994
    procedure WriteToParser(Node: TOSWParserStruct); // @addr $5B39C4
  end;

implementation

uses SysUtils, debug;

{ @routine $5B3384 TXLanPublicServer_Create }
constructor TXLanPublicServer.Create;
begin
  FClients := TPersistentObjectList.Create;
  FSessions := TPersistentObjectList.Create;
end;
{ @end $5B3384 }

{ @routine $5B33D0 TXLanPublicServer_Destroy }
destructor TXLanPublicServer.Destroy;
begin
  FClients.CleanFree;
  FSessions.CleanFree;
  inherited Destroy;
end;
{ @end $5B33D0 }

{ @routine $5B3408 TXLanPublicServer_GetOrCreateClient }
function TXLanPublicServer.GetOrCreateClient(ID: Integer): TXLanPublicServerClient;
begin
  Result := GetClientByID(ID);
  if Result = nil then
  begin
    Result := CreateClient;
    Result.ID := ID;
  end;
end;
{ @end $5B3408 }

{ @routine $5B3428 TXLanPublicServer_CreateClient }
function TXLanPublicServer.CreateClient: TXLanPublicServerClient;
begin
  Result := TXLanPublicServerClient.Create;
  FClients.Add(Result);
end;
{ @end $5B3428 }

{ @routine $5B344C TXLanPublicServer_CreateSession }
function TXLanPublicServer.CreateSession(Client: TXLanPublicServerClient): TXLanPublicServerSession;
begin
  if Client = nil then
  begin
    Result := nil;
    Exit;
  end;
  if Client.Session <> nil then LeaveSession(Client);
  Result := TXLanPublicServerSession.Create;
  FSessions.Add(Result);
  Result.AddClient(Client);
end;
{ @end $5B344C }

{ @routine $5B3494 TXLanPublicServer_RemoveClient }
procedure TXLanPublicServer.RemoveClient(Client: TXLanPublicServerClient);
begin
  if Client <> nil then
  begin
    if Client.Session <> nil then LeaveSession(Client);
    FClients.RemoveAndFree(Client);
  end;
end;
{ @end $5B3494 }

{ @routine $5B34BC TXLanPublicServer_LeaveSession }
procedure TXLanPublicServer.LeaveSession(Client: TXLanPublicServerClient);
var
  Session: TXLanPublicServerSession;
begin
  if (Client = nil) or (Client.Session = nil) then Exit;
  Session := Client.Session;
  if Client = Session.GetMaster then
    RemoveSession(Session)
  else
  begin
    Client.Session.RemoveClient(Client);
    if Session.GetClientsCount = 0 then RemoveSession(Session);
  end;
end;
{ @end $5B34BC }

{ @routine $5B3508 TXLanPublicServer_RemoveSession }
procedure TXLanPublicServer.RemoveSession(Session: TXLanPublicServerSession);
var
  I: Integer;
begin
  if Session <> nil then
  begin
    for I := Session.FClients.Count - 1 downto 0 do
      TXLanPublicServerClient(Session.FClients.Get(I)).Session := nil;
    Session.FClients.Clear;
    FSessions.RemoveAndFree(Session);
  end;
end;
{ @end $5B3508 }

{ @routine $5B354C TXLanPublicServer_ClientIndexByClientID }
function TXLanPublicServer.ClientIndexByClientID(ID: Integer): Integer;
begin
  for Result := FClients.Count - 1 downto 0 do
    if GetClientByIndex(Result).ID = ID then Exit;
  Result := -1;
end;
{ @end $5B354C }

{ @routine $5B357C TXLanPublicServer_ClientIndexByClientNick }
function TXLanPublicServer.ClientIndexByClientNick(const Nick: AnsiString): Integer;
begin
  for Result := FClients.Count - 1 downto 0 do
    if SameText(GetClientByIndex(Result).Nick, Nick) then Exit;
  Result := -1;
end;
{ @end $5B357C }

{ @routine $5B35B8 TXLanPublicServer_SessionIndexByClientID }
function TXLanPublicServer.SessionIndexByClientID(ID: Integer): Integer;
var
  Client: TXLanPublicServerClient;
begin
  Client := GetClientByID(ID);
  if Client = nil then Result := -1
  else Result := FSessions.IndexOf(Client.Session);
end;
{ @end $5B35B8 }

{ @routine $5B35D8 TXLanPublicServer_GetClientByID }
function TXLanPublicServer.GetClientByID(ID: Integer): TXLanPublicServerClient;
begin
  Result := GetClientByIndex(ClientIndexByClientID(ID));
end;
{ @end $5B35D8 }

{ @routine $5B35F4 TXLanPublicServer_GetClientByIndex }
function TXLanPublicServer.GetClientByIndex(Index: Integer): TXLanPublicServerClient;
begin
  if Cardinal(Index) < FClients.Count then
    Result := TXLanPublicServerClient(FClients.Get(Index))
  else Result := nil;
end;
{ @end $5B35F4 }

{ @routine $5B362C TXLanPublicServer_GetClientsCount }
function TXLanPublicServer.GetClientsCount: Integer;
begin
  Result := FClients.Count;
end;
{ @end $5B362C }

{ @routine $5B3634 TXLanPublicServer_GetSessionByIndex }
function TXLanPublicServer.GetSessionByIndex(Index: Integer): TXLanPublicServerSession;
begin
  if Cardinal(Index) < FSessions.Count then
    Result := TXLanPublicServerSession(FSessions.Get(Index))
  else Result := nil;
end;
{ @end $5B3634 }

{ @routine $5B366C TXLanPublicServer_GetSessionByID }
function TXLanPublicServer.GetSessionByID(ID: Integer): TXLanPublicServerSession;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to FSessions.Count - 1 do
    if TXLanPublicServerSession(FSessions.Get(I)).SessionID = ID then
    begin
      Result := TXLanPublicServerSession(FSessions.Get(I));
      Exit;
    end;
end;
{ @end $5B366C }

{ @routine $5B36B4 TXLanPublicServer_GetSessionsCount }
function TXLanPublicServer.GetSessionsCount: Integer;
begin
  Result := FSessions.Count;
end;
{ @end $5B36B4 }

{ @routine $5B36BC TXLanPublicServerClient_Create }
constructor TXLanPublicServerClient.Create;
begin
end;
{ @end $5B36BC }

{ @routine $5B36DC TXLanPublicServerClient_Destroy }
destructor TXLanPublicServerClient.Destroy;
begin
  inherited Destroy;
end;
{ @end $5B36DC }

{ @routine $5B3704 TXLanPublicServerClient_WriteToParser }
procedure TXLanPublicServerClient.WriteToParser(Node: TOSWParserStruct);
begin
  Node.WriteAsString('Nick', Nick);
  Node.WriteAsString('Country', Country);
  Node.WriteAsInteger('ID', ID);
  Node.WriteAsInteger('Score', Score);
  Node.WriteAsEnumerate('States', cTServerClientState, States, SizeOf(States));
  Node.WriteAsInteger('GamesPlayed', GamesPlayed);
  Node.WriteAsInteger('GamesWin', GamesWin);
  Node.WriteAsString('LastGame', TimeToStr(LastGame));
  Node.WriteAsString('Info', Info);
  Node.WriteAsInteger('Pingtime', Round(PingTime * 86400000));
end;
{ @end $5B3704 }

{ @routine $5B38AC TXLanPublicServerSession_Create }
constructor TXLanPublicServerSession.Create;
begin
  FClients := TPersistentObjectList.Create;
  GameName := '<noname>';
  MapName := '<noname>';
end;
{ @end $5B38AC }

{ @routine $5B3918 TXLanPublicServerSession_Destroy }
destructor TXLanPublicServerSession.Destroy;
begin
  FClients.Free;
  inherited Destroy;
end;
{ @end $5B3918 }

{ @routine $5B3948 TXLanPublicServerSession_GetClientByIndex }
function TXLanPublicServerSession.GetClientByIndex(Index: Integer): TXLanPublicServerClient;
begin
  Result := TXLanPublicServerClient(FClients.Get(Index));
end;
{ @end $5B3948 }

{ @routine $5B395C TXLanPublicServerSession_GetClientsCount }
function TXLanPublicServerSession.GetClientsCount: Integer;
begin
  Result := FClients.Count;
end;
{ @end $5B395C }

{ @routine $5B3964 TXLanPublicServerSession_RemoveClient }
procedure TXLanPublicServerSession.RemoveClient(Client: TXLanPublicServerClient);
begin
  if Client.Session = Self then
  begin
    FClients.Remove(Client);
    Client.Session := nil;
  end;
end;
{ @end $5B3964 }

{ @routine $5B3980 TXLanPublicServerSession_GetMaster }
function TXLanPublicServerSession.GetMaster: TXLanPublicServerClient;
begin
  if FClients.Count > 0 then Result := GetClientByIndex(0) else Result := nil;
end;
{ @end $5B3980 }

{ @routine $5B3994 TXLanPublicServerSession_AddClient }
procedure TXLanPublicServerSession.AddClient(Client: TXLanPublicServerClient);
begin
  if (Client = nil) or (Client.Session = Self) then Exit;
  if Client.Session <> nil then Client.Session.RemoveClient(Client);
  FClients.Add(Client);
  Client.Session := Self;
end;
{ @end $5B3994 }

{ @routine $5B39C4 TXLanPublicServerSession_WriteToParser }
procedure TXLanPublicServerSession.WriteToParser(Node: TOSWParserStruct);
var
  Clients: TOSWParserStruct;
  I: Integer;
begin
  if GetMaster = nil then
  begin
    {$IFNDEF UTILITY}debug.Assert(False, 'Master=nil'){$ENDIF};
    Exit;
  end;
  Node.WriteAsString('GameName', GameName);
  Node.WriteAsString('MapName', MapName);
  Node.WriteAsInteger('MaxPlayers', MaxPlayers);
  Node.WriteAsInteger('Money', Money);
  Node.WriteAsInteger('Master', GetMaster.ID);
  Node.WriteAsInteger('Clients', GetClientsCount);
  Node.WriteAsBoolean('Locked', Locked);
  Node.WriteAsBoolean('Closed', Closed);
  Node.WriteAsInteger('BattleField', BattleField);
  Node.WriteAsBoolean('FogOfWar', FogOfWar);
  Clients := Node.AddChild('ClientsList');
  for I := 0 to FClients.Count - 1 do
    Clients.AddChild('*').SetAsInteger(TXLanPublicServerClient(FClients.Get(I)).ID);
  if SessionID <> 0 then Node.WriteAsInteger('SessionID', SessionID);
end;
{ @end $5B39C4 }

// @unit-initialization $5B3C14
// @unit-finalization $5B3BE4
initialization
finalization
end.
