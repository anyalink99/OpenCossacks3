unit XLightPatterns;

interface

uses
  Classes, OSWVectorTypes, OSWMisc, OSWPersistentClasses, OSWSerializer, OSWCadencer, OSWScene, OSWLensFlare;

type
  TXLightSourceData = class;
  TXLightSourceDataList = class;
  TXLensFlareData = class;
  TXLensFlareDataList = class;
  TXLightPattern = class;
  TXLightPatterns = class;

  TXLightSourceData = class
  public
    Position: TVector;
    SpotDirection: TVector;
    FSpotExponent: Single;
    FSpotCutOff: Single;
    FConstAttenuation: Single;
    FLinearAttenuation: Single;
    FQuadraticAttenuation: Single;
    FShining: Boolean;
    Ambient: TVector;
    Diffuse: TVector;
    Specular: TVector;
    FLightStyle: TLightStyle;
  public
    procedure Assign(Source: TXLightSourceData);
    procedure AssignFrom(Light: TOSWLightSource);
    procedure AssignTo(Light: TOSWLightSource);
    property ConstAttenuation: Single read FConstAttenuation write FConstAttenuation;
    property LightStyle: TLightStyle read FLightStyle write FLightStyle;
    property LinearAttenuation: Single read FLinearAttenuation write FLinearAttenuation;
    property QuadraticAttenuation: Single read FQuadraticAttenuation write FQuadraticAttenuation;
    property Shining: Boolean read FShining write FShining;
    property SpotCutOff: Single read FSpotCutOff write FSpotCutOff;
    property SpotExponent: Single read FSpotExponent write FSpotExponent;
  end;

  TXLightSourceDataList = class
  private
    FItems: TPersistentObjectList;
    FMainIndex: Integer;
    FShadowIndex: Integer;
    FLensFlareIndex: Integer;
    FMoonIndex: Integer;
    FAttached: Boolean;
    FOwner: TXLightPatterns;
    procedure SetDefault(Data: TXLightSourceData);
    function Get(Index: Integer): TXLightSourceData;
  public
    constructor Create(ALightPatterns: TXLightPatterns);
    destructor Destroy; override;
    procedure Assign(Source: TXLightSourceDataList);
    function Add: TXLightSourceData;
    function Count: Integer;
    procedure Clear;
    procedure AssignFrom;
    procedure AssignTo;
    procedure GetBlendSourceData(var FromData, ToData: TXLightSourceData; FromIndex, ToIndex: Integer; ToList: TXLightSourceDataList);
    procedure DoBlendLightSource(Light: TOSWLightSource; FromData, ToData: TXLightSourceData; Value: Single);
    procedure DoBlend(Target: TXLightSourceDataList; Value: Single);
    procedure LoadFromStruct(Node: TOSWParserStruct);
    procedure SaveToStruct(AParserStruct: TOSWParserStruct);
    property Items[Index: Integer]: TXLightSourceData read Get; default;
    property Attached: Boolean read FAttached write FAttached;
    property LensFlareIndex: Integer read FLensFlareIndex write FLensFlareIndex;
    property MainIndex: Integer read FMainIndex write FMainIndex;
    property MoonIndex: Integer read FMoonIndex write FMoonIndex;
    property Owner: TXLightPatterns read FOwner write FOwner;
    property ShadowIndex: Integer read FShadowIndex write FShadowIndex;
    property Default: TXLightSourceData write SetDefault;
  end;

  TXLensFlareData = class
  private
    FLensFlare: TOSWLensFlare;
    FTexturedLensFlare: TOSWTextureLensFlare;
    FFileName: string;
  public
    constructor Create;
    destructor Destroy; override;
    function IsLoaded: Boolean;
    procedure LoadFromFile(const AFileName: string);
    procedure LoadFromStream(Stream: TStream);
    property FileName: string read FFileName write FFileName;
    property LensFlare: TOSWLensFlare read FLensFlare write FLensFlare;
    property TexturedLensFlare: TOSWTextureLensFlare read FTexturedLensFlare write FTexturedLensFlare;
  end;

  TXLensFlareDataList = class
  private
    FItems: TPersistentObjectList;
    function GetOrCreate(const AFileName: string): TXLensFlareData;
  public
    constructor Create;
    destructor Destroy; override;
    function Add: TXLensFlareData;
    procedure Clear;
    function IndexOf(const AFileName: string): Integer;
    function Get(const AFileName: string): TXLensFlareData;
    property OrCreate[const AFileName: string]: TXLensFlareData read GetOrCreate;
    property Items: TPersistentObjectList read FItems write FItems;
  end;

  TXLightPattern = class(TCollectionItem)
  public
    FID: string;
    FHDRIndex: Integer;
    FColorTableIndex: Integer;
    FSkyDome: string;
    FLensFlareFile: string;
    FLightSourceDataList: TXLightSourceDataList;
    FSkyVisible: Boolean;
    FSkyActive: Boolean;
    FSkyUpStartAngle: Single;
    FSkyUpStopAngle: Single;
    SkyUpStartColor: TVector;
    SkyUpStopColor: TVector;
    FSkyUpSlices: Integer;
    FSkyUpStacks: Integer;
    FSkyUpStartAngleUV: Single;
    FSkyUpStopAngleUV: Single;
    FSkyDownStartAngle: Single;
    FSkyDownStopAngle: Single;
    SkyDownStartColor: TVector;
    SkyDownStopColor: TVector;
    FSkyDownSlices: Integer;
    FSkyDownStacks: Integer;
    FSkyDownStartAngleUV: Single;
    FSkyDownStopAngleUV: Single;
    FSkyStarsVisible: Boolean;
    FSkyStarsActive: Boolean;
    FSkyStarsTwinkle: Boolean;
    FSkyStarsRadius: Single;
    FSkyStarsMaxStarsCount: Integer;
    FSkyStarsStartHour: Integer;
    FSkyStarsEndHour: Integer;
    SkyScaleFactor: TAffineVector;
    FSkyFocalLength: Single;
    FSkySceneScaleX: Single;
    FSkySceneScaleY: Single;
    FDateTimeYear: Integer;
    FDateTimeMonth: Integer;
    FDateTimeDay: Integer;
    FDateTimeHour: Integer;
    FDateTimeMinute: Integer;
    FDateTimeSecond: Integer;
    FDateTimeEnable: Boolean;
    FCloudsBlockHorizon: Single;
    FCloudsBlockHeight: Single;
    FCloudsBlockSpeedFactor: Single;
    FCloudsBlockFogDensity: Single;
    FCloudsBlockVisible: Boolean;
    FCloudsBlockActive: Boolean;
    FAirActive: Boolean;
    FAirWeather: Integer;
    FAirWeatherTarget: Integer;
    FAirWeatherIntervalTarget: Integer;
    FAirWeatherRandom: Boolean;
    FAirWeatherRandomStart: Integer;
    FAirWeatherRandomEnd: Integer;
    FAirWindRandom: Boolean;
    AirWindVector: TVector;
    AirWindVectorTarget: TVector;
    FAirWindIntervalTarget: Integer;
  public
    constructor Create(Collection: TCollection); override;
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
    procedure LoadFromStruct(Node: TOSWParserStruct);
    procedure SaveToStruct(AParserStruct: TOSWParserStruct);
    procedure CurrentLightToPattern;
    property LightSourceDataList: TXLightSourceDataList read FLightSourceDataList write FLightSourceDataList;
    property SkyActive: Boolean read FSkyActive write FSkyActive;
    property SkyDownSlices: Integer read FSkyDownSlices write FSkyDownSlices;
    property SkyDownStacks: Integer read FSkyDownStacks write FSkyDownStacks;
    property SkyDownStartAngle: Single read FSkyDownStartAngle write FSkyDownStartAngle;
    property SkyDownStartAngleUV: Single read FSkyDownStartAngleUV write FSkyDownStartAngleUV;
    property SkyDownStopAngle: Single read FSkyDownStopAngle write FSkyDownStopAngle;
    property SkyDownStopAngleUV: Single read FSkyDownStopAngleUV write FSkyDownStopAngleUV;
    property SkyFocalLength: Single read FSkyFocalLength write FSkyFocalLength;
    property SkySceneScaleX: Single read FSkySceneScaleX write FSkySceneScaleX;
    property SkySceneScaleY: Single read FSkySceneScaleY write FSkySceneScaleY;
    property SkyStarsActive: Boolean read FSkyStarsActive write FSkyStarsActive;
    property SkyStarsEndHour: Integer read FSkyStarsEndHour write FSkyStarsEndHour;
    property SkyStarsMaxStarsCount: Integer read FSkyStarsMaxStarsCount write FSkyStarsMaxStarsCount;
    property SkyStarsRadius: Single read FSkyStarsRadius write FSkyStarsRadius;
    property SkyStarsStartHour: Integer read FSkyStarsStartHour write FSkyStarsStartHour;
    property SkyStarsTwinkle: Boolean read FSkyStarsTwinkle write FSkyStarsTwinkle;
    property SkyStarsVisible: Boolean read FSkyStarsVisible write FSkyStarsVisible;
    property SkyUpSlices: Integer read FSkyUpSlices write FSkyUpSlices;
    property SkyUpStacks: Integer read FSkyUpStacks write FSkyUpStacks;
    property SkyUpStartAngle: Single read FSkyUpStartAngle write FSkyUpStartAngle;
    property SkyUpStartAngleUV: Single read FSkyUpStartAngleUV write FSkyUpStartAngleUV;
    property SkyUpStopAngle: Single read FSkyUpStopAngle write FSkyUpStopAngle;
    property SkyUpStopAngleUV: Single read FSkyUpStopAngleUV write FSkyUpStopAngleUV;
    property SkyVisible: Boolean read FSkyVisible write FSkyVisible;
  published
    property ID: string read FID write FID;
    property HDRIndex: Integer read FHDRIndex write FHDRIndex;
    property ColorTableIndex: Integer read FColorTableIndex write FColorTableIndex;
    property SkyDome: string read FSkyDome write FSkyDome;
    property LensFlareFile: string read FLensFlareFile write FLensFlareFile;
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

  TXLightPatterns = class(TCollection)
  public
    FFileName: string;
    FProject: TObject;
    FBlendToPatternIndex: Integer;
    FBlendToPatternInterval: Integer;
    FBlendToPatternLerp: Single;
    FStartSkyVisible: Boolean;
    FStartSkyActive: Boolean;
    FStartSkyUpStartAngle: Single;
    FStartSkyUpStopAngle: Single;
    StartSkyUpStartColor: TVector;
    StartSkyUpStopColor: TVector;
    FStartSkyUpSlices: Integer;
    FStartSkyUpStacks: Integer;
    FStartSkyUpStartAngleUV: Single;
    FStartSkyUpStopAngleUV: Single;
    FStartSkyDownStartAngle: Single;
    FStartSkyDownStopAngle: Single;
    StartSkyDownStartColor: TVector;
    StartSkyDownStopColor: TVector;
    FStartSkyDownSlices: Integer;
    FStartSkyDownStacks: Integer;
    FStartSkyDownStartAngleUV: Single;
    FStartSkyDownStopAngleUV: Single;
    FStartSkyStarsVisible: Boolean;
    FStartSkyStarsActive: Boolean;
    FStartSkyStarsTwinkle: Boolean;
    FStartSkyStarsRadius: Single;
    FStartSkyStarsMaxStarsCount: Integer;
    FStartSkyStarsStartHour: Integer;
    FStartSkyStarsEndHour: Integer;
    StartSkyScaleFactor: TAffineVector;
    FStartSkyFocalLength: Single;
    FStartSkySceneScaleX: Single;
    FStartSkySceneScaleY: Single;
    FStartDateTimeYear: Integer;
    FStartDateTimeMonth: Integer;
    FStartDateTimeDay: Integer;
    FStartDateTimeHour: Integer;
    FStartDateTimeMinute: Integer;
    FStartDateTimeSecond: Integer;
    FStartDateTimeEnable: Boolean;
    FStartCloudsBlockHorizon: Single;
    FStartCloudsBlockHeight: Single;
    FStartCloudsBlockSpeedFactor: Single;
    FStartCloudsBlockFogDensity: Single;
    FStartCloudsBlockVisible: Boolean;
    FStartCloudsBlockActive: Boolean;
    FStartAirActive: Boolean;
    FStartAirWeather: Integer;
    FStartAirWeatherTarget: Integer;
    FStartAirWeatherIntervalTarget: Integer;
    FStartAirWeatherRandom: Boolean;
    FStartAirWeatherRandomStart: Integer;
    FStartAirWeatherRandomEnd: Integer;
    FStartAirWindRandom: Boolean;
    StartAirWindVector: TVector;
    StartAirWindVectorTarget: TVector;
    FStartAirWindIntervalTarget: Integer;
    FLensFlareDataList: TXLensFlareDataList;
    FLightSourceDataList: TXLightSourceDataList;
    function GetLightPatternByID(AID: string): TXLightPattern;
    function GetLightPattern(Index: Integer): TXLightPattern;
    function GetIndexByID(const AID: string): Integer;
    procedure SetBlendToPatternIndex(Value: Integer);
    function GetBlendToPatternID: string;
    procedure SetBlendToPatternID(const Value: string);
    function GetBlendToPattern: TXLightPattern;
    procedure SetBlendToPattern(Value: TXLightPattern);
  public
    constructor Create;
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
    function AddLightPattern: TXLightPattern;
    procedure LoadFromFile(const AFileName: string);
    procedure LoadFromStream(Stream: TStream);
    procedure SaveToFile(const S: string);
    procedure SaveToStream(Stream: TStream);
    procedure SetLightPattern(const AID: string); overload;
    procedure SetLightPattern(Index: Integer); overload;
    procedure SetLightPattern(Pattern: TXLightPattern); overload;
    procedure StartBlendToPattern(const AID: string);
    procedure DoProgress(const DT: TProgressTimes);
    function IsBlended: Boolean;
    procedure ResetBlend;
    property LightPatternByID[AID: string]: TXLightPattern read GetLightPatternByID;
    property LightPattern[Index: Integer]: TXLightPattern read GetLightPattern;
    property IndexByID[const AID: string]: Integer read GetIndexByID;
    property StartAirActive: Boolean read FStartAirActive write FStartAirActive;
    property StartAirWeather: Integer read FStartAirWeather write FStartAirWeather;
    property StartAirWeatherIntervalTarget: Integer read FStartAirWeatherIntervalTarget write FStartAirWeatherIntervalTarget;
    property StartAirWeatherRandom: Boolean read FStartAirWeatherRandom write FStartAirWeatherRandom;
    property StartAirWeatherRandomEnd: Integer read FStartAirWeatherRandomEnd write FStartAirWeatherRandomEnd;
    property StartAirWeatherRandomStart: Integer read FStartAirWeatherRandomStart write FStartAirWeatherRandomStart;
    property StartAirWeatherTarget: Integer read FStartAirWeatherTarget write FStartAirWeatherTarget;
    property StartAirWindIntervalTarget: Integer read FStartAirWindIntervalTarget write FStartAirWindIntervalTarget;
    property StartAirWindRandom: Boolean read FStartAirWindRandom write FStartAirWindRandom;
    property StartCloudsBlockActive: Boolean read FStartCloudsBlockActive write FStartCloudsBlockActive;
    property StartCloudsBlockFogDensity: Single read FStartCloudsBlockFogDensity write FStartCloudsBlockFogDensity;
    property StartCloudsBlockHeight: Single read FStartCloudsBlockHeight write FStartCloudsBlockHeight;
    property StartCloudsBlockHorizon: Single read FStartCloudsBlockHorizon write FStartCloudsBlockHorizon;
    property StartCloudsBlockSpeedFactor: Single read FStartCloudsBlockSpeedFactor write FStartCloudsBlockSpeedFactor;
    property StartCloudsBlockVisible: Boolean read FStartCloudsBlockVisible write FStartCloudsBlockVisible;
    property StartDateTimeDay: Integer read FStartDateTimeDay write FStartDateTimeDay;
    property StartDateTimeEnable: Boolean read FStartDateTimeEnable write FStartDateTimeEnable;
    property StartDateTimeHour: Integer read FStartDateTimeHour write FStartDateTimeHour;
    property StartDateTimeMinute: Integer read FStartDateTimeMinute write FStartDateTimeMinute;
    property StartDateTimeMonth: Integer read FStartDateTimeMonth write FStartDateTimeMonth;
    property StartDateTimeSecond: Integer read FStartDateTimeSecond write FStartDateTimeSecond;
    property StartDateTimeYear: Integer read FStartDateTimeYear write FStartDateTimeYear;
    property StartSkyActive: Boolean read FStartSkyActive write FStartSkyActive;
    property StartSkyDownSlices: Integer read FStartSkyDownSlices write FStartSkyDownSlices;
    property StartSkyDownStacks: Integer read FStartSkyDownStacks write FStartSkyDownStacks;
    property StartSkyDownStartAngle: Single read FStartSkyDownStartAngle write FStartSkyDownStartAngle;
    property StartSkyDownStartAngleUV: Single read FStartSkyDownStartAngleUV write FStartSkyDownStartAngleUV;
    property StartSkyDownStopAngle: Single read FStartSkyDownStopAngle write FStartSkyDownStopAngle;
    property StartSkyDownStopAngleUV: Single read FStartSkyDownStopAngleUV write FStartSkyDownStopAngleUV;
    property StartSkyFocalLength: Single read FStartSkyFocalLength write FStartSkyFocalLength;
    property StartSkySceneScaleX: Single read FStartSkySceneScaleX write FStartSkySceneScaleX;
    property StartSkySceneScaleY: Single read FStartSkySceneScaleY write FStartSkySceneScaleY;
    property StartSkyStarsActive: Boolean read FStartSkyStarsActive write FStartSkyStarsActive;
    property StartSkyStarsEndHour: Integer read FStartSkyStarsEndHour write FStartSkyStarsEndHour;
    property StartSkyStarsMaxStarsCount: Integer read FStartSkyStarsMaxStarsCount write FStartSkyStarsMaxStarsCount;
    property StartSkyStarsRadius: Single read FStartSkyStarsRadius write FStartSkyStarsRadius;
    property StartSkyStarsStartHour: Integer read FStartSkyStarsStartHour write FStartSkyStarsStartHour;
    property StartSkyStarsTwinkle: Boolean read FStartSkyStarsTwinkle write FStartSkyStarsTwinkle;
    property StartSkyStarsVisible: Boolean read FStartSkyStarsVisible write FStartSkyStarsVisible;
    property StartSkyUpSlices: Integer read FStartSkyUpSlices write FStartSkyUpSlices;
    property StartSkyUpStacks: Integer read FStartSkyUpStacks write FStartSkyUpStacks;
    property StartSkyUpStartAngle: Single read FStartSkyUpStartAngle write FStartSkyUpStartAngle;
    property StartSkyUpStartAngleUV: Single read FStartSkyUpStartAngleUV write FStartSkyUpStartAngleUV;
    property StartSkyUpStopAngle: Single read FStartSkyUpStopAngle write FStartSkyUpStopAngle;
    property StartSkyUpStopAngleUV: Single read FStartSkyUpStopAngleUV write FStartSkyUpStopAngleUV;
    property StartSkyVisible: Boolean read FStartSkyVisible write FStartSkyVisible;
  published
    property FileName: string read FFileName write FFileName;
    property Project: TObject read FProject write FProject;
    property BlendToPatternIndex: Integer read FBlendToPatternIndex write SetBlendToPatternIndex;
    property BlendToPatternID: string read GetBlendToPatternID write SetBlendToPatternID;
    property BlendToPattern: TXLightPattern read GetBlendToPattern write SetBlendToPattern;
    property BlendToPatternInterval: Integer read FBlendToPatternInterval write FBlendToPatternInterval;
    property BlendToPatternLerp: Single read FBlendToPatternLerp;
    property LensFlareDataList: TXLensFlareDataList read FLensFlareDataList;
    property LightSourceDataList: TXLightSourceDataList read FLightSourceDataList;
  end;

