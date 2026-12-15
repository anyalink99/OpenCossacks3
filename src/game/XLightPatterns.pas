unit XLightPatterns;

interface

uses OSWMisc, Classes, SysUtils, OSWGeometry, OSWScene, OSWSerializer, OSWPersistentClasses, OSWLensFlare;

type
  TXLightPatterns = class;

  TXLightSourceData = class(TObject) // @size $70
  public
    Position: TVector; // @offset $04
    SpotDirection: TVector; // @offset $14
    SpotExponent: Single; // @offset $24
    SpotCutOff: Single; // @offset $28
    ConstAttenuation: Single; // @offset $2C
    LinearAttenuation: Single; // @offset $30
    QuadraticAttenuation: Single; // @offset $34
    Shining: Boolean; // @offset $38
    Ambient: TVector; // @offset $3C
    Diffuse: TVector; // @offset $4C
    Specular: TVector; // @offset $5C
    LightStyle: TLightStyle; // @offset $6C
    procedure Assign(Source: TXLightSourceData); // @addr $7E6B24
    procedure AssignFrom(Light: TOSWLightSource); // @addr $7E6B8C
    procedure AssignTo(Light: TOSWLightSource); // @addr $7E6C28
  end;

  TXLightSourceDataList = class(TObject) // @size $20
  public
    Items: TPersistentObjectList; // @offset $04
    MainIndex: Integer; // @offset $08
    ShadowIndex: Integer; // @offset $0C
    LensFlareIndex: Integer; // @offset $10
    MoonIndex: Integer; // @offset $14
    Attached: Boolean; // @offset $18
    Owner: TXLightPatterns; // @offset $1C
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
    function GetOrCreate(Index: Integer): TXLightSourceData; // @unbound
    function Remove(Item: TXLightSourceData): Integer; // @unbound
    function Insert(Index: Integer): TXLightSourceData; // @unbound
    procedure Delete(Index: Integer); // @unbound
    procedure SetDefault(Item: TXLightSourceData); // @addr $7E6CC4
    constructor Create(AOwner: TXLightPatterns); // @addr $7E6D5C
    destructor Destroy; override; // @addr $7E6DBC
    procedure Assign(Source: TXLightSourceDataList); // @addr $7E6DF0
    function Add: TXLightSourceData; // @addr $7E6E58
    function Count: Integer; // @addr $7E6E84
    procedure Clear; // @addr $7E6E8C
    function Get(Index: Integer): TXLightSourceData; // @addr $7E6E98
    procedure GetBlendSourceData(var First, Second: TXLightSourceData; Index, OtherIndex: Integer; Other: TXLightSourceDataList); // @addr $7E7034
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $7E7560
    procedure AssignFrom; // @addr $7E6EAC
    procedure AssignTo; // @addr $7E6F88
    procedure DoBlend(Target: TXLightSourceDataList; Fraction: Single); // @addr $7E73CC
    procedure DoBlendLightSource(Light: TOSWLightSource; First, Second: TXLightSourceData; Fraction: Single); // @addr $7E70E4
  end;

  TXLensFlareData = class(TObject) // @size $10
  public
    LensFlare: TOSWLensFlare; // @offset $04
    TexturedFlare: TOSWTextureLensFlare; // @offset $08
    FileName: AnsiString; // @offset $0C
    constructor Create; // @addr $7E7948
    destructor Destroy; override; // @addr $7E7988
    function IsLoaded: Boolean; // @addr $7E79C0
    procedure LoadFromFile(const Path: AnsiString); // @addr $7E79C8
    procedure LoadFromStream(Stream: TStream); // @addr $7E7A34
  end;

  TXLensFlareDataList = class(TObject) // @size $08
  public
    Items: TPersistentObjectList; // @offset $04
    function Get(Index: Integer): TXLensFlareData; overload; // @unbound
    function IndexOf(Item: TXLensFlareData): Integer; overload; // @unbound
    function Count: Integer; // @unbound
    function Remove(Item: TXLensFlareData): Integer; // @unbound
    function Insert(Index: Integer): TXLensFlareData; // @unbound
    procedure Delete(Index: Integer); // @unbound
    constructor Create; // @addr $7E8958
    destructor Destroy; override; // @addr $7E8994
    function Add: TXLensFlareData; // @addr $7E89CC
    procedure Clear; // @addr $7E89F0
    function IndexOf(const Name: AnsiString): Integer; overload; // @addr $7E89FC
    function Get(const Name: AnsiString): TXLensFlareData; overload; // @addr $7E8A44
    function GetOrCreate(const Name: AnsiString): TXLensFlareData; // @addr $7E8A94
  end;

  TXLightPattern = class(TCollectionItem) // @size $134
  public
    PatternID: AnsiString; // @offset $0C
    FHDRIndex: Integer; // @offset $10
    FColorTableIndex: Integer; // @offset $14
    FSkyDome: AnsiString; // @offset $18
    FLensFlareFile: AnsiString; // @offset $1C
    LightSourceManager: TXLightSourceDataList; // @offset $20
    SkyVisible: Boolean; // @offset $24
    SkyActive: Boolean; // @offset $25
    SkyUpStartAngle: Single; // @offset $28
    SkyUpStopAngle: Single; // @offset $2C
    SkyUpStartColor: TVector; // @offset $30
    SkyUpStopColor: TVector; // @offset $40
    SkyUpSlices: Integer; // @offset $50
    SkyUpStacks: Integer; // @offset $54
    SkyUpStartAngleUV: Single; // @offset $58
    SkyUpStopAngleUV: Single; // @offset $5C
    SkyDownStartAngle: Single; // @offset $60
    SkyDownStopAngle: Single; // @offset $64
    SkyDownStartColor: TVector; // @offset $68
    SkyDownStopColor: TVector; // @offset $78
    SkyDownSlices: Integer; // @offset $88
    SkyDownStacks: Integer; // @offset $8C
    SkyDownStartAngleUV: Single; // @offset $90
    SkyDownStopAngleUV: Single; // @offset $94
    SkyStarsVisible: Boolean; // @offset $98
    SkyStarsActive: Boolean; // @offset $99
    SkyStarsTwinkle: Boolean; // @offset $9A
    SkyStarsRadius: Single; // @offset $9C
    SkyStarsMaxStarsCount: Integer; // @offset $A0
    SkyStarsStartHour: Integer; // @offset $A4
    SkyStarsEndHour: Integer; // @offset $A8
    SkyScaleFactor: TAffineVector; // @offset $AC
    SkyFocalLength: Single; // @offset $B8
    SkySceneScaleX: Single; // @offset $BC
    SkySceneScaleY: Single; // @offset $C0
    Year: Integer; // @offset $C4
    Month: Integer; // @offset $C8
    Day: Integer; // @offset $CC
    Hour: Integer; // @offset $D0
    Minute: Integer; // @offset $D4
    Second: Integer; // @offset $D8
    FDateTimeEnable: Boolean; // @offset $DC
    FCloudsBlockHorizon: Single; // @offset $E0
    FCloudsBlockHeight: Single; // @offset $E4
    FCloudsBlockSpeedFactor: Single; // @offset $E8
    FCloudsBlockFogDensity: Single; // @offset $EC
    FCloudsBlockVisible: Boolean; // @offset $F0
    FCloudsBlockActive: Boolean; // @offset $F1
    FAirActive: Boolean; // @offset $F2
    FAirWeather: Integer; // @offset $F4
    FAirWeatherTarget: Integer; // @offset $F8
    FAirWeatherIntervalTarget: Integer; // @offset $FC
    FAirWeatherRandom: Boolean; // @offset $100
    FAirWeatherRandomStart: Integer; // @offset $104
    FAirWeatherRandomEnd: Integer; // @offset $108
    FAirWindRandom: Boolean; // @offset $10C
    AirWindVector: TVector; // @offset $110
    AirWindVectorTarget: TVector; // @offset $120
    FAirWindIntervalTarget: Integer; // @offset $130
    procedure CurrentLightToPattern; // @unbound
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
    destructor Destroy; override; // @addr $7E8D5C
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $7E9058
    procedure Assign(Source: TPersistent); override; // @addr $7E8D8C @slot $08
    constructor Create(Collection: TCollection); override; // @addr $7E8ACC @slot $1C
  published
    property ID: AnsiString read PatternID write PatternID;
    property HDRIndex: Integer read FHDRIndex write FHDRIndex;
    property ColorTableIndex: Integer read FColorTableIndex write FColorTableIndex;
    property SkyDome: AnsiString read FSkyDome write FSkyDome;
    property LensFlareFile: AnsiString read FLensFlareFile write FLensFlareFile;
    property DateTimeYear: Integer read Year write Year;
    property DateTimeMonth: Integer read Month write Month;
    property DateTimeDay: Integer read Day write Day;
    property DateTimeHour: Integer read Hour write Hour;
    property DateTimeMinute: Integer read Minute write Minute;
    property DateTimeSecond: Integer read Second write Second;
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

  TXLightPatternData = record // @size $110
    SkyVisible: Boolean; // @offset $00
    SkyActive: Boolean; // @offset $01
    SkyUpStartAngle: Single; // @offset $04
    SkyUpStopAngle: Single; // @offset $08
    SkyUpStartColor: TVector; // @offset $0C
    SkyUpStopColor: TVector; // @offset $1C
    SkyUpSlices: Integer; // @offset $2C
    SkyUpStacks: Integer; // @offset $30
    SkyUpStartAngleUV: Single; // @offset $34
    SkyUpStopAngleUV: Single; // @offset $38
    SkyDownStartAngle: Single; // @offset $3C
    SkyDownStopAngle: Single; // @offset $40
    SkyDownStartColor: TVector; // @offset $44
    SkyDownStopColor: TVector; // @offset $54
    SkyDownSlices: Integer; // @offset $64
    SkyDownStacks: Integer; // @offset $68
    SkyDownStartAngleUV: Single; // @offset $6C
    SkyDownStopAngleUV: Single; // @offset $70
    SkyStarsVisible: Boolean; // @offset $74
    SkyStarsActive: Boolean; // @offset $75
    SkyStarsTwinkle: Boolean; // @offset $76
    SkyStarsRadius: Single; // @offset $78
    SkyStarsMaxStarsCount: Integer; // @offset $7C
    SkyStarsStartHour: Integer; // @offset $80
    SkyStarsEndHour: Integer; // @offset $84
    SkyScaleFactor: TAffineVector; // @offset $88
    SkyFocalLength: Single; // @offset $94
    SkySceneScaleX: Single; // @offset $98
    SkySceneScaleY: Single; // @offset $9C
    Year: Integer; // @offset $A0
    Month: Integer; // @offset $A4
    Day: Integer; // @offset $A8
    Hour: Integer; // @offset $AC
    Minute: Integer; // @offset $B0
    Second: Integer; // @offset $B4
    DateTimeEnable: Boolean; // @offset $B8
    CloudsBlockHorizon: Single; // @offset $BC
    CloudsBlockHeight: Single; // @offset $C0
    CloudsBlockSpeedFactor: Single; // @offset $C4
    CloudsBlockFogDensity: Single; // @offset $C8
    CloudsBlockVisible: Boolean; // @offset $CC
    CloudsBlockActive: Boolean; // @offset $CD
    AirActive: Boolean; // @offset $CE
    AirWeather: Integer; // @offset $D0
    AirWeatherTarget: Integer; // @offset $D4
    AirWeatherIntervalTarget: Integer; // @offset $D8
    AirWeatherRandom: Boolean; // @offset $DC
    AirWeatherRandomStart: Integer; // @offset $E0
    AirWeatherRandomEnd: Integer; // @offset $E4
    AirWindRandom: Boolean; // @offset $E8
    AirWindVector: TVector; // @offset $EC
    AirWindVectorTarget: TVector; // @offset $FC
    AirWindIntervalTarget: Integer; // @offset $10C
  end;

  TXLightPatterns = class(TCollection) // @size $144
  public
    FFileName: AnsiString; // @offset $18
    FProject: TObject; // @offset $1C
    CurrentIndex: Integer; // @offset $20
    BlendTime: Integer; // @offset $24
    BlendFactor: Single; // @offset $28
    StartData: TXLightPatternData; // @offset $2C
    FlareData: TXLensFlareDataList; // @offset $13C
    LightSources: TXLightSourceDataList; // @offset $140
    procedure SaveToStream(Stream: TStream); // @unbound
    procedure SaveToFile(const Path: AnsiString); // @unbound
    function GetLightPattern(Index: Integer): TXLightPattern; // @addr $7E9E34
    function GetBlendToPattern: TXLightPattern; // @addr $7EB6F0
    constructor Create; // @addr $7E9C98
    destructor Destroy; override; // @addr $7E9D1C
    function AddLightPattern: TXLightPattern; // @addr $7E9D9C
    function GetLightPatternByID(Name: AnsiString): TXLightPattern; // @addr $7E9DA8
    function GetIndexByID(const Name: AnsiString): Integer; // @addr $7EAB10
    procedure LoadFromFile(const Path: AnsiString); // @addr $7E9E5C
    procedure LoadFromStream(Stream: TStream); // @addr $7E9EC8
    procedure SetLightPattern(Item: TXLightPattern); overload; // @addr $7E9FB0 @identity Apply
    procedure SetLightPattern(const Name: AnsiString); overload; // @addr $7E9F78
    procedure SetLightPattern(Index: Integer); overload; // @addr $7E9F94 @identity ApplyIndex
    function IsBlended: Boolean; // @addr $7EB634
    procedure ResetBlend; // @addr $7EB658
    procedure SetBlendToPatternIndex(Index: Integer); // @addr $7EB688
    function GetBlendToPatternID: AnsiString; // @addr $7EB6A4
    procedure SetBlendToPatternID(const Name: AnsiString); // @addr $7EB6D4
    procedure SetBlendToPattern(Item: TXLightPattern); // @addr $7EB718
    procedure Assign(Source: TPersistent); override; // @addr $7E9D58 @slot $08
    procedure StartBlendToPattern(const Name: AnsiString); // @addr $7EA618
    procedure DoProgress(const Times: TProgressTimes); // @addr $7EAB5C
  published
    property FileName: AnsiString read FFileName write FFileName;
    property Project: TObject read FProject write FProject;
    property BlendToPatternIndex: Integer read CurrentIndex write SetBlendToPatternIndex;
    property BlendToPatternID: AnsiString read GetBlendToPatternID write SetBlendToPatternID;
    property BlendToPattern: TXLightPattern read GetBlendToPattern write SetBlendToPattern;
    property BlendToPatternInterval: Integer read BlendTime write BlendTime;
    property BlendToPatternLerp: Single read BlendFactor;
    property LensFlareDataList: TXLensFlareDataList read FlareData;
    property LightSourceDataList: TXLightSourceDataList read LightSources;
  end;

