unit XColorTable;

interface

uses Classes, SysUtils, OSWGeometry, OSWScene, OSWSerializer, OSWPersistentClasses, XDateTimeManager, XLightPatterns;

type
  TColorVector4b = array[0..3] of Byte; // @size $04

  TXColorTableItem = class(TObject) // @size $5C
  public
    SkyDomeHorizon: TColorVector4b; // @offset $04
    SkyDomeTop: TColorVector4b; // @offset $08
    Fog: TColorVector4b; // @offset $0C
    Ambient: TColorVector4b; // @offset $10
    CloudFogColor: TColorVector4b; // @offset $14
    CloudColor: TColorVector4b; // @offset $18
    LSAmbient: TColorVector4b; // @offset $1C
    LSDiffuse: TColorVector4b; // @offset $20
    LSSpecular: TColorVector4b; // @offset $24
    MoonAmbient: TColorVector4b; // @offset $28
    MoonDiffuse: TColorVector4b; // @offset $2C
    MoonSpecular: TColorVector4b; // @offset $30
    ShadowBlendingDiffuse: TColorVector4b; // @offset $34
    FogStart: Word; // @offset $38
    FogEnd: Word; // @offset $3A
    FogMode: TFogMode; // @offset $3C
    HFogStart: Word; // @offset $3E
    HFogMode: TFogMode; // @offset $40
    FogBack: TColorVector4b; // @offset $41
    FogDepthFactor: Single; // @offset $48
    CloudFogBackColor: TColorVector4b; // @offset $4C
    SpaceHeightScale: Single; // @offset $50
    FogExpDepthFactor: Single; // @offset $54
    Name: AnsiString; // @offset $58
    procedure Fill(SkyDomeTopR, SkyDomeTopG, SkyDomeTopB, SkyDomeTopA: Byte; SkyDomeHorizonR, SkyDomeHorizonG, SkyDomeHorizonB, SkyDomeHorizonA: Byte; FogR, FogG, FogB, FogA: Byte; AmbientR, AmbientG, AmbientB, AmbientA: Byte; CloudFogColorR, CloudFogColorG, CloudFogColorB, CloudFogColorA: Byte; CloudColorR, CloudColorG, CloudColorB, CloudColorA: Byte; LSAmbientR, LSAmbientG, LSAmbientB, LSAmbientA: Byte; LSDiffuseR, LSDiffuseG, LSDiffuseB, LSDiffuseA: Byte; LSSpecularR, LSSpecularG, LSSpecularB, LSSpecularA: Byte; MoonAmbientR, MoonAmbientG, MoonAmbientB, MoonAmbientA: Byte; MoonDiffuseR, MoonDiffuseG, MoonDiffuseB, MoonDiffuseA: Byte; MoonSpecularR, MoonSpecularG, MoonSpecularB, MoonSpecularA: Byte; ShadowBlendingDiffuseR, ShadowBlendingDiffuseG, ShadowBlendingDiffuseB, ShadowBlendingDiffuseA: Byte; AFogStart: Word; AFogEnd: Word; AFogMode: TFogMode; AHFogStart: Word; AHFogMode: TFogMode; AFogDepthFactor: Single; FogBackR, FogBackG, FogBackB, FogBackA: Byte; CloudFogBackColorR, CloudFogBackColorG, CloudFogBackColorB, CloudFogBackColorA: Byte; ASpaceHeightScale: Single; AFogExpDepthFactor: Single); // @addr $584A24
    procedure PrepareData; // @addr $5848D8
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $584C14
    procedure Assign(Source: TXColorTableItem); // @unbound
    function AsString: AnsiString; // @unbound
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
  end;

  TXStaticColorTables = class(TObject) // @size $0C
  public
    Items: TPersistentObjectList; // @offset $04
    FileName: AnsiString; // @offset $08
    constructor Create; // @addr $5858FC
    destructor Destroy; override; // @addr $585940
    procedure PrepareData; // @addr $585974
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $5859A0
    procedure Clear; // @addr $5859E4
    function Get(Index: Integer): TXColorTableItem; // @addr $5859F0
    function Add: TXColorTableItem; // @addr $5859FC
    function Count: Integer; // @addr $585A24
    function GetIndexByName(const Name: AnsiString): Integer; // @addr $585A2C
    procedure Assign(Source: TXStaticColorTables); // @unbound
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
    procedure LoadFromFile(const Path: AnsiString); // @unbound
    procedure LoadFromStream(Stream: TStream); // @unbound
    procedure SaveToFile(const Path: AnsiString); // @unbound
    procedure SaveToStream(Stream: TStream); // @unbound
    procedure Delete(Index: Integer); // @unbound
  end;

  TXColorTable = class(TObject) // @size $68
  public
    FFileName: AnsiString; // @offset $04
    Hours: array[0..23] of TXColorTableItem; // @offset $08
    constructor Create; // @addr $585A78
    destructor Destroy; override; // @addr $585AC0
    procedure PrepareData; // @addr $585AF4
    function GetColorTableItem(Index: Integer): TXColorTableItem; // @addr $587600
    procedure LoadFromFile(const Path: AnsiString); // @addr $587618
    procedure Assign(Source: TXColorTable); // @unbound
    procedure SaveToFile(const Path: AnsiString); // @unbound
  published
    property FileName: AnsiString read FFileName;
  end;

  TXColorTableInterface = class(TObject) // @size $48
  public
    Months: array[0..11] of TXColorTable; // @offset $04
    Clock: TXDateTimeManager; // @offset $34
    FStaticTables: TXStaticColorTables; // @offset $38
    FLightPatterns: TXLightPatterns; // @offset $3C
    StaticIndex: Integer; // @offset $40
    FFileName: AnsiString; // @offset $44
    constructor Create; // @addr $5881F8
    destructor Destroy; override; // @addr $58825C
    procedure PrepareData; // @addr $58829C
    procedure SetDateTimeManager(Value: TXDateTimeManager); // @addr $5882BC
    function GetColorTable(Index: Integer): TXColorTable; // @addr $5882C0
    function ColorLerp(A, B: TColorVector4b; Fraction: Single): TVector; // @addr $5882D8 @ida "void __userpurge $name(void *Self@<eax>, unsigned int A@<edx>, unsigned int B@<ecx>, float *Result, float Fraction);"
    procedure SetCurrTableInd(Index: Integer); // @addr $5883E4
    function GetCurrTable: TXColorTableItem; // @addr $58840C
    function GetCurrTableName: AnsiString; // @addr $588438
    procedure SetCurrTableName(const Name: AnsiString); // @addr $588474
    function GetBlendToPattern: TXLightPattern; // @addr $58A9D4
    function GetSkyDomeTop: TVector; // @addr $588490 @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    function GetSkyDomeHorizon: TVector; // @addr $588638 @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    function GetFog: TVector; // @addr $5887E0 @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    function GetAmbient: TVector; // @addr $588988 @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    function GetCloudFogColor: TVector; // @addr $588B30 @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    function GetCloudColor: TVector; // @addr $588CD8 @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    function GetLSAmbient: TVector; // @addr $588E80 @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    function GetLSDiffuse: TVector; // @addr $58901C @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    function GetLSSpecular: TVector; // @addr $5891C4 @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    function GetMoonAmbient: TVector; // @addr $589360 @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    function GetMoonDiffuse: TVector; // @addr $5894FC @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    function GetMoonSpecular: TVector; // @addr $5896A4 @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    function GetShadowBlendingDiffuse: TVector; // @addr $589840 @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    function GetFogStart: Single; // @addr $5899E8
    function GetFogEnd: Single; // @addr $589BB8
    function GetFogMode: TFogMode; // @addr $589D88
    function GetHFogStart: Single; // @addr $589E40
    function GetHFogMode: TFogMode; // @addr $58A010
    function GetFogDepthFactor: Single; // @addr $58A0C8
    function GetFogExpDepthFactor: Single; // @addr $58A234
    function GetFogBack: TVector; // @addr $58A3A0 @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    function GetCloudFogBackColor: TVector; // @addr $58A548 @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    function GetSpaceHeightScale: Single; // @addr $58A6F0
    function GetBlendFog(const Base: TVector): TVector; // @addr $58A9E8 @ida "void __usercall $name(void *Self@<eax>, const float *Base@<edx>, float *Result@<ecx>);"
    function GetBlendFogBack(const Base: TVector): TVector; // @addr $58AAD8 @ida "void __usercall $name(void *Self@<eax>, const float *Base@<edx>, float *Result@<ecx>);"
    function GetDirectFog: TVector; // @addr $58ABC8 @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    function GetDirectFogBack: TVector; // @addr $58AC98 @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    procedure LoadFromStream(Stream: TStream); // @addr $58A8C8
    procedure LoadFromFile(const FileName: AnsiString); // @addr $58A85C
    procedure Assign(Source: TXColorTableInterface); // @unbound
    procedure SaveToFile(const Path: AnsiString); // @unbound
    procedure SaveToStream(Stream: TStream); // @unbound
    function GetBlendColorTable: TXColorTableItem; // @unbound
    function GetBlendColorTableIndex: Integer; // @unbound
  published
    property DateTimeManager: TXDateTimeManager read Clock write SetDateTimeManager;
    property FileName: AnsiString read FFileName;
    property StaticTables: TXStaticColorTables read FStaticTables;
    property CurrTableInd: Integer read StaticIndex write SetCurrTableInd;
    property CurrTable: TXColorTableItem read GetCurrTable;
    property CurrTableName: AnsiString read GetCurrTableName write SetCurrTableName;
    property LightPatterns: TXLightPatterns read FLightPatterns write FLightPatterns;
  end;

function VectorFill(R, G, B, A: Byte): TColorVector4b; // @addr $584850 @ida "unsigned int __userpurge $name@<eax>(unsigned char R@<al>, unsigned char G@<dl>, unsigned char B@<cl>, unsigned char A);"
function CV4bToCV(Color: TColorVector4b): TVector; // @addr $58486C @ida "void __usercall $name(unsigned int Color@<eax>, float *Result@<edx>);"
function CVToCV4b(const Color: TVector): TColorVector4b; // @unbound
function VectorAsString(Color: TColorVector4b): AnsiString; // @unbound
function VectorAsString2(Color: TColorVector4b): AnsiString; // @unbound

implementation

uses OSWUtils, OSWApplicationFileIO;

{ @routine $584850 VectorFill }
function VectorFill(R, G, B, A: Byte): TColorVector4b;
begin
  Result[0] := R;
  Result[1] := G;
  Result[2] := B;
  Result[3] := A;
end;
{ @end $584850 }

function VectorAsString(Color: TColorVector4b): AnsiString;
begin
  Result := IntToStr(Color[0]) + ',' + IntToStr(Color[1]) + ',' +
    IntToStr(Color[2]) + ',' + IntToStr(Color[3]) + ', ';
end;

function VectorAsString2(Color: TColorVector4b): AnsiString;
begin
  Result := IntToStr(Color[0]) + ',' + IntToStr(Color[1]) + ',' +
    IntToStr(Color[2]) + ',' + IntToStr(Color[3]);
end;

{ @routine $58486C CV4bToCV }
function CV4bToCV(Color: TColorVector4b): TVector;
begin
  Result[0] := Color[0] / 255;
  Result[1] := Color[1] / 255;
  Result[2] := Color[2] / 255;
  Result[3] := Color[3] / 255;
end;
{ @end $58486C }

function CVToCV4b(const Color: TVector): TColorVector4b;
begin
  Result[0] := OSWGeometry.Round(Color[0] * 255);
  Result[1] := OSWGeometry.Round(Color[1] * 255);
  Result[2] := OSWGeometry.Round(Color[2] * 255);
  Result[3] := OSWGeometry.Round(Color[3] * 255);
end;

