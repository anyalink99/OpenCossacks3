unit OSWFountainFX;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWVectorTypes, OSWMisc, OSWPersistentClasses, OSWSerializer, OSWTexture, OSWCollection, OSWScene,
  OSWCadencer, OSWParticleFX;

type
  TListSPTR = class;
  TOSWFountainFXManager = class;
  TOSWBFountainFX = class;
  TOSWFountainFXRenderer = class;
  PParticle = ^TParticle;
  TFCTCondition = function(const ptCondition: Pointer): Boolean;
  TParticle = record
    Field0: Integer;
    Field1: TAffineVector;
    Field2: TAffineVector;
    Field3: Single;
    Field4: Double;
    Field5: Single;
    Field6: Single;
    Field7: Integer;
    Field8: Single;
    Field9: TVector;
    Field10: TVector;
    Field11: TVector;
    Field12: Single;
    Field13: Single;
    Field14: Double;
    Field15: Single;
  end;

  { InstanceSize 24 }
  TListSPTR = class(TObject)
  public
    FHead: Pointer; // +4
    FTail: Pointer; // +8
    FCurrent: Pointer; // +C
    FCount: Cardinal; // +10
    FElementSize: Cardinal; // +14
    constructor Create(P0: Cardinal); // @009FB328
    destructor Destroy; override; // @009FB36C
    function Add(Data: Pointer): Boolean; // @009FB398
    function CurrentModify(Data: Pointer): Boolean; // @009FB408
    function DeleteCurrent: Boolean; // @009FB434
    function DeleteIf(AValue: TFCTCondition): Integer; // @009FB4B8
    procedure Clear; // @009FB500
    function GetnbCount: Cardinal;
    function GetCurrent(P: Pointer): Boolean;
    function GetFirst(Data: Pointer): Boolean; // @009FB544
    function GetLast(P: Pointer): Boolean;
    function GetNext(Data: Pointer): Boolean; // @009FB574
    property First[Data: Pointer]: Boolean read GetFirst; // ?
    property Next[Data: Pointer]: Boolean read GetNext; // ?
    property Count: Cardinal read FCount write FCount;
    property Current: Pointer read FCurrent write FCurrent; // ?
    property ElementSize: Cardinal read FElementSize write FElementSize; // ?
    property Head: Pointer read FHead write FHead; // ?
    property Tail: Pointer read FTail write FTail; // ?
  end;

  { InstanceSize 84 }
  TOSWFountainFXManager = class(TOSWCadenceAbleComponent)
  public
    FClients: TList; // +30
    FCadencer: TOSWCadencer; // +34
    FRenderer: TOSWFountainFXRenderer; // +38
    FManagerName: string; // +3C
    ProgressTimes: TProgressTimes; // +40
    FMaterialLibrary: TOSWMaterialLibrary; // +50
    procedure SetRenderer(Value: TOSWFountainFXRenderer); // @009FB5B4
    procedure RegisterClient(ABFountainFX: TOSWBFountainFX); // @009FB5E0
    procedure UnRegisterClient(ABFountainFX: TOSWBFountainFX); // @009FB608
    procedure UnregisterAllClients; // @009FB61C
    procedure SetCadencer(Value: TOSWCadencer); // @009FB650
    procedure SetMaterialLibrary(Value: TOSWMaterialLibrary); // @009FB67C
    procedure Notification(AComponent: TComponent; Operation: TOperation); override; // @009FB6B0
    constructor Create(AOwner: TComponent); override; // @009FB6EC
    destructor Destroy; override; // @009FB750
    procedure Assign(Source: TPersistent); override; // @009FB7A0
    procedure DoProgress(const ProgressTime: TProgressTimes); override; // @009FB7E8
    function LoadFromStruct(Value: TOSWParserStruct): Boolean; // @009FB7F8
    function SaveToStruct(Value: TOSWParserStruct): Boolean; // @009FB804
    property Cadencer: TOSWCadencer read FCadencer write SetCadencer;
    property Renderer: TOSWFountainFXRenderer read FRenderer write SetRenderer;
    property ManagerName: string read FManagerName write FManagerName;
    property MaterialLibrary: TOSWMaterialLibrary read FMaterialLibrary write SetMaterialLibrary;
    property Clients: TList read FClients write FClients; // ?
  end;

  { InstanceSize 296 }
  TOSWBFountainFX = class(TOSWObjectPostEffect)
  public
    FManager: TOSWFountainFXManager; // +10
    FCounter: Integer; // +14
    FActived: Boolean; // +18
    FNbParticles: Integer; // +1C
    FMaxParticles: Integer; // +20
    FAddPerTime: Integer; // +24
    FDelPerTime: Integer; // +28
    FVelocityMax: Integer; // +2C
    FVelocityMin: Integer; // +30
    FAngleStartMax: Integer; // +34
    FAngleStartMin: Integer; // +38
    FFloor: Single; // +3C
    FPositionDispersion: Single; // +40
    PositionDispersionRange: TAffineVector; // +44
    Offset: TAffineVector; // +50
    ScaleFactor: TAffineVector; // +5C
    Direction: TVector; // +68
    Up: TVector; // +78
    FFountainSizeMin: Single; // +88
    FFountainSizeMax: Single; // +8C
    FParticlesSizeMax: Integer; // +90
    FParticlesSizeMin: Integer; // +94
    FBoundingFactorMax: Single; // +98
    FBoundingFactorMin: Single; // +9C
    FParticleMassMin: Single; // +A0
    FParticleMassMax: Single; // +A4
    FTimesFactorMin: Double; // +A8
    FTimesFactorMax: Double; // +B0
    FLifeFactorMin: Single; // +B8
    FLifeFactorMax: Single; // +BC
    FBounding: Boolean; // +C0
    FRelative: Boolean; // +C1
    ColorStart: TVector; // +C4
    ColorEnd: TVector; // +D4
    FZWrite: Boolean; // +E4
    FZTest: Boolean; // +E5
    FBlendingMode: TBlendingMode; // +E6
    FSpritesPerTexture: TSpritesPerTexture; // +E7
    FLibMaterialName: string; // +E8
    FLibMaterial: TOSWLibMaterial; // +EC
    FGravity: Single; // +F0
    FStartScale: Single; // +F4
    FStopScale: Single; // +F8
    FPowerScale: Single; // +FC
    FPowerColor: Single; // +100
    FReserved104: Integer; // +104
    FNewTime: Double; // +108
    FDeltaTime: Double; // +110
    FParticles: TListSPTR; // +118
    FReserved11C: Integer; // +11C
    FPad120: array[0..7] of Byte; // +120
    procedure WriteToFiler(P0: TWriter); override; // @009FB810
    procedure ReadFromFiler(P0: TReader); override; // @009FBA64
    procedure SetManager(Value: TOSWFountainFXManager); // @009FBD40
    procedure SetAngleStartMax(Value: Integer);
    procedure SetAngleStartMin(Value: Integer);
    procedure SetLibMaterialName(const Value: string); // @009FBDA0
    procedure InitFountain; // @009FBDC0
    procedure UpdateFountain; // @009FBDF8
    procedure RandVector(var V: TAffineVector; Value: Single; const V2: TAffineVector); // @009FBE20
    function AddParticle: Boolean; // @009FBE98
    function LifeCheckParticle(P: Pointer): Boolean;
    procedure DeleteParticle; // @009FC154
    procedure CalculBoundPosParticles; // @009FC174
    procedure CalculPosParticles; // @009FC2FC
    procedure DoRenderParticles(var rci: TRenderContextInfo); // @009FC41C
    procedure ApplyBlendingMode(AValue: TBlendingMode; const AValue2: TRenderContextInfo);
    procedure Render(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo); override; // @009FC870
    procedure PostRender(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo); override; // @009FCB64
    function GetFloor(var AValue: PParticle): Single; // @009FCB84
    constructor Create(ACollection: TOSWCollection); override; // @009FCBC4
    destructor Destroy; override; // @009FCDF8
    procedure AssignData(Source: TPersistent); // @009FCE40
    procedure Assign(Source: TPersistent); override; // @009FD06C
    class function FriendlyName: string; override; // @009FD0E4
    class function FriendlyDescription: string; override; // @009FD10C
    procedure SetBoolProperty(const AName: string; Value: Boolean); override; // @009FD134
    procedure SetIntProperty(const AName: string; Value: Integer); override; // @009FD248
    procedure SetFloatProperty(const AName: string; AValue: Single); override; // @009FD3F0
    procedure SetStringProperty(const AName, AValue: string); override; // @009FD7D0
    procedure SetVectorProperty(const AName: string; Value, Value2, Value3, Value4: Single); override; // @009FD8E8
    procedure SetAffineVectorProperty(const AName: string; Value, Value2, Value3: Single); override; // @009FDA10
    function GetBoolProperty(const AName: string): Boolean; override; // @009FDB08
    function GetIntProperty(const AName: string): Integer; override; // @009FDC14
    function GetFloatProperty(const AName: string): Single; override; // @009FDDE8
    function GetStringProperty(const AName: string): string; override; // @009FE1C8
    procedure GetVectorProperty(const AName: string; var Value, Value2, Value3, Value4: Single); override; // @009FE294
    procedure GetAffineVectorProperty(const AName: string; var Value, Value2, Value3: Single); override; // @009FE3CC
    function LoadFromStruct(AStruct: TOSWParserStruct): Boolean; override; // @009FE498
    function SaveToStruct(AStruct: TOSWParserStruct): Boolean; override; // @009FEDBC
    property Actived: Boolean read FActived write FActived; // ?
    property AddPerTime: Integer read FAddPerTime write FAddPerTime; // ?
    property AngleStartMax: Integer read FAngleStartMax write SetAngleStartMax;
    property AngleStartMin: Integer read FAngleStartMin write SetAngleStartMin;
    property BlendingMode: TBlendingMode read FBlendingMode write FBlendingMode; // ?
    property Bounding: Boolean read FBounding write FBounding; // ?
    property BoundingFactorMax: Single read FBoundingFactorMax write FBoundingFactorMax; // ?
    property BoundingFactorMin: Single read FBoundingFactorMin write FBoundingFactorMin; // ?
    property Counter: Integer read FCounter write FCounter; // ?
    property DelPerTime: Integer read FDelPerTime write FDelPerTime; // ?
    property DeltaTime: Double read FDeltaTime write FDeltaTime; // ?
    property Floor: Single read FFloor write FFloor; // ?
    property FountainSizeMax: Single read FFountainSizeMax write FFountainSizeMax; // ?
    property FountainSizeMin: Single read FFountainSizeMin write FFountainSizeMin; // ?
    property Gravity: Single read FGravity write FGravity; // ?
    property LibMaterial: TOSWLibMaterial read FLibMaterial write FLibMaterial; // ?
    property LibMaterialName: string read FLibMaterialName write SetLibMaterialName;
    property LifeFactorMax: Single read FLifeFactorMax write FLifeFactorMax; // ?
    property LifeFactorMin: Single read FLifeFactorMin write FLifeFactorMin; // ?
    property Manager: TOSWFountainFXManager read FManager write SetManager;
    property MaxParticles: Integer read FMaxParticles write FMaxParticles; // ?
    property NbParticles: Integer read FNbParticles write FNbParticles;
    property NewTime: Double read FNewTime write FNewTime; // ?
    property ParticleMassMax: Single read FParticleMassMax write FParticleMassMax; // ?
    property ParticleMassMin: Single read FParticleMassMin write FParticleMassMin; // ?
    property Particles: TListSPTR read FParticles write FParticles;
    property ParticlesSizeMax: Integer read FParticlesSizeMax write FParticlesSizeMax; // ?
    property ParticlesSizeMin: Integer read FParticlesSizeMin write FParticlesSizeMin; // ?
    property PositionDispersion: Single read FPositionDispersion write FPositionDispersion; // ?
    property PowerColor: Single read FPowerColor write FPowerColor; // ?
    property PowerScale: Single read FPowerScale write FPowerScale; // ?
    property Relative: Boolean read FRelative write FRelative; // ?
    property Reserved104: Integer read FReserved104 write FReserved104; // ?
    property Reserved11C: Integer read FReserved11C write FReserved11C; // ?
    property SpritesPerTexture: TSpritesPerTexture read FSpritesPerTexture write FSpritesPerTexture; // ?
    property StartScale: Single read FStartScale write FStartScale; // ?
    property StopScale: Single read FStopScale write FStopScale; // ?
    property TimesFactorMax: Double read FTimesFactorMax write FTimesFactorMax; // ?
    property TimesFactorMin: Double read FTimesFactorMin write FTimesFactorMin; // ?
    property VelocityMax: Integer read FVelocityMax write FVelocityMax; // ?
    property VelocityMin: Integer read FVelocityMin write FVelocityMin; // ?
    property ZTest: Boolean read FZTest write FZTest; // ?
    property ZWrite: Boolean read FZWrite write FZWrite; // ?
  end;

  { InstanceSize 164 }
  TOSWFountainFXRenderer = class(TOSWBaseSceneObject)
  public
    FManagerList: TPersistentObjectList; // +A0
    procedure RegisterManager(Manager: TOSWFountainFXManager); // @009FF530
    procedure UnRegisterManager(Manager: TOSWFountainFXManager); // @009FF558
    procedure UnRegisterAll; // @009FF564
    constructor Create(AOwner: TComponent); override; // @009FF590
    destructor Destroy; override; // @009FF5E8
    procedure BuildList(var rci: TRenderContextInfo); override; // @009FF620
    property ManagerList: TPersistentObjectList read FManagerList write FManagerList; // ?
  end;

