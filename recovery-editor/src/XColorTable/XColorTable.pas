unit XColorTable;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWVectorTypes, OSWPersistentClasses, OSWSerializer, OSWScene, XDateTimeManager, XLightPatterns;

type
  TXColorTableItem = class;
  TXStaticColorTables = class;
  TXColorTable = class;
  TXColorTableInterface = class;
  TColorVector4b = array[0..3] of Byte;

  { InstanceSize 92 }
  TXColorTableItem = class(TObject)
  public
    FSkyDomeHorizon: TColorVector4b; // +4
    FSkyDomeTop: TColorVector4b; // +8
    FFog: TColorVector4b; // +C
    FAmbient: TColorVector4b; // +10
    FCloudFogColor: TColorVector4b; // +14
    FCloudColor: TColorVector4b; // +18
    FLSAmbient: TColorVector4b; // +1C
    FLSDiffuse: TColorVector4b; // +20
    FLSSpecular: TColorVector4b; // +24
    FMoonAmbient: TColorVector4b; // +28
    FMoonDiffuse: TColorVector4b; // +2C
    FMoonSpecular: TColorVector4b; // +30
    FShadowBlendingDiffuse: TColorVector4b; // +34
    FFogStart: Word; // +38
    FFogEnd: Word; // +3A
    FFogMode: Byte; // +3C
    FHFogStart: Word; // +3E
    FHFogMode: Byte; // +40
    FFogBack: TColorVector4b; // +41
    FFogDepthFactor: Single; // +48
    FCloudFogBackColor: TColorVector4b; // +4C
    FSpaceHeightScale: Single; // +50
    FFogExpDepthFactor: Single; // +54
    FName: string; // +58
    procedure PrepareData; // @005997B4
    procedure Fill(P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, P15, P16, P17, P18, P19, P20, P21, P22, P23, P24, P25, P26, P27, P28, P29, P30, P31, P32, P33, P34, P35, P36, P37, P38, P39, P40, P41, P42, P43, P44, P45, P46, P47, P48, P49, P50, P51, P52: Byte; P53, P54: Word; P55: Byte; P56: Word; P57: Byte; P58: Single; P59, P60, P61, P62, P63, P64, P65, P66: Byte; P67, P68: Single); // @00599900
    function AsString: string; // @00599AF0
    procedure LoadFromStruct(AParserStruct: TOSWParserStruct); // @00599CD8
    procedure SaveToStruct(AParserStruct: TOSWParserStruct); // @0059A9C0
    property Ambient: TColorVector4b read FAmbient write FAmbient; // ?
    property CloudColor: TColorVector4b read FCloudColor write FCloudColor; // ?
    property CloudFogBackColor: TColorVector4b read FCloudFogBackColor write FCloudFogBackColor; // ?
    property CloudFogColor: TColorVector4b read FCloudFogColor write FCloudFogColor; // ?
    property Fog: TColorVector4b read FFog write FFog; // ?
    property FogDepthFactor: Single read FFogDepthFactor write FFogDepthFactor; // ?
    property FogEnd: Word read FFogEnd write FFogEnd; // ?
    property FogExpDepthFactor: Single read FFogExpDepthFactor write FFogExpDepthFactor; // ?
    property FogMode: Byte read FFogMode write FFogMode; // ?
    property FogStart: Word read FFogStart write FFogStart; // ?
    property HFogMode: Byte read FHFogMode write FHFogMode; // ?
    property HFogStart: Word read FHFogStart write FHFogStart; // ?
    property LSAmbient: TColorVector4b read FLSAmbient write FLSAmbient; // ?
    property LSDiffuse: TColorVector4b read FLSDiffuse write FLSDiffuse; // ?
    property LSSpecular: TColorVector4b read FLSSpecular write FLSSpecular; // ?
    property MoonAmbient: TColorVector4b read FMoonAmbient write FMoonAmbient; // ?
    property MoonDiffuse: TColorVector4b read FMoonDiffuse write FMoonDiffuse; // ?
    property MoonSpecular: TColorVector4b read FMoonSpecular write FMoonSpecular; // ?
    property Name: string read FName write FName; // ?
    property ShadowBlendingDiffuse: TColorVector4b read FShadowBlendingDiffuse write FShadowBlendingDiffuse; // ?
    property SkyDomeHorizon: TColorVector4b read FSkyDomeHorizon write FSkyDomeHorizon; // ?
    property SkyDomeTop: TColorVector4b read FSkyDomeTop write FSkyDomeTop; // ?
    property SpaceHeightScale: Single read FSpaceHeightScale write FSpaceHeightScale; // ?
  end;

  { InstanceSize 12 }
  TXStaticColorTables = class(TObject)
  public
    FTables: TPersistentObjectList; // +4
    FFileName: string; // +8
    destructor Destroy; override; // @0059AE64
    constructor Create; // @0059AE20
    procedure PrepareData; // @0059AE98
    procedure LoadFromStruct(Struct: TOSWParserStruct); // @0059AEC4
    procedure SaveToStruct(AParserStruct: TOSWParserStruct); // @0059AF08
    procedure Clear; // @0059AF58
    function Get(Index: Integer): TXColorTableItem; // @0059AF64
    function Add: TXColorTableItem; // @0059AF70
    function Count: Integer; // @0059AF98
    procedure Delete(Index: Integer); // @0059AFA0
    function GetIndexByName(const AName: string): Integer; // @0059AFAC
    property IndexByName[const AName: string]: Integer read GetIndexByName; // ?
    property FileName: string read FFileName write FFileName; // ?
    property Tables: TPersistentObjectList read FTables write FTables; // ?
  end;

  { InstanceSize 104 }
  TXColorTable = class(TObject)
  public
    FName: string; // +4
    Items: array[0..23] of TXColorTableItem; // +8
    destructor Destroy; override; // @0059B040
    constructor Create; // @0059AFF8
    procedure PrepareData; // @0059B074
    function GetColorTableItem(Hour: Integer): TXColorTableItem; // @0059CB80
    procedure LoadFromFile(const S: string); // @0059CB98
    procedure SaveToFile(const S: string); // @0059D778
    property ColorTableItem[Hour: Integer]: TXColorTableItem read GetColorTableItem; // ?
    property Name: string read FName write FName; // ?
  end;

  { InstanceSize 72 }
  TXColorTableInterface = class(TObject)
  public
    ColorTables: array[0..11] of TXColorTable; // +4
    FDateTimeManager: TXDateTimeManager; // +34
    FStaticTables: TXStaticColorTables; // +38
    FLightPatterns: TXLightPatterns; // +3C
    FCurrTableInd: Integer; // +40
    FFileName: string; // +44
    destructor Destroy; override; // @0059D870
    constructor Create; // @0059D80C
    procedure PrepareData; // @0059D8B0
    procedure SetDateTimeManager(ADateTimeManager: TXDateTimeManager); // @0059D8D0
    function GetColorTable(Index: Integer): TXColorTable; // @0059D8D4
    function ColorLerp(const AValue, AValue2: TColorVector4b; Value: Single): TVector; // @0059D8EC
    procedure SetCurrTableInd(P0: Integer); // @0059D9F8
    function GetCurrTable: TXColorTableItem; // @0059DA20
    function GetCurrTableName: string; // @0059DA4C
    procedure SetCurrTableName(const Value: string); // @0059DA88
    function GetSkyDomeTop: TVector; // @0059DAA4
    function GetSkyDomeHorizon: TVector; // @0059DC4C
    function GetFog: TVector; // @0059DDF4
    function GetAmbient: TVector; // @0059DF9C
    function GetCloudFogColor: TVector; // @0059E144
    function GetCloudColor: TVector; // @0059E2EC
    function GetlsAmbient: TVector; // @0059E494
    function GetlsDiffuse: TVector; // @0059E630
    function GetlsSpecular: TVector; // @0059E7D8
    function GetMoonAmbient: TVector; // @0059E974
    function GetMoonDiffuse: TVector; // @0059EB10
    function GetMoonSpecular: TVector; // @0059ECB8
    function GetShadowBlendingDiffuse: TVector; // @0059EE54
    function GetFogStart: Single; // @0059EFFC
    function GetFogEnd: Single; // @0059F1CC
    function GetFogMode: TFogMode; // @0059F39C
    function GethFogStart: Single; // @0059F454
    function GethFogMode: TFogMode; // @0059F624
    function GetFogDepthFactor: Single; // @0059F6DC
    function GetFogExpDepthFactor: Single; // @0059F848
    function GetFogBack: TVector; // @0059F9B4
    function GetCloudFogBackColor: TVector; // @0059FB5C
    function GetSpaceHeightScale: Single; // @0059FD04
    procedure LoadFromFile(const AFileName: string); // @0059FE70
    procedure LoadFromStream(Stream: TStream); // @0059FEDC
    procedure SaveToFile(const S: string); // @0059FFE8
    procedure SaveToStream(Stream: TStream); // @005A0038
    function GetBlendToPattern: TXLightPattern; // @005A0144
    function GetBlendFog(const V: TVector): TVector; // @005A0158
    function GetBlendFogBack(const V: TVector): TVector; // @005A0248
    function GetDirectFog: TVector; // @005A0338
    function GetDirectFogBack: TVector; // @005A0408
    property ColorTable[Index: Integer]: TXColorTable read GetColorTable; // ?
    property CurrTable: TXColorTableItem read GetCurrTable; // ?
    property CurrTableName: string read GetCurrTableName write SetCurrTableName;
    property SkyDomeTop: TVector read GetSkyDomeTop; // ?
    property SkyDomeHorizon: TVector read GetSkyDomeHorizon; // ?
    property Fog: TVector read GetFog; // ?
    property Ambient: TVector read GetAmbient; // ?
    property CloudFogColor: TVector read GetCloudFogColor; // ?
    property CloudColor: TVector read GetCloudColor; // ?
    property lsAmbient: TVector read GetlsAmbient; // ?
    property lsDiffuse: TVector read GetlsDiffuse; // ?
    property lsSpecular: TVector read GetlsSpecular; // ?
    property MoonAmbient: TVector read GetMoonAmbient; // ?
    property MoonDiffuse: TVector read GetMoonDiffuse; // ?
    property MoonSpecular: TVector read GetMoonSpecular; // ?
    property ShadowBlendingDiffuse: TVector read GetShadowBlendingDiffuse; // ?
    property FogStart: Single read GetFogStart; // ?
    property FogEnd: Single read GetFogEnd; // ?
    property FogMode: TFogMode read GetFogMode; // ?
    property hFogStart: Single read GethFogStart; // ?
    property hFogMode: TFogMode read GethFogMode; // ?
    property FogDepthFactor: Single read GetFogDepthFactor; // ?
    property FogExpDepthFactor: Single read GetFogExpDepthFactor; // ?
    property FogBack: TVector read GetFogBack; // ?
    property CloudFogBackColor: TVector read GetCloudFogBackColor; // ?
    property SpaceHeightScale: Single read GetSpaceHeightScale; // ?
    property BlendToPattern: TXLightPattern read GetBlendToPattern; // ?
    property BlendFog[const V: TVector]: TVector read GetBlendFog; // ?
    property BlendFogBack[const V: TVector]: TVector read GetBlendFogBack; // ?
    property DirectFog: TVector read GetDirectFog; // ?
    property DirectFogBack: TVector read GetDirectFogBack; // ?
    property CurrTableInd: Integer read FCurrTableInd write SetCurrTableInd;
    property DateTimeManager: TXDateTimeManager read FDateTimeManager write SetDateTimeManager;
    property FileName: string read FFileName write FFileName; // ?
    property LightPatterns: TXLightPatterns read FLightPatterns write FLightPatterns;
    property StaticTables: TXStaticColorTables read FStaticTables write FStaticTables; // ?
  end;

