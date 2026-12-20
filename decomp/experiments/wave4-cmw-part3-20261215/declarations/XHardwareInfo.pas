unit XHardwareInfo;

interface

type
  TXHardwareInfo = class(TObject)
  public
    CPUVendor: AnsiString;                       { $04 }
    MMX: Boolean;                                { $08 }
    SSE: Boolean;                                { $09 }
    SSE2: Boolean;                               { $0A }
    SSE3: Boolean;                               { $0B }
    SSE4: Boolean;                               { $0C }
    HTT: Boolean;                                { $0D }
    AMDMMX: Boolean;                             { $0E }
    Member0009: Boolean;                          { $0F }
    Member0010: Boolean;                         { $10 }
    NumLogicalProc: LongWord;                    { $14 }
    NumCores: LongWord;                          { $18 }
    MaxMhz: LongWord;                            { $1C }
    CurrentMhz: LongWord;                        { $20 }
    Member1226: Int64;                  { $28 }
    Member0016: Int64;              { $30 }
    Member1227: Int64;                   { $38 }
    Member0017: Int64;               { $40 }
    Viewer: TObject;                             { $48 TOSWMemoryViewer }
    GLVendor: AnsiString;                        { $4C }
    GLRenderer: AnsiString;                      { $50 }
    GLVersion: AnsiString;                       { $54 }
    Version: AnsiString;                         { $58 }
    Member1089: Boolean;                    { $5C }
    Acceleration: Byte;                          { $5D }
  end;

implementation

end.
