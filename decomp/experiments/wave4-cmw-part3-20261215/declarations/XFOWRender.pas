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
    FUpdatePhase: Integer;                       { $14 }
    FTimerStart: Int64;                          { $18 }
    FTimerFreq: Int64;                           { $20 }
    FLastUpdateDuration: Double;                 { $28 }
    FMeasureUpdateTime: Boolean;                 { $30 }
    FThread: TThread;                            { $34 }
    FOnThreadDone: TNotifyEvent;                 { $38 }
    FPlayers: TObject;                           { $40 TPersistentObjectList }
    FObjects: TObject;                           { $44 TPersistentObjectList }
    FDovFunction: TDSFunction;                   { $48 }
    FFOWDefDov: Integer;                         { $4C }
    FCurrentTime: Double;                        { $50 }
    FSourcePlayerIndex: Integer;                 { $58 }
    FSourceObjectIndex: Integer;                 { $5C }
    FFOWFillMaxNum: Integer;                     { $60 }
  end;

implementation

end.
