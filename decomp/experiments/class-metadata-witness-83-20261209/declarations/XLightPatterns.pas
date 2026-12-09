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

  { Thirty-ninth route (class-metadata-witness-39, CORE15): the light source data list of a light pattern (names: XML
    attribute literals of its loader; FItems / FOwner descriptive). }
  TXLightSourceDataList = class(TObject)
  private
    FItems: TPersistentObjectList;               { 04 }
    FMainIndex: Integer;                         { 08 }
    FShadowIndex: Integer;                       { 0C }
    FLensFlareIndex: Integer;                    { 10 }
    FMoonIndex: Integer;                         { 14 }
    FAttached: Boolean;                          { 18 }
    FOwner: TCollection;                         { 1C }
  end;

  { Thirty-ninth route (class-metadata-witness-39, CORE15): a light pattern of the environment (published fields from
    RTTI; the others named by the XML attribute their loader reads). }
  TXLightPattern = class(TCollectionItem)
  private
    FID: String;                                 { 0C }
    FHDRIndex: Integer;                          { 10 }
    FColorTableIndex: Integer;                   { 14 }
    FSkyDome: String;                            { 18 }
    FLensFlareFile: String;                      { 1C }
    FLightSourceManager: TXLightSourceDataList;  { 20 }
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

  { Thirty-ninth route (class-metadata-witness-39, CORE15): the light patterns of the environment with the blend
    towards a target pattern (published fields from RTTI; FStart<field>: the blend start value of each TXLightPattern
    field, descriptive names). }
  TXLightPatterns = class(TCollection)
  private
    FFileName: String;                           { 18 }
    FProject: TObject;                           { 1C }
    FBlendToPatternIndex: Integer;               { 20 }
    FBlendToPatternInterval: Integer;            { 24 }
    FBlendToPatternLerp: Single;                 { 28 }
    FStartSkyVisible: Boolean;                   { 2C }
    FStartSkyActive: Boolean;                    { 2D }
    FStartSkyUpStartAngle: Single;               { 30 }
    FStartSkyUpStopAngle: Single;                { 34 }
    FStartSkyUpStartColor: TVector;              { 38 }
    FStartSkyUpStopColor: TVector;               { 48 }
    FStartSkyUpSlices: Integer;                  { 58 }
    FStartSkyUpStacks: Integer;                  { 5C }
    FStartSkyUpStartAngleUV: Single;             { 60 }
    FStartSkyUpStopAngleUV: Single;              { 64 }
    FStartSkyDownStartAngle: Single;             { 68 }
    FStartSkyDownStopAngle: Single;              { 6C }
    FStartSkyDownStartColor: TVector;            { 70 }
    FStartSkyDownStopColor: TVector;             { 80 }
    FStartSkyDownSlices: Integer;                { 90 }
    FStartSkyDownStacks: Integer;                { 94 }
    FStartSkyDownStartAngleUV: Single;           { 98 }
    FStartSkyDownStopAngleUV: Single;            { 9C }
    FStartSkyStarsVisible: Boolean;              { A0 }
    FStartSkyStarsActive: Boolean;               { A1 }
    FStartSkyStarsTwinkle: Boolean;              { A2 }
    FStartSkyStarsRadius: Single;                { A4 }
    FStartSkyStarsMaxStarsCount: Integer;        { A8 }
    FStartSkyStarsStartHour: Integer;            { AC }
    FStartSkyStarsEndHour: Integer;              { B0 }
    FStartSkyScaleFactor: TAffineVector;         { B4 }
    FStartSkyFocalLength: Single;                { C0 }
    FStartSkySceneScaleX: Single;                { C4 }
    FStartSkySceneScaleY: Single;                { C8 }
    FStartDateTimeYear: Integer;                 { CC }
    FStartDateTimeMonth: Integer;                { D0 }
    FStartDateTimeDay: Integer;                  { D4 }
    FStartDateTimeHour: Integer;                 { D8 }
    FStartDateTimeMinute: Integer;               { DC }
    FStartDateTimeSecond: Integer;               { E0 }
    FStartDateTimeEnable: Boolean;               { E4 }
    FStartCloudsBlockHorizon: Single;            { E8 }
    FStartCloudsBlockHeight: Single;             { EC }
    FStartCloudsBlockSpeedFactor: Single;        { F0 }
    FStartCloudsBlockFogDensity: Single;         { F4 }
    FStartCloudsBlockVisible: Boolean;           { F8 }
    FStartCloudsBlockActive: Boolean;            { F9 }
    FStartAirActive: Boolean;                    { FA }
    FStartAirWeather: Integer;                   { FC }
    FStartAirWeatherTarget: Integer;             { 100 }
    FStartAirWeatherIntervalTarget: Integer;     { 104 }
    FStartAirWeatherRandom: Boolean;             { 108 }
    FStartAirWeatherRandomStart: Integer;        { 10C }
    FStartAirWeatherRandomEnd: Integer;          { 110 }
    FStartAirWindRandom: Boolean;                { 114 }
    FStartAirWindVector: TVector;                { 118 }
    FStartAirWindVectorTarget: TVector;          { 128 }
    FStartAirWindIntervalTarget: Integer;        { 138 }
    FLensFlareDataList: TXLensFlareDataList;     { 13C }
    FLightSourceDataList: TXLightSourceDataList; { 140 }
    procedure dep_007EB688(Value: Integer);
    function dep_007EB6A4: String;
    procedure dep_007EB6D4(Value: String);
    function dep_007EB6F0: TXLightPattern;
    procedure dep_007EB718(Value: TXLightPattern);
  published
    property FileName: String read FFileName write FFileName;
    property Project: TObject read FProject write FProject;
    property BlendToPatternIndex: Integer read FBlendToPatternIndex write dep_007EB688;
    property BlendToPatternID: String read dep_007EB6A4 write dep_007EB6D4;
    property BlendToPattern: TXLightPattern read dep_007EB6F0 write dep_007EB718;
    property BlendToPatternInterval: Integer read FBlendToPatternInterval write FBlendToPatternInterval;
    property BlendToPatternLerp: Single read FBlendToPatternLerp;
    property LensFlareDataList: TXLensFlareDataList read FLensFlareDataList;
    property LightSourceDataList: TXLightSourceDataList read FLightSourceDataList;
  end;

implementation

procedure TXLightPatterns.dep_007EB688(Value: Integer); begin end;
function TXLightPatterns.dep_007EB6A4: String; begin end;
procedure TXLightPatterns.dep_007EB6D4(Value: String); begin end;
function TXLightPatterns.dep_007EB6F0: TXLightPattern; begin end;
procedure TXLightPatterns.dep_007EB718(Value: TXLightPattern); begin end;

end.
