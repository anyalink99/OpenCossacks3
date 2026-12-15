unit XPatternFreqs;

interface

type
  TXPatternFreq = class(TObject)
  public
    PatternName: AnsiString;
    ResolvedPattern: TObject;
    Frequency: Single;
    AccumulatedFrequency: Integer;
  end;

  TXBridgePatternFreq = class(TXPatternFreq)
  public
    Size: Single;
  end;

implementation

end.
