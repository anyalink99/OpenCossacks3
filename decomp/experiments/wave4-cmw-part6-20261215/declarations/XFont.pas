unit XFont;

interface

uses Classes;

type
  TXFontItem = class(TCollectionItem)
  public
    FFont: TObject;
    FName: AnsiString;
    FFontFile: AnsiString;
  end;

implementation

end.
