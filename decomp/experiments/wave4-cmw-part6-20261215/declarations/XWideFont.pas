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
    FField0852: TObject;
    FChanged: Boolean;
  end;

  TXWideFontCollection = class(TCollection)
  public
    Member1069: Integer;
    Member1057: Integer;
  end;

implementation

end.