function GetOrCreateFountainFX(Effects: TOSWObjectEffects; const Name: string): TOSWBFountainFX; overload; // @009FB210
function GetOrCreateFountainFX(Obj: TOSWBaseSceneObject; const Name: string): TOSWBFountainFX; overload; // @009FB29C
function GetFountainFX(Obj: TOSWBaseSceneObject; const Name: string): TOSWBFountainFX; // @009FB2B4

implementation

uses
  OSWGeometry;

constructor TListSPTR.Create(P0: Cardinal); {@009FB328}
begin
end;

destructor TListSPTR.Destroy; {@009FB36C}
begin
end;

function TListSPTR.Add(Data: Pointer): Boolean; {@009FB398}
begin
end;

function TListSPTR.CurrentModify(Data: Pointer): Boolean; {@009FB408}
begin
end;

function TListSPTR.DeleteCurrent: Boolean; {@009FB434}
begin
end;

function TListSPTR.DeleteIf(AValue: TFCTCondition): Integer; {@009FB4B8}
begin
end;

procedure TListSPTR.Clear; {@009FB500}
begin
end;

function TListSPTR.GetnbCount: Cardinal;
begin
end;

function TListSPTR.GetCurrent(P: Pointer): Boolean;
begin
end;

function TListSPTR.GetFirst(Data: Pointer): Boolean; {@009FB544}
begin
end;

