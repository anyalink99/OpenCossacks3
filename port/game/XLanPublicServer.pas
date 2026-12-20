unit XLanPublicServer;
{$I oc3.inc}

{ Public (online) server mirror (native unit XLanPublicServer, VA $5B3384..$5B3C1B): the clients and game
  sessions the public server reports to TXLan. InstanceSizes: server $0C, client $40, session $24. }

interface

uses
  SysUtils, OSWPersistentClasses, OSWSerializer;

type
  TServerClientState = (scsOnline, scsSession, scsMaster, scsPlayed);
  TServerClientStates = set of TServerClientState;

  TServerClientStatesSlot = record
    Value: TServerClientStates;
    AlignBytes: array[0..2] of Byte;
  end;

  TXLanPublicServerSession = class;

  TXLanPublicServerClient = class(TObject)
  public
    FSession: TXLanPublicServerSession;          { 04 }
    FNick: AnsiString;                           { 08 }
    FCountry: AnsiString;                        { 0C }
    FID: Integer;                                { 10 }
    FScore: Integer;                             { 14 }
    FStates: TServerClientStatesSlot;            { 18 }
    FGamesPlayed: Integer;                       { 1C }
    FGamesWin: Integer;                          { 20 }
    FLastGame: TDateTime;                        { 28 }
    FInfo: AnsiString;                           { 30 }
    FPingTime: TDateTime;                        { 38 }
    constructor Create;                                                  { 0x5B36BC }
    destructor Destroy; override;                                        { 0x5B36DC }
    procedure Sub_005B3704(A: TOSWParserStruct);                         { write to parser }
  end;

  TXLanPublicServerSession = class(TObject)
  public
    FGameName: AnsiString;                       { 04 }
    FMapName: AnsiString;                        { 08 }
    FClients: TPersistentObjectList;             { 0C }
    FMaxPlayers: Integer;                        { 10 }
    FBattleField: Byte;                          { 14 }
    FFogOfWar: Boolean;                          { 15 }
    FMoney: Integer;                             { 18 }
    FLocked: Boolean;                            { 1C }
    FClosed: Boolean;                            { 1D }
    FSessionID: Integer;                         { 20 }
    constructor Create;                                                  { 0x5B38AC }
    destructor Destroy; override;                                        { 0x5B3918 }
    function Sub_005B3948(I: Integer): TXLanPublicServerClient;
    function Sub_005B395C: Integer;                                      { client count }
    procedure Sub_005B3964(A: TXLanPublicServerClient);                  { remove client }
    function Sub_005B3980: TXLanPublicServerClient;                      { master }
    procedure Sub_005B3994(A: TXLanPublicServerClient);                  { add client }
    procedure Sub_005B39C4(A: TOSWParserStruct);                         { write to parser }
  end;

  TXLanPublicServer = class(TObject)
  public
    FClients: TPersistentObjectList;             { 04 }
    FSessions: TPersistentObjectList;            { 08 }
    constructor Create;                                                  { 0x5B3384 }
    destructor Destroy; override;                                        { 0x5B33D0 }
    function Sub_005B3408(AID: Integer): TXLanPublicServerClient;        { find or add }
    function Sub_005B3428: TXLanPublicServerClient;                      { add }
    function Sub_005B344C(P: TXLanPublicServerClient): TXLanPublicServerSession;  { new session mastered by P }
    procedure Sub_005B3494(A: TXLanPublicServerClient);                  { remove client }
    procedure Sub_005B34BC(A: TXLanPublicServerClient);                  { leave session }
    procedure Sub_005B3508(P: TXLanPublicServerSession);                 { remove session }
    function Sub_005B354C(AID: Integer): Integer;                        { client index by id }
    function Sub_005B357C(const S: AnsiString): Integer;                 { client index by nick }
    function Sub_005B35B8(AID: Integer): Integer;                        { session index of a client }
    function Sub_005B35D8(AID: Integer): TXLanPublicServerClient;        { client by id }
    function Sub_005B35F4(Index: Cardinal): TXLanPublicServerClient;
    function Sub_005B362C: Integer;                                      { client count }
    function Sub_005B3634(I: Cardinal): TXLanPublicServerSession;
    function Sub_005B366C(ASessionID: Integer): TXLanPublicServerSession;
    function Sub_005B36B4: Integer;                                      { session count }
  end;

implementation