implementation

uses XProject, XSkyDome, XEnvironment, XColorTable, XLightSourceManager, OSWTexture, OSWApplicationFileIO;

{ @routine $7E6B24 TXLightSourceData_Assign }
procedure TXLightSourceData.Assign(Source: TXLightSourceData);
begin
  if Assigned(Source) then
  begin
    Position := Source.Position;
    SpotDirection := Source.SpotDirection;
    SpotExponent := Source.SpotExponent;
    SpotCutOff := Source.SpotCutOff;
    ConstAttenuation := Source.ConstAttenuation;
    LinearAttenuation := Source.LinearAttenuation;
    QuadraticAttenuation := Source.QuadraticAttenuation;
    Shining := Source.Shining;
    Ambient := Source.Ambient;
    Diffuse := Source.Diffuse;
    Specular := Source.Specular;
    LightStyle := Source.LightStyle;
  end;
end;
{ @end $7E6B24 }

{ @routine $7E6B8C TXLightSourceData_AssignFrom }
procedure TXLightSourceData.AssignFrom(Light: TOSWLightSource);
begin
  if Assigned(Light) then
  begin
    Position := Light.FPosition.FCoords;
    SpotDirection := Light.SpotDirection.FCoords;
    SpotExponent := Light.SpotExponent;
    SpotCutOff := Light.SpotCutOff;
    ConstAttenuation := Light.ConstAttenuation;
    LinearAttenuation := Light.LinearAttenuation;
    QuadraticAttenuation := Light.QuadraticAttenuation;
    Shining := Light.Shining;
    Ambient := Light.Ambient.Channels;
    Diffuse := Light.Diffuse.Channels;
    Specular := Light.Specular.Channels;
    LightStyle := Light.LightStyle;
  end;
end;
{ @end $7E6B8C }

{ @routine $7E6C28 TXLightSourceData_AssignTo }
procedure TXLightSourceData.AssignTo(Light: TOSWLightSource);
begin
  if Assigned(Light) then
  begin
    Light.FPosition.SetAsVector(Position);
    Light.SpotDirection.SetAsVector(SpotDirection);
    Light.SetSpotExponent(SpotExponent);
    Light.SetSpotCutOff(SpotCutOff);
    Light.SetConstAttenuation(ConstAttenuation);
    Light.SetLinearAttenuation(LinearAttenuation);
    Light.SetQuadraticAttenuation(QuadraticAttenuation);
    Light.SetShining(Shining);
    Light.Ambient.SetColorVector(Ambient);
    Light.Diffuse.SetColorVector(Diffuse);
    Light.Specular.SetColorVector(Specular);
    Light.SetLightStyle(LightStyle);
  end;
end;
{ @end $7E6C28 }

{ @routine $7E6CC4 TXLightSourceDataList_SetDefault }
procedure TXLightSourceDataList.SetDefault(Item: TXLightSourceData);
begin
  Item.Position := VectorMake(0, 0, 0, 0);
  Item.SpotDirection := VectorMake(0, 0, -1, 0);
  Item.SpotExponent := 0;
  Item.SpotCutOff := 180;
  Item.ConstAttenuation := 1;
  Item.LinearAttenuation := 0;
  Item.QuadraticAttenuation := 0;
  Item.Shining := True;
  Item.Ambient := OSWTexture.clrBlack;
  Item.Diffuse := clrWhite;
  Item.Specular := OSWTexture.clrBlack;
  Item.LightStyle := lsParallel;
end;
{ @end $7E6CC4 }

{ @routine $7E6D5C TXLightSourceDataList_Create }
constructor TXLightSourceDataList.Create(AOwner: TXLightPatterns);
begin
  Items := TPersistentObjectList.Create;
  MainIndex := 0;
  ShadowIndex := 0;
  LensFlareIndex := -1;
  MoonIndex := -1;
  Attached := True;
  Owner := AOwner;
end;
{ @end $7E6D5C }

{ @routine $7E6DBC TXLightSourceDataList_Destroy }
destructor TXLightSourceDataList.Destroy;
begin
  Clear;
  Items.Free;
  inherited Destroy;
end;
{ @end $7E6DBC }

{ @routine $7E6DF0 TXLightSourceDataList_Assign }
procedure TXLightSourceDataList.Assign(Source: TXLightSourceDataList);
var
  I: Integer;
  Item, Dest: TXLightSourceData;
begin
  if Assigned(Source) then
  begin
    Clear;
    for I := 0 to Source.Count - 1 do
    begin
      Item := Source.Get(I);
      Dest := Add;
      Dest.Assign(Item);
    end;
    MainIndex := Source.MainIndex;
    ShadowIndex := Source.ShadowIndex;
    LensFlareIndex := Source.LensFlareIndex;
    MoonIndex := Source.MoonIndex;
    Attached := Source.Attached;
  end;
end;
{ @end $7E6DF0 }

{ @routine $7E6E58 TXLightSourceDataList_Add }
function TXLightSourceDataList.Add: TXLightSourceData;
begin
  Result := TXLightSourceData.Create;
  SetDefault(Result);
  Items.Add(Result);
end;
{ @end $7E6E58 }

procedure TXLightSourceDataList.Delete(Index: Integer);
begin
  if (Index >= 0) and (Index < Items.Count) then Items.DeleteAndFree(Index);
end;

function TXLightSourceDataList.Insert(Index: Integer): TXLightSourceData;
begin
  Result := TXLightSourceData.Create;
  SetDefault(Result);
  Items.Insert(Index, Result);
end;

function TXLightSourceDataList.Remove(Item: TXLightSourceData): Integer;
begin
  Result := Items.RemoveAndFree(Item);
end;

{ @routine $7E6E84 TXLightSourceDataList_Count }
function TXLightSourceDataList.Count: Integer;
begin
  Result := Items.Count;
end;
{ @end $7E6E84 }

{ @routine $7E6E8C TXLightSourceDataList_Clear }
procedure TXLightSourceDataList.Clear;
begin
  Items.Clean;
end;
{ @end $7E6E8C }

{ @routine $7E6E98 TXLightSourceDataList_Get }
function TXLightSourceDataList.Get(Index: Integer): TXLightSourceData;
begin
  Result := TXLightSourceData(Items[Index]);
end;
{ @end $7E6E98 }

function TXLightSourceDataList.GetOrCreate(Index: Integer): TXLightSourceData;
begin
  if (Index >= 0) and (Index < Count) then Result := TXLightSourceData(Items[Index])
  else
  begin
    Items.Count := Index + 1;
    Result := TXLightSourceData.Create;
    SetDefault(Result);
    Items[Index] := Result;
  end;
end;

{ @routine $7E6EAC TXLightSourceDataList_AssignFrom }
procedure TXLightSourceDataList.AssignFrom;
var
  I: Integer;
  Dest: TXLightSourceData;
  Light: TOSWLightSource;
begin
  if Assigned(Owner) then
  begin
    Clear;
    for I := 0 to TXProject(Owner.Project).GetEnvironment.LightSourceManager.GetCount - 1 do
    begin
      Light := TXProject(Owner.Project).GetEnvironment.LightSourceManager.Get(I);
      Dest := Add;
      Dest.AssignFrom(Light);
    end;
    MainIndex := TXProject(Owner.Project).GetEnvironment.LightSourceManager.MainIndex;
    ShadowIndex := TXProject(Owner.Project).GetEnvironment.LightSourceManager.ShadowIndex;
    LensFlareIndex := TXProject(Owner.Project).GetEnvironment.LightSourceManager.LensFlareIndex;
    MoonIndex := TXProject(Owner.Project).GetEnvironment.LightSourceManager.MoonIndex;
    Attached := TXProject(Owner.Project).GetEnvironment.LightSourceManager.Attached;
  end;
end;
{ @end $7E6EAC }

{ @routine $7E6F88 TXLightSourceDataList_AssignTo }
procedure TXLightSourceDataList.AssignTo;
var
  Manager: TXLightSourceManager;
  Light: TOSWLightSource;
  Item: TXLightSourceData;
  I: Integer;
begin
  if Assigned(Owner) then
  begin
    Manager := TXProject(Owner.Project).GetEnvironment.LightSourceManager;
    if Count <> Manager.GetCount then
    begin
      Manager.Clear;
      for I := 0 to Count - 1 do Manager.Add;
    end;
    for I := 0 to Count - 1 do
    begin
      Item := Get(I);
      Light := Manager.Get(I);
      Item.AssignTo(Light);
    end;
    Manager.MainIndex := MainIndex;
    Manager.ShadowIndex := ShadowIndex;
    Manager.LensFlareIndex := LensFlareIndex;
    Manager.MoonIndex := MoonIndex;
    Manager.Attached := Attached;
  end;
end;
{ @end $7E6F88 }

{ @routine $7E7034 TXLightSourceDataList_GetBlendSourceData }
procedure TXLightSourceDataList.GetBlendSourceData(var First, Second: TXLightSourceData; Index, OtherIndex: Integer; Other: TXLightSourceDataList);
begin
  if (Index >= 0) and (Index < Count) then First := Get(Index)
  else if (OtherIndex >= 0) and (OtherIndex < Other.Count) then First := Other.Get(OtherIndex)
  else First := nil;
  if (OtherIndex >= 0) and (OtherIndex < Other.Count) then Second := Other.Get(OtherIndex)
  else if (Index >= 0) and (Index < Count) then Second := Get(Index)
  else Second := nil;
end;
{ @end $7E7034 }