function TListSPTR.GetLast(P: Pointer): Boolean;
begin
end;

function TListSPTR.GetNext(Data: Pointer): Boolean; {@009FB574}
begin
end;

procedure TOSWFountainFXManager.SetRenderer(Value: TOSWFountainFXRenderer); {@009FB5B4}
begin
end;

procedure TOSWFountainFXManager.RegisterClient(ABFountainFX: TOSWBFountainFX); {@009FB5E0}
begin
end;

procedure TOSWFountainFXManager.UnRegisterClient(ABFountainFX: TOSWBFountainFX); {@009FB608}
begin
end;

procedure TOSWFountainFXManager.UnregisterAllClients; {@009FB61C}
begin
end;

procedure TOSWFountainFXManager.SetCadencer(Value: TOSWCadencer); {@009FB650}
begin
end;

procedure TOSWFountainFXManager.SetMaterialLibrary(Value: TOSWMaterialLibrary); {@009FB67C}
begin
end;

procedure TOSWFountainFXManager.Notification(AComponent: TComponent; Operation: TOperation); {@009FB6B0}
begin
end;

constructor TOSWFountainFXManager.Create(AOwner: TComponent); {@009FB6EC}
begin
end;

destructor TOSWFountainFXManager.Destroy; {@009FB750}
begin
end;

