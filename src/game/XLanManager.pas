unit XLanManager;

interface

uses XLan, SyncObjs, XRecordPackage;

type
  TXLanClientMode = (lcmSpectator, lcmPlayer); // @size $01
  TXLanClientState = (lcsNone, lcsStartWait, lcsReadyWait, lcsPlaying); // @size $01
  TXLanGameState = (lgsNone, lgsStartWait, lgsReadyWait, lgsPlaying); // @size $01
  TXLanClientInfo = class(TXLanClientInfoBase) // @size $20
  public
    ClientMode: TXLanClientMode; // @offset $1C
    GameState: TXLanClientState; // @offset $1D
    procedure Reset; override; // @addr $736A14 @slot $08
    procedure ReadFromPackage(Packet: TXPackage); override; // @addr $736A28 @slot $00
    procedure WriteToPackage(Packet: TXPackageWriter); override; // @addr $736A58 @slot $04
  end;

  TXLanManager = class(TXLan) // @size $F0
  public
    FGameState: TXLanGameState; // @offset $E8
    FGameLock: TCriticalSection; // @offset $EC
    procedure DoLanClientConnect(Info: TXLanClientInfoBase); override; // @addr $736B0C @slot $00
    destructor Destroy; override; // @addr $736AD8
    procedure DoLanClientDisconnect(Info: TXLanClientInfoBase); override; // @addr $736B14 @slot $04
    procedure DoLanError(Info: TXLanClientInfoBase); override; // @addr $736BAC @slot $08
    procedure DoLanTerminated(Tag: Integer); override; // @addr $736BB4 @slot $0C
    constructor Create(Project: TObject); override; // @addr $736A88 @slot $38
    procedure DoLanClientRead(Info: TXLanClientInfoBase; Packet: TXPackage); override; // @addr $736BEC @slot $14
    procedure DoLanOnReady; virtual; // @addr $7370E4 @slot $40
    procedure DoLanOnGenerate; virtual; // @addr $7370E8 @slot $44
    procedure DoLanOnLoaded(Info: TXLanClientInfoBase); virtual; // @addr $7370EC @slot $48
    procedure DoLanFramePackage(Packet: TXPackageWriter); virtual; // @addr $736BE4 @slot $4C
    procedure SendFramePackage(Packet: TXPackageWriter); // @addr $737100
    procedure SendFramePackageThreaded(Packet: TXPackageWriter); // @addr $737134
    procedure DoStartGame; // @addr $736EE4
    procedure DoReadyGame; // @addr $736F54
    procedure DoReadyGameDone; // @addr $736FC4
    procedure DoReadyGameForce; // @addr $737034
    procedure DoCreateLan; override; // @addr $7370B0 @slot $24
    function CreateClientInfo: TXLanClientInfoBase; override; // @addr $7370F0 @slot $2C
    function GetClientByMapPlName(const Name: AnsiString): TXLanClientInfo; // @unbound
    function GetLanMyClientInfo: TXLanClientInfo; // @addr $736B08
  end;

implementation

uses debug, SysUtils;

{ @routine $736A14 TXLanClientInfo_Reset }
procedure TXLanClientInfo.Reset;
begin
  inherited Reset;
  GameState := lcsNone;
  ClientMode := lcmSpectator;
end;
{ @end $736A14 }

{ @routine $736A28 TXLanClientInfo_ReadFromPackage }
procedure TXLanClientInfo.ReadFromPackage(Packet: TXPackage);
begin
  inherited ReadFromPackage(Packet);
  Packet.ReadBuffer(ClientMode, SizeOf(ClientMode));
  Packet.ReadBuffer(GameState, SizeOf(GameState));
end;
{ @end $736A28 }

{ @routine $736A58 TXLanClientInfo_WriteToPackage }
procedure TXLanClientInfo.WriteToPackage(Packet: TXPackageWriter);
begin
  inherited WriteToPackage(Packet);
  Packet.WriteBuffer(ClientMode, SizeOf(ClientMode));
  Packet.WriteBuffer(GameState, SizeOf(GameState));
end;
{ @end $736A58 }

{ @routine $736A88 TXLanManager_Create }
constructor TXLanManager.Create(Project: TObject);
begin
  FGameLock := TCriticalSection.Create;
  inherited Create(Project);
end;
{ @end $736A88 }

{ @routine $736AD8 TXLanManager_Destroy }
destructor TXLanManager.Destroy;
begin
  inherited Destroy;
  FGameLock.Free;
end;
{ @end $736AD8 }

