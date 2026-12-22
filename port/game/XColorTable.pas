unit XColorTable;
{$I oc3.inc}

{ The environment colour tables (native unit XColorTable): the hourly colour item TXColorTableItem, the 24-hour
  colour table TXColorTable, the list of static tables TXStaticColorTables and the interface TXColorTableInterface
  (12 monthly tables, the date/time manager, the static tables, the light patterns that blend in a static or a
  dated table). Ported from this repository's decomp/ recovery and the disassembly of decomp/game-g/cossacks.exe.

  TXColorTableInterface layout (from its Create 0x5881F8 / LoadFromFile 0x58A85C): 04..30 the 12 monthly tables,
  34 the date/time manager, 38 the static tables, 3C the light patterns, 40 the selected static table index,
  44 the file name.

  The sampler routines (0x588490..0x58AC98) all share one shape: the selected static table wins, else the dated
  table (hour and hour+1 of month-1, lerped by minute/60), else a default; then the light patterns' blend target
  (a static table, or its own date) is lerped in by BlendToPatternLerp. They are written with three shared
  helpers that take the item field by its native offset. Routine names without a native name are Sub_<VA8>;
  comments give the meaning (names of the Linux build where it has them). }

interface

uses
  Classes, OSWVectorTypes, OSWPersistentClasses, OSWSerializer, XDateTimeManager, XLightPatterns;

