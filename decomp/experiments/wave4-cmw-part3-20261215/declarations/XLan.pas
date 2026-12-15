unit XLan;

interface

uses Classes;

type
  TSendDataThread = class(TThread)
  private
    FPendingSends: TObject;                      { $40 TPersistentObjectList }
    FCurrentSend: TObject;                       { $44 TSendData }
    FPriorityQueueScale: Integer;                { $48 }
  end;

implementation

end.