{ @routine $736B08 TXLanManager_GetLanMyClientInfo }
function TXLanManager.GetLanMyClientInfo: TXLanClientInfo;
begin
  Result := TXLanClientInfo(FMyClientInfo);
end;
{ @end $736B08 }

{ @routine $736B0C TXLanManager_DoLanClientConnect }
procedure TXLanManager.DoLanClientConnect(Info: TXLanClientInfoBase);
begin
  inherited DoLanClientConnect(Info);
end;
{ @end $736B0C }

{ @routine $736B14 TXLanManager_DoLanClientDisconnect }
procedure TXLanManager.DoLanClientDisconnect(Info: TXLanClientInfoBase);
begin
  if Info <> GetLanMyClientInfo then
    debug.Info('DoLanClientDisconnect need restore player to cmPC');
  inherited DoLanClientDisconnect(Info);
end;
{ @end $736B14 }

{ @routine $736BAC TXLanManager_DoLanError }
procedure TXLanManager.DoLanError(Info: TXLanClientInfoBase);
begin
  inherited DoLanError(Info);
end;
{ @end $736BAC }

{ @routine $736BB4 TXLanManager_DoLanTerminated }
procedure TXLanManager.DoLanTerminated(Tag: Integer);
begin
  GetLanMyClientInfo.Reset;
  FServerInfo.Reset;
  FGameState := lgsNone;
  inherited DoLanTerminated(Tag);
end;
{ @end $736BB4 }

{ @routine $736BE4 TXLanManager_DoLanFramePackage }
procedure TXLanManager.DoLanFramePackage(Packet: TXPackageWriter);
begin
  FreePackage(Packet);
end;
{ @end $736BE4 }

{ @routine $736BEC TXLanManager_DoLanClientRead }
procedure TXLanManager.DoLanClientRead(Info: TXLanClientInfoBase; Packet: TXPackage);
var
  I: Integer;
  AllReady: Boolean;
  Writer: TXPackageWriter;
begin
  Writer := nil;
  if Packet.GetCommand = 1200 then
  begin
    if (Info.ID <> GetLanMyClientInfo.ID) and (Packet.GetSize > 0) then
    begin
      FGameLock.Acquire;
      try
        Writer := CreatePackage;
        Writer.Assign(Packet);
        DoLanFramePackage(Writer);
      finally
        FGameLock.Release;
      end;
    end;
  end
  else if Packet.GetCommand = 1110 then
  begin
    if (FGameState = lgsStartWait) and (TXLanClientInfo(Info).GameState in [lcsNone, lcsStartWait]) then
    begin
      TXLanClientInfo(Info).GameState := lcsStartWait;
      if (FMode in [lmOpenServer, lmCloseServer]) then
      begin
        AllReady := True;
        for I := 0 to GetClientsCount - 1 do
          if TXLanClientInfo(GetClientInfo(I)).GameState <> lcsStartWait then
          begin
            AllReady := False;
            Break;
          end;
        if AllReady then
          try
            Writer := CreatePackage;
            Writer.MakePackage(1111);
            SendPackage(Writer, nil, True);
          finally
            FreePackage(Writer);
          end;
      end;
    end;
  end
  else if Packet.GetCommand = 1111 then
  begin
    if FGameState = lgsStartWait then
    begin
      FGameState := lgsReadyWait;
      DoLanOnGenerate;
    end;
  end
  else if Packet.GetCommand = 1120 then
  begin
    if (FGameState = lgsReadyWait) and (TXLanClientInfo(Info).GameState in [lcsStartWait, lcsReadyWait]) then
    begin
      TXLanClientInfo(Info).GameState := lcsReadyWait;
      if (FMode in [lmOpenServer, lmCloseServer]) then
      begin
        AllReady := True;
        for I := 0 to GetClientsCount - 1 do
          if TXLanClientInfo(GetClientInfo(I)).GameState <> lcsReadyWait then
          begin
            AllReady := False;
            Break;
          end;
        if AllReady then
          try
            Writer := CreatePackage;
            Writer.MakePackage(1121);
            SendPackage(Writer, nil, True);
          finally
            FreePackage(Writer);
          end
        else if Info.ID <> GetLanMyClientInfo.ID then DoLanOnLoaded(Info);
      end
      else if Info.ID <> GetLanMyClientInfo.ID then DoLanOnLoaded(Info);
    end;
  end
  else if (Packet.GetCommand = 1121) and (FGameState = lgsReadyWait) then
  begin
    FGameState := lgsPlaying;
    DoLanOnReady;
  end;
  inherited DoLanClientRead(Info, Packet);