procedure TXColorTableItem.Assign(Source: TXColorTableItem);
begin
  if Assigned(Source) then
  begin
    SkyDomeTop := Source.SkyDomeTop;
    SkyDomeHorizon := Source.SkyDomeHorizon;
    Fog := Source.Fog;
    Ambient := Source.Ambient;
    CloudFogColor := Source.CloudFogColor;
    CloudColor := Source.CloudColor;
    LSAmbient := Source.LSAmbient;
    LSDiffuse := Source.LSDiffuse;
    LSSpecular := Source.LSSpecular;
    MoonAmbient := Source.MoonAmbient;
    MoonDiffuse := Source.MoonDiffuse;
    MoonSpecular := Source.MoonSpecular;
    ShadowBlendingDiffuse := Source.ShadowBlendingDiffuse;
    FogStart := Source.FogStart;
    FogEnd := Source.FogEnd;
    FogMode := Source.FogMode;
    HFogStart := Source.HFogStart;
    HFogMode := Source.HFogMode;
    FogDepthFactor := Source.FogDepthFactor;
    FogBack := Source.FogBack;
    CloudFogBackColor := Source.CloudFogBackColor;
    SpaceHeightScale := Source.SpaceHeightScale;
    FogExpDepthFactor := Source.FogExpDepthFactor;
    Name := Source.Name;
  end;
end;

{ @routine $5848D8 TXColorTableItem_PrepareData }
procedure TXColorTableItem.PrepareData;
begin
  SkyDomeTop := VectorFill(255, 255, 255, 255);
  SkyDomeHorizon := VectorFill(49, 126, 206, 255);
  Fog := VectorFill(140, 160, 180, 3);
  Ambient := VectorFill(128, 128, 128, 255);
  CloudFogColor := VectorFill(255, 255, 255, 255);
  CloudColor := VectorFill(255, 255, 255, 255);
  LSAmbient := VectorFill(0, 0, 0, 255);
  LSDiffuse := VectorFill(255, 255, 255, 255);
  LSSpecular := VectorFill(0, 0, 0, 255);
  MoonAmbient := VectorFill(0, 0, 0, 255);
  MoonDiffuse := VectorFill(255, 255, 255, 255);
  MoonSpecular := VectorFill(0, 0, 0, 255);
  ShadowBlendingDiffuse := VectorFill(128, 128, 128, 255);
  FogStart := 20;
  FogEnd := 50;
  FogMode := fmLinear;
  HFogStart := 20;
  HFogMode := fmLinear;
  FogDepthFactor := 0.8;
  FogBack := Fog;
  CloudFogBackColor := VectorFill(255, 255, 255, 255);
  SpaceHeightScale := 1;
  FogExpDepthFactor := 1;
  Name := '';
end;
{ @end $5848D8 }

{ @routine $584A24 TXColorTableItem_Fill }
procedure TXColorTableItem.Fill(SkyDomeTopR, SkyDomeTopG, SkyDomeTopB, SkyDomeTopA: Byte;
  SkyDomeHorizonR, SkyDomeHorizonG, SkyDomeHorizonB, SkyDomeHorizonA: Byte;
  FogR, FogG, FogB, FogA: Byte;
  AmbientR, AmbientG, AmbientB, AmbientA: Byte;
  CloudFogColorR, CloudFogColorG, CloudFogColorB, CloudFogColorA: Byte;
  CloudColorR, CloudColorG, CloudColorB, CloudColorA: Byte;
  LSAmbientR, LSAmbientG, LSAmbientB, LSAmbientA: Byte;
  LSDiffuseR, LSDiffuseG, LSDiffuseB, LSDiffuseA: Byte;
  LSSpecularR, LSSpecularG, LSSpecularB, LSSpecularA: Byte;
  MoonAmbientR, MoonAmbientG, MoonAmbientB, MoonAmbientA: Byte;
  MoonDiffuseR, MoonDiffuseG, MoonDiffuseB, MoonDiffuseA: Byte;
  MoonSpecularR, MoonSpecularG, MoonSpecularB, MoonSpecularA: Byte;
  ShadowBlendingDiffuseR, ShadowBlendingDiffuseG, ShadowBlendingDiffuseB, ShadowBlendingDiffuseA: Byte;
  AFogStart: Word;
  AFogEnd: Word;
  AFogMode: TFogMode;
  AHFogStart: Word;
  AHFogMode: TFogMode;
  AFogDepthFactor: Single;
  FogBackR, FogBackG, FogBackB, FogBackA: Byte;
  CloudFogBackColorR, CloudFogBackColorG, CloudFogBackColorB, CloudFogBackColorA: Byte;
  ASpaceHeightScale: Single;
  AFogExpDepthFactor: Single);
begin
  SkyDomeTop := VectorFill(SkyDomeTopR, SkyDomeTopG, SkyDomeTopB, SkyDomeTopA);
  SkyDomeHorizon := VectorFill(SkyDomeHorizonR, SkyDomeHorizonG, SkyDomeHorizonB, SkyDomeHorizonA);
  Fog := VectorFill(FogR, FogG, FogB, FogA);
  Ambient := VectorFill(AmbientR, AmbientG, AmbientB, AmbientA);
  CloudFogColor := VectorFill(CloudFogColorR, CloudFogColorG, CloudFogColorB, CloudFogColorA);
  CloudColor := VectorFill(CloudColorR, CloudColorG, CloudColorB, CloudColorA);
  LSAmbient := VectorFill(LSAmbientR, LSAmbientG, LSAmbientB, LSAmbientA);
  LSDiffuse := VectorFill(LSDiffuseR, LSDiffuseG, LSDiffuseB, LSDiffuseA);
  LSSpecular := VectorFill(LSSpecularR, LSSpecularG, LSSpecularB, LSSpecularA);
  MoonAmbient := VectorFill(MoonAmbientR, MoonAmbientG, MoonAmbientB, MoonAmbientA);
  MoonDiffuse := VectorFill(MoonDiffuseR, MoonDiffuseG, MoonDiffuseB, MoonDiffuseA);
  MoonSpecular := VectorFill(MoonSpecularR, MoonSpecularG, MoonSpecularB, MoonSpecularA);
  ShadowBlendingDiffuse := VectorFill(ShadowBlendingDiffuseR, ShadowBlendingDiffuseG, ShadowBlendingDiffuseB, ShadowBlendingDiffuseA);
  FogStart := AFogStart;
  FogEnd := AFogEnd;
  FogMode := AFogMode;
  HFogStart := AHFogStart;
  HFogMode := AHFogMode;
  FogDepthFactor := AFogDepthFactor;
  FogBack := VectorFill(FogBackR, FogBackG, FogBackB, FogBackA);
  CloudFogBackColor := VectorFill(CloudFogBackColorR, CloudFogBackColorG, CloudFogBackColorB, CloudFogBackColorA);
  SpaceHeightScale := ASpaceHeightScale;
  FogExpDepthFactor := AFogExpDepthFactor;
end;
{ @end $584A24 }

function TXColorTableItem.AsString: AnsiString;
begin
  Result := VectorAsString(SkyDomeHorizon) + VectorAsString(SkyDomeTop) +
    VectorAsString(Fog) + VectorAsString(Ambient) + VectorAsString(CloudFogColor) +
    VectorAsString(CloudColor) + VectorAsString(LSAmbient) + VectorAsString(LSDiffuse) +
    VectorAsString(LSSpecular) + VectorAsString(MoonAmbient) + VectorAsString(MoonDiffuse) +
    VectorAsString(MoonSpecular) + VectorAsString(ShadowBlendingDiffuse) +
    IntToStr(FogStart) + ', ' + IntToStr(FogEnd) + ', ' + IntToStr(Ord(FogMode)) + ', ' +
    IntToStr(HFogStart) + ', ' + IntToStr(Ord(HFogMode)) + ', ' +
    FloatToStrDot(FogDepthFactor) + ', ' + VectorAsString(FogBack) +
    VectorAsString(CloudFogBackColor) + FloatToStrDot(SpaceHeightScale) + ', ' +
    FloatToStrDot(FogExpDepthFactor);
end;

{ @routine $584C14 TXColorTableItem_LoadFromStruct }
procedure TXColorTableItem.LoadFromStruct(Node: TOSWParserStruct);
var
  Parts: TStringList;
begin
  if Assigned(Node) then
  begin
    Parts := TStringList.Create;
    Parts.CommaText := Node.ReadAsString('SkyDomeHorizon', '');
    if Parts.Count >= 4 then
      SkyDomeHorizon := VectorFill(StrToInt(Parts[0]), StrToInt(Parts[1]), StrToInt(Parts[2]), StrToInt(Parts[3]));
    Parts.CommaText := Node.ReadAsString('SkyDomeTop', '');
    if Parts.Count >= 4 then
      SkyDomeTop := VectorFill(StrToInt(Parts[0]), StrToInt(Parts[1]), StrToInt(Parts[2]), StrToInt(Parts[3]));
    Parts.CommaText := Node.ReadAsString('Fog', '');
    if Parts.Count >= 4 then
      Fog := VectorFill(StrToInt(Parts[0]), StrToInt(Parts[1]), StrToInt(Parts[2]), StrToInt(Parts[3]));
    Parts.CommaText := Node.ReadAsString('Ambient', '');
    if Parts.Count >= 4 then
      Ambient := VectorFill(StrToInt(Parts[0]), StrToInt(Parts[1]), StrToInt(Parts[2]), StrToInt(Parts[3]));
    Parts.CommaText := Node.ReadAsString('CloudFogColor', '');
    if Parts.Count >= 4 then
      CloudFogColor := VectorFill(StrToInt(Parts[0]), StrToInt(Parts[1]), StrToInt(Parts[2]), StrToInt(Parts[3]));
    Parts.CommaText := Node.ReadAsString('CloudColor', '');
    if Parts.Count >= 4 then
      CloudColor := VectorFill(StrToInt(Parts[0]), StrToInt(Parts[1]), StrToInt(Parts[2]), StrToInt(Parts[3]));
    Parts.CommaText := Node.ReadAsString('LSAmbient', '');
    if Parts.Count >= 4 then
      LSAmbient := VectorFill(StrToInt(Parts[0]), StrToInt(Parts[1]), StrToInt(Parts[2]), StrToInt(Parts[3]));
    Parts.CommaText := Node.ReadAsString('LSDiffuse', '');
    if Parts.Count >= 4 then
      LSDiffuse := VectorFill(StrToInt(Parts[0]), StrToInt(Parts[1]), StrToInt(Parts[2]), StrToInt(Parts[3]));
    Parts.CommaText := Node.ReadAsString('LSSpecular', '');
    if Parts.Count >= 4 then
      LSSpecular := VectorFill(StrToInt(Parts[0]), StrToInt(Parts[1]), StrToInt(Parts[2]), StrToInt(Parts[3]));
    Parts.CommaText := Node.ReadAsString('MoonAmbient', '');
    if Parts.Count >= 4 then
      MoonAmbient := VectorFill(StrToInt(Parts[0]), StrToInt(Parts[1]), StrToInt(Parts[2]), StrToInt(Parts[3]));
    Parts.CommaText := Node.ReadAsString('MoonDiffuse', '');
    if Parts.Count >= 4 then
      MoonDiffuse := VectorFill(StrToInt(Parts[0]), StrToInt(Parts[1]), StrToInt(Parts[2]), StrToInt(Parts[3]));
    Parts.CommaText := Node.ReadAsString('MoonSpecular', '');
    if Parts.Count >= 4 then
      MoonSpecular := VectorFill(StrToInt(Parts[0]), StrToInt(Parts[1]), StrToInt(Parts[2]), StrToInt(Parts[3]));
    Parts.CommaText := Node.ReadAsString('ShadowBlendingDiffuse', '');
    if Parts.Count >= 4 then
      ShadowBlendingDiffuse := VectorFill(StrToInt(Parts[0]), StrToInt(Parts[1]), StrToInt(Parts[2]), StrToInt(Parts[3]));
    FogStart := Node.ReadAsWord('FogStart', 0);
    FogEnd := Node.ReadAsWord('FogEnd', 0);
    FogMode := TFogMode(Node.ReadAsInteger('FogMode', 0));
    HFogStart := Node.ReadAsWord('HFogStart', 0);
    HFogMode := TFogMode(Node.ReadAsInteger('HFogMode', 0));
    Name := Node.ReadAsString('Name', '');
    FogDepthFactor := Node.ReadAsSingle('FogDepthFactor', 0.8);
    Parts.CommaText := Node.ReadAsString('FogBack', '');
    if Parts.Count >= 4 then
      FogBack := VectorFill(StrToInt(Parts[0]), StrToInt(Parts[1]), StrToInt(Parts[2]), StrToInt(Parts[3]));
    Parts.CommaText := Node.ReadAsString('CloudFogBackColor', '');
    if Parts.Count >= 4 then
      CloudFogBackColor := VectorFill(StrToInt(Parts[0]), StrToInt(Parts[1]), StrToInt(Parts[2]), StrToInt(Parts[3]));
    SpaceHeightScale := Node.ReadAsSingle('SpaceHeightScale', 1);
    FogExpDepthFactor := Node.ReadAsSingle('FogExpDepthFactor', 1);
    Parts.Free;
  end;
