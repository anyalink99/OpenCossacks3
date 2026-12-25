unit XSedimentInterface;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWVectorTypes, OSWMisc, OSWPersistentClasses, OSWVectorLists, OSWSerializer, OSWTexture, OSWScene,
  XMaterialLibraryInterface, XAir;

type
  TXParticleItem = class;
  TXParticleCollection = class;
  TXParticleCube = class;
  TXParticleCubeManager = class;
  TXBillboardType = (btNone, btBillboard, btYOnly);

  { InstanceSize 132 }
  TXParticleItem = class(TCollectionItem)
  public
    FName: string; // +C
    FLibMaterialName: string; // +10
    FHeight: Single; // +14
    FWidth: Single; // +18
    FAlphaChannel: Single; // +1C
    FNoZWrite: Boolean; // +20
    FMirrorU: Boolean; // +21
    FMirrorV: Boolean; // +22
    FWindInteraction: Boolean; // +23
    FWeatherInteraction: Boolean; // +24
    FRotation: Single; // +28
    FRotationSpeed: Single; // +2C
    FSpiralRotatingRadius: Single; // +30
    FSpiralRotatingSpeed: Single; // +34
    CreatingCubeStart: TAffineVector; // +38
    CreatingCubeEnd: TAffineVector; // +44
    MoveDirection: TAffineVector; // +50
    FBillboardType: TXBillboardType; // +5C
    FWeatherStart: Word; // +5E
    FWeatherEnd: Word; // +60
    FMonthStart: Word; // +62
    FMonthEnd: Word; // +64
    FSpeed: Single; // +68
    FCount: Integer; // +6C
    FCameraSpeedFactor: Single; // +70
    FPositions: TAffineVectorList; // +74
    CurrentDirection: TAffineVector; // +78
    procedure Assign(Source: TPersistent); override; // @005AB554
    constructor Create(Collection: TCollection); override; // @005AB4E0
    destructor Destroy; override; // @005AB524
    procedure PrepareData; // @005AB674
    procedure SetCount(Value: Integer); // @005AB76C
    function LoadFromStruct(Struct: TOSWParserStruct): Boolean; // @005AB770
    function SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; // @005ABD40
    property Name: string read FName write FName;
    property LibMaterialName: string read FLibMaterialName write FLibMaterialName;
    property Width: Single read FWidth write FWidth;
    property Height: Single read FHeight write FHeight;
    property AlphaChannel: Single read FAlphaChannel write FAlphaChannel;
    property NoZWrite: Boolean read FNoZWrite write FNoZWrite;
    property MirrorU: Boolean read FMirrorU write FMirrorU;
    property MirrorV: Boolean read FMirrorV write FMirrorV;
    property WindInteraction: Boolean read FWindInteraction write FWindInteraction;
    property WeatherInteraction: Boolean read FWeatherInteraction write FWeatherInteraction;
    property Rotation: Single read FRotation write FRotation;
    property RotationSpeed: Single read FRotationSpeed write FRotationSpeed;
    property SpiralRotatingRadius: Single read FSpiralRotatingRadius write FSpiralRotatingRadius;
    property SpiralRotatingSpeed: Single read FSpiralRotatingSpeed write FSpiralRotatingSpeed;
    property BillboardType: TXBillboardType read FBillboardType write FBillboardType;
    property WeatherStart: Word read FWeatherStart write FWeatherStart;
    property WeatherEnd: Word read FWeatherEnd write FWeatherEnd;
    property MonthStart: Word read FMonthStart write FMonthStart;
    property MonthEnd: Word read FMonthEnd write FMonthEnd;
    property Speed: Single read FSpeed write FSpeed;
    property Count: Integer read FCount write SetCount;
    property CameraSpeedFactor: Single read FCameraSpeedFactor write FCameraSpeedFactor;
    property Positions: TAffineVectorList read FPositions;
  end;

  { InstanceSize 28 }
  TXParticleCollection = class(TCollection)
  public
    FFileName: string; // +18
    constructor Create; // @005AC1D0
    function AddParticleItem: TXParticleItem; // @005AC20C
    procedure DeleteParticleItem(AValue: Word); // @005AC224
    function GetParticleItem(Index: Integer): TXParticleItem; // @005AC230
    procedure LoadFromFile(const S: string); // @005AC258
    procedure LoadFromStream(Stream: TStream); // @005AC2C4
    procedure SaveToFile(const S: string); // @005AC324
    procedure SaveToStream(Stream: TStream); // @005AC374
    property FileName: string read FFileName;
    property ParticleItem[Index: Integer]: TXParticleItem read GetParticleItem; // ?
  end;

  { InstanceSize 232 }
  TXParticleCube = class(TOSWBaseSceneObject)
  public
    FName: string; // +A0
    FActive: Boolean; // +A4
    FWidth: Single; // +A8
    FHeight: Single; // +AC
    FDepth: Single; // +B0
    FAutoOffsetFromCamera: Boolean; // +B4
    FParticleCollection: TXParticleCollection; // +B8
    FParticleCubeManager: TXParticleCubeManager; // +BC
    FVectors: TAffineVectorList; // +C0
    FTotalTime: Double; // +C8
    PrevCameraPos: TAffineVector; // +D0
    CameraPos: TAffineVector; // +DC
    constructor Create(AOwner: TComponent); override; // @005AC3D8
    procedure DoProgress(const ProgressTime: TProgressTimes); override; // @005ACF0C
    procedure DoRender(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override; // @005AC4F8
    destructor Destroy; override; // @005AC438
    procedure PrepareData; // @005AC478
    function LoadFromStruct(Struct: TOSWParserStruct): Boolean; // @005AD658
    function SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; // @005AD88C
    property Name: string read FName write FName;
    property Active: Boolean read FActive write FActive;
    property Width: Single read FWidth write FWidth;
    property Height: Single read FHeight write FHeight;
    property Depth: Single read FDepth write FDepth;
    property AutoOffsetFromCamera: Boolean read FAutoOffsetFromCamera write FAutoOffsetFromCamera;
    property ParticleCollection: TXParticleCollection read FParticleCollection write FParticleCollection;
    property ParticleCubeManager: TXParticleCubeManager read FParticleCubeManager write FParticleCubeManager;
    property TotalTime: Double read FTotalTime write FTotalTime; // ?
    property Vectors: TAffineVectorList read FVectors write FVectors; // ?
  end;

  { InstanceSize 32 }
  TXParticleCubeManager = class(TObject)
  public
    FAir: TXAir; // +4
    FVisible: Boolean; // +8
    FFileName: string; // +C
    FReserved10: Cardinal; // +10
    FCubes: TPersistentObjectList; // +14
    FMaterialLibraryInterface: TXMaterialLibraryInterface; // +18
    FMaterialLibraryFileName: string; // +1C
    destructor Destroy; override; // @005ADACC
    constructor Create; // @005ADA7C
    procedure DoRender(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); // @005ADB04
    procedure DoProgress(const ProgressTime: TProgressTimes); // @005ADB5C
    procedure Clear; // @005ADB8C
    function AddParticleCube(ABaseSceneObject: TOSWBaseSceneObject): TXParticleCube; // @005ADBA4
    procedure DeleteParticleCube(Index: Integer); // @005ADBD4
    function GetParticleCube(Index: Integer): TXParticleCube; overload; // @005ADBE0
    function GetParticleCubeProp(Index: Integer): TXParticleCube; // @005ADBF4
    function IndexOf(Name: string): Integer; // @005ADC08
    function GetParticleCube(Name: string): TXParticleCube; overload; // @005ADC8C
    function GetParticleCubeCount: Integer; // @005ADD18
    procedure LoadFromFile(const FileName: string); // @005ADD20
    procedure LoadFromStream(Stream: TStream); // @005ADD8C
    procedure SaveToFile(const S: string); // @005ADDEC
    procedure SaveToStream(Stream: TStream); // @005ADE3C
    property ParticleCubeProp[Index: Integer]: TXParticleCube read GetParticleCubeProp; // ?
    property ParticleCubeCount: Integer read GetParticleCubeCount; // ?
    property Air: TXAir read FAir write FAir; // ?
    property Cubes: TPersistentObjectList read FCubes write FCubes; // ?
    property FileName: string read FFileName write FFileName; // ?
    property MaterialLibraryFileName: string read FMaterialLibraryFileName write FMaterialLibraryFileName; // ?
    property MaterialLibraryInterface: TXMaterialLibraryInterface read FMaterialLibraryInterface write FMaterialLibraryInterface;
    property Reserved10: Cardinal read FReserved10 write FReserved10; // ?
    property Visible: Boolean read FVisible write FVisible; // ?
  end;


implementation

uses
  OSWGeometry, OSWApplicationFileIO;


constructor TXParticleItem.Create(Collection: TCollection); {@005AB4E0}
begin
end;

destructor TXParticleItem.Destroy; {@005AB524}
begin
end;

procedure TXParticleItem.Assign(Source: TPersistent); {@005AB554}
begin
end;

procedure TXParticleItem.PrepareData; {@005AB674}
begin
end;

procedure TXParticleItem.SetCount(Value: Integer); {@005AB76C}
begin
end;

function TXParticleItem.LoadFromStruct(Struct: TOSWParserStruct): Boolean; {@005AB770}
begin
end;

function TXParticleItem.SaveToStruct(AParserStruct: TOSWParserStruct): Boolean;
var
  I: Integer;
  S: string;
  V: TVector;
begin
  Result := False;
  if AParserStruct <> nil then
  begin
    AParserStruct.DoAsString(FName, 'Name');
    AParserStruct.DoAsString(FLibMaterialName, 'LibMaterialName');
    AParserStruct.DoAsSingle(FHeight, 'Height');
    AParserStruct.DoAsSingle(FWidth, 'Width');
    AParserStruct.DoAsSingle(FAlphaChannel, 'AlphaChannel');
    AParserStruct.DoAsBoolean(FNoZWrite, 'NoZWrite');
    AParserStruct.DoAsBoolean(FMirrorU, 'Mirroru');
    AParserStruct.DoAsBoolean(FMirrorV, 'Mirrorv');
    AParserStruct.DoAsBoolean(FWindInteraction, 'WindInteraction');
    AParserStruct.DoAsBoolean(FWeatherInteraction, 'WeatherInteraction');
    AParserStruct.DoAsSingle(FRotation, 'Rotation');
    AParserStruct.DoAsSingle(FRotationSpeed, 'RotationSpeed');
    AParserStruct.DoAsSingle(FSpiralRotatingRadius, 'SpiralRotatingRadius');
    AParserStruct.DoAsSingle(FSpiralRotatingSpeed, 'SpiralRotatingSpeed');
    if FBillboardType = btNone then
      S := 'btNone'
    else if FBillboardType = btYOnly then
      S := 'btYOnly'
    else if FBillboardType = btBillboard then
      S := 'btBillboard';
    AParserStruct.DoAsString(S, 'BillboardType');
    V := VectorMake(CreatingCubeStart, 0);
    AParserStruct.DoAsVector(V, 'CreatingCubeStart', 3);
    V := VectorMake(CreatingCubeEnd, 0);
    AParserStruct.DoAsVector(V, 'CreatingCubeEnd', 3);
    V := VectorMake(MoveDirection, 0);
    AParserStruct.DoAsVector(V, 'MoveDirection', 3);
    AParserStruct.DoAsWord(FWeatherStart, 'WeatherStart');
    AParserStruct.DoAsWord(FWeatherEnd, 'WeatherEnd');
    AParserStruct.DoAsWord(FMonthStart, 'MonthStart');
    AParserStruct.DoAsWord(FMonthEnd, 'MonthEnd');
    AParserStruct.DoAsSingle(FSpeed, 'Speed');
    I := FCount;
    AParserStruct.DoAsInteger(I, 'Count');
    AParserStruct.DoAsSingle(FCameraSpeedFactor, 'CameraSpeedFactor');
    Result := True;
  end;
end;

constructor TXParticleCollection.Create; {@005AC1D0}
begin
end;

function TXParticleCollection.AddParticleItem: TXParticleItem; {@005AC20C}
begin
end;

procedure TXParticleCollection.DeleteParticleItem(AValue: Word);
begin
  Delete(AValue);
end;

function TXParticleCollection.GetParticleItem(Index: Integer): TXParticleItem; {@005AC230}
begin
end;

procedure TXParticleCollection.LoadFromFile(const S: string); {@005AC258}
begin
end;

procedure TXParticleCollection.LoadFromStream(Stream: TStream); {@005AC2C4}
begin
end;

procedure TXParticleCollection.SaveToFile(const S: string);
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

procedure TXParticleCollection.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  I: Integer;
begin
  Parser := TOSWParserEx.Create;
  for I := 0 to Count - 1 do
    ParticleItem[I].SaveToStruct(Parser.AddSection(nil, '', '', ''));
  Parser.SaveToStream(Stream);
  Parser.Free;
end;

constructor TXParticleCube.Create(AOwner: TComponent); {@005AC3D8}
begin
end;

destructor TXParticleCube.Destroy; {@005AC438}
begin
end;

procedure TXParticleCube.PrepareData; {@005AC478}
begin
end;

procedure TXParticleCube.DoRender(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); {@005AC4F8}
begin
end;

procedure TXParticleCube.DoProgress(const ProgressTime: TProgressTimes); {@005ACF0C}
begin
end;

function TXParticleCube.LoadFromStruct(Struct: TOSWParserStruct): Boolean; {@005AD658}
begin
end;

function TXParticleCube.SaveToStruct(AParserStruct: TOSWParserStruct): Boolean;
var
  B: Boolean;
  F: Single;
  S: string;
  V: TVector;
begin
  Result := False;
  if AParserStruct <> nil then
  begin
    AParserStruct.DoAsString(FName, 'Name');
    B := FVisible;
    AParserStruct.DoAsBoolean(B, 'Visible');
    B := FActive;
    AParserStruct.DoAsBoolean(B, 'Active');
    F := FWidth;
    AParserStruct.DoAsSingle(F, 'Width');
    F := FHeight;
    AParserStruct.DoAsSingle(FHeight, 'Height');
    F := FDepth;
    AParserStruct.DoAsSingle(FDepth, 'Depth');
    SetVector(V, Position.FCoords);
    AParserStruct.DoAsVector(V, 'Position', 3);
    B := FAutoOffsetFromCamera;
    AParserStruct.DoAsBoolean(B, 'AutoOffsetFromCamera');
    S := FParticleCollection.FileName;
    AParserStruct.DoAsString(S, 'ParticleCollectionFileName');
    Result := True;
  end;
end;

constructor TXParticleCubeManager.Create; {@005ADA7C}
begin
end;

destructor TXParticleCubeManager.Destroy; {@005ADACC}
begin
end;

procedure TXParticleCubeManager.DoRender(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); {@005ADB04}
begin
end;

procedure TXParticleCubeManager.DoProgress(const ProgressTime: TProgressTimes); {@005ADB5C}
begin
end;

procedure TXParticleCubeManager.Clear; {@005ADB8C}
begin
end;

function TXParticleCubeManager.AddParticleCube(ABaseSceneObject: TOSWBaseSceneObject): TXParticleCube; {@005ADBA4}
begin
end;

procedure TXParticleCubeManager.DeleteParticleCube(Index: Integer);
begin
  FCubes.Delete(Index);
end;

function TXParticleCubeManager.GetParticleCube(Index: Integer): TXParticleCube; {@005ADBE0}
begin
end;

function TXParticleCubeManager.GetParticleCubeProp(Index: Integer): TXParticleCube; {@005ADBF4}
begin
end;

function TXParticleCubeManager.IndexOf(Name: string): Integer; {@005ADC08}
begin
end;

function TXParticleCubeManager.GetParticleCube(Name: string): TXParticleCube; {@005ADC8C}
begin
end;

function TXParticleCubeManager.GetParticleCubeCount: Integer; {@005ADD18}
begin
end;

procedure TXParticleCubeManager.LoadFromFile(const FileName: string); {@005ADD20}
begin
end;

procedure TXParticleCubeManager.LoadFromStream(Stream: TStream); {@005ADD8C}
begin
end;

procedure TXParticleCubeManager.SaveToFile(const S: string);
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

procedure TXParticleCubeManager.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  I: Integer;
begin
  Parser := TOSWParserEx.Create;
  for I := 0 to ParticleCubeCount - 1 do
    ParticleCubeProp[I].SaveToStruct(Parser.AddSection(nil, '', '', ''));
  Parser.SaveToStream(Stream);
  Parser.Free;
end;

end.
