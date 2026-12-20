unit XLan;
{$I oc3.inc}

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
    FField0666: TComponent; { 08 }
    FField0233: TComponent; { 0C }
    FField0232: TComponent; { 10 }
    FField0231: TPersistentObjectList; { 14 }
    FClients: TPersistentObjectList; { 18 }
    FMode: Byte; { 1C }
    FField0517: TObject; { 20 }
    FServerInfo: TObject; { 24 }
    FDisconnectEvent: TNotifyEvent; { 28 }
    FConnectEvent: TNotifyEvent; { 30 }
    FField0578: TNotifyEvent; { 38 }
    FErrorEvent: TNotifyEvent; { 40 }
    FField0850: TNotifyEvent; { 48 }
    FField0160: TNotifyEvent; { 50 }
    FField0767: TNotifyEvent; { 58 }
    BytesReceived: array[0..1] of Integer; { 60 }
    BytesSent: array[0..1] of Integer; { 68 }
    FProject: TObject; { 70 }
    FField0765: TObject; { 74 }
    FField0579: Integer; { 78 }
    FPublicServer: TXLanPublicServer; { 7C }
    FField0520: Integer; { 80 }
    FField0521: String; { 84 }
    FField0519: String; { 88 }
    FField0522: String; { 8C }
    FField0518: String; { 90 }
    FField0516: String; { 94 }
    FField0658: Integer; { 98 }
    FField0659: Integer; { 9C }
    FField0660: String; { A0 }
    FField0159: String; { A4 }
    FField0665: Integer; { A8 }
    FField0662: Integer; { AC }
    FField0663: Integer; { B0 }
    FField0664: TDateTimeSlot; { B8 }
    FField0523: String; { C0 }
    FField0977: TThread; { C4 }
    FField0530: Boolean; { C8 }
    FField0202: Boolean; { C9 }
    FField0201: Integer; { CC }
    FField0200: Integer; { D0 }
    FField0661: Boolean; { D4 }
    FField0677: Integer; { D8 }
    FField0678: Integer; { DC }
    FField0596: Integer; { E0 }
  end;


implementation

end.