type
  TRGBA = record
    R, G, B, A: Byte;
  end;

  TXColorTableItem = class(TObject)
  private
    FSkyDomeHorizon: TRGBA;                      { 04 }
    FSkyDomeTop: TRGBA;                          { 08 }
    FFog: TRGBA;                                 { 0C }
    FAmbient: TRGBA;                             { 10 }
    FCloudFogColor: TRGBA;                       { 14 }
    FCloudColor: TRGBA;                          { 18 }
    FLSAmbient: TRGBA;                           { 1C }
    FLSDiffuse: TRGBA;                           { 20 }
    FLSSpecular: TRGBA;                          { 24 }
    FMoonAmbient: TRGBA;                         { 28 }
    FMoonDiffuse: TRGBA;                         { 2C }
    FMoonSpecular: TRGBA;                        { 30 }
    FShadowBlendingDiffuse: TRGBA;               { 34 }
    FFogStart: Word;                             { 38 }
    FFogEnd: Word;                               { 3A }
    FFogMode: Byte;                              { 3C }
    FHFogStart: Word;                            { 3E }
    FHFogMode: Byte;                             { 40 }
    FFogBack: TRGBA;                             { 41 }
    FFogDepthFactor: Single;                     { 48 }
    FCloudFogBackColor: TRGBA;                   { 4C }
    FSpaceHeightScale: Single;                   { 50 }
    FFogExpDepthFactor: Single;                  { 54 }
    FName: string;                               { 58 }
    function ColorAt(Offset: Integer): TRGBA;
    function ValueAt(Offset: Integer): Single;
    function ByteAt(Offset: Integer): Byte;
  public
    procedure Sub_005848D8;                                              { Fill (defaults) }
    procedure Sub_00584A24(ASkyDomeTopR, ASkyDomeTopG, ASkyDomeTopB, ASkyDomeTopA,
      ASkyDomeHorizonR, ASkyDomeHorizonG, ASkyDomeHorizonB, ASkyDomeHorizonA,
      AFogR, AFogG, AFogB, AFogA, AAmbientR, AAmbientG, AAmbientB, AAmbientA,
      ACloudFogColorR, ACloudFogColorG, ACloudFogColorB, ACloudFogColorA,
      ACloudColorR, ACloudColorG, ACloudColorB, ACloudColorA,
      ALSAmbientR, ALSAmbientG, ALSAmbientB, ALSAmbientA, ALSDiffuseR, ALSDiffuseG, ALSDiffuseB, ALSDiffuseA,
      ALSSpecularR, ALSSpecularG, ALSSpecularB, ALSSpecularA,
      AMoonAmbientR, AMoonAmbientG, AMoonAmbientB, AMoonAmbientA,
      AMoonDiffuseR, AMoonDiffuseG, AMoonDiffuseB, AMoonDiffuseA,
      AMoonSpecularR, AMoonSpecularG, AMoonSpecularB, AMoonSpecularA,
      AShadowBlendingDiffuseR, AShadowBlendingDiffuseG, AShadowBlendingDiffuseB, AShadowBlendingDiffuseA: Byte;
      AFogStart, AFogEnd: Word; AFogMode: Byte; AHFogStart: Word; AHFogMode: Byte; AFogDepthFactor: Single;
      AFogBackR, AFogBackG, AFogBackB, AFogBackA,
      ACloudFogBackColorR, ACloudFogBackColorG, ACloudFogBackColorB, ACloudFogBackColorA: Byte;
      ASpaceHeightScale, AFogExpDepthFactor: Single);                   { initialise all values }
    procedure Sub_00584C14(Struct: TOSWParserStruct);                    { LoadFromStruct }
  end;

  { the static colour tables }
  TXStaticColorTables = class(TObject)
  public { read by the tests }
    FTables: TPersistentObjectList;              { 04 }
    FFileName: String;                           { 08 }
  public
    constructor Create;
    destructor Destroy; override;
    procedure Sub_00585974;                                              { PrepareData }
    procedure Sub_005859A0(Struct: TOSWParserStruct);                    { LoadFromStruct }
    procedure Sub_005859E4;                                              { Clear }
    function Sub_005859F0(Index: Integer): TXColorTableItem;             { Get }
    function Sub_005859FC: TXColorTableItem;                             { Add }
    function Sub_00585A24: Integer;                                      { Count }
    function Sub_00585A2C(const AName: AnsiString): Integer;             { GetIndexByName }
  end;

  { a colour table of 24 hourly items }
  TXColorTable = class(TObject)
  private
    FName: String;                               { 04 }
    FItems: array[0..23] of TXColorTableItem;    { 08 }
  public
    constructor Create;
    destructor Destroy; override;
    procedure Sub_00585AF4;                                              { PrepareData (defaults) }
    function Sub_00587600(Hour: Integer): TXColorTableItem;              { GetColorTableItem }
    procedure Sub_00587618(const AFileName: AnsiString);                 { LoadFromFile }
  end;

  TXColorTableInterface = class(TObject)
  private
    FColorTables: array[0..11] of TXColorTable;  { 04 }
    FDateTimeManager: TXDateTimeManager;         { 34 }
    FStaticTables: TXStaticColorTables;          { 38 }
    FLightPatterns: TXLightPatterns;             { 3C }
    FCurrTableInd: Integer;                      { 40 }
    FFileName: AnsiString;                       { 44 }
    function SampleColor(Offset: Integer; DefR, DefG, DefB, DefA: Single): TVector;
    function SampleValue(Offset: Integer; Def: Single): Single;
    function SampleByte(Offset: Integer): Byte;
    function BlendColor(const V: TVector; Offset: Integer): TVector;
    function DirectColor(Offset: Integer): TVector;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Sub_0058829C;                                              { PrepareData }
    procedure SetDateTimeManager(Value: TXDateTimeManager);              { 0x5882BC }
    function Sub_005882C0(Index: Integer): TXColorTable;                 { GetColorTable }
    function Sub_005882D8(C1, C2: TRGBA; T: Single): TVector;            { ColorLerp }
    procedure SetCurrTableInd(Value: Integer);                           { 0x5883E4 }
    function GetCurrTable: TXColorTableItem;                             { 0x58840C }
    function GetCurrTableName: AnsiString;                               { 0x588438 }
    procedure SetCurrTableName(const Value: AnsiString);                 { 0x588474 }
    function Sub_00588490: TVector;   { item +08 }
    function Sub_00588638: TVector;   { item +04 }
    function Sub_005887E0: TVector;   { +0C fog }
    function Sub_00588988: TVector;   { +10 ambient }
    function Sub_00588B30: TVector;   { +14 cloud fog colour }
    function Sub_00588CD8: TVector;   { +18 cloud colour }
    function Sub_00588E80: TVector;   { +1C light source ambient }
    function Sub_0058901C: TVector;   { +20 light source diffuse }
    function Sub_005891C4: TVector;   { +24 light source specular }
    function Sub_00589360: TVector;   { +28 moon ambient }
    function Sub_005894FC: TVector;   { +2C moon diffuse }
    function Sub_005896A4: TVector;   { +30 moon specular }
    function Sub_00589840: TVector;   { +34 shadow blending diffuse }
    function Sub_005899E8: Single;    { +38 fog start }
    function Sub_00589BB8: Single;    { +3A fog end }
    function Sub_00589D88: Byte;      { +3C fog mode }
    function Sub_00589E40: Single;    { +3E height fog start }
    function Sub_0058A010: Byte;      { +40 height fog mode }
    function Sub_0058A0C8: Single;    { +48 fog depth factor }
    function Sub_0058A234: Single;    { +54 fog exp depth factor }
    function Sub_0058A3A0: TVector;   { +41 fog back }
    function Sub_0058A548: TVector;   { +4C cloud fog back colour }
    function Sub_0058A6F0: Single;    { +50 space height scale }
    procedure Sub_0058A85C(const AFileName: AnsiString);                 { LoadFromFile }
    procedure Sub_0058A8C8(Stream: TStream);                             { LoadFromStream }
    function Sub_0058A9D4: TXLightPattern;                               { GetBlendToPattern }
    function Sub_0058A9E8(const V: TVector): TVector;                    { GetBlendFog }
    function Sub_0058AAD8(const V: TVector): TVector;                    { GetBlendFogBack }
    function Sub_0058ABC8: TVector;                                      { GetDirectFog }
    function Sub_0058AC98: TVector;                                      { GetDirectFogBack }
    property LightPatterns: TXLightPatterns read FLightPatterns write FLightPatterns;
    property DateTimeManager: TXDateTimeManager read FDateTimeManager write SetDateTimeManager;
    property CurrTableInd: Integer read FCurrTableInd write SetCurrTableInd;
  end;

function Sub_00584850(R, G, B, A: Byte): TRGBA;                         { MakeRGBA }
procedure Sub_0058486C(C: TRGBA; var V: TVector);                       { RGBA bytes -> 0..1 vector }

implementation