end;
{ @end $584C14 }

procedure TXColorTableItem.SaveToStruct(Node: TOSWParserStruct);
begin
  if Assigned(Node) then
  begin
    Node.WriteAsString('Name', Name);
    Node.WriteAsString('SkyDomeHorizon', VectorAsString2(SkyDomeHorizon));
    Node.WriteAsString('SkyDomeTop', VectorAsString2(SkyDomeTop));
    Node.WriteAsString('Fog', VectorAsString2(Fog));
    Node.WriteAsString('Ambient', VectorAsString2(Ambient));
    Node.WriteAsString('CloudFogColor', VectorAsString2(CloudFogColor));
    Node.WriteAsString('CloudColor', VectorAsString2(CloudColor));
    Node.WriteAsString('LSAmbient', VectorAsString2(LSAmbient));
    Node.WriteAsString('LSDiffuse', VectorAsString2(LSDiffuse));
    Node.WriteAsString('LSSpecular', VectorAsString2(LSSpecular));
    Node.WriteAsString('MoonAmbient', VectorAsString2(MoonAmbient));
    Node.WriteAsString('MoonDiffuse', VectorAsString2(MoonDiffuse));
    Node.WriteAsString('MoonSpecular', VectorAsString2(MoonSpecular));
    Node.WriteAsString('ShadowBlendingDiffuse', VectorAsString2(ShadowBlendingDiffuse));
    Node.WriteAsWord('FogStart', FogStart);
    Node.WriteAsWord('FogEnd', FogEnd);
    Node.WriteAsInteger('FogMode', Ord(FogMode));
    Node.WriteAsWord('HFogStart', HFogStart);
    Node.WriteAsInteger('HFogMode', Ord(HFogMode));
    Node.WriteAsSingle('FogDepthFactor', FogDepthFactor);
    Node.WriteAsString('FogBack', VectorAsString2(FogBack));
    Node.WriteAsString('CloudFogBackColor', VectorAsString2(CloudFogBackColor));
    Node.WriteAsSingle('SpaceHeightScale', SpaceHeightScale);
    Node.WriteAsSingle('FogExpDepthFactor', FogExpDepthFactor);
  end;
end;

{ @routine $5858FC TXStaticColorTables_Create }
constructor TXStaticColorTables.Create;
begin
  Items := TPersistentObjectList.Create;
  FileName := '';
end;
{ @end $5858FC }

{ @routine $585940 TXStaticColorTables_Destroy }
destructor TXStaticColorTables.Destroy;
begin
  Clear;
  Items.Free;
  inherited Destroy;
end;
{ @end $585940 }

procedure TXStaticColorTables.Assign(Source: TXStaticColorTables);
var
  I: Integer;
begin
  if Assigned(Source) then
  begin
    Clear;
    for I := 0 to Source.Count - 1 do
      Add.Assign(Source.Get(I));
    FileName := Source.FileName;
  end;
end;

{ @routine $585974 TXStaticColorTables_PrepareData }
procedure TXStaticColorTables.PrepareData;
var
  I: Integer;
begin
  for I := 0 to Count - 1 do Get(I).PrepareData;
end;
{ @end $585974 }

{ @routine $5859A0 TXStaticColorTables_LoadFromStruct }
procedure TXStaticColorTables.LoadFromStruct(Node: TOSWParserStruct);
var
  I: Integer;
begin
  Clear;
  if Assigned(Node) then
    for I := 0 to Node.GetCount - 1 do Add.LoadFromStruct(Node.GetChildByIndex(I));
end;
{ @end $5859A0 }

procedure TXStaticColorTables.SaveToStruct(Node: TOSWParserStruct);
var
  I: Integer;
begin
  if Assigned(Node) then
    for I := 0 to Count - 1 do
      Get(I).SaveToStruct(Node.AddChild('*'));
end;

procedure TXStaticColorTables.LoadFromFile(const Path: AnsiString);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(Path, fmOpenRead, False);
  try
    FileName := Path;
    LoadFromStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXStaticColorTables.LoadFromStream(Stream: TStream);
var
  Parser: TOSWParserEx;
begin
  Parser := TOSWParserEx.Create;
  Parser.LoadFromStream(Stream);
  if Parser.GetCount > 0 then
    LoadFromStruct(Parser.GetSection(0).GetChild('StaticColorTables'));
  Parser.Free;
end;

procedure TXStaticColorTables.SaveToFile(const Path: AnsiString);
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

procedure TXStaticColorTables.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Root: TOSWParserStruct;
begin
  Parser := TOSWParserEx.Create;
  Root := Parser.AddSection(nil, '', '', '');
  SaveToStruct(Root.AddChild('StaticColorTables'));
  Parser.SaveToStream(Stream);
  Parser.Free;
end;

{ @routine $5859E4 TXStaticColorTables_Clear }
procedure TXStaticColorTables.Clear;
begin
  Items.Clean;
end;
{ @end $5859E4 }

{ @routine $5859F0 TXStaticColorTables_Get }
function TXStaticColorTables.Get(Index: Integer): TXColorTableItem;
begin
  Result := TXColorTableItem(Items.List^[Index]);
end;
{ @end $5859F0 }

{ @routine $5859FC TXStaticColorTables_Add }
function TXStaticColorTables.Add: TXColorTableItem;
begin
  Result := TXColorTableItem.Create;
  Result.PrepareData;
  Items.Add(Result);
end;
{ @end $5859FC }

{ @routine $585A24 TXStaticColorTables_Count }
function TXStaticColorTables.Count: Integer;
begin
  Result := Items.Count;
end;
{ @end $585A24 }

procedure TXStaticColorTables.Delete(Index: Integer);
begin
  Items.DeleteAndFree(Index);
end;

{ @routine $585A2C TXStaticColorTables_GetIndexByName }
function TXStaticColorTables.GetIndexByName(const Name: AnsiString): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to Count - 1 do
    if SameText(Name, Get(I).Name) then
    begin
      Result := I;
      Break;
    end;
end;
{ @end $585A2C }

{ @routine $585A78 TXColorTable_Create }
constructor TXColorTable.Create;
var
  I: Integer;
begin
  for I := 0 to 23 do Hours[I] := TXColorTableItem.Create;
end;
{ @end $585A78 }

{ @routine $585AC0 TXColorTable_Destroy }
destructor TXColorTable.Destroy;
var
  I: Integer;
begin
  for I := 0 to 23 do GetColorTableItem(I).Free;
end;
{ @end $585AC0 }

procedure TXColorTable.Assign(Source: TXColorTable);
var
  I: Integer;
begin
  if Assigned(Source) then
  begin
    for I := 0 to 23 do
      GetColorTableItem(I).Assign(Source.GetColorTableItem(I));
    FFileName := Source.FileName;
  end;
end;