implementation

uses
  SysUtils, OSWGeometry, OSWTexture, OSWApplicationFileIO, XProject, XEnvironment, XSkyDome, XLightSourceManager;

procedure TXLightSourceData.Assign(Source: TXLightSourceData);
begin
  if Source = nil then
    Exit;
  Position := Source.Position;
  SpotDirection := Source.SpotDirection;
  FSpotExponent := Source.FSpotExponent;
  FSpotCutOff := Source.FSpotCutOff;
  FConstAttenuation := Source.FConstAttenuation;
  FLinearAttenuation := Source.FLinearAttenuation;
  FQuadraticAttenuation := Source.FQuadraticAttenuation;
  FShining := Source.FShining;
  Ambient := Source.Ambient;
  Diffuse := Source.Diffuse;
  Specular := Source.Specular;
  FLightStyle := Source.FLightStyle;
end;

procedure TXLightSourceData.AssignFrom(Light: TOSWLightSource);
begin
  if Light = nil then
    Exit;
  Position := Light.Position.AsVector;
  SpotDirection := Light.SpotDirection.AsVector;
  FSpotExponent := Light.SpotExponent;
  FSpotCutOff := Light.SpotCutOff;
  FConstAttenuation := Light.ConstAttenuation;
  FLinearAttenuation := Light.LinearAttenuation;
  FQuadraticAttenuation := Light.QuadraticAttenuation;
  FShining := Light.Shining;
  Ambient := Light.Ambient.Color;
  Diffuse := Light.Diffuse.Color;
  Specular := Light.Specular.Color;
  FLightStyle := Light.LightStyle;
end;

procedure TXLightSourceData.AssignTo(Light: TOSWLightSource);
begin
  if Light = nil then
    Exit;
  Light.Position.AsVector := Position;
  Light.SpotDirection.AsVector := SpotDirection;
  Light.SpotExponent := FSpotExponent;
  Light.SpotCutOff := FSpotCutOff;
  Light.ConstAttenuation := FConstAttenuation;
  Light.LinearAttenuation := FLinearAttenuation;
  Light.QuadraticAttenuation := FQuadraticAttenuation;
  Light.Shining := FShining;
  Light.Ambient.Color := Ambient;
  Light.Diffuse.Color := Diffuse;
  Light.Specular.Color := Specular;
  Light.LightStyle := FLightStyle;
end;

procedure TXLightSourceDataList.SetDefault(Data: TXLightSourceData);
begin
  Data.Position := VectorMake(0, 0, 0, 0);
  Data.SpotDirection := VectorMake(0, 0, -1, 0);
  Data.FSpotExponent := 0;
  Data.FSpotCutOff := 180;
  Data.FConstAttenuation := 1;
  Data.FLinearAttenuation := 0;
  Data.FQuadraticAttenuation := 0;
  Data.FShining := True;
  Data.Ambient := clrBlack;
  Data.Diffuse := clrWhite;
  Data.Specular := clrBlack;
  Data.FLightStyle := lsParallel;
end;

constructor TXLightSourceDataList.Create(ALightPatterns: TXLightPatterns);
begin
  FItems := TPersistentObjectList.Create;
  FMainIndex := 0;
  FShadowIndex := 0;
  FLensFlareIndex := -1;
  FMoonIndex := -1;
  FAttached := True;
  FOwner := ALightPatterns;
end;

destructor TXLightSourceDataList.Destroy;
begin
  Clear;
  FItems.Free;
  inherited Destroy;
end;

procedure TXLightSourceDataList.Assign(Source: TXLightSourceDataList);
var
  I: Integer;
  SourceData: TXLightSourceData;
begin
  if Source = nil then
    Exit;
  Clear;
  for I := 0 to Source.Count - 1 do
  begin
    SourceData := Source.Get(I);
    Add.Assign(SourceData);
  end;
  FMainIndex := Source.FMainIndex;
  FShadowIndex := Source.FShadowIndex;
  FLensFlareIndex := Source.FLensFlareIndex;
  FMoonIndex := Source.FMoonIndex;
  FAttached := Source.FAttached;
end;

function TXLightSourceDataList.Add: TXLightSourceData;
begin
  Result := TXLightSourceData.Create;
  SetDefault(Result);
  FItems.Add(Result);
end;

function TXLightSourceDataList.Count: Integer;
begin
  Result := FItems.Count;
end;

procedure TXLightSourceDataList.Clear;
begin
  FItems.Clean;
end;

function TXLightSourceDataList.Get(Index: Integer): TXLightSourceData;
begin
  Result := TXLightSourceData(FItems[Index]);
end;

procedure TXLightSourceDataList.AssignFrom;
var
  I: Integer;
  SourceLight: TOSWLightSource;
begin
  if FOwner = nil then
    Exit;
  Clear;
  for I := 0 to TXProject(FOwner.FProject).Environment.LightSourceManager.Count - 1 do
  begin
    SourceLight := TXProject(FOwner.FProject).Environment.LightSourceManager[I];
    Add.AssignFrom(SourceLight);
  end;
  FMainIndex := TXProject(FOwner.Project).Environment.LightSourceManager.MainIndex;
  FShadowIndex := TXProject(FOwner.Project).Environment.LightSourceManager.ShadowIndex;
  FLensFlareIndex := TXProject(FOwner.Project).Environment.LightSourceManager.LensFlareIndex;
  FMoonIndex := TXProject(FOwner.Project).Environment.LightSourceManager.MoonIndex;
  FAttached := TXProject(FOwner.Project).Environment.LightSourceManager.Attached;