uses
  D7StrFloat,
  SysUtils, OSWGeometry, OSWApplicationFileIO, OSWUtils;

function Sub_00584850(R, G, B, A: Byte): TRGBA;
begin
  Result.R := R;
  Result.G := G;
  Result.B := B;
  Result.A := A;
end;

procedure Sub_0058486C(C: TRGBA; var V: TVector);
begin
  V[0] := C.R / 255;
  V[1] := C.G / 255;
  V[2] := C.B / 255;
  V[3] := C.A / 255;
end;

function ToVector(C: TRGBA): TVector;
begin
  Sub_0058486C(C, Result);
end;

{ ---- TXColorTableItem ---------------------------------------------------------------------------------------- }

function TXColorTableItem.ColorAt(Offset: Integer): TRGBA;
begin
  case Offset of
    $04: Result := FSkyDomeHorizon;
    $08: Result := FSkyDomeTop;
    $0C: Result := FFog;
    $10: Result := FAmbient;
    $14: Result := FCloudFogColor;
    $18: Result := FCloudColor;
    $1C: Result := FLSAmbient;
    $20: Result := FLSDiffuse;
    $24: Result := FLSSpecular;
    $28: Result := FMoonAmbient;
    $2C: Result := FMoonDiffuse;
    $30: Result := FMoonSpecular;
    $34: Result := FShadowBlendingDiffuse;
    $41: Result := FFogBack;
    $4C: Result := FCloudFogBackColor;
  else
    Result := FFog;
  end;
end;

function TXColorTableItem.ValueAt(Offset: Integer): Single;
begin
  case Offset of
    $38: Result := FFogStart;
    $3A: Result := FFogEnd;
    $3E: Result := FHFogStart;
    $48: Result := FFogDepthFactor;
    $50: Result := FSpaceHeightScale;
    $54: Result := FFogExpDepthFactor;
  else
    Result := 0;
  end;
end;

function TXColorTableItem.ByteAt(Offset: Integer): Byte;
begin
  if Offset = $3C then
    Result := FFogMode
  else
    Result := FHFogMode;
end;

procedure TXColorTableItem.Sub_005848D8;
begin
  FSkyDomeTop := Sub_00584850($FF, $FF, $FF, $FF);
  FSkyDomeHorizon := Sub_00584850($31, $7E, $CE, $FF);
  FFog := Sub_00584850($8C, $A0, $B4, 3);
  FAmbient := Sub_00584850($80, $80, $80, $FF);
  FCloudFogColor := Sub_00584850($FF, $FF, $FF, $FF);
  FCloudColor := Sub_00584850($FF, $FF, $FF, $FF);
  FLSAmbient := Sub_00584850(0, 0, 0, $FF);
  FLSDiffuse := Sub_00584850($FF, $FF, $FF, $FF);
  FLSSpecular := Sub_00584850(0, 0, 0, $FF);
  FMoonAmbient := Sub_00584850(0, 0, 0, $FF);
  FMoonDiffuse := Sub_00584850($FF, $FF, $FF, $FF);
  FMoonSpecular := Sub_00584850(0, 0, 0, $FF);
  FShadowBlendingDiffuse := Sub_00584850($80, $80, $80, $FF);
  FFogStart := $14;
  FFogEnd := $32;
  FFogMode := 0;
  FHFogStart := $14;
  FHFogMode := 0;
  FFogDepthFactor := 0.8;
  FFogBack := FFog;
  FCloudFogBackColor := Sub_00584850($FF, $FF, $FF, $FF);
  FSpaceHeightScale := 1;
  FFogExpDepthFactor := 1;
  FName := '';
end;

procedure TXColorTableItem.Sub_00584A24(ASkyDomeTopR, ASkyDomeTopG, ASkyDomeTopB, ASkyDomeTopA,
  ASkyDomeHorizonR, ASkyDomeHorizonG, ASkyDomeHorizonB, ASkyDomeHorizonA,
  AFogR, AFogG, AFogB, AFogA, AAmbientR, AAmbientG, AAmbientB, AAmbientA,
  ACloudFogColorR, ACloudFogColorG, ACloudFogColorB, ACloudFogColorA,
  ACloudColorR, ACloudColorG, ACloudColorB, ACloudColorA,
  ALSAmbientR, ALSAmbientG, ALSAmbientB, ALSAmbientA, ALSDiffuseR, ALSDiffuseG, ALSDiffuseB, ALSDiffuseA,
  ALSSpecularR, ALSSpecularG, ALSSpecularB, ALSSpecularA,
  AMoonAmbientR, AMoonAmbientG, AMoonAmbientB, AMoonAmbientA,
  AMoonDiffuseR, AMoonDiffuseG, AMoonDiffuseB, AMoonDiffuseA,
  AMoonSpecularR, AMoonSpecularG, AMoonSpecularB, AMoonSpecularA,
  AShadowBlendingDiffuseR, AShadowBlendingDiffuseG, AShadowBlendingDiffuseB, AShadowBlendingDiffuseA: Byte;
  AFogStart, AFogEnd: Word; AFogMode: Byte; AHFogStart: Word; AHFogMode: Byte; AFogDepthFactor: Single;
  AFogBackR, AFogBackG, AFogBackB, AFogBackA,
  ACloudFogBackColorR, ACloudFogBackColorG, ACloudFogBackColorB, ACloudFogBackColorA: Byte;
  ASpaceHeightScale, AFogExpDepthFactor: Single);
