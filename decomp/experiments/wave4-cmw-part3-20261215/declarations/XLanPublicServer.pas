unit XLanPublicServer;

interface

type
  TXLanPublicServerSession = class(TObject)
  public
    GameName: AnsiString;                        { $04 }
    MapName: AnsiString;                         { $08 }
    FClients: TObject;                           { $0C TPersistentObjectList }
    MaxPlayers: Integer;                         { $10 }
    BattleField: Byte;                           { $14 }
    FogOfWar: Boolean;                           { $15 }
    Money: Integer;                              { $18 }
    Locked: Boolean;                             { $1C }
    Closed: Boolean;                             { $1D }
    SessionID: Integer;                          { $20 }
  end;

implementation

end.
