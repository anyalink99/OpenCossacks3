unit dsCommon;

interface

uses Types;

type
{$A-}
  TDSToken = class(TObject)
  public
    FPos: Integer;                               { $04 }
    FText: AnsiString;                           { $08 }
    FIntValue: Integer;                          { $0C }
    FFloatValue: Single;                         { $10 }
    FKind: Byte;                                 { $14 }
    FCaret: TPoint;                              { $15 }
  end;
{$A+}

implementation

end.
