unit XPatternFreqs;

interface

type
  TXPatternFreq = class(TObject)
  public
    PatternName: AnsiString;
    Member1136: TObject;
    Frequency: Single;
    Member0001: Integer;
  end;

  TXBridgePatternFreq = class(TXPatternFreq)
  public
    Size: Single;
  end;

implementation

end.