function VectorFill(AValue, AValue2, AValue3, AValue4: Byte): TColorVector4b; // @00599550
function VectorAsString(const AValue: TColorVector4b): string; // @0059956C
function VectorAsString2(const AValue: TColorVector4b): string; // @0059962C
function Cv4bTOCv(const AValue: TColorVector4b): TVector; // @005996D8
function CvTOCv4b(const V: TVector): TColorVector4b; // @00599744

implementation

uses
  OSWGeometry, OSWUtils, OSWApplicationFileIO;


function VectorFill(AValue, AValue2, AValue3, AValue4: Byte): TColorVector4b; {@00599550}
begin
end;

function VectorAsString(const AValue: TColorVector4b): string;
begin
  Result := IntToStr(AValue[0]) + ',' + IntToStr(AValue[1]) + ',' + IntToStr(AValue[2]) + ',' + IntToStr(AValue[3]) + ', ';
end;

function VectorAsString2(const AValue: TColorVector4b): string;
begin
  Result := IntToStr(AValue[0]) + ',' + IntToStr(AValue[1]) + ',' + IntToStr(AValue[2]) + ',' + IntToStr(AValue[3]);
end;

function Cv4bTOCv(const AValue: TColorVector4b): TVector; {@005996D8}
begin
end;

function CvTOCv4b(const V: TVector): TColorVector4b;
begin
  Result[0] := Round(V[0] * 255);
  Result[1] := Round(V[1] * 255);
  Result[2] := Round(V[2] * 255);
  Result[3] := Round(V[3] * 255);
