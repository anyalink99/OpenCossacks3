unit XTracerFX;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWVectorTypes, OSWMisc, OSWPersistentClasses, OSWSerializer, OSWTexture, OSWCollection, OSWScene,
  OSWCadencer;

type
  TXTracerFX = class;
  TXTracerFXPoint = class;
  TXTracerParticle = class;
  TXTracerFXLifePreset = class;
  TXTracerFXManager = class;
  TXTracerFXRenderer = class;
  TXTracerRayCastFunction = procedure(const x: Single; const z: Single; var y: Single) of object;
  TXTracerFXRenderMode = (tfxLineMode, tfxBillboardMode, tfxQuadMode);

  { InstanceSize 28 }
  TXTracerFX = class(TOSWObjectPostEffect)
  public
    Particle: TObject; // +10
    SceneObject: TOSWBaseSceneObject; // +14
    FReserved18: Cardinal; // +18
    constructor Create(ACollection: TOSWCollection); override; // @00A061FC
    destructor Destroy; override; // @00A0624C
    procedure DoProgress(const progressTime: TProgressTimes); override; // @00A0627C
    class function FriendlyDescription: string; override; // @00A06280
    class function FriendlyName: string; override; // @00A062A8
    procedure Render(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo); override; // @00A062D0
    procedure SetVectorProperty(const AName: string; Value, Value2, Value3, Value4: Single); override; // @00A062D4
    procedure GetVectorProperty(const AName: string; var Value, Value2, Value3, Value4: Single); override; // @00A06320
    function LoadFromStruct(AStruct: TOSWParserStruct): Boolean; override; // @00A0638C
    function SaveToStruct(AStruct: TOSWParserStruct): Boolean; override; // @00A06498
    function GetManager: TXTracerFXManager; // @00A065AC
    procedure SetManager(Manager: TXTracerFXManager); // @00A065BC
    procedure WriteToFiler(P0: TWriter); override; // @00A065F4
    procedure ReadFromFiler(P0: TReader); override; // @00A0663C
    property Manager: TXTracerFXManager read GetManager write SetManager;
    property Reserved18: Cardinal read FReserved18 write FReserved18; // ?
  end;

  { InstanceSize 72 }
  TXTracerFXPoint = class(TObject)
  public
    Position: TAffineVector; // +4
    FKeyTime: Single; // +10
    FKeyIndex: Integer; // +14
    FWidthScale: Single; // +18
    Direction: TAffineVector; // +1C
    FLength: Single; // +28
    Vertex: TAffineVector; // +2C
    Color: TVector; // +38
    property KeyIndex: Integer read FKeyIndex write FKeyIndex; // ?
    property KeyTime: Single read FKeyTime write FKeyTime; // ?
    property Length: Single read FLength write FLength; // ?
    property WidthScale: Single read FWidthScale write FWidthScale; // ?
  end;

  { InstanceSize 72 }
  TXTracerParticle = class(TObject)
  public
    FManager: TXTracerFXManager; // +4
    FTracerFX: TXTracerFX; // +8
    FMaxPoints: Integer; // +C
    FMinStep: Single; // +10
    FPoints: TPersistentObjectList; // +14
    Offset: TAffineVector; // +18
    FPhase: Single; // +24
    FMatOffset: Single; // +28
    FCameraDistance: Single; // +2C
    Center: TAffineVector; // +30
    FFrequency: Single; // +3C
    FMatScrollSpeed: Single; // +40
    FLifePreset: TXTracerFXLifePreset; // +44
    destructor Destroy; override; // @00A03464
    procedure FreeParticle; // @00A034A8
    procedure FreePoint(Point: TXTracerFXPoint); // @00A034BC
    function GetPoint: TXTracerFXPoint;
    procedure AddPoint(const V: TAffineVector; KeyTime: Single); // @00A034D4
    procedure DoProgress(const ProgressTime: TProgressTimes); // @00A03604
    procedure CalcSortingFactor(var rci: TRenderContextInfo; Renderer: TXTracerFXRenderer); // @00A03A8C
    procedure Render(var rci: TRenderContextInfo; Renderer: TXTracerFXRenderer); virtual; // @00A03AA8
    constructor Create(P0: TXTracerFXManager); virtual; // @00A033D4
    property CameraDistance: Single read FCameraDistance write FCameraDistance; // ?
    property Frequency: Single read FFrequency write FFrequency; // ?
    property LifePreset: TXTracerFXLifePreset read FLifePreset write FLifePreset; // ?
    property Manager: TXTracerFXManager read FManager write FManager; // ?
    property MatOffset: Single read FMatOffset write FMatOffset; // ?
    property MatScrollSpeed: Single read FMatScrollSpeed write FMatScrollSpeed; // ?
    property MaxPoints: Integer read FMaxPoints write FMaxPoints; // ?
    property MinStep: Single read FMinStep write FMinStep; // ?
    property Phase: Single read FPhase write FPhase; // ?
    property Points: TPersistentObjectList read FPoints write FPoints; // ?
    property TracerFX: TXTracerFX read FTracerFX write FTracerFX; // ?
  end;

  { InstanceSize 48 }
  TXTracerFXLifePreset = class(TObject)
  public
    Color: TVector; // +4
    FLifeTime: Single; // +14
    FMatTileLength: Single; // +18
    FTraceSize: Single; // +1C
    FWaveLength: Single; // +20
    FAmplitude: Single; // +24
    FScaleRotation: Single; // +28
    FRotation: Single; // +2C
    constructor Create; virtual; // @00A05E28
    procedure Assign(Source: TXTracerFXLifePreset); // @00A05E78
    procedure DisPerse; // @00A05EB8
    procedure Clear; // @00A05F24
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; // @00A05F5C
    function SaveToStruct(Node: TOSWParserStruct): Boolean; // @00A060CC
    property Amplitude: Single read FAmplitude write FAmplitude; // ?
    property LifeTime: Single read FLifeTime write FLifeTime; // ?
    property MatTileLength: Single read FMatTileLength write FMatTileLength; // ?
    property Rotation: Single read FRotation write FRotation; // ?
    property ScaleRotation: Single read FScaleRotation write FScaleRotation; // ?
    property TraceSize: Single read FTraceSize write FTraceSize; // ?
    property WaveLength: Single read FWaveLength write FWaveLength; // ?
  end;

  { InstanceSize 244 }
  TXTracerFXManager = class(TOSWCadenceAbleComponent)
  public
    ProgressTime: TProgressTimes; // +30
    FCadencer: TOSWCadencer; // +40
    FPointPool: TPersistentObjectList; // +44
    FParticles: TPersistentObjectList; // +48
    FLifePresets: TPersistentObjectList; // +4C
    FSortList: TPersistentObjectList; // +50
    FRenderer: TXTracerFXRenderer; // +54
    FRenderMode: TXTracerFXRenderMode; // +58
    FOnRayCast: TXTracerRayCastFunction; // +60
    FMaterial: TOSWMaterial; // +68
    FMatScrollSpeed: Single; // +6C
    FLineWidth: Single; // +70
    FFrequency: Single; // +74
    FMaxPoints: Integer; // +78
    FMinStep: Single; // +7C
    Offset: TAffineVector; // +80
    FUpVector: TAffineVector; // +8C
    FUpVectorCameraFactor: Single; // +98
    FAutoDivide: Boolean; // +9C
    FRayCast: Boolean; // +9D
    FRepeatable: Boolean; // +9E
    FUseSorting: Boolean; // +9F
    FInternSorting: Boolean; // +A0
    FWriteZ: Boolean; // +A1
    FSmoothAlphaEndLength: Single; // +A4
    FSmoothAlphaStartLength: Single; // +A8
    SmoothEndColor: TVector; // +AC
    SmoothStartColor: TVector; // +BC
    FDispersionMatScrollSpeed: Single; // +CC
    FDispersionFrequency: Single; // +D0
    FDispersionLineWidth: Single; // +D4
    DispersionOffset: TAffineVector; // +D8
    FDispersionPresset: TXTracerFXLifePreset; // +E4
    FDispersionPhaseOffset: Single; // +E8
    FDispersionMatOffset: Single; // +EC
    FLibManagerName: string; // +F0
    constructor Create(AOwner: TComponent); override; // @00A04614
    destructor Destroy; override; // @00A04768
    procedure Assign(Source: TPersistent); override; // @00A047E0
    procedure SetupVector(const Value: TAffineVector); // @00A04A24
    procedure SetupVectorCameraFactor(Value: Single); // @00A04A8C
    procedure DoProgress(const ProgressTime: TProgressTimes); override; // @00A04AB0
    procedure SetCadencer(Value: TOSWCadencer); // @00A04AEC
    procedure SetRenderer(Value: TXTracerFXRenderer); // @00A04B18
    function GetPresetByIndex(Index: Integer): TXTracerFXLifePreset; // @00A04B44
    function GetPresetsCount: Integer; // @00A04B58
    function GetParticleByIndex(Index: Integer): TXTracerParticle;
    function GetParticlesCount: Integer;
    function GetMaterialName: string; // @00A04B7C
    procedure SetMaterialName(const Value: string); // @00A04B94
    function GetMaterialLibrary: TOSWMaterialLibrary; // @00A04BA0
    procedure SetMaterialLibrary(Value: TOSWMaterialLibrary); // @00A04BA8
    procedure FreePoint(Point: TXTracerFXPoint); // @00A04BB4
    procedure FreePoints(Points: TPersistentObjectList); // @00A04BC0
    function GetPoint: TXTracerFXPoint; // @00A04BD8
    function CreateParticle(TracerFX: TXTracerFX): TXTracerParticle; // @00A04C00
    procedure FreeParticle(Particle: TXTracerParticle); // @00A04C3C
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; // @00A04C60
    function SaveToStruct(Node: TOSWParserStruct): Boolean; // @00A0526C
    procedure SetupTracerFX(TracerFX: TXTracerFX); // @00A057A8
    procedure SetupTracerPartiCE(Particle: TXTracerParticle); // @00A057C4
    procedure Clean; // @00A05880
    procedure CleanPresets; // @00A0589C
    function AddPreset(Index: Integer): TXTracerFXLifePreset; // @00A058B4
    procedure DeletePreset(Index: Integer);
    property PresetByIndex[Index: Integer]: TXTracerFXLifePreset read GetPresetByIndex; // ?
    property PresetsCount: Integer read GetPresetsCount; // ?
    property ParticleByIndex[Index: Integer]: TXTracerParticle read GetParticleByIndex; // ?
    property ParticlesCount: Integer read GetParticlesCount; // ?
    property MaterialName: string read GetMaterialName write SetMaterialName;
    property MaterialLibrary: TOSWMaterialLibrary read GetMaterialLibrary write SetMaterialLibrary;
    property Point: TXTracerFXPoint read GetPoint; // ?
    property AutoDivide: Boolean read FAutoDivide write FAutoDivide; // ?
    property Cadencer: TOSWCadencer read FCadencer write SetCadencer;
    property DispersionFrequency: Single read FDispersionFrequency write FDispersionFrequency; // ?
    property DispersionLineWidth: Single read FDispersionLineWidth write FDispersionLineWidth; // ?
    property DispersionMatOffset: Single read FDispersionMatOffset write FDispersionMatOffset; // ?
    property DispersionMatScrollSpeed: Single read FDispersionMatScrollSpeed write FDispersionMatScrollSpeed; // ?
    property DispersionPhaseOffset: Single read FDispersionPhaseOffset write FDispersionPhaseOffset; // ?
    property DispersionPresset: TXTracerFXLifePreset read FDispersionPresset write FDispersionPresset; // ?
    property Frequency: Single read FFrequency write FFrequency; // ?
    property InternSorting: Boolean read FInternSorting write FInternSorting; // ?
    property LibManagerName: string read FLibManagerName write FLibManagerName;
    property LifePresets: TPersistentObjectList read FLifePresets write FLifePresets; // ?
    property LineWidth: Single read FLineWidth write FLineWidth; // ?
    property Material: TOSWMaterial read FMaterial write FMaterial;
    property MatScrollSpeed: Single read FMatScrollSpeed write FMatScrollSpeed; // ?
    property MaxPoints: Integer read FMaxPoints write FMaxPoints; // ?
    property MinStep: Single read FMinStep write FMinStep; // ?
    property OnRayCast: TXTracerRayCastFunction read FOnRayCast write FOnRayCast;
    property Particles: TPersistentObjectList read FParticles write FParticles; // ?
    property PointPool: TPersistentObjectList read FPointPool write FPointPool; // ?
    property RayCast: Boolean read FRayCast write FRayCast; // ?
    property Renderer: TXTracerFXRenderer read FRenderer write SetRenderer;
    property RenderMode: TXTracerFXRenderMode read FRenderMode write FRenderMode;
    property Repeatable: Boolean read FRepeatable write FRepeatable; // ?
    property SmoothAlphaEndLength: Single read FSmoothAlphaEndLength write FSmoothAlphaEndLength; // ?
    property SmoothAlphaStartLength: Single read FSmoothAlphaStartLength write FSmoothAlphaStartLength; // ?
    property SortList: TPersistentObjectList read FSortList write FSortList; // ?
    property UpVector: TAffineVector read FUpVector write SetupVector;
    property UpVectorCameraFactor: Single read FUpVectorCameraFactor write SetupVectorCameraFactor;
    property UseSorting: Boolean read FUseSorting write FUseSorting; // ?
    property WriteZ: Boolean read FWriteZ write FWriteZ; // ?
    property upTracerFX: TXTracerFX write SetupTracerFX; // ?
    property upTracerPartiCE: TXTracerParticle write SetupTracerPartiCE; // ?
  end;

  { InstanceSize 200 }
  TXTracerFXRenderer = class(TOSWBaseSceneObject)
  public
    FManagerList: TPersistentObjectList; // +A0
    RightVector: TAffineVector; // +A4
    UpVector: TAffineVector; // +B0
    ViewVector: TAffineVector; // +BC
    constructor Create(AOwner: TComponent); override; // @00A05900
    destructor Destroy; override; // @00A05958
    procedure BuildList(var rci: TRenderContextInfo); override; // @00A05990
    procedure RegisterManager(Manager: TXTracerFXManager); // @00A05DE4
    procedure UnRegisterAll; // @00A05DF0
    procedure UnRegisterManager(Manager: TXTracerFXManager); // @00A05E1C
    property ManagerList: TPersistentObjectList read FManagerList write FManagerList; // ?
  end;