uses debug;

const
  { native table at 0x8F719C (GameUnit205): names of TServerClientState }
  cServerClientStateNames: array[0..3] of AnsiString = ('scsOnline', 'scsSession', 'scsMaster', 'scsPlayed');

{ TXLanPublicServerClient }

constructor TXLanPublicServerClient.Create;
begin
  inherited Create;
end;

destructor TXLanPublicServerClient.Destroy;
begin
  inherited Destroy;
end;

procedure TXLanPublicServerClient.Sub_005B3704(A: TOSWParserStruct);
begin
  A.Sub_008971C4('Nick', FNick);
  A.Sub_008971C4('Country', FCountry);
  A.Sub_008970B0('ID', FID);
  A.Sub_008970B0('Score', FScore);
  A.Sub_00898178('States', cServerClientStateNames, FStates, 1);
  A.Sub_008970B0('GamesPlayed', FGamesPlayed);
  A.Sub_008970B0('GamesWin', FGamesWin);
  A.Sub_008971C4('LastGame', AnsiString(DateToStr(FLastGame)));
  A.Sub_008971C4('Info', FInfo);
  A.Sub_008970B0('Pingtime', Integer(Round(FPingTime * 86400000.0)));
end;

{ TXLanPublicServerSession }

constructor TXLanPublicServerSession.Create;
begin
  inherited Create;
  FClients := TPersistentObjectList.Create;
  FGameName := '<noname>';
  FMapName := '<noname>';
end;

destructor TXLanPublicServerSession.Destroy;
begin
  FClients.Free;
  inherited Destroy;
end;

function TXLanPublicServerSession.Sub_005B3948(I: Integer): TXLanPublicServerClient;
begin
  Result := TXLanPublicServerClient(FClients.Sub_0089DF30(I));
end;

function TXLanPublicServerSession.Sub_005B395C: Integer;
begin
  Result := FClients.Count;
end;

procedure TXLanPublicServerSession.Sub_005B3964(A: TXLanPublicServerClient);
begin
  if Self <> A.FSession then Exit;
  FClients.Sub_0089E038(A);
  A.FSession := nil;
end;

function TXLanPublicServerSession.Sub_005B3980: TXLanPublicServerClient;
begin
  if FClients.Count > 0 then
  begin
    Result := Sub_005B3948(0);
    Exit;
  end;
  Result := nil;
end;

procedure TXLanPublicServerSession.Sub_005B3994(A: TXLanPublicServerClient);
begin
  if A = nil then Exit;
  if Self = A.FSession then Exit;
  if A.FSession <> nil then A.FSession.Sub_005B3964(A);
  FClients.Sub_0089DD90(A);
  A.FSession := Self;
end;

procedure TXLanPublicServerSession.Sub_005B39C4(A: TOSWParserStruct);
var
  S: TOSWParserStruct;
  I: Integer;
begin
  if Sub_005B3980 = nil then
    debug.Sub_008CE250(False, 'Master=nil')
  else
  begin
    A.Sub_008971C4('GameName', FGameName);
    A.Sub_008971C4('MapName', FMapName);
    A.Sub_008970B0('MaxPlayers', FMaxPlayers);
    A.Sub_008970B0('Money', FMoney);
    A.Sub_008970B0('Master', Sub_005B3980.FID);
    A.Sub_008970B0('Clients', Sub_005B395C);
    A.Sub_00896E90('Locked', FLocked);
    A.Sub_00896E90('Closed', FClosed);
    A.Sub_008970B0('BattleField', FBattleField);
    A.Sub_00896E90('FogOfWar', FFogOfWar);
    S := A.Sub_00895430('ClientsList');
    for I := 0 to FClients.Count - 1 do
      S.Sub_00895430('*').Sub_008957BC(TXLanPublicServerClient(FClients.Sub_0089DF30(I)).FID);
    if FSessionID = 0 then Exit;
    A.Sub_008970B0('SessionID', FSessionID);
  end;
end;

{ TXLanPublicServer }

constructor TXLanPublicServer.Create;
begin
  inherited Create;
  FClients := TPersistentObjectList.Create;
  FSessions := TPersistentObjectList.Create;
end;

destructor TXLanPublicServer.Destroy;
begin
  FClients.Sub_0089E1B4;
  FSessions.Sub_0089E1B4;
  inherited Destroy;
end;