end;

procedure TXColorTableItem.PrepareData; {@005997B4}
begin
end;

procedure TXColorTableItem.Fill(P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, P15, P16, P17, P18, P19, P20, P21, P22, P23, P24, P25, P26, P27, P28, P29, P30, P31, P32, P33, P34, P35, P36, P37, P38, P39, P40, P41, P42, P43, P44, P45, P46, P47, P48, P49, P50, P51, P52: Byte; P53, P54: Word; P55: Byte; P56: Word; P57: Byte; P58: Single; P59, P60, P61, P62, P63, P64, P65, P66: Byte; P67, P68: Single); {@00599900}
begin
end;

function TXColorTableItem.AsString: string;
begin
  Result := VectorAsString(FSkyDomeHorizon) +
    VectorAsString(FSkyDomeTop) +
    VectorAsString(FFog) +
    VectorAsString(FAmbient) +
    VectorAsString(FCloudFogColor) +
    VectorAsString(FCloudColor) +
    VectorAsString(FLSAmbient) +
    VectorAsString(FLSDiffuse) +
    VectorAsString(FLSSpecular) +
    VectorAsString(FMoonAmbient) +
    VectorAsString(FMoonDiffuse) +
    VectorAsString(FMoonSpecular) +
    VectorAsString(FShadowBlendingDiffuse) +
    IntToStr(FFogStart) + ', ' + IntToStr(FFogEnd) + ', ' + IntToStr(FFogMode) + ', ' +
    IntToStr(FHFogStart) + ', ' + IntToStr(FHFogMode) + ', ' + FloatToStrDot(FFogDepthFactor) + ', ' +
    VectorAsString(FFogBack) + VectorAsString(FCloudFogBackColor) +
    FloatToStrDot(FSpaceHeightScale) + ', ' + FloatToStrDot(FFogExpDepthFactor);
