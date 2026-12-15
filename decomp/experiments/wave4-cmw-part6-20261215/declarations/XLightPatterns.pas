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
    BlendTime: Integer;
    BlendFactor: Single;
    StartData: TXLightPatternData;
    FlareData: TObject;
    LightSources: TXLightSourceDataList;
  end;

implementation

end.