{ @routine $7E70E4 TXLightSourceDataList_DoBlendLightSource }
procedure TXLightSourceDataList.DoBlendLightSource(Light: TOSWLightSource; First, Second: TXLightSourceData; Fraction: Single);
begin
  if Assigned(Light) and (Assigned(First) or Assigned(Second)) then
  begin
    if First = nil then
    begin
      Light.FPosition.SetAsVector(Second.Position);
      Light.SpotDirection.SetAsVector(Second.SpotDirection);
      Light.SetSpotExponent(Second.SpotExponent);
      Light.SetSpotCutOff(Second.SpotCutOff);
      Light.SetConstAttenuation(Second.ConstAttenuation);
      Light.SetLinearAttenuation(Second.LinearAttenuation);
      Light.SetQuadraticAttenuation(Second.QuadraticAttenuation);
      Light.SetShining(Second.Shining);
      Light.Ambient.SetColorVector(Second.Ambient);
      Light.Diffuse.SetColorVector(Second.Diffuse);
      Light.Specular.SetColorVector(Second.Specular);
      Light.SetLightStyle(Second.LightStyle);
    end
    else if Second = nil then
    begin
      Light.FPosition.SetAsVector(First.Position);
      Light.SpotDirection.SetAsVector(First.SpotDirection);
      Light.SetSpotExponent(First.SpotExponent);
      Light.SetSpotCutOff(First.SpotCutOff);
      Light.SetConstAttenuation(First.ConstAttenuation);
      Light.SetLinearAttenuation(First.LinearAttenuation);
      Light.SetQuadraticAttenuation(First.QuadraticAttenuation);
      Light.SetShining(First.Shining);
      Light.Ambient.SetColorVector(First.Ambient);
      Light.Diffuse.SetColorVector(First.Diffuse);
      Light.Specular.SetColorVector(First.Specular);
      Light.SetLightStyle(First.LightStyle);
    end
    else
    begin
      Light.FPosition.SetAsVector(VectorLerp(First.Position, Second.Position, Fraction));
      Light.SpotDirection.SetAsVector(VectorLerp(First.SpotDirection, Second.SpotDirection, Fraction));
      Light.SetSpotExponent(OSWGeometry.Lerp(First.SpotExponent, Second.SpotExponent, Fraction));
      Light.SetSpotCutOff(OSWGeometry.Lerp(First.SpotCutOff, Second.SpotCutOff, Fraction));
      Light.SetConstAttenuation(OSWGeometry.Lerp(First.ConstAttenuation, Second.ConstAttenuation, Fraction));
      Light.SetLinearAttenuation(OSWGeometry.Lerp(First.LinearAttenuation, Second.LinearAttenuation, Fraction));
      Light.SetQuadraticAttenuation(OSWGeometry.Lerp(First.QuadraticAttenuation, Second.QuadraticAttenuation, Fraction));
      Light.SetShining(OSWGeometry.Round(OSWGeometry.Lerp(Byte(First.Shining), Byte(Second.Shining), Fraction)) = 1);
      Light.Ambient.SetColorVector(VectorLerp(First.Ambient, Second.Ambient, Fraction));
      Light.Diffuse.SetColorVector(VectorLerp(First.Diffuse, Second.Diffuse, Fraction));
      Light.Specular.SetColorVector(VectorLerp(First.Specular, Second.Specular, Fraction));
      if Fraction > 0.5 then Light.SetLightStyle(Second.LightStyle)
    else Light.SetLightStyle(First.LightStyle);
    end;
  end;
end;
{ @end $7E70E4 }

{ @routine $7E73CC TXLightSourceDataList_DoBlend }
procedure TXLightSourceDataList.DoBlend(Target: TXLightSourceDataList; Fraction: Single);
var
  Manager: TXLightSourceManager;
  First, Second: TXLightSourceData;
begin
  if Assigned(Owner) and (Target.Count > 0) then
  begin
    Manager := TXProject(Owner.Project).GetEnvironment.LightSourceManager;
    if (Fraction > 0.5) or (Count = 0) then
    begin
      if Manager.GetCount <> Target.Count then Target.AssignTo;
      Manager.MainIndex := Target.MainIndex;
      Manager.ShadowIndex := Target.ShadowIndex;
      Manager.LensFlareIndex := Target.LensFlareIndex;
      Manager.MoonIndex := Target.MoonIndex;
      Manager.Attached := Target.Attached;
    end
    else
    begin
      if Manager.GetCount <> Count then AssignTo;
      Manager.MainIndex := MainIndex;
      Manager.ShadowIndex := ShadowIndex;
      Manager.LensFlareIndex := LensFlareIndex;
      Manager.MoonIndex := MoonIndex;
      Manager.Attached := Attached;
    end;
    GetBlendSourceData(First, Second, MainIndex, Target.MainIndex, Target);
    DoBlendLightSource(Manager.GetMainLight, First, Second, Fraction);
    GetBlendSourceData(First, Second, ShadowIndex, Target.ShadowIndex, Target);
    DoBlendLightSource(Manager.GetShadowLight, First, Second, Fraction);
    GetBlendSourceData(First, Second, LensFlareIndex, Target.LensFlareIndex, Target);
    DoBlendLightSource(Manager.GetLensFlareLight, First, Second, Fraction);
    GetBlendSourceData(First, Second, MoonIndex, Target.MoonIndex, Target);
    DoBlendLightSource(Manager.GetMoonLight, First, Second, Fraction);
  end;
end;
{ @end $7E73CC }

{ @routine $7E7560 TXLightSourceDataList_LoadFromStruct }
procedure TXLightSourceDataList.LoadFromStruct(Node: TOSWParserStruct);
var
  I: Integer;
  Lights, Child: TOSWParserStruct;
  Item: TXLightSourceData;
begin
  if Assigned(Node) then
  begin
    Clear;
    Lights := Node.GetChild('lights');
    if Assigned(Lights) then
      for I := 0 to Lights.GetCount - 1 do
      begin
        Child := Lights.GetChildByIndex(I);
        Item := Add;
        Item.Position := Child.ReadAsVector('Position', Item.Position, 4);
        Item.SpotDirection := Child.ReadAsVector('SpotDirection', Item.SpotDirection, 4);
        Item.SpotExponent := Child.ReadAsSingle('SpotExponent', Item.SpotExponent);
        Item.SpotCutOff := Child.ReadAsSingle('SpotCutOff', Item.SpotCutOff);
        Item.ConstAttenuation := Child.ReadAsSingle('ConstAttenuation', Item.ConstAttenuation);
        Item.LinearAttenuation := Child.ReadAsSingle('LinearAttenuation', Item.LinearAttenuation);
        Item.QuadraticAttenuation := Child.ReadAsSingle('QuadraticAttenuation', Item.QuadraticAttenuation);
        Item.Shining := Child.ReadAsBoolean('Shining', Item.Shining);
        Item.Ambient := Child.ReadAsVector('Ambient', Item.Ambient, 4);
        Item.Diffuse := Child.ReadAsVector('Diffuse', Item.Diffuse, 4);
        Item.Specular := Child.ReadAsVector('Specular', Item.Specular, 4);
        Item.LightStyle := TLightStyle(GetEnumByName(cTLightStyle, Child.ReadAsString('LightStyle', cTLightStyle[Item.LightStyle]), Ord(Item.LightStyle)));
      end;
    MainIndex := Node.ReadAsInteger('MainIndex', MainIndex);
    ShadowIndex := Node.ReadAsInteger('ShadowIndex', ShadowIndex);
    LensFlareIndex := Node.ReadAsInteger('LensFlareIndex', LensFlareIndex);
    MoonIndex := Node.ReadAsInteger('MoonIndex', MoonIndex);
    Attached := Node.ReadAsBoolean('Attached', Attached);
  end;
end;
{ @end $7E7560 }

procedure TXLightSourceDataList.SaveToStruct(Node: TOSWParserStruct);
var
  I: Integer;
  Lights, Child: TOSWParserStruct;
  Item: TXLightSourceData;
begin
  if Assigned(Node) then
  begin
    Lights := Node.AddChild('lights');
    for I := 0 to Count - 1 do
    begin
      Item := Get(I);
      Child := Lights.AddChild('*');
      Child.WriteAsVector('Position', Item.Position, 4);
      Child.WriteAsVector('SpotDirection', Item.SpotDirection, 4);
      Child.WriteAsSingle('SpotExponent', Item.SpotExponent);
      Child.WriteAsSingle('SpotCutOff', Item.SpotCutOff);
      Child.WriteAsSingle('ConstAttenuation', Item.ConstAttenuation);
      Child.WriteAsSingle('LinearAttenuation', Item.LinearAttenuation);
      Child.WriteAsSingle('QuadraticAttenuation', Item.QuadraticAttenuation);
      Child.WriteAsBoolean('Shining', Item.Shining);
      Child.WriteAsVector('Ambient', Item.Ambient, 4);
      Child.WriteAsVector('Diffuse', Item.Diffuse, 4);
      Child.WriteAsVector('Specular', Item.Specular, 4);
      Child.WriteAsString('LightStyle', cTLightStyle[Item.LightStyle]);
    end;
    Node.WriteAsInteger('MainIndex', MainIndex);
    Node.WriteAsInteger('ShadowIndex', ShadowIndex);
    Node.WriteAsInteger('LensFlareIndex', LensFlareIndex);
    Node.WriteAsInteger('MoonIndex', MoonIndex);
    Node.WriteAsBoolean('Attached', Attached);
  end;
end;

{ @routine $7E7948 TXLensFlareData_Create }
constructor TXLensFlareData.Create;
begin
  LensFlare := nil;
  TexturedFlare := nil;
  FileName := '';
end;
{ @end $7E7948 }

{ @routine $7E7988 TXLensFlareData_Destroy }
destructor TXLensFlareData.Destroy;
begin
  LensFlare.Free;
  TexturedFlare.Free;
  inherited Destroy;
end;
{ @end $7E7988 }

{ @routine $7E79C0 TXLensFlareData_IsLoaded }
function TXLensFlareData.IsLoaded: Boolean;
begin
  Result := Assigned(LensFlare);
end;
{ @end $7E79C0 }

{ @routine $7E79C8 TXLensFlareData_LoadFromFile }
procedure TXLensFlareData.LoadFromFile(const Path: AnsiString);
var
  Stream: TStream;
begin
  if FileStreamExists(Path) then
  begin
    Stream := CreateFileStream(Path, fmOpenRead or fmShareDenyWrite, False);
    try
      LoadFromStream(Stream);
      FileName := Path;
    finally
      Stream.Free;
    end;
  end;
end;
{ @end $7E79C8 }

{ @routine $7E7A34 TXLensFlareData_LoadFromStream }
procedure TXLensFlareData.LoadFromStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Root: TOSWParserStruct;
  ElementsNode: TOSWParserStruct;
  Elements: TFlareElements;
  Textured: Boolean;