procedure TOSWFountainFXManager.Assign(Source: TPersistent); {@009FB7A0}
begin
end;

procedure TOSWFountainFXManager.DoProgress(const ProgressTime: TProgressTimes); {@009FB7E8}
begin
end;

function TOSWFountainFXManager.LoadFromStruct(Value: TOSWParserStruct): Boolean; {@009FB7F8}
begin
end;

function TOSWFountainFXManager.SaveToStruct(Value: TOSWParserStruct): Boolean; {@009FB804}
begin
end;

procedure TOSWBFountainFX.WriteToFiler(P0: TWriter); {@009FB810}
begin
end;

procedure TOSWBFountainFX.ReadFromFiler(P0: TReader); {@009FBA64}
begin
end;

procedure TOSWBFountainFX.SetManager(Value: TOSWFountainFXManager); {@009FBD40}
begin
end;

procedure TOSWBFountainFX.SetAngleStartMax(Value: Integer);
begin
  FAngleStartMax := ClampValue(Value, 0, 360);
end;

procedure TOSWBFountainFX.SetAngleStartMin(Value: Integer);
begin
  FAngleStartMin := ClampValue(Value, 0, 360);
end;

procedure TOSWBFountainFX.SetLibMaterialName(const Value: string); {@009FBDA0}
begin
end;

procedure TOSWBFountainFX.InitFountain; {@009FBDC0}
begin
end;

procedure TOSWBFountainFX.UpdateFountain; {@009FBDF8}
begin
end;

procedure TOSWBFountainFX.RandVector(var V: TAffineVector; Value: Single; const V2: TAffineVector); {@009FBE20}
begin
end;

function TOSWBFountainFX.AddParticle: Boolean; {@009FBE98}
begin
end;

