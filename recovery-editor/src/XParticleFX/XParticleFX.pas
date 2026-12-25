unit XParticleFX;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWMisc, OSWSerializer, OSWTexture, OSWScene, OSWCadencer, OSWAnimatedSprite, OSWAtmosphere, OSWFireFX,
  OSWParticleFX, OSWFountainFX, OSWSpriteFX, OSWThorFX, OSWTrail, XMaterialLibraryInterface, XTracerFX,
  OSWVectorTypes;

type
  TXPFXItem = class;
  TXPFXCollection = class;
  TXPFXLibSource = class;
  TXPFXSourceLibrary = class;
  TXRayCastFunction = procedure(const x: Single; const z: Single; var y: Single) of object;
  TXPFXType = (pfxNone, pfxPerlin, pfxFire, pfxTracer, pfxThor, pfxFountain, pfxTrail, pfxAtmosphere, pfxSprite, pfxAnimatedSprite);

  { InstanceSize 20 }
  TXPFXItem = class(TCollectionItem)
  public
    FName: string; // +C
    FManager: TOSWCadenceAbleComponent; // +10
    procedure Assign(Source: TPersistent); override; // @008D0268
    constructor Create(Collection: TCollection); override; // @008D0168
    destructor Destroy; override; // @008D0228
    function GetPFXType: TXPFXType; // @008CFA88
    procedure SetPFXType(Value: TXPFXType); // @008CFB58
    function GetCadencer: TOSWCadencer; // @008CFF14
    procedure SetCadencer(Value: TOSWCadencer); // @008CFF20
    function GetPerlinFXRenderer: TOSWParticleFXRenderer; // @008D0000
    procedure SetPerlinFXRenderer(Value: TOSWParticleFXRenderer); // @008D0008
    function GetFireFXRenderer: TOSWFireFXRenderer; // @008D0028
    procedure SetFireFXRenderer(Value: TOSWFireFXRenderer); // @008D0030
    function GetTracerFXRenderer: TXTracerFXRenderer; // @008D0050
    procedure SetTracerFXRenderer(Value: TXTracerFXRenderer); // @008D0058
    function GetThorFXRenderer: TOSWThorFXRenderer; // @008D0078
    procedure SetThorFXRenderer(Value: TOSWThorFXRenderer); // @008D0080
    function GetFountainFXRenderer: TOSWFountainFXRenderer; // @008D00A0
    procedure SetFountainFXRenderer(Value: TOSWFountainFXRenderer); // @008D00A8
    function GetTrailFXRenderer: TOSWTrailFXRenderer; // @008D00C8
    procedure SetTrailFXRenderer(Value: TOSWTrailFXRenderer); // @008D00D0
    function GetAtmosphereFXRenderer: TOSWAtmosphereFXRenderer; // @008D00F0
    procedure SetAtmosphereFXRenderer(Value: TOSWAtmosphereFXRenderer); // @008D00F8
    function GetSpriteFXRenderer: TOSWSpriteFXRenderer; // @008D0118
    procedure SetSpriteFXRenderer(Value: TOSWSpriteFXRenderer); // @008D0120
    function GetAnimatedSpriteFXRenderer: TOSWAnimatedSpriteFXRenderer; // @008D0140
    procedure SetAnimatedSpriteFXRenderer(Value: TOSWAnimatedSpriteFXRenderer); // @008D0148
    procedure Clean; // @008D0590
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; // @008D05A8
    function SaveToStruct(Node: TOSWParserStruct): Boolean; // @008D07EC
    function GetMaterialLibrary: TOSWMaterialLibrary; // @008D0928
    procedure SetMaterialLibrary(Value: TOSWMaterialLibrary); // @008D0934
    function GetRaycastFunction: TXRayCastFunction; // @008D09C8
    procedure SetRaycastFunction(Value: TXRayCastFunction); // @008D09D8
    procedure SetName(const Value: string); // @008D0A00
    property Name: string read FName write SetName;
    property Manager: TOSWCadenceAbleComponent read FManager;
    property PFXType: TXPFXType read GetPFXType write SetPFXType;
    property Cadencer: TOSWCadencer read GetCadencer write SetCadencer;
    property PerlinFXRenderer: TOSWParticleFXRenderer read GetPerlinFXRenderer write SetPerlinFXRenderer;
    property FireFXRenderer: TOSWFireFXRenderer read GetFireFXRenderer write SetFireFXRenderer;
    property TracerFXRenderer: TXTracerFXRenderer read GetTracerFXRenderer write SetTracerFXRenderer;
    property ThorFXRenderer: TOSWThorFXRenderer read GetThorFXRenderer write SetThorFXRenderer;
    property FountainFXRenderer: TOSWFountainFXRenderer read GetFountainFXRenderer write SetFountainFXRenderer;
    property TrailFXRenderer: TOSWTrailFXRenderer read GetTrailFXRenderer write SetTrailFXRenderer;
    property AtmosphereFXRenderer: TOSWAtmosphereFXRenderer read GetAtmosphereFXRenderer write SetAtmosphereFXRenderer;
    property SpriteFXRenderer: TOSWSpriteFXRenderer read GetSpriteFXRenderer write SetSpriteFXRenderer;
    property AnimatedSpriteFXRenderer: TOSWAnimatedSpriteFXRenderer read GetAnimatedSpriteFXRenderer write SetAnimatedSpriteFXRenderer;
    property MaterialLibrary: TOSWMaterialLibrary read GetMaterialLibrary write SetMaterialLibrary;
    property RayCastFunction: TXRayCastFunction read GetRaycastFunction write SetRaycastFunction;
  end;

  { InstanceSize 80 }
  TXPFXCollection = class(TCollection)
  public
    FEnabled: Boolean; // +18
    FCadencer: TOSWCadencer; // +1C
    FPerlinFXRenderer: TOSWParticleFXRenderer; // +20
    FFireFXRenderer: TOSWFireFXRenderer; // +24
    FTracerFXRenderer: TXTracerFXRenderer; // +28
    FThorFXRenderer: TOSWThorFXRenderer; // +2C
    FFountainFXRenderer: TOSWFountainFXRenderer; // +30
    FTrailFXRenderer: TOSWTrailFXRenderer; // +34
    FAtmosphereFXRenderer: TOSWAtmosphereFXRenderer; // +38
    FSpriteFXRenderer: TOSWSpriteFXRenderer; // +3C
    FAnimatedSpriteFXRenderer: TOSWAnimatedSpriteFXRenderer; // +40
    FMaterialInterface: TXMaterialLibraryInterface; // +44
    FRayCastFunction: TXRayCastFunction; // +48
    destructor Destroy; override; // @008D0EC4
    function GetItems(Index: Integer): TXPFXItem; // @008D0B0C
    function GetItemsByName(S: string): TXPFXItem; // @008D0B34
    function GetItemsByManager(ACadenceAbleComponent: TOSWCadenceAbleComponent): TXPFXItem; // @008D0BC0
    function GetCadencer: TOSWCadencer; // @008D0C08
    procedure SetCadencer(Value: TOSWCadencer); // @008D0C0C
    procedure SetPerlinFXRenderer(Value: TOSWParticleFXRenderer); // @008D0C44
    procedure SetFireFXRenderer(Value: TOSWFireFXRenderer); // @008D0C7C
    procedure SetTracerFXRenderer(Value: TXTracerFXRenderer); // @008D0CB4
    procedure SetThorFXRenderer(Value: TOSWThorFXRenderer); // @008D0CEC
    procedure SetFountainFXRenderer(Value: TOSWFountainFXRenderer); // @008D0D24
    procedure SetTrailFXRenderer(Value: TOSWTrailFXRenderer); // @008D0D5C
    procedure SetAtmosphereFXRenderer(Value: TOSWAtmosphereFXRenderer); // @008D0D94
    procedure SetSpriteFXRenderer(Value: TOSWSpriteFXRenderer); // @008D0DCC
    procedure SetAnimatedSpriteFXRenderer(Value: TOSWAnimatedSpriteFXRenderer); // @008D0E04
    constructor Create; // @008D0E3C
    function Add: TXPFXItem; // @008D0F9C
    function IsFireExist(const AName: string): Boolean; // @008D0FB4
    function IsTracerExist(const AName: string): Boolean; // @008D0FD4
    function IsThorExist(const AName: string): Boolean; // @008D0FF4
    function IsFountainExist(const AName: string): Boolean; // @008D1014
    function IsTrailExist(const AName: string): Boolean; // @008D1034
    function IsAtmosphereExist(const AName: string): Boolean; // @008D1054
    function IsSpriteExist(const AName: string): Boolean; // @008D1074
    function IsAnimatedSpriteExist(const AName: string): Boolean; // @008D1094
    function GetOrCreateEffect(A0: TOSWBaseSceneObject; const A1, A2: string): TOSWObjectEffect; // @008D10B4
    procedure DeleteEffect(Obj: TOSWBaseSceneObject; const ManagerName, Key: string); // @008D126C
    procedure Clean; // @008D13C8
    procedure SaveToFile(const S: string); // @008D13F4
    procedure SaveToStream(Stream: TStream); // @008D1454
    procedure LoadFromFile(const FileName: string); // @008D14C0
    procedure LoadFromStream(Stream: TStream); // @008D1520
    procedure SetMatLibraryInterface(Value: TXMaterialLibraryInterface); // @008D1580
    function GetMaterialLibrary: TOSWMaterialLibrary; // @008D15C0
    procedure SetRaycastFunction(Value: TXRayCastFunction); // @008D15D0
    procedure DoThorCalcPoint(Sender: TObject; PointNo: Integer; var Value, Value2, Value3: Single); // @008D161C
    procedure DoFountainCalcFloor(Sender: TObject; Particle: PParticle; var Height: Single); // @008D172C
    procedure DoSpriteEndTime(Sender: TObject); // @008D1770
    procedure DoAnimatedSpriteEndTime(Sender: TObject); // @008D17B8
    procedure DoAnimatedSpriteChangeFrame(Sender: TObject); // @008D1800
    procedure DoAnimatedSpriteEndFrame(Sender: TObject); // @008D1848
    procedure DoAnimatedSpriteStartFrame(Sender: TObject); // @008D1890
    property Cadencer: TOSWCadencer read GetCadencer write SetCadencer;
    property PerlinFXRenderer: TOSWParticleFXRenderer read FPerlinFXRenderer write SetPerlinFXRenderer;
    property FireFXRenderer: TOSWFireFXRenderer read FFireFXRenderer write SetFireFXRenderer;
    property TracerFXRenderer: TXTracerFXRenderer read FTracerFXRenderer write SetTracerFXRenderer;
    property ThorFXRenderer: TOSWThorFXRenderer read FThorFXRenderer write SetThorFXRenderer;
    property FountainFXRenderer: TOSWFountainFXRenderer read FFountainFXRenderer write SetFountainFXRenderer;
    property TrailFXRenderer: TOSWTrailFXRenderer read FTrailFXRenderer write SetTrailFXRenderer;
    property AtmosphereFXRenderer: TOSWAtmosphereFXRenderer read FAtmosphereFXRenderer write SetAtmosphereFXRenderer;
    property SpriteFXRenderer: TOSWSpriteFXRenderer read FSpriteFXRenderer write SetSpriteFXRenderer;
    property AnimatedSpriteFXRenderer: TOSWAnimatedSpriteFXRenderer read FAnimatedSpriteFXRenderer write SetAnimatedSpriteFXRenderer;
    property Enabled: Boolean read FEnabled write FEnabled;
    property MaterialInterface: TXMaterialLibraryInterface read FMaterialInterface write SetMatLibraryInterface;
    property MaterialLibrary: TOSWMaterialLibrary read GetMaterialLibrary;
    property RayCastFunction: TXRayCastFunction read FRayCastFunction write SetRaycastFunction;
    property Items[Index: Integer]: TXPFXItem read GetItems; default;
    property ItemsByName[S: string]: TXPFXItem read GetItemsByName; // ?
    property ItemsByManager[ACadenceAbleComponent: TOSWCadenceAbleComponent]: TXPFXItem read GetItemsByManager; // ?
    property MatLibraryInterface: TXMaterialLibraryInterface write SetMatLibraryInterface; // ?
  end;

  { InstanceSize 60 }
  TXPFXLibSource = class(TCollectionItem)
  public
    FLibSourceID: Integer; // +C
    FLibSourceName: string; // +10
    FLibManagerName: string; // +14
    FSourceData: TOSWSourcePFXEffect; // +18
    FFireData: TOSWBFireFX; // +1C
    FTracerData: TXTracerFX; // +20
    FThorData: TOSWBThorFX; // +24
    FFountainData: TOSWBFountainFX; // +28
    FTrailData: TOSWBTrailFX; // +2C
    FAtmosphereData: TOSWBAtmosphereFX; // +30
    FSpriteData: TOSWBSpriteFX; // +34
    FAnimatedSpriteData: TOSWBAnimatedSpriteFX; // +38
    procedure Assign(Source: TPersistent); override; // @008D1C58
    constructor Create(Collection: TCollection); override; // @008D1A4C
    destructor Destroy; override; // @008D1BD8
    procedure SetSourceData(Value: TOSWSourcePFXEffect); // @008D18D8
    procedure SetFireData(Value: TOSWBFireFX); // @008D18E8
    procedure SetTracerData(Value: TXTracerFX); // @008D18EC
    procedure SetThorData(Value: TOSWBThorFX); // @008D18F0
    procedure SetFountainData(Value: TOSWBFountainFX); // @008D1900
    procedure SetTrailData(Value: TOSWBTrailFX); // @008D1910
    procedure SetAtmosphereData(Value: TOSWBAtmosphereFX); // @008D1920
    procedure SetSpriteData(Value: TOSWBSpriteFX); // @008D1930
    procedure SetAnimatedSpriteData(Value: TOSWBAnimatedSpriteFX); // @008D1940
    function GetPFXItem: TXPFXItem; // @008D1950
    procedure SetPFXItem(Value: TXPFXItem); // @008D1960
    function GetLibManagerIndex: Integer; // @008D1984
    procedure SetLibManagerIndex(Value: Integer); // @008D1998
    procedure SetLibSourceName(const Value: string); // @008D19C8
    function SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; // @008D1CEC
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; // @008D1F54
    procedure SetupEffect(Effect: TOSWObjectEffect); // @008D21B0
    function GetOrCreateEffect(Obj: TOSWBaseSceneObject; const Key: string): TOSWObjectEffect; // @008D23A4
    function GetEffect(ABaseSceneObject: TOSWBaseSceneObject; const S: string): TOSWObjectEffect; // @008D24DC
    function IsPerlin: Boolean; // @008D25F0
    function IsFire: Boolean; // @008D2610
    function IsTracer: Boolean; // @008D2630
    function IsThor: Boolean; // @008D2650
    function IsFountain: Boolean; // @008D2670
    function IsTrail: Boolean; // @008D2690
    function IsAtmosphere: Boolean; // @008D26B0
    function IsSprite: Boolean; // @008D26D0
    function IsAnimatedSprite: Boolean; // @008D26F0
    procedure AssignData(AObjectEffect: TOSWObjectEffect); // @008D2710
    function GetEffectData: TOSWObjectEffect; // @008D29AC
    function GetEffectClass: TOSWObjectEffectClass; // @008D2A44
    property LibSourceID: Integer read FLibSourceID write FLibSourceID;
    property LibSourceName: string read FLibSourceName write SetLibSourceName;
    property LibManagerName: string read FLibManagerName write FLibManagerName;
    property LibManagerIndex: Integer read GetLibManagerIndex write SetLibManagerIndex;
    property SourceData: TOSWSourcePFXEffect read FSourceData;
    property FireData: TOSWBFireFX read FFireData;
    property TracerData: TXTracerFX read FTracerData;
    property ThorData: TOSWBThorFX read FThorData;
    property FountainData: TOSWBFountainFX read FFountainData;
    property TrailData: TOSWBTrailFX read FTrailData;
    property AtmosphereData: TOSWBAtmosphereFX read FAtmosphereData;
    property SpriteData: TOSWBSpriteFX read FSpriteData;
    property AnimatedSpriteData: TOSWBAnimatedSpriteFX read FAnimatedSpriteData;
    property PFXItem: TXPFXItem read GetPFXItem write SetPFXItem;
    property EffectData: TOSWObjectEffect read GetEffectData; // ?
    property EffectClass: TOSWObjectEffectClass read GetEffectClass; // ?
    property upEffect: TOSWObjectEffect write SetupEffect; // ?
  end;

  { InstanceSize 28 }
  TXPFXSourceLibrary = class(TCollection)
  public
    FPFXCollection: TXPFXCollection; // +18
    destructor Destroy; override; // @008D2B54
    function GetLibSource(Index: Integer): TXPFXLibSource; // @008D2A60
    procedure SetLibSourceByName(S: string; APFXLibSource: TXPFXLibSource); // @008D2A88
    constructor Create; // @008D2B14
    function Add: TXPFXLibSource; // @008D2BA8
    function GetOrCreateEffect(ABaseSceneObject: TOSWBaseSceneObject; const Index: Integer; const S: string): TOSWObjectEffect; // @008D2BC0
    procedure SaveToFile(const S: string); // @008D2BFC
    procedure SaveToStream(Stream: TStream); // @008D2C5C
    procedure LoadFromFile(const FileName: string); // @008D2CC8
    procedure LoadFromStream(Stream: TStream); // @008D2D28
    property PFXCollection: TXPFXCollection read FPFXCollection write FPFXCollection;
    property LibSource[Index: Integer]: TXPFXLibSource read GetLibSource; // ?
  end;

