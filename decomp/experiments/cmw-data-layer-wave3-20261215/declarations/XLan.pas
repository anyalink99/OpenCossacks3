unit XLan;

{ Wave 2 (class-metadata-witness-202-20261214, Niotid): declared class layouts; methods stay native. }

interface

uses Classes, OSWPersistentClasses, XLanPublicServer;

type
  TDateTimeSlot = record
    Value: Double;
  end;


  { Wave 2 (class-metadata-witness-202-20261214, Niotid): detached TypeInfo unit. }
  TXLan = class(TObject)
  private
    FServerSocket: TComponent; { 04 }
    FPublicServerSocket: TComponent; { 08 }
    FDiscoveryServer: TComponent; { 0C }
    FDiscoveryClient: TComponent; { 10 }
    FDiscoveredServers: TPersistentObjectList; { 14 }
    FClients: TPersistentObjectList; { 18 }
    FMode: Byte; { 1C }
    FMyClientInfo: TObject; { 20 }
    FServerInfo: TObject; { 24 }
    FDisconnectEvent: TNotifyEvent; { 28 }
    FConnectEvent: TNotifyEvent; { 30 }
    FPacketEvent: TNotifyEvent; { 38 }
    FErrorEvent: TNotifyEvent; { 40 }
    FTerminatedEvent: TNotifyEvent; { 48 }
    FClientInfoChangedEvent: TNotifyEvent; { 50 }
    FServersChangedEvent: TNotifyEvent; { 58 }
    BytesReceived: array[0..1] of Integer; { 60 }
    BytesSent: array[0..1] of Integer; { 68 }
    FProject: TObject; { 70 }
    FSelectParser: TObject; { 74 }
    FParserID: Integer; { 78 }
    FPublicServer: TXLanPublicServer; { 7C }
    FMyInfoID: Integer; { 80 }
    FMyInfoName: String; { 84 }
    FMyEmail: String; { 88 }
    FMyPassword: String; { 8C }
    FMyCountry: String; { 90 }
    FMyCDKey: String; { 94 }
    FPublicServerGetRegIDFrom: Integer; { 98 }
    FPublicServerGetRegIDTo: Integer; { 9C }
    FPublicServerGetRegMessage: String; { A0 }
    FClientBuildVersion: String; { A4 }
    FPublicServerProfScore: Integer; { A8 }
    FPublicServerProfGamesPlayed: Integer; { AC }
    FPublicServerProfGamesWin: Integer; { B0 }
    FPublicServerProfLastGame: TDateTimeSlot; { B8 }
    FMyProfInfo: String; { C0 }
    FUpdateThread: TThread; { C4 }
    FNoDelayOption: Boolean; { C8 }
    FCustErrHandler: Boolean; { C9 }
    FCustErrEvent: Integer; { CC }
    FCustErrCode: Integer; { D0 }
    FPublicServerIsReconnection: Boolean; { D4 }
    FReconnectMasterID: Integer; { D8 }
    FReconnectSessionID: Integer; { DC }
    FPendingServerEvent: Integer; { E0 }
  end;


implementation

end.