{ @routine $585AF4 TXColorTable_PrepareData }
procedure TXColorTable.PrepareData;
begin
  GetColorTableItem(0).Fill(
      255, 255, 255, 255, 49, 126, 206, 255, 140, 160, 180, 3, 128, 128, 128, 255,
      255, 255, 255, 255, 255, 255, 255, 255, 0, 0, 0, 255, 255, 255, 255, 255,
      0, 0, 0, 255, 0, 0, 0, 255, 255, 255, 255, 255, 0, 0, 0, 255,
      128, 128, 128, 255, 20, 50, fmLinear,
      20, fmLinear, 1, 140, 160, 180, 3,
      255, 255, 255, 255, 1, 1);
  GetColorTableItem(1).Fill(
      255, 255, 255, 255, 49, 126, 206, 255, 140, 160, 180, 3, 128, 128, 128, 255,
      255, 255, 255, 255, 255, 255, 255, 255, 0, 0, 0, 255, 255, 255, 255, 255,
      0, 0, 0, 255, 0, 0, 0, 255, 255, 255, 255, 255, 0, 0, 0, 255,
      128, 128, 128, 255, 20, 50, fmLinear,
      20, fmLinear, 1, 140, 160, 180, 3,
      255, 255, 255, 255, 1, 1);
  GetColorTableItem(2).Fill(
      255, 255, 255, 255, 49, 126, 206, 255, 140, 160, 180, 3, 128, 128, 128, 255,
      255, 255, 255, 255, 255, 255, 255, 255, 0, 0, 0, 255, 255, 255, 255, 255,
      0, 0, 0, 255, 0, 0, 0, 255, 255, 255, 255, 255, 0, 0, 0, 255,
      128, 128, 128, 255, 20, 50, fmLinear,
      20, fmLinear, 1, 140, 160, 180, 3,
      255, 255, 255, 255, 1, 1);
  GetColorTableItem(3).Fill(
      255, 255, 255, 255, 49, 126, 206, 255, 140, 160, 180, 3, 128, 128, 128, 255,
      255, 255, 255, 255, 255, 255, 255, 255, 0, 0, 0, 255, 255, 255, 255, 255,
      0, 0, 0, 255, 0, 0, 0, 255, 255, 255, 255, 255, 0, 0, 0, 255,
      128, 128, 128, 255, 20, 50, fmLinear,
      20, fmLinear, 1, 140, 160, 180, 3,
      255, 255, 255, 255, 1, 1);
  GetColorTableItem(4).Fill(
      255, 255, 255, 255, 49, 126, 206, 255, 140, 160, 180, 3, 128, 128, 128, 255,
      255, 255, 255, 255, 255, 255, 255, 255, 0, 0, 0, 255, 255, 255, 255, 255,
      0, 0, 0, 255, 0, 0, 0, 255, 255, 255, 255, 255, 0, 0, 0, 255,
      128, 128, 128, 255, 20, 50, fmLinear,
      20, fmLinear, 1, 140, 160, 180, 3,
      255, 255, 255, 255, 1, 1);
  GetColorTableItem(5).Fill(
      255, 255, 255, 255, 49, 126, 206, 255, 140, 160, 180, 3, 128, 128, 128, 255,
      255, 255, 255, 255, 255, 255, 255, 255, 0, 0, 0, 255, 255, 255, 255, 255,
      0, 0, 0, 255, 0, 0, 0, 255, 255, 255, 255, 255, 0, 0, 0, 255,
      128, 128, 128, 255, 20, 50, fmLinear,
      20, fmLinear, 1, 140, 160, 180, 3,
      255, 255, 255, 255, 1, 1);
  GetColorTableItem(6).Fill(
      255, 255, 255, 255, 49, 126, 206, 255, 140, 160, 180, 3, 128, 128, 128, 255,
      255, 255, 255, 255, 255, 255, 255, 255, 0, 0, 0, 255, 255, 255, 255, 255,
      0, 0, 0, 255, 0, 0, 0, 255, 255, 255, 255, 255, 0, 0, 0, 255,
      128, 128, 128, 255, 20, 50, fmLinear,
      20, fmLinear, 1, 140, 160, 180, 3,
      255, 255, 255, 255, 1, 1);
  GetColorTableItem(7).Fill(
      255, 255, 255, 255, 49, 126, 206, 255, 140, 160, 180, 3, 128, 128, 128, 255,
      255, 255, 255, 255, 255, 255, 255, 255, 0, 0, 0, 255, 255, 255, 255, 255,
      0, 0, 0, 255, 0, 0, 0, 255, 255, 255, 255, 255, 0, 0, 0, 255,
      128, 128, 128, 255, 20, 50, fmLinear,
      20, fmLinear, 1, 140, 160, 180, 3,
      255, 255, 255, 255, 1, 1);
  GetColorTableItem(8).Fill(
      255, 255, 255, 255, 49, 126, 206, 255, 140, 160, 180, 3, 128, 128, 128, 255,
      255, 255, 255, 255, 255, 255, 255, 255, 0, 0, 0, 255, 255, 255, 255, 255,
      0, 0, 0, 255, 0, 0, 0, 255, 255, 255, 255, 255, 0, 0, 0, 255,
      128, 128, 128, 255, 20, 50, fmLinear,
      20, fmLinear, 1, 140, 160, 180, 3,
      255, 255, 255, 255, 1, 1);
  GetColorTableItem(9).Fill(
      255, 255, 255, 255, 49, 126, 206, 255, 140, 160, 180, 3, 128, 128, 128, 255,
      255, 255, 255, 255, 255, 255, 255, 255, 0, 0, 0, 255, 255, 255, 255, 255,
      0, 0, 0, 255, 0, 0, 0, 255, 255, 255, 255, 255, 0, 0, 0, 255,
      128, 128, 128, 255, 20, 50, fmLinear,
      20, fmLinear, 1, 140, 160, 180, 3,
      255, 255, 255, 255, 1, 1);
  GetColorTableItem(10).Fill(
      255, 255, 255, 255, 49, 126, 206, 255, 140, 160, 180, 3, 128, 128, 128, 255,
      255, 255, 255, 255, 255, 255, 255, 255, 0, 0, 0, 255, 255, 255, 255, 255,
      0, 0, 0, 255, 0, 0, 0, 255, 255, 255, 255, 255, 0, 0, 0, 255,
      128, 128, 128, 255, 20, 50, fmLinear,
      20, fmLinear, 1, 140, 160, 180, 3,
      255, 255, 255, 255, 1, 1);
  GetColorTableItem(11).Fill(
      255, 255, 255, 255, 49, 126, 206, 255, 140, 160, 180, 3, 128, 128, 128, 255,
      255, 255, 255, 255, 255, 255, 255, 255, 0, 0, 0, 255, 255, 255, 255, 255,
      0, 0, 0, 255, 0, 0, 0, 255, 255, 255, 255, 255, 0, 0, 0, 255,
      128, 128, 128, 255, 20, 50, fmLinear,
      20, fmLinear, 1, 140, 160, 180, 3,
      255, 255, 255, 255, 1, 1);
  GetColorTableItem(12).Fill(
      255, 255, 255, 255, 49, 126, 206, 255, 140, 160, 180, 3, 128, 128, 128, 255,
      255, 255, 255, 255, 255, 255, 255, 255, 0, 0, 0, 255, 255, 255, 255, 255,
      0, 0, 0, 255, 0, 0, 0, 255, 255, 255, 255, 255, 0, 0, 0, 255,
      128, 128, 128, 255, 20, 50, fmLinear,
      20, fmLinear, 1, 140, 160, 180, 3,
      255, 255, 255, 255, 1, 1);
  GetColorTableItem(13).Fill(
      255, 255, 255, 255, 49, 126, 206, 255, 140, 160, 180, 3, 128, 128, 128, 255,
      255, 255, 255, 255, 255, 255, 255, 255, 0, 0, 0, 255, 255, 255, 255, 255,
      0, 0, 0, 255, 0, 0, 0, 255, 255, 255, 255, 255, 0, 0, 0, 255,
      128, 128, 128, 255, 20, 50, fmLinear,
      20, fmLinear, 1, 140, 160, 180, 3,
      255, 255, 255, 255, 1, 1);
  GetColorTableItem(14).Fill(
      255, 255, 255, 255, 49, 126, 206, 255, 140, 160, 180, 3, 128, 128, 128, 255,
      255, 255, 255, 255, 255, 255, 255, 255, 0, 0, 0, 255, 255, 255, 255, 255,
      0, 0, 0, 255, 0, 0, 0, 255, 255, 255, 255, 255, 0, 0, 0, 255,
      128, 128, 128, 255, 20, 50, fmLinear,
      20, fmLinear, 1, 140, 160, 180, 3,
      255, 255, 255, 255, 1, 1);
  GetColorTableItem(15).Fill(
      255, 255, 255, 255, 49, 126, 206, 255, 140, 160, 180, 3, 128, 128, 128, 255,
      255, 255, 255, 255, 255, 255, 255, 255, 0, 0, 0, 255, 255, 255, 255, 255,
      0, 0, 0, 255, 0, 0, 0, 255, 255, 255, 255, 255, 0, 0, 0, 255,
      128, 128, 128, 255, 20, 50, fmLinear,
      20, fmLinear, 1, 140, 160, 180, 3,
      255, 255, 255, 255, 1, 1);
  GetColorTableItem(16).Fill(
      255, 255, 255, 255, 49, 126, 206, 255, 140, 160, 180, 3, 128, 128, 128, 255,
      255, 255, 255, 255, 255, 255, 255, 255, 0, 0, 0, 255, 255, 255, 255, 255,
      0, 0, 0, 255, 0, 0, 0, 255, 255, 255, 255, 255, 0, 0, 0, 255,
      128, 128, 128, 255, 20, 50, fmLinear,
      20, fmLinear, 1, 140, 160, 180, 3,
      255, 255, 255, 255, 1, 1);
  GetColorTableItem(17).Fill(
      255, 255, 255, 255, 49, 126, 206, 255, 140, 160, 180, 3, 128, 128, 128, 255,
      255, 255, 255, 255, 255, 255, 255, 255, 0, 0, 0, 255, 255, 255, 255, 255,
      0, 0, 0, 255, 0, 0, 0, 255, 255, 255, 255, 255, 0, 0, 0, 255,
      128, 128, 128, 255, 20, 50, fmLinear,
      20, fmLinear, 1, 140, 160, 180, 3,
      255, 255, 255, 255, 1, 1);
  GetColorTableItem(18).Fill(
      255, 255, 255, 255, 49, 126, 206, 255, 140, 160, 180, 3, 128, 128, 128, 255,
      255, 255, 255, 255, 255, 255, 255, 255, 0, 0, 0, 255, 255, 255, 255, 255,
      0, 0, 0, 255, 0, 0, 0, 255, 255, 255, 255, 255, 0, 0, 0, 255,
      128, 128, 128, 255, 20, 50, fmLinear,
      20, fmLinear, 1, 140, 160, 180, 3,
      255, 255, 255, 255, 1, 1);
  GetColorTableItem(19).Fill(
      255, 255, 255, 255, 49, 126, 206, 255, 140, 160, 180, 3, 128, 128, 128, 255,
      255, 255, 255, 255, 255, 255, 255, 255, 0, 0, 0, 255, 255, 255, 255, 255,
      0, 0, 0, 255, 0, 0, 0, 255, 255, 255, 255, 255, 0, 0, 0, 255,
      128, 128, 128, 255, 20, 50, fmLinear,
      20, fmLinear, 1, 140, 160, 180, 3,
      255, 255, 255, 255, 1, 1);
  GetColorTableItem(20).Fill(
      255, 255, 255, 255, 49, 126, 206, 255, 140, 160, 180, 3, 128, 128, 128, 255,
      255, 255, 255, 255, 255, 255, 255, 255, 0, 0, 0, 255, 255, 255, 255, 255,
      0, 0, 0, 255, 0, 0, 0, 255, 255, 255, 255, 255, 0, 0, 0, 255,
      128, 128, 128, 255, 20, 50, fmLinear,
      20, fmLinear, 1, 140, 160, 180, 3,
      255, 255, 255, 255, 1, 1);
  GetColorTableItem(21).Fill(
      255, 255, 255, 255, 49, 126, 206, 255, 140, 160, 180, 3, 128, 128, 128, 255,
      255, 255, 255, 255, 255, 255, 255, 255, 0, 0, 0, 255, 255, 255, 255, 255,
      0, 0, 0, 255, 0, 0, 0, 255, 255, 255, 255, 255, 0, 0, 0, 255,
      128, 128, 128, 255, 20, 50, fmLinear,
      20, fmLinear, 1, 140, 160, 180, 3,
      255, 255, 255, 255, 1, 1);
  GetColorTableItem(22).Fill(
      255, 255, 255, 255, 49, 126, 206, 255, 140, 160, 180, 3, 128, 128, 128, 255,
      255, 255, 255, 255, 255, 255, 255, 255, 0, 0, 0, 255, 255, 255, 255, 255,
      0, 0, 0, 255, 0, 0, 0, 255, 255, 255, 255, 255, 0, 0, 0, 255,
      128, 128, 128, 255, 20, 50, fmLinear,
      20, fmLinear, 1, 140, 160, 180, 3,
      255, 255, 255, 255, 1, 1);
  GetColorTableItem(23).Fill(
      255, 255, 255, 255, 49, 126, 206, 255, 140, 160, 180, 3, 128, 128, 128, 255,
      255, 255, 255, 255, 255, 255, 255, 255, 0, 0, 0, 255, 255, 255, 255, 255,
      0, 0, 0, 255, 0, 0, 0, 255, 255, 255, 255, 255, 0, 0, 0, 255,
      128, 128, 128, 255, 20, 50, fmLinear,
      20, fmLinear, 1, 140, 160, 180, 3,
      255, 255, 255, 255, 1, 1);
  FFileName := '';
end;
{ @end $585AF4 }

{ @routine $587600 TXColorTable_GetColorTableItem }
function TXColorTable.GetColorTableItem(Index: Integer): TXColorTableItem;
begin
  Result := Hours[Index mod 24];
end;
{ @end $587600 }

{ @routine $587618 TXColorTable_LoadFromFile }
procedure TXColorTable.LoadFromFile(const Path: AnsiString);
var
  Stream: TStream;
  Lines, Parts: TStringList;
  I: Integer;
