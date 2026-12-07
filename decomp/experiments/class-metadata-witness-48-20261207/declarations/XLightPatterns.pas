unit XLightPatterns;

{ Classes of the native unit XLightPatterns (IDR method prefix XLightPatterns) declared by the class witness routes. }

interface

uses OSWPersistentClasses, OSWVectorTypes, OSWScene, Classes;

type
  { Eighth route (class-metadata-witness-8): own fields evidenced by the installed constructor of each class, which
    creates the persistent object list it stores. Methods are outside this description. }
  TXLensFlareDataList = class(TObject)
  private
    FItems: TPersistentObjectList;
  end;

type
  { Eighteenth route (class-metadata-witness-18), sixth batch: data classes whose fields only the installed code of
    their unit touches; names from the script declaration / XML attribute literal that passes each field, else
    descriptive after its role (declarations.json: name_evidence); undeclared class types as their nearest declarable
    ancestor (B2, the real class in the field comment). }
  TXLightSourceData = class(TObject)
  private
    FPosition: TVector;                          { 04 }
    FSpotDirection: TVector;                     { 14 }
    FSpotExponent: Single;                       { 24 }
    FSpotCutOff: Single;                         { 28 }
    FConstAttenuation: Single;                   { 2C }
    FLinearAttenuation: Single;                  { 30 }
    FQuadraticAttenuation: Single;               { 34 }
    FShining: Boolean;                           { 38 }
    FAmbient: TVector;                           { 3C }
    FDiffuse: TVector;                           { 4C }
    FSpecular: TVector;                          { 5C }
    FLightStyle: TLightStyle;                    { 6C }
  end;

  { Forty-second route (class-metadata-witness-42, META15W): a light pattern; names of its published properties, else
    of the XML attributes of its load routine. }
  TXLightPattern = class(TCollectionItem)
  private
    FID: String;                                 { 0C }
    FHDRIndex: Integer;                          { 10 }
    FColorTableIndex: Integer;                   { 14 }
    FSkyDome: String;                            { 18 }
    FLensFlareFile: String;                      { 1C }
    FLightSourceManager: TObject;                { 20 TXLightSourceDataList }
    FSkyVisible: Boolean;                        { 24 }
    FSkyActive: Boolean;                         { 25 }
    FSkyUpStartAngle: Single;                    { 28 }
    FSkyUpStopAngle: Single;                     { 2C }
    FSkyUpStartColor: TVector;                   { 30 }
    FSkyUpStopColor: TVector;                    { 40 }
    FSkyUpSlices: Integer;                       { 50 }
    FSkyUpStacks: Integer;                       { 54 }
    FSkyUpStartAngleUV: Single;                  { 58 }
    FSkyUpStopAngleUV: Single;                   { 5C }
    FSkyDownStartAngle: Single;                  { 60 }
    FSkyDownStopAngle: Single;                   { 64 }
    FSkyDownStartColor: TVector;                 { 68 }
    FSkyDownStopColor: TVector;                  { 78 }
    FSkyDownSlices: Integer;                     { 88 }
    FSkyDownStacks: Integer;                     { 8C }
    FSkyDownStartAngleUV: Single;                { 90 }
    FSkyDownStopAngleUV: Single;                 { 94 }
    FSkyStarsVisible: Boolean;                   { 98 }
    FSkyStarsActive: Boolean;                    { 99 }
    FSkyStarsTwinkle: Boolean;                   { 9A }
    FSkyStarsRadius: Single;                     { 9C }
    FSkyStarsMaxStarsCount: Integer;             { A0 }
    FSkyStarsStartHour: Integer;                 { A4 }
    FSkyStarsEndHour: Integer;                   { A8 }
    FSkyScaleFactor: TAffineVector;              { AC }
    FSkyFocalLength: Single;                     { B8 }
    FSkySceneScaleX: Single;                     { BC }
    FSkySceneScaleY: Single;                     { C0 }
    FDateTimeYear: Integer;                      { C4 }
    FDateTimeMonth: Integer;                     { C8 }
    FDateTimeDay: Integer;                       { CC }
    FDateTimeHour: Integer;                      { D0 }
    FDateTimeMinute: Integer;                    { D4 }
    FDateTimeSecond: Integer;                    { D8 }
    FDateTimeEnable: Boolean;                    { DC }
    FCloudsBlockHorizon: Single;                 { E0 }
    FCloudsBlockHeight: Single;                  { E4 }
    FCloudsBlockSpeedFactor: Single;             { E8 }
    FCloudsBlockFogDensity: Single;              { EC }
    FCloudsBlockVisible: Boolean;                { F0 }
    FCloudsBlockActive: Boolean;                 { F1 }
    FAirActive: Boolean;                         { F2 }
    FAirWeather: Integer;                        { F4 }
    FAirWeatherTarget: Integer;                  { F8 }
    FAirWeatherIntervalTarget: Integer;          { FC }
    FAirWeatherRandom: Boolean;                  { 100 }
    FAirWeatherRandomStart: Integer;             { 104 }
    FAirWeatherRandomEnd: Integer;               { 108 }
    FAirWindRandom: Boolean;                     { 10C }
    FAirWindVector: TVector;                     { 110 }
    FAirWindVectorTarget: TVector;               { 120 }
    FAirWindIntervalTarget: Integer;             { 130 }
  published
    property ID: String read FID write FID;
    property HDRIndex: Integer read FHDRIndex write FHDRIndex;
    property ColorTableIndex: Integer read FColorTableIndex write FColorTableIndex;
    property SkyDome: String read FSkyDome write FSkyDome;
    property LensFlareFile: String read FLensFlareFile write FLensFlareFile;
    property DateTimeYear: Integer read FDateTimeYear write FDateTimeYear;
    property DateTimeMonth: Integer read FDateTimeMonth write FDateTimeMonth;
    property DateTimeDay: Integer read FDateTimeDay write FDateTimeDay;
    property DateTimeHour: Integer read FDateTimeHour write FDateTimeHour;
    property DateTimeMinute: Integer read FDateTimeMinute write FDateTimeMinute;
    property DateTimeSecond: Integer read FDateTimeSecond write FDateTimeSecond;
    property DateTimeEnable: Boolean read FDateTimeEnable write FDateTimeEnable;
    property CloudsBlockHorizon: Single read FCloudsBlockHorizon write FCloudsBlockHorizon;
    property CloudsBlockHeight: Single read FCloudsBlockHeight write FCloudsBlockHeight;
    property CloudsBlockSpeedFactor: Single read FCloudsBlockSpeedFactor write FCloudsBlockSpeedFactor;
    property CloudsBlockFogDensity: Single read FCloudsBlockFogDensity write FCloudsBlockFogDensity;
    property CloudsBlockVisible: Boolean read FCloudsBlockVisible write FCloudsBlockVisible;
    property CloudsBlockActive: Boolean read FCloudsBlockActive write FCloudsBlockActive;
    property AirActive: Boolean read FAirActive write FAirActive;
    property AirWeather: Integer read FAirWeather write FAirWeather;
    property AirWeatherTarget: Integer read FAirWeatherTarget write FAirWeatherTarget;
    property AirWeatherIntervalTarget: Integer read FAirWeatherIntervalTarget write FAirWeatherIntervalTarget;
    property AirWeatherRandom: Boolean read FAirWeatherRandom write FAirWeatherRandom;
    property AirWeatherRandomStart: Integer read FAirWeatherRandomStart write FAirWeatherRandomStart;
    property AirWeatherRandomEnd: Integer read FAirWeatherRandomEnd write FAirWeatherRandomEnd;
    property AirWindRandom: Boolean read FAirWindRandom write FAirWindRandom;
    property AirWindIntervalTarget: Integer read FAirWindIntervalTarget write FAirWindIntervalTarget;
  end;

implementation

end.
