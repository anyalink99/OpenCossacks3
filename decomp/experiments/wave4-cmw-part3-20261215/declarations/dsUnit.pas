unit dsUnit;

interface

uses Types, dsBase;

type
  TDSVariableInfo = class(TObject)
  public
    Name: AnsiString;                            { $04 }
    Flags: TDSOptions;                           { $08 }
    ValueType: TDSTypeBase;                      { $0C }
    Indirection: Integer;                        { $10 }
    InitialValue: Variant;                       { $18 }
    InitialValueType: TDSTypeBase;               { $28 }
    Location: TPoint;                            { $2C }
  end;

implementation

end.