begin
  if FileStreamExists(Path) then
  begin
    FFileName := Path;
    Lines := TStringList.Create;
    Parts := TStringList.Create;
    Stream := CreateFileStream(Path, 0, False);
    if Assigned(Stream) then Lines.LoadFromStream(Stream);
    for I := 0 to Lines.Count - 1 do
      if I < 24 then
      begin
        Parts.Clear;
        Parts.CommaText := Lines[I];
        if Parts.Count >= 4 then
          GetColorTableItem(I).SkyDomeHorizon := VectorFill(StrToInt(Parts[0]), StrToInt(Parts[1]), StrToInt(Parts[2]), StrToInt(Parts[3]));
        if Parts.Count >= 8 then
          GetColorTableItem(I).SkyDomeTop := VectorFill(StrToInt(Parts[4]), StrToInt(Parts[5]), StrToInt(Parts[6]), StrToInt(Parts[7]));
        if Parts.Count >= 12 then
          GetColorTableItem(I).Fog := VectorFill(StrToInt(Parts[8]), StrToInt(Parts[9]), StrToInt(Parts[10]), StrToInt(Parts[11]));
        if Parts.Count >= 16 then
          GetColorTableItem(I).Ambient := VectorFill(StrToInt(Parts[12]), StrToInt(Parts[13]), StrToInt(Parts[14]), StrToInt(Parts[15]));
        if Parts.Count >= 20 then
          GetColorTableItem(I).CloudFogColor := VectorFill(StrToInt(Parts[16]), StrToInt(Parts[17]), StrToInt(Parts[18]), StrToInt(Parts[19]));
        if Parts.Count >= 24 then
          GetColorTableItem(I).CloudColor := VectorFill(StrToInt(Parts[20]), StrToInt(Parts[21]), StrToInt(Parts[22]), StrToInt(Parts[23]));
        if Parts.Count >= 28 then
          GetColorTableItem(I).LSAmbient := VectorFill(StrToInt(Parts[24]), StrToInt(Parts[25]), StrToInt(Parts[26]), StrToInt(Parts[27]));
        if Parts.Count >= 32 then
          GetColorTableItem(I).LSDiffuse := VectorFill(StrToInt(Parts[28]), StrToInt(Parts[29]), StrToInt(Parts[30]), StrToInt(Parts[31]));
        if Parts.Count >= 36 then
          GetColorTableItem(I).LSSpecular := VectorFill(StrToInt(Parts[32]), StrToInt(Parts[33]), StrToInt(Parts[34]), StrToInt(Parts[35]));
        if Parts.Count >= 40 then
          GetColorTableItem(I).MoonAmbient := VectorFill(StrToInt(Parts[36]), StrToInt(Parts[37]), StrToInt(Parts[38]), StrToInt(Parts[27]));
        if Parts.Count >= 44 then
          GetColorTableItem(I).MoonDiffuse := VectorFill(StrToInt(Parts[40]), StrToInt(Parts[41]), StrToInt(Parts[42]), StrToInt(Parts[43]));
        if Parts.Count >= 48 then
          GetColorTableItem(I).MoonSpecular := VectorFill(StrToInt(Parts[44]), StrToInt(Parts[45]), StrToInt(Parts[46]), StrToInt(Parts[47]));
        if Parts.Count >= 52 then
          GetColorTableItem(I).ShadowBlendingDiffuse := VectorFill(StrToInt(Parts[48]), StrToInt(Parts[49]), StrToInt(Parts[50]), StrToInt(Parts[51]));
        if Parts.Count >= 53 then
          GetColorTableItem(I).FogStart := StrToInt(Parts[52]);
        if Parts.Count >= 54 then
          GetColorTableItem(I).FogEnd := StrToInt(Parts[53]);
        if Parts.Count >= 55 then
          GetColorTableItem(I).FogMode := TFogMode(StrToInt(Parts[54]));
        if Parts.Count >= 56 then
          GetColorTableItem(I).HFogStart := StrToInt(Parts[55]);
        if Parts.Count >= 57 then
          GetColorTableItem(I).HFogMode := TFogMode(StrToInt(Parts[56]));
        if Parts.Count >= 58 then
          GetColorTableItem(I).FogDepthFactor := OSWUtils.StrToFloatDef(Parts[57], 0.8)
        else GetColorTableItem(I).FogDepthFactor := 0.8;
        if Parts.Count >= 62 then
          GetColorTableItem(I).FogBack := VectorFill(StrToInt(Parts[58]), StrToInt(Parts[59]), StrToInt(Parts[60]), StrToInt(Parts[61]))
        else GetColorTableItem(I).FogBack := GetColorTableItem(I).Fog;
        if Parts.Count >= 66 then
          GetColorTableItem(I).CloudFogBackColor := VectorFill(StrToInt(Parts[62]), StrToInt(Parts[63]), StrToInt(Parts[64]), StrToInt(Parts[65]))
        else GetColorTableItem(I).CloudFogBackColor := GetColorTableItem(I).CloudFogColor;
        if Parts.Count >= 67 then
          GetColorTableItem(I).SpaceHeightScale := OSWUtils.StrToFloatDef(Parts[66], 1)
        else GetColorTableItem(I).SpaceHeightScale := 1;
        if Parts.Count >= 68 then
          GetColorTableItem(I).FogExpDepthFactor := OSWUtils.StrToFloatDef(Parts[67], 1)
        else GetColorTableItem(I).FogExpDepthFactor := 1;
      end;
    Lines.Free;
    Parts.Free;
    Stream.Free;
  end;
end;
{ @end $587618 }

procedure TXColorTable.SaveToFile(const Path: AnsiString);
var
  I: Integer;
  Lines: TStringList;
begin
  if Path <> '' then
  begin
    Lines := TStringList.Create;
    Lines.Clear;
    for I := 0 to 23 do
      Lines.Add(GetColorTableItem(I).AsString);
    Lines.SaveToFile(Path);
    Lines.Free;
  end;
end;

{ @routine $5881F8 TXColorTableInterface_Create }
constructor TXColorTableInterface.Create;
var
  I: Integer;
begin
  for I := 0 to 11 do Months[I] := TXColorTable.Create;
  FStaticTables := TXStaticColorTables.Create;
  StaticIndex := -1;
  LightPatterns := nil;
end;
{ @end $5881F8 }

{ @routine $58825C TXColorTableInterface_Destroy }
destructor TXColorTableInterface.Destroy;
var
  I: Integer;
begin
  for I := 0 to 11 do Months[I].Free;
  StaticTables.Free;
  inherited Destroy;
end;
{ @end $58825C }

procedure TXColorTableInterface.Assign(Source: TXColorTableInterface);
var
  I: Integer;
begin
  if Assigned(Source) then
    for I := 0 to 11 do
      GetColorTable(I).Assign(Source.GetColorTable(I));
  StaticTables.Assign(Source.StaticTables);
  CurrTableInd := Source.CurrTableInd;
  LightPatterns := Source.LightPatterns;
end;

{ @routine $58829C TXColorTableInterface_PrepareData }
procedure TXColorTableInterface.PrepareData;
var
  I: Integer;
begin
  for I := 0 to 11 do Months[I].PrepareData;
  StaticTables.PrepareData;
end;
{ @end $58829C }

{ @routine $5882BC TXColorTableInterface_SetDateTimeManager }
procedure TXColorTableInterface.SetDateTimeManager(Value: TXDateTimeManager);
begin
  Clock := Value;
end;
{ @end $5882BC }

{ @routine $5882C0 TXColorTableInterface_GetColorTable }
function TXColorTableInterface.GetColorTable(Index: Integer): TXColorTable;
begin
  Result := Months[Index mod 12];
end;
{ @end $5882C0 }

{ @routine $5882D8 TXColorTableInterface_ColorLerp }
function TXColorTableInterface.ColorLerp(A, B: TColorVector4b; Fraction: Single): TVector;
begin
  Result[0] := OSWGeometry.Lerp(A[0] / 255, B[0] / 255, Fraction);
  Result[1] := OSWGeometry.Lerp(A[1] / 255, B[1] / 255, Fraction);
  Result[2] := OSWGeometry.Lerp(A[2] / 255, B[2] / 255, Fraction);
  Result[3] := OSWGeometry.Lerp(A[3] / 255, B[3] / 255, Fraction);
end;
{ @end $5882D8 }

{ @routine $5883E4 TXColorTableInterface_SetCurrTableInd }
procedure TXColorTableInterface.SetCurrTableInd(Index: Integer);
begin
  if (Index >= 0) and (Index < StaticTables.Count) then StaticIndex := Index
  else StaticIndex := -1;
end;
{ @end $5883E4 }

{ @routine $58840C TXColorTableInterface_GetCurrTable }
function TXColorTableInterface.GetCurrTable: TXColorTableItem;
begin
  if (StaticIndex >= 0) and (StaticIndex < StaticTables.Count) then Result := StaticTables.Get(StaticIndex)
  else Result := nil;
end;
{ @end $58840C }

{ @routine $588438 TXColorTableInterface_GetCurrTableName }
function TXColorTableInterface.GetCurrTableName: AnsiString;
begin
  if (StaticIndex >= 0) and (StaticIndex < StaticTables.Count) then Result := StaticTables.Get(StaticIndex).Name
  else Result := '';
end;
{ @end $588438 }

{ @routine $588474 TXColorTableInterface_SetCurrTableName }
procedure TXColorTableInterface.SetCurrTableName(const Name: AnsiString);
begin
  SetCurrTableInd(StaticTables.GetIndexByName(Name));
end;
{ @end $588474 }

{ @routine $588490 TXColorTableInterface_GetSkyDomeTop }
function TXColorTableInterface.GetSkyDomeTop: TVector;
var
  Pattern: TXLightPattern;
begin
  if (GetCurrTable <> nil) then
    Result := CV4bToCV(GetCurrTable.SkyDomeTop)
  else if Assigned(Clock) then
    Result := ColorLerp(GetColorTable(Clock.GetMonth - 1).GetColorTableItem(Clock.GetHour).SkyDomeTop,
        GetColorTable(Clock.GetMonth - 1).GetColorTableItem(Clock.GetHour + 1).SkyDomeTop, Clock.GetMinute / 60)
  else Result := VectorMake(29 / 255, 126 / 255, 206 / 255, 1);
  Pattern := GetBlendToPattern;
  if Assigned(Pattern) then
  begin
    if (Pattern.ColorTableIndex >= 0) and (Pattern.ColorTableIndex < StaticTables.Count) then
      Result := VectorLerp(Result, CV4bToCV(StaticTables.Get(Pattern.ColorTableIndex).SkyDomeTop), LightPatterns.BlendFactor)
    else
      Result := VectorLerp(Result, ColorLerp(GetColorTable(Pattern.Month - 1).GetColorTableItem(Pattern.Hour).SkyDomeTop,
        GetColorTable(Pattern.Month - 1).GetColorTableItem(Pattern.Hour + 1).SkyDomeTop, Pattern.Minute / 60), LightPatterns.BlendFactor);
  end;
end;
{ @end $588490 }

{ @routine $588638 TXColorTableInterface_GetSkyDomeHorizon }
function TXColorTableInterface.GetSkyDomeHorizon: TVector;
var
  Pattern: TXLightPattern;
begin
  if (GetCurrTable <> nil) then
    Result := CV4bToCV(GetCurrTable.SkyDomeHorizon)
  else if Assigned(Clock) then
    Result := ColorLerp(GetColorTable(Clock.GetMonth - 1).GetColorTableItem(Clock.GetHour).SkyDomeHorizon,
        GetColorTable(Clock.GetMonth - 1).GetColorTableItem(Clock.GetHour + 1).SkyDomeHorizon, Clock.GetMinute / 60)
  else Result := VectorMake(1, 1, 1, 1);
  Pattern := GetBlendToPattern;
  if Assigned(Pattern) then
  begin
    if (Pattern.ColorTableIndex >= 0) and (Pattern.ColorTableIndex < StaticTables.Count) then
      Result := VectorLerp(Result, CV4bToCV(StaticTables.Get(Pattern.ColorTableIndex).SkyDomeHorizon), LightPatterns.BlendFactor)
    else
      Result := VectorLerp(Result, ColorLerp(GetColorTable(Pattern.Month - 1).GetColorTableItem(Pattern.Hour).SkyDomeHorizon,
        GetColorTable(Pattern.Month - 1).GetColorTableItem(Pattern.Hour + 1).SkyDomeHorizon, Pattern.Minute / 60), LightPatterns.BlendFactor);
  end;
end;
{ @end $588638 }

{ @routine $5887E0 TXColorTableInterface_GetFog }
function TXColorTableInterface.GetFog: TVector;
var
  Pattern: TXLightPattern;