end;

procedure TXLightSourceDataList.AssignTo;
var
  Manager: TXLightSourceManager;
  Data: TXLightSourceData;
  I: Integer;
begin
  if FOwner <> nil then
  begin
    Manager := TXProject(FOwner.Project).Environment.LightSourceManager;
    if Count <> Manager.Count then
    begin
      Manager.Clear;
      for I := 0 to Count - 1 do
        Manager.Add;
    end;
    for I := 0 to Count - 1 do
    begin
      Data := Get(I);
      Data.AssignTo(Manager[I]);
    end;
    Manager.MainIndex := FMainIndex;
    Manager.ShadowIndex := FShadowIndex;
    Manager.LensFlareIndex := FLensFlareIndex;
    Manager.MoonIndex := FMoonIndex;
    Manager.Attached := FAttached;
  end;
end;

procedure TXLightSourceDataList.GetBlendSourceData(var FromData, ToData: TXLightSourceData; FromIndex, ToIndex: Integer; ToList: TXLightSourceDataList);
begin
  if (FromIndex >= 0) and (FromIndex < Count) then
    FromData := Get(FromIndex)
  else if (ToIndex >= 0) and (ToIndex < ToList.Count) then
    FromData := ToList.Get(ToIndex)
  else
    FromData := nil;
  if (ToIndex >= 0) and (ToIndex < ToList.Count) then
    ToData := ToList.Get(ToIndex)
  else if (FromIndex >= 0) and (FromIndex < Count) then
    ToData := Get(FromIndex)
  else
    ToData := nil;
end;

procedure TXLightSourceDataList.DoBlendLightSource(Light: TOSWLightSource; FromData, ToData: TXLightSourceData; Value: Single);
begin
  if (Light = nil) or ((FromData = nil) and (ToData = nil)) then
    Exit;
  if FromData = nil then
  begin
    Light.Position.AsVector := ToData.Position;
    Light.SpotDirection.AsVector := ToData.SpotDirection;
    Light.SpotExponent := ToData.FSpotExponent;
    Light.SpotCutOff := ToData.FSpotCutOff;
    Light.ConstAttenuation := ToData.FConstAttenuation;
    Light.LinearAttenuation := ToData.FLinearAttenuation;
    Light.QuadraticAttenuation := ToData.FQuadraticAttenuation;
    Light.Shining := ToData.FShining;
    Light.Ambient.Color := ToData.Ambient;
    Light.Diffuse.Color := ToData.Diffuse;
    Light.Specular.Color := ToData.Specular;
    Light.LightStyle := ToData.FLightStyle;
  end
  else if ToData = nil then
  begin
    Light.Position.AsVector := FromData.Position;
    Light.SpotDirection.AsVector := FromData.SpotDirection;
    Light.SpotExponent := FromData.FSpotExponent;
    Light.SpotCutOff := FromData.FSpotCutOff;
    Light.ConstAttenuation := FromData.FConstAttenuation;
    Light.LinearAttenuation := FromData.FLinearAttenuation;
    Light.QuadraticAttenuation := FromData.FQuadraticAttenuation;
    Light.Shining := FromData.FShining;
    Light.Ambient.Color := FromData.Ambient;
    Light.Diffuse.Color := FromData.Diffuse;
    Light.Specular.Color := FromData.Specular;
    Light.LightStyle := FromData.FLightStyle;
  end
  else
  begin
    Light.Position.AsVector := VectorLerp(FromData.Position, ToData.Position, Value);
    Light.SpotDirection.AsVector := VectorLerp(FromData.SpotDirection, ToData.SpotDirection, Value);
    Light.SpotExponent := Lerp(FromData.FSpotExponent, ToData.FSpotExponent, Value);
    Light.SpotCutOff := Lerp(FromData.FSpotCutOff, ToData.FSpotCutOff, Value);
    Light.ConstAttenuation := Lerp(FromData.FConstAttenuation, ToData.FConstAttenuation, Value);
    Light.LinearAttenuation := Lerp(FromData.FLinearAttenuation, ToData.FLinearAttenuation, Value);
    Light.QuadraticAttenuation := Lerp(FromData.FQuadraticAttenuation, ToData.FQuadraticAttenuation, Value);
    Light.Shining := OSWGeometry.Round(Lerp(Byte(FromData.FShining), Byte(ToData.FShining), Value)) = 1;
    Light.Ambient.Color := VectorLerp(FromData.Ambient, ToData.Ambient, Value);
    Light.Diffuse.Color := VectorLerp(FromData.Diffuse, ToData.Diffuse, Value);
    Light.Specular.Color := VectorLerp(FromData.Specular, ToData.Specular, Value);
    if Value > 0.5 then
      Light.LightStyle := ToData.FLightStyle
    else
      Light.LightStyle := FromData.FLightStyle;
  end;
end;

procedure TXLightSourceDataList.DoBlend(Target: TXLightSourceDataList; Value: Single);
var
  Manager: TXLightSourceManager;
  FromData, ToData: TXLightSourceData;
begin
  if FOwner = nil then
    Exit;
  if Target.Count <= 0 then
    Exit;
  Manager := TXProject(FOwner.FProject).Environment.LightSourceManager;
  if (Value > 0.5) or (Count = 0) then
  begin
    if Manager.Count <> Target.Count then
      Target.AssignTo;
    Manager.MainIndex := Target.MainIndex;
    Manager.ShadowIndex := Target.ShadowIndex;
    Manager.LensFlareIndex := Target.LensFlareIndex;
    Manager.MoonIndex := Target.MoonIndex;
    Manager.Attached := Target.Attached;
  end
  else
  begin
    if Manager.Count <> Count then
      AssignTo;
    Manager.MainIndex := MainIndex;
    Manager.ShadowIndex := ShadowIndex;
    Manager.LensFlareIndex := LensFlareIndex;
    Manager.MoonIndex := MoonIndex;
    Manager.Attached := Attached;
  end;
  GetBlendSourceData(FromData, ToData, FMainIndex, Target.FMainIndex, Target);
  DoBlendLightSource(Manager.MainLight, FromData, ToData, Value);
  GetBlendSourceData(FromData, ToData, FShadowIndex, Target.FShadowIndex, Target);
  DoBlendLightSource(Manager.ShadowLight, FromData, ToData, Value);
  GetBlendSourceData(FromData, ToData, FLensFlareIndex, Target.FLensFlareIndex, Target);
  DoBlendLightSource(Manager.LensFlareLight, FromData, ToData, Value);
  GetBlendSourceData(FromData, ToData, FMoonIndex, Target.FMoonIndex, Target);
  DoBlendLightSource(Manager.MoonLight, FromData, ToData, Value);
end;

procedure TXLightSourceDataList.LoadFromStruct(Node: TOSWParserStruct);
var
  I: Integer;
  LightsStruct, LightStruct: TOSWParserStruct;
  Data: TXLightSourceData;
begin
  if Node = nil then
    Exit;
  Clear;
  LightsStruct := Node.Child['lights'];
  if LightsStruct <> nil then
  begin
    for I := 0 to LightsStruct.Count - 1 do
    begin
      LightStruct := LightsStruct.ChildByIndex[I];
      Data := Add;
      Data.Position := LightStruct.ReadAsVector('Position', Data.Position);
      Data.SpotDirection := LightStruct.ReadAsVector('SpotDirection', Data.SpotDirection);
      Data.FSpotExponent := LightStruct.ReadAsSingle('SpotExponent', Data.FSpotExponent);
      Data.FSpotCutOff := LightStruct.ReadAsSingle('SpotCutOff', Data.FSpotCutOff);
      Data.FConstAttenuation := LightStruct.ReadAsSingle('ConstAttenuation', Data.FConstAttenuation);
      Data.FLinearAttenuation := LightStruct.ReadAsSingle('LinearAttenuation', Data.FLinearAttenuation);
      Data.FQuadraticAttenuation := LightStruct.ReadAsSingle('QuadraticAttenuation', Data.FQuadraticAttenuation);
      Data.FShining := LightStruct.ReadAsBoolean('Shining', Data.FShining);
      Data.Ambient := LightStruct.ReadAsVector('Ambient', Data.Ambient);
      Data.Diffuse := LightStruct.ReadAsVector('Diffuse', Data.Diffuse);
      Data.Specular := LightStruct.ReadAsVector('Specular', Data.Specular);
      Data.FLightStyle := TLightStyle(GetEnumByName(ctLightStyle,
        LightStruct.ReadAsString('LightStyle', ctLightStyle[Data.LightStyle]), Ord(Data.LightStyle)));
    end;
  end;
  FMainIndex := Node.ReadAsInteger('MainIndex', FMainIndex);
  FShadowIndex := Node.ReadAsInteger('ShadowIndex', FShadowIndex);
  FLensFlareIndex := Node.ReadAsInteger('LensFlareIndex', FLensFlareIndex);
  FMoonIndex := Node.ReadAsInteger('MoonIndex', FMoonIndex);
  FAttached := Node.ReadAsBoolean('Attached', FAttached);
end;

procedure TXLightSourceDataList.SaveToStruct(AParserStruct: TOSWParserStruct);
var
  I: Integer;
  LightsStruct, LightStruct: TOSWParserStruct;
  Data: TXLightSourceData;
begin
  if AParserStruct <> nil then
  begin
    LightsStruct := AParserStruct.AddChild('lights');
    for I := 0 to Count - 1 do
    begin
      Data := Get(I);
      LightStruct := LightsStruct.AddChild('*');
      LightStruct.WriteAsVector('Position', Data.Position);
      LightStruct.WriteAsVector('SpotDirection', Data.SpotDirection);
      LightStruct.WriteAsSingle('SpotExponent', Data.SpotExponent);
      LightStruct.WriteAsSingle('SpotCutOff', Data.SpotCutOff);
      LightStruct.WriteAsSingle('ConstAttenuation', Data.ConstAttenuation);
      LightStruct.WriteAsSingle('LinearAttenuation', Data.LinearAttenuation);
      LightStruct.WriteAsSingle('QuadraticAttenuation', Data.QuadraticAttenuation);
      LightStruct.WriteAsBoolean('Shining', Data.Shining);
      LightStruct.WriteAsVector('Ambient', Data.Ambient);
      LightStruct.WriteAsVector('Diffuse', Data.Diffuse);
      LightStruct.WriteAsVector('Specular', Data.Specular);
      LightStruct.WriteAsString('LightStyle', ctLightStyle[Data.LightStyle]);
    end;
    AParserStruct.WriteAsInteger('MainIndex', FMainIndex);
    AParserStruct.WriteAsInteger('ShadowIndex', FShadowIndex);
    AParserStruct.WriteAsInteger('LensFlareIndex', FLensFlareIndex);
    AParserStruct.WriteAsInteger('MoonIndex', FMoonIndex);
    AParserStruct.WriteAsBoolean('Attached', FAttached);
  end;
end;

constructor TXLensFlareData.Create;
begin
  FLensFlare := nil;
  FTexturedLensFlare := nil;
  FFileName := '';
end;

destructor TXLensFlareData.Destroy;
begin
  FLensFlare.Free;
  FTexturedLensFlare.Free;
  inherited Destroy;
end;

function TXLensFlareData.IsLoaded: Boolean;
begin
  Result := FLensFlare <> nil;
end;

procedure TXLensFlareData.LoadFromFile(const AFileName: string);
var
  Stream: TStream;
begin
  if FileStreamExists(AFileName) then
  begin
    Stream := CreateFileStream(AFileName);
    try
      LoadFromStream(Stream);
      FFileName := AFileName;
    finally
      Stream.Free;
    end;
  end;
end;

procedure TXLensFlareData.LoadFromStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  ParserStruct, ElementStruct: TOSWParserStruct;
  Elements: TFlareElements;
  Textured: Boolean;