begin
  FSkyDomeTop := Sub_00584850(ASkyDomeTopR, ASkyDomeTopG, ASkyDomeTopB, ASkyDomeTopA);
  FSkyDomeHorizon := Sub_00584850(ASkyDomeHorizonR, ASkyDomeHorizonG, ASkyDomeHorizonB, ASkyDomeHorizonA);
  FFog := Sub_00584850(AFogR, AFogG, AFogB, AFogA);
  FAmbient := Sub_00584850(AAmbientR, AAmbientG, AAmbientB, AAmbientA);
  FCloudFogColor := Sub_00584850(ACloudFogColorR, ACloudFogColorG, ACloudFogColorB, ACloudFogColorA);
  FCloudColor := Sub_00584850(ACloudColorR, ACloudColorG, ACloudColorB, ACloudColorA);
  FLSAmbient := Sub_00584850(ALSAmbientR, ALSAmbientG, ALSAmbientB, ALSAmbientA);
  FLSDiffuse := Sub_00584850(ALSDiffuseR, ALSDiffuseG, ALSDiffuseB, ALSDiffuseA);
  FLSSpecular := Sub_00584850(ALSSpecularR, ALSSpecularG, ALSSpecularB, ALSSpecularA);
  FMoonAmbient := Sub_00584850(AMoonAmbientR, AMoonAmbientG, AMoonAmbientB, AMoonAmbientA);
  FMoonDiffuse := Sub_00584850(AMoonDiffuseR, AMoonDiffuseG, AMoonDiffuseB, AMoonDiffuseA);
  FMoonSpecular := Sub_00584850(AMoonSpecularR, AMoonSpecularG, AMoonSpecularB, AMoonSpecularA);
  FShadowBlendingDiffuse := Sub_00584850(AShadowBlendingDiffuseR, AShadowBlendingDiffuseG,
    AShadowBlendingDiffuseB, AShadowBlendingDiffuseA);
  FFogStart := AFogStart;
  FFogEnd := AFogEnd;
  FFogMode := AFogMode;
  FHFogStart := AHFogStart;
  FHFogMode := AHFogMode;
  FFogDepthFactor := AFogDepthFactor;
  FFogBack := Sub_00584850(AFogBackR, AFogBackG, AFogBackB, AFogBackA);
  FCloudFogBackColor := Sub_00584850(ACloudFogBackColorR, ACloudFogBackColorG, ACloudFogBackColorB,
    ACloudFogBackColorA);
  FSpaceHeightScale := ASpaceHeightScale;
  FFogExpDepthFactor := AFogExpDepthFactor;
end;

procedure TXColorTableItem.Sub_00584C14(Struct: TOSWParserStruct);
var
  Parts: TStringList;

  function ReadColor(const Key: AnsiString; var C: TRGBA): Boolean;
  begin
    Parts.CommaText := Struct.Sub_00896BAC(Key, '');
    Result := Parts.Count >= 4;
    if Result then
      C := Sub_00584850(D7StrToInt(Parts[0]), D7StrToInt(Parts[1]), D7StrToInt(Parts[2]), D7StrToInt(Parts[3]));
  end;

begin
  if Struct <> nil then
  begin
    Parts := TStringList.Create;
    ReadColor('SkyDomeHorizon', FSkyDomeHorizon);
    ReadColor('SkyDomeTop', FSkyDomeTop);
    ReadColor('Fog', FFog);
    ReadColor('Ambient', FAmbient);
    ReadColor('CloudFogColor', FCloudFogColor);
    ReadColor('CloudColor', FCloudColor);
    ReadColor('LSAmbient', FLSAmbient);
    ReadColor('LSDiffuse', FLSDiffuse);
    ReadColor('LSSpecular', FLSSpecular);
    ReadColor('MoonAmbient', FMoonAmbient);
    ReadColor('MoonDiffuse', FMoonDiffuse);
    ReadColor('MoonSpecular', FMoonSpecular);
    ReadColor('ShadowBlendingDiffuse', FShadowBlendingDiffuse);
    FFogStart := Struct.Sub_00896E00('FogStart', 0);
    FFogEnd := Struct.Sub_00896E00('FogEnd', 0);
    FFogMode := Struct.Sub_00896A8C('FogMode', 0);
    FHFogStart := Struct.Sub_00896E00('HFogStart', 0);
    FHFogMode := Struct.Sub_00896A8C('HFogMode', 0);
    FName := Struct.Sub_00896BAC('Name', '');
    FFogDepthFactor := Struct.Sub_00896B1C('FogDepthFactor', 0.800000011920929);
    ReadColor('FogBack', FFogBack);
    ReadColor('CloudFogBackColor', FCloudFogBackColor);
    FSpaceHeightScale := Struct.Sub_00896B1C('SpaceHeightScale', 1.0);
    FFogExpDepthFactor := Struct.Sub_00896B1C('FogExpDepthFactor', 1.0);
    Parts.Free;
  end;
end;

{ ---- TXStaticColorTables ------------------------------------------------------------------------------------- }

