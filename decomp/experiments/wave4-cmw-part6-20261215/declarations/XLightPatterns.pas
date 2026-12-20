unit XLightPatterns;

interface

uses Classes, OSWParents;

type
  TXLightPatterns = class;

  TXLightSourceDataList = class(TObject)
  public
    Items: TObject;
    MainIndex: Integer;
    ShadowIndex: Integer;
    LensFlareIndex: Integer;
    MoonIndex: Integer;
    Attached: Boolean;
    Owner: TXLightPatterns;
  end;

  TXLightPatterns = class(TCollection)
  public
    FFileName: AnsiString;
    FProject: TObject;
    CurrentIndex: Integer;
    Member0030: Integer;
    Member0026: Single;
    Member1196: TXLightPatternData;
    Member0402: TObject;
    LightSources: TXLightSourceDataList;
  end;

implementation

end.