begin
  Parser := TOSWParserEx.Create;
  Parser.LoadFromStream(Stream);
  Root := Parser.GetSection(0);
  if LensFlare = nil then LensFlare := TOSWLensFlare.Create(nil);
  if TexturedFlare = nil then TexturedFlare := TOSWTextureLensFlare.Create(nil);
  if Assigned(Root) then
  begin
    LensFlare.SetSize(Root.ReadAsInteger('size', 50));
    LensFlare.SetSeed(Root.ReadAsInteger('seed', 50));
    LensFlare.SetSqueeze(Root.ReadAsSingle('squeeze', 1));
    LensFlare.SetNumStreaks(Root.ReadAsInteger('numstreaks', 4));
    LensFlare.SetStreakWidth(Root.ReadAsSingle('streakwidth', 1));
    LensFlare.SetStreakAngle(Root.ReadAsSingle('streakangle', 0));
    LensFlare.SetNumSecs(Root.ReadAsInteger('numsecs', 4));
    LensFlare.SetResolution(Root.ReadAsInteger('resolution', 640));
    LensFlare.SetAutoZTest(Root.ReadAsBoolean('autoztest', True));
    LensFlare.FlareIsNotOccluded := Root.ReadAsBoolean('flareisnotoccluded', True);
    Elements := [];
    ElementsNode := Root.GetChild('flareelement');
    if Assigned(ElementsNode) then
    begin
      if ElementsNode.ReadAsBoolean('feGlow', False) then Elements := Elements + [feGlow];
      if ElementsNode.ReadAsBoolean('feRing', False) then Elements := Elements + [feRing];
      if ElementsNode.ReadAsBoolean('feStreaks', False) then Elements := Elements + [feStreaks];
      if ElementsNode.ReadAsBoolean('feRays', False) then Elements := Elements + [feRays];
      if ElementsNode.ReadAsBoolean('feSecondaries', False) then Elements := Elements + [feSecondaries];
    end;
    LensFlare.SetElements(Elements);
    LensFlare.Dynamic := Root.ReadAsBoolean('dynamic', True);
    LensFlare.SetVisible(Root.ReadAsBoolean('visible', True));
    LensFlare.GlowGradient.LoadFromStruct(Root.GetChild('glowgradient'));
    LensFlare.RingGradient.LoadFromStruct(Root.GetChild('ringgradient'));
    LensFlare.StreaksGradient.LoadFromStruct(Root.GetChild('streaksgradient'));
    LensFlare.RaysGradient.LoadFromStruct(Root.GetChild('raysgradient'));
    LensFlare.SecondariesGradient.LoadFromStruct(Root.GetChild('secondariesgradient'));
    TexturedFlare.SetSize(Root.ReadAsInteger('texturedsize', 50));
    TexturedFlare.SetSeed(Root.ReadAsInteger('texturedseed', 50));
    TexturedFlare.SetNumSecs(Root.ReadAsInteger('texturednumsecs', 4));
    TexturedFlare.SetAutoZTest(Root.ReadAsBoolean('texturedautoztest', True));
    TexturedFlare.SetVisible(Root.ReadAsBoolean('texturedvisible', True));
    TexturedFlare.ImgGlow.LoadFromStruct(Root.GetChild('imgglow'));
    TexturedFlare.ImgGlowSec.LoadFromStruct(Root.GetChild('imgglowsec'));
    TexturedFlare.ImgRays.LoadFromStruct(Root.GetChild('imgrays'));
    TexturedFlare.ImgSecondaries.LoadFromStruct(Root.GetChild('imgsecondaries'));
    TexturedFlare.ImgSec0.LoadFromStruct(Root.GetChild('imgsec0'));
    TexturedFlare.ImgSec1.LoadFromStruct(Root.GetChild('imgsec1'));
    TexturedFlare.ImgSec2.LoadFromStruct(Root.GetChild('imgsec2'));
    TexturedFlare.ImgSec3.LoadFromStruct(Root.GetChild('imgsec3'));
    TexturedFlare.ImgSec4.LoadFromStruct(Root.GetChild('imgsec4'));
    TexturedFlare.ImgSec5.LoadFromStruct(Root.GetChild('imgsec5'));
    TexturedFlare.GlowScaleX := Root.ReadAsSingle('GlowScaleX', 1);
    TexturedFlare.GlowScaleY := Root.ReadAsSingle('GlowScaleY', 1);
    TexturedFlare.GlowSecScaleX := Root.ReadAsSingle('GlowSecScaleX', 1);
    TexturedFlare.GlowSecScaleY := Root.ReadAsSingle('GlowSecScaleY', 1);
    TexturedFlare.RaysScaleX := Root.ReadAsSingle('RaysScaleX', 1);
    TexturedFlare.RaysScaleY := Root.ReadAsSingle('RaysScaleY', 1);
    TexturedFlare.RingScaleX := Root.ReadAsSingle('RingScaleX', 1);
    TexturedFlare.RingScaleY := Root.ReadAsSingle('RingScaleY', 1);
    TexturedFlare.RingMulX := Root.ReadAsSingle('RingMulX', 1.1);
    TexturedFlare.RingMulY := Root.ReadAsSingle('RingMulY', 1.1);
    TexturedFlare.SecondariesScaleX := Root.ReadAsSingle('SecondariesScaleX', 1);
    TexturedFlare.SecondariesScaleY := Root.ReadAsSingle('SecondariesScaleY', 1);
    TexturedFlare.Sec0ScaleX := Root.ReadAsSingle('Sec0ScaleX', 1);
    TexturedFlare.Sec0ScaleY := Root.ReadAsSingle('Sec0ScaleY', 1);
    TexturedFlare.Sec0MulX := Root.ReadAsSingle('Sec0MulX', 1.15);
    TexturedFlare.Sec0MulY := Root.ReadAsSingle('Sec0MulY', 1.15);
    TexturedFlare.Sec1ScaleX := Root.ReadAsSingle('Sec1ScaleX', 1);
    TexturedFlare.Sec1ScaleY := Root.ReadAsSingle('Sec1ScaleY', 1);
    TexturedFlare.Sec1MulX := Root.ReadAsSingle('Sec1MulX', 1.2);
    TexturedFlare.Sec1MulY := Root.ReadAsSingle('Sec1MulY', 1.2);
    TexturedFlare.Sec2ScaleX := Root.ReadAsSingle('Sec2ScaleX', 1);
    TexturedFlare.Sec2ScaleY := Root.ReadAsSingle('Sec2ScaleY', 1);
    TexturedFlare.Sec2MulX := Root.ReadAsSingle('Sec2MulX', 1.25);
    TexturedFlare.Sec2MulY := Root.ReadAsSingle('Sec2MulY', 1.25);
    TexturedFlare.Sec3ScaleX := Root.ReadAsSingle('Sec3ScaleX', 1);
    TexturedFlare.Sec3ScaleY := Root.ReadAsSingle('Sec3ScaleY', 1);
    TexturedFlare.Sec3MulX := Root.ReadAsSingle('Sec3MulX', 1.3);
    TexturedFlare.Sec3MulY := Root.ReadAsSingle('Sec3MulY', 1.3);
    TexturedFlare.Sec4ScaleX := Root.ReadAsSingle('Sec4ScaleX', 1);
    TexturedFlare.Sec4ScaleY := Root.ReadAsSingle('Sec4ScaleY', 1);
    TexturedFlare.Sec4MulX := Root.ReadAsSingle('Sec4MulX', 1.35);
    TexturedFlare.Sec4MulY := Root.ReadAsSingle('Sec4MulY', 1.35);
    TexturedFlare.Sec5ScaleX := Root.ReadAsSingle('Sec5ScaleX', 1);
    TexturedFlare.Sec5ScaleY := Root.ReadAsSingle('Sec5ScaleY', 1);
    TexturedFlare.Sec5MulX := Root.ReadAsSingle('Sec5MulX', 1.4);
    TexturedFlare.Sec5MulY := Root.ReadAsSingle('Sec5MulY', 1.4);
    TexturedFlare.InterpTime := Root.ReadAsInteger('InterpolationTime', 300);
    TexturedFlare.OffsetX := Root.ReadAsSingle('OffsetX', 0);
    TexturedFlare.OffsetY := Root.ReadAsSingle('OffsetY', 0);
    Textured := Root.ReadAsBoolean('lensflaretextured', True);
    TexturedFlare.SetVisible(Textured);
    LensFlare.SetVisible(not Textured);
  end;
  Parser.Free;
end;
{ @end $7E7A34 }

{ @routine $7E8958 TXLensFlareDataList_Create }
constructor TXLensFlareDataList.Create;
begin
  Items := TPersistentObjectList.Create;
end;
{ @end $7E8958 }

{ @routine $7E8994 TXLensFlareDataList_Destroy }
destructor TXLensFlareDataList.Destroy;
begin
  Clear;
  Items.Destroy;
  inherited Destroy;
end;
{ @end $7E8994 }

{ @routine $7E89CC TXLensFlareDataList_Add }
function TXLensFlareDataList.Add: TXLensFlareData;
begin
  Result := TXLensFlareData.Create;
  Items.Add(Result);
end;
{ @end $7E89CC }

procedure TXLensFlareDataList.Delete(Index: Integer);
begin
  Items.DeleteAndFree(Index);
end;

function TXLensFlareDataList.Insert(Index: Integer): TXLensFlareData;
begin
  Result := TXLensFlareData.Create;
  Items.Insert(Index, Result);
end;

function TXLensFlareDataList.Remove(Item: TXLensFlareData): Integer;
begin
  Result := Items.RemoveAndFree(Item);
end;

function TXLensFlareDataList.Count: Integer;
begin
  Result := Items.Count;
end;

{ @routine $7E89F0 TXLensFlareDataList_Clear }
procedure TXLensFlareDataList.Clear;
begin
  Items.Clean;
end;
{ @end $7E89F0 }

function TXLensFlareDataList.IndexOf(Item: TXLensFlareData): Integer;
begin
  Result := Items.IndexOf(Item);
end;

{ @routine $7E89FC TXLensFlareDataList_IndexOf }
function TXLensFlareDataList.IndexOf(const Name: AnsiString): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to Items.Count - 1 do
    if SameText(Name, TXLensFlareData(Items.List^[I]).FileName) then
    begin
      Result := I;
      Break;
    end;
end;
{ @end $7E89FC }

function TXLensFlareDataList.Get(Index: Integer): TXLensFlareData;
begin
  Result := TXLensFlareData(Items[Index]);
end;

{ @routine $7E8A44 TXLensFlareDataList_Get }
function TXLensFlareDataList.Get(const Name: AnsiString): TXLensFlareData;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Items.Count - 1 do
    if SameText(Name, TXLensFlareData(Items.List^[I]).FileName) then
    begin
      Result := TXLensFlareData(Items.List^[I]);
      Break;
    end;
end;
{ @end $7E8A44 }

{ @routine $7E8A94 TXLensFlareDataList_GetOrCreate }
function TXLensFlareDataList.GetOrCreate(const Name: AnsiString): TXLensFlareData;
var
  I: Integer;
begin
  I := IndexOf(Name);
  if I = -1 then
  begin
    Result := Add;
    Result.FileName := Name;
  end
  else Result := TXLensFlareData(Items.List^[I]);
end;
{ @end $7E8A94 }

{ @routine $7E8ACC TXLightPattern_Create }
constructor TXLightPattern.Create(Collection: TCollection);
begin
  inherited Create(Collection);
  PatternID := '';
  HDRIndex := -1;
  ColorTableIndex := -1;
  SkyDome := '';
  LensFlareFile := '';
  LightSourceManager := TXLightSourceDataList.Create(TXLightPatterns(Collection));
  SkyVisible := True;
  SkyActive := True;
  SkyUpStartAngle := 0;
  SkyUpStopAngle := 90;
  SkyUpStartColor := clrWhite;
  SkyUpStopColor := clrBlue;
  SkyUpSlices := 16;
  SkyUpStacks := 4;
  SkyUpStartAngleUV := 256;
  SkyUpStopAngleUV := 90;
  SkyDownStartAngle := -35;
  SkyDownStopAngle := 0;
  SkyDownStartColor := clrBlue;
  SkyDownStopColor := clrWhite;
  SkyDownSlices := 16;
  SkyDownStacks := 4;
  SkyDownStartAngleUV := 270;
  SkyDownStopAngleUV := 256;
  SkyStarsVisible := True;
  SkyStarsActive := True;
  SkyStarsTwinkle := True;
  SkyStarsRadius := 1;
  SkyStarsMaxStarsCount := 1000;
  SkyStarsStartHour := 21;
  SkyStarsEndHour := 7;
  SkyScaleFactor := AffineVectorMake(1, 0.8, 1);
  SkyFocalLength := 0;
  SkySceneScaleX := 0;
  SkySceneScaleY := 0;
  Year := 0;
  Month := 0;
  Day := 0;
  Hour := 0;
  Minute := 0;
  Second := 0;
  DateTimeEnable := False;
  CloudsBlockHorizon := 0;
  CloudsBlockHeight := 0;
  CloudsBlockSpeedFactor := 0;
  CloudsBlockFogDensity := 0;
  CloudsBlockVisible := False;
  CloudsBlockActive := False;
  AirActive := False;
  AirWeather := 0;
  AirWeatherTarget := 0;
  AirWeatherIntervalTarget := 0;
  AirWeatherRandom := False;
  AirWeatherRandomStart := 0;
  AirWeatherRandomEnd := 0;
  AirWindRandom := False;
  AirWindVector := VectorMake(0, 0, 0, 0);
  AirWindVectorTarget := VectorMake(0, 0, 0, 0);
  AirWindIntervalTarget := 0;
end;
{ @end $7E8ACC }

{ @routine $7E8D5C TXLightPattern_Destroy }
destructor TXLightPattern.Destroy;
begin
  LightSourceManager.Free;
  inherited Destroy;
end;
{ @end $7E8D5C }

