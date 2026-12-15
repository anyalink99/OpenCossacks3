unit OSWBitmapFont;

interface

uses Classes, OSWBase;

type
  TOSWCustomBitmapFont = class(TOSWUpdateAbleComponent);
  TOSWFlatTextOption = (ftoTwoSided);
  TOSWFlatTextOptions = set of TOSWFlatTextOption;

  TOSWFlatText = class(TOSWImmaterialSceneObject)
  private
    FBitmapFont: TOSWCustomBitmapFont;
    FText: AnsiString;
    FAlignment: TAlignment;
    FLayout: TOSWTextLayout;
    FModulateColor: TOSWColor;
    FOptions: TOSWFlatTextOptions;
  end;

implementation

end.
