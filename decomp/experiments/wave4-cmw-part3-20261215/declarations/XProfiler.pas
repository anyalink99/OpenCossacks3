unit XProfiler;

interface

uses Classes, Forms;

type
  TProfilerItem = class(TObject)
  public
    Ticks: Int64;                                { $08 }
    Depth: Integer;                              { $10 }
    Name: AnsiString;                            { $14 }
    Count: Cardinal;                             { $18 }
    TotalTicks: Int64;                           { $20 }
    Member1065: Int64;                             { $28 }
    Member1076: Int64;                             { $30 }
    TotalTime: Double;                           { $38 }
    MaxTime: Double;                             { $40 }
    MinTime: Double;                             { $48 }
    AvgTime: Double;                             { $50 }
    Usage: Double;                               { $58 }
  end;

  TProfilerManager = class(TObject)
  public
    Frequency: Int64;                            { $08 }
    Elapsed: Int64;                              { $10 }
    Items: TList;                                { $18 }
    Member1134: TForm;                           { $1C }
  end;

implementation

end.