constructor TXStaticColorTables.Create;
begin
  inherited Create;
  FTables := TPersistentObjectList.Create;
  FFileName := '';
end;

destructor TXStaticColorTables.Destroy;
begin
  Sub_005859E4;
  FTables.Free;
  inherited Destroy;
end;

procedure TXStaticColorTables.Sub_00585974;
var
  N, I: Integer;
begin
  N := Sub_00585A24;
  for I := 0 to N - 1 do
    Sub_005859F0(I).Sub_005848D8;
end;

procedure TXStaticColorTables.Sub_005859A0(Struct: TOSWParserStruct);
var
  N, I: Integer;
begin
  Sub_005859E4;
  if Struct = nil then
    Exit;
  N := Struct.Sub_008959B0;
  for I := 0 to N - 1 do
    Sub_005859FC.Sub_00584C14(Struct.Sub_00895D5C(I));
end;

procedure TXStaticColorTables.Sub_005859E4;
begin
  FTables.Clean;
end;

function TXStaticColorTables.Sub_005859F0(Index: Integer): TXColorTableItem;
begin
  Result := TXColorTableItem(FTables.Items[Index]);
end;

function TXStaticColorTables.Sub_005859FC: TXColorTableItem;
begin
  Result := TXColorTableItem.Create;
  Result.Sub_005848D8;
  FTables.Add(Result);
end;

function TXStaticColorTables.Sub_00585A24: Integer;
begin
  Result := FTables.Count;
end;

function TXStaticColorTables.Sub_00585A2C(const AName: AnsiString): Integer;
var
  N, I: Integer;
begin
  Result := -1;
  N := Sub_00585A24;
  for I := 0 to N - 1 do
    if SameText(AName, Sub_005859F0(I).FName) then
    begin
      Result := I;
      Break;
    end;
end;

{ ---- TXColorTable -------------------------------------------------------------------------------------------- }

constructor TXColorTable.Create;
var
  I: Integer;
begin
  inherited Create;
  for I := 0 to 23 do
    FItems[I] := TXColorTableItem.Create;
end;

destructor TXColorTable.Destroy;
var
  I: Integer;
begin
  for I := 0 to 23 do
    Sub_00587600(I).Free;
  { the original does not call the inherited destructor (TObject.Destroy is empty) }
end;

procedure TXColorTable.Sub_00585AF4;
var
  Hour: Integer;
begin
  { the original initialises the 24 hours one by one with the same values }
  for Hour := 0 to 23 do
    Sub_00587600(Hour).Sub_00584A24(
      255, 255, 255, 255, 49, 126, 206, 255,
      140, 160, 180, 3, 128, 128, 128, 255,
      255, 255, 255, 255, 255, 255, 255, 255,
      0, 0, 0, 255, 255, 255, 255, 255,
      0, 0, 0, 255, 0, 0, 0, 255,
      255, 255, 255, 255, 0, 0, 0, 255,
      128, 128, 128, 255, 20, 50, 0, 20,
      0, 1.0, 140, 160, 180, 3, 255, 255,
      255, 255, 1.0, 1.0);
  FName := '';
end;

function TXColorTable.Sub_00587600(Hour: Integer): TXColorTableItem;
begin
  Result := FItems[Hour mod 24];
end;

procedure TXColorTable.Sub_00587618(const AFileName: AnsiString);
var
  Stream: TStream;
  Lines, Parts: TStringList;
  Hour, N: Integer;
  It: TXColorTableItem;

  function C(I0: Integer): TRGBA;
  begin
    Result := Sub_00584850(D7StrToInt(Parts[I0]), D7StrToInt(Parts[I0 + 1]), D7StrToInt(Parts[I0 + 2]),
      D7StrToInt(Parts[I0 + 3]));
  end;