var
  XTracerFXRenderModeNames: array[TXTracerFXRenderMode] of string; // @00A2F610

function GetOrCreateTracerFX(ABaseSceneObject: TOSWBaseSceneObject; const S: string): TXTracerFX; // @00A032CC
function GetTracerFX(Obj: TOSWBaseSceneObject; const Name: string): TXTracerFX; // @00A03370

implementation

constructor TXTracerFX.Create(ACollection: TOSWCollection); {@00A061FC}
begin
end;

destructor TXTracerFX.Destroy; {@00A0624C}
begin
end;

procedure TXTracerFX.DoProgress(const progressTime: TProgressTimes); {@00A0627C}
begin
end;

class function TXTracerFX.FriendlyDescription: string; {@00A06280}
begin
end;

class function TXTracerFX.FriendlyName: string; {@00A062A8}
begin
end;

procedure TXTracerFX.Render(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo); {@00A062D0}
begin
end;

procedure TXTracerFX.SetVectorProperty(const AName: string; Value, Value2, Value3, Value4: Single); {@00A062D4}
begin
end;

procedure TXTracerFX.GetVectorProperty(const AName: string; var Value, Value2, Value3, Value4: Single); {@00A06320}
begin
end;

function TXTracerFX.LoadFromStruct(AStruct: TOSWParserStruct): Boolean; {@00A0638C}
begin
end;