begin
  if (GetCurrTable <> nil) then
    Result := CV4bToCV(GetCurrTable.Fog)
  else if Assigned(Clock) then
    Result := ColorLerp(GetColorTable(Clock.GetMonth - 1).GetColorTableItem(Clock.GetHour).Fog,
        GetColorTable(Clock.GetMonth - 1).GetColorTableItem(Clock.GetHour + 1).Fog, Clock.GetMinute / 60)
  else Result := VectorMake(140 / 255, 160 / 255, 180 / 255, 3 / 255);
  Pattern := GetBlendToPattern;
  if Assigned(Pattern) then
  begin
    if (Pattern.ColorTableIndex >= 0) and (Pattern.ColorTableIndex < StaticTables.Count) then
      Result := VectorLerp(Result, CV4bToCV(StaticTables.Get(Pattern.ColorTableIndex).Fog), LightPatterns.BlendFactor)
    else
      Result := VectorLerp(Result, ColorLerp(GetColorTable(Pattern.Month - 1).GetColorTableItem(Pattern.Hour).Fog,
        GetColorTable(Pattern.Month - 1).GetColorTableItem(Pattern.Hour + 1).Fog, Pattern.Minute / 60), LightPatterns.BlendFactor);
  end;
end;
{ @end $5887E0 }

{ @routine $588988 TXColorTableInterface_GetAmbient }
function TXColorTableInterface.GetAmbient: TVector;
var
  Pattern: TXLightPattern;
begin
  if (GetCurrTable <> nil) then
    Result := CV4bToCV(GetCurrTable.Ambient)
  else if Assigned(Clock) then
    Result := ColorLerp(GetColorTable(Clock.GetMonth - 1).GetColorTableItem(Clock.GetHour).Ambient,
        GetColorTable(Clock.GetMonth - 1).GetColorTableItem(Clock.GetHour + 1).Ambient, Clock.GetMinute / 60)
  else Result := VectorMake(128 / 255, 128 / 255, 128 / 255, 1);
  Pattern := GetBlendToPattern;
  if Assigned(Pattern) then
  begin
    if (Pattern.ColorTableIndex >= 0) and (Pattern.ColorTableIndex < StaticTables.Count) then
      Result := VectorLerp(Result, CV4bToCV(StaticTables.Get(Pattern.ColorTableIndex).Ambient), LightPatterns.BlendFactor)
    else
      Result := VectorLerp(Result, ColorLerp(GetColorTable(Pattern.Month - 1).GetColorTableItem(Pattern.Hour).Ambient,
        GetColorTable(Pattern.Month - 1).GetColorTableItem(Pattern.Hour + 1).Ambient, Pattern.Minute / 60), LightPatterns.BlendFactor);
  end;
end;
{ @end $588988 }

{ @routine $588B30 TXColorTableInterface_GetCloudFogColor }
function TXColorTableInterface.GetCloudFogColor: TVector;
var
  Pattern: TXLightPattern;
begin
  if (GetCurrTable <> nil) then
    Result := CV4bToCV(GetCurrTable.CloudFogColor)
  else if Assigned(Clock) then
    Result := ColorLerp(GetColorTable(Clock.GetMonth - 1).GetColorTableItem(Clock.GetHour).CloudFogColor,
        GetColorTable(Clock.GetMonth - 1).GetColorTableItem(Clock.GetHour + 1).CloudFogColor, Clock.GetMinute / 60)
  else Result := VectorMake(1, 1, 1, 1);
  Pattern := GetBlendToPattern;
  if Assigned(Pattern) then
  begin
    if (Pattern.ColorTableIndex >= 0) and (Pattern.ColorTableIndex < StaticTables.Count) then
      Result := VectorLerp(Result, CV4bToCV(StaticTables.Get(Pattern.ColorTableIndex).CloudFogColor), LightPatterns.BlendFactor)
    else
      Result := VectorLerp(Result, ColorLerp(GetColorTable(Pattern.Month - 1).GetColorTableItem(Pattern.Hour).CloudFogColor,
        GetColorTable(Pattern.Month - 1).GetColorTableItem(Pattern.Hour + 1).CloudFogColor, Pattern.Minute / 60), LightPatterns.BlendFactor);
  end;
end;
{ @end $588B30 }

{ @routine $588CD8 TXColorTableInterface_GetCloudColor }
function TXColorTableInterface.GetCloudColor: TVector;
var
  Pattern: TXLightPattern;
begin
  if (GetCurrTable <> nil) then
    Result := CV4bToCV(GetCurrTable.CloudColor)
  else if Assigned(Clock) then
    Result := ColorLerp(GetColorTable(Clock.GetMonth - 1).GetColorTableItem(Clock.GetHour).CloudColor,
        GetColorTable(Clock.GetMonth - 1).GetColorTableItem(Clock.GetHour + 1).CloudColor, Clock.GetMinute / 60)
  else Result := VectorMake(1, 1, 1, 1);
  Pattern := GetBlendToPattern;
  if Assigned(Pattern) then
  begin
    if (Pattern.ColorTableIndex >= 0) and (Pattern.ColorTableIndex < StaticTables.Count) then
      Result := VectorLerp(Result, CV4bToCV(StaticTables.Get(Pattern.ColorTableIndex).CloudColor), LightPatterns.BlendFactor)
    else
      Result := VectorLerp(Result, ColorLerp(GetColorTable(Pattern.Month - 1).GetColorTableItem(Pattern.Hour).CloudColor,
        GetColorTable(Pattern.Month - 1).GetColorTableItem(Pattern.Hour + 1).CloudColor, Pattern.Minute / 60), LightPatterns.BlendFactor);
  end;
end;
{ @end $588CD8 }

{ @routine $588E80 TXColorTableInterface_GetLSAmbient }
function TXColorTableInterface.GetLSAmbient: TVector;
var
  Pattern: TXLightPattern;
begin
  if (GetCurrTable <> nil) then
    Result := CV4bToCV(GetCurrTable.LSAmbient)
  else if Assigned(Clock) then
    Result := ColorLerp(GetColorTable(Clock.GetMonth - 1).GetColorTableItem(Clock.GetHour).LSAmbient,
        GetColorTable(Clock.GetMonth - 1).GetColorTableItem(Clock.GetHour + 1).LSAmbient, Clock.GetMinute / 60)
  else Result := VectorMake(0, 0, 0, 1);
  Pattern := GetBlendToPattern;
  if Assigned(Pattern) then
  begin
    if (Pattern.ColorTableIndex >= 0) and (Pattern.ColorTableIndex < StaticTables.Count) then
      Result := VectorLerp(Result, CV4bToCV(StaticTables.Get(Pattern.ColorTableIndex).LSAmbient), LightPatterns.BlendFactor)
    else
      Result := VectorLerp(Result, ColorLerp(GetColorTable(Pattern.Month - 1).GetColorTableItem(Pattern.Hour).LSAmbient,
        GetColorTable(Pattern.Month - 1).GetColorTableItem(Pattern.Hour + 1).LSAmbient, Pattern.Minute / 60), LightPatterns.BlendFactor);
  end;
end;
{ @end $588E80 }

{ @routine $58901C TXColorTableInterface_GetLSDiffuse }
function TXColorTableInterface.GetLSDiffuse: TVector;
var
  Pattern: TXLightPattern;
begin
  if (GetCurrTable <> nil) then
    Result := CV4bToCV(GetCurrTable.LSDiffuse)
  else if Assigned(Clock) then
    Result := ColorLerp(GetColorTable(Clock.GetMonth - 1).GetColorTableItem(Clock.GetHour).LSDiffuse,
        GetColorTable(Clock.GetMonth - 1).GetColorTableItem(Clock.GetHour + 1).LSDiffuse, Clock.GetMinute / 60)
  else Result := VectorMake(1, 1, 1, 1);
  Pattern := GetBlendToPattern;
  if Assigned(Pattern) then
  begin
    if (Pattern.ColorTableIndex >= 0) and (Pattern.ColorTableIndex < StaticTables.Count) then
      Result := VectorLerp(Result, CV4bToCV(StaticTables.Get(Pattern.ColorTableIndex).LSDiffuse), LightPatterns.BlendFactor)
    else
      Result := VectorLerp(Result, ColorLerp(GetColorTable(Pattern.Month - 1).GetColorTableItem(Pattern.Hour).LSDiffuse,
        GetColorTable(Pattern.Month - 1).GetColorTableItem(Pattern.Hour + 1).LSDiffuse, Pattern.Minute / 60), LightPatterns.BlendFactor);
  end;
end;
{ @end $58901C }

{ @routine $5891C4 TXColorTableInterface_GetLSSpecular }
function TXColorTableInterface.GetLSSpecular: TVector;
var
  Pattern: TXLightPattern;
begin
  if (GetCurrTable <> nil) then
    Result := CV4bToCV(GetCurrTable.LSSpecular)
  else if Assigned(Clock) then
    Result := ColorLerp(GetColorTable(Clock.GetMonth - 1).GetColorTableItem(Clock.GetHour).LSSpecular,
        GetColorTable(Clock.GetMonth - 1).GetColorTableItem(Clock.GetHour + 1).LSSpecular, Clock.GetMinute / 60)
  else Result := VectorMake(0, 0, 0, 1);
  Pattern := GetBlendToPattern;
  if Assigned(Pattern) then
  begin
    if (Pattern.ColorTableIndex >= 0) and (Pattern.ColorTableIndex < StaticTables.Count) then
      Result := VectorLerp(Result, CV4bToCV(StaticTables.Get(Pattern.ColorTableIndex).LSSpecular), LightPatterns.BlendFactor)
    else
      Result := VectorLerp(Result, ColorLerp(GetColorTable(Pattern.Month - 1).GetColorTableItem(Pattern.Hour).LSSpecular,
        GetColorTable(Pattern.Month - 1).GetColorTableItem(Pattern.Hour + 1).LSSpecular, Pattern.Minute / 60), LightPatterns.BlendFactor);
  end;
end;
{ @end $5891C4 }

{ @routine $589360 TXColorTableInterface_GetMoonAmbient }
function TXColorTableInterface.GetMoonAmbient: TVector;
var
  Pattern: TXLightPattern;
begin
  if (GetCurrTable <> nil) then
    Result := CV4bToCV(GetCurrTable.MoonAmbient)
  else if Assigned(Clock) then
    Result := ColorLerp(GetColorTable(Clock.GetMonth - 1).GetColorTableItem(Clock.GetHour).MoonAmbient,
        GetColorTable(Clock.GetMonth - 1).GetColorTableItem(Clock.GetHour + 1).MoonAmbient, Clock.GetMinute / 60)
  else Result := VectorMake(0, 0, 0, 1);
  Pattern := GetBlendToPattern;
  if Assigned(Pattern) then
  begin
    if (Pattern.ColorTableIndex >= 0) and (Pattern.ColorTableIndex < StaticTables.Count) then
      Result := VectorLerp(Result, CV4bToCV(StaticTables.Get(Pattern.ColorTableIndex).MoonAmbient), LightPatterns.BlendFactor)
    else
      Result := VectorLerp(Result, ColorLerp(GetColorTable(Pattern.Month - 1).GetColorTableItem(Pattern.Hour).MoonAmbient,
        GetColorTable(Pattern.Month - 1).GetColorTableItem(Pattern.Hour + 1).MoonAmbient, Pattern.Minute / 60), LightPatterns.BlendFactor);
  end;
end;
{ @end $589360 }

{ @routine $5894FC TXColorTableInterface_GetMoonDiffuse }
function TXColorTableInterface.GetMoonDiffuse: TVector;
var
  Pattern: TXLightPattern;