end;

procedure TXColorTableItem.LoadFromStruct(AParserStruct: TOSWParserStruct); {@00599CD8}
begin
end;

procedure TXColorTableItem.SaveToStruct(AParserStruct: TOSWParserStruct);
begin
  if AParserStruct <> nil then
  begin
    AParserStruct.WriteAsString('Name', FName);
    AParserStruct.WriteAsString('SkyDomeHorizon', VectorAsString2(FSkyDomeHorizon));
    AParserStruct.WriteAsString('SkyDomeTop', VectorAsString2(FSkyDomeTop));
    AParserStruct.WriteAsString('Fog', VectorAsString2(FFog));
    AParserStruct.WriteAsString('Ambient', VectorAsString2(FAmbient));
    AParserStruct.WriteAsString('CloudFogColor', VectorAsString2(FCloudFogColor));
    AParserStruct.WriteAsString('CloudColor', VectorAsString2(FCloudColor));
    AParserStruct.WriteAsString('LSAmbient', VectorAsString2(FLSAmbient));
    AParserStruct.WriteAsString('LSDiffuse', VectorAsString2(FLSDiffuse));
    AParserStruct.WriteAsString('LSSpecular', VectorAsString2(FLSSpecular));
    AParserStruct.WriteAsString('MoonAmbient', VectorAsString2(FMoonAmbient));
    AParserStruct.WriteAsString('MoonDiffuse', VectorAsString2(FMoonDiffuse));
    AParserStruct.WriteAsString('MoonSpecular', VectorAsString2(FMoonSpecular));
    AParserStruct.WriteAsString('ShadowBlendingDiffuse', VectorAsString2(FShadowBlendingDiffuse));
    AParserStruct.WriteAsWord('FogStart', FFogStart);
    AParserStruct.WriteAsWord('FogEnd', FFogEnd);
    AParserStruct.WriteAsInteger('FogMode', FFogMode);
    AParserStruct.WriteAsWord('HFogStart', FHFogStart);
    AParserStruct.WriteAsInteger('HFogMode', FHFogMode);
    AParserStruct.WriteAsSingle('FogDepthFactor', FFogDepthFactor);
    AParserStruct.WriteAsString('FogBack', VectorAsString2(FFogBack));
    AParserStruct.WriteAsString('CloudFogBackColor', VectorAsString2(FCloudFogBackColor));
    AParserStruct.WriteAsSingle('SpaceHeightScale', FSpaceHeightScale);
    AParserStruct.WriteAsSingle('FogExpDepthFactor', FFogExpDepthFactor);
  end;
