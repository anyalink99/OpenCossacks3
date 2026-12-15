unit XCollisionMask;

interface

type
  TAffineVector = array[0..2] of Single;

  TPathData = class(TObject)
  public
    FCollision: TObject;                         { $04 TXCollisionInterface }
    FStart: TAffineVector;                       { $08 }
    FFinish: TAffineVector;                      { $14 }
    FOnThreadState: AnsiString;                  { $20 }
    FUseClear: Boolean;                          { $24 }
    FCurrentIndex: Integer;                      { $28 }
    FSkipCount: Integer;                         { $2C }
    FMaxWaveDepth: Integer;                      { $30 }
  end;

implementation

end.
