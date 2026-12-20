unit XLanPublicServer;
{$I oc3.inc}

{ Classes of the native unit XLanPublicServer declared by the class witness routes.
  TXLanPublicServer: the PACKAGEINFO unit XLanPublicServer of its name (segment _Unit206, no other unit evidence).
  TXLanPublicServerClient: segment mate in _Unit206 (PACKAGEINFO segment unit). Own fields are evidenced by
  installed game code and InitTable (declarations.json); the methods stay native. }

interface

uses OSWPersistentClasses;

type
  TServerClientState = (scsOnline, scsSession, scsMaster, scsPlayed);
  TServerClientStates = set of TServerClientState;

  { 4-byte aligned slot holding the 1-byte TServerClientStates set and its 3 alignment padding bytes before
    FGamesPlayed at +$1C; WriteToParser 0x5B3704 passes @Self.FStates via lea eax, [ebx + $18]. }
  TServerClientStatesSlot = record
    Value: TServerClientStates;
    AlignBytes: array[0..2] of Byte;
  end;

  TXLanPublicServer = class(TObject)
  private
    FClients: TPersistentObjectList;             { 04 }
    FSessions: TPersistentObjectList;            { 08 }
  end;

  TXLanPublicServerClient = class(TObject)
  private
    FSession: TObject;                           { 04 }
    FNick: String;                               { 08 }
    FCountry: String;                            { 0C }
    FID: Integer;                                { 10 }
    FScore: Integer;                             { 14 }
    FStates: TServerClientStatesSlot;            { 18 }
    FGamesPlayed: Integer;                       { 1C }
    FGamesWin: Integer;                          { 20 }
    FLastGame: TDateTime;                        { 28 }
    FInfo: String;                               { 30 }
    FPingTime: TDateTime;                        { 38 }
  end;

implementation

end.
