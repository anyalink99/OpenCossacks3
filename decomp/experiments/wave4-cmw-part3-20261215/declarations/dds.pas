unit dds;

interface

uses Classes, SysUtils;

type
  TDDPixelFormat = packed record                 { $20 }
    Size: Cardinal;                              { $00 }
    Flags: Cardinal;                             { $04 }
    FourCC: Cardinal;                            { $08 }
    RGBBitCount: Cardinal;                       { $0C }
    RedMask: Cardinal;                           { $10 }
    GreenMask: Cardinal;                         { $14 }
    BlueMask: Cardinal;                          { $18 }
    AlphaMask: Cardinal;                         { $1C }
  end;

  TDDCaps2 = packed record                       { $10 }
    Caps: Cardinal;                              { $00 }
    Caps2: Cardinal;                             { $04 }
    Reserved: array[0..1] of Cardinal;           { $08 }
  end;

  TDDSurfaceDesc2 = packed record                { $7C }
    Size: Cardinal;                              { $00 }
    Flags: Cardinal;                             { $04 }
    Height: Cardinal;                            { $08 }
    Width: Cardinal;                             { $0C }
    PitchOrLinearSize: Cardinal;                 { $10 }
    Depth: Cardinal;                             { $14 }
    MipmapCount: Cardinal;                       { $18 }
    Reserved: array[0..10] of Cardinal;          { $1C }
    PixelFormat: TDDPixelFormat;                 { $48 }
    Caps: TDDCaps2;                              { $68 }
    Reserved2: Cardinal;                         { $78 }
  end;

  TDDSHeader = packed record                     { $80 }
    Magic: Cardinal;                             { $00 }
    Surface: TDDSurfaceDesc2;                    { $04 }
  end;

  TDDSImage32 = class(TObject)
  public
    Owner: TObject;                              { $04 }
    InternalFormat: Cardinal;                    { $08 }
    Header: TDDSHeader;                          { $0C }
    Components: Integer;                         { $8C }
    Height: Integer;                             { $90 }
    Width: Integer;                              { $94 }
    MipmapCount: Integer;                        { $98 }
    Data: Pointer;                               { $9C }
  end;

  EDDSException = class(Exception)
  end;

implementation

end.