function TOSWBFountainFX.LifeCheckParticle(P: Pointer): Boolean;
begin
end;

procedure TOSWBFountainFX.DeleteParticle; {@009FC154}
begin
end;

procedure TOSWBFountainFX.CalculBoundPosParticles; {@009FC174}
begin
end;

procedure TOSWBFountainFX.CalculPosParticles; {@009FC2FC}
begin
end;

procedure TOSWBFountainFX.DoRenderParticles(var rci: TRenderContextInfo); {@009FC41C}
begin
end;

procedure TOSWBFountainFX.ApplyBlendingMode(AValue: TBlendingMode; const AValue2: TRenderContextInfo);
begin
end;

procedure TOSWBFountainFX.Render(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo); {@009FC870}
begin
end;

procedure TOSWBFountainFX.PostRender(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo); {@009FCB64}
begin
end;

function TOSWBFountainFX.GetFloor(var AValue: PParticle): Single; {@009FCB84}
begin
end;

constructor TOSWBFountainFX.Create(ACollection: TOSWCollection); {@009FCBC4}
begin
end;

destructor TOSWBFountainFX.Destroy; {@009FCDF8}
begin
end;

procedure TOSWBFountainFX.AssignData(Source: TPersistent); {@009FCE40}
begin
end;

procedure TOSWBFountainFX.Assign(Source: TPersistent); {@009FD06C}
begin
end;

class function TOSWBFountainFX.FriendlyName: string; {@009FD0E4}
begin
end;

class function TOSWBFountainFX.FriendlyDescription: string; {@009FD10C}
begin
end;

procedure TOSWBFountainFX.SetBoolProperty(const AName: string; Value: Boolean); {@009FD134}
begin
end;

procedure TOSWBFountainFX.SetIntProperty(const AName: string; Value: Integer); {@009FD248}
begin
end;

procedure TOSWBFountainFX.SetFloatProperty(const AName: string; AValue: Single); {@009FD3F0}
begin
end;

procedure TOSWBFountainFX.SetStringProperty(const AName, AValue: string); {@009FD7D0}
begin
end;

procedure TOSWBFountainFX.SetVectorProperty(const AName: string; Value, Value2, Value3, Value4: Single); {@009FD8E8}
begin
end;

procedure TOSWBFountainFX.SetAffineVectorProperty(const AName: string; Value, Value2, Value3: Single); {@009FDA10}
begin
end;

function TOSWBFountainFX.GetBoolProperty(const AName: string): Boolean; {@009FDB08}
begin
end;

function TOSWBFountainFX.GetIntProperty(const AName: string): Integer; {@009FDC14}
begin
end;

function TOSWBFountainFX.GetFloatProperty(const AName: string): Single; {@009FDDE8}
begin
end;

function TOSWBFountainFX.GetStringProperty(const AName: string): string; {@009FE1C8}
begin
end;

procedure TOSWBFountainFX.GetVectorProperty(const AName: string; var Value, Value2, Value3, Value4: Single); {@009FE294}
begin
end;

procedure TOSWBFountainFX.GetAffineVectorProperty(const AName: string; var Value, Value2, Value3: Single); {@009FE3CC}
begin
end;

function TOSWBFountainFX.LoadFromStruct(AStruct: TOSWParserStruct): Boolean; {@009FE498}
begin
end;

function TOSWBFountainFX.SaveToStruct(AStruct: TOSWParserStruct): Boolean; {@009FEDBC}
begin
end;

procedure TOSWFountainFXRenderer.RegisterManager(Manager: TOSWFountainFXManager); {@009FF530}
begin
end;

procedure TOSWFountainFXRenderer.UnRegisterManager(Manager: TOSWFountainFXManager); {@009FF558}
begin
end;

procedure TOSWFountainFXRenderer.UnRegisterAll; {@009FF564}
begin
end;

constructor TOSWFountainFXRenderer.Create(AOwner: TComponent); {@009FF590}
begin
end;

destructor TOSWFountainFXRenderer.Destroy; {@009FF5E8}
begin
end;

procedure TOSWFountainFXRenderer.BuildList(var rci: TRenderContextInfo); {@009FF620}
begin
end;

function GetOrCreateFountainFX(Effects: TOSWObjectEffects; const Name: string): TOSWBFountainFX; {@009FB210}
begin
end;

function GetOrCreateFountainFX(Obj: TOSWBaseSceneObject; const Name: string): TOSWBFountainFX; {@009FB29C}
begin
end;

function GetFountainFX(Obj: TOSWBaseSceneObject; const Name: string): TOSWBFountainFX; {@009FB2B4}
begin
end;

end.