end;

constructor TXStaticColorTables.Create; {@0059AE20}
begin
end;

destructor TXStaticColorTables.Destroy; {@0059AE64}
begin
end;

procedure TXStaticColorTables.PrepareData; {@0059AE98}
begin
end;

procedure TXStaticColorTables.LoadFromStruct(Struct: TOSWParserStruct); {@0059AEC4}
begin
end;

procedure TXStaticColorTables.SaveToStruct(AParserStruct: TOSWParserStruct);
var
  I: Integer;
begin
  if AParserStruct <> nil then
    for I := 0 to Count - 1 do
      Get(I).SaveToStruct(AParserStruct.AddChild('*'));
end;

procedure TXStaticColorTables.Clear; {@0059AF58}
begin
end;

function TXStaticColorTables.Get(Index: Integer): TXColorTableItem; {@0059AF64}
begin
end;

function TXStaticColorTables.Add: TXColorTableItem; {@0059AF70}
begin
end;

function TXStaticColorTables.Count: Integer; {@0059AF98}
begin
end;

procedure TXStaticColorTables.Delete(Index: Integer);
begin
  FTables.DeleteAndFree(Index);
end;

function TXStaticColorTables.GetIndexByName(const AName: string): Integer; {@0059AFAC}
begin
end;

constructor TXColorTable.Create; {@0059AFF8}
begin
end;

destructor TXColorTable.Destroy; {@0059B040}
begin
end;

procedure TXColorTable.PrepareData; {@0059B074}
begin
end;

function TXColorTable.GetColorTableItem(Hour: Integer): TXColorTableItem; {@0059CB80}
begin
end;

procedure TXColorTable.LoadFromFile(const S: string); {@0059CB98}
begin
end;

procedure TXColorTable.SaveToFile(const S: string);
var
  Lines: TStringList;
  I: Integer;
begin
  if S <> '' then
  begin
    Lines := TStringList.Create;
    Lines.Clear;
    for I := 0 to 23 do
      Lines.Add(ColorTableItem[I].AsString);
    Lines.SaveToFile(S);
    Lines.Free;
  end;
end;

constructor TXColorTableInterface.Create; {@0059D80C}
begin
end;

destructor TXColorTableInterface.Destroy; {@0059D870}
begin
end;

procedure TXColorTableInterface.PrepareData; {@0059D8B0}
begin
end;

procedure TXColorTableInterface.SetDateTimeManager(ADateTimeManager: TXDateTimeManager); {@0059D8D0}
begin
end;

function TXColorTableInterface.GetColorTable(Index: Integer): TXColorTable; {@0059D8D4}
begin
end;

function TXColorTableInterface.ColorLerp(const AValue, AValue2: TColorVector4b; Value: Single): TVector; {@0059D8EC}
begin
end;