begin
  if (GetCurrTable <> nil) then
    Result := CV4bToCV(GetCurrTable.MoonDiffuse)
  else if Assigned(Clock) then
    Result := ColorLerp(GetColorTable(Clock.GetMonth - 1).GetColorTableItem(Clock.GetHour).MoonDiffuse,
        GetColorTable(Clock.GetMonth - 1).GetColorTableItem(Clock.GetHour + 1).MoonDiffuse, Clock.GetMinute / 60)
  else Result := VectorMake(128 / 255, 128 / 255, 128 / 255, 1);
  Pattern := GetBlendToPattern;
  if Assigned(Pattern) then
  begin
    if (Pattern.ColorTableIndex >= 0) and (Pattern.ColorTableIndex < StaticTables.Count) then
      Result := VectorLerp(Result, CV4bToCV(StaticTables.Get(Pattern.ColorTableIndex).MoonDiffuse), LightPatterns.BlendFactor)
    else
      Result := VectorLerp(Result, ColorLerp(GetColorTable(Pattern.Month - 1).GetColorTableItem(Pattern.Hour).MoonDiffuse,
        GetColorTable(Pattern.Month - 1).GetColorTableItem(Pattern.Hour + 1).MoonDiffuse, Pattern.Minute / 60), LightPatterns.BlendFactor);
  end;
end;
{ @end $5894FC }

{ @routine $5896A4 TXColorTableInterface_GetMoonSpecular }
function TXColorTableInterface.GetMoonSpecular: TVector;
var
  Pattern: TXLightPattern;
begin
  if (GetCurrTable <> nil) then
    Result := CV4bToCV(GetCurrTable.MoonSpecular)
  else if Assigned(Clock) then
    Result := ColorLerp(GetColorTable(Clock.GetMonth - 1).GetColorTableItem(Clock.GetHour).MoonSpecular,
        GetColorTable(Clock.GetMonth - 1).GetColorTableItem(Clock.GetHour + 1).MoonSpecular, Clock.GetMinute / 60)
  else Result := VectorMake(0, 0, 0, 1);
  Pattern := GetBlendToPattern;
  if Assigned(Pattern) then
  begin
    if (Pattern.ColorTableIndex >= 0) and (Pattern.ColorTableIndex < StaticTables.Count) then
      Result := VectorLerp(Result, CV4bToCV(StaticTables.Get(Pattern.ColorTableIndex).MoonSpecular), LightPatterns.BlendFactor)
    else
      Result := VectorLerp(Result, ColorLerp(GetColorTable(Pattern.Month - 1).GetColorTableItem(Pattern.Hour).MoonSpecular,
        GetColorTable(Pattern.Month - 1).GetColorTableItem(Pattern.Hour + 1).MoonSpecular, Pattern.Minute / 60), LightPatterns.BlendFactor);
  end;
end;
{ @end $5896A4 }

{ @routine $589840 TXColorTableInterface_GetShadowBlendingDiffuse }
function TXColorTableInterface.GetShadowBlendingDiffuse: TVector;
var
  Pattern: TXLightPattern;
begin
  if (GetCurrTable <> nil) then
    Result := CV4bToCV(GetCurrTable.ShadowBlendingDiffuse)
  else if Assigned(Clock) then
    Result := ColorLerp(GetColorTable(Clock.GetMonth - 1).GetColorTableItem(Clock.GetHour).ShadowBlendingDiffuse,
        GetColorTable(Clock.GetMonth - 1).GetColorTableItem(Clock.GetHour + 1).ShadowBlendingDiffuse, Clock.GetMinute / 60)
  else Result := VectorMake(128 / 255, 128 / 255, 128 / 255, 1);
  Pattern := GetBlendToPattern;
  if Assigned(Pattern) then
  begin
    if (Pattern.ColorTableIndex >= 0) and (Pattern.ColorTableIndex < StaticTables.Count) then
      Result := VectorLerp(Result, CV4bToCV(StaticTables.Get(Pattern.ColorTableIndex).ShadowBlendingDiffuse), LightPatterns.BlendFactor)
    else
      Result := VectorLerp(Result, ColorLerp(GetColorTable(Pattern.Month - 1).GetColorTableItem(Pattern.Hour).ShadowBlendingDiffuse,
        GetColorTable(Pattern.Month - 1).GetColorTableItem(Pattern.Hour + 1).ShadowBlendingDiffuse, Pattern.Minute / 60), LightPatterns.BlendFactor);
  end;
end;
{ @end $589840 }

{ @routine $5899E8 TXColorTableInterface_GetFogStart }
function TXColorTableInterface.GetFogStart: Single;
var
  Pattern: TXLightPattern;
begin
  if (GetCurrTable <> nil) then
    Result := GetCurrTable.FogStart
  else if Assigned(Clock) then
    Result := OSWGeometry.Lerp(GetColorTable(Clock.GetMonth - 1).GetColorTableItem(Clock.GetHour).FogStart,
        GetColorTable(Clock.GetMonth - 1).GetColorTableItem(Clock.GetHour + 1).FogStart, Clock.GetMinute / 60)
  else Result := 2e+01;
  Pattern := GetBlendToPattern;
  if Assigned(Pattern) then
  begin
    if (Pattern.ColorTableIndex >= 0) and (Pattern.ColorTableIndex < StaticTables.Count) then
      Result := OSWGeometry.Lerp(Result, StaticTables.Get(Pattern.ColorTableIndex).FogStart, LightPatterns.BlendFactor)
    else
      Result := OSWGeometry.Lerp(Result, OSWGeometry.Lerp(GetColorTable(Pattern.Month - 1).GetColorTableItem(Pattern.Hour).FogStart,
        GetColorTable(Pattern.Month - 1).GetColorTableItem(Pattern.Hour + 1).FogStart, Pattern.Minute / 60), LightPatterns.BlendFactor);
  end;
end;
{ @end $5899E8 }

{ @routine $589BB8 TXColorTableInterface_GetFogEnd }
function TXColorTableInterface.GetFogEnd: Single;
var
  Pattern: TXLightPattern;
begin
  if (GetCurrTable <> nil) then
    Result := GetCurrTable.FogEnd
  else if Assigned(Clock) then
    Result := OSWGeometry.Lerp(GetColorTable(Clock.GetMonth - 1).GetColorTableItem(Clock.GetHour).FogEnd,
        GetColorTable(Clock.GetMonth - 1).GetColorTableItem(Clock.GetHour + 1).FogEnd, Clock.GetMinute / 60)
  else Result := 5e+01;
  Pattern := GetBlendToPattern;
  if Assigned(Pattern) then
  begin
    if (Pattern.ColorTableIndex >= 0) and (Pattern.ColorTableIndex < StaticTables.Count) then
      Result := OSWGeometry.Lerp(Result, StaticTables.Get(Pattern.ColorTableIndex).FogEnd, LightPatterns.BlendFactor)
    else
      Result := OSWGeometry.Lerp(Result, OSWGeometry.Lerp(GetColorTable(Pattern.Month - 1).GetColorTableItem(Pattern.Hour).FogEnd,
        GetColorTable(Pattern.Month - 1).GetColorTableItem(Pattern.Hour + 1).FogEnd, Pattern.Minute / 60), LightPatterns.BlendFactor);
  end;
end;
{ @end $589BB8 }

{ @routine $589D88 TXColorTableInterface_GetFogMode }
function TXColorTableInterface.GetFogMode: TFogMode;
var
  Pattern: TXLightPattern;
begin
  if (GetCurrTable <> nil) then
    Result := GetCurrTable.FogMode
  else if Assigned(Clock) then
    Result := GetColorTable(Clock.GetMonth - 1).GetColorTableItem(Clock.GetHour).FogMode
  else Result := fmLinear;
  Pattern := GetBlendToPattern;
  if Assigned(Pattern) and (LightPatterns.BlendFactor > 0.5) then
  begin
    if (Pattern.ColorTableIndex >= 0) and (Pattern.ColorTableIndex < StaticTables.Count) then
      Result := StaticTables.Get(Pattern.ColorTableIndex).FogMode
    else
      Result := GetColorTable(Pattern.Month - 1).GetColorTableItem(Pattern.Hour).FogMode;
  end;
end;
{ @end $589D88 }

{ @routine $589E40 TXColorTableInterface_GetHFogStart }
function TXColorTableInterface.GetHFogStart: Single;
var
  Pattern: TXLightPattern;
begin
  if (GetCurrTable <> nil) then
    Result := GetCurrTable.HFogStart
  else if Assigned(Clock) then
    Result := OSWGeometry.Lerp(GetColorTable(Clock.GetMonth - 1).GetColorTableItem(Clock.GetHour).HFogStart,
        GetColorTable(Clock.GetMonth - 1).GetColorTableItem(Clock.GetHour + 1).HFogStart, Clock.GetMinute / 60)
  else Result := 2e+01;
  Pattern := GetBlendToPattern;
  if Assigned(Pattern) then
  begin
    if (Pattern.ColorTableIndex >= 0) and (Pattern.ColorTableIndex < StaticTables.Count) then
      Result := OSWGeometry.Lerp(Result, StaticTables.Get(Pattern.ColorTableIndex).HFogStart, LightPatterns.BlendFactor)
    else
      Result := OSWGeometry.Lerp(Result, OSWGeometry.Lerp(GetColorTable(Pattern.Month - 1).GetColorTableItem(Pattern.Hour).HFogStart,
        GetColorTable(Pattern.Month - 1).GetColorTableItem(Pattern.Hour + 1).HFogStart, Pattern.Minute / 60), LightPatterns.BlendFactor);
  end;
end;
{ @end $589E40 }

{ @routine $58A010 TXColorTableInterface_GetHFogMode }
function TXColorTableInterface.GetHFogMode: TFogMode;
var
  Pattern: TXLightPattern;
begin
  if (GetCurrTable <> nil) then
    Result := GetCurrTable.HFogMode
  else if Assigned(Clock) then
    Result := GetColorTable(Clock.GetMonth - 1).GetColorTableItem(Clock.GetHour).HFogMode
  else Result := fmLinear;
  Pattern := GetBlendToPattern;
  if Assigned(Pattern) and (LightPatterns.BlendFactor > 0.5) then
  begin
    if (Pattern.ColorTableIndex >= 0) and (Pattern.ColorTableIndex < StaticTables.Count) then
      Result := StaticTables.Get(Pattern.ColorTableIndex).HFogMode
    else
      Result := GetColorTable(Pattern.Month - 1).GetColorTableItem(Pattern.Hour).HFogMode;
  end;
end;
{ @end $58A010 }

{ @routine $58A0C8 TXColorTableInterface_GetFogDepthFactor }
function TXColorTableInterface.GetFogDepthFactor: Single;
var
  Pattern: TXLightPattern;
begin
  if (GetCurrTable <> nil) then
    Result := GetCurrTable.FogDepthFactor
  else if Assigned(Clock) then
    Result := OSWGeometry.Lerp(GetColorTable(Clock.GetMonth - 1).GetColorTableItem(Clock.GetHour).FogDepthFactor,
        GetColorTable(Clock.GetMonth - 1).GetColorTableItem(Clock.GetHour + 1).FogDepthFactor, Clock.GetMinute / 60)
  else Result := 0.8;
  Pattern := GetBlendToPattern;
  if Assigned(Pattern) then
  begin
    if (Pattern.ColorTableIndex >= 0) and (Pattern.ColorTableIndex < StaticTables.Count) then
      Result := OSWGeometry.Lerp(Result, StaticTables.Get(Pattern.ColorTableIndex).FogDepthFactor, LightPatterns.BlendFactor)
    else
      Result := OSWGeometry.Lerp(Result, OSWGeometry.Lerp(GetColorTable(Pattern.Month - 1).GetColorTableItem(Pattern.Hour).FogDepthFactor,
        GetColorTable(Pattern.Month - 1).GetColorTableItem(Pattern.Hour + 1).FogDepthFactor, Pattern.Minute / 60), LightPatterns.BlendFactor);
  end;
end;
{ @end $58A0C8 }

{ @routine $58A234 TXColorTableInterface_GetFogExpDepthFactor }
function TXColorTableInterface.GetFogExpDepthFactor: Single;
var
  Pattern: TXLightPattern;