var
  ctXPFXType: array[TXPFXType] of string; // @00A2EB88


implementation

uses
  XMisc, OSWApplicationFileIO;


function TXPFXItem.GetPFXType: TXPFXType; {@008CFA88}
begin
end;

procedure TXPFXItem.SetPFXType(Value: TXPFXType); {@008CFB58}
begin
end;

function TXPFXItem.GetCadencer: TOSWCadencer; {@008CFF14}
begin
end;

procedure TXPFXItem.SetCadencer(Value: TOSWCadencer); {@008CFF20}
begin
end;

function TXPFXItem.GetPerlinFXRenderer: TOSWParticleFXRenderer; {@008D0000}
begin
end;

procedure TXPFXItem.SetPerlinFXRenderer(Value: TOSWParticleFXRenderer); {@008D0008}
begin
end;

function TXPFXItem.GetFireFXRenderer: TOSWFireFXRenderer; {@008D0028}
begin
end;

procedure TXPFXItem.SetFireFXRenderer(Value: TOSWFireFXRenderer); {@008D0030}
begin
end;

function TXPFXItem.GetTracerFXRenderer: TXTracerFXRenderer; {@008D0050}
begin
end;

procedure TXPFXItem.SetTracerFXRenderer(Value: TXTracerFXRenderer); {@008D0058}
begin
end;