begin
  Parser := TOSWParserEx.Create;
  Parser.LoadFromStream(Stream);
  ParserStruct := Parser.Section[0];
  if FLensFlare = nil then
    FLensFlare := TOSWLensFlare.Create(nil);
  if FTexturedLensFlare = nil then
    FTexturedLensFlare := TOSWTextureLensFlare.Create(nil);
  if ParserStruct <> nil then
  begin
    FLensFlare.Size := ParserStruct.ReadAsInteger('size', 50);
    FLensFlare.Seed := ParserStruct.ReadAsInteger('seed', 50);
    FLensFlare.Squeeze := ParserStruct.ReadAsSingle('squeeze', 1);
    FLensFlare.NumStreaks := ParserStruct.ReadAsInteger('numstreaks', 4);
    FLensFlare.StreakWidth := ParserStruct.ReadAsSingle('streakwidth', 1);
    FLensFlare.StreakAngle := ParserStruct.ReadAsSingle('streakangle', 0);
    FLensFlare.NumSecs := ParserStruct.ReadAsInteger('numsecs', 4);
    FLensFlare.Resolution := ParserStruct.ReadAsInteger('resolution', 640);
    FLensFlare.AutoZTest := ParserStruct.ReadAsBoolean('autoztest', True);
    FLensFlare.FlareIsNotOccluded := ParserStruct.ReadAsBoolean('flareisnotoccluded', True);
    Elements := [];
    ElementStruct := ParserStruct.Child['flareelement'];
    if ElementStruct <> nil then
    begin
      if ElementStruct.ReadAsBoolean('feGlow', False) then
        Elements := Elements + [feGlow];
      if ElementStruct.ReadAsBoolean('feRing', False) then
        Elements := Elements + [feRing];
      if ElementStruct.ReadAsBoolean('feStreaks', False) then
        Elements := Elements + [feStreaks];
      if ElementStruct.ReadAsBoolean('feRays', False) then
        Elements := Elements + [feRays];
      if ElementStruct.ReadAsBoolean('feSecondaries', False) then
        Elements := Elements + [feSecondaries];
    end;
    FLensFlare.Elements := Elements;
    FLensFlare.Dynamic := ParserStruct.ReadAsBoolean('dynamic', True);
    FLensFlare.Visible := ParserStruct.ReadAsBoolean('visible', True);
    FLensFlare.GlowGradient.LoadFromStruct(ParserStruct.Child['glowgradient']);
    FLensFlare.RingGradient.LoadFromStruct(ParserStruct.Child['ringgradient']);
    FLensFlare.StreaksGradient.LoadFromStruct(ParserStruct.Child['streaksgradient']);
    FLensFlare.RaysGradient.LoadFromStruct(ParserStruct.Child['raysgradient']);
    FLensFlare.SecondariesGradient.LoadFromStruct(ParserStruct.Child['secondariesgradient']);

    FTexturedLensFlare.Size := ParserStruct.ReadAsInteger('texturedsize', 50);
    FTexturedLensFlare.Seed := ParserStruct.ReadAsInteger('texturedseed', 50);
    FTexturedLensFlare.NumSecs := ParserStruct.ReadAsInteger('texturednumsecs', 4);
    FTexturedLensFlare.AutoZTest := ParserStruct.ReadAsBoolean('texturedautoztest', True);
    FTexturedLensFlare.Visible := ParserStruct.ReadAsBoolean('texturedvisible', True);
    FTexturedLensFlare.ImgGlow.LoadFromStruct(ParserStruct.Child['imgglow']);
    FTexturedLensFlare.ImgGlowSec.LoadFromStruct(ParserStruct.Child['imgglowsec']);
    FTexturedLensFlare.ImgRays.LoadFromStruct(ParserStruct.Child['imgrays']);
    FTexturedLensFlare.ImgSecondaries.LoadFromStruct(ParserStruct.Child['imgsecondaries']);
    FTexturedLensFlare.ImgSec0.LoadFromStruct(ParserStruct.Child['imgsec0']);
    FTexturedLensFlare.ImgSec1.LoadFromStruct(ParserStruct.Child['imgsec1']);
    FTexturedLensFlare.ImgSec2.LoadFromStruct(ParserStruct.Child['imgsec2']);
    FTexturedLensFlare.ImgSec3.LoadFromStruct(ParserStruct.Child['imgsec3']);
    FTexturedLensFlare.ImgSec4.LoadFromStruct(ParserStruct.Child['imgsec4']);
    FTexturedLensFlare.ImgSec5.LoadFromStruct(ParserStruct.Child['imgsec5']);
    FTexturedLensFlare.GlowScaleX := ParserStruct.ReadAsSingle('GlowScaleX', 1);
    FTexturedLensFlare.GlowScaleY := ParserStruct.ReadAsSingle('GlowScaleY', 1);
    FTexturedLensFlare.GlowSecScaleX := ParserStruct.ReadAsSingle('GlowSecScaleX', 1);
    FTexturedLensFlare.GlowSecScaleY := ParserStruct.ReadAsSingle('GlowSecScaleY', 1);
    FTexturedLensFlare.RaysScaleX := ParserStruct.ReadAsSingle('RaysScaleX', 1);
    FTexturedLensFlare.RaysScaleY := ParserStruct.ReadAsSingle('RaysScaleY', 1);
    FTexturedLensFlare.RingScaleX := ParserStruct.ReadAsSingle('RingScaleX', 1);
    FTexturedLensFlare.RingScaleY := ParserStruct.ReadAsSingle('RingScaleY', 1);
    FTexturedLensFlare.RingMulX := ParserStruct.ReadAsSingle('RingMulX', 1.1);
    FTexturedLensFlare.RingMulY := ParserStruct.ReadAsSingle('RingMulY', 1.1);
    FTexturedLensFlare.SecondariesScaleX := ParserStruct.ReadAsSingle('SecondariesScaleX', 1);
    FTexturedLensFlare.SecondariesScaleY := ParserStruct.ReadAsSingle('SecondariesScaleY', 1);
    FTexturedLensFlare.Sec0ScaleX := ParserStruct.ReadAsSingle('Sec0ScaleX', 1);
    FTexturedLensFlare.Sec0ScaleY := ParserStruct.ReadAsSingle('Sec0ScaleY', 1);
    FTexturedLensFlare.Sec0MulX := ParserStruct.ReadAsSingle('Sec0MulX', 1.15);
    FTexturedLensFlare.Sec0MulY := ParserStruct.ReadAsSingle('Sec0MulY', 1.15);
    FTexturedLensFlare.Sec1ScaleX := ParserStruct.ReadAsSingle('Sec1ScaleX', 1);
    FTexturedLensFlare.Sec1ScaleY := ParserStruct.ReadAsSingle('Sec1ScaleY', 1);
    FTexturedLensFlare.Sec1MulX := ParserStruct.ReadAsSingle('Sec1MulX', 1.2);
    FTexturedLensFlare.Sec1MulY := ParserStruct.ReadAsSingle('Sec1MulY', 1.2);
    FTexturedLensFlare.Sec2ScaleX := ParserStruct.ReadAsSingle('Sec2ScaleX', 1);
    FTexturedLensFlare.Sec2ScaleY := ParserStruct.ReadAsSingle('Sec2ScaleY', 1);
    FTexturedLensFlare.Sec2MulX := ParserStruct.ReadAsSingle('Sec2MulX', 1.25);
    FTexturedLensFlare.Sec2MulY := ParserStruct.ReadAsSingle('Sec2MulY', 1.25);
    FTexturedLensFlare.Sec3ScaleX := ParserStruct.ReadAsSingle('Sec3ScaleX', 1);
    FTexturedLensFlare.Sec3ScaleY := ParserStruct.ReadAsSingle('Sec3ScaleY', 1);
    FTexturedLensFlare.Sec3MulX := ParserStruct.ReadAsSingle('Sec3MulX', 1.3);
    FTexturedLensFlare.Sec3MulY := ParserStruct.ReadAsSingle('Sec3MulY', 1.3);
    FTexturedLensFlare.Sec4ScaleX := ParserStruct.ReadAsSingle('Sec4ScaleX', 1);
    FTexturedLensFlare.Sec4ScaleY := ParserStruct.ReadAsSingle('Sec4ScaleY', 1);
    FTexturedLensFlare.Sec4MulX := ParserStruct.ReadAsSingle('Sec4MulX', 1.35);
    FTexturedLensFlare.Sec4MulY := ParserStruct.ReadAsSingle('Sec4MulY', 1.35);
    FTexturedLensFlare.Sec5ScaleX := ParserStruct.ReadAsSingle('Sec5ScaleX', 1);
    FTexturedLensFlare.Sec5ScaleY := ParserStruct.ReadAsSingle('Sec5ScaleY', 1);
    FTexturedLensFlare.Sec5MulX := ParserStruct.ReadAsSingle('Sec5MulX', 1.4);
    FTexturedLensFlare.Sec5MulY := ParserStruct.ReadAsSingle('Sec5MulY', 1.4);
    FTexturedLensFlare.InterpTime := ParserStruct.ReadAsInteger('InterpolationTime', 300);
    FTexturedLensFlare.OffsetX := ParserStruct.ReadAsSingle('OffsetX', 0);
    FTexturedLensFlare.OffsetY := ParserStruct.ReadAsSingle('OffsetY', 0);
    Textured := ParserStruct.ReadAsBoolean('lensflaretextured', True);
    FTexturedLensFlare.Visible := Textured;
    FLensFlare.Visible := not Textured;
  end;
  Parser.Free;
end;

constructor TXLensFlareDataList.Create;
begin
  FItems := TPersistentObjectList.Create;
end;

destructor TXLensFlareDataList.Destroy;
begin
  Clear;
  FItems.Destroy;
  inherited Destroy;
end;

function TXLensFlareDataList.Add: TXLensFlareData;
begin
  Result := TXLensFlareData.Create;
  FItems.Add(Result);
end;

procedure TXLensFlareDataList.Clear;
begin
  FItems.Clean;
end;

function TXLensFlareDataList.IndexOf(const AFileName: string): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to FItems.Count - 1 do
    if SameText(AFileName, TXLensFlareData(FItems.List[I]).FFileName) then
    begin
      Result := I;
      Exit;
    end;
end;

function TXLensFlareDataList.Get(const AFileName: string): TXLensFlareData;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to FItems.Count - 1 do
    if SameText(AFileName, TXLensFlareData(FItems.List[I]).FFileName) then
    begin
      Result := TXLensFlareData(FItems.List[I]);
      Exit;
    end;
end;

function TXLensFlareDataList.GetOrCreate(const AFileName: string): TXLensFlareData;
var
  I: Integer;
begin
  I := IndexOf(AFileName);
  if I = -1 then
  begin
    Result := Add;
    Result.FFileName := AFileName;
  end
  else
    Result := TXLensFlareData(FItems.List[I]);
end;

constructor TXLightPattern.Create(Collection: TCollection);
begin
  inherited Create(Collection);
  FID := '';
  FHDRIndex := -1;
  FColorTableIndex := -1;
  FSkyDome := '';
  FLensFlareFile := '';
  FLightSourceDataList := TXLightSourceDataList.Create(TXLightPatterns(Collection));
  FSkyVisible := True;
  FSkyActive := True;
  FSkyUpStartAngle := 0;
  FSkyUpStopAngle := 90;
  SkyUpStartColor := clrWhite;
  SkyUpStopColor := clrBlue;
  FSkyUpSlices := 16;
  FSkyUpStacks := 4;
  FSkyUpStartAngleUV := 256;
  FSkyUpStopAngleUV := 90;
  FSkyDownStartAngle := -35;
  FSkyDownStopAngle := 0;
  SkyDownStartColor := clrBlue;
  SkyDownStopColor := clrWhite;
  FSkyDownSlices := 16;
  FSkyDownStacks := 4;
  FSkyDownStartAngleUV := 270;
  FSkyDownStopAngleUV := 256;
  FSkyStarsVisible := True;
  FSkyStarsActive := True;
  FSkyStarsTwinkle := True;
  FSkyStarsRadius := 1;
  FSkyStarsMaxStarsCount := 1000;
  FSkyStarsStartHour := 21;
  FSkyStarsEndHour := 7;
  SkyScaleFactor := AffineVectorMake(1, 0.8, 1);
  FSkyFocalLength := 0;
  FSkySceneScaleX := 0;
  FSkySceneScaleY := 0;
  FDateTimeYear := 0;
  FDateTimeMonth := 0;
  FDateTimeDay := 0;
  FDateTimeHour := 0;
  FDateTimeMinute := 0;
  FDateTimeSecond := 0;
  FDateTimeEnable := False;
  FCloudsBlockHorizon := 0;
  FCloudsBlockHeight := 0;
  FCloudsBlockSpeedFactor := 0;
  FCloudsBlockFogDensity := 0;
  FCloudsBlockVisible := False;
  FCloudsBlockActive := False;
  FAirActive := False;
  FAirWeather := 0;
  FAirWeatherTarget := 0;
  FAirWeatherIntervalTarget := 0;
  FAirWeatherRandom := False;
  FAirWeatherRandomStart := 0;
  FAirWeatherRandomEnd := 0;
  FAirWindRandom := False;
  AirWindVector := VectorMake(0, 0, 0, 0);
  AirWindVectorTarget := VectorMake(0, 0, 0, 0);
  FAirWindIntervalTarget := 0;
end;

destructor TXLightPattern.Destroy;
begin
  FLightSourceDataList.Free;
  inherited Destroy;
end;