{ @routine $7E8D8C TXLightPattern_Assign }
procedure TXLightPattern.Assign(Source: TPersistent);
begin
  if Source is TXLightPattern then
  begin
    PatternID := TXLightPattern(Source).PatternID;
    HDRIndex := TXLightPattern(Source).HDRIndex;
    ColorTableIndex := TXLightPattern(Source).ColorTableIndex;
    SkyDome := TXLightPattern(Source).SkyDome;
    LensFlareFile := TXLightPattern(Source).LensFlareFile;
    LightSourceManager.Assign(TXLightPattern(Source).LightSourceManager);
    SkyVisible := TXLightPattern(Source).SkyVisible;
    SkyActive := TXLightPattern(Source).SkyActive;
    SkyUpStartAngle := TXLightPattern(Source).SkyUpStartAngle;
    SkyUpStopAngle := TXLightPattern(Source).SkyUpStopAngle;
    SkyUpStartColor := TXLightPattern(Source).SkyUpStartColor;
    SkyUpStopColor := TXLightPattern(Source).SkyUpStopColor;
    SkyUpSlices := TXLightPattern(Source).SkyUpSlices;
    SkyUpStacks := TXLightPattern(Source).SkyUpStacks;
    SkyUpStartAngleUV := TXLightPattern(Source).SkyUpStartAngleUV;
    SkyUpStopAngleUV := TXLightPattern(Source).SkyUpStopAngleUV;
    SkyDownStartAngle := TXLightPattern(Source).SkyDownStartAngle;
    SkyDownStopAngle := TXLightPattern(Source).SkyDownStopAngle;
    SkyDownStartColor := TXLightPattern(Source).SkyDownStartColor;
    SkyDownStopColor := TXLightPattern(Source).SkyDownStopColor;
    SkyDownSlices := TXLightPattern(Source).SkyDownSlices;
    SkyDownStacks := TXLightPattern(Source).SkyDownStacks;
    SkyDownStartAngleUV := TXLightPattern(Source).SkyDownStartAngleUV;
    SkyDownStopAngleUV := TXLightPattern(Source).SkyDownStopAngleUV;
    SkyStarsVisible := TXLightPattern(Source).SkyStarsVisible;
    SkyStarsActive := TXLightPattern(Source).SkyStarsActive;
    SkyStarsTwinkle := TXLightPattern(Source).SkyStarsTwinkle;
    SkyStarsRadius := TXLightPattern(Source).SkyStarsRadius;
    SkyStarsMaxStarsCount := TXLightPattern(Source).SkyStarsMaxStarsCount;
    SkyStarsStartHour := TXLightPattern(Source).SkyStarsStartHour;
    SkyStarsEndHour := TXLightPattern(Source).SkyStarsEndHour;
    SkyScaleFactor := TXLightPattern(Source).SkyScaleFactor;
    SkyFocalLength := TXLightPattern(Source).SkyFocalLength;
    SkySceneScaleX := TXLightPattern(Source).SkySceneScaleX;
    SkySceneScaleY := TXLightPattern(Source).SkySceneScaleY;
    Year := TXLightPattern(Source).Year;
    Month := TXLightPattern(Source).Month;
    Day := TXLightPattern(Source).Day;
    Hour := TXLightPattern(Source).Hour;
    Minute := TXLightPattern(Source).Minute;
    Second := TXLightPattern(Source).Second;
    DateTimeEnable := TXLightPattern(Source).DateTimeEnable;
    CloudsBlockHorizon := TXLightPattern(Source).CloudsBlockHorizon;
    CloudsBlockHeight := TXLightPattern(Source).CloudsBlockHeight;
    CloudsBlockSpeedFactor := TXLightPattern(Source).CloudsBlockSpeedFactor;
    CloudsBlockFogDensity := TXLightPattern(Source).CloudsBlockFogDensity;
    CloudsBlockVisible := TXLightPattern(Source).CloudsBlockVisible;
    CloudsBlockActive := TXLightPattern(Source).CloudsBlockActive;
    AirActive := TXLightPattern(Source).AirActive;
    AirWeather := TXLightPattern(Source).AirWeather;
    AirWeatherTarget := TXLightPattern(Source).AirWeatherTarget;
    AirWeatherIntervalTarget := TXLightPattern(Source).AirWeatherIntervalTarget;
    AirWeatherRandom := TXLightPattern(Source).AirWeatherRandom;
    AirWeatherRandomStart := TXLightPattern(Source).AirWeatherRandomStart;
    AirWeatherRandomEnd := TXLightPattern(Source).AirWeatherRandomEnd;
    AirWindRandom := TXLightPattern(Source).AirWindRandom;
    AirWindVector := TXLightPattern(Source).AirWindVector;
    AirWindVectorTarget := TXLightPattern(Source).AirWindVectorTarget;
    AirWindIntervalTarget := TXLightPattern(Source).AirWindIntervalTarget;
  end;
end;
{ @end $7E8D8C }

{ @routine $7E9058 TXLightPattern_LoadFromStruct }
procedure TXLightPattern.LoadFromStruct(Node: TOSWParserStruct);
var
  Sky: TXSkyDome;
begin
  if Assigned(Node) then
  begin
    PatternID := Node.ReadAsString('ID', '');
    HDRIndex := Node.ReadAsInteger('HDRIndex', 0);
    ColorTableIndex := Node.ReadAsInteger('ColorTableIndex', 0);
    SkyDome := Node.ReadAsString('SkyDome', '');
    LensFlareFile := Node.ReadAsString('LensFlareFile', '');
    Sky := TXProject(TXLightPatterns(Collection).Project).GetEnvironment.Sky;
    LightSourceManager.LoadFromStruct(Node.GetChild('LightSourceManager'));
    SkyVisible := Node.ReadAsBoolean('SkyVisible', Sky.SkyVisible);
    SkyActive := Node.ReadAsBoolean('SkyActive', Sky.SkyActive);
    SkyUpStartAngle := Node.ReadAsSingle('SkyUpStartAngle', Sky.UpperBand.StartAngle);
    SkyUpStopAngle := Node.ReadAsSingle('SkyUpStopAngle', Sky.UpperBand.StopAngle);
    SkyUpStartColor := Node.ReadAsVector('SkyUpStartColor', Sky.UpperBand.StartColor.Channels, 4);
    SkyUpStopColor := Node.ReadAsVector('SkyUpStopColor', Sky.UpperBand.StopColor.Channels, 4);
    SkyUpSlices := Node.ReadAsInteger('SkyUpSlices', Sky.UpperBand.Slices);
    SkyUpStacks := Node.ReadAsInteger('SkyUpStacks', Sky.UpperBand.Stacks);
    SkyUpStartAngleUV := Node.ReadAsSingle('SkyUpStartAngleUV', Sky.UpperBand.StartAngleUV);
    SkyUpStopAngleUV := Node.ReadAsSingle('SkyUpStopAngleUV', Sky.UpperBand.StopAngleUV);
    SkyDownStartAngle := Node.ReadAsSingle('SkyDownStartAngle', Sky.LowerBand.StartAngle);
    SkyDownStopAngle := Node.ReadAsSingle('SkyDownStopAngle', Sky.LowerBand.StopAngle);
    SkyDownStartColor := Node.ReadAsVector('SkyDownStartColor', Sky.LowerBand.StartColor.Channels, 4);
    SkyDownStopColor := Node.ReadAsVector('SkyDownStopColor', Sky.LowerBand.StopColor.Channels, 4);
    SkyDownSlices := Node.ReadAsInteger('SkyDownSlices', Sky.LowerBand.Slices);
    SkyDownStacks := Node.ReadAsInteger('SkyDownStacks', Sky.LowerBand.Stacks);
    SkyDownStartAngleUV := Node.ReadAsSingle('SkyDownStartAngleUV', Sky.LowerBand.StartAngleUV);
    SkyDownStopAngleUV := Node.ReadAsSingle('SkyDownStopAngleUV', Sky.LowerBand.StopAngleUV);
    SkyStarsVisible := Node.ReadAsBoolean('SkyStarsVisible', Sky.Stars.Visible);
    SkyStarsActive := Node.ReadAsBoolean('SkyStarsActive', Sky.Stars.Active);
    SkyStarsTwinkle := Node.ReadAsBoolean('SkyStarsTwinkle', Sky.Stars.Twinkle);
    SkyStarsRadius := Node.ReadAsSingle('SkyStarsRadius', Sky.Stars.Radius);
    SkyStarsMaxStarsCount := Node.ReadAsInteger('SkyStarsMaxStarsCount', Sky.Stars.MaxStarsCount);
    SkyStarsStartHour := Node.ReadAsInteger('SkyStarsStartHour', Sky.Stars.StartHour);
    SkyStarsEndHour := Node.ReadAsInteger('SkyStarsEndHour', Sky.Stars.EndHour);
    SkyScaleFactor := Node.ReadAsAffineVector('SkyScaleFactor', Sky.ScaleFactor.GetAsAffineVector, 3);
    SkyFocalLength := Node.ReadAsSingle('SkyFocalLength', Sky.FocalLength);
    SkySceneScaleX := Node.ReadAsSingle('SkySceneScaleX', Sky.SceneScaleX);
    SkySceneScaleY := Node.ReadAsSingle('SkySceneScaleY', Sky.SceneScaleY);
    Year := Node.ReadAsInteger('DateTimeYear', 0);
    Month := Node.ReadAsInteger('DateTimeMonth', 0);
    Day := Node.ReadAsInteger('DateTimeDay', 0);
    Hour := Node.ReadAsInteger('DateTimeHour', 0);
    Minute := Node.ReadAsInteger('DateTimeMinute', 0);
    Second := Node.ReadAsInteger('DateTimeSecond', 0);
    DateTimeEnable := Node.ReadAsBoolean('DateTimeEnable', False);
    CloudsBlockHorizon := Node.ReadAsSingle('CloudsBlockHorizon', 0);
    CloudsBlockHeight := Node.ReadAsSingle('CloudsBlockHeight', 0);
    CloudsBlockSpeedFactor := Node.ReadAsSingle('CloudsBlockSpeedFactor', 0);
    CloudsBlockFogDensity := Node.ReadAsSingle('CloudsBlockFogDensity', 0);
    CloudsBlockVisible := Node.ReadAsBoolean('CloudsBlockVisible', False);
    CloudsBlockActive := Node.ReadAsBoolean('CloudsBlockActive', False);
    AirActive := Node.ReadAsBoolean('AirActive', False);
    AirWeather := Node.ReadAsInteger('AirWeather', 0);
    AirWeatherTarget := Node.ReadAsInteger('AirWeatherTarget', 0);
    AirWeatherIntervalTarget := Node.ReadAsInteger('AirWeatherIntervalTarget', 0);
    AirWeatherRandom := Node.ReadAsBoolean('AirWeatherRandom', False);
    AirWeatherRandomStart := Node.ReadAsInteger('AirWeatherRandomStart', 0);
    AirWeatherRandomEnd := Node.ReadAsInteger('AirWeatherRandomEnd', 0);
    AirWindRandom := Node.ReadAsBoolean('AirWindRandom', False);
    AirWindVector := Node.ReadAsVector('AirWindVector', VectorMake(0, 0, 0, 0), 4);
    AirWindVectorTarget := Node.ReadAsVector('AirWindVectorTarget', VectorMake(0, 0, 0, 0), 4);
    AirWindIntervalTarget := Node.ReadAsInteger('AirWindIntervalTarget', 0);
  end;
end;
{ @end $7E9058 }