function TXPFXItem.GetThorFXRenderer: TOSWThorFXRenderer; {@008D0078}
begin
end;

procedure TXPFXItem.SetThorFXRenderer(Value: TOSWThorFXRenderer); {@008D0080}
begin
end;

function TXPFXItem.GetFountainFXRenderer: TOSWFountainFXRenderer; {@008D00A0}
begin
end;

procedure TXPFXItem.SetFountainFXRenderer(Value: TOSWFountainFXRenderer); {@008D00A8}
begin
end;

function TXPFXItem.GetTrailFXRenderer: TOSWTrailFXRenderer; {@008D00C8}
begin
end;

procedure TXPFXItem.SetTrailFXRenderer(Value: TOSWTrailFXRenderer); {@008D00D0}
begin
end;

function TXPFXItem.GetAtmosphereFXRenderer: TOSWAtmosphereFXRenderer; {@008D00F0}
begin
end;

procedure TXPFXItem.SetAtmosphereFXRenderer(Value: TOSWAtmosphereFXRenderer); {@008D00F8}
begin
end;

function TXPFXItem.GetSpriteFXRenderer: TOSWSpriteFXRenderer; {@008D0118}
begin
end;

procedure TXPFXItem.SetSpriteFXRenderer(Value: TOSWSpriteFXRenderer); {@008D0120}
begin
end;