procedure TXLightPattern.Assign(Source: TPersistent);
begin
  if Source is TXLightPattern then
  begin
    FID := TXLightPattern(Source).FID;
    FHDRIndex := TXLightPattern(Source).FHDRIndex;
    FColorTableIndex := TXLightPattern(Source).FColorTableIndex;
    FSkyDome := TXLightPattern(Source).FSkyDome;
    FLensFlareFile := TXLightPattern(Source).FLensFlareFile;
    FLightSourceDataList.Assign(TXLightPattern(Source).FLightSourceDataList);
    FSkyVisible := TXLightPattern(Source).FSkyVisible;
    FSkyActive := TXLightPattern(Source).FSkyActive;
    FSkyUpStartAngle := TXLightPattern(Source).FSkyUpStartAngle;
    FSkyUpStopAngle := TXLightPattern(Source).FSkyUpStopAngle;
    SkyUpStartColor := TXLightPattern(Source).SkyUpStartColor;
    SkyUpStopColor := TXLightPattern(Source).SkyUpStopColor;
    FSkyUpSlices := TXLightPattern(Source).FSkyUpSlices;
    FSkyUpStacks := TXLightPattern(Source).FSkyUpStacks;
    FSkyUpStartAngleUV := TXLightPattern(Source).FSkyUpStartAngleUV;
    FSkyUpStopAngleUV := TXLightPattern(Source).FSkyUpStopAngleUV;
    FSkyDownStartAngle := TXLightPattern(Source).FSkyDownStartAngle;
    FSkyDownStopAngle := TXLightPattern(Source).FSkyDownStopAngle;
    SkyDownStartColor := TXLightPattern(Source).SkyDownStartColor;
    SkyDownStopColor := TXLightPattern(Source).SkyDownStopColor;
    FSkyDownSlices := TXLightPattern(Source).FSkyDownSlices;
    FSkyDownStacks := TXLightPattern(Source).FSkyDownStacks;
    FSkyDownStartAngleUV := TXLightPattern(Source).FSkyDownStartAngleUV;
    FSkyDownStopAngleUV := TXLightPattern(Source).FSkyDownStopAngleUV;
    FSkyStarsVisible := TXLightPattern(Source).FSkyStarsVisible;
    FSkyStarsActive := TXLightPattern(Source).FSkyStarsActive;
    FSkyStarsTwinkle := TXLightPattern(Source).FSkyStarsTwinkle;
    FSkyStarsRadius := TXLightPattern(Source).FSkyStarsRadius;
    FSkyStarsMaxStarsCount := TXLightPattern(Source).FSkyStarsMaxStarsCount;
    FSkyStarsStartHour := TXLightPattern(Source).FSkyStarsStartHour;
    FSkyStarsEndHour := TXLightPattern(Source).FSkyStarsEndHour;
    SkyScaleFactor := TXLightPattern(Source).SkyScaleFactor;
    FSkyFocalLength := TXLightPattern(Source).FSkyFocalLength;
    FSkySceneScaleX := TXLightPattern(Source).FSkySceneScaleX;
    FSkySceneScaleY := TXLightPattern(Source).FSkySceneScaleY;
    FDateTimeYear := TXLightPattern(Source).FDateTimeYear;
    FDateTimeMonth := TXLightPattern(Source).FDateTimeMonth;
    FDateTimeDay := TXLightPattern(Source).FDateTimeDay;
    FDateTimeHour := TXLightPattern(Source).FDateTimeHour;
    FDateTimeMinute := TXLightPattern(Source).FDateTimeMinute;
    FDateTimeSecond := TXLightPattern(Source).FDateTimeSecond;
    FDateTimeEnable := TXLightPattern(Source).FDateTimeEnable;
    FCloudsBlockHorizon := TXLightPattern(Source).FCloudsBlockHorizon;
    FCloudsBlockHeight := TXLightPattern(Source).FCloudsBlockHeight;
    FCloudsBlockSpeedFactor := TXLightPattern(Source).FCloudsBlockSpeedFactor;
    FCloudsBlockFogDensity := TXLightPattern(Source).FCloudsBlockFogDensity;
    FCloudsBlockVisible := TXLightPattern(Source).FCloudsBlockVisible;
    FCloudsBlockActive := TXLightPattern(Source).FCloudsBlockActive;
    FAirActive := TXLightPattern(Source).FAirActive;
    FAirWeather := TXLightPattern(Source).FAirWeather;
    FAirWeatherTarget := TXLightPattern(Source).FAirWeatherTarget;
    FAirWeatherIntervalTarget := TXLightPattern(Source).FAirWeatherIntervalTarget;
    FAirWeatherRandom := TXLightPattern(Source).FAirWeatherRandom;
    FAirWeatherRandomStart := TXLightPattern(Source).FAirWeatherRandomStart;
    FAirWeatherRandomEnd := TXLightPattern(Source).FAirWeatherRandomEnd;
    FAirWindRandom := TXLightPattern(Source).FAirWindRandom;
    AirWindVector := TXLightPattern(Source).AirWindVector;
    AirWindVectorTarget := TXLightPattern(Source).AirWindVectorTarget;
    FAirWindIntervalTarget := TXLightPattern(Source).FAirWindIntervalTarget;
  end;
end;

procedure TXLightPattern.LoadFromStruct(Node: TOSWParserStruct);
var
  Sky: TXSkyDome;
begin
  if Node = nil then
    Exit;
  FID := Node.ReadAsString('ID', '');
  FHDRIndex := Node.ReadAsInteger('HDRIndex', 0);
  FColorTableIndex := Node.ReadAsInteger('ColorTableIndex', 0);
  FSkyDome := Node.ReadAsString('SkyDome', '');
  FLensFlareFile := Node.ReadAsString('LensFlareFile', '');
  Sky := TXProject(TXLightPatterns(Collection).FProject).Environment.SkyDome;
  FLightSourceDataList.LoadFromStruct(Node.Child['LightSourceManager']);
  FSkyVisible := Node.ReadAsBoolean('SkyVisible', Sky.Visible);
  FSkyActive := Node.ReadAsBoolean('SkyActive', Sky.Active);
  FSkyUpStartAngle := Node.ReadAsSingle('SkyUpStartAngle', Sky.UpSkyDomeBand.StartAngle);
  FSkyUpStopAngle := Node.ReadAsSingle('SkyUpStopAngle', Sky.UpSkyDomeBand.StopAngle);
  SkyUpStartColor := Node.ReadAsVector('SkyUpStartColor', Sky.UpSkyDomeBand.StartColor.Color);
  SkyUpStopColor := Node.ReadAsVector('SkyUpStopColor', Sky.UpSkyDomeBand.StopColor.Color);
  FSkyUpSlices := Node.ReadAsInteger('SkyUpSlices', Sky.UpSkyDomeBand.Slices);
  FSkyUpStacks := Node.ReadAsInteger('SkyUpStacks', Sky.UpSkyDomeBand.Stacks);
  FSkyUpStartAngleUV := Node.ReadAsSingle('SkyUpStartAngleUV', Sky.UpSkyDomeBand.StartAngleUV);
  FSkyUpStopAngleUV := Node.ReadAsSingle('SkyUpStopAngleUV', Sky.UpSkyDomeBand.StopAngleUV);
  FSkyDownStartAngle := Node.ReadAsSingle('SkyDownStartAngle', Sky.DownSkyDomeBand.StartAngle);
  FSkyDownStopAngle := Node.ReadAsSingle('SkyDownStopAngle', Sky.DownSkyDomeBand.StopAngle);
  SkyDownStartColor := Node.ReadAsVector('SkyDownStartColor', Sky.DownSkyDomeBand.StartColor.Color);
  SkyDownStopColor := Node.ReadAsVector('SkyDownStopColor', Sky.DownSkyDomeBand.StopColor.Color);
  FSkyDownSlices := Node.ReadAsInteger('SkyDownSlices', Sky.DownSkyDomeBand.Slices);
  FSkyDownStacks := Node.ReadAsInteger('SkyDownStacks', Sky.DownSkyDomeBand.Stacks);
  FSkyDownStartAngleUV := Node.ReadAsSingle('SkyDownStartAngleUV', Sky.DownSkyDomeBand.StartAngleUV);
  FSkyDownStopAngleUV := Node.ReadAsSingle('SkyDownStopAngleUV', Sky.DownSkyDomeBand.StopAngleUV);
  FSkyStarsVisible := Node.ReadAsBoolean('SkyStarsVisible', Sky.Stars.Visible);
  FSkyStarsActive := Node.ReadAsBoolean('SkyStarsActive', Sky.Stars.Active);
  FSkyStarsTwinkle := Node.ReadAsBoolean('SkyStarsTwinkle', Sky.Stars.Twinkle);
  FSkyStarsRadius := Node.ReadAsSingle('SkyStarsRadius', Sky.Stars.Radius);
  FSkyStarsMaxStarsCount := Node.ReadAsInteger('SkyStarsMaxStarsCount', Sky.Stars.MaxStarsCount);
  FSkyStarsStartHour := Node.ReadAsInteger('SkyStarsStartHour', Sky.Stars.StartHour);
  FSkyStarsEndHour := Node.ReadAsInteger('SkyStarsEndHour', Sky.Stars.EndHour);
  SkyScaleFactor := Node.ReadAsAffineVector('SkyScaleFactor', Sky.ScaleFactor.AsAffineVector);
  FSkyFocalLength := Node.ReadAsSingle('SkyFocalLength', Sky.FocalLength);
  FSkySceneScaleX := Node.ReadAsSingle('SkySceneScaleX', Sky.SceneScaleX);
  FSkySceneScaleY := Node.ReadAsSingle('SkySceneScaleY', Sky.SceneScaleY);
  FDateTimeYear := Node.ReadAsInteger('DateTimeYear', 0);
  FDateTimeMonth := Node.ReadAsInteger('DateTimeMonth', 0);
  FDateTimeDay := Node.ReadAsInteger('DateTimeDay', 0);
  FDateTimeHour := Node.ReadAsInteger('DateTimeHour', 0);
  FDateTimeMinute := Node.ReadAsInteger('DateTimeMinute', 0);
  FDateTimeSecond := Node.ReadAsInteger('DateTimeSecond', 0);
  FDateTimeEnable := Node.ReadAsBoolean('DateTimeEnable', False);
  FCloudsBlockHorizon := Node.ReadAsSingle('CloudsBlockHorizon', 0);
  FCloudsBlockHeight := Node.ReadAsSingle('CloudsBlockHeight', 0);
  FCloudsBlockSpeedFactor := Node.ReadAsSingle('CloudsBlockSpeedFactor', 0);
  FCloudsBlockFogDensity := Node.ReadAsSingle('CloudsBlockFogDensity', 0);
  FCloudsBlockVisible := Node.ReadAsBoolean('CloudsBlockVisible', False);
  FCloudsBlockActive := Node.ReadAsBoolean('CloudsBlockActive', False);
  FAirActive := Node.ReadAsBoolean('AirActive', False);
  FAirWeather := Node.ReadAsInteger('AirWeather', 0);
  FAirWeatherTarget := Node.ReadAsInteger('AirWeatherTarget', 0);
  FAirWeatherIntervalTarget := Node.ReadAsInteger('AirWeatherIntervalTarget', 0);
  FAirWeatherRandom := Node.ReadAsBoolean('AirWeatherRandom', False);
  FAirWeatherRandomStart := Node.ReadAsInteger('AirWeatherRandomStart', 0);
  FAirWeatherRandomEnd := Node.ReadAsInteger('AirWeatherRandomEnd', 0);
  FAirWindRandom := Node.ReadAsBoolean('AirWindRandom', False);
  AirWindVector := Node.ReadAsVector('AirWindVector', VectorMake(0, 0, 0, 0));
  AirWindVectorTarget := Node.ReadAsVector('AirWindVectorTarget', VectorMake(0, 0, 0, 0));
  FAirWindIntervalTarget := Node.ReadAsInteger('AirWindIntervalTarget', 0);
end;

