unit XColorTable;

interface

type
  TXColorTableInterface = class(TObject)
  public
    Months: array[0..11] of TObject;
    Clock: TObject;
    FStaticTables: TObject;
    FLightPatterns: TObject;
    StaticIndex: Integer;
    FFileName: AnsiString;
  end;

implementation

end.