procedure TXLightPattern.SaveToStruct(Node: TOSWParserStruct);
begin
  if Assigned(Node) then
  begin
    Node.WriteAsString('ID', PatternID);
    Node.WriteAsInteger('HDRIndex', HDRIndex);
    Node.WriteAsInteger('ColorTableIndex', ColorTableIndex);
    Node.WriteAsString('SkyDome', SkyDome);
    Node.WriteAsString('LensFlareFile', LensFlareFile);
    LightSourceManager.SaveToStruct(Node.AddChild('LightSourceManager'));
    Node.WriteAsBoolean('SkyVisible', SkyVisible);
    Node.WriteAsBoolean('SkyActive', SkyActive);
    Node.WriteAsSingle('SkyUpStartAngle', SkyUpStartAngle);
    Node.WriteAsSingle('SkyUpStopAngle', SkyUpStopAngle);
    Node.WriteAsVector('SkyUpStartColor', SkyUpStartColor, 4);
    Node.WriteAsVector('SkyUpStopColor', SkyUpStopColor, 4);
    Node.WriteAsInteger('SkyUpSlices', SkyUpSlices);
    Node.WriteAsInteger('SkyUpStacks', SkyUpStacks);
    Node.WriteAsSingle('SkyUpStartAngleUV', SkyUpStartAngleUV);
    Node.WriteAsSingle('SkyUpStopAngleUV', SkyUpStopAngleUV);
    Node.WriteAsSingle('SkyDownStartAngle', SkyDownStartAngle);
    Node.WriteAsSingle('SkyDownStopAngle', SkyDownStopAngle);
    Node.WriteAsVector('SkyDownStartColor', SkyDownStartColor, 4);
    Node.WriteAsVector('SkyDownStopColor', SkyDownStopColor, 4);
    Node.WriteAsInteger('SkyDownSlices', SkyDownSlices);
    Node.WriteAsInteger('SkyDownStacks', SkyDownStacks);
    Node.WriteAsSingle('SkyDownStartAngleUV', SkyDownStartAngleUV);
    Node.WriteAsSingle('SkyDownStopAngleUV', SkyDownStopAngleUV);
    Node.WriteAsBoolean('SkyStarsVisible', SkyStarsVisible);
    Node.WriteAsBoolean('SkyStarsActive', SkyStarsActive);
    Node.WriteAsBoolean('SkyStarsTwinkle', SkyStarsTwinkle);
    Node.WriteAsSingle('SkyStarsRadius', SkyStarsRadius);
    Node.WriteAsInteger('SkyStarsMaxStarsCount', SkyStarsMaxStarsCount);
    Node.WriteAsInteger('SkyStarsStartHour', SkyStarsStartHour);
    Node.WriteAsInteger('SkyStarsEndHour', SkyStarsEndHour);
    Node.WriteAsAffineVector('SkyScaleFactor', SkyScaleFactor, 3);
    Node.WriteAsSingle('SkyFocalLength', SkyFocalLength);
    Node.WriteAsSingle('SkySceneScaleX', SkySceneScaleX);
    Node.WriteAsSingle('SkySceneScaleY', SkySceneScaleY);
    Node.WriteAsInteger('DateTimeYear', Year);
    Node.WriteAsInteger('DateTimeMonth', Month);
    Node.WriteAsInteger('DateTimeDay', Day);
    Node.WriteAsInteger('DateTimeHour', Hour);
    Node.WriteAsInteger('DateTimeMinute', Minute);
    Node.WriteAsInteger('DateTimeSecond', Second);
    Node.WriteAsBoolean('DateTimeEnable', DateTimeEnable);
    Node.WriteAsSingle('CloudsBlockHorizon', CloudsBlockHorizon);
    Node.WriteAsSingle('CloudsBlockHeight', CloudsBlockHeight);
    Node.WriteAsSingle('CloudsBlockSpeedFactor', CloudsBlockSpeedFactor);
    Node.WriteAsSingle('CloudsBlockFogDensity', CloudsBlockFogDensity);
    Node.WriteAsBoolean('CloudsBlockVisible', CloudsBlockVisible);
    Node.WriteAsBoolean('CloudsBlockActive', CloudsBlockActive);
    Node.WriteAsBoolean('AirActive', AirActive);
    Node.WriteAsInteger('AirWeather', AirWeather);
    Node.WriteAsInteger('AirWeatherTarget', AirWeatherTarget);
    Node.WriteAsInteger('AirWeatherIntervalTarget', AirWeatherIntervalTarget);
    Node.WriteAsBoolean('AirWeatherRandom', AirWeatherRandom);
    Node.WriteAsInteger('AirWeatherRandomStart', AirWeatherRandomStart);
    Node.WriteAsInteger('AirWeatherRandomEnd', AirWeatherRandomEnd);
    Node.WriteAsBoolean('AirWindRandom', AirWindRandom);
    Node.WriteAsVector('AirWindVector', AirWindVector, 4);
    Node.WriteAsVector('AirWindVectorTarget', AirWindVectorTarget, 4);
    Node.WriteAsInteger('AirWindIntervalTarget', AirWindIntervalTarget);
  end;
end;

procedure TXLightPattern.CurrentLightToPattern;
var
  World: TXProject;
begin
  World := TXProject(TXLightPatterns(Collection).Project);
  HDRIndex := World.RenderTree.PHDR.Presets.CurrentHDRIndex;
  ColorTableIndex := TXColorTableInterface(World.GetEnvironment.ColorTableInterface).CurrTableInd;
  SkyDome := World.GetEnvironment.Sky.Material.LibMaterialName;
  LensFlareFile := World.GetEnvironment.FlareFileName;
  LightSourceManager.AssignFrom;
  SkyVisible := World.GetEnvironment.Sky.SkyVisible;
  SkyActive := World.GetEnvironment.Sky.SkyActive;
  SkyUpStartAngle := World.GetEnvironment.Sky.UpperBand.StartAngle;
  SkyUpStopAngle := World.GetEnvironment.Sky.UpperBand.StopAngle;
  SkyUpStartColor := World.GetEnvironment.Sky.UpperBand.StartColor.Channels;
  SkyUpStopColor := World.GetEnvironment.Sky.UpperBand.StopColor.Channels;
  SkyUpSlices := World.GetEnvironment.Sky.UpperBand.Slices;
  SkyUpStacks := World.GetEnvironment.Sky.UpperBand.Stacks;
  SkyUpStartAngleUV := World.GetEnvironment.Sky.UpperBand.StartAngleUV;
  SkyUpStopAngleUV := World.GetEnvironment.Sky.UpperBand.StopAngleUV;
  SkyDownStartAngle := World.GetEnvironment.Sky.LowerBand.StartAngle;
  SkyDownStopAngle := World.GetEnvironment.Sky.LowerBand.StopAngle;
  SkyDownStartColor := World.GetEnvironment.Sky.LowerBand.StartColor.Channels;
  SkyDownStopColor := World.GetEnvironment.Sky.LowerBand.StopColor.Channels;
  SkyDownSlices := World.GetEnvironment.Sky.LowerBand.Slices;
  SkyDownStacks := World.GetEnvironment.Sky.LowerBand.Stacks;
  SkyDownStartAngleUV := World.GetEnvironment.Sky.LowerBand.StartAngleUV;
  SkyDownStopAngleUV := World.GetEnvironment.Sky.LowerBand.StopAngleUV;
  SkyStarsVisible := World.GetEnvironment.Sky.Stars.Visible;
  SkyStarsActive := World.GetEnvironment.Sky.Stars.Active;
  SkyStarsTwinkle := World.GetEnvironment.Sky.Stars.Twinkle;
  SkyStarsRadius := World.GetEnvironment.Sky.Stars.Radius;
  SkyStarsMaxStarsCount := World.GetEnvironment.Sky.Stars.MaxStarsCount;
  SkyStarsStartHour := World.GetEnvironment.Sky.Stars.StartHour;
  SkyStarsEndHour := World.GetEnvironment.Sky.Stars.EndHour;
  SkyScaleFactor := World.GetEnvironment.Sky.ScaleFactor.AsAffineVector;
  SkyFocalLength := World.GetEnvironment.Sky.FocalLength;
  SkySceneScaleX := World.GetEnvironment.Sky.SceneScaleX;
  SkySceneScaleY := World.GetEnvironment.Sky.SceneScaleY;
  Year := World.GetEnvironment.DateTimeManager.GetYear;
  Month := World.GetEnvironment.DateTimeManager.GetMonth;
  Day := World.GetEnvironment.DateTimeManager.GetDay;
  Hour := World.GetEnvironment.DateTimeManager.GetHour;
  Minute := World.GetEnvironment.DateTimeManager.GetMinute;
  Second := World.GetEnvironment.DateTimeManager.GetSecond;
  DateTimeEnable := World.GetEnvironment.DateTimeManager.FEnabled;
  CloudsBlockHorizon := World.GetEnvironment.CloudsBlock.Horizon;
  CloudsBlockHeight := World.GetEnvironment.CloudsBlock.Height;
  CloudsBlockSpeedFactor := World.GetEnvironment.CloudsBlock.SpeedFactor;
  CloudsBlockFogDensity := World.GetEnvironment.CloudsBlock.FogDensity;
  CloudsBlockVisible := World.GetEnvironment.CloudsBlock.FVisible;
  CloudsBlockActive := World.GetEnvironment.CloudsBlock.Active;
  AirActive := World.GetEnvironment.Air.Active;
  AirWeather := World.GetEnvironment.Air.Weather;
  AirWeatherTarget := World.GetEnvironment.Air.WeatherTarget;
  AirWeatherIntervalTarget := World.GetEnvironment.Air.WeatherIntervalTarget;
  AirWeatherRandom := World.GetEnvironment.Air.WeatherRandom;
  AirWeatherRandomStart := World.GetEnvironment.Air.WeatherRandomStart;
  AirWeatherRandomEnd := World.GetEnvironment.Air.WeatherRandomEnd;
  AirWindRandom := World.GetEnvironment.Air.WindRandom;
  AirWindVector := World.GetEnvironment.Air.WindVector;
  AirWindVectorTarget := World.GetEnvironment.Air.WindVectorTarget;
  AirWindIntervalTarget := World.GetEnvironment.Air.WindIntervalTarget;
end;

{ @routine $7E9C98 TXLightPatterns_Create }
constructor TXLightPatterns.Create;
begin
  inherited Create(TXLightPattern);
  FileName := '';
  Project := nil;
  CurrentIndex := -1;
  BlendTime := 10000;
  BlendFactor := 0;
  FlareData := TXLensFlareDataList.Create;
  LightSources := TXLightSourceDataList.Create(Self);
end;
{ @end $7E9C98 }

{ @routine $7E9D1C TXLightPatterns_Destroy }
destructor TXLightPatterns.Destroy;
begin
  LightSources.Free;
  FlareData.Free;
  inherited Destroy;
end;
{ @end $7E9D1C }

{ @routine $7E9D58 TXLightPatterns_Assign }
procedure TXLightPatterns.Assign(Source: TPersistent);
begin
  if Source is TXLightPatterns then
  begin
    FileName := TXLightPatterns(Source).FileName;
    CurrentIndex := TXLightPatterns(Source).CurrentIndex;
    BlendTime := TXLightPatterns(Source).BlendTime;
    BlendFactor := TXLightPatterns(Source).BlendFactor;
    inherited Assign(Source);
  end;
end;
{ @end $7E9D58 }

{ @routine $7E9D9C TXLightPatterns_AddLightPattern }
function TXLightPatterns.AddLightPattern: TXLightPattern;
begin
  Result := TXLightPattern(inherited Add);
end;
{ @end $7E9D9C }

{ @routine $7E9DA8 TXLightPatterns_GetLightPatternByID }
function TXLightPatterns.GetLightPatternByID(Name: AnsiString): TXLightPattern;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if SameText(GetLightPattern(I).PatternID, Name) then
    begin
      Result := GetLightPattern(I);
      Break;
    end;
end;
{ @end $7E9DA8 }

{ @routine $7E9E34 TXLightPatterns_GetLightPattern }
function TXLightPatterns.GetLightPattern(Index: Integer): TXLightPattern;
begin
  if (Index >= 0) and (Index < Count) then Result := TXLightPattern(GetItem(Index))
  else Result := nil;
end;
{ @end $7E9E34 }

{ @routine $7E9E5C TXLightPatterns_LoadFromFile }
procedure TXLightPatterns.LoadFromFile(const Path: AnsiString);
var
  Stream: TStream;
begin
  if FileStreamExists(Path) then
  begin
    Stream := CreateFileStream(Path, fmOpenRead or fmShareDenyWrite, False);
    try
      LoadFromStream(Stream);
      FileName := Path;
    finally
      Stream.Free;
    end;
  end;
end;
{ @end $7E9E5C }

{ @routine $7E9EC8 TXLightPatterns_LoadFromStream }
procedure TXLightPatterns.LoadFromStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Root, Child: TOSWParserStruct;
  I: Integer;
  Item: TXLightPattern;
begin
  Parser := TOSWParserEx.Create;
  try
    Parser.LoadFromStream(Stream);
    if Parser.GetCount = 0 then Exit;
    Root := Parser.GetSection(0).GetChild('LightPatterns');
    if Root = nil then Exit;
    Clear;
    for I := 0 to Root.GetCount - 1 do
    begin
      Item := AddLightPattern;
      Child := Root.GetChildByIndex(I);
      Item.LoadFromStruct(Child);
    end;
  finally
    Parser.Free;
  end;
end;
{ @end $7E9EC8 }

procedure TXLightPatterns.SaveToFile(const Path: AnsiString);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(Path, fmCreate, False);
  try
    SaveToStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXLightPatterns.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Root, Child: TOSWParserStruct;
  I: Integer;
  Item: TXLightPattern;