procedure TXLightPattern.SaveToStruct(AParserStruct: TOSWParserStruct);
begin
  if AParserStruct <> nil then
  begin
    AParserStruct.WriteAsString('ID', FID);
    AParserStruct.WriteAsInteger('HDRIndex', FHDRIndex);
    AParserStruct.WriteAsInteger('ColorTableIndex', FColorTableIndex);
    AParserStruct.WriteAsString('SkyDome', FSkyDome);
    AParserStruct.WriteAsString('LensFlareFile', FLensFlareFile);
    FLightSourceDataList.SaveToStruct(AParserStruct.AddChild('LightSourceManager'));
    AParserStruct.WriteAsBoolean('SkyVisible', FSkyVisible);
    AParserStruct.WriteAsBoolean('SkyActive', FSkyActive);
    AParserStruct.WriteAsSingle('SkyUpStartAngle', FSkyUpStartAngle);
    AParserStruct.WriteAsSingle('SkyUpStopAngle', FSkyUpStopAngle);
    AParserStruct.WriteAsVector('SkyUpStartColor', SkyUpStartColor);
    AParserStruct.WriteAsVector('SkyUpStopColor', SkyUpStopColor);
    AParserStruct.WriteAsInteger('SkyUpSlices', FSkyUpSlices);
    AParserStruct.WriteAsInteger('SkyUpStacks', FSkyUpStacks);
    AParserStruct.WriteAsSingle('SkyUpStartAngleUV', FSkyUpStartAngleUV);
    AParserStruct.WriteAsSingle('SkyUpStopAngleUV', FSkyUpStopAngleUV);
    AParserStruct.WriteAsSingle('SkyDownStartAngle', FSkyDownStartAngle);
    AParserStruct.WriteAsSingle('SkyDownStopAngle', FSkyDownStopAngle);
    AParserStruct.WriteAsVector('SkyDownStartColor', SkyDownStartColor);
    AParserStruct.WriteAsVector('SkyDownStopColor', SkyDownStopColor);
    AParserStruct.WriteAsInteger('SkyDownSlices', FSkyDownSlices);
    AParserStruct.WriteAsInteger('SkyDownStacks', FSkyDownStacks);
    AParserStruct.WriteAsSingle('SkyDownStartAngleUV', FSkyDownStartAngleUV);
    AParserStruct.WriteAsSingle('SkyDownStopAngleUV', FSkyDownStopAngleUV);
    AParserStruct.WriteAsBoolean('SkyStarsVisible', FSkyStarsVisible);
    AParserStruct.WriteAsBoolean('SkyStarsActive', FSkyStarsActive);
    AParserStruct.WriteAsBoolean('SkyStarsTwinkle', FSkyStarsTwinkle);
    AParserStruct.WriteAsSingle('SkyStarsRadius', FSkyStarsRadius);
    AParserStruct.WriteAsInteger('SkyStarsMaxStarsCount', FSkyStarsMaxStarsCount);
    AParserStruct.WriteAsInteger('SkyStarsStartHour', FSkyStarsStartHour);
    AParserStruct.WriteAsInteger('SkyStarsEndHour', FSkyStarsEndHour);
    AParserStruct.WriteAsAffineVector('SkyScaleFactor', SkyScaleFactor);
    AParserStruct.WriteAsSingle('SkyFocalLength', FSkyFocalLength);
    AParserStruct.WriteAsSingle('SkySceneScaleX', FSkySceneScaleX);
    AParserStruct.WriteAsSingle('SkySceneScaleY', FSkySceneScaleY);
    AParserStruct.WriteAsInteger('DateTimeYear', FDateTimeYear);
    AParserStruct.WriteAsInteger('DateTimeMonth', FDateTimeMonth);
    AParserStruct.WriteAsInteger('DateTimeDay', FDateTimeDay);
    AParserStruct.WriteAsInteger('DateTimeHour', FDateTimeHour);
    AParserStruct.WriteAsInteger('DateTimeMinute', FDateTimeMinute);
    AParserStruct.WriteAsInteger('DateTimeSecond', FDateTimeSecond);
    AParserStruct.WriteAsBoolean('DateTimeEnable', FDateTimeEnable);
    AParserStruct.WriteAsSingle('CloudsBlockHorizon', FCloudsBlockHorizon);
    AParserStruct.WriteAsSingle('CloudsBlockHeight', FCloudsBlockHeight);
    AParserStruct.WriteAsSingle('CloudsBlockSpeedFactor', FCloudsBlockSpeedFactor);
    AParserStruct.WriteAsSingle('CloudsBlockFogDensity', FCloudsBlockFogDensity);
    AParserStruct.WriteAsBoolean('CloudsBlockVisible', FCloudsBlockVisible);
    AParserStruct.WriteAsBoolean('CloudsBlockActive', FCloudsBlockActive);
    AParserStruct.WriteAsBoolean('AirActive', FAirActive);
    AParserStruct.WriteAsInteger('AirWeather', FAirWeather);
    AParserStruct.WriteAsInteger('AirWeatherTarget', FAirWeatherTarget);
    AParserStruct.WriteAsInteger('AirWeatherIntervalTarget', FAirWeatherIntervalTarget);
    AParserStruct.WriteAsBoolean('AirWeatherRandom', FAirWeatherRandom);
    AParserStruct.WriteAsInteger('AirWeatherRandomStart', FAirWeatherRandomStart);
    AParserStruct.WriteAsInteger('AirWeatherRandomEnd', FAirWeatherRandomEnd);
    AParserStruct.WriteAsBoolean('AirWindRandom', FAirWindRandom);
    AParserStruct.WriteAsVector('AirWindVector', AirWindVector);
    AParserStruct.WriteAsVector('AirWindVectorTarget', AirWindVectorTarget);
    AParserStruct.WriteAsInteger('AirWindIntervalTarget', FAirWindIntervalTarget);
  end;
end;

procedure TXLightPattern.CurrentLightToPattern;
var
  AProject: TXProject;
begin
  AProject := TXProject(TXLightPatterns(Collection).Project);
  FHDRIndex := AProject.RenderTree.PHDR.Presets.CurrentHDRIndex;
  FColorTableIndex := AProject.Environment.ColorTableInterface.CurrTableInd;
  FSkyDome := AProject.Environment.SkyDome.Material.LibMaterialName;
  FLensFlareFile := AProject.Environment.LensFlareFileName;
  FLightSourceDataList.AssignFrom;
  FSkyVisible := AProject.Environment.SkyDome.Visible;
  FSkyActive := AProject.Environment.SkyDome.Active;
  FSkyUpStartAngle := AProject.Environment.SkyDome.UpSkyDomeBand.StartAngle;
  FSkyUpStopAngle := AProject.Environment.SkyDome.UpSkyDomeBand.StopAngle;
  SkyUpStartColor := AProject.Environment.SkyDome.UpSkyDomeBand.StartColor.Color;
  SkyUpStopColor := AProject.Environment.SkyDome.UpSkyDomeBand.StopColor.Color;
  FSkyUpSlices := AProject.Environment.SkyDome.UpSkyDomeBand.Slices;
  FSkyUpStacks := AProject.Environment.SkyDome.UpSkyDomeBand.Stacks;
  FSkyUpStartAngleUV := AProject.Environment.SkyDome.UpSkyDomeBand.StartAngleUV;
  FSkyUpStopAngleUV := AProject.Environment.SkyDome.UpSkyDomeBand.StopAngleUV;
  FSkyDownStartAngle := AProject.Environment.SkyDome.DownSkyDomeBand.StartAngle;
  FSkyDownStopAngle := AProject.Environment.SkyDome.DownSkyDomeBand.StopAngle;
  SkyDownStartColor := AProject.Environment.SkyDome.DownSkyDomeBand.StartColor.Color;
  SkyDownStopColor := AProject.Environment.SkyDome.DownSkyDomeBand.StopColor.Color;
  FSkyDownSlices := AProject.Environment.SkyDome.DownSkyDomeBand.Slices;
  FSkyDownStacks := AProject.Environment.SkyDome.DownSkyDomeBand.Stacks;
  FSkyDownStartAngleUV := AProject.Environment.SkyDome.DownSkyDomeBand.StartAngleUV;
  FSkyDownStopAngleUV := AProject.Environment.SkyDome.DownSkyDomeBand.StopAngleUV;
  FSkyStarsVisible := AProject.Environment.SkyDome.Stars.Visible;
  FSkyStarsActive := AProject.Environment.SkyDome.Stars.Active;
  FSkyStarsTwinkle := AProject.Environment.SkyDome.Stars.Twinkle;
  FSkyStarsRadius := AProject.Environment.SkyDome.Stars.Radius;
  FSkyStarsMaxStarsCount := AProject.Environment.SkyDome.Stars.MaxStarsCount;
  FSkyStarsStartHour := AProject.Environment.SkyDome.Stars.StartHour;
  FSkyStarsEndHour := AProject.Environment.SkyDome.Stars.EndHour;
  SkyScaleFactor := AProject.Environment.SkyDome.ScaleFactor.AsAffineVector;
  FSkyFocalLength := AProject.Environment.SkyDome.FocalLength;
  FSkySceneScaleX := AProject.Environment.SkyDome.SceneScaleX;
  FSkySceneScaleY := AProject.Environment.SkyDome.SceneScaleY;
  FDateTimeYear := AProject.Environment.DateTimeManager.Year;
  FDateTimeMonth := AProject.Environment.DateTimeManager.Month;
  FDateTimeDay := AProject.Environment.DateTimeManager.Day;
  FDateTimeHour := AProject.Environment.DateTimeManager.Hour;
  FDateTimeMinute := AProject.Environment.DateTimeManager.Minute;
  FDateTimeSecond := AProject.Environment.DateTimeManager.Second;
  FDateTimeEnable := AProject.Environment.DateTimeManager.Enabled;
  FCloudsBlockHorizon := AProject.Environment.CloudsBlock.Horizont;
  FCloudsBlockHeight := AProject.Environment.CloudsBlock.Height;
  FCloudsBlockSpeedFactor := AProject.Environment.CloudsBlock.SpeedFactor;
  FCloudsBlockFogDensity := AProject.Environment.CloudsBlock.FogDensity;
  FCloudsBlockVisible := AProject.Environment.CloudsBlock.Visible;
  FCloudsBlockActive := AProject.Environment.CloudsBlock.Active;
  FAirActive := AProject.Environment.Air.Active;
  FAirWeather := AProject.Environment.Air.Weather;
  FAirWeatherTarget := AProject.Environment.Air.WeatherTarget;
  FAirWeatherIntervalTarget := AProject.Environment.Air.WeatherIntervalTarget;
  FAirWeatherRandom := AProject.Environment.Air.WeatherRandom;
  FAirWeatherRandomStart := AProject.Environment.Air.WeatherRandomStart;
  FAirWeatherRandomEnd := AProject.Environment.Air.WeatherRandomEnd;
  FAirWindRandom := AProject.Environment.Air.WindRandom;
  AirWindVector := AProject.Environment.Air.WindVector;
  AirWindVectorTarget := AProject.Environment.Air.WindVectorTarget;
  FAirWindIntervalTarget := AProject.Environment.Air.WindIntervalTarget;
end;

constructor TXLightPatterns.Create;
begin
  inherited Create(TXLightPattern);
  FFileName := '';
  FProject := nil;
  FBlendToPatternIndex := -1;
  FBlendToPatternInterval := 10000;
  FBlendToPatternLerp := 0;
  FLensFlareDataList := TXLensFlareDataList.Create;
  FLightSourceDataList := TXLightSourceDataList.Create(Self);
end;

destructor TXLightPatterns.Destroy;
begin
  FLightSourceDataList.Free;
  FLensFlareDataList.Free;
  inherited Destroy;
end;

procedure TXLightPatterns.Assign(Source: TPersistent);
begin
  if Source is TXLightPatterns then
  begin
    FFileName := TXLightPatterns(Source).FFileName;
    FBlendToPatternIndex := TXLightPatterns(Source).FBlendToPatternIndex;
    FBlendToPatternInterval := TXLightPatterns(Source).FBlendToPatternInterval;
    FBlendToPatternLerp := TXLightPatterns(Source).FBlendToPatternLerp;
    inherited Assign(Source);
  end;
end;

function TXLightPatterns.AddLightPattern: TXLightPattern;
begin
  Result := TXLightPattern(Add);
end;

function TXLightPatterns.GetLightPatternByID(AID: string): TXLightPattern;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if SameText(GetLightPattern(I).FID, AID) then
    begin
      Result := GetLightPattern(I);
      Exit;
    end;
end;

function TXLightPatterns.GetLightPattern(Index: Integer): TXLightPattern;
begin
  if (Index >= 0) and (Index < Count) then
    Result := TXLightPattern(Items[Index])
  else
    Result := nil;
end;

procedure TXLightPatterns.LoadFromFile(const AFileName: string);
var
  Stream: TStream;
begin
  if FileStreamExists(AFileName) then
  begin
    Stream := CreateFileStream(AFileName);
    try
      LoadFromStream(Stream);
      FFileName := AFileName;
    finally
      Stream.Free;
    end;
  end;
end;

procedure TXLightPatterns.LoadFromStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  ParserStruct, PatternStruct: TOSWParserStruct;
  I: Integer;
  Pattern: TXLightPattern;
begin
  Parser := TOSWParserEx.Create;
  Parser.LoadFromStream(Stream);
  if Parser.Count = 0 then
    Exit;
  ParserStruct := Parser.Section[0].Child['LightPatterns'];
  if ParserStruct = nil then
    Exit;
  Clear;
  for I := 0 to ParserStruct.Count - 1 do
  begin
    Pattern := AddLightPattern;
    PatternStruct := ParserStruct.ChildByIndex[I];
    Pattern.LoadFromStruct(PatternStruct);
  end;
  Parser.Free;