function TXLanPublicServer.Sub_005B3408(AID: Integer): TXLanPublicServerClient;
begin
  Result := Sub_005B35D8(AID);
  if Result = nil then
  begin
    Result := Sub_005B3428;
    Result.FID := AID;
  end;
end;

function TXLanPublicServer.Sub_005B3428: TXLanPublicServerClient;
begin
  Result := TXLanPublicServerClient.Create;
  FClients.Sub_0089DD90(Result);
end;

function TXLanPublicServer.Sub_005B344C(P: TXLanPublicServerClient): TXLanPublicServerSession;
begin
  if P = nil then
    Result := nil
  else
  begin
    if P.FSession <> nil then Sub_005B34BC(P);
    Result := TXLanPublicServerSession.Create;
    FSessions.Sub_0089DD90(Result);
    Result.Sub_005B3994(P);
  end;
end;

procedure TXLanPublicServer.Sub_005B3494(A: TXLanPublicServerClient);
begin
  if A = nil then Exit;
  if A.FSession <> nil then Sub_005B34BC(A);
  FClients.Sub_0089E150(A);
end;

procedure TXLanPublicServer.Sub_005B34BC(A: TXLanPublicServerClient);
var
  L: TXLanPublicServerSession;
begin
  if A = nil then Exit;
  if A.FSession = nil then Exit;
  L := A.FSession;
  if L.Sub_005B3980 = A then
    Sub_005B3508(L)
  else
  begin
    A.FSession.Sub_005B3964(A);
    if L.Sub_005B395C <> 0 then Exit;
    Sub_005B3508(L);
  end;
end;

procedure TXLanPublicServer.Sub_005B3508(P: TXLanPublicServerSession);
var
  I: Integer;
begin
  if P <> nil then
  begin
    for I := P.FClients.Count - 1 downto 0 do
      TXLanPublicServerClient(P.FClients.Sub_0089DF30(I)).FSession := nil;
    P.FClients.Clear;
    FSessions.Sub_0089E150(P);
  end;
end;

function TXLanPublicServer.Sub_005B354C(AID: Integer): Integer;
var
  I: Integer;
begin
  for I := FClients.Count - 1 downto 0 do
    if Sub_005B35F4(I).FID = AID then
    begin
      Result := I;
      Exit;
    end;
  Result := -1;
end;

function TXLanPublicServer.Sub_005B357C(const S: AnsiString): Integer;
var
  I: Integer;
begin
  for I := FClients.Count - 1 downto 0 do
    if SameText(Sub_005B35F4(I).FNick, S) then
    begin
      Result := I;
      Exit;
    end;
  Result := -1;
end;

function TXLanPublicServer.Sub_005B35B8(AID: Integer): Integer;
var
  P: TXLanPublicServerClient;
begin
  P := Sub_005B35D8(AID);
  if P = nil then
  begin
    Result := -1;
    Exit;
  end;
  Result := FSessions.Sub_0089DF38(P.FSession);
end;

function TXLanPublicServer.Sub_005B35D8(AID: Integer): TXLanPublicServerClient;
begin
  Result := Sub_005B35F4(Cardinal(Sub_005B354C(AID)));
end;

function TXLanPublicServer.Sub_005B35F4(Index: Cardinal): TXLanPublicServerClient;
begin
  if Index < Cardinal(FClients.Count) then
    Result := TXLanPublicServerClient(FClients.Sub_0089DF30(Integer(Index)))
  else
    Result := nil;
end;

function TXLanPublicServer.Sub_005B362C: Integer;
begin
  Result := FClients.Count;
end;

function TXLanPublicServer.Sub_005B3634(I: Cardinal): TXLanPublicServerSession;
begin
  if I < Cardinal(FSessions.Count) then
    Result := TXLanPublicServerSession(FSessions.Sub_0089DF30(Integer(I)))
  else
    Result := nil;
end;

function TXLanPublicServer.Sub_005B366C(ASessionID: Integer): TXLanPublicServerSession;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to FSessions.Count - 1 do
    if TXLanPublicServerSession(FSessions.Sub_0089DF30(I)).FSessionID = ASessionID then
    begin
      Result := TXLanPublicServerSession(FSessions.Sub_0089DF30(I));
      Break;
    end;
end;

function TXLanPublicServer.Sub_005B36B4: Integer;
begin
  Result := FSessions.Count;
end;

end.