function TXPFXItem.GetAnimatedSpriteFXRenderer: TOSWAnimatedSpriteFXRenderer; {@008D0140}
begin
end;

procedure TXPFXItem.SetAnimatedSpriteFXRenderer(Value: TOSWAnimatedSpriteFXRenderer); {@008D0148}
begin
end;

constructor TXPFXItem.Create(Collection: TCollection); {@008D0168}
begin
end;

destructor TXPFXItem.Destroy; {@008D0228}
begin
end;

procedure TXPFXItem.Assign(Source: TPersistent); {@008D0268}
begin
end;

procedure TXPFXItem.Clean; {@008D0590}
begin
end;

function TXPFXItem.LoadFromStruct(Node: TOSWParserStruct): Boolean; {@008D05A8}
begin
end;

function TXPFXItem.SaveToStruct(Node: TOSWParserStruct): Boolean; {@008D07EC}
begin
end;

function TXPFXItem.GetMaterialLibrary: TOSWMaterialLibrary; {@008D0928}
begin
end;

procedure TXPFXItem.SetMaterialLibrary(Value: TOSWMaterialLibrary); {@008D0934}
begin
end;

function TXPFXItem.GetRaycastFunction: TXRayCastFunction; {@008D09C8}
begin
end;

procedure TXPFXItem.SetRaycastFunction(Value: TXRayCastFunction); {@008D09D8}
begin
end;