end;

procedure TXLightPatterns.SaveToFile(const S: string);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(S, fmCreate);
  try
    SaveToStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXLightPatterns.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  ParserStruct, PatternStruct: TOSWParserStruct;
  I: Integer;
  Pattern: TXLightPattern;
begin
  Parser := TOSWParserEx.Create;
  ParserStruct := Parser.AddSection(nil, '', '', '').AddChild('LightPatterns');
  for I := 0 to Count - 1 do
  begin
    Pattern := LightPattern[I];
    PatternStruct := ParserStruct.AddChild('*');
    Pattern.SaveToStruct(PatternStruct);
  end;
  Parser.SaveToStream(Stream);
  Parser.Free;
end;

procedure TXLightPatterns.SetLightPattern(const AID: string);
begin
  SetLightPattern(GetLightPatternByID(AID));
end;

procedure TXLightPatterns.SetLightPattern(Index: Integer);
begin
  SetLightPattern(GetLightPattern(Index));
end;

procedure TXLightPatterns.SetLightPattern(Pattern: TXLightPattern);
var
  AProject: TXProject;
  LensFlareData: TXLensFlareData;
begin
  if Pattern <> nil then
  begin
    AProject := TXProject(FProject);
    AProject.RenderTree.PHDR.Presets.CurrentHDRIndex := Pattern.HDRIndex;
    AProject.Environment.ColorTableInterface.CurrTableInd := Pattern.ColorTableIndex;
    AProject.Environment.SkyDome.Material.LibMaterialName := Pattern.SkyDome;
    AProject.Environment.SkyDome.BlendLibMaterial := nil;
    AProject.Environment.SkyDome.BlendMode := False;
    if not SameText(AProject.Environment.LensFlareFileName, Pattern.LensFlareFile) then
    begin
      LensFlareData := FLensFlareDataList.Get(Pattern.LensFlareFile);
      if (LensFlareData <> nil) and LensFlareData.IsLoaded then
        AProject.Environment.LfAssignFrom(LensFlareData)
      else
        AProject.Environment.LfLoadFromFile(Pattern.LensFlareFile);
    end;
    if Pattern.LightSourceDataList.Count > 0 then
      Pattern.LightSourceDataList.AssignTo;
    AProject.Environment.SkyDome.Visible := Pattern.SkyVisible;
    AProject.Environment.SkyDome.Active := Pattern.SkyActive;
    AProject.Environment.SkyDome.UpSkyDomeBand.StartAngle := Pattern.SkyUpStartAngle;
    AProject.Environment.SkyDome.UpSkyDomeBand.StopAngle := Pattern.SkyUpStopAngle;
    AProject.Environment.SkyDome.UpSkyDomeBand.StartColor.Color := Pattern.SkyUpStartColor;
    AProject.Environment.SkyDome.UpSkyDomeBand.StopColor.Color := Pattern.SkyUpStopColor;
    AProject.Environment.SkyDome.UpSkyDomeBand.Slices := Pattern.SkyUpSlices;
    AProject.Environment.SkyDome.UpSkyDomeBand.Stacks := Pattern.SkyUpStacks;
    AProject.Environment.SkyDome.UpSkyDomeBand.StartAngleUV := Pattern.SkyUpStartAngleUV;
    AProject.Environment.SkyDome.UpSkyDomeBand.StopAngleUV := Pattern.SkyUpStopAngleUV;
    AProject.Environment.SkyDome.DownSkyDomeBand.StartAngle := Pattern.SkyDownStartAngle;
    AProject.Environment.SkyDome.DownSkyDomeBand.StopAngle := Pattern.SkyDownStopAngle;
    AProject.Environment.SkyDome.DownSkyDomeBand.StartColor.Color := Pattern.SkyDownStartColor;
    AProject.Environment.SkyDome.DownSkyDomeBand.StopColor.Color := Pattern.SkyDownStopColor;
    AProject.Environment.SkyDome.DownSkyDomeBand.Slices := Pattern.SkyDownSlices;
    AProject.Environment.SkyDome.DownSkyDomeBand.Stacks := Pattern.SkyDownStacks;
    AProject.Environment.SkyDome.DownSkyDomeBand.StartAngleUV := Pattern.SkyDownStartAngleUV;
    AProject.Environment.SkyDome.DownSkyDomeBand.StopAngleUV := Pattern.SkyDownStopAngleUV;
    AProject.Environment.SkyDome.Stars.Visible := Pattern.SkyStarsVisible;
    AProject.Environment.SkyDome.Stars.Active := Pattern.SkyStarsActive;
    AProject.Environment.SkyDome.Stars.Twinkle := Pattern.SkyStarsTwinkle;
    AProject.Environment.SkyDome.Stars.Radius := Pattern.SkyStarsRadius;
    AProject.Environment.SkyDome.Stars.MaxStarsCount := Pattern.SkyStarsMaxStarsCount;
    AProject.Environment.SkyDome.Stars.StartHour := Pattern.SkyStarsStartHour;
    AProject.Environment.SkyDome.Stars.EndHour := Pattern.SkyStarsEndHour;
    AProject.Environment.SkyDome.ScaleFactor.SetAsAffineVector(Pattern.SkyScaleFactor);
    AProject.Environment.SkyDome.FocalLength := Pattern.SkyFocalLength;
    AProject.Environment.SkyDome.SceneScaleX := Pattern.SkySceneScaleX;
    AProject.Environment.SkyDome.SceneScaleY := Pattern.SkySceneScaleY;
    AProject.Environment.DateTimeManager.Year := Pattern.DateTimeYear;
    AProject.Environment.DateTimeManager.Month := Pattern.DateTimeMonth;
    AProject.Environment.DateTimeManager.Day := Pattern.DateTimeDay;
    AProject.Environment.DateTimeManager.Hour := Pattern.DateTimeHour;
    AProject.Environment.DateTimeManager.Minute := Pattern.DateTimeMinute;
    AProject.Environment.DateTimeManager.Second := Pattern.DateTimeSecond;
    AProject.Environment.DateTimeManager.Enabled := Pattern.DateTimeEnable;
    AProject.Environment.CloudsBlock.Horizont := Pattern.CloudsBlockHorizon;
    AProject.Environment.CloudsBlock.Height := Pattern.CloudsBlockHeight;
    AProject.Environment.CloudsBlock.SpeedFactor := Pattern.CloudsBlockSpeedFactor;
    AProject.Environment.CloudsBlock.FogDensity := Pattern.CloudsBlockFogDensity;
    AProject.Environment.CloudsBlock.Visible := Pattern.CloudsBlockVisible;
    AProject.Environment.CloudsBlock.Active := Pattern.CloudsBlockActive;
    AProject.Environment.Air.Active := Pattern.AirActive;
    AProject.Environment.Air.Weather := Pattern.AirWeather;
    AProject.Environment.Air.WeatherTarget := Pattern.AirWeatherTarget;
    AProject.Environment.Air.WeatherIntervalTarget := Pattern.AirWeatherIntervalTarget;
    AProject.Environment.Air.WeatherRandom := Pattern.AirWeatherRandom;
    AProject.Environment.Air.WeatherRandomStart := Pattern.AirWeatherRandomStart;
    AProject.Environment.Air.WeatherRandomEnd := Pattern.AirWeatherRandomEnd;
    AProject.Environment.Air.WindRandom := Pattern.AirWindRandom;
    AProject.Environment.Air.WindVector := Pattern.AirWindVector;
    AProject.Environment.Air.WindVectorTarget := Pattern.AirWindVectorTarget;
    AProject.Environment.Air.WindIntervalTarget := Pattern.AirWindIntervalTarget;
  end;
end;

procedure TXLightPatterns.StartBlendToPattern(const AID: string);
var
  Pattern: TXLightPattern;
  Environment: TXEnvironment;
  CurrentData, NextData: TXLensFlareData;
begin
  if IsBlended then
    Exit;
  SetBlendToPatternID(AID);
  FBlendToPatternLerp := 0;
  Pattern := GetLightPattern(FBlendToPatternIndex);
  if Pattern = nil then
    Exit;
  Environment := TXProject(FProject).Environment;
  FLightSourceDataList.AssignFrom;
  FStartSkyVisible := Environment.SkyDome.Visible;
  FStartSkyActive := Environment.SkyDome.Active;
  FStartSkyUpStartAngle := Environment.SkyDome.UpSkyDomeBand.StartAngle;
  FStartSkyUpStopAngle := Environment.SkyDome.UpSkyDomeBand.StopAngle;
  StartSkyUpStartColor := Environment.SkyDome.UpSkyDomeBand.StartColor.Color;
  StartSkyUpStopColor := Environment.SkyDome.UpSkyDomeBand.StopColor.Color;
  FStartSkyUpSlices := Environment.SkyDome.UpSkyDomeBand.Slices;
  FStartSkyUpStacks := Environment.SkyDome.UpSkyDomeBand.Stacks;
  FStartSkyUpStartAngleUV := Environment.SkyDome.UpSkyDomeBand.StartAngleUV;
  FStartSkyUpStopAngleUV := Environment.SkyDome.UpSkyDomeBand.StopAngleUV;
  FStartSkyDownStartAngle := Environment.SkyDome.DownSkyDomeBand.StartAngle;
  FStartSkyDownStopAngle := Environment.SkyDome.DownSkyDomeBand.StopAngle;
  StartSkyDownStartColor := Environment.SkyDome.DownSkyDomeBand.StartColor.Color;
  StartSkyDownStopColor := Environment.SkyDome.DownSkyDomeBand.StopColor.Color;
  FStartSkyDownSlices := Environment.SkyDome.DownSkyDomeBand.Slices;
  FStartSkyDownStacks := Environment.SkyDome.DownSkyDomeBand.Stacks;
  FStartSkyDownStartAngleUV := Environment.SkyDome.DownSkyDomeBand.StartAngleUV;
  FStartSkyDownStopAngleUV := Environment.SkyDome.DownSkyDomeBand.StopAngleUV;
  FStartSkyStarsVisible := Environment.SkyDome.Stars.Visible;
  FStartSkyStarsActive := Environment.SkyDome.Stars.Active;
  FStartSkyStarsTwinkle := Environment.SkyDome.Stars.Twinkle;
  FStartSkyStarsRadius := Environment.SkyDome.Stars.Radius;
  FStartSkyStarsMaxStarsCount := Environment.SkyDome.Stars.MaxStarsCount;
  FStartSkyStarsStartHour := Environment.SkyDome.Stars.StartHour;
  FStartSkyStarsEndHour := Environment.SkyDome.Stars.EndHour;
  StartSkyScaleFactor := Environment.SkyDome.ScaleFactor.AsAffineVector;
  FStartSkyFocalLength := Environment.SkyDome.FocalLength;
  FStartSkySceneScaleX := Environment.SkyDome.SceneScaleX;
  FStartSkySceneScaleY := Environment.SkyDome.SceneScaleY;
  FStartDateTimeYear := Environment.DateTimeManager.Year;
  FStartDateTimeMonth := Environment.DateTimeManager.Month;
  FStartDateTimeDay := Environment.DateTimeManager.Day;
  FStartDateTimeHour := Environment.DateTimeManager.Hour;
  FStartDateTimeMinute := Environment.DateTimeManager.Minute;
  FStartDateTimeSecond := Environment.DateTimeManager.Second;
  FStartDateTimeEnable := Environment.DateTimeManager.Enabled;
  FStartCloudsBlockHorizon := Environment.CloudsBlock.Horizont;
  FStartCloudsBlockHeight := Environment.CloudsBlock.Height;
  FStartCloudsBlockSpeedFactor := Environment.CloudsBlock.SpeedFactor;
  FStartCloudsBlockFogDensity := Environment.CloudsBlock.FogDensity;
  FStartCloudsBlockVisible := Environment.CloudsBlock.Visible;
  FStartCloudsBlockActive := Environment.CloudsBlock.Active;
  FStartAirActive := Environment.Air.Active;
  FStartAirWeather := Environment.Air.Weather;
  FStartAirWeatherTarget := Environment.Air.WeatherTarget;
  FStartAirWeatherIntervalTarget := Environment.Air.WeatherIntervalTarget;
  FStartAirWeatherRandom := Environment.Air.WeatherRandom;
  FStartAirWeatherRandomStart := Environment.Air.WeatherRandomStart;
  FStartAirWeatherRandomEnd := Environment.Air.WeatherRandomEnd;
  FStartAirWindRandom := Environment.Air.WindRandom;
  StartAirWindVector := Environment.Air.WindVector;
  StartAirWindVectorTarget := Environment.Air.WindVectorTarget;
  FStartAirWindIntervalTarget := Environment.Air.WindIntervalTarget;
  Environment.SkyDome.BlendLibMaterial := Environment.SkyDome.Material.MaterialLibrary.LibMaterialByName(Pattern.FSkyDome);
  Environment.SkyDome.BlendAlpha := 0;
  Environment.SkyDome.BlendMode := True;
  CurrentData := FLensFlareDataList.GetOrCreate(Environment.LensFlareFileName);
  NextData := FLensFlareDataList.GetOrCreate(Pattern.FLensFlareFile);
  if not CurrentData.IsLoaded then
    CurrentData.LoadFromFile(CurrentData.FFileName);
  if not NextData.IsLoaded then
    NextData.LoadFromFile(NextData.FFileName);