function TXTracerFX.SaveToStruct(AStruct: TOSWParserStruct): Boolean; {@00A06498}
begin
end;

function TXTracerFX.GetManager: TXTracerFXManager; {@00A065AC}
begin
end;

procedure TXTracerFX.SetManager(Manager: TXTracerFXManager); {@00A065BC}
begin
end;

procedure TXTracerFX.WriteToFiler(P0: TWriter); {@00A065F4}
begin
end;

procedure TXTracerFX.ReadFromFiler(P0: TReader); {@00A0663C}
begin
end;

destructor TXTracerParticle.Destroy; {@00A03464}
begin
end;

procedure TXTracerParticle.FreeParticle; {@00A034A8}
begin
end;

procedure TXTracerParticle.FreePoint(Point: TXTracerFXPoint); {@00A034BC}
begin
end;

function TXTracerParticle.GetPoint: TXTracerFXPoint;
begin
end;

procedure TXTracerParticle.AddPoint(const V: TAffineVector; KeyTime: Single); {@00A034D4}
begin
end;

procedure TXTracerParticle.DoProgress(const ProgressTime: TProgressTimes); {@00A03604}
begin
end;

procedure TXTracerParticle.CalcSortingFactor(var rci: TRenderContextInfo; Renderer: TXTracerFXRenderer); {@00A03A8C}
begin
end;