procedure TXPFXItem.SetName(const Value: string); {@008D0A00}
begin
end;

function TXPFXCollection.GetItems(Index: Integer): TXPFXItem; {@008D0B0C}
begin
end;

function TXPFXCollection.GetItemsByName(S: string): TXPFXItem; {@008D0B34}
begin
end;

function TXPFXCollection.GetItemsByManager(ACadenceAbleComponent: TOSWCadenceAbleComponent): TXPFXItem;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if Items[I].FManager = ACadenceAbleComponent then
    begin
      Result := Items[I];
      Break;
    end;
end;

function TXPFXCollection.GetCadencer: TOSWCadencer; {@008D0C08}
begin
end;

procedure TXPFXCollection.SetCadencer(Value: TOSWCadencer); {@008D0C0C}
begin
end;

procedure TXPFXCollection.SetPerlinFXRenderer(Value: TOSWParticleFXRenderer); {@008D0C44}
begin
end;

procedure TXPFXCollection.SetFireFXRenderer(Value: TOSWFireFXRenderer); {@008D0C7C}
begin
end;

procedure TXPFXCollection.SetTracerFXRenderer(Value: TXTracerFXRenderer); {@008D0CB4}
begin
end;

procedure TXPFXCollection.SetThorFXRenderer(Value: TOSWThorFXRenderer); {@008D0CEC}
begin
end;

procedure TXPFXCollection.SetFountainFXRenderer(Value: TOSWFountainFXRenderer); {@008D0D24}
begin
end;

procedure TXPFXCollection.SetTrailFXRenderer(Value: TOSWTrailFXRenderer); {@008D0D5C}
begin
end;

procedure TXPFXCollection.SetAtmosphereFXRenderer(Value: TOSWAtmosphereFXRenderer); {@008D0D94}
begin
end;

procedure TXPFXCollection.SetSpriteFXRenderer(Value: TOSWSpriteFXRenderer); {@008D0DCC}
begin
end;

procedure TXPFXCollection.SetAnimatedSpriteFXRenderer(Value: TOSWAnimatedSpriteFXRenderer); {@008D0E04}
begin
end;

constructor TXPFXCollection.Create; {@008D0E3C}
begin
end;

destructor TXPFXCollection.Destroy; {@008D0EC4}
begin
end;

function TXPFXCollection.Add: TXPFXItem; {@008D0F9C}
begin
end;

function TXPFXCollection.IsFireExist(const AName: string): Boolean; {@008D0FB4}
begin
end;

function TXPFXCollection.IsTracerExist(const AName: string): Boolean; {@008D0FD4}
begin
end;

function TXPFXCollection.IsThorExist(const AName: string): Boolean; {@008D0FF4}
begin
end;

function TXPFXCollection.IsFountainExist(const AName: string): Boolean; {@008D1014}
begin
end;

function TXPFXCollection.IsTrailExist(const AName: string): Boolean; {@008D1034}
begin
end;

function TXPFXCollection.IsAtmosphereExist(const AName: string): Boolean; {@008D1054}
begin
end;

function TXPFXCollection.IsSpriteExist(const AName: string): Boolean; {@008D1074}
begin
end;

function TXPFXCollection.IsAnimatedSpriteExist(const AName: string): Boolean; {@008D1094}
begin
end;

function TXPFXCollection.GetOrCreateEffect(A0: TOSWBaseSceneObject; const A1, A2: string): TOSWObjectEffect; {@008D10B4}
begin
end;

procedure TXPFXCollection.DeleteEffect(Obj: TOSWBaseSceneObject; const ManagerName, Key: string); {@008D126C}
begin
end;

procedure TXPFXCollection.Clean; {@008D13C8}
begin
end;

procedure TXPFXCollection.SaveToFile(const S: string);
var
  Stream: TStream;
begin
  if FileCreateValid(S) then
  begin
    Stream := CreateFileStream(S, fmCreate);
    try
      SaveToStream(Stream);
    finally
      Stream.Free;
    end;
  end;
end;

procedure TXPFXCollection.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  I: Integer;
begin
  if Stream <> nil then
  begin
    Parser := TOSWParserEx.Create;
    for I := 0 to Count - 1 do
      Items[I].SaveToStruct(Parser.AddSection(nil, '', '', ''));
    Parser.SaveToStream(Stream);
    Parser.Free;
  end;
end;

procedure TXPFXCollection.LoadFromFile(const FileName: string); {@008D14C0}
begin
end;

procedure TXPFXCollection.LoadFromStream(Stream: TStream); {@008D1520}
begin
end;

procedure TXPFXCollection.SetMatLibraryInterface(Value: TXMaterialLibraryInterface); {@008D1580}
begin
end;

function TXPFXCollection.GetMaterialLibrary: TOSWMaterialLibrary; {@008D15C0}
begin
end;