begin
  if Sub_004C3618(AFileName) then
  begin
    FName := AFileName;
    Lines := TStringList.Create;
    Parts := TStringList.Create;
    Stream := Sub_004C32FC(AFileName, 0, False);
    if Stream <> nil then
      Lines.LoadFromStream(Stream);
    N := Lines.Count;
    for Hour := 0 to N - 1 do
      if Hour < 24 then
      begin
        Parts.Clear;
        Parts.CommaText := Lines[Hour];
        if Parts.Count >= 4 then Sub_00587600(Hour).FSkyDomeHorizon := C(0);
        if Parts.Count >= 8 then Sub_00587600(Hour).FSkyDomeTop := C(4);
        if Parts.Count >= 12 then Sub_00587600(Hour).FFog := C(8);
        if Parts.Count >= 16 then Sub_00587600(Hour).FAmbient := C(12);
        if Parts.Count >= 20 then Sub_00587600(Hour).FCloudFogColor := C(16);
        if Parts.Count >= 24 then Sub_00587600(Hour).FCloudColor := C(20);
        if Parts.Count >= 28 then Sub_00587600(Hour).FLSAmbient := C(24);
        if Parts.Count >= 32 then Sub_00587600(Hour).FLSDiffuse := C(28);
        if Parts.Count >= 36 then Sub_00587600(Hour).FLSSpecular := C(32);
        if Parts.Count >= 40 then   { the original takes the alpha of the moon ambient from part 27 }
          Sub_00587600(Hour).FMoonAmbient := Sub_00584850(D7StrToInt(Parts[36]), D7StrToInt(Parts[37]),
            D7StrToInt(Parts[38]), D7StrToInt(Parts[27]));
        if Parts.Count >= 44 then Sub_00587600(Hour).FMoonDiffuse := C(40);
        if Parts.Count >= 48 then Sub_00587600(Hour).FMoonSpecular := C(44);
        if Parts.Count >= 52 then Sub_00587600(Hour).FShadowBlendingDiffuse := C(48);
        if Parts.Count >= 53 then Sub_00587600(Hour).FFogStart := D7StrToInt(Parts[52]);
        if Parts.Count >= 54 then Sub_00587600(Hour).FFogEnd := D7StrToInt(Parts[53]);
        if Parts.Count >= 55 then Sub_00587600(Hour).FFogMode := D7StrToInt(Parts[54]);
        if Parts.Count >= 56 then Sub_00587600(Hour).FHFogStart := D7StrToInt(Parts[55]);
        if Parts.Count >= 57 then Sub_00587600(Hour).FHFogMode := D7StrToInt(Parts[56]);
        if Parts.Count >= 58 then
          Sub_00587600(Hour).FFogDepthFactor := Sub_0089A5D4(Parts[57], 0.8)
        else
          Sub_00587600(Hour).FFogDepthFactor := 0.8;
        if Parts.Count >= 62 then
          Sub_00587600(Hour).FFogBack := C(58)
        else
        begin
          It := Sub_00587600(Hour);
          It.FFogBack := Sub_00587600(Hour).FFog;
        end;
        if Parts.Count >= 66 then
          Sub_00587600(Hour).FCloudFogBackColor := C(62)
        else
        begin
          It := Sub_00587600(Hour);
          It.FCloudFogBackColor := Sub_00587600(Hour).FCloudFogColor;
        end;
        if Parts.Count >= 67 then
          Sub_00587600(Hour).FSpaceHeightScale := Sub_0089A5D4(Parts[66], 1.0)
        else
          Sub_00587600(Hour).FSpaceHeightScale := 1.0;
        if Parts.Count >= 68 then
          Sub_00587600(Hour).FFogExpDepthFactor := Sub_0089A5D4(Parts[67], 1.0)
        else
          Sub_00587600(Hour).FFogExpDepthFactor := 1.0;
      end;
    Lines.Free;
    Parts.Free;
    Stream.Free;
  end;
end;

{ ---- TXColorTableInterface ----------------------------------------------------------------------------------- }

constructor TXColorTableInterface.Create;
var
  I: Integer;
begin
  inherited Create;
  for I := 0 to 11 do
    FColorTables[I] := TXColorTable.Create;
  FStaticTables := TXStaticColorTables.Create;
  FCurrTableInd := -1;
  FLightPatterns := nil;
end;

destructor TXColorTableInterface.Destroy;
var
  I: Integer;
begin
  for I := 0 to 11 do
    FColorTables[I].Free;
  FStaticTables.Free;
  inherited Destroy;
end;

procedure TXColorTableInterface.Sub_0058829C;
var
  I: Integer;
begin
  for I := 0 to 11 do
    FColorTables[I].Sub_00585AF4;
  FStaticTables.Sub_00585974;
end;

procedure TXColorTableInterface.SetDateTimeManager(Value: TXDateTimeManager);
begin
  FDateTimeManager := Value;
end;

function TXColorTableInterface.Sub_005882C0(Index: Integer): TXColorTable;
begin
  Result := FColorTables[Index mod 12];
end;

function TXColorTableInterface.Sub_005882D8(C1, C2: TRGBA; T: Single): TVector;
begin
  Result[0] := Sub_004A2B6C(C1.R / 255, C2.R / 255, T);
  Result[1] := Sub_004A2B6C(C1.G / 255, C2.G / 255, T);
  Result[2] := Sub_004A2B6C(C1.B / 255, C2.B / 255, T);
  Result[3] := Sub_004A2B6C(C1.A / 255, C2.A / 255, T);
end;

procedure TXColorTableInterface.SetCurrTableInd(Value: Integer);
begin
  if (Value >= 0) and (Value < FStaticTables.Sub_00585A24) then
    FCurrTableInd := Value
  else
    FCurrTableInd := -1;
end;

function TXColorTableInterface.GetCurrTable: TXColorTableItem;
begin
  if (FCurrTableInd >= 0) and (FCurrTableInd < FStaticTables.Sub_00585A24) then
    Result := FStaticTables.Sub_005859F0(FCurrTableInd)
  else
    Result := nil;
end;

function TXColorTableInterface.GetCurrTableName: AnsiString;
begin
  if (FCurrTableInd >= 0) and (FCurrTableInd < FStaticTables.Sub_00585A24) then
    Result := FStaticTables.Sub_005859F0(FCurrTableInd).FName
  else
    Result := '';
end;

procedure TXColorTableInterface.SetCurrTableName(const Value: AnsiString);
begin
  SetCurrTableInd(FStaticTables.Sub_00585A2C(Value));
end;