procedure TXTracerParticle.Render(var rci: TRenderContextInfo; Renderer: TXTracerFXRenderer); {@00A03AA8}
begin
end;

constructor TXTracerParticle.Create(P0: TXTracerFXManager); {@00A033D4}
begin
end;

constructor TXTracerFXLifePreset.Create; {@00A05E28}
begin
end;

procedure TXTracerFXLifePreset.Assign(Source: TXTracerFXLifePreset); {@00A05E78}
begin
end;

procedure TXTracerFXLifePreset.DisPerse; {@00A05EB8}
begin
end;

procedure TXTracerFXLifePreset.Clear; {@00A05F24}
begin
end;

function TXTracerFXLifePreset.LoadFromStruct(Node: TOSWParserStruct): Boolean; {@00A05F5C}
begin
end;

function TXTracerFXLifePreset.SaveToStruct(Node: TOSWParserStruct): Boolean; {@00A060CC}
begin
end;

constructor TXTracerFXManager.Create(AOwner: TComponent); {@00A04614}
begin
end;

destructor TXTracerFXManager.Destroy; {@00A04768}
begin
end;

procedure TXTracerFXManager.Assign(Source: TPersistent); {@00A047E0}
begin
end;

procedure TXTracerFXManager.SetupVector(const Value: TAffineVector); {@00A04A24}
begin
end;