procedure TXPFXCollection.SetRaycastFunction(Value: TXRayCastFunction); {@008D15D0}
begin
end;

procedure TXPFXCollection.DoThorCalcPoint(Sender: TObject; PointNo: Integer; var Value, Value2, Value3: Single); {@008D161C}
begin
end;

procedure TXPFXCollection.DoFountainCalcFloor(Sender: TObject; Particle: PParticle; var Height: Single); {@008D172C}
begin
end;

procedure TXPFXCollection.DoSpriteEndTime(Sender: TObject); {@008D1770}
begin
end;

procedure TXPFXCollection.DoAnimatedSpriteEndTime(Sender: TObject); {@008D17B8}
begin
end;

procedure TXPFXCollection.DoAnimatedSpriteChangeFrame(Sender: TObject); {@008D1800}
begin
end;

procedure TXPFXCollection.DoAnimatedSpriteEndFrame(Sender: TObject); {@008D1848}
begin
end;

procedure TXPFXCollection.DoAnimatedSpriteStartFrame(Sender: TObject); {@008D1890}
begin
end;

procedure TXPFXLibSource.SetSourceData(Value: TOSWSourcePFXEffect); {@008D18D8}
begin
end;

procedure TXPFXLibSource.SetFireData(Value: TOSWBFireFX); {@008D18E8}
begin
end;

procedure TXPFXLibSource.SetTracerData(Value: TXTracerFX); {@008D18EC}
begin
end;

procedure TXPFXLibSource.SetThorData(Value: TOSWBThorFX); {@008D18F0}
begin
end;

procedure TXPFXLibSource.SetFountainData(Value: TOSWBFountainFX); {@008D1900}
begin
end;

procedure TXPFXLibSource.SetTrailData(Value: TOSWBTrailFX); {@008D1910}
begin
end;

procedure TXPFXLibSource.SetAtmosphereData(Value: TOSWBAtmosphereFX); {@008D1920}
begin
end;

procedure TXPFXLibSource.SetSpriteData(Value: TOSWBSpriteFX); {@008D1930}
begin
end;

procedure TXPFXLibSource.SetAnimatedSpriteData(Value: TOSWBAnimatedSpriteFX); {@008D1940}
begin
end;

function TXPFXLibSource.GetPFXItem: TXPFXItem; {@008D1950}
begin
end;

procedure TXPFXLibSource.SetPFXItem(Value: TXPFXItem); {@008D1960}
begin
end;

function TXPFXLibSource.GetLibManagerIndex: Integer; {@008D1984}
begin
end;

procedure TXPFXLibSource.SetLibManagerIndex(Value: Integer); {@008D1998}
begin
end;

procedure TXPFXLibSource.SetLibSourceName(const Value: string); {@008D19C8}
begin
end;

constructor TXPFXLibSource.Create(Collection: TCollection); {@008D1A4C}
begin
end;

destructor TXPFXLibSource.Destroy; {@008D1BD8}
begin
end;

procedure TXPFXLibSource.Assign(Source: TPersistent); {@008D1C58}
begin
end;

function TXPFXLibSource.SaveToStruct(AParserStruct: TOSWParserStruct): Boolean;
begin
  Result := False;
  AParserStruct.WriteAsString('LibManagerName', FLibManagerName);
  AParserStruct.WriteAsInteger('LibSourceID', FLibSourceID);
  AParserStruct.WriteAsString('LibSourceName', FLibSourceName);
  if IsPerlin then
    FSourceData.SaveToStruct(AParserStruct.AddChild('source'))
  else if IsFire then
    FFireData.SaveToStruct(AParserStruct.AddChild('fire'))
  else if IsTracer then
    FTracerData.SaveToStruct(AParserStruct.AddChild('tracer'))
  else if IsThor then
    FThorData.SaveToStruct(AParserStruct.AddChild('thor'))
  else if IsFountain then
    FFountainData.SaveToStruct(AParserStruct.AddChild('fountain'))
  else if IsTrail then
    FTrailData.SaveToStruct(AParserStruct.AddChild('trail'))
  else if IsAtmosphere then
    FAtmosphereData.SaveToStruct(AParserStruct.AddChild('atmosphere'))
  else if IsSprite then
    FSpriteData.SaveToStruct(AParserStruct.AddChild('sprite'))
  else if IsAnimatedSprite then
    FAnimatedSpriteData.SaveToStruct(AParserStruct.AddChild('animatedsprite'));
end;