{ the blend target of the light patterns: a static table, or the pattern's own date }
function TXColorTableInterface.BlendColor(const V: TVector; Offset: Integer): TVector;
var
  P: TXLightPattern;
begin
  Result := V;
  P := Sub_0058A9D4;
  if P <> nil then
    if (P.ColorTableIndex >= 0) and (P.ColorTableIndex < FStaticTables.Sub_00585A24) then
      Result := Sub_004A2DB0(Result, ToVector(FStaticTables.Sub_005859F0(P.ColorTableIndex).ColorAt(Offset)),
        FLightPatterns.BlendToPatternLerp)
    else
      Result := Sub_004A2DB0(Result, Sub_005882D8(
        Sub_005882C0(P.DateTimeMonth - 1).Sub_00587600(P.DateTimeHour).ColorAt(Offset),
        Sub_005882C0(P.DateTimeMonth - 1).Sub_00587600(P.DateTimeHour + 1).ColorAt(Offset),
        P.DateTimeMinute / 60), FLightPatterns.BlendToPatternLerp);
end;

function TXColorTableInterface.DirectColor(Offset: Integer): TVector;
begin
  if GetCurrTable <> nil then
    Result := ToVector(GetCurrTable.ColorAt(Offset))
  else if FDateTimeManager <> nil then
    Result := Sub_005882D8(
      Sub_005882C0(FDateTimeManager.GetMonth - 1).Sub_00587600(FDateTimeManager.GetHour).ColorAt(Offset),
      Sub_005882C0(FDateTimeManager.GetMonth - 1).Sub_00587600(FDateTimeManager.GetHour + 1).ColorAt(Offset),
      FDateTimeManager.GetMinute / 60)
  else
    Sub_004A21E8(Result, 140 / 255, 160 / 255, 180 / 255, 3 / 255);
end;

function TXColorTableInterface.SampleColor(Offset: Integer; DefR, DefG, DefB, DefA: Single): TVector;
begin
  if GetCurrTable <> nil then
    Result := ToVector(GetCurrTable.ColorAt(Offset))
  else if FDateTimeManager <> nil then
    Result := Sub_005882D8(
      Sub_005882C0(FDateTimeManager.GetMonth - 1).Sub_00587600(FDateTimeManager.GetHour).ColorAt(Offset),
      Sub_005882C0(FDateTimeManager.GetMonth - 1).Sub_00587600(FDateTimeManager.GetHour + 1).ColorAt(Offset),
      FDateTimeManager.GetMinute / 60)
  else
    Sub_004A21E8(Result, DefR, DefG, DefB, DefA);
  Result := BlendColor(Result, Offset);
end;

function TXColorTableInterface.SampleValue(Offset: Integer; Def: Single): Single;
var
  P: TXLightPattern;
begin
  if GetCurrTable <> nil then
    Result := GetCurrTable.ValueAt(Offset)
  else if FDateTimeManager <> nil then
    Result := Sub_004A2B6C(
      Sub_005882C0(FDateTimeManager.GetMonth - 1).Sub_00587600(FDateTimeManager.GetHour).ValueAt(Offset),
      Sub_005882C0(FDateTimeManager.GetMonth - 1).Sub_00587600(FDateTimeManager.GetHour + 1).ValueAt(Offset),
      FDateTimeManager.GetMinute / 60)
  else
    Result := Def;
  P := Sub_0058A9D4;
  if P <> nil then
    if (P.ColorTableIndex >= 0) and (P.ColorTableIndex < FStaticTables.Sub_00585A24) then
      Result := Sub_004A2B6C(Result, FStaticTables.Sub_005859F0(P.ColorTableIndex).ValueAt(Offset),
        FLightPatterns.BlendToPatternLerp)
    else
      Result := Sub_004A2B6C(Result, Sub_004A2B6C(
        Sub_005882C0(P.DateTimeMonth - 1).Sub_00587600(P.DateTimeHour).ValueAt(Offset),
        Sub_005882C0(P.DateTimeMonth - 1).Sub_00587600(P.DateTimeHour + 1).ValueAt(Offset),
        P.DateTimeMinute / 60), FLightPatterns.BlendToPatternLerp);
end;

function TXColorTableInterface.SampleByte(Offset: Integer): Byte;
var
  P: TXLightPattern;
begin
  if GetCurrTable <> nil then
    Result := GetCurrTable.ByteAt(Offset)
  else if FDateTimeManager <> nil then
    Result := Sub_005882C0(FDateTimeManager.GetMonth - 1).Sub_00587600(FDateTimeManager.GetHour).ByteAt(Offset)
  else
    Result := 0;
  P := Sub_0058A9D4;
  if (P <> nil) and (FLightPatterns.BlendToPatternLerp > 0.5) then
    if (P.ColorTableIndex >= 0) and (P.ColorTableIndex < FStaticTables.Sub_00585A24) then
      Result := FStaticTables.Sub_005859F0(P.ColorTableIndex).ByteAt(Offset)
    else
      Result := Sub_005882C0(P.DateTimeMonth - 1).Sub_00587600(P.DateTimeHour).ByteAt(Offset);
end;

function TXColorTableInterface.Sub_00588490: TVector;
begin
  Result := SampleColor($08, 29 / 255, 126 / 255, 206 / 255, 1);
end;

function TXColorTableInterface.Sub_00588638: TVector;
begin
  Result := SampleColor($04, 1, 1, 1, 1);
end;

function TXColorTableInterface.Sub_005887E0: TVector;
begin
  Result := SampleColor($0C, 140 / 255, 160 / 255, 180 / 255, 3 / 255);
end;

function TXColorTableInterface.Sub_00588988: TVector;
begin
  Result := SampleColor($10, 128 / 255, 128 / 255, 128 / 255, 1);
end;

function TXColorTableInterface.Sub_00588B30: TVector;
begin
  Result := SampleColor($14, 1, 1, 1, 1);
end;

function TXColorTableInterface.Sub_00588CD8: TVector;
begin
  Result := SampleColor($18, 1, 1, 1, 1);
end;

function TXColorTableInterface.Sub_00588E80: TVector;
begin
  Result := SampleColor($1C, 0, 0, 0, 1);
end;

function TXColorTableInterface.Sub_0058901C: TVector;
begin
  Result := SampleColor($20, 1, 1, 1, 1);
end;

function TXColorTableInterface.Sub_005891C4: TVector;
begin
  Result := SampleColor($24, 0, 0, 0, 1);
end;

function TXColorTableInterface.Sub_00589360: TVector;
begin
  Result := SampleColor($28, 0, 0, 0, 1);
end;

function TXColorTableInterface.Sub_005894FC: TVector;
begin
  Result := SampleColor($2C, 128 / 255, 128 / 255, 128 / 255, 1);
end;

function TXColorTableInterface.Sub_005896A4: TVector;
begin
  Result := SampleColor($30, 0, 0, 0, 1);
end;

function TXColorTableInterface.Sub_00589840: TVector;
begin
  Result := SampleColor($34, 128 / 255, 128 / 255, 128 / 255, 1);
end;

function TXColorTableInterface.Sub_005899E8: Single;
begin
  Result := SampleValue($38, 20);
end;

function TXColorTableInterface.Sub_00589BB8: Single;
begin
  Result := SampleValue($3A, 50);
end;

function TXColorTableInterface.Sub_00589D88: Byte;
begin
  Result := SampleByte($3C);
end;

function TXColorTableInterface.Sub_00589E40: Single;
begin
  Result := SampleValue($3E, 20);
end;

function TXColorTableInterface.Sub_0058A010: Byte;
begin
  Result := SampleByte($40);
end;

function TXColorTableInterface.Sub_0058A0C8: Single;
begin
  Result := SampleValue($48, 0.8);
end;

function TXColorTableInterface.Sub_0058A234: Single;
begin
  Result := SampleValue($54, 1);
end;

function TXColorTableInterface.Sub_0058A3A0: TVector;
begin
  Result := SampleColor($41, 140 / 255, 160 / 255, 180 / 255, 3 / 255);
end;

function TXColorTableInterface.Sub_0058A548: TVector;
begin
  Result := SampleColor($4C, 1, 1, 1, 1);
end;

function TXColorTableInterface.Sub_0058A6F0: Single;
begin
  Result := SampleValue($50, 1);
end;

procedure TXColorTableInterface.Sub_0058A85C(const AFileName: AnsiString);
var
  Stream: TStream;
begin
  if Sub_004C3618(AFileName) then
  begin
    Stream := Sub_004C32FC(AFileName, $20, False);
    try
      Sub_0058A8C8(Stream);
      FFileName := AFileName;
    finally
      Stream.Free;
    end;
  end;
end;

procedure TXColorTableInterface.Sub_0058A8C8(Stream: TStream);
var
  Parser: TOSWParserEx;
  Root, Node: TOSWParserStruct;
  I, N, J: Integer;
begin
  Parser := TOSWParserEx.Create;
  Parser.Sub_0089917C(Stream);
  if Parser.Sub_0089909C > 0 then
    Root := Parser.Sub_008990A4(0)
  else
    Root := nil;
  if Root <> nil then
  begin
    Node := Root.Sub_008959F8('colortable');
    N := Node.Sub_008959B0;
    for I := 0 to N - 1 do
    begin
      J := D7StrToIntDef(Node.Sub_00895D5C(I).FName, -1);
      if J >= 0 then
        Sub_005882C0(J).Sub_00587618(Node.Sub_00895D5C(I).FValue);
    end;
    Node := Root.Sub_008959F8('StaticTables');
    FStaticTables.Sub_005859A0(Node);
  end;
  Parser.Free;
end;

function TXColorTableInterface.Sub_0058A9D4: TXLightPattern;
begin
  if FLightPatterns <> nil then
    Result := FLightPatterns.BlendToPattern
  else
    Result := nil;
end;

function TXColorTableInterface.Sub_0058A9E8(const V: TVector): TVector;
begin
  Result := BlendColor(V, $0C);
end;

function TXColorTableInterface.Sub_0058AAD8(const V: TVector): TVector;
begin
  Result := BlendColor(V, $41);
end;

function TXColorTableInterface.Sub_0058ABC8: TVector;
begin
  Result := DirectColor($0C);
end;

function TXColorTableInterface.Sub_0058AC98: TVector;
begin
  Result := DirectColor($41);
end;

end.