procedure TXColorTableInterface.SetCurrTableInd(P0: Integer); {@0059D9F8}
begin
end;

function TXColorTableInterface.GetCurrTable: TXColorTableItem; {@0059DA20}
begin
end;

function TXColorTableInterface.GetCurrTableName: string; {@0059DA4C}
begin
end;

procedure TXColorTableInterface.SetCurrTableName(const Value: string); {@0059DA88}
begin
end;

function TXColorTableInterface.GetSkyDomeTop: TVector; {@0059DAA4}
begin
end;

function TXColorTableInterface.GetSkyDomeHorizon: TVector; {@0059DC4C}
begin
end;

function TXColorTableInterface.GetFog: TVector; {@0059DDF4}
begin
end;

function TXColorTableInterface.GetAmbient: TVector; {@0059DF9C}
begin
end;

function TXColorTableInterface.GetCloudFogColor: TVector; {@0059E144}
begin
end;

function TXColorTableInterface.GetCloudColor: TVector; {@0059E2EC}
begin
end;

function TXColorTableInterface.GetlsAmbient: TVector; {@0059E494}
begin
end;

function TXColorTableInterface.GetlsDiffuse: TVector; {@0059E630}
begin
end;

function TXColorTableInterface.GetlsSpecular: TVector; {@0059E7D8}
begin
end;

function TXColorTableInterface.GetMoonAmbient: TVector; {@0059E974}
begin
end;

function TXColorTableInterface.GetMoonDiffuse: TVector; {@0059EB10}
begin
end;

function TXColorTableInterface.GetMoonSpecular: TVector; {@0059ECB8}
begin
end;

function TXColorTableInterface.GetShadowBlendingDiffuse: TVector; {@0059EE54}
begin
end;

function TXColorTableInterface.GetFogStart: Single; {@0059EFFC}
begin
end;

function TXColorTableInterface.GetFogEnd: Single; {@0059F1CC}
begin
end;

function TXColorTableInterface.GetFogMode: TFogMode; {@0059F39C}
begin
end;

function TXColorTableInterface.GethFogStart: Single; {@0059F454}
begin
end;

function TXColorTableInterface.GethFogMode: TFogMode; {@0059F624}
begin
end;

function TXColorTableInterface.GetFogDepthFactor: Single; {@0059F6DC}
begin
end;

function TXColorTableInterface.GetFogExpDepthFactor: Single; {@0059F848}
begin
end;

function TXColorTableInterface.GetFogBack: TVector; {@0059F9B4}
begin
end;

function TXColorTableInterface.GetCloudFogBackColor: TVector; {@0059FB5C}
begin
end;

function TXColorTableInterface.GetSpaceHeightScale: Single; {@0059FD04}
begin
end;

procedure TXColorTableInterface.LoadFromFile(const AFileName: string); {@0059FE70}
begin
end;

procedure TXColorTableInterface.LoadFromStream(Stream: TStream); {@0059FEDC}
begin
end;

procedure TXColorTableInterface.SaveToFile(const S: string);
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

procedure TXColorTableInterface.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Section, Node: TOSWParserStruct;
  I: Integer;
  Name: string;
begin
  Parser := TOSWParserEx.Create;
  Section := Parser.AddSection(nil, '', '', '');
  Node := Section.AddChild('colortable');
  for I := 0 to 11 do
  begin
    Name := ColorTable[I].FName;
    Node.DoAsString(Name, IntToStr(I));
  end;
  Node := Section.AddChild('StaticTables');
  FStaticTables.SaveToStruct(Node);
  Parser.SaveToStream(Stream);
  Parser.Free;
end;

function TXColorTableInterface.GetBlendToPattern: TXLightPattern; {@005A0144}
begin
end;

function TXColorTableInterface.GetBlendFog(const V: TVector): TVector; {@005A0158}
begin
end;

function TXColorTableInterface.GetBlendFogBack(const V: TVector): TVector; {@005A0248}
begin
end;

function TXColorTableInterface.GetDirectFog: TVector; {@005A0338}
begin
end;

function TXColorTableInterface.GetDirectFogBack: TVector; {@005A0408}
begin
end;

end.