function TXPFXLibSource.LoadFromStruct(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if Node.GetChild('source') = nil then
    FSourceData.LoadFromStruct(Node)
  else
    FSourceData.LoadFromStruct(Node.GetChild('source'));
  FFireData.LoadFromStruct(Node.GetChild('fire'));
  FTracerData.LoadFromStruct(Node.GetChild('tracer'));
  FThorData.LoadFromStruct(Node.GetChild('thor'));
  FFountainData.LoadFromStruct(Node.GetChild('fountain'));
  FTrailData.LoadFromStruct(Node.GetChild('trail'));
  FAtmosphereData.LoadFromStruct(Node.GetChild('atmosphere'));
  FSpriteData.LoadFromStruct(Node.GetChild('sprite'));
  FAnimatedSpriteData.LoadFromStruct(Node.GetChild('animatedsprite'));
  FLibManagerName := Node.ReadAsString('LibManagerName', '');
  FLibSourceID := Node.ReadAsInteger('LibSourceID', 0);
  LibSourceName := Node.ReadAsString('LibSourceName', '');
end;

procedure TXPFXLibSource.SetupEffect(Effect: TOSWObjectEffect); {@008D21B0}
begin
end;

function TXPFXLibSource.GetOrCreateEffect(Obj: TOSWBaseSceneObject; const Key: string): TOSWObjectEffect; {@008D23A4}
begin
end;

function TXPFXLibSource.GetEffect(ABaseSceneObject: TOSWBaseSceneObject; const S: string): TOSWObjectEffect;
var
  Item: TXPFXItem;
begin
  Item := TXPFXSourceLibrary(Collection).PFXCollection.ItemsByName[FLibManagerName];
  if (Item <> nil) and (Item.PFXType = pfxPerlin) then
    Result := GetSourcePFX(ABaseSceneObject, S)
  else if (Item <> nil) and (Item.PFXType = pfxFire) then
    Result := GetFireFX(ABaseSceneObject, S)
  else if (Item <> nil) and (Item.PFXType = pfxTracer) then
    Result := GetTracerFX(ABaseSceneObject, S)
  else if (Item <> nil) and (Item.PFXType = pfxThor) then
    Result := GetThorFX(ABaseSceneObject, S)
  else if (Item <> nil) and (Item.PFXType = pfxFountain) then
    Result := GetFountainFX(ABaseSceneObject, S)
  else if (Item <> nil) and (Item.PFXType = pfxTrail) then
    Result := GetTrailFX(ABaseSceneObject, S)
  else if (Item <> nil) and (Item.PFXType = pfxAtmosphere) then
    Result := GetAtmosphereFX(ABaseSceneObject, S)
  else if (Item <> nil) and (Item.PFXType = pfxSprite) then
    Result := GetSpriteFX(ABaseSceneObject, S)
  else if (Item <> nil) and (Item.PFXType = pfxAnimatedSprite) then
    Result := GetAnimatedSpriteFX(ABaseSceneObject, S)
  else
    Result := nil;
end;

function TXPFXLibSource.IsPerlin: Boolean;
var
  Item: TXPFXItem;
begin
  Item := PFXItem;
  Result := (Item <> nil) and (Item.PFXType = pfxPerlin);
end;

function TXPFXLibSource.IsFire: Boolean;
var
  Item: TXPFXItem;
begin
  Item := PFXItem;
  Result := (Item <> nil) and (Item.PFXType = pfxFire);
end;

function TXPFXLibSource.IsTracer: Boolean;
var
  Item: TXPFXItem;
begin
  Item := PFXItem;
  Result := (Item <> nil) and (Item.PFXType = pfxTracer);
end;

function TXPFXLibSource.IsThor: Boolean;
var
  Item: TXPFXItem;
begin
  Item := PFXItem;
  Result := (Item <> nil) and (Item.PFXType = pfxThor);
end;

function TXPFXLibSource.IsFountain: Boolean;
var
  Item: TXPFXItem;
begin
  Item := PFXItem;
  Result := (Item <> nil) and (Item.PFXType = pfxFountain);
end;

function TXPFXLibSource.IsTrail: Boolean;
var
  Item: TXPFXItem;
begin
  Item := PFXItem;
  Result := (Item <> nil) and (Item.PFXType = pfxTrail);
end;

function TXPFXLibSource.IsAtmosphere: Boolean;
var
  Item: TXPFXItem;
begin
  Item := PFXItem;
  Result := (Item <> nil) and (Item.PFXType = pfxAtmosphere);
end;

function TXPFXLibSource.IsSprite: Boolean;
var
  Item: TXPFXItem;
begin
  Item := PFXItem;
  Result := (Item <> nil) and (Item.PFXType = pfxSprite);
end;

function TXPFXLibSource.IsAnimatedSprite: Boolean;
var
  Item: TXPFXItem;
begin
  Item := PFXItem;
  Result := (Item <> nil) and (Item.PFXType = pfxAnimatedSprite);
end;

procedure TXPFXLibSource.AssignData(AObjectEffect: TOSWObjectEffect);
var
  Item: TXPFXItem;
begin
  if AObjectEffect is TOSWSourcePFXEffect then
  begin
    Item := TXPFXSourceLibrary(Collection).PFXCollection.ItemsByManager[TOSWSourcePFXEffect(AObjectEffect).Manager];
    if Item <> nil then
    begin
      PFXItem := Item;
      FSourceData.Manager := TOSWParticleFXManager(Item.Manager);
      FSourceData.AssignData(AObjectEffect);
    end;
  end
  else if AObjectEffect is TOSWBFireFX then
  begin
    Item := TXPFXSourceLibrary(Collection).PFXCollection.ItemsByManager[TOSWBFireFX(AObjectEffect).Manager];
    if Item <> nil then
    begin
      PFXItem := Item;
      FFireData.Manager := TOSWFireFXManager(Item.Manager);
    end;
  end
  else if AObjectEffect is TXTracerFX then
  begin
    Item := TXPFXSourceLibrary(Collection).PFXCollection.ItemsByManager[TXTracerFX(AObjectEffect).Manager];
    if Item <> nil then
    begin
      PFXItem := Item;
      TXTracerFXManager(Item.Manager).SetupTracerFX(TXTracerFX(AObjectEffect));
    end;
  end
  else if AObjectEffect is TOSWBThorFX then
  begin
    Item := TXPFXSourceLibrary(Collection).PFXCollection.ItemsByManager[TOSWBThorFX(AObjectEffect).Manager];
    if Item <> nil then
    begin
      PFXItem := Item;
      FThorData.Manager := TOSWThorFXManager(Item.Manager);
      FThorData.AssignData(AObjectEffect);
    end;
  end
  else if AObjectEffect is TOSWBFountainFX then
  begin
    Item := TXPFXSourceLibrary(Collection).PFXCollection.ItemsByManager[TOSWBFountainFX(AObjectEffect).Manager];
    if Item <> nil then
    begin
      PFXItem := Item;
      FFountainData.Manager := TOSWFountainFXManager(Item.Manager);
      FFountainData.AssignData(AObjectEffect);
    end;
  end
  else if AObjectEffect is TOSWBTrailFX then
  begin
    Item := TXPFXSourceLibrary(Collection).PFXCollection.ItemsByManager[TOSWBTrailFX(AObjectEffect).Manager];
    if Item <> nil then
    begin
      PFXItem := Item;
      FTrailData.Manager := TOSWTrailFXManager(Item.Manager);
      FTrailData.AssignData(AObjectEffect);
    end;
  end
  else if AObjectEffect is TOSWBAtmosphereFX then
  begin
    Item := TXPFXSourceLibrary(Collection).PFXCollection.ItemsByManager[TOSWBAtmosphereFX(AObjectEffect).Manager];
    if Item <> nil then
    begin
      PFXItem := Item;
      FAtmosphereData.Manager := TOSWAtmosphereFXManager(Item.Manager);
      FAtmosphereData.AssignData(AObjectEffect);
    end;
  end
  else if AObjectEffect is TOSWBSpriteFX then
  begin
    Item := TXPFXSourceLibrary(Collection).PFXCollection.ItemsByManager[TOSWBSpriteFX(AObjectEffect).Manager];
    if Item <> nil then
    begin
      PFXItem := Item;
      FSpriteData.Manager := TOSWSpriteFXManager(Item.Manager);
      FSpriteData.AssignData(AObjectEffect);
    end;
  end
  else if AObjectEffect is TOSWBAnimatedSpriteFX then
  begin
    Item := TXPFXSourceLibrary(Collection).PFXCollection.ItemsByManager[TOSWBAnimatedSpriteFX(AObjectEffect).Manager];
    if Item <> nil then
    begin
      PFXItem := Item;
      FAnimatedSpriteData.Manager := TOSWAnimatedSpriteFXManager(Item.Manager);
      FAnimatedSpriteData.AssignData(AObjectEffect);
    end;
  end;
end;

function TXPFXLibSource.GetEffectData: TOSWObjectEffect;
begin
  if IsPerlin then
    Result := FSourceData
  else if IsFire then
    Result := FFireData
  else if IsTracer then
    Result := FTracerData
  else if IsThor then
    Result := FThorData
  else if IsFountain then
    Result := FFountainData
  else if IsTrail then
    Result := FTrailData
  else if IsAtmosphere then
    Result := FAtmosphereData
  else if IsSprite then
    Result := FSpriteData
  else if IsAnimatedSprite then
    Result := FAnimatedSpriteData
  else
    Result := nil;
end;

function TXPFXLibSource.GetEffectClass: TOSWObjectEffectClass;
var
  Effect: TOSWObjectEffect;
begin
  Effect := EffectData;
  if Effect <> nil then
    Result := TOSWObjectEffectClass(Effect.ClassType)
  else
    Result := nil;
end;

function TXPFXSourceLibrary.GetLibSource(Index: Integer): TXPFXLibSource; {@008D2A60}
begin
end;

procedure TXPFXSourceLibrary.SetLibSourceByName(S: string; APFXLibSource: TXPFXLibSource); {@008D2A88}
begin
end;

constructor TXPFXSourceLibrary.Create; {@008D2B14}
begin
end;

destructor TXPFXSourceLibrary.Destroy; {@008D2B54}
begin
end;

function TXPFXSourceLibrary.Add: TXPFXLibSource; {@008D2BA8}
begin
end;

function TXPFXSourceLibrary.GetOrCreateEffect(ABaseSceneObject: TOSWBaseSceneObject; const Index: Integer; const S: string): TOSWObjectEffect; {@008D2BC0}
begin
end;

procedure TXPFXSourceLibrary.SaveToFile(const S: string);
var
  Stream: TStream;
begin
  if FileCreateValid(S) then
  begin
    Stream := CreateFileStream(S, fmCreate);
    try
      SaveToStream(Stream);
    finally
      Stream.Free;
    end;
  end;
end;

procedure TXPFXSourceLibrary.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  I: Integer;
begin
  if Stream <> nil then
  begin
    Parser := TOSWParserEx.Create;
    for I := 0 to Count - 1 do
      LibSource[I].SaveToStruct(Parser.AddSection(nil, '', '', ''));
    Parser.SaveToStream(Stream);
    Parser.Free;
  end;
end;

procedure TXPFXSourceLibrary.LoadFromFile(const FileName: string); {@008D2CC8}
begin
end;

procedure TXPFXSourceLibrary.LoadFromStream(Stream: TStream); {@008D2D28}
begin
end;

end.