begin
  if (GetCurrTable <> nil) then
    Result := GetCurrTable.FogExpDepthFactor
  else if Assigned(Clock) then
    Result := OSWGeometry.Lerp(GetColorTable(Clock.GetMonth - 1).GetColorTableItem(Clock.GetHour).FogExpDepthFactor,
        GetColorTable(Clock.GetMonth - 1).GetColorTableItem(Clock.GetHour + 1).FogExpDepthFactor, Clock.GetMinute / 60)
  else Result := 1;
  Pattern := GetBlendToPattern;
  if Assigned(Pattern) then
  begin
    if (Pattern.ColorTableIndex >= 0) and (Pattern.ColorTableIndex < StaticTables.Count) then
      Result := OSWGeometry.Lerp(Result, StaticTables.Get(Pattern.ColorTableIndex).FogExpDepthFactor, LightPatterns.BlendFactor)
    else
      Result := OSWGeometry.Lerp(Result, OSWGeometry.Lerp(GetColorTable(Pattern.Month - 1).GetColorTableItem(Pattern.Hour).FogExpDepthFactor,
        GetColorTable(Pattern.Month - 1).GetColorTableItem(Pattern.Hour + 1).FogExpDepthFactor, Pattern.Minute / 60), LightPatterns.BlendFactor);
  end;
end;
{ @end $58A234 }

{ @routine $58A3A0 TXColorTableInterface_GetFogBack }
function TXColorTableInterface.GetFogBack: TVector;
var
  Pattern: TXLightPattern;
begin
  if (GetCurrTable <> nil) then
    Result := CV4bToCV(GetCurrTable.FogBack)
  else if Assigned(Clock) then
    Result := ColorLerp(GetColorTable(Clock.GetMonth - 1).GetColorTableItem(Clock.GetHour).FogBack,
        GetColorTable(Clock.GetMonth - 1).GetColorTableItem(Clock.GetHour + 1).FogBack, Clock.GetMinute / 60)
  else Result := VectorMake(140 / 255, 160 / 255, 180 / 255, 3 / 255);
  Pattern := GetBlendToPattern;
  if Assigned(Pattern) then
  begin
    if (Pattern.ColorTableIndex >= 0) and (Pattern.ColorTableIndex < StaticTables.Count) then
      Result := VectorLerp(Result, CV4bToCV(StaticTables.Get(Pattern.ColorTableIndex).FogBack), LightPatterns.BlendFactor)
    else
      Result := VectorLerp(Result, ColorLerp(GetColorTable(Pattern.Month - 1).GetColorTableItem(Pattern.Hour).FogBack,
        GetColorTable(Pattern.Month - 1).GetColorTableItem(Pattern.Hour + 1).FogBack, Pattern.Minute / 60), LightPatterns.BlendFactor);
  end;
end;
{ @end $58A3A0 }

{ @routine $58A548 TXColorTableInterface_GetCloudFogBackColor }
function TXColorTableInterface.GetCloudFogBackColor: TVector;
var
  Pattern: TXLightPattern;
begin
  if (GetCurrTable <> nil) then
    Result := CV4bToCV(GetCurrTable.CloudFogBackColor)
  else if Assigned(Clock) then
    Result := ColorLerp(GetColorTable(Clock.GetMonth - 1).GetColorTableItem(Clock.GetHour).CloudFogBackColor,
        GetColorTable(Clock.GetMonth - 1).GetColorTableItem(Clock.GetHour + 1).CloudFogBackColor, Clock.GetMinute / 60)
  else Result := VectorMake(1, 1, 1, 1);
  Pattern := GetBlendToPattern;
  if Assigned(Pattern) then
  begin
    if (Pattern.ColorTableIndex >= 0) and (Pattern.ColorTableIndex < StaticTables.Count) then
      Result := VectorLerp(Result, CV4bToCV(StaticTables.Get(Pattern.ColorTableIndex).CloudFogBackColor), LightPatterns.BlendFactor)
    else
      Result := VectorLerp(Result, ColorLerp(GetColorTable(Pattern.Month - 1).GetColorTableItem(Pattern.Hour).CloudFogBackColor,
        GetColorTable(Pattern.Month - 1).GetColorTableItem(Pattern.Hour + 1).CloudFogBackColor, Pattern.Minute / 60), LightPatterns.BlendFactor);
  end;
end;
{ @end $58A548 }

{ @routine $58A6F0 TXColorTableInterface_GetSpaceHeightScale }
function TXColorTableInterface.GetSpaceHeightScale: Single;
var
  Pattern: TXLightPattern;
begin
  if (GetCurrTable <> nil) then
    Result := GetCurrTable.SpaceHeightScale
  else if Assigned(Clock) then
    Result := OSWGeometry.Lerp(GetColorTable(Clock.GetMonth - 1).GetColorTableItem(Clock.GetHour).SpaceHeightScale,
        GetColorTable(Clock.GetMonth - 1).GetColorTableItem(Clock.GetHour + 1).SpaceHeightScale, Clock.GetMinute / 60)
  else Result := 1;
  Pattern := GetBlendToPattern;
  if Assigned(Pattern) then
  begin
    if (Pattern.ColorTableIndex >= 0) and (Pattern.ColorTableIndex < StaticTables.Count) then
      Result := OSWGeometry.Lerp(Result, StaticTables.Get(Pattern.ColorTableIndex).SpaceHeightScale, LightPatterns.BlendFactor)
    else
      Result := OSWGeometry.Lerp(Result, OSWGeometry.Lerp(GetColorTable(Pattern.Month - 1).GetColorTableItem(Pattern.Hour).SpaceHeightScale,
        GetColorTable(Pattern.Month - 1).GetColorTableItem(Pattern.Hour + 1).SpaceHeightScale, Pattern.Minute / 60), LightPatterns.BlendFactor);
  end;
end;
{ @end $58A6F0 }

{ @routine $58A85C TXColorTableInterface_LoadFromFile }
procedure TXColorTableInterface.LoadFromFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileStreamExists(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
    try
      LoadFromStream(Stream);
      FFileName := FileName;
    finally
      Stream.Free;
    end;
  end;
end;
{ @end $58A85C }

{ @routine $58A8C8 TXColorTableInterface_LoadFromStream }
procedure TXColorTableInterface.LoadFromStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Root, Table: TOSWParserStruct;
  I, MonthIndex: Integer;
begin
  Parser := TOSWParserEx.Create;
  Parser.LoadFromStream(Stream);
  if Parser.GetCount > 0 then Root := Parser.GetSection(0)
  else Root := nil;
  if Root <> nil then
  begin
    Table := Root.GetChild('colortable');
    for I := 0 to Table.GetCount - 1 do
    begin
      MonthIndex := StrToIntDef(Table.GetChildByIndex(I).Name, -1);
      if MonthIndex >= 0 then GetColorTable(MonthIndex).LoadFromFile(Table.GetChildByIndex(I).Value);
    end;
    Table := Root.GetChild('StaticTables');
    StaticTables.LoadFromStruct(Table);
  end;
  Parser.Free;
end;
{ @end $58A8C8 }

procedure TXColorTableInterface.SaveToFile(const Path: AnsiString);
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

procedure TXColorTableInterface.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Root, Table: TOSWParserStruct;
  I: Integer;
  Path: AnsiString;
begin
  Parser := TOSWParserEx.Create;
  Root := Parser.AddSection(nil, '', '', '');
  Table := Root.AddChild('colortable');
  for I := 0 to 11 do
  begin
    Path := GetColorTable(I).FileName;
    Table.DoAsString(Path, IntToStr(I));
  end;
  Table := Root.AddChild('StaticTables');
  StaticTables.SaveToStruct(Table);
  Parser.SaveToStream(Stream);
  Parser.Free;
end;

function TXColorTableInterface.GetBlendColorTable: TXColorTableItem;
var
  Index: Integer;
begin
  Index := GetBlendColorTableIndex;
  if (Index >= 0) and (Index < StaticTables.Count) then
    Result := StaticTables.Get(Index)
  else
    Result := nil;
end;

function TXColorTableInterface.GetBlendColorTableIndex: Integer;
begin
  if Assigned(LightPatterns) and (LightPatterns.GetBlendToPattern <> nil) then
    Result := LightPatterns.GetBlendToPattern.ColorTableIndex
  else
    Result := -1;
end;

{ @routine $58A9D4 TXColorTableInterface_GetBlendToPattern }
function TXColorTableInterface.GetBlendToPattern: TXLightPattern;
begin
  if Assigned(LightPatterns) then Result := LightPatterns.GetBlendToPattern
  else Result := nil;
end;
{ @end $58A9D4 }

{ @routine $58A9E8 TXColorTableInterface_GetBlendFog }
function TXColorTableInterface.GetBlendFog(const Base: TVector): TVector;
var
  Pattern: TXLightPattern;
begin
  Result := Base;
  Pattern := GetBlendToPattern;
  if Assigned(Pattern) then
  begin
    if (Pattern.ColorTableIndex >= 0) and (Pattern.ColorTableIndex < StaticTables.Count) then
      Result := VectorLerp(Result, CV4bToCV(StaticTables.Get(Pattern.ColorTableIndex).Fog), LightPatterns.BlendFactor)
    else
      Result := VectorLerp(Result, ColorLerp(GetColorTable(Pattern.Month - 1).GetColorTableItem(Pattern.Hour).Fog,
        GetColorTable(Pattern.Month - 1).GetColorTableItem(Pattern.Hour + 1).Fog, Pattern.Minute / 60), LightPatterns.BlendFactor);
  end;
end;
{ @end $58A9E8 }

{ @routine $58AAD8 TXColorTableInterface_GetBlendFogBack }
function TXColorTableInterface.GetBlendFogBack(const Base: TVector): TVector;
var
  Pattern: TXLightPattern;
begin
  Result := Base;
  Pattern := GetBlendToPattern;
  if Assigned(Pattern) then
  begin
    if (Pattern.ColorTableIndex >= 0) and (Pattern.ColorTableIndex < StaticTables.Count) then
      Result := VectorLerp(Result, CV4bToCV(StaticTables.Get(Pattern.ColorTableIndex).FogBack), LightPatterns.BlendFactor)
    else
      Result := VectorLerp(Result, ColorLerp(GetColorTable(Pattern.Month - 1).GetColorTableItem(Pattern.Hour).FogBack,
        GetColorTable(Pattern.Month - 1).GetColorTableItem(Pattern.Hour + 1).FogBack, Pattern.Minute / 60), LightPatterns.BlendFactor);
  end;
end;
{ @end $58AAD8 }

{ @routine $58ABC8 TXColorTableInterface_GetDirectFog }
function TXColorTableInterface.GetDirectFog: TVector;
begin
  if (GetCurrTable <> nil) then
    Result := CV4bToCV(GetCurrTable.Fog)
  else if Assigned(Clock) then
    Result := ColorLerp(GetColorTable(Clock.GetMonth - 1).GetColorTableItem(Clock.GetHour).Fog,
        GetColorTable(Clock.GetMonth - 1).GetColorTableItem(Clock.GetHour + 1).Fog, Clock.GetMinute / 60)
  else Result := VectorMake(140 / 255, 160 / 255, 180 / 255, 3 / 255);
end;
{ @end $58ABC8 }

{ @routine $58AC98 TXColorTableInterface_GetDirectFogBack }
function TXColorTableInterface.GetDirectFogBack: TVector;
begin
  if (GetCurrTable <> nil) then
    Result := CV4bToCV(GetCurrTable.FogBack)
  else if Assigned(Clock) then
    Result := ColorLerp(GetColorTable(Clock.GetMonth - 1).GetColorTableItem(Clock.GetHour).FogBack,
        GetColorTable(Clock.GetMonth - 1).GetColorTableItem(Clock.GetHour + 1).FogBack, Clock.GetMinute / 60)
  else Result := VectorMake(140 / 255, 160 / 255, 180 / 255, 3 / 255);
end;
{ @end $58AC98 }
// @unit-initialization $58AD98
// @unit-finalization $58AD68
initialization
finalization
end.