end;
{ @end $736BEC }

{ @routine $736EE4 TXLanManager_DoStartGame }
procedure TXLanManager.DoStartGame;
var
  Writer: TXPackageWriter;
begin
  if FGameState = lgsStartWait then
  begin
    Writer := CreatePackage;
    try
      GetLanMyClientInfo.GameState := lcsStartWait;
      Writer.MakePackage(1110);
      SendPackage(Writer, nil, True);
    finally
      FreePackage(Writer);
    end;
  end;
end;
{ @end $736EE4 }

{ @routine $736F54 TXLanManager_DoReadyGame }
procedure TXLanManager.DoReadyGame;
var
  Writer: TXPackageWriter;
begin
  if FGameState = lgsReadyWait then
  begin
    Writer := CreatePackage;
    try
      GetLanMyClientInfo.GameState := lcsReadyWait;
      Writer.MakePackage(1120);
      SendPackage(Writer, nil, True);
    finally
      FreePackage(Writer);
    end;
  end;
end;
{ @end $736F54 }

{ @routine $736FC4 TXLanManager_DoReadyGameDone }
procedure TXLanManager.DoReadyGameDone;
var
  Writer: TXPackageWriter;
begin
  if FGameState = lgsReadyWait then
  begin
    Writer := CreatePackage;
    try
      GetLanMyClientInfo.GameState := lcsReadyWait;
      Writer.MakePackage(1121);
      SendPackage(Writer, nil, True);
    finally
      FreePackage(Writer);
    end;
  end;
end;
{ @end $736FC4 }

{ @routine $737034 TXLanManager_DoReadyGameForce }
procedure TXLanManager.DoReadyGameForce;
var
  Writer: TXPackageWriter;
begin
  if (FGameState = lgsStartWait) or (FGameState = lgsReadyWait) then
  begin
    Writer := CreatePackage;
    try
      FGameState := lgsReadyWait;
      GetLanMyClientInfo.GameState := lcsReadyWait;
      Writer.MakePackage(1121);
      SendPackage(Writer, nil, True);
    finally
      FreePackage(Writer);
    end;
  end;
end;
{ @end $737034 }

{ @routine $7370B0 TXLanManager_DoCreateLan }
procedure TXLanManager.DoCreateLan;
begin
  inherited DoCreateLan;
  FGameState := lgsStartWait;
  GetLanMyClientInfo.Reset;
  if FMode in [lmOpenServer, lmCloseServer] then GetLanMyClientInfo.ClientMode := lcmPlayer;
end;
{ @end $7370B0 }

{ @routine $7370E4 TXLanManager_DoLanOnReady }
procedure TXLanManager.DoLanOnReady;
begin
end;
{ @end $7370E4 }

{ @routine $7370E8 TXLanManager_DoLanOnGenerate }
procedure TXLanManager.DoLanOnGenerate;
begin
end;
{ @end $7370E8 }

{ @routine $7370EC TXLanManager_DoLanOnLoaded }
procedure TXLanManager.DoLanOnLoaded(Info: TXLanClientInfoBase);
begin
end;
{ @end $7370EC }

function TXLanManager.GetClientByMapPlName(const Name: AnsiString): TXLanClientInfo;
var
  I: Integer;
begin
  for I := 0 to GetClientsCount - 1 do
  begin
    Result := TXLanClientInfo(GetClientInfo(I));
    if SameText(Result.Name, Name) then Exit;
  end;
  Result := nil;
end;

{ @routine $7370F0 TXLanManager_CreateClientInfo }
function TXLanManager.CreateClientInfo: TXLanClientInfoBase;
begin
  Result := TXLanClientInfo.Create;
end;
{ @end $7370F0 }

{ @routine $737100 TXLanManager_SendFramePackage }
procedure TXLanManager.SendFramePackage(Packet: TXPackageWriter);
begin
  if Packet.GetSize > 0 then
    if FMode = lmClient then SendPackageToServer(Packet)
    else SendPackage(Packet, nil, False);
end;
{ @end $737100 }

{ @routine $737134 TXLanManager_SendFramePackageThreaded }
procedure TXLanManager.SendFramePackageThreaded(Packet: TXPackageWriter);
begin
  if Packet.GetSize > 0 then
    if FMode = lmClient then SendPackageToServerThreaded(Packet)
    else SendPackageThreaded(Packet, nil, False);
end;
{ @end $737134 }

// @unit-initialization $737198
// @unit-finalization $737168
initialization
finalization
end.