begin
  Parser := TOSWParserEx.Create;
  Root := Parser.AddSection(nil, '', '', '').AddChild('LightPatterns');
  for I := 0 to Count - 1 do
  begin
    Item := GetLightPattern(I);
    Child := Root.AddChild('*');
    Item.SaveToStruct(Child);
  end;
  Parser.SaveToStream(Stream);
  Parser.Free;
end;

{ @routine $7E9F78 TXLightPatterns_SetLightPattern }
procedure TXLightPatterns.SetLightPattern(const Name: AnsiString);
begin
  SetLightPattern(GetLightPatternByID(Name));
end;
{ @end $7E9F78 }

{ @routine $7E9F94 TXLightPatterns_ApplyIndex }
procedure TXLightPatterns.SetLightPattern(Index: Integer); // @identity ApplyIndex
begin
  SetLightPattern(GetLightPattern(Index));
end;
{ @end $7E9F94 }

{ @routine $7E9FB0 TXLightPatterns_Apply }
procedure TXLightPatterns.SetLightPattern(Item: TXLightPattern); // @identity Apply
var
  World: TXProject;
  Flare: TXLensFlareData;
begin
  if Assigned(Item) then
  begin
    World := TXProject(Project);
    World.RenderTree.PHDR.Presets.SetCurrentHDRIndex(Item.HDRIndex);
    TXColorTableInterface(World.GetEnvironment.ColorTableInterface).SetCurrTableInd(Item.ColorTableIndex);
    World.GetEnvironment.Sky.Material.SetLibMaterialName(Item.SkyDome);
    World.GetEnvironment.Sky.BlendLibMaterial := nil;
    World.GetEnvironment.Sky.BlendMode := False;
    if not SameText(World.GetEnvironment.FlareFileName, Item.LensFlareFile) then
    begin
      Flare := FlareData.Get(Item.LensFlareFile);
      if Assigned(Flare) and Flare.IsLoaded then World.GetEnvironment.LFAssignFrom(Flare)
      else World.GetEnvironment.LFLoadFromFile(Item.LensFlareFile);
    end;
    if Item.LightSourceManager.Count > 0 then Item.LightSourceManager.AssignTo;
    World.GetEnvironment.Sky.SkyVisible := Item.SkyVisible;
    World.GetEnvironment.Sky.SkyActive := Item.SkyActive;
    World.GetEnvironment.Sky.UpperBand.SetStartAngle(Item.SkyUpStartAngle);
    World.GetEnvironment.Sky.UpperBand.SetStopAngle(Item.SkyUpStopAngle);
    World.GetEnvironment.Sky.UpperBand.StartColor.SetColorVector(Item.SkyUpStartColor);
    World.GetEnvironment.Sky.UpperBand.StopColor.SetColorVector(Item.SkyUpStopColor);
    World.GetEnvironment.Sky.UpperBand.SetSlices(Item.SkyUpSlices);
    World.GetEnvironment.Sky.UpperBand.SetStacks(Item.SkyUpStacks);
    World.GetEnvironment.Sky.UpperBand.StartAngleUV := Item.SkyUpStartAngleUV;
    World.GetEnvironment.Sky.UpperBand.StopAngleUV := Item.SkyUpStopAngleUV;
    World.GetEnvironment.Sky.LowerBand.SetStartAngle(Item.SkyDownStartAngle);
    World.GetEnvironment.Sky.LowerBand.SetStopAngle(Item.SkyDownStopAngle);
    World.GetEnvironment.Sky.LowerBand.StartColor.SetColorVector(Item.SkyDownStartColor);
    World.GetEnvironment.Sky.LowerBand.StopColor.SetColorVector(Item.SkyDownStopColor);
    World.GetEnvironment.Sky.LowerBand.SetSlices(Item.SkyDownSlices);
    World.GetEnvironment.Sky.LowerBand.SetStacks(Item.SkyDownStacks);
    World.GetEnvironment.Sky.LowerBand.StartAngleUV := Item.SkyDownStartAngleUV;
    World.GetEnvironment.Sky.LowerBand.StopAngleUV := Item.SkyDownStopAngleUV;
    World.GetEnvironment.Sky.Stars.SetVisible(Item.SkyStarsVisible);
    World.GetEnvironment.Sky.Stars.SetActive(Item.SkyStarsActive);
    World.GetEnvironment.Sky.Stars.SetTwinkle(Item.SkyStarsTwinkle);
    World.GetEnvironment.Sky.Stars.SetRadius(Item.SkyStarsRadius);
    World.GetEnvironment.Sky.Stars.SetMaxStarsCount(Item.SkyStarsMaxStarsCount);
    World.GetEnvironment.Sky.Stars.SetStartHour(Item.SkyStarsStartHour);
    World.GetEnvironment.Sky.Stars.SetEndHour(Item.SkyStarsEndHour);
    World.GetEnvironment.Sky.ScaleFactor.SetAsAffineVector(Item.SkyScaleFactor);
    World.GetEnvironment.Sky.FocalLength := Item.SkyFocalLength;
    World.GetEnvironment.Sky.SceneScaleX := Item.SkySceneScaleX;
    World.GetEnvironment.Sky.SceneScaleY := Item.SkySceneScaleY;
    World.GetEnvironment.DateTimeManager.SetYear(Item.Year);
    World.GetEnvironment.DateTimeManager.SetMonth(Item.Month);
    World.GetEnvironment.DateTimeManager.SetDay(Item.Day);
    World.GetEnvironment.DateTimeManager.SetHour(Item.Hour);
    World.GetEnvironment.DateTimeManager.SetMinute(Item.Minute);
    World.GetEnvironment.DateTimeManager.SetSecond(Item.Second);
    World.GetEnvironment.DateTimeManager.FEnabled := Item.DateTimeEnable;
    World.GetEnvironment.CloudsBlock.Horizon := Item.CloudsBlockHorizon;
    World.GetEnvironment.CloudsBlock.Height := Item.CloudsBlockHeight;
    World.GetEnvironment.CloudsBlock.SpeedFactor := Item.CloudsBlockSpeedFactor;
    World.GetEnvironment.CloudsBlock.FogDensity := Item.CloudsBlockFogDensity;
    World.GetEnvironment.CloudsBlock.SetVisible(Item.CloudsBlockVisible);
    World.GetEnvironment.CloudsBlock.Active := Item.CloudsBlockActive;
    World.GetEnvironment.Air.Active := Item.AirActive;
    World.GetEnvironment.Air.SetWeather(Item.AirWeather);
    World.GetEnvironment.Air.SetWeatherTarget(Item.AirWeatherTarget);
    World.GetEnvironment.Air.SetWeatherIntervalTarget(Item.AirWeatherIntervalTarget);
    World.GetEnvironment.Air.SetWeatherRandom(Item.AirWeatherRandom);
    World.GetEnvironment.Air.SetWeatherRandomStart(Item.AirWeatherRandomStart);
    World.GetEnvironment.Air.SetWeatherRandomEnd(Item.AirWeatherRandomEnd);
    World.GetEnvironment.Air.SetWindRandom(Item.AirWindRandom);
    World.GetEnvironment.Air.SetWindVector(Item.AirWindVector);
    World.GetEnvironment.Air.SetWindVectorTarget(Item.AirWindVectorTarget);
    World.GetEnvironment.Air.SetWindIntervalTarget(Item.AirWindIntervalTarget);
  end;
end;
{ @end $7E9FB0 }

{ @routine $7EA618 TXLightPatterns_StartBlendToPattern }
procedure TXLightPatterns.StartBlendToPattern(const Name: AnsiString);
var
  Item: TXLightPattern;
  First, Second: TXLensFlareData;
begin
  if IsBlended then Exit;
  SetBlendToPatternID(Name);
  BlendFactor := 0;
  Item := GetLightPattern(CurrentIndex);
  if Assigned(Item) then
  begin
    with TXProject(Project).GetEnvironment do
    begin
      LightSources.AssignFrom;
      StartData.SkyVisible := Sky.SkyVisible;
      StartData.SkyActive := Sky.SkyActive;
      StartData.SkyUpStartAngle := Sky.UpperBand.StartAngle;
      StartData.SkyUpStopAngle := Sky.UpperBand.StopAngle;
      StartData.SkyUpStartColor := Sky.UpperBand.StartColor.Channels;
      StartData.SkyUpStopColor := Sky.UpperBand.StopColor.Channels;
      StartData.SkyUpSlices := Sky.UpperBand.Slices;
      StartData.SkyUpStacks := Sky.UpperBand.Stacks;
      StartData.SkyUpStartAngleUV := Sky.UpperBand.StartAngleUV;
      StartData.SkyUpStopAngleUV := Sky.UpperBand.StopAngleUV;
      StartData.SkyDownStartAngle := Sky.LowerBand.StartAngle;
      StartData.SkyDownStopAngle := Sky.LowerBand.StopAngle;
      StartData.SkyDownStartColor := Sky.LowerBand.StartColor.Channels;
      StartData.SkyDownStopColor := Sky.LowerBand.StopColor.Channels;
      StartData.SkyDownSlices := Sky.LowerBand.Slices;
      StartData.SkyDownStacks := Sky.LowerBand.Stacks;
      StartData.SkyDownStartAngleUV := Sky.LowerBand.StartAngleUV;
      StartData.SkyDownStopAngleUV := Sky.LowerBand.StopAngleUV;
      StartData.SkyStarsVisible := Sky.Stars.Visible;
      StartData.SkyStarsActive := Sky.Stars.Active;
      StartData.SkyStarsTwinkle := Sky.Stars.Twinkle;
      StartData.SkyStarsRadius := Sky.Stars.Radius;
      StartData.SkyStarsMaxStarsCount := Sky.Stars.MaxStarsCount;
      StartData.SkyStarsStartHour := Sky.Stars.StartHour;
      StartData.SkyStarsEndHour := Sky.Stars.EndHour;
      StartData.SkyScaleFactor := Sky.ScaleFactor.AsAffineVector;
      StartData.SkyFocalLength := Sky.FocalLength;
      StartData.SkySceneScaleX := Sky.SceneScaleX;
      StartData.SkySceneScaleY := Sky.SceneScaleY;
      StartData.Year := DateTimeManager.GetYear;
      StartData.Month := DateTimeManager.GetMonth;
      StartData.Day := DateTimeManager.GetDay;
      StartData.Hour := DateTimeManager.GetHour;
      StartData.Minute := DateTimeManager.GetMinute;
      StartData.Second := DateTimeManager.GetSecond;
      StartData.DateTimeEnable := DateTimeManager.FEnabled;
      StartData.CloudsBlockHorizon := CloudsBlock.Horizon;
      StartData.CloudsBlockHeight := CloudsBlock.Height;
      StartData.CloudsBlockSpeedFactor := CloudsBlock.SpeedFactor;
      StartData.CloudsBlockFogDensity := CloudsBlock.FogDensity;
      StartData.CloudsBlockVisible := CloudsBlock.FVisible;
      StartData.CloudsBlockActive := CloudsBlock.Active;
      StartData.AirActive := Air.Active;
      StartData.AirWeather := Air.Weather;
      StartData.AirWeatherTarget := Air.WeatherTarget;
      StartData.AirWeatherIntervalTarget := Air.WeatherIntervalTarget;
      StartData.AirWeatherRandom := Air.WeatherRandom;
      StartData.AirWeatherRandomStart := Air.WeatherRandomStart;
      StartData.AirWeatherRandomEnd := Air.WeatherRandomEnd;
      StartData.AirWindRandom := Air.WindRandom;
      StartData.AirWindVector := Air.WindVector;
      StartData.AirWindVectorTarget := Air.WindVectorTarget;
      StartData.AirWindIntervalTarget := Air.WindIntervalTarget;
      Sky.BlendLibMaterial := Sky.Material.MaterialLibrary.LibMaterialByName(Item.SkyDome);
      Sky.BlendAlpha := 0;
      Sky.BlendMode := True;
      First := FlareData.GetOrCreate(FlareFileName);
      Second := FlareData.GetOrCreate(Item.LensFlareFile);
      if not First.IsLoaded then First.LoadFromFile(First.FileName);
      if not Second.IsLoaded then Second.LoadFromFile(Second.FileName);
    end;
  end;
end;
{ @end $7EA618 }