end;

function TXLightPatterns.GetIndexByID(const AID: string): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to Count - 1 do
    if SameText(GetLightPattern(I).FID, AID) then
    begin
      Result := I;
      Exit;
    end;
end;

procedure TXLightPatterns.DoProgress(const DT: TProgressTimes);
var
  OldLerp: Single;
  Pattern: TXLightPattern;
  Environment: TXEnvironment;
begin
  if (FBlendToPatternInterval <= 0) or (FBlendToPatternIndex < 0) or (Count <= FBlendToPatternIndex) then
    Exit;
  OldLerp := FBlendToPatternLerp;
  FBlendToPatternLerp := TXProject(FProject).DateTimeManager.CurrentIntervalFactor * (DT.deltaTime * 1000) /
    FBlendToPatternInterval + FBlendToPatternLerp;
  Pattern := GetLightPattern(FBlendToPatternIndex);
  if Pattern <> nil then
  begin
    Environment := TXProject(FProject).Environment;
    FLightSourceDataList.DoBlend(Pattern.FLightSourceDataList, FBlendToPatternLerp);
    Environment.SkyDome.Visible := OSWGeometry.Round(Lerp(Byte(FStartSkyVisible), Byte(Pattern.FSkyVisible), FBlendToPatternLerp)) = 1;
    Environment.SkyDome.Active := OSWGeometry.Round(Lerp(Byte(FStartSkyActive), Byte(Pattern.FSkyActive), FBlendToPatternLerp)) = 1;
    Environment.SkyDome.UpSkyDomeBand.StartAngle := Lerp(FStartSkyUpStartAngle, Pattern.FSkyUpStartAngle, FBlendToPatternLerp);
    Environment.SkyDome.UpSkyDomeBand.StopAngle := Lerp(FStartSkyUpStopAngle, Pattern.FSkyUpStopAngle, FBlendToPatternLerp);
    Environment.SkyDome.UpSkyDomeBand.StartColor.Color := VectorLerp(StartSkyUpStartColor, Pattern.SkyUpStartColor, FBlendToPatternLerp);
    Environment.SkyDome.UpSkyDomeBand.StopColor.Color := VectorLerp(StartSkyUpStopColor, Pattern.SkyUpStopColor, FBlendToPatternLerp);
    Environment.SkyDome.UpSkyDomeBand.Slices := OSWGeometry.Round(Lerp(FStartSkyUpSlices, Pattern.FSkyUpSlices, FBlendToPatternLerp));
    Environment.SkyDome.UpSkyDomeBand.Stacks := OSWGeometry.Round(Lerp(FStartSkyUpStacks, Pattern.FSkyUpStacks, FBlendToPatternLerp));
    Environment.SkyDome.UpSkyDomeBand.StartAngleUV := Lerp(FStartSkyUpStartAngleUV, Pattern.FSkyUpStartAngleUV, FBlendToPatternLerp);
    Environment.SkyDome.UpSkyDomeBand.StopAngleUV := Lerp(FStartSkyUpStopAngleUV, Pattern.FSkyUpStopAngleUV, FBlendToPatternLerp);
    Environment.SkyDome.DownSkyDomeBand.StartAngle := Lerp(FStartSkyDownStartAngle, Pattern.FSkyDownStartAngle, FBlendToPatternLerp);
    Environment.SkyDome.DownSkyDomeBand.StopAngle := Lerp(FStartSkyDownStopAngle, Pattern.FSkyDownStopAngle, FBlendToPatternLerp);
    Environment.SkyDome.DownSkyDomeBand.StartColor.Color := VectorLerp(StartSkyDownStartColor, Pattern.SkyDownStartColor, FBlendToPatternLerp);
    Environment.SkyDome.DownSkyDomeBand.StopColor.Color := VectorLerp(StartSkyDownStopColor, Pattern.SkyDownStopColor, FBlendToPatternLerp);
    Environment.SkyDome.DownSkyDomeBand.Slices := OSWGeometry.Round(Lerp(FStartSkyDownSlices, Pattern.FSkyDownSlices, FBlendToPatternLerp));
    Environment.SkyDome.DownSkyDomeBand.Stacks := OSWGeometry.Round(Lerp(FStartSkyDownStacks, Pattern.FSkyDownStacks, FBlendToPatternLerp));
    Environment.SkyDome.DownSkyDomeBand.StartAngleUV := Lerp(FStartSkyDownStartAngleUV, Pattern.FSkyDownStartAngleUV, FBlendToPatternLerp);
    Environment.SkyDome.DownSkyDomeBand.StopAngleUV := Lerp(FStartSkyDownStopAngleUV, Pattern.FSkyDownStopAngleUV, FBlendToPatternLerp);
    Environment.SkyDome.Stars.Visible := OSWGeometry.Round(Lerp(Byte(FStartSkyStarsVisible), Byte(Pattern.FSkyStarsVisible), FBlendToPatternLerp)) = 1;
    Environment.SkyDome.Stars.Active := OSWGeometry.Round(Lerp(Byte(FStartSkyStarsActive), Byte(Pattern.FSkyStarsActive), FBlendToPatternLerp)) = 1;
    Environment.SkyDome.Stars.Twinkle := OSWGeometry.Round(Lerp(Byte(FStartSkyStarsTwinkle), Byte(Pattern.FSkyStarsTwinkle), FBlendToPatternLerp)) = 1;
    Environment.SkyDome.Stars.Radius := Lerp(FStartSkyStarsRadius, Pattern.FSkyStarsRadius, FBlendToPatternLerp);
    Environment.SkyDome.Stars.MaxStarsCount := OSWGeometry.Round(Lerp(FStartSkyStarsMaxStarsCount, Pattern.FSkyStarsMaxStarsCount, FBlendToPatternLerp));
    Environment.SkyDome.Stars.StartHour := OSWGeometry.Round(Lerp(FStartSkyStarsStartHour, Pattern.FSkyStarsStartHour, FBlendToPatternLerp));
    Environment.SkyDome.Stars.EndHour := OSWGeometry.Round(Lerp(FStartSkyStarsEndHour, Pattern.FSkyStarsEndHour, FBlendToPatternLerp));
    Environment.SkyDome.ScaleFactor.SetAsAffineVector(VectorLerp(StartSkyScaleFactor, Pattern.SkyScaleFactor, FBlendToPatternLerp));
    Environment.SkyDome.FocalLength := Lerp(FStartSkyFocalLength, Pattern.FSkyFocalLength, FBlendToPatternLerp);
    Environment.SkyDome.SceneScaleX := Lerp(FStartSkySceneScaleX, Pattern.FSkySceneScaleX, FBlendToPatternLerp);
    Environment.SkyDome.SceneScaleY := Lerp(FStartSkySceneScaleY, Pattern.FSkySceneScaleY, FBlendToPatternLerp);
    Environment.DateTimeManager.Enabled := OSWGeometry.Round(Lerp(Byte(FStartDateTimeEnable), Byte(Pattern.FDateTimeEnable), FBlendToPatternLerp)) = 1;
    Environment.CloudsBlock.Horizont := Lerp(FStartCloudsBlockHorizon, Pattern.FCloudsBlockHorizon, FBlendToPatternLerp);
    Environment.CloudsBlock.Height := Lerp(FStartCloudsBlockHeight, Pattern.FCloudsBlockHeight, FBlendToPatternLerp);
    Environment.CloudsBlock.SpeedFactor := Lerp(FStartCloudsBlockSpeedFactor, Pattern.FCloudsBlockSpeedFactor, FBlendToPatternLerp);
    Environment.CloudsBlock.FogDensity := Lerp(FStartCloudsBlockFogDensity, Pattern.FCloudsBlockFogDensity, FBlendToPatternLerp);
    Environment.CloudsBlock.Visible := OSWGeometry.Round(Lerp(Byte(FStartCloudsBlockVisible), Byte(Pattern.FCloudsBlockVisible), FBlendToPatternLerp)) = 1;
    Environment.CloudsBlock.Active := OSWGeometry.Round(Lerp(Byte(FStartCloudsBlockActive), Byte(Pattern.FCloudsBlockActive), FBlendToPatternLerp)) = 1;
    Environment.Air.Active := OSWGeometry.Round(Lerp(Byte(FStartAirActive), Byte(Pattern.FAirActive), FBlendToPatternLerp)) = 1;
    Environment.Air.Weather := OSWGeometry.Round(Lerp(FStartAirWeather, Pattern.FAirWeather, FBlendToPatternLerp));
    Environment.Air.WeatherTarget := OSWGeometry.Round(Lerp(FStartAirWeatherTarget, Pattern.FAirWeatherTarget, FBlendToPatternLerp));
    Environment.Air.WeatherIntervalTarget := OSWGeometry.Round(Lerp(FStartAirWeatherIntervalTarget, Pattern.FAirWeatherIntervalTarget, FBlendToPatternLerp));
    Environment.Air.WeatherRandom := OSWGeometry.Round(Lerp(Byte(FStartAirWeatherRandom), Byte(Pattern.FAirWeatherRandom), FBlendToPatternLerp)) = 1;
    Environment.Air.WeatherRandomStart := OSWGeometry.Round(Lerp(FStartAirWeatherRandomStart, Pattern.FAirWeatherRandomStart, FBlendToPatternLerp));
    Environment.Air.WeatherRandomEnd := OSWGeometry.Round(Lerp(FStartAirWeatherRandomEnd, Pattern.FAirWeatherRandomEnd, FBlendToPatternLerp));
    Environment.Air.WindRandom := OSWGeometry.Round(Lerp(Byte(FStartAirWindRandom), Byte(Pattern.FAirWindRandom), FBlendToPatternLerp)) = 1;
    Environment.Air.WindVector := VectorLerp(StartAirWindVector, Pattern.AirWindVector, FBlendToPatternLerp);
    Environment.Air.WindVectorTarget := VectorLerp(StartAirWindVectorTarget, Pattern.AirWindVectorTarget, FBlendToPatternLerp);
    Environment.Air.WindIntervalTarget := OSWGeometry.Round(Lerp(FStartAirWindIntervalTarget, Pattern.FAirWindIntervalTarget, FBlendToPatternLerp));
    Environment.LfBlend(ClampValue(OSWGeometry.Round(OldLerp), 0, 1) <> ClampValue(OSWGeometry.Round(FBlendToPatternLerp), 0, 1));
    Environment.SkyDome.BlendAlpha := FBlendToPatternLerp;
  end;
  if FBlendToPatternLerp >= 1 then
  begin
    SetLightPattern(FBlendToPatternIndex);
    FBlendToPatternLerp := 0;
    FBlendToPatternIndex := -1;
  end;
end;

function TXLightPatterns.IsBlended: Boolean;
begin
  if (FBlendToPatternInterval <= 0) or (FBlendToPatternIndex < 0) or (Count <= FBlendToPatternIndex) then
    Result := False
  else
    Result := True;
end;

procedure TXLightPatterns.ResetBlend;
begin
  if not IsBlended then
    Exit;
  FBlendToPatternLerp := 1;
  SetLightPattern(FBlendToPatternIndex);
  FBlendToPatternLerp := 0;
  FBlendToPatternIndex := -1;
end;

procedure TXLightPatterns.SetBlendToPatternIndex(Value: Integer);
begin
  if (Value >= 0) and (Value < Count) then
    FBlendToPatternIndex := Value;
end;

function TXLightPatterns.GetBlendToPatternID: String;
begin
  if GetBlendToPattern <> nil then
    Result := GetBlendToPattern.FID
  else
    Result := '';
end;

procedure TXLightPatterns.SetBlendToPatternID(const Value: string);
begin
  SetBlendToPatternIndex(GetIndexByID(Value));
end;

function TXLightPatterns.GetBlendToPattern: TXLightPattern;
begin
  if (FBlendToPatternIndex >= 0) and (FBlendToPatternIndex < Count) then
    Result := GetLightPattern(FBlendToPatternIndex)
  else
    Result := nil;
end;

procedure TXLightPatterns.SetBlendToPattern(Value: TXLightPattern);
begin
  SetBlendToPatternIndex(Value.Index);
end;

end.
