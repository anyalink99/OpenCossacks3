unit XLan;

{ Classes of the native unit XLan declared by the thirtieth class witness route (class-metadata-witness-30, META18).
  The queued network send of the native unit XLan (IDR segment _Unit208; unit name from the segment's TypeInfo
  records, Q-META12-1): TSendDataThread queues one TSendData per package and socket; descriptive names after the
  installed queue and send routines.
  Only the layout is described: the methods stay native. }

interface

uses ScktComp, XRecordPackage;

type
  { Thirtieth route (class-metadata-witness-30, META18), third batch: The game session record of the LAN server
    (native unit XLan, IDR segment _Unit208; unit name from the segment's TypeInfo records, Q-META12-1): names after
    the parser attributes that its own method writes and after the installed script setters; the password
    descriptive. }
  TXLanServerInfoBase = class(TObject)
  private
    FName: String;                               { 04 }
    FMapFile: String;                            { 08 }
    FMaxPlayers: Integer;                        { 0C }
    FHost: String;                               { 10 }
    FSecured: Boolean;                           { 14 }
    FPassword: String;                           { 18 }
    FID: Integer;                                { 1C }
    FProtocolVer: Integer;                       { 20 }
    FBattleFieldMode: Byte;                      { 24 }
    FFogOfWarMode: Boolean;                      { 25 }
    FMoney: Integer;                             { 28 }
  end;

  { Thirtieth route (class-metadata-witness-30, META18), second batch: The client record of the LAN session (native
    unit XLan, IDR segment _Unit208; unit name from the segment's TypeInfo records, Q-META12-1): field names after
    the installed script functions that read and write them. }
  TXLanClientInfoBase = class(TObject)
  private
    FPlayerName: String;                         { 04 }
    FHostName: String;                           { 08 }
    FSpectator: Boolean;                         { 0C }
    FID: Integer;                                { 10 }
    FTeam: Byte;                                 { 14 }
    FScore: Integer;                             { 18 }
  end;

  TSendData = class(TObject)
  private
    FSenderID: Integer;                          { 04 }
    FReceiverID: Integer;                        { 08 }
    FSocket: TCustomWinSocket;                   { 0C }
    FPackage: TXPackageWriter;                   { 10 }
  end;

implementation

end.