{ @routine $7EAB10 TXLightPatterns_GetIndexByID }
function TXLightPatterns.GetIndexByID(const Name: AnsiString): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to Count - 1 do
    if SameText(GetLightPattern(I).PatternID, Name) then
    begin
      Result := I;
      Break;
    end;
end;
{ @end $7EAB10 }

{ @routine $7EAB5C TXLightPatterns_DoProgress }
procedure TXLightPatterns.DoProgress(const Times: TProgressTimes);
var
  Previous: Single;
  Item: TXLightPattern;
  Env: TXEnvironment;
begin
  if (BlendTime > 0) and (CurrentIndex >= 0) and (CurrentIndex < Count) then
  begin
    Previous := BlendFactor;
    BlendFactor := BlendFactor + Times.DeltaTime * 1000 * TXProject(Project).GetDateTimeManager.GetCurrentIntervalFactor / BlendTime;
    Item := GetLightPattern(CurrentIndex);
    if Assigned(Item) then
    begin
      Env := TXProject(Project).GetEnvironment;
      LightSources.DoBlend(Item.LightSourceManager, BlendFactor);
      Env.Sky.SkyVisible := OSWGeometry.Round(OSWGeometry.Lerp(Byte(StartData.SkyVisible), Byte(Item.SkyVisible), BlendFactor)) = 1;
      Env.Sky.SkyActive := OSWGeometry.Round(OSWGeometry.Lerp(Byte(StartData.SkyActive), Byte(Item.SkyActive), BlendFactor)) = 1;
      Env.Sky.UpperBand.SetStartAngle(OSWGeometry.Lerp(StartData.SkyUpStartAngle, Item.SkyUpStartAngle, BlendFactor));
      Env.Sky.UpperBand.SetStopAngle(OSWGeometry.Lerp(StartData.SkyUpStopAngle, Item.SkyUpStopAngle, BlendFactor));
      Env.Sky.UpperBand.StartColor.SetColorVector(VectorLerp(StartData.SkyUpStartColor, Item.SkyUpStartColor, BlendFactor));
      Env.Sky.UpperBand.StopColor.SetColorVector(VectorLerp(StartData.SkyUpStopColor, Item.SkyUpStopColor, BlendFactor));
      Env.Sky.UpperBand.SetSlices(OSWGeometry.Round(OSWGeometry.Lerp(StartData.SkyUpSlices, Item.SkyUpSlices, BlendFactor)));
      Env.Sky.UpperBand.SetStacks(OSWGeometry.Round(OSWGeometry.Lerp(StartData.SkyUpStacks, Item.SkyUpStacks, BlendFactor)));
      Env.Sky.UpperBand.StartAngleUV := OSWGeometry.Lerp(StartData.SkyUpStartAngleUV, Item.SkyUpStartAngleUV, BlendFactor);
      Env.Sky.UpperBand.StopAngleUV := OSWGeometry.Lerp(StartData.SkyUpStopAngleUV, Item.SkyUpStopAngleUV, BlendFactor);
      Env.Sky.LowerBand.SetStartAngle(OSWGeometry.Lerp(StartData.SkyDownStartAngle, Item.SkyDownStartAngle, BlendFactor));
      Env.Sky.LowerBand.SetStopAngle(OSWGeometry.Lerp(StartData.SkyDownStopAngle, Item.SkyDownStopAngle, BlendFactor));
      Env.Sky.LowerBand.StartColor.SetColorVector(VectorLerp(StartData.SkyDownStartColor, Item.SkyDownStartColor, BlendFactor));
      Env.Sky.LowerBand.StopColor.SetColorVector(VectorLerp(StartData.SkyDownStopColor, Item.SkyDownStopColor, BlendFactor));
      Env.Sky.LowerBand.SetSlices(OSWGeometry.Round(OSWGeometry.Lerp(StartData.SkyDownSlices, Item.SkyDownSlices, BlendFactor)));
      Env.Sky.LowerBand.SetStacks(OSWGeometry.Round(OSWGeometry.Lerp(StartData.SkyDownStacks, Item.SkyDownStacks, BlendFactor)));
      Env.Sky.LowerBand.StartAngleUV := OSWGeometry.Lerp(StartData.SkyDownStartAngleUV, Item.SkyDownStartAngleUV, BlendFactor);
      Env.Sky.LowerBand.StopAngleUV := OSWGeometry.Lerp(StartData.SkyDownStopAngleUV, Item.SkyDownStopAngleUV, BlendFactor);
      Env.Sky.Stars.SetVisible(OSWGeometry.Round(OSWGeometry.Lerp(Byte(StartData.SkyStarsVisible), Byte(Item.SkyStarsVisible), BlendFactor)) = 1);
      Env.Sky.Stars.SetActive(OSWGeometry.Round(OSWGeometry.Lerp(Byte(StartData.SkyStarsActive), Byte(Item.SkyStarsActive), BlendFactor)) = 1);
      Env.Sky.Stars.SetTwinkle(OSWGeometry.Round(OSWGeometry.Lerp(Byte(StartData.SkyStarsTwinkle), Byte(Item.SkyStarsTwinkle), BlendFactor)) = 1);
      Env.Sky.Stars.SetRadius(OSWGeometry.Lerp(StartData.SkyStarsRadius, Item.SkyStarsRadius, BlendFactor));
      Env.Sky.Stars.SetMaxStarsCount(OSWGeometry.Round(OSWGeometry.Lerp(StartData.SkyStarsMaxStarsCount, Item.SkyStarsMaxStarsCount, BlendFactor)));
      Env.Sky.Stars.SetStartHour(OSWGeometry.Round(OSWGeometry.Lerp(StartData.SkyStarsStartHour, Item.SkyStarsStartHour, BlendFactor)));
      Env.Sky.Stars.SetEndHour(OSWGeometry.Round(OSWGeometry.Lerp(StartData.SkyStarsEndHour, Item.SkyStarsEndHour, BlendFactor)));
      Env.Sky.ScaleFactor.SetAsAffineVector(VectorLerp(StartData.SkyScaleFactor, Item.SkyScaleFactor, BlendFactor));
      Env.Sky.FocalLength := OSWGeometry.Lerp(StartData.SkyFocalLength, Item.SkyFocalLength, BlendFactor);
      Env.Sky.SceneScaleX := OSWGeometry.Lerp(StartData.SkySceneScaleX, Item.SkySceneScaleX, BlendFactor);
      Env.Sky.SceneScaleY := OSWGeometry.Lerp(StartData.SkySceneScaleY, Item.SkySceneScaleY, BlendFactor);
      Env.DateTimeManager.FEnabled := OSWGeometry.Round(OSWGeometry.Lerp(Byte(StartData.DateTimeEnable), Byte(Item.DateTimeEnable), BlendFactor)) = 1;
      Env.CloudsBlock.Horizon := OSWGeometry.Lerp(StartData.CloudsBlockHorizon, Item.CloudsBlockHorizon, BlendFactor);
      Env.CloudsBlock.Height := OSWGeometry.Lerp(StartData.CloudsBlockHeight, Item.CloudsBlockHeight, BlendFactor);
      Env.CloudsBlock.SpeedFactor := OSWGeometry.Lerp(StartData.CloudsBlockSpeedFactor, Item.CloudsBlockSpeedFactor, BlendFactor);
      Env.CloudsBlock.FogDensity := OSWGeometry.Lerp(StartData.CloudsBlockFogDensity, Item.CloudsBlockFogDensity, BlendFactor);
      Env.CloudsBlock.SetVisible(OSWGeometry.Round(OSWGeometry.Lerp(Byte(StartData.CloudsBlockVisible), Byte(Item.CloudsBlockVisible), BlendFactor)) = 1);
      Env.CloudsBlock.Active := OSWGeometry.Round(OSWGeometry.Lerp(Byte(StartData.CloudsBlockActive), Byte(Item.CloudsBlockActive), BlendFactor)) = 1;
      Env.Air.Active := OSWGeometry.Round(OSWGeometry.Lerp(Byte(StartData.AirActive), Byte(Item.AirActive), BlendFactor)) = 1;
      Env.Air.SetWeather(OSWGeometry.Round(OSWGeometry.Lerp(StartData.AirWeather, Item.AirWeather, BlendFactor)));
      Env.Air.SetWeatherTarget(OSWGeometry.Round(OSWGeometry.Lerp(StartData.AirWeatherTarget, Item.AirWeatherTarget, BlendFactor)));
      Env.Air.SetWeatherIntervalTarget(OSWGeometry.Round(OSWGeometry.Lerp(StartData.AirWeatherIntervalTarget, Item.AirWeatherIntervalTarget, BlendFactor)));
      Env.Air.SetWeatherRandom(OSWGeometry.Round(OSWGeometry.Lerp(Byte(StartData.AirWeatherRandom), Byte(Item.AirWeatherRandom), BlendFactor)) = 1);
      Env.Air.SetWeatherRandomStart(OSWGeometry.Round(OSWGeometry.Lerp(StartData.AirWeatherRandomStart, Item.AirWeatherRandomStart, BlendFactor)));
      Env.Air.SetWeatherRandomEnd(OSWGeometry.Round(OSWGeometry.Lerp(StartData.AirWeatherRandomEnd, Item.AirWeatherRandomEnd, BlendFactor)));
      Env.Air.SetWindRandom(OSWGeometry.Round(OSWGeometry.Lerp(Byte(StartData.AirWindRandom), Byte(Item.AirWindRandom), BlendFactor)) = 1);
      Env.Air.SetWindVector(VectorLerp(StartData.AirWindVector, Item.AirWindVector, BlendFactor));
      Env.Air.SetWindVectorTarget(VectorLerp(StartData.AirWindVectorTarget, Item.AirWindVectorTarget, BlendFactor));
      Env.Air.SetWindIntervalTarget(OSWGeometry.Round(OSWGeometry.Lerp(StartData.AirWindIntervalTarget, Item.AirWindIntervalTarget, BlendFactor)));
      Env.LFBlend(ClampValue(OSWGeometry.Round(Previous), 0, 1) <> ClampValue(OSWGeometry.Round(BlendFactor), 0, 1));
      Env.Sky.BlendAlpha := BlendFactor;
    end;
    if BlendFactor >= 1 then
    begin
      SetLightPattern(CurrentIndex);
      BlendFactor := 0;
      CurrentIndex := -1;
    end;
  end;
end;
{ @end $7EAB5C }

{ @routine $7EB634 TXLightPatterns_IsBlended }
function TXLightPatterns.IsBlended: Boolean;
begin
  Result := (BlendTime > 0) and (CurrentIndex >= 0) and (CurrentIndex < Count);
end;
{ @end $7EB634 }

{ @routine $7EB658 TXLightPatterns_ResetBlend }
procedure TXLightPatterns.ResetBlend;
begin
  if IsBlended then
  begin
    BlendFactor := 1;
    SetLightPattern(CurrentIndex);
    BlendFactor := 0;
    CurrentIndex := -1;
  end;
end;
{ @end $7EB658 }

{ @routine $7EB688 TXLightPatterns_SetBlendToPatternIndex }
procedure TXLightPatterns.SetBlendToPatternIndex(Index: Integer);
begin
  if (Index >= 0) and (Index < Count) then CurrentIndex := Index;
end;
{ @end $7EB688 }

{ @routine $7EB6A4 TXLightPatterns_GetBlendToPatternID }
function TXLightPatterns.GetBlendToPatternID: AnsiString;
begin
  if GetBlendToPattern <> nil then Result := GetBlendToPattern.PatternID
  else Result := '';
end;
{ @end $7EB6A4 }

{ @routine $7EB6D4 TXLightPatterns_SetBlendToPatternID }
procedure TXLightPatterns.SetBlendToPatternID(const Name: AnsiString);
begin
  SetBlendToPatternIndex(GetIndexByID(Name));
end;
{ @end $7EB6D4 }

{ @routine $7EB6F0 TXLightPatterns_GetBlendToPattern }
function TXLightPatterns.GetBlendToPattern: TXLightPattern;
begin
  if (CurrentIndex >= 0) and (CurrentIndex < Count) then Result := GetLightPattern(CurrentIndex)
  else Result := nil;
end;
{ @end $7EB6F0 }

{ @routine $7EB718 TXLightPatterns_SetBlendToPattern }
procedure TXLightPatterns.SetBlendToPattern(Item: TXLightPattern);
begin
  SetBlendToPatternIndex(Item.Index);
end;
{ @end $7EB718 }

// @unit-initialization $7EB764
// @unit-finalization $7EB734
initialization
end.
