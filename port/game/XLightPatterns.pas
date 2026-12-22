unit XLightPatterns;

{$I oc3.inc}

{ Light patterns of the environment: named sets of sky dome, stars, date/time, clouds, air and light source
  parameters, applied to the project's environment at once or blended over an interval.
  Ported from this repository's decomp/ recovery and the game binary (cossacks.exe). Routines whose original
  names are unknown keep their address (Sub_<VA>). }

interface

uses Classes, SysUtils, OSWPersistentClasses, OSWVectorTypes, OSWScene, OSWLensFlare, OSWSerializer;

type
  TXLightPatterns = class;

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
  public
    { 0x7E6B24: copy every field of Source }
    procedure Sub_007E6B24(Source: TXLightSourceData);
    { 0x7E6B8C: capture the parameters of a scene light source }
    procedure Sub_007E6B8C(Light: TOSWLightSource);
    { 0x7E6C28: apply the parameters to a scene light source }
    procedure Sub_007E6C28(Light: TOSWLightSource);
  end;

  { The light sources of a pattern (or the blend start state of TXLightPatterns). }
  TXLightSourceDataList = class(TObject)
  public { read by the tests }
    FItems: TPersistentObjectList;               { 04 }
    FMainIndex: Integer;                         { 08 }
    FShadowIndex: Integer;                       { 0C }
    FLensFlareIndex: Integer;                    { 10 }
    FMoonIndex: Integer;                         { 14 }
    FAttached: Boolean;                          { 18 }
    FOwner: TXLightPatterns;                     { 1C }
  public
    constructor Create(AOwner: TXLightPatterns);
    destructor Destroy; override;
    { 0x7E6CC4: default parameters of a new light source }
    procedure Sub_007E6CC4(Data: TXLightSourceData);
    { 0x7E6DF0: copy of another list }
    procedure Sub_007E6DF0(Source: TXLightSourceDataList);
    { 0x7E6E58: add a light source with default parameters }
    function Sub_007E6E58: TXLightSourceData;
    { 0x7E6E84: count }
    function Sub_007E6E84: Integer;
    { 0x7E6E8C: remove (and free) every light source }
    procedure Sub_007E6E8C;
    { 0x7E6E98: item by index }
    function Sub_007E6E98(Index: Integer): TXLightSourceData;
    { 0x7E6EAC: capture the light source manager of the project's environment }
    procedure Sub_007E6EAC;
    { 0x7E6F88: apply to the light source manager of the project's environment }
    procedure Sub_007E6F88;
    { 0x7E7034: the light source pair to blend between for one manager index }
    procedure Sub_007E7034(var FromData, ToData: TXLightSourceData; FromIndex, ToIndex: Integer;
      ToList: TXLightSourceDataList);
    { 0x7E70E4: apply one light source blended between FromData and ToData }
    procedure Sub_007E70E4(Light: TOSWLightSource; FromData, ToData: TXLightSourceData; T: Single);
    { 0x7E73CC: blend from this list to Target with factor T }
    procedure Sub_007E73CC(Target: TXLightSourceDataList; T: Single);
    { 0x7E7560: load from the "LightSourceManager" node of a pattern }
    procedure Sub_007E7560(Node: TOSWParserStruct);
    property MainIndex: Integer read FMainIndex write FMainIndex;
    property ShadowIndex: Integer read FShadowIndex write FShadowIndex;
    property LensFlareIndex: Integer read FLensFlareIndex write FLensFlareIndex;
    property MoonIndex: Integer read FMoonIndex write FMoonIndex;
    property Attached: Boolean read FAttached write FAttached;
  end;

  { A lens flare description file (normal and textured flare). }
  TXLensFlareData = class(TObject)
  private
    FLensFlare: TOSWLensFlare;                   { 04 }
    FTexturedLensFlare: TOSWTextureLensFlare;    { 08 }
    FFileName: String;                           { 0C }
  public
    constructor Create;
    destructor Destroy; override;
    { 0x7E79C0: loaded }
    function Sub_007E79C0: Boolean;
    { 0x7E79C8: load the file (if it exists) }
    procedure Sub_007E79C8(const AFileName: String);
    { 0x7E7A34: load from a stream }
    procedure Sub_007E7A34(Stream: TStream);
    property LensFlare: TOSWLensFlare read FLensFlare;
    property TexturedLensFlare: TOSWTextureLensFlare read FTexturedLensFlare;
    property FileName: String read FFileName write FFileName;
  end;

  { Eighth route (class-metadata-witness-8): own fields evidenced by the installed constructor of each class, which
    creates the persistent object list it stores. }
  TXLensFlareDataList = class(TObject)
  public { read by the tests }
    FItems: TPersistentObjectList;
  public
    constructor Create;
    destructor Destroy; override;
    { 0x7E89CC: add }
    function Sub_007E89CC: TXLensFlareData;
    { 0x7E89F0: remove (and free) every item }
    procedure Sub_007E89F0;
    { 0x7E89FC: index of a file name (-1: none) }
    function Sub_007E89FC(const AFileName: String): Integer;
    { 0x7E8A44: item of a file name (nil: none) }
    function Sub_007E8A44(const AFileName: String): TXLensFlareData;
    { 0x7E8A94: item of a file name, added when missing }
    function Sub_007E8A94(const AFileName: String): TXLensFlareData;
  end;

  { One light pattern. The sky/stars fields are not published; their names are the XML keys that load them. }
  TXLightPattern = class(TCollectionItem)
  private
    FID: String;                                 { 0C }
    FHDRIndex: Integer;                          { 10 }
    FColorTableIndex: Integer;                   { 14 }
    FSkyDome: String;                            { 18 }
    FLensFlareFile: String;                      { 1C }
    FLightSourceDataList: TXLightSourceDataList; { 20 }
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
  public
    constructor Create(ACollection: TCollection); override;
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
    { 0x7E9058: load from a pattern node }
    procedure Sub_007E9058(Node: TOSWParserStruct);
    property LightSourceDataList: TXLightSourceDataList read FLightSourceDataList;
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

  { The light pattern library. The FStart* fields hold the environment state captured when a blend starts. }
  TXLightPatterns = class(TCollection)
  private
    FFileName: String;                           { 18 }
    FProject: TObject;                           { 1C TXProject }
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
    procedure SetBlendToPatternIndex(Value: Integer);
    function GetBlendToPatternID: String;
    procedure SetBlendToPatternID(const Value: String);
    function GetBlendToPattern: TXLightPattern;
    procedure SetBlendToPattern(Value: TXLightPattern);
  public
    constructor Create;
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
    { 0x7E9D9C: add a pattern }
    function Sub_007E9D9C: TXLightPattern;
    { 0x7E9DA8: pattern of an ID (nil: none) }
    function Sub_007E9DA8(const AID: String): TXLightPattern;
    { 0x7E9E34: pattern by index (nil: out of range) }
    function Sub_007E9E34(Index: Integer): TXLightPattern;
    { 0x7E9E5C: load the file (if it exists) }
    procedure Sub_007E9E5C(const AFileName: String);
    { 0x7E9EC8: load from a stream }
    procedure Sub_007E9EC8(Stream: TStream);
    { 0x7E9F78: apply the pattern of an ID }
    procedure Sub_007E9F78(const AID: String);
    { 0x7E9F94: apply the pattern of an index }
    procedure Sub_007E9F94(Index: Integer);
    { 0x7E9FB0: apply a pattern to the environment }
    procedure Sub_007E9FB0(Pattern: TXLightPattern);
    { 0x7EA618: start blending to the pattern of an ID (captures the current environment state) }
    procedure Sub_007EA618(const AID: String);
    { 0x7EAB10: index of an ID (-1: none) }
    function Sub_007EAB10(const AID: String): Integer;
    { 0x7EAB5C: blend progress }
    procedure Sub_007EAB5C(var DeltaTime: Double);
    { 0x7EB634: blending }
    function Sub_007EB634: Boolean;
    { 0x7EB658: finish the blend at once }
    procedure Sub_007EB658;
  published
    property FileName: String read FFileName write FFileName;
    property Project: TObject read FProject write FProject;
    property BlendToPatternIndex: Integer read FBlendToPatternIndex write SetBlendToPatternIndex;
    property BlendToPatternID: String read GetBlendToPatternID write SetBlendToPatternID;
    property BlendToPattern: TXLightPattern read GetBlendToPattern write SetBlendToPattern;
    property BlendToPatternInterval: Integer read FBlendToPatternInterval write FBlendToPatternInterval;
    property BlendToPatternLerp: Single read FBlendToPatternLerp;
    property LensFlareDataList: TXLensFlareDataList read FLensFlareDataList;
    property LightSourceDataList: TXLightSourceDataList read FLightSourceDataList;
  end;

implementation

uses OSWMisc, OSWTexture, OSWApplicationFileIO, XProject, XEnvironment, XRenderer, XPHDR, XColorTable,
  XSkyDome, XStars, XDateTimeManager, XAir, XClouds, XLightSourceManager;

const
  { PORT: initial values of the game's colour globals read by these routines (through the pointers
    0x8FC9DC / 0x8FCE14 the globals clrActiveBorder 0x8F57CC / clrHighlightText
    0x8F580C, and through 0x8FBAAC the global 0x8F598C); OSWTexture declares none of them yet. }
  cColor_8F598C: TVector = (0, 0, 1, 1);
  cColor_8F57CC: TVector = (0, 0, 0, 1);
  cColor_8F580C: TVector = (0, 0, 0, 1);
  { PORT: the light style name table the game reads through the pointer 0x8FC544 (data 0x8F4DC8). }
  cLightStyleNames: array[0..2] of AnsiString = ('lsSpot', 'lsOmni', 'lsParallel');

{ Private copies of tiny vector routines of the geometry unit (behaviour identical to the game's). }

function VectorMake4(X, Y, Z, W: Single): TVector;             { 0x4A21E8 }
begin
  Result[0] := X; Result[1] := Y; Result[2] := Z; Result[3] := W;
end;

function AffineVectorMake3(X, Y, Z: Single): TAffineVector;    { 0x4A2144 }
begin
  Result[0] := X; Result[1] := Y; Result[2] := Z;
end;

function LerpSingle(Start, Stop, T: Single): Single;            { 0x4A2B6C }
begin
  Result := (Stop - Start) * T + Start;
end;

function LerpAffine(const V1, V2: TAffineVector; T: Single): TAffineVector;   { 0x4A2C00 }
begin
  Result[0] := (V2[0] - V1[0]) * T + V1[0];
  Result[1] := (V2[1] - V1[1]) * T + V1[1];
  Result[2] := (V2[2] - V1[2]) * T + V1[2];
end;

function LerpVector(const V1, V2: TVector; T: Single): TVector;          { 0x4A2DB0 }
begin
  Result[0] := (V2[0] - V1[0]) * T + V1[0];
  Result[1] := (V2[1] - V1[1]) * T + V1[1];
  Result[2] := (V2[2] - V1[2]) * T + V1[2];
  Result[3] := (V2[3] - V1[3]) * T + V1[3];
end;

function RoundSingle(V: Single): Integer;                       { 0x4A6A5C (fistp, round to nearest) }
begin
  Result := Round(V);
end;

function ClampInt(V, AMin, AMax: Integer): Integer;             { 0x4A6E54 }
begin
  if AMin > V then Result := AMin
  else if AMax < V then Result := AMax
  else Result := V;
end;

{ Lerp of two Booleans as the game does it: Round(Lerp(Ord(A), Ord(B), T)) = 1. }
function LerpBool(A, B: Boolean; T: Single): Boolean;
begin
  Result := RoundSingle(LerpSingle(Ord(A), Ord(B), T)) = 1;
end;

function ProjectEnvironment(Project: TObject): TXEnvironment;
begin
  Result := TXProject(Project).Environment;
end;

{ TXLightSourceData }

procedure TXLightSourceData.Sub_007E6B24(Source: TXLightSourceData);
begin
  if Source = nil then Exit;
  FPosition := Source.FPosition;
  FSpotDirection := Source.FSpotDirection;
  FSpotExponent := Source.FSpotExponent;
  FSpotCutOff := Source.FSpotCutOff;
  FConstAttenuation := Source.FConstAttenuation;
  FLinearAttenuation := Source.FLinearAttenuation;
  FQuadraticAttenuation := Source.FQuadraticAttenuation;
  FShining := Source.FShining;
  FAmbient := Source.FAmbient;
  FDiffuse := Source.FDiffuse;
  FSpecular := Source.FSpecular;
  FLightStyle := Source.FLightStyle;
end;

procedure TXLightSourceData.Sub_007E6B8C(Light: TOSWLightSource);
begin
  if Light = nil then Exit;
  FPosition := Light.Position.AsVector;
  FSpotDirection := Light.SpotDirection.AsVector;
  FSpotExponent := Light.SpotExponent;
  FSpotCutOff := Light.SpotCutOff;
  FConstAttenuation := Light.ConstAttenuation;
  FLinearAttenuation := Light.LinearAttenuation;
  FQuadraticAttenuation := Light.QuadraticAttenuation;
  FShining := Light.Shining;
  FAmbient := Light.Ambient.Color;
  FDiffuse := Light.Diffuse.Color;
  FSpecular := Light.Specular.Color;
  FLightStyle := Light.LightStyle;
end;

procedure TXLightSourceData.Sub_007E6C28(Light: TOSWLightSource);
begin
  if Light = nil then Exit;
  Light.Position.Sub_00890CD0(FPosition);
  Light.SpotDirection.Sub_00890CD0(FSpotDirection);
  Light.SpotExponent := FSpotExponent;
  Light.SpotCutOff := FSpotCutOff;
  Light.ConstAttenuation := FConstAttenuation;
  Light.LinearAttenuation := FLinearAttenuation;
  Light.QuadraticAttenuation := FQuadraticAttenuation;
  Light.Shining := FShining;
  Light.Ambient.Sub_004E9A90(FAmbient);
  Light.Diffuse.Sub_004E9A90(FDiffuse);
  Light.Specular.Sub_004E9A90(FSpecular);
  Light.LightStyle := FLightStyle;
end;

{ TXLightSourceDataList }

constructor TXLightSourceDataList.Create(AOwner: TXLightPatterns);
begin
  inherited Create;
  FItems := TPersistentObjectList.Create;
  FMainIndex := 0;
  FShadowIndex := 0;
  FLensFlareIndex := -1;
  FMoonIndex := -1;
  FAttached := True;
  FOwner := AOwner;
end;

destructor TXLightSourceDataList.Destroy;
begin
  Sub_007E6E8C;
  FItems.Free;
  inherited Destroy;
end;

procedure TXLightSourceDataList.Sub_007E6CC4(Data: TXLightSourceData);
begin
  Data.FPosition := VectorMake4(0, 0, 0, 0);
  Data.FSpotDirection := VectorMake4(0, 0, -1, 0);
  Data.FSpotExponent := 0;
  Data.FSpotCutOff := 180;
  Data.FConstAttenuation := 1;
  Data.FLinearAttenuation := 0;
  Data.FQuadraticAttenuation := 0;
  Data.FShining := True;
  Data.FAmbient := cColor_8F57CC;
  Data.FDiffuse := cColor_8F580C;
  Data.FSpecular := cColor_8F57CC;
  Data.FLightStyle := lsParallel;
end;

procedure TXLightSourceDataList.Sub_007E6DF0(Source: TXLightSourceDataList);
var
  I, N: Integer;
begin
  if Source = nil then Exit;
  Sub_007E6E8C;
  N := Source.Sub_007E6E84;
  for I := 0 to N - 1 do
    Sub_007E6E58.Sub_007E6B24(Source.Sub_007E6E98(I));
  FMainIndex := Source.FMainIndex;
  FShadowIndex := Source.FShadowIndex;
  FLensFlareIndex := Source.FLensFlareIndex;
  FMoonIndex := Source.FMoonIndex;
  FAttached := Source.FAttached;
end;

function TXLightSourceDataList.Sub_007E6E58: TXLightSourceData;
begin
  Result := TXLightSourceData.Create;
  Sub_007E6CC4(Result);
  FItems.Sub_0089DD90(Result);
end;

function TXLightSourceDataList.Sub_007E6E84: Integer;
begin
  Result := FItems.Count;
end;

procedure TXLightSourceDataList.Sub_007E6E8C;
begin
  FItems.Sub_0089E1A0;
end;

function TXLightSourceDataList.Sub_007E6E98(Index: Integer): TXLightSourceData;
begin
  Result := TXLightSourceData(FItems.Sub_0089DF30(Index));
end;

procedure TXLightSourceDataList.Sub_007E6EAC;
var
  I, N: Integer;
  Manager: TXLightSourceManager;
begin
  if FOwner = nil then Exit;
  Sub_007E6E8C;
  N := ProjectEnvironment(FOwner.FProject).LightSourceManager.Count;
  for I := 0 to N - 1 do
    Sub_007E6E58.Sub_007E6B8C(ProjectEnvironment(FOwner.FProject).LightSourceManager.Sub_00592B50(I));
  Manager := ProjectEnvironment(FOwner.FProject).LightSourceManager;
  FMainIndex := Manager.MainIndex;
  FShadowIndex := Manager.ShadowIndex;
  FLensFlareIndex := Manager.LensFlareIndex;
  FMoonIndex := Manager.MoonIndex;
  FAttached := Manager.Attached;
end;

procedure TXLightSourceDataList.Sub_007E6F88;
var
  I: Integer;
  Manager: TXLightSourceManager;
begin
  if FOwner = nil then Exit;
  Manager := ProjectEnvironment(FOwner.FProject).LightSourceManager;
  if Sub_007E6E84 <> Manager.Count then
  begin
    Manager.Sub_00592B84;
    for I := 0 to Sub_007E6E84 - 1 do
      Manager.Sub_00592A34;
  end;
  for I := 0 to Sub_007E6E84 - 1 do
    Sub_007E6E98(I).Sub_007E6C28(Manager.Sub_00592B50(I));
  Manager.MainIndex := FMainIndex;
  Manager.ShadowIndex := FShadowIndex;
  Manager.LensFlareIndex := FLensFlareIndex;
  Manager.MoonIndex := FMoonIndex;
  Manager.Attached := FAttached;
end;

procedure TXLightSourceDataList.Sub_007E7034(var FromData, ToData: TXLightSourceData; FromIndex,
  ToIndex: Integer; ToList: TXLightSourceDataList);
begin
  if (FromIndex >= 0) and (FromIndex < Sub_007E6E84) then
    FromData := Sub_007E6E98(FromIndex)
  else if (ToIndex >= 0) and (ToIndex < ToList.Sub_007E6E84) then
    FromData := ToList.Sub_007E6E98(ToIndex)
  else
    FromData := nil;
  if (ToIndex >= 0) and (ToIndex < ToList.Sub_007E6E84) then
    ToData := ToList.Sub_007E6E98(ToIndex)
  else if (FromIndex >= 0) and (FromIndex < Sub_007E6E84) then
    ToData := Sub_007E6E98(FromIndex)
  else
    ToData := nil;
end;

procedure TXLightSourceDataList.Sub_007E70E4(Light: TOSWLightSource; FromData, ToData: TXLightSourceData;
  T: Single);
var
  D: TXLightSourceData;
begin
  if (Light = nil) or ((FromData = nil) and (ToData = nil)) then Exit;
  if (FromData = nil) or (ToData = nil) then
  begin
    if FromData = nil then D := ToData else D := FromData;
    Light.Position.Sub_00890CD0(D.FPosition);
    Light.SpotDirection.Sub_00890CD0(D.FSpotDirection);
    Light.SpotExponent := D.FSpotExponent;
    Light.SpotCutOff := D.FSpotCutOff;
    Light.ConstAttenuation := D.FConstAttenuation;
    Light.LinearAttenuation := D.FLinearAttenuation;
    Light.QuadraticAttenuation := D.FQuadraticAttenuation;
    Light.Shining := D.FShining;
    Light.Ambient.Sub_004E9A90(D.FAmbient);
    Light.Diffuse.Sub_004E9A90(D.FDiffuse);
    Light.Specular.Sub_004E9A90(D.FSpecular);
    Light.LightStyle := D.FLightStyle;
  end
  else
  begin
    Light.Position.Sub_00890CD0(LerpVector(FromData.FPosition, ToData.FPosition, T));
    Light.SpotDirection.Sub_00890CD0(LerpVector(FromData.FSpotDirection, ToData.FSpotDirection, T));
    Light.SpotExponent := LerpSingle(FromData.FSpotExponent, ToData.FSpotExponent, T);
    Light.SpotCutOff := LerpSingle(FromData.FSpotCutOff, ToData.FSpotCutOff, T);
    Light.ConstAttenuation := LerpSingle(FromData.FConstAttenuation, ToData.FConstAttenuation, T);
    Light.LinearAttenuation := LerpSingle(FromData.FLinearAttenuation, ToData.FLinearAttenuation, T);
    Light.QuadraticAttenuation := LerpSingle(FromData.FQuadraticAttenuation, ToData.FQuadraticAttenuation, T);
    Light.Shining := LerpBool(FromData.FShining, ToData.FShining, T);
    Light.Ambient.Sub_004E9A90(LerpVector(FromData.FAmbient, ToData.FAmbient, T));
    Light.Diffuse.Sub_004E9A90(LerpVector(FromData.FDiffuse, ToData.FDiffuse, T));
    Light.Specular.Sub_004E9A90(LerpVector(FromData.FSpecular, ToData.FSpecular, T));
    if T > 0.5 then
      Light.LightStyle := ToData.FLightStyle
    else
      Light.LightStyle := FromData.FLightStyle;
  end;
end;

procedure TXLightSourceDataList.Sub_007E73CC(Target: TXLightSourceDataList; T: Single);
var
  Manager: TXLightSourceManager;
  FromData, ToData: TXLightSourceData;
  Src: TXLightSourceDataList;
begin
  if FOwner = nil then Exit;
  if Target.Sub_007E6E84 <= 0 then Exit;
  Manager := ProjectEnvironment(FOwner.FProject).LightSourceManager;
  if (T > 0.5) or (Sub_007E6E84 = 0) then
    Src := Target
  else
    Src := Self;
  if Manager.Count <> Src.Sub_007E6E84 then
    Src.Sub_007E6F88;
  Manager.MainIndex := Src.FMainIndex;
  Manager.ShadowIndex := Src.FShadowIndex;
  Manager.LensFlareIndex := Src.FLensFlareIndex;
  Manager.MoonIndex := Src.FMoonIndex;
  Manager.Attached := Src.FAttached;
  Sub_007E7034(FromData, ToData, FMainIndex, Target.FMainIndex, Target);
  Sub_007E70E4(Manager.Sub_00592A6C, FromData, ToData, T);
  Sub_007E7034(FromData, ToData, FShadowIndex, Target.FShadowIndex, Target);
  Sub_007E70E4(Manager.Sub_00592AA4, FromData, ToData, T);
  Sub_007E7034(FromData, ToData, FLensFlareIndex, Target.FLensFlareIndex, Target);
  Sub_007E70E4(Manager.Sub_00592AE0, FromData, ToData, T);
  Sub_007E7034(FromData, ToData, FMoonIndex, Target.FMoonIndex, Target);
  Sub_007E70E4(Manager.Sub_00592B18, FromData, ToData, T);
end;

procedure TXLightSourceDataList.Sub_007E7560(Node: TOSWParserStruct);
var
  I, N: Integer;
  Group, Child: TOSWParserStruct;
  D: TXLightSourceData;
begin
  if Node = nil then Exit;
  Sub_007E6E8C;
  Group := Node.Sub_008959F8('lights');
  if Group <> nil then
  begin
    N := Group.Sub_008959B0;
    for I := 0 to N - 1 do
    begin
      Child := Group.Sub_00895D5C(I);
      D := Sub_007E6E58;
      D.FPosition := Child.Sub_00896CD4('Position', D.FPosition, 4);
      D.FSpotDirection := Child.Sub_00896CD4('SpotDirection', D.FSpotDirection, 4);
      D.FSpotExponent := Child.Sub_00896B1C('SpotExponent', D.FSpotExponent);
      D.FSpotCutOff := Child.Sub_00896B1C('SpotCutOff', D.FSpotCutOff);
      D.FConstAttenuation := Child.Sub_00896B1C('ConstAttenuation', D.FConstAttenuation);
      D.FLinearAttenuation := Child.Sub_00896B1C('LinearAttenuation', D.FLinearAttenuation);
      D.FQuadraticAttenuation := Child.Sub_00896B1C('QuadraticAttenuation', D.FQuadraticAttenuation);
      D.FShining := Child.Sub_008967B4('Shining', D.FShining);
      D.FAmbient := Child.Sub_00896CD4('Ambient', D.FAmbient, 4);
      D.FDiffuse := Child.Sub_00896CD4('Diffuse', D.FDiffuse, 4);
      D.FSpecular := Child.Sub_00896CD4('Specular', D.FSpecular, 4);
      D.FLightStyle := TLightStyle(Byte(Sub_00895358(cLightStyleNames,
        Child.Sub_00896BAC('LightStyle', cLightStyleNames[Ord(D.FLightStyle)]), Ord(D.FLightStyle))));
    end;
  end;
  FMainIndex := Node.Sub_00896A8C('MainIndex', FMainIndex);
  FShadowIndex := Node.Sub_00896A8C('ShadowIndex', FShadowIndex);
  FLensFlareIndex := Node.Sub_00896A8C('LensFlareIndex', FLensFlareIndex);
  FMoonIndex := Node.Sub_00896A8C('MoonIndex', FMoonIndex);
  FAttached := Node.Sub_008967B4('Attached', FAttached);
end;

{ TXLensFlareData }

constructor TXLensFlareData.Create;
begin
  inherited Create;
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

function TXLensFlareData.Sub_007E79C0: Boolean;
begin
  Result := FLensFlare <> nil;
end;

procedure TXLensFlareData.Sub_007E79C8(const AFileName: String);
var
  Stream: TStream;
begin
  if Sub_004C3618(AFileName) then
  begin
    Stream := Sub_004C32FC(AFileName, $20, False);
    try
      Sub_007E7A34(Stream);
      FFileName := AFileName;
    finally
      Stream.Free;
    end;
  end;
end;

procedure TXLensFlareData.Sub_007E7A34(Stream: TStream);
var
  Doc: TOSWParserEx;
  Root, N: TOSWParserStruct;
  Elements: TFlareElements;
  Textured: Boolean;
begin
  Doc := TOSWParserEx.Create;
  Doc.Sub_0089917C(Stream);
  Root := Doc.Sub_008990A4(0);
  if FLensFlare = nil then
    FLensFlare := TOSWLensFlare.Create(nil);
  if FTexturedLensFlare = nil then
    FTexturedLensFlare := TOSWTextureLensFlare.Create(nil);
  if Root <> nil then
  begin
    FLensFlare.Size := Root.Sub_00896A8C('size', 50);
    FLensFlare.Seed := Root.Sub_00896A8C('seed', 50);
    FLensFlare.Squeeze := Root.Sub_00896B1C('squeeze', 1);
    FLensFlare.NumStreaks := Root.Sub_00896A8C('numstreaks', 4);
    FLensFlare.StreakWidth := Root.Sub_00896B1C('streakwidth', 1);
    FLensFlare.StreakAngle := Root.Sub_00896B1C('streakangle', 0);
    FLensFlare.NumSecs := Root.Sub_00896A8C('numsecs', 4);
    FLensFlare.Resolution := Root.Sub_00896A8C('resolution', 640);
    FLensFlare.AutoZTest := Root.Sub_008967B4('autoztest', True);
    FLensFlare.FlareIsNotOccluded := Root.Sub_008967B4('flareisnotoccluded', True);
    Elements := [];
    N := Root.Sub_008959F8('flareelement');
    if N <> nil then
    begin
      if N.Sub_008967B4('feGlow', False) then Include(Elements, feGlow);
      if N.Sub_008967B4('feRing', False) then Include(Elements, feRing);
      if N.Sub_008967B4('feStreaks', False) then Include(Elements, feStreaks);
      if N.Sub_008967B4('feRays', False) then Include(Elements, feRays);
      if N.Sub_008967B4('feSecondaries', False) then Include(Elements, feSecondaries);
    end;
    FLensFlare.Elements := Elements;
    FLensFlare.Dynamic := Root.Sub_008967B4('dynamic', True);
    FLensFlare.Visible := Root.Sub_008967B4('visible', True);
    FLensFlare.GlowGradient.Sub_00580284(Root.Sub_008959F8('glowgradient'));
    FLensFlare.RingGradient.Sub_00580284(Root.Sub_008959F8('ringgradient'));
    FLensFlare.StreaksGradient.Sub_00580284(Root.Sub_008959F8('streaksgradient'));
    FLensFlare.RaysGradient.Sub_00580284(Root.Sub_008959F8('raysgradient'));
    FLensFlare.SecondariesGradient.Sub_00580284(Root.Sub_008959F8('secondariesgradient'));

    FTexturedLensFlare.Size := Root.Sub_00896A8C('texturedsize', 50);
    FTexturedLensFlare.Seed := Root.Sub_00896A8C('texturedseed', 50);
    FTexturedLensFlare.NumSecs := Root.Sub_00896A8C('texturednumsecs', 4);
    FTexturedLensFlare.AutoZTest := Root.Sub_008967B4('texturedautoztest', True);
    FTexturedLensFlare.Visible := Root.Sub_008967B4('texturedvisible', True);
    FTexturedLensFlare.ImgGlow.Sub_004ED970(Root.Sub_008959F8('imgglow'));
    FTexturedLensFlare.ImgGlowSec.Sub_004ED970(Root.Sub_008959F8('imgglowsec'));
    FTexturedLensFlare.ImgRays.Sub_004ED970(Root.Sub_008959F8('imgrays'));
    FTexturedLensFlare.ImgSecondaries.Sub_004ED970(Root.Sub_008959F8('imgsecondaries'));
    FTexturedLensFlare.ImgSec0.Sub_004ED970(Root.Sub_008959F8('imgsec0'));
    FTexturedLensFlare.ImgSec1.Sub_004ED970(Root.Sub_008959F8('imgsec1'));
    FTexturedLensFlare.ImgSec2.Sub_004ED970(Root.Sub_008959F8('imgsec2'));
    FTexturedLensFlare.ImgSec3.Sub_004ED970(Root.Sub_008959F8('imgsec3'));
    FTexturedLensFlare.ImgSec4.Sub_004ED970(Root.Sub_008959F8('imgsec4'));
    FTexturedLensFlare.ImgSec5.Sub_004ED970(Root.Sub_008959F8('imgsec5'));
    FTexturedLensFlare.GlowScaleX := Root.Sub_00896B1C('GlowScaleX', 1);
    FTexturedLensFlare.GlowScaleY := Root.Sub_00896B1C('GlowScaleY', 1);
    FTexturedLensFlare.GlowSecScaleX := Root.Sub_00896B1C('GlowSecScaleX', 1);
    FTexturedLensFlare.GlowSecScaleY := Root.Sub_00896B1C('GlowSecScaleY', 1);
    FTexturedLensFlare.RaysScaleX := Root.Sub_00896B1C('RaysScaleX', 1);
    FTexturedLensFlare.RaysScaleY := Root.Sub_00896B1C('RaysScaleY', 1);
    FTexturedLensFlare.RingScaleX := Root.Sub_00896B1C('RingScaleX', 1);
    FTexturedLensFlare.RingScaleY := Root.Sub_00896B1C('RingScaleY', 1);
    FTexturedLensFlare.RingMulX := Root.Sub_00896B1C('RingMulX', 1.1);
    FTexturedLensFlare.RingMulY := Root.Sub_00896B1C('RingMulY', 1.1);
    FTexturedLensFlare.SecondariesScaleX := Root.Sub_00896B1C('SecondariesScaleX', 1);
    FTexturedLensFlare.SecondariesScaleY := Root.Sub_00896B1C('SecondariesScaleY', 1);
    FTexturedLensFlare.Sec0ScaleX := Root.Sub_00896B1C('Sec0ScaleX', 1);
    FTexturedLensFlare.Sec0ScaleY := Root.Sub_00896B1C('Sec0ScaleY', 1);
    FTexturedLensFlare.Sec0MulX := Root.Sub_00896B1C('Sec0MulX', 1.15);
    FTexturedLensFlare.Sec0MulY := Root.Sub_00896B1C('Sec0MulY', 1.15);
    FTexturedLensFlare.Sec1ScaleX := Root.Sub_00896B1C('Sec1ScaleX', 1);
    FTexturedLensFlare.Sec1ScaleY := Root.Sub_00896B1C('Sec1ScaleY', 1);
    FTexturedLensFlare.Sec1MulX := Root.Sub_00896B1C('Sec1MulX', 1.2);
    FTexturedLensFlare.Sec1MulY := Root.Sub_00896B1C('Sec1MulY', 1.2);
    FTexturedLensFlare.Sec2ScaleX := Root.Sub_00896B1C('Sec2ScaleX', 1);
    FTexturedLensFlare.Sec2ScaleY := Root.Sub_00896B1C('Sec2ScaleY', 1);
    FTexturedLensFlare.Sec2MulX := Root.Sub_00896B1C('Sec2MulX', 1.25);
    FTexturedLensFlare.Sec2MulY := Root.Sub_00896B1C('Sec2MulY', 1.25);
    FTexturedLensFlare.Sec3ScaleX := Root.Sub_00896B1C('Sec3ScaleX', 1);
    FTexturedLensFlare.Sec3ScaleY := Root.Sub_00896B1C('Sec3ScaleY', 1);
    FTexturedLensFlare.Sec3MulX := Root.Sub_00896B1C('Sec3MulX', 1.3);
    FTexturedLensFlare.Sec3MulY := Root.Sub_00896B1C('Sec3MulY', 1.3);
    FTexturedLensFlare.Sec4ScaleX := Root.Sub_00896B1C('Sec4ScaleX', 1);
    FTexturedLensFlare.Sec4ScaleY := Root.Sub_00896B1C('Sec4ScaleY', 1);
    FTexturedLensFlare.Sec4MulX := Root.Sub_00896B1C('Sec4MulX', 1.35);
    FTexturedLensFlare.Sec4MulY := Root.Sub_00896B1C('Sec4MulY', 1.35);
    FTexturedLensFlare.Sec5ScaleX := Root.Sub_00896B1C('Sec5ScaleX', 1);
    FTexturedLensFlare.Sec5ScaleY := Root.Sub_00896B1C('Sec5ScaleY', 1);
    FTexturedLensFlare.Sec5MulX := Root.Sub_00896B1C('Sec5MulX', 1.4);
    FTexturedLensFlare.Sec5MulY := Root.Sub_00896B1C('Sec5MulY', 1.4);
    FTexturedLensFlare.InterpTime := Root.Sub_00896A8C('InterpolationTime', 300);
    FTexturedLensFlare.OffsetX := Root.Sub_00896B1C('OffsetX', 0);
    FTexturedLensFlare.OffsetY := Root.Sub_00896B1C('OffsetY', 0);
    Textured := Root.Sub_008967B4('lensflaretextured', True);
    FTexturedLensFlare.Visible := Textured;
    FLensFlare.Visible := not Textured;
  end;
  Doc.Free;
end;

{ TXLensFlareDataList }

constructor TXLensFlareDataList.Create;
begin
  inherited Create;
  FItems := TPersistentObjectList.Create;
end;

destructor TXLensFlareDataList.Destroy;
begin
  Sub_007E89F0;
  FItems.Free;
  inherited Destroy;
end;

function TXLensFlareDataList.Sub_007E89CC: TXLensFlareData;
begin
  Result := TXLensFlareData.Create;
  FItems.Sub_0089DD90(Result);
end;

procedure TXLensFlareDataList.Sub_007E89F0;
begin
  FItems.Sub_0089E1A0;
end;

function TXLensFlareDataList.Sub_007E89FC(const AFileName: String): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to FItems.Count - 1 do
    if SameText(AFileName, TXLensFlareData(FItems.Sub_0089DF30(I)).FFileName) then
    begin
      Result := I;
      Break;
    end;
end;

function TXLensFlareDataList.Sub_007E8A44(const AFileName: String): TXLensFlareData;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to FItems.Count - 1 do
    if SameText(AFileName, TXLensFlareData(FItems.Sub_0089DF30(I)).FFileName) then
    begin
      Result := TXLensFlareData(FItems.Sub_0089DF30(I));
      Break;
    end;
end;

function TXLensFlareDataList.Sub_007E8A94(const AFileName: String): TXLensFlareData;
var
  I: Integer;
begin
  I := Sub_007E89FC(AFileName);
  if I = -1 then
  begin
    Result := Sub_007E89CC;
    Result.FFileName := AFileName;
  end
  else
    Result := TXLensFlareData(FItems.Sub_0089DF30(I));
end;

{ TXLightPattern }

constructor TXLightPattern.Create(ACollection: TCollection);
begin
  inherited Create(ACollection);
  FID := '';
  FHDRIndex := -1;
  FColorTableIndex := -1;
  FSkyDome := '';
  FLensFlareFile := '';
  FLightSourceDataList := TXLightSourceDataList.Create(TXLightPatterns(ACollection));
  FSkyVisible := True;
  FSkyActive := True;
  FSkyUpStartAngle := 0;
  FSkyUpStopAngle := 90;
  FSkyUpStartColor := cColor_8F580C;
  FSkyUpStopColor := cColor_8F598C;
  FSkyUpSlices := 16;
  FSkyUpStacks := 4;
  FSkyUpStartAngleUV := 256;
  FSkyUpStopAngleUV := 90;
  FSkyDownStartAngle := -35;
  FSkyDownStopAngle := 0;
  FSkyDownStartColor := cColor_8F598C;
  FSkyDownStopColor := cColor_8F580C;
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
  FSkyScaleFactor := AffineVectorMake3(1, 0.8, 1);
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
  FAirWindVector := VectorMake4(0, 0, 0, 0);
  FAirWindVectorTarget := VectorMake4(0, 0, 0, 0);
  FAirWindIntervalTarget := 0;
end;

destructor TXLightPattern.Destroy;
begin
  FLightSourceDataList.Free;
  inherited Destroy;
end;

procedure TXLightPattern.Assign(Source: TPersistent);
var
  S: TXLightPattern;
begin
  if Source is TXLightPattern then
  begin
    S := TXLightPattern(Source);
    FID := S.FID;
    FHDRIndex := S.FHDRIndex;
    FColorTableIndex := S.FColorTableIndex;
    FSkyDome := S.FSkyDome;
    FLensFlareFile := S.FLensFlareFile;
    FLightSourceDataList.Sub_007E6DF0(S.FLightSourceDataList);
    FSkyVisible := S.FSkyVisible;
    FSkyActive := S.FSkyActive;
    FSkyUpStartAngle := S.FSkyUpStartAngle;
    FSkyUpStopAngle := S.FSkyUpStopAngle;
    FSkyUpStartColor := S.FSkyUpStartColor;
    FSkyUpStopColor := S.FSkyUpStopColor;
    FSkyUpSlices := S.FSkyUpSlices;
    FSkyUpStacks := S.FSkyUpStacks;
    FSkyUpStartAngleUV := S.FSkyUpStartAngleUV;
    FSkyUpStopAngleUV := S.FSkyUpStopAngleUV;
    FSkyDownStartAngle := S.FSkyDownStartAngle;
    FSkyDownStopAngle := S.FSkyDownStopAngle;
    FSkyDownStartColor := S.FSkyDownStartColor;
    FSkyDownStopColor := S.FSkyDownStopColor;
    FSkyDownSlices := S.FSkyDownSlices;
    FSkyDownStacks := S.FSkyDownStacks;
    FSkyDownStartAngleUV := S.FSkyDownStartAngleUV;
    FSkyDownStopAngleUV := S.FSkyDownStopAngleUV;
    FSkyStarsVisible := S.FSkyStarsVisible;
    FSkyStarsActive := S.FSkyStarsActive;
    FSkyStarsTwinkle := S.FSkyStarsTwinkle;
    FSkyStarsRadius := S.FSkyStarsRadius;
    FSkyStarsMaxStarsCount := S.FSkyStarsMaxStarsCount;
    FSkyStarsStartHour := S.FSkyStarsStartHour;
    FSkyStarsEndHour := S.FSkyStarsEndHour;
    FSkyScaleFactor := S.FSkyScaleFactor;
    FSkyFocalLength := S.FSkyFocalLength;
    FSkySceneScaleX := S.FSkySceneScaleX;
    FSkySceneScaleY := S.FSkySceneScaleY;
    FDateTimeYear := S.FDateTimeYear;
    FDateTimeMonth := S.FDateTimeMonth;
    FDateTimeDay := S.FDateTimeDay;
    FDateTimeHour := S.FDateTimeHour;
    FDateTimeMinute := S.FDateTimeMinute;
    FDateTimeSecond := S.FDateTimeSecond;
    FDateTimeEnable := S.FDateTimeEnable;
    FCloudsBlockHorizon := S.FCloudsBlockHorizon;
    FCloudsBlockHeight := S.FCloudsBlockHeight;
    FCloudsBlockSpeedFactor := S.FCloudsBlockSpeedFactor;
    FCloudsBlockFogDensity := S.FCloudsBlockFogDensity;
    FCloudsBlockVisible := S.FCloudsBlockVisible;
    FCloudsBlockActive := S.FCloudsBlockActive;
    FAirActive := S.FAirActive;
    FAirWeather := S.FAirWeather;
    FAirWeatherTarget := S.FAirWeatherTarget;
    FAirWeatherIntervalTarget := S.FAirWeatherIntervalTarget;
    FAirWeatherRandom := S.FAirWeatherRandom;
    FAirWeatherRandomStart := S.FAirWeatherRandomStart;
    FAirWeatherRandomEnd := S.FAirWeatherRandomEnd;
    FAirWindRandom := S.FAirWindRandom;
    FAirWindVector := S.FAirWindVector;
    FAirWindVectorTarget := S.FAirWindVectorTarget;
    FAirWindIntervalTarget := S.FAirWindIntervalTarget;
  end;
end;

procedure TXLightPattern.Sub_007E9058(Node: TOSWParserStruct);
var
  Sky: TXSkyDome;
begin
  if Node = nil then Exit;
  FID := Node.Sub_00896BAC('ID', '');
  FHDRIndex := Node.Sub_00896A8C('HDRIndex', 0);
  FColorTableIndex := Node.Sub_00896A8C('ColorTableIndex', 0);
  FSkyDome := Node.Sub_00896BAC('SkyDome', '');
  FLensFlareFile := Node.Sub_00896BAC('LensFlareFile', '');
  Sky := ProjectEnvironment(TXLightPatterns(Collection).FProject).SkyDome;
  FLightSourceDataList.Sub_007E7560(Node.Sub_008959F8('LightSourceManager'));
  FSkyVisible := Node.Sub_008967B4('SkyVisible', Sky.Visible);
  FSkyActive := Node.Sub_008967B4('SkyActive', Sky.Active);
  FSkyUpStartAngle := Node.Sub_00896B1C('SkyUpStartAngle', Sky.UpSkyDomeBand.StartAngle);
  FSkyUpStopAngle := Node.Sub_00896B1C('SkyUpStopAngle', Sky.UpSkyDomeBand.StopAngle);
  FSkyUpStartColor := Node.Sub_00896CD4('SkyUpStartColor', Sky.UpSkyDomeBand.StartColor.Color, 4);
  FSkyUpStopColor := Node.Sub_00896CD4('SkyUpStopColor', Sky.UpSkyDomeBand.StopColor.Color, 4);
  FSkyUpSlices := Node.Sub_00896A8C('SkyUpSlices', Sky.UpSkyDomeBand.Slices);
  FSkyUpStacks := Node.Sub_00896A8C('SkyUpStacks', Sky.UpSkyDomeBand.Stacks);
  FSkyUpStartAngleUV := Node.Sub_00896B1C('SkyUpStartAngleUV', Sky.UpSkyDomeBand.StartAngleUV);
  FSkyUpStopAngleUV := Node.Sub_00896B1C('SkyUpStopAngleUV', Sky.UpSkyDomeBand.StopAngleUV);
  FSkyDownStartAngle := Node.Sub_00896B1C('SkyDownStartAngle', Sky.DownSkyDomeBand.StartAngle);
  FSkyDownStopAngle := Node.Sub_00896B1C('SkyDownStopAngle', Sky.DownSkyDomeBand.StopAngle);
  FSkyDownStartColor := Node.Sub_00896CD4('SkyDownStartColor', Sky.DownSkyDomeBand.StartColor.Color, 4);
  FSkyDownStopColor := Node.Sub_00896CD4('SkyDownStopColor', Sky.DownSkyDomeBand.StopColor.Color, 4);
  FSkyDownSlices := Node.Sub_00896A8C('SkyDownSlices', Sky.DownSkyDomeBand.Slices);
  FSkyDownStacks := Node.Sub_00896A8C('SkyDownStacks', Sky.DownSkyDomeBand.Stacks);
  FSkyDownStartAngleUV := Node.Sub_00896B1C('SkyDownStartAngleUV', Sky.DownSkyDomeBand.StartAngleUV);
  FSkyDownStopAngleUV := Node.Sub_00896B1C('SkyDownStopAngleUV', Sky.DownSkyDomeBand.StopAngleUV);
  FSkyStarsVisible := Node.Sub_008967B4('SkyStarsVisible', Sky.Stars.Visible);
  FSkyStarsActive := Node.Sub_008967B4('SkyStarsActive', Sky.Stars.Active);
  FSkyStarsTwinkle := Node.Sub_008967B4('SkyStarsTwinkle', Sky.Stars.Twinkle);
  FSkyStarsRadius := Node.Sub_00896B1C('SkyStarsRadius', Sky.Stars.Radius);
  FSkyStarsMaxStarsCount := Node.Sub_00896A8C('SkyStarsMaxStarsCount', Sky.Stars.MaxStarsCount);
  FSkyStarsStartHour := Node.Sub_00896A8C('SkyStarsStartHour', Sky.Stars.StartHour);
  FSkyStarsEndHour := Node.Sub_00896A8C('SkyStarsEndHour', Sky.Stars.EndHour);
  FSkyScaleFactor := Node.Sub_008974F4('SkyScaleFactor', Sky.ScaleFactor.Sub_00890D28, 3);
  FSkyFocalLength := Node.Sub_00896B1C('SkyFocalLength', Sky.FocalLength);
  FSkySceneScaleX := Node.Sub_00896B1C('SkySceneScaleX', Sky.SceneScaleX);
  FSkySceneScaleY := Node.Sub_00896B1C('SkySceneScaleY', Sky.SceneScaleY);
  FDateTimeYear := Node.Sub_00896A8C('DateTimeYear', 0);
  FDateTimeMonth := Node.Sub_00896A8C('DateTimeMonth', 0);
  FDateTimeDay := Node.Sub_00896A8C('DateTimeDay', 0);
  FDateTimeHour := Node.Sub_00896A8C('DateTimeHour', 0);
  FDateTimeMinute := Node.Sub_00896A8C('DateTimeMinute', 0);
  FDateTimeSecond := Node.Sub_00896A8C('DateTimeSecond', 0);
  FDateTimeEnable := Node.Sub_008967B4('DateTimeEnable', False);
  FCloudsBlockHorizon := Node.Sub_00896B1C('CloudsBlockHorizon', 0);
  FCloudsBlockHeight := Node.Sub_00896B1C('CloudsBlockHeight', 0);
  FCloudsBlockSpeedFactor := Node.Sub_00896B1C('CloudsBlockSpeedFactor', 0);
  FCloudsBlockFogDensity := Node.Sub_00896B1C('CloudsBlockFogDensity', 0);
  FCloudsBlockVisible := Node.Sub_008967B4('CloudsBlockVisible', False);
  FCloudsBlockActive := Node.Sub_008967B4('CloudsBlockActive', False);
  FAirActive := Node.Sub_008967B4('AirActive', False);
  FAirWeather := Node.Sub_00896A8C('AirWeather', 0);
  FAirWeatherTarget := Node.Sub_00896A8C('AirWeatherTarget', 0);
  FAirWeatherIntervalTarget := Node.Sub_00896A8C('AirWeatherIntervalTarget', 0);
  FAirWeatherRandom := Node.Sub_008967B4('AirWeatherRandom', False);
  FAirWeatherRandomStart := Node.Sub_00896A8C('AirWeatherRandomStart', 0);
  FAirWeatherRandomEnd := Node.Sub_00896A8C('AirWeatherRandomEnd', 0);
  FAirWindRandom := Node.Sub_008967B4('AirWindRandom', False);
  FAirWindVector := Node.Sub_00896CD4('AirWindVector', VectorMake4(0, 0, 0, 0), 4);
  FAirWindVectorTarget := Node.Sub_00896CD4('AirWindVectorTarget', VectorMake4(0, 0, 0, 0), 4);
  FAirWindIntervalTarget := Node.Sub_00896A8C('AirWindIntervalTarget', 0);
end;

{ TXLightPatterns }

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

function TXLightPatterns.Sub_007E9D9C: TXLightPattern;
begin
  Result := TXLightPattern(Add);
end;

function TXLightPatterns.Sub_007E9DA8(const AID: String): TXLightPattern;
var
  I, N: Integer;
begin
  Result := nil;
  N := Count;
  for I := 0 to N - 1 do
    if SameText(Sub_007E9E34(I).FID, AID) then
    begin
      Result := Sub_007E9E34(I);
      Break;
    end;
end;

function TXLightPatterns.Sub_007E9E34(Index: Integer): TXLightPattern;
begin
  if (Index >= 0) and (Index < Count) then
    Result := TXLightPattern(Items[Index])
  else
    Result := nil;
end;

procedure TXLightPatterns.Sub_007E9E5C(const AFileName: String);
var
  Stream: TStream;
begin
  if Sub_004C3618(AFileName) then
  begin
    Stream := Sub_004C32FC(AFileName, $20, False);
    try
      Sub_007E9EC8(Stream);
      FFileName := AFileName;
    finally
      Stream.Free;
    end;
  end;
end;

procedure TXLightPatterns.Sub_007E9EC8(Stream: TStream);
var
  Doc: TOSWParserEx;
  Group: TOSWParserStruct;
  I, N: Integer;
  Pattern: TXLightPattern;
begin
  Doc := TOSWParserEx.Create;
  Doc.Sub_0089917C(Stream);
  if Doc.Sub_0089909C <> 0 then
  begin
    Group := Doc.Sub_008990A4(0).Sub_008959F8('LightPatterns');
    if Group <> nil then
    begin
      Clear;
      N := Group.Sub_008959B0;
      for I := 0 to N - 1 do
      begin
        Pattern := Sub_007E9D9C;
        Pattern.Sub_007E9058(Group.Sub_00895D5C(I));
      end;
    end;
  end;
  Doc.Free;
end;

procedure TXLightPatterns.Sub_007E9F78(const AID: String);
begin
  Sub_007E9FB0(Sub_007E9DA8(AID));
end;

procedure TXLightPatterns.Sub_007E9F94(Index: Integer);
begin
  Sub_007E9FB0(Sub_007E9E34(Index));
end;

procedure TXLightPatterns.Sub_007E9FB0(Pattern: TXLightPattern);
var
  Project: TXProject;
  Env: TXEnvironment;
  LF: TXLensFlareData;
begin
  if Pattern = nil then Exit;
  Project := TXProject(FProject);
  Project.RenderTree.PHDR.Presets.CurrentHDRIndex := Pattern.FHDRIndex;
  Project.Environment.ColorTableInterface.CurrTableInd := Pattern.FColorTableIndex;
  Project.Environment.SkyDome.Material.LibMaterialName := Pattern.FSkyDome;
  Project.Environment.SkyDome.BlendLibMaterial := nil;
  Project.Environment.SkyDome.BlendMode := False;
  Env := Project.Environment;
  if not SameText(Env.LensFlareFileName, Pattern.FLensFlareFile) then
  begin
    LF := FLensFlareDataList.Sub_007E8A44(Pattern.FLensFlareFile);
    if (LF <> nil) and LF.Sub_007E79C0 then
      Project.Environment.Sub_0059DE7C(LF)
    else
      Project.Environment.Sub_0059EA68(Pattern.FLensFlareFile);
  end;
  if Pattern.FLightSourceDataList.Sub_007E6E84 > 0 then
    Pattern.FLightSourceDataList.Sub_007E6F88;
  Env := Project.Environment;
  Env.SkyDome.Visible := Pattern.FSkyVisible;
  Env.SkyDome.Active := Pattern.FSkyActive;
  Env.SkyDome.UpSkyDomeBand.StartAngle := Pattern.FSkyUpStartAngle;
  Env.SkyDome.UpSkyDomeBand.StopAngle := Pattern.FSkyUpStopAngle;
  Env.SkyDome.UpSkyDomeBand.StartColor.Sub_004E9A90(Pattern.FSkyUpStartColor);
  Env.SkyDome.UpSkyDomeBand.StopColor.Sub_004E9A90(Pattern.FSkyUpStopColor);
  Env.SkyDome.UpSkyDomeBand.Slices := Pattern.FSkyUpSlices;
  Env.SkyDome.UpSkyDomeBand.Stacks := Pattern.FSkyUpStacks;
  Env.SkyDome.UpSkyDomeBand.StartAngleUV := Pattern.FSkyUpStartAngleUV;
  Env.SkyDome.UpSkyDomeBand.StopAngleUV := Pattern.FSkyUpStopAngleUV;
  Env.SkyDome.DownSkyDomeBand.StartAngle := Pattern.FSkyDownStartAngle;
  Env.SkyDome.DownSkyDomeBand.StopAngle := Pattern.FSkyDownStopAngle;
  Env.SkyDome.DownSkyDomeBand.StartColor.Sub_004E9A90(Pattern.FSkyDownStartColor);
  Env.SkyDome.DownSkyDomeBand.StopColor.Sub_004E9A90(Pattern.FSkyDownStopColor);
  Env.SkyDome.DownSkyDomeBand.Slices := Pattern.FSkyDownSlices;
  Env.SkyDome.DownSkyDomeBand.Stacks := Pattern.FSkyDownStacks;
  Env.SkyDome.DownSkyDomeBand.StartAngleUV := Pattern.FSkyDownStartAngleUV;
  Env.SkyDome.DownSkyDomeBand.StopAngleUV := Pattern.FSkyDownStopAngleUV;
  Env.SkyDome.Stars.Visible := Pattern.FSkyStarsVisible;
  Env.SkyDome.Stars.Active := Pattern.FSkyStarsActive;
  Env.SkyDome.Stars.Twinkle := Pattern.FSkyStarsTwinkle;
  Env.SkyDome.Stars.Radius := Pattern.FSkyStarsRadius;
  Env.SkyDome.Stars.MaxStarsCount := Pattern.FSkyStarsMaxStarsCount;
  Env.SkyDome.Stars.StartHour := Pattern.FSkyStarsStartHour;
  Env.SkyDome.Stars.EndHour := Pattern.FSkyStarsEndHour;
  Env.SkyDome.ScaleFactor.Sub_00890D00(Pattern.FSkyScaleFactor);
  Env.SkyDome.FocalLength := Pattern.FSkyFocalLength;
  Env.SkyDome.SceneScaleX := Pattern.FSkySceneScaleX;
  Env.SkyDome.SceneScaleY := Pattern.FSkySceneScaleY;
  Env.DateTimeManager.Year := Pattern.FDateTimeYear;
  Env.DateTimeManager.Month := Pattern.FDateTimeMonth;
  Env.DateTimeManager.Day := Pattern.FDateTimeDay;
  Env.DateTimeManager.Hour := Pattern.FDateTimeHour;
  Env.DateTimeManager.Minute := Pattern.FDateTimeMinute;
  Env.DateTimeManager.Second := Pattern.FDateTimeSecond;
  Env.DateTimeManager.Enabled := Pattern.FDateTimeEnable;
  Env.CloudsBlock.Horizont := Pattern.FCloudsBlockHorizon;
  Env.CloudsBlock.Height := Pattern.FCloudsBlockHeight;
  Env.CloudsBlock.SpeedFactor := Pattern.FCloudsBlockSpeedFactor;
  Env.CloudsBlock.FogDensity := Pattern.FCloudsBlockFogDensity;
  Env.CloudsBlock.Visible := Pattern.FCloudsBlockVisible;
  Env.CloudsBlock.Active := Pattern.FCloudsBlockActive;
  Env.Air.Active := Pattern.FAirActive;
  Env.Air.Sub_0058EAD0(Pattern.FAirWeather);
  Env.Air.Sub_0058EB00(Pattern.FAirWeatherTarget);
  Env.Air.Sub_0058EB90(Pattern.FAirWeatherIntervalTarget);
  Env.Air.Sub_0058EBFC(Pattern.FAirWeatherRandom);
  Env.Air.Sub_0058EC00(Pattern.FAirWeatherRandomStart);
  Env.Air.Sub_0058EC08(Pattern.FAirWeatherRandomEnd);
  Env.Air.Sub_0058ED04(Pattern.FAirWindRandom);
  Env.Air.Sub_0058EC10(Pattern.FAirWindVector);
  Env.Air.Sub_0058EC20(Pattern.FAirWindVectorTarget);
  Env.Air.Sub_0058EC94(Pattern.FAirWindIntervalTarget);
end;

procedure TXLightPatterns.Sub_007EA618(const AID: String);
var
  Pattern: TXLightPattern;
  Env: TXEnvironment;
  V: TAffineVector;
  CurLF, NewLF: TXLensFlareData;
begin
  if Sub_007EB634 then Exit;
  SetBlendToPatternID(AID);
  FBlendToPatternLerp := 0;
  Pattern := Sub_007E9E34(FBlendToPatternIndex);
  if Pattern = nil then Exit;
  Env := TXProject(FProject).Environment;
  FLightSourceDataList.Sub_007E6EAC;
  FStartSkyVisible := Env.SkyDome.Visible;
  FStartSkyActive := Env.SkyDome.Active;
  FStartSkyUpStartAngle := Env.SkyDome.UpSkyDomeBand.StartAngle;
  FStartSkyUpStopAngle := Env.SkyDome.UpSkyDomeBand.StopAngle;
  FStartSkyUpStartColor := Env.SkyDome.UpSkyDomeBand.StartColor.Color;
  FStartSkyUpStopColor := Env.SkyDome.UpSkyDomeBand.StopColor.Color;
  FStartSkyUpSlices := Env.SkyDome.UpSkyDomeBand.Slices;
  FStartSkyUpStacks := Env.SkyDome.UpSkyDomeBand.Stacks;
  FStartSkyUpStartAngleUV := Env.SkyDome.UpSkyDomeBand.StartAngleUV;
  FStartSkyUpStopAngleUV := Env.SkyDome.UpSkyDomeBand.StopAngleUV;
  FStartSkyDownStartAngle := Env.SkyDome.DownSkyDomeBand.StartAngle;
  FStartSkyDownStopAngle := Env.SkyDome.DownSkyDomeBand.StopAngle;
  FStartSkyDownStartColor := Env.SkyDome.DownSkyDomeBand.StartColor.Color;
  FStartSkyDownStopColor := Env.SkyDome.DownSkyDomeBand.StopColor.Color;
  FStartSkyDownSlices := Env.SkyDome.DownSkyDomeBand.Slices;
  FStartSkyDownStacks := Env.SkyDome.DownSkyDomeBand.Stacks;
  FStartSkyDownStartAngleUV := Env.SkyDome.DownSkyDomeBand.StartAngleUV;
  FStartSkyDownStopAngleUV := Env.SkyDome.DownSkyDomeBand.StopAngleUV;
  FStartSkyStarsVisible := Env.SkyDome.Stars.Visible;
  FStartSkyStarsActive := Env.SkyDome.Stars.Active;
  FStartSkyStarsTwinkle := Env.SkyDome.Stars.Twinkle;
  FStartSkyStarsRadius := Env.SkyDome.Stars.Radius;
  FStartSkyStarsMaxStarsCount := Env.SkyDome.Stars.MaxStarsCount;
  FStartSkyStarsStartHour := Env.SkyDome.Stars.StartHour;
  FStartSkyStarsEndHour := Env.SkyDome.Stars.EndHour;
  V := Env.SkyDome.ScaleFactor.Sub_00890D28;
  FStartSkyScaleFactor[0] := V[0];
  FStartSkyScaleFactor[1] := V[1];
  FStartSkyScaleFactor[2] := V[2];
  FStartSkyFocalLength := Env.SkyDome.FocalLength;
  FStartSkySceneScaleX := Env.SkyDome.SceneScaleX;
  FStartSkySceneScaleY := Env.SkyDome.SceneScaleY;
  FStartDateTimeYear := Env.DateTimeManager.Year;
  FStartDateTimeMonth := Env.DateTimeManager.Month;
  FStartDateTimeDay := Env.DateTimeManager.Day;
  FStartDateTimeHour := Env.DateTimeManager.Hour;
  FStartDateTimeMinute := Env.DateTimeManager.Minute;
  FStartDateTimeSecond := Env.DateTimeManager.Second;
  FStartDateTimeEnable := Env.DateTimeManager.Enabled;
  FStartCloudsBlockHorizon := Env.CloudsBlock.Horizont;
  FStartCloudsBlockHeight := Env.CloudsBlock.Height;
  FStartCloudsBlockSpeedFactor := Env.CloudsBlock.SpeedFactor;
  FStartCloudsBlockFogDensity := Env.CloudsBlock.FogDensity;
  FStartCloudsBlockVisible := Env.CloudsBlock.Visible;
  FStartCloudsBlockActive := Env.CloudsBlock.Active;
  FStartAirActive := Env.Air.Active;
  FStartAirWeather := Env.Air.Weather;
  FStartAirWeatherTarget := Env.Air.WeatherTarget;
  FStartAirWeatherIntervalTarget := Env.Air.WeatherIntervalTarget;
  FStartAirWeatherRandom := Env.Air.WeatherRandom;
  FStartAirWeatherRandomStart := Env.Air.WeatherRandomStart;
  FStartAirWeatherRandomEnd := Env.Air.WeatherRandomEnd;
  FStartAirWindRandom := Env.Air.WindRandom;
  FStartAirWindVector := Env.Air.WindVector;
  FStartAirWindVectorTarget := Env.Air.WindVectorTarget;
  FStartAirWindIntervalTarget := Env.Air.WindIntervalTarget;
  Env.SkyDome.BlendLibMaterial := Env.SkyDome.Material.MaterialLibrary.Sub_004F20B4(Pattern.FSkyDome);
  Env.SkyDome.BlendAlpha := 0;
  Env.SkyDome.BlendMode := True;
  CurLF := FLensFlareDataList.Sub_007E8A94(Env.LensFlareFileName);
  NewLF := FLensFlareDataList.Sub_007E8A94(Pattern.FLensFlareFile);
  if not CurLF.Sub_007E79C0 then
    CurLF.Sub_007E79C8(CurLF.FFileName);
  if not NewLF.Sub_007E79C0 then
    NewLF.Sub_007E79C8(NewLF.FFileName);
end;

function TXLightPatterns.Sub_007EAB10(const AID: String): Integer;
var
  I, N: Integer;
begin
  Result := -1;
  N := Count;
  for I := 0 to N - 1 do
    if SameText(Sub_007E9E34(I).FID, AID) then
    begin
      Result := I;
      Break;
    end;
end;

procedure TXLightPatterns.Sub_007EAB5C(var DeltaTime: Double);
var
  OldLerp, T: Single;
  N: TXLightPattern;
  X: TXEnvironment;
begin
  if (FBlendToPatternInterval <= 0) or (FBlendToPatternIndex < 0) or (Count <= FBlendToPatternIndex) then Exit;
  OldLerp := FBlendToPatternLerp;
  FBlendToPatternLerp := TXProject(FProject).DateTimeManager.GetCurrentIntervalFactor * (DeltaTime * 1000) /
    FBlendToPatternInterval + FBlendToPatternLerp;
  N := Sub_007E9E34(FBlendToPatternIndex);
  if N <> nil then
  begin
    X := TXProject(FProject).Environment;
    T := FBlendToPatternLerp;
    FLightSourceDataList.Sub_007E73CC(N.FLightSourceDataList, T);
    X.SkyDome.Visible := LerpBool(FStartSkyVisible, N.FSkyVisible, T);
    X.SkyDome.Active := LerpBool(FStartSkyActive, N.FSkyActive, T);
    X.SkyDome.UpSkyDomeBand.StartAngle := LerpSingle(FStartSkyUpStartAngle, N.FSkyUpStartAngle, T);
    X.SkyDome.UpSkyDomeBand.StopAngle := LerpSingle(FStartSkyUpStopAngle, N.FSkyUpStopAngle, T);
    X.SkyDome.UpSkyDomeBand.StartColor.Sub_004E9A90(LerpVector(FStartSkyUpStartColor, N.FSkyUpStartColor, T));
    X.SkyDome.UpSkyDomeBand.StopColor.Sub_004E9A90(LerpVector(FStartSkyUpStopColor, N.FSkyUpStopColor, T));
    X.SkyDome.UpSkyDomeBand.Slices := RoundSingle(LerpSingle(FStartSkyUpSlices, N.FSkyUpSlices, T));
    X.SkyDome.UpSkyDomeBand.Stacks := RoundSingle(LerpSingle(FStartSkyUpStacks, N.FSkyUpStacks, T));
    X.SkyDome.UpSkyDomeBand.StartAngleUV := LerpSingle(FStartSkyUpStartAngleUV, N.FSkyUpStartAngleUV, T);
    X.SkyDome.UpSkyDomeBand.StopAngleUV := LerpSingle(FStartSkyUpStopAngleUV, N.FSkyUpStopAngleUV, T);
    X.SkyDome.DownSkyDomeBand.StartAngle := LerpSingle(FStartSkyDownStartAngle, N.FSkyDownStartAngle, T);
    X.SkyDome.DownSkyDomeBand.StopAngle := LerpSingle(FStartSkyDownStopAngle, N.FSkyDownStopAngle, T);
    X.SkyDome.DownSkyDomeBand.StartColor.Sub_004E9A90(LerpVector(FStartSkyDownStartColor, N.FSkyDownStartColor, T));
    X.SkyDome.DownSkyDomeBand.StopColor.Sub_004E9A90(LerpVector(FStartSkyDownStopColor, N.FSkyDownStopColor, T));
    X.SkyDome.DownSkyDomeBand.Slices := RoundSingle(LerpSingle(FStartSkyDownSlices, N.FSkyDownSlices, T));
    X.SkyDome.DownSkyDomeBand.Stacks := RoundSingle(LerpSingle(FStartSkyDownStacks, N.FSkyDownStacks, T));
    X.SkyDome.DownSkyDomeBand.StartAngleUV := LerpSingle(FStartSkyDownStartAngleUV, N.FSkyDownStartAngleUV, T);
    X.SkyDome.DownSkyDomeBand.StopAngleUV := LerpSingle(FStartSkyDownStopAngleUV, N.FSkyDownStopAngleUV, T);
    X.SkyDome.Stars.Visible := LerpBool(FStartSkyStarsVisible, N.FSkyStarsVisible, T);
    X.SkyDome.Stars.Active := LerpBool(FStartSkyStarsActive, N.FSkyStarsActive, T);
    X.SkyDome.Stars.Twinkle := LerpBool(FStartSkyStarsTwinkle, N.FSkyStarsTwinkle, T);
    X.SkyDome.Stars.Radius := LerpSingle(FStartSkyStarsRadius, N.FSkyStarsRadius, T);
    X.SkyDome.Stars.MaxStarsCount := RoundSingle(LerpSingle(FStartSkyStarsMaxStarsCount, N.FSkyStarsMaxStarsCount, T));
    X.SkyDome.Stars.StartHour := RoundSingle(LerpSingle(FStartSkyStarsStartHour, N.FSkyStarsStartHour, T));
    X.SkyDome.Stars.EndHour := RoundSingle(LerpSingle(FStartSkyStarsEndHour, N.FSkyStarsEndHour, T));
    X.SkyDome.ScaleFactor.Sub_00890D00(LerpAffine(FStartSkyScaleFactor, N.FSkyScaleFactor, T));
    X.SkyDome.FocalLength := LerpSingle(FStartSkyFocalLength, N.FSkyFocalLength, T);
    X.SkyDome.SceneScaleX := LerpSingle(FStartSkySceneScaleX, N.FSkySceneScaleX, T);
    X.SkyDome.SceneScaleY := LerpSingle(FStartSkySceneScaleY, N.FSkySceneScaleY, T);
    X.DateTimeManager.Enabled := LerpBool(FStartDateTimeEnable, N.FDateTimeEnable, T);
    X.CloudsBlock.Horizont := LerpSingle(FStartCloudsBlockHorizon, N.FCloudsBlockHorizon, T);
    X.CloudsBlock.Height := LerpSingle(FStartCloudsBlockHeight, N.FCloudsBlockHeight, T);
    X.CloudsBlock.SpeedFactor := LerpSingle(FStartCloudsBlockSpeedFactor, N.FCloudsBlockSpeedFactor, T);
    X.CloudsBlock.FogDensity := LerpSingle(FStartCloudsBlockFogDensity, N.FCloudsBlockFogDensity, T);
    X.CloudsBlock.Visible := LerpBool(FStartCloudsBlockVisible, N.FCloudsBlockVisible, T);
    X.CloudsBlock.Active := LerpBool(FStartCloudsBlockActive, N.FCloudsBlockActive, T);
    X.Air.Active := LerpBool(FStartAirActive, N.FAirActive, T);
    X.Air.Sub_0058EAD0(RoundSingle(LerpSingle(FStartAirWeather, N.FAirWeather, T)));
    X.Air.Sub_0058EB00(RoundSingle(LerpSingle(FStartAirWeatherTarget, N.FAirWeatherTarget, T)));
    X.Air.Sub_0058EB90(RoundSingle(LerpSingle(FStartAirWeatherIntervalTarget, N.FAirWeatherIntervalTarget, T)));
    X.Air.Sub_0058EBFC(LerpBool(FStartAirWeatherRandom, N.FAirWeatherRandom, T));
    X.Air.Sub_0058EC00(RoundSingle(LerpSingle(FStartAirWeatherRandomStart, N.FAirWeatherRandomStart, T)));
    X.Air.Sub_0058EC08(RoundSingle(LerpSingle(FStartAirWeatherRandomEnd, N.FAirWeatherRandomEnd, T)));
    X.Air.Sub_0058ED04(LerpBool(FStartAirWindRandom, N.FAirWindRandom, T));
    X.Air.Sub_0058EC10(LerpVector(FStartAirWindVector, N.FAirWindVector, T));
    X.Air.Sub_0058EC20(LerpVector(FStartAirWindVectorTarget, N.FAirWindVectorTarget, T));
    X.Air.Sub_0058EC94(RoundSingle(LerpSingle(FStartAirWindIntervalTarget, N.FAirWindIntervalTarget, T)));
    X.Sub_0059DEBC(ClampInt(RoundSingle(OldLerp), 0, 1) <> ClampInt(RoundSingle(FBlendToPatternLerp), 0, 1));
    X.SkyDome.BlendAlpha := FBlendToPatternLerp;
  end;
  if FBlendToPatternLerp >= 1 then
  begin
    Sub_007E9F94(FBlendToPatternIndex);
    FBlendToPatternLerp := 0;
    FBlendToPatternIndex := -1;
  end;
end;

function TXLightPatterns.Sub_007EB634: Boolean;
begin
  if (FBlendToPatternInterval <= 0) or (FBlendToPatternIndex < 0) or (Count <= FBlendToPatternIndex) then
    Result := False
  else
    Result := True;
end;

procedure TXLightPatterns.Sub_007EB658;
begin
  if not Sub_007EB634 then Exit;
  FBlendToPatternLerp := 1;
  Sub_007E9F94(FBlendToPatternIndex);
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

procedure TXLightPatterns.SetBlendToPatternID(const Value: String);
begin
  SetBlendToPatternIndex(Sub_007EAB10(Value));
end;

function TXLightPatterns.GetBlendToPattern: TXLightPattern;
begin
  if (FBlendToPatternIndex >= 0) and (FBlendToPatternIndex < Count) then
    Result := Sub_007E9E34(FBlendToPatternIndex)
  else
    Result := nil;
end;

procedure TXLightPatterns.SetBlendToPattern(Value: TXLightPattern);
begin
  SetBlendToPatternIndex(Value.Index);
end;

end.
