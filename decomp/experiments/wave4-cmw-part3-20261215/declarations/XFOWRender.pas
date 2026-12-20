unit XFOWRender;

interface

uses Classes, dsBase;

type
  TLOSData = class(TObject)
  public
    FCount: Integer;                             { $04 }
    FWidth: Integer;                             { $08 }
    FHeight: Integer;                            { $0C }
    FCells: Pointer;                             { $10 PLOSInfoArray }
    FField0974: Integer;                       { $14 }
    FTimerStart: Int64;                          { $18 }
    FTimerFreq: Int64;                           { $20 }
    FField0420: Double;                 { $28 }
    FField0471: Boolean;                 { $30 }
    FThread: TThread;                            { $34 }
    FField0561: TNotifyEvent;                 { $38 }
    FPlayers: TObject;                           { $40 TPersistentObjectList }
    FObjects: TObject;                           { $44 TPersistentObjectList }
    FField0237: TDSFunction;                   { $48 }
    FField0313: Integer;                         { $4C }
    FCurrentTime: Double;                        { $50 }
    FField0786: Integer;                 { $58 }
    FField0785: Integer;                 { $5C }
    FField0315: Integer;                     { $60 }
  end;

implementation

end.
