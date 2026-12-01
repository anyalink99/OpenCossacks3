unit XClouds;

{ Declarations of the native unit XClouds (unit name from the game RTTI or IDR method names).
  Every own field and published property is evidenced by the game RTTI (FieldTable, PropInfo field
  accessors, enumeration TypeInfo); methods are outside this description. }

interface

uses Classes;

type
  TXCloudItem = class(TCollectionItem)
  private
    FName: String;
    FLibMaterialName: String;
    FMinHeight: Single;
    FMaxHeight: Single;
    FMinWidth: Single;
    FMaxWidth: Single;
    FMinWeather: Word;
    FMaxWeather: Word;
    FMinUpHeight: Single;
    FMaxUpHeight: Single;
    FPriority: Single;
    FSeason: Byte;
    FBillboardFactor: Single;
    FAlphaLerpDistance: Single;
    FSpeedFactor: Single;
  published
    property Name: String read FName write FName;
    property LibMaterialName: String read FLibMaterialName write FLibMaterialName;
    property MinHeight: Single read FMinHeight write FMinHeight;
    property MaxHeight: Single read FMaxHeight write FMaxHeight;
    property MinWidth: Single read FMinWidth write FMinWidth;
    property MaxWidth: Single read FMaxWidth write FMaxWidth;
    property MinWeather: Word read FMinWeather write FMinWeather;
    property MaxWeather: Word read FMaxWeather write FMaxWeather;
    property MinUpHeight: Single read FMinUpHeight write FMinUpHeight;
    property MaxUpHeight: Single read FMaxUpHeight write FMaxUpHeight;
    property Priority: Single read FPriority write FPriority;
    property Season: Byte read FSeason write FSeason;
    property BillboardFactor: Single read FBillboardFactor write FBillboardFactor;
    property AlphaLerpDistance: Single read FAlphaLerpDistance write FAlphaLerpDistance;
    property SpeedFactor: Single read FSpeedFactor write FSpeedFactor;
  end;

  TXCloudsCollection = class(TCollection)
  private
    FFileName: String;
  published
    property FileName: String read FFileName;
  end;

implementation

end.
