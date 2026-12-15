unit XWideFont;

interface

uses Classes, Graphics, OSWParents;

type
  TXWideFontItem = class(TCollectionItem)
  public
    FFontCharset: TFontCharset;
    FFontName: TFontName;
    FFontStyle: TFontStyles;
    FExtrusion: Single;
    FAllowedDeviation: Single;
    FCharacterRange: TSpaceTextCharRange;
    FCharacterRangeFirst: Integer;
    FCharacterRangeLast: Integer;
    FAdjust: TOSWTextAdjust;
    FAspectRatio: Single;
    FOblique: Single;
    FFontHeight: Single;
    FHSpace: Single;
    FVSpace: Single;
    FXOffset: Single;
    FYOffset: Single;
    FID: AnsiString;
    FFontFile: AnsiString;
    FTextRenderer: TObject;
    FChanged: Boolean;
  end;

  TXWideFontCollection = class(TCollection)
  public
    MinCharCode: Integer;
    MaxCharCode: Integer;
  end;

implementation

end.