procedure TXTracerFXManager.SetupVectorCameraFactor(Value: Single); {@00A04A8C}
begin
end;

procedure TXTracerFXManager.DoProgress(const ProgressTime: TProgressTimes); {@00A04AB0}
begin
end;

procedure TXTracerFXManager.SetCadencer(Value: TOSWCadencer); {@00A04AEC}
begin
end;

procedure TXTracerFXManager.SetRenderer(Value: TXTracerFXRenderer); {@00A04B18}
begin
end;

function TXTracerFXManager.GetPresetByIndex(Index: Integer): TXTracerFXLifePreset; {@00A04B44}
begin
end;

function TXTracerFXManager.GetPresetsCount: Integer; {@00A04B58}
begin
end;

function TXTracerFXManager.GetParticleByIndex(Index: Integer): TXTracerParticle;
begin
  Result := TXTracerParticle(FParticles[Index]);
end;

function TXTracerFXManager.GetParticlesCount: Integer;
begin
  Result := FParticles.Count;
end;

function TXTracerFXManager.GetMaterialName: string; {@00A04B7C}
begin
end;

procedure TXTracerFXManager.SetMaterialName(const Value: string); {@00A04B94}
begin
end;

function TXTracerFXManager.GetMaterialLibrary: TOSWMaterialLibrary; {@00A04BA0}
begin
end;

procedure TXTracerFXManager.SetMaterialLibrary(Value: TOSWMaterialLibrary); {@00A04BA8}
begin
end;

procedure TXTracerFXManager.FreePoint(Point: TXTracerFXPoint); {@00A04BB4}
begin
end;

procedure TXTracerFXManager.FreePoints(Points: TPersistentObjectList); {@00A04BC0}
begin
end;

function TXTracerFXManager.GetPoint: TXTracerFXPoint; {@00A04BD8}
begin
end;

function TXTracerFXManager.CreateParticle(TracerFX: TXTracerFX): TXTracerParticle; {@00A04C00}
begin
end;

procedure TXTracerFXManager.FreeParticle(Particle: TXTracerParticle); {@00A04C3C}
begin
end;

function TXTracerFXManager.LoadFromStruct(Node: TOSWParserStruct): Boolean; {@00A04C60}
begin
end;

function TXTracerFXManager.SaveToStruct(Node: TOSWParserStruct): Boolean; {@00A0526C}
begin
end;

procedure TXTracerFXManager.SetupTracerFX(TracerFX: TXTracerFX); {@00A057A8}
begin
end;

procedure TXTracerFXManager.SetupTracerPartiCE(Particle: TXTracerParticle); {@00A057C4}
begin
end;

procedure TXTracerFXManager.Clean; {@00A05880}
begin
end;

procedure TXTracerFXManager.CleanPresets; {@00A0589C}
begin
end;

function TXTracerFXManager.AddPreset(Index: Integer): TXTracerFXLifePreset; {@00A058B4}
begin
end;

procedure TXTracerFXManager.DeletePreset(Index: Integer);
begin
  FLifePresets.Delete(Index);
end;

constructor TXTracerFXRenderer.Create(AOwner: TComponent); {@00A05900}
begin
end;

destructor TXTracerFXRenderer.Destroy; {@00A05958}
begin
end;

procedure TXTracerFXRenderer.BuildList(var rci: TRenderContextInfo); {@00A05990}
begin
end;

procedure TXTracerFXRenderer.RegisterManager(Manager: TXTracerFXManager); {@00A05DE4}
begin
end;

procedure TXTracerFXRenderer.UnRegisterAll; {@00A05DF0}
begin
end;

procedure TXTracerFXRenderer.UnRegisterManager(Manager: TXTracerFXManager); {@00A05E1C}
begin
end;

function GetOrCreateTracerFX(ABaseSceneObject: TOSWBaseSceneObject; const S: string): TXTracerFX; {@00A032CC}
begin
end;

function GetTracerFX(Obj: TOSWBaseSceneObject; const Name: string): TXTracerFX; {@00A03370}
begin
end;

end.
