unit XTracerFX;

{$I oc3.inc}

{ Tracer (trail) effects: a manager per tracer library entry, one particle (a list of trail points) per scene object
  that carries a TXTracerFX effect, and the scene object that renders every manager.
  Ported from this repository's decomp/ recovery and the game binary (cossacks.exe). Routines whose original
  names are unknown keep their address (Sub_<VA>). }

interface

uses Classes, OSWVectorTypes, OSWMisc, OSWScene, OSWPersistentClasses, OSWTexture, OSWCadencer, OSWCollection,
  OSWSerializer;

type
  TXTracerFXManager = class;
  TXTracerFXRenderer = class;
  TXTracerFX = class;

  { Render mode of a manager; names from the game's name table (data 0x8FAF70). }
  TXTracerFXRenderMode = (tfxLineMode, tfxBillboardMode, tfxQuadMode);

  { Height query of the trail points (same shape as XParticleFX.TXRayCastFunction). }
  TXTracerRayCastFunction = procedure(const x, z: Single; var y: Single) of object;

  TXTracerFXPoint = class(TObject)
  private
    FPosition: TAffineVector;                    { 04 }
    FKeyTime: Single;                            { 10 }
    FKeyIndex: Integer;                          { 14 }
    FWidthScale: Single;                         { 18 }
    FDirection: TAffineVector;                   { 1C }
    FLength: Single;                             { 28 }
    FVertex: TAffineVector;                      { 2C }
    FColor: TVector;                             { 38 }
  end;

  { Life preset: colour and wave parameters of one key of the trail. }
  TXTracerFXLifePreset = class(TObject)
  private
    FColor: TVector;                             { 04 }
    FLifeTime: Single;                           { 14 }
    FMatTileLength: Single;                      { 18 }
    FTraceSize: Single;                          { 1C }
    FWaveLength: Single;                         { 20 }
    FAmplitude: Single;                          { 24 }
    FScaleRotation: Single;                      { 28 }
    FRotation: Single;                           { 2C }
  public
    constructor Create; virtual;
    { 0x88448C: copy }
    procedure Sub_0088448C(Source: TXTracerFXLifePreset);
    { 0x8844CC: randomise (dispersion preset) }
    procedure Sub_008844CC;
    { 0x884538: clear }
    procedure Sub_00884538;
    { 0x884570: load }
    function Sub_00884570(Node: TOSWParserStruct): Boolean;
    { 0x8846E0: save }
    function Sub_008846E0(Node: TOSWParserStruct): Boolean;
  end;

  { One trail: the points of one TXTracerFX effect. }
  TXTracerParticle = class(TObject)
  private
    FManager: TXTracerFXManager;                 { 04 }
    FTracerFX: TXTracerFX;                       { 08 }
    FMaxPoints: Integer;                         { 0C }
    FMinStep: Single;                            { 10 }
    FPoints: TPersistentObjectList;              { 14 }
    FOffset: TAffineVector;                      { 18 }
    FPhase: Single;                              { 24 }
    FMatOffset: Single;                          { 28 }
    FCameraDistance: Single;                     { 2C }
    FCenter: TAffineVector;                      { 30 }
    FFrequency: Single;                          { 3C }
    FMatScrollSpeed: Single;                     { 40 }
    FLifePreset: TXTracerFXLifePreset;           { 44 }
  public
    { VMT slot 0: render the trail }
    procedure Sub_008820E4(var rci: TRenderContextInfo; Renderer: TXTracerFXRenderer); virtual;
    { VMT slot 1 }
    constructor Create(AManager: TXTracerFXManager); virtual;
    destructor Destroy; override;
    { 0x881AE4: detach from the effect }
    procedure Sub_00881AE4;
    { 0x881AF8: give a point back to the manager's pool (or free it) }
    procedure Sub_00881AF8(Point: TXTracerFXPoint);
    { 0x881B10: append a point }
    procedure Sub_00881B10(const P: TAffineVector; KeyTime: Single);
    { 0x881C40: progress }
    procedure Sub_00881C40(const ProgressTime: TProgressTimes);
    { 0x8820C8: distance of the centre to the camera (sort key) }
    procedure Sub_008820C8(var rci: TRenderContextInfo; Renderer: TXTracerFXRenderer);
  end;

  TXTracerFXManager = class(TOSWCadenceAbleComponent)
  private
    FProgressTime: TProgressTimes;               { 30 }
    FCadencer: TOSWCadencer;                     { 40 }
    FPointPool: TPersistentObjectList;           { 44 }
  public { s9d: read by XDScriptDebug }
    FParticles: TPersistentObjectList;           { 48 }
  private
    FLifePresets: TPersistentObjectList;         { 4C }
    FSortList: TPersistentObjectList;            { 50 }
    FRenderer: TXTracerFXRenderer;               { 54 }
  public { s9d: written by XDScriptDebug }
    FRenderMode: TXTracerFXRenderMode;           { 58 }
  private
    FOnRayCast: TXTracerRayCastFunction;         { 60 }
    FMaterial: TOSWMaterial;                     { 68 }
    FMatScrollSpeed: Single;                     { 6C }
    FLineWidth: Single;                          { 70 }
    FFrequency: Single;                          { 74 }
    FMaxPoints: Integer;                         { 78 }
    FMinStep: Single;                            { 7C }
    FOffset: TAffineVector;                      { 80 }
    FUpVector: TAffineVector;                    { 8C }
    FUpVectorCameraFactor: Single;               { 98 }
    FAutoDivide: Boolean;                        { 9C }
    FRayCast: Boolean;                           { 9D }
    FRepeatable: Boolean;                        { 9E }
    FUseSorting: Boolean;                        { 9F }
    FInternSorting: Boolean;                     { A0 }
    FWriteZ: Boolean;                            { A1 }
    FSmoothAlphaEndLength: Single;               { A4 }
    FSmoothAlphaStartLength: Single;             { A8 }
    FSmoothEndColor: TVector;                    { AC }
    FSmoothStartColor: TVector;                  { BC }
    FDispersionMatScrollSpeed: Single;           { CC }
    FDispersionFrequency: Single;                { D0 }
    FDispersionLineWidth: Single;                { D4 }
    FDispersionOffset: TAffineVector;            { D8 }
    FDispersionPresset: TXTracerFXLifePreset;    { E4 }
    FDispersionPhaseOffset: Single;              { E8 }
    FDispersionMatOffset: Single;                { EC }
    FLibManagerName: String;                     { F0 }
  protected
    { VMT slot 12 (TOSWCadenceAbleComponent): progress every particle }
    procedure Sub_00890850(const ProgressTime: TProgressTimes); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
    { 0x883060: up vector (normalised; Y axis when null) }
    procedure Sub_00883060(const Value: TAffineVector);
    { 0x8830C8: up vector camera factor, clamped to [0, 1] }
    procedure Sub_008830C8(Value: Single);
    { 0x883128: cadencer }
    procedure Sub_00883128(Value: TOSWCadencer);
    { 0x883154: renderer }
    procedure Sub_00883154(Value: TXTracerFXRenderer);
    { 0x883180: life preset by index }
    function Sub_00883180(Index: Integer): TXTracerFXLifePreset;
    { 0x883194: life preset count }
    function Sub_00883194: Integer;
    { 0x88319C: material name }
    function Sub_0088319C: String;
    { 0x8831B4: material name }
    procedure Sub_008831B4(const Value: String);
    { 0x8831C0: material library }
    function Sub_008831C0: TOSWMaterialLibrary;
    { 0x8831C8: material library }
    procedure Sub_008831C8(Value: TOSWMaterialLibrary);
    { 0x8831D4: return a point to the pool }
    procedure Sub_008831D4(Point: TXTracerFXPoint);
    { 0x8831E0: move every point of a list to the pool }
    procedure Sub_008831E0(Points: TPersistentObjectList);
    { 0x8831F8: a point from the pool (or a new one) }
    function Sub_008831F8: TXTracerFXPoint;
    { 0x883220: new particle of an effect }
    function Sub_00883220(TracerFX: TXTracerFX): TXTracerParticle;
    { 0x88325C: remove a particle }
    procedure Sub_0088325C(Particle: TXTracerParticle);
    { 0x883280: load }
    function Sub_00883280(Node: TOSWParserStruct): Boolean;
    { 0x88388C: save }
    function Sub_0088388C(Node: TOSWParserStruct): Boolean;
    { 0x883DC8: attach an effect }
    procedure Sub_00883DC8(TracerFX: TXTracerFX);
    { 0x883DE4: initialise a particle from the dispersion parameters }
    procedure Sub_00883DE4(Particle: TXTracerParticle);
    { 0x883EA0: free every particle }
    procedure Sub_00883EA0;
    { 0x883EBC: clear the life presets }
    procedure Sub_00883EBC;
    { 0x883ED4: insert a life preset (Index < 0 or past the end: append) }
    function Sub_00883ED4(Index: Integer): TXTracerFXLifePreset;
    property RenderMode: TXTracerFXRenderMode read FRenderMode write FRenderMode;
    property OnRayCast: TXTracerRayCastFunction read FOnRayCast write FOnRayCast;
    property Material: TOSWMaterial read FMaterial;
    property LibManagerName: String read FLibManagerName write FLibManagerName;
  end;

  { The tracer effect renderer; FRightVector/FUpVector/FViewVector are the camera axes taken from the model-view
    matrix at render time. }
  TXTracerFXRenderer = class(TOSWBaseSceneObject)
  private
    FManagerList: TPersistentObjectList;         { A0 }
    FRightVector: TAffineVector;                 { A4 }
    FUpVector: TAffineVector;                    { B0 }
    FViewVector: TAffineVector;                  { BC }
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    { VMT slot 36 (TOSWBaseSceneObject): render every manager }
    procedure Sub_004C9A0C(var rci: TRenderContextInfo); override;
    { 0x8843F8: add a manager }
    procedure Sub_008843F8(Manager: TXTracerFXManager);
    { 0x884404: detach every manager }
    procedure Sub_00884404;
    { 0x884430: remove a manager }
    procedure Sub_00884430(Manager: TXTracerFXManager);
  end;

  { The tracer effect of a scene object (VMT 0x8814AC). }
  TXTracerFX = class(TOSWObjectPostEffect)
  private
    FParticle: TXTracerParticle;                 { 10 }
    FSceneObject: TOSWBaseSceneObject;           { 14 }
    FReserved18: Cardinal;                       { 18 }
  public
    procedure WriteToFiler(Writer: TWriter); override;
    procedure ReadFromFiler(Reader: TReader); override;
    constructor Create(AOwner: TOSWCollection); override;
    destructor Destroy; override;
    class function FriendlyName: AnsiString; override;
    class function FriendlyDescription: AnsiString; override;
    { VMT slot 13 (introduced at 0x4CC5F8): empty override (0x884890) }
    procedure Sub_004CC5F8(const ProgressTime: TProgressTimes); override;
    { VMT slot 18 (introduced at 0x4CC7BC): set a named parameter (0x8848E8) }
    procedure Sub_004CC7BC(const Name: AnsiString; X, Y, Z, W: Single); override;
    { VMT slot 24 (introduced at 0x4CC748): get a named parameter (0x884934) }
    procedure Sub_004CC748(const Name: AnsiString; var X, Y, Z, W: Single); override;
    { VMT slot 26 (introduced at 0x4CC5FC): load (0x8849A0) }
    function Sub_004CC5FC(Struct: TOSWParserStruct): Boolean; override;
    { VMT slot 27 (introduced at 0x4CC670): save (0x884AAC) }
    function Sub_004CC670(Struct: TOSWParserStruct): Boolean; override;
    { VMT slot 34 (introduced at 0x4CCB4C): empty override (0x8848E4) }
    procedure Sub_004CCB4C(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo); override;
    { 0x884BC0: manager of the particle }
    function Sub_00884BC0: TXTracerFXManager;
    { 0x884BD0: attach to a manager }
    procedure Sub_00884BD0(Manager: TXTracerFXManager);
  end;

{ 0x881908: the tracer effect of a scene object (by name when Name <> ''), created when missing }
function Sub_00881908(Obj: TOSWBaseSceneObject; const Name: String): TXTracerFX;
{ 0x8819AC: the tracer effect of a scene object (by name when Name <> ''), nil when missing }
function Sub_008819AC(Obj: TOSWBaseSceneObject; const Name: String): TXTracerFX;

var
  { Render mode names (data 0x8FAF70; the unit finalization 0x884CFC releases them, initialization 0x884D44 only
    counts the unit in). }
  XTracerFXRenderModeNames: array[TXTracerFXRenderMode] of AnsiString = ('tfxLineMode', 'tfxBillboardMode',
    'tfxQuadMode');

implementation

uses D7Compare, SysUtils, OC3Random, OSWOpenGL, OSWState, OSWGeometry, XMath, XParticleFX;

const
  { Vector constants of the geometry unit read through the pointers 0x8FC308 / 0x8FC834 / 0x8FC6BC / 0x8FBD00. }
  cNullVector: TAffineVector = (0, 0, 0);            { 0x8F4A98 }
  cXVector: TAffineVector = (1, 0, 0);               { 0x8F4A68 }
  cYVector: TAffineVector = (0, 1, 0);               { 0x8F4A74 }
  cNullHmgVector: TVector = (0, 0, 0, 0);            { 0x8F4B04 }
  { Default colour of a life preset (data 0x8FAF60). }
  cLifePresetColor: TVector = (1, 1, 1, 1);
  { 2*Pi (extended data 0x882C40) }
  c2Pi: Extended = 2 * Pi;
  { Key time of a point whose key has no life time: the Single $3F800054 (1.00001) stored by 0x882009. }
  cKeyTimeOverRaw: Cardinal = $3F800054;

{ Private copies of tiny vector routines of the geometry unit (x87 code path of the game). }

function V3Add(const A, B: TAffineVector): TAffineVector;              { 0x4A2338 }
begin
  Result[0] := A[0] + B[0]; Result[1] := A[1] + B[1]; Result[2] := A[2] + B[2];
end;

function V3Sub(const A, B: TAffineVector): TAffineVector;              { 0x4A2504 }
begin
  Result[0] := A[0] - B[0]; Result[1] := A[1] - B[1]; Result[2] := A[2] - B[2];
end;

function V3Scale(const A: TAffineVector; F: Single): TAffineVector;   { 0x4A368C }
begin
  Result[0] := A[0] * F; Result[1] := A[1] * F; Result[2] := A[2] * F;
end;

procedure V3ScaleInPlace(var A: TAffineVector; F: Single);             { 0x4A35D4 }
begin
  A[0] := A[0] * F; A[1] := A[1] * F; A[2] := A[2] * F;
end;

function V4Scale(const A: TVector; F: Single): TVector;               { 0x4A36CC }
begin
  Result[0] := A[0] * F; Result[1] := A[1] * F; Result[2] := A[2] * F; Result[3] := A[3] * F;
end;

function V4Add(const A, B: TVector): TVector;                         { 0x4A238C }
begin
  Result[0] := A[0] + B[0]; Result[1] := A[1] + B[1]; Result[2] := A[2] + B[2]; Result[3] := A[3] + B[3];
end;

function V3Length(const A: TAffineVector): Single;                    { 0x4A31FC }
begin
  Result := Sqrt(A[0] * A[0] + A[1] * A[1] + A[2] * A[2]);
end;

function V3Norm(const A: TAffineVector): Single;                      { 0x4A3264 }
begin
  Result := A[0] * A[0] + A[1] * A[1] + A[2] * A[2];
end;

function V3Distance(const A, B: TAffineVector): Single;               { 0x4A3910 }
begin
  Result := Sqrt(Sqr(A[0] - B[0]) + Sqr(A[1] - B[1]) + Sqr(A[2] - B[2]));
end;

function V3Distance2(const A, B: TAffineVector): Single;              { 0x4A3950 }
begin
  Result := Sqr(A[0] - B[0]) + Sqr(A[1] - B[1]) + Sqr(A[2] - B[2]);
end;

function V3Dot(const A, B: TAffineVector): Single;                    { 0x4A29D0 }
begin
  Result := A[0] * B[0] + A[1] * B[1] + A[2] * B[2];
end;

function V3Cross(const A, B: TAffineVector): TAffineVector;           { 0x4A2A60 }
begin
  Result[0] := A[1] * B[2] - A[2] * B[1];
  Result[1] := A[2] * B[0] - A[0] * B[2];
  Result[2] := A[0] * B[1] - A[1] * B[0];
end;

function V3Normalize(const A: TAffineVector): TAffineVector;          { 0x4A3308 (x87 path) }
var
  Inv: Extended;
begin
  Inv := 1 / Sqrt(A[0] * A[0] + A[1] * A[1] + A[2] * A[2]);
  Result[0] := Inv * A[0];
  Result[1] := Inv * A[1];
  Result[2] := Inv * A[2];
end;

function V3Lerp(const A, B: TAffineVector; T: Single): TAffineVector; { 0x4A2C00 }
begin
  Result[0] := (B[0] - A[0]) * T + A[0];
  Result[1] := (B[1] - A[1]) * T + A[1];
  Result[2] := (B[2] - A[2]) * T + A[2];
end;

function V4Lerp(const A, B: TVector; T: Single): TVector;             { 0x4A2DB0 }
begin
  Result[0] := (B[0] - A[0]) * T + A[0];
  Result[1] := (B[1] - A[1]) * T + A[1];
  Result[2] := (B[2] - A[2]) * T + A[2];
  Result[3] := (B[3] - A[3]) * T + A[3];
end;

function V3FromV4(const A: TVector): TAffineVector;                   { 0x4A215C }
begin
  Result[0] := A[0]; Result[1] := A[1]; Result[2] := A[2];
end;

function LerpS(Start, Stop, T: Single): Single;                       { 0x4A2B6C }
begin
  Result := (Stop - Start) * T + Start;
end;

function TruncS(V: Single): Integer;                                  { 0x4A698C (fistp, truncating) }
begin
  Result := Trunc(V);
end;

function FracE(V: Extended): Extended;                                { 0x4A69D8 (frndint, truncating) }
begin
  Result := V - Int(V);
end;

function ClampS(V, AMin, AMax: Single): Single;                       { 0x4A6E64 (x87 path) }
begin
  if NotTrue(V >= AMin) then Result := AMin  { 4A6E9C }
  else if V > AMax then Result := AMax
  else Result := V;
end;

{ Single -> Extended (an x87 fld of the Single; FPC refuses a value typecast between float sizes). }
function Ext(const X: Single): Extended; inline;
begin
  Result := X;
end;

function ExtD(const X: Double): Extended; inline;
begin
  Result := X;
end;

function CameraPos(var rci: TRenderContextInfo): TAffineVector;
begin
  Result := V3FromV4(rci.cameraPosition);
end;

function PointOf(List: TPersistentObjectList; Index: Integer): TXTracerFXPoint;
begin
  Result := TXTracerFXPoint(List.Sub_0089DF30(Index));
end;

{ standalone }

function Sub_00881908(Obj: TOSWBaseSceneObject; const Name: String): TXTracerFX;
var
  Effects: TOSWObjectEffects;
  I: Integer;
begin
  Effects := Obj.Effects;
  if Name = '' then
  begin
    I := Effects.IndexOfClass(TXTracerFX);
    if I >= 0 then
      Result := TXTracerFX(Effects.Items[I])
    else
      Result := TXTracerFX.Create(Obj.Effects);
  end
  else
  begin
    I := Effects.IndexOfNameAndClass(Name, TXTracerFX);
    if I >= 0 then
      Result := Effects.Items[I] as TXTracerFX
    else
    begin
      Result := TXTracerFX.Create(Obj.Effects);
      Result.SetName(Name);
    end;
  end;
end;

function Sub_008819AC(Obj: TOSWBaseSceneObject; const Name: String): TXTracerFX;
var
  Effects: TOSWObjectEffects;
  I: Integer;
begin
  Effects := Obj.Effects;
  if Name = '' then
  begin
    I := Effects.IndexOfClass(TXTracerFX);
    if I >= 0 then
      Result := TXTracerFX(Effects.Items[I])
    else
      Result := nil;
  end
  else
  begin
    I := Effects.IndexOfNameAndClass(Name, TXTracerFX);
    if I >= 0 then
      Result := Effects.Items[I] as TXTracerFX
    else
      Result := nil;
  end;
end;

{ TXTracerFXLifePreset }

{ 0x88443C }
constructor TXTracerFXLifePreset.Create;
begin
  FLifeTime := 1;
  FColor := cLifePresetColor;
  FTraceSize := 0.5;
  FWaveLength := 0;
  FAmplitude := 0;
  FMatTileLength := 1;
end;

procedure TXTracerFXLifePreset.Sub_0088448C(Source: TXTracerFXLifePreset);
begin
  if Source = nil then Exit;
  FColor := Source.FColor;
  FLifeTime := Source.FLifeTime;
  FMatTileLength := Source.FMatTileLength;
  FTraceSize := Source.FTraceSize;
  FWaveLength := Source.FWaveLength;
  FAmplitude := Source.FAmplitude;
  FScaleRotation := Source.FScaleRotation;
  FRotation := Source.FRotation;
end;

procedure TXTracerFXLifePreset.Sub_008844CC;
begin
  FColor := V4Scale(FColor, Random);
  FLifeTime := Random * FLifeTime;
  FMatTileLength := Random * FMatTileLength;
  FTraceSize := Random * FTraceSize;
  FWaveLength := Random * FWaveLength;
  FAmplitude := Random * FAmplitude;
end;

procedure TXTracerFXLifePreset.Sub_00884538;
begin
  FColor := cNullHmgVector;
  FLifeTime := 0;
  FMatTileLength := 0;
  FTraceSize := 0;
  FWaveLength := 0;
  FAmplitude := 0;
  FScaleRotation := 0;
  FRotation := 0;
end;

function TXTracerFXLifePreset.Sub_00884570(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if Node = nil then Exit;
  FColor := Node.Sub_008968D4('Color', cLifePresetColor, 4);
  FLifeTime := Node.Sub_00896B1C('LifeTime', 1);
  FMatTileLength := Node.Sub_00896B1C('MatTileLength', 1);
  FTraceSize := Node.Sub_00896B1C('TraceSize', 0.5);
  FWaveLength := Node.Sub_00896B1C('WaveLength', 0);
  FAmplitude := Node.Sub_00896B1C('Amplitude', 0);
  FScaleRotation := Node.Sub_00896B1C('ScaleRotation', 0);
  FRotation := Node.Sub_00896B1C('Rotation', 0);
  Result := True;
end;

function TXTracerFXLifePreset.Sub_008846E0(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if Node = nil then Exit;
  Node.Sub_00896F1C('Color', FColor, 4);
  Node.Sub_0089713C('LifeTime', FLifeTime);
  Node.Sub_0089713C('MatTileLength', FMatTileLength);
  Node.Sub_0089713C('TraceSize', FTraceSize);
  Node.Sub_0089713C('WaveLength', FWaveLength);
  Node.Sub_0089713C('Amplitude', FAmplitude);
  Node.Sub_0089713C('ScaleRotation', FScaleRotation);
  Node.Sub_0089713C('Rotation', FRotation);
end;

{ TXTracerParticle }

{ 0x881A10 }
constructor TXTracerParticle.Create(AManager: TXTracerFXManager);
begin
  FManager := AManager;
  FPoints := TPersistentObjectList.Create;
  FPoints.OwnsItems := False;
  FLifePreset := TXTracerFXLifePreset.Create;
  FMaxPoints := 20;
  FMinStep := 1;
  FOffset := cNullVector;
  FCameraDistance := 0;
  inherited Create;
end;

{ 0x881AA0 }
destructor TXTracerParticle.Destroy;
begin
  if FManager <> nil then
    FManager.Sub_0088325C(Self);
  FPoints.Sub_0089E1B4;
  FLifePreset.Free;
  inherited Destroy;
end;

procedure TXTracerParticle.Sub_00881AE4;
begin
  if FTracerFX = nil then Exit;
  FTracerFX.FParticle := nil;
  FTracerFX := nil;
end;

procedure TXTracerParticle.Sub_00881AF8(Point: TXTracerFXPoint);
begin
  if FManager <> nil then
    FManager.Sub_008831D4(Point)
  else
    Point.Free;
end;

procedure TXTracerParticle.Sub_00881B10(const P: TAffineVector; KeyTime: Single);
var
  N, L: TXTracerFXPoint;
  R1, R2, T1: Extended;
begin
  N := FManager.Sub_008831F8;
  N.FPosition := P;
  N.FKeyTime := KeyTime;
  N.FKeyIndex := 0;
  R1 := Random;
  T1 := R1 * FLifePreset.FRotation;
  R2 := Random;
  N.FWidthScale := (R2 - 0.5) * FLifePreset.FScaleRotation + T1;
  N.FDirection := cXVector;
  N.FLength := 0;
  if FPoints.Count > 0 then
  begin
    L := TXTracerFXPoint(FPoints.Sub_0089DFCC);
    L.FDirection := V3Sub(P, L.FPosition);
    L.FLength := V3Length(L.FDirection);
    if L.FLength = 0 then
      L.FDirection := cXVector
    else
      L.FDirection := V3Scale(L.FDirection, 1 / L.FLength);
  end;
  FPoints.Sub_0089DD90(N);
end;

procedure TXTracerParticle.Sub_00881C40(const ProgressTime: TProgressTimes);
var
  V, W: TAffineVector;
  Prev, Last, P: TXTracerFXPoint;
  Q: TXTracerFXLifePreset;
  A, B, C, KeyTime: Single;
  I, N: Integer;
begin
  FPhase := FracE(ExtD(ProgressTime.deltaTime) * FFrequency + FPhase);
  FMatOffset := FracE(ExtD(ProgressTime.deltaTime) * FMatScrollSpeed + FMatOffset);
  if FTracerFX <> nil then
  begin
    if FManager.FLifePresets.Count = 0 then
    begin
      FManager.Sub_008831E0(FPoints);
      Exit;
    end;
    V := V3Add(V3FromV4(FTracerFX.FSceneObject.Sub_004CA428), FOffset);
    if FPoints.Count > 1 then
    begin
      Prev := PointOf(FPoints, FPoints.Count - 2);
      Last := PointOf(FPoints, FPoints.Count - 1);
      B := V3Distance(Last.FPosition, Prev.FPosition);
      Prev.FDirection := V3Sub(V, Prev.FPosition);
      A := V3Length(Prev.FDirection);
      Prev.FLength := A;
      if A = 0 then
        Prev.FDirection := cXVector
      else
        Prev.FDirection := V3Scale(Prev.FDirection, 1 / A);
      C := FManager.Sub_00883180(0).FMatTileLength;
      if C <> 0 then
        FMatOffset := FMatOffset - (Ext(A) - B) / C;
      C := FManager.Sub_00883180(0).FWaveLength;
      if C <> 0 then
        FPhase := FPhase - (Ext(A) - B) / C;
      if A > FMinStep then
      begin
        if FManager.FAutoDivide then
        begin
          Last.FPosition := V3Add(Prev.FPosition, V3Scale(Prev.FDirection, FMinStep));
          Last.FKeyTime := Prev.FKeyTime;
          W := Last.FPosition;
          KeyTime := Prev.FKeyTime;
          N := TruncS(A / FMinStep);
          for I := 0 to N - 1 do
            Sub_00881B10(V3Lerp(W, V, (I + 1) / N), LerpS(KeyTime, 0, I / N));
        end
        else
        begin
          Last.FPosition := V;
          Last.FKeyTime := 0;
          Sub_00881B10(V, 0);
        end;
      end
      else
      begin
        Last.FPosition := V;
        Last.FKeyTime := 0;
      end;
    end
    else
      Sub_00881B10(V, 0);
  end
  else if (FPoints.Count <= 1) or (FManager.FLifePresets.Count = 0) then
  begin
    Free;
    Exit;
  end;
  for I := FPoints.Count - FMaxPoints - 1 downto 0 do
  begin
    P := PointOf(FPoints, I);
    Sub_00881AF8(P);
    FPoints.Sub_0089DE54(I);
  end;
  FCenter := cNullVector;
  for I := FPoints.Count - 1 downto 0 do
  begin
    P := PointOf(FPoints, I);
    Q := FManager.Sub_00883180(P.FKeyIndex mod FManager.FLifePresets.Count);
    if Q.FLifeTime > 0 then
      P.FKeyTime := ExtD(ProgressTime.deltaTime) / (Ext(Q.FLifeTime) + FLifePreset.FLifeTime) + P.FKeyTime
    else
      P.FKeyTime := PSingle(@cKeyTimeOverRaw)^;
    if P.FKeyTime > 1 then
    begin
      P.FKeyIndex := (P.FKeyIndex + 1) mod FManager.FLifePresets.Count;
      if (P.FKeyIndex = 0) and (not FManager.FRepeatable or (FTracerFX = nil)) then
      begin
        Sub_00881AF8(P);
        FPoints.Sub_0089DE54(I);
        Continue;
      end;
      P.FKeyTime := 0;
    end;
    FCenter := V3Add(FCenter, P.FPosition);
  end;
  if FPoints.Count > 0 then
    V3ScaleInPlace(FCenter, 1 / FPoints.Count);
end;

procedure TXTracerParticle.Sub_008820C8(var rci: TRenderContextInfo; Renderer: TXTracerFXRenderer);
begin
  FCameraDistance := V3Distance(FCenter, CameraPos(rci));
end;

{ 0x8820E4 (VMT slot 0) }
procedure TXTracerParticle.Sub_008820E4(var rci: TRenderContextInfo; Renderer: TXTracerFXRenderer);
var
  KeyCount, I, J, N: Integer;
  Cur, Nxt: TXTracerFXLifePreset;
  It: TXTracerFXPoint;
  S14, Len, S1C, S20, S24: Single;
  Amp, Rot, SinV: Extended;
  Flip: Boolean;
  List: TPersistentObjectList;
  Col, Col2: TVector;
  V54, V60, V6C, V78, V84, V90, V9C, VA8, VB4: TAffineVector;
  M: TMatrix;
  SavedColor: TVector;
  SavedNormal: TAffineVector;
begin
  KeyCount := FManager.FLifePresets.Count;
  N := FPoints.Count;
  if (N <= 1) or (KeyCount <= 0) then Exit;
  Len := 0;
  for I := 0 to N - 2 do
    Len := V3Distance(PointOf(FPoints, I).FPosition, PointOf(FPoints, I + 1).FPosition) + Len;
  if Len <= 0 then Exit;
  glGetFloatv(GL_CURRENT_COLOR, @SavedColor);
  glGetFloatv(GL_CURRENT_NORMAL, @SavedNormal);
  case FManager.FRenderMode of
    tfxBillboardMode: glBegin(GL_TRIANGLE_STRIP);
    tfxLineMode: glBegin(GL_LINE_STRIP);
    tfxQuadMode: glBegin(GL_TRIANGLES);
  end;
  S14 := 0;
  S20 := FMatOffset;
  S24 := Ext(FPhase * 2) * Pi;
  V90 := Sub_00510528(TXTracerFXPoint(FPoints.Sub_0089DFCC).FPosition, PointOf(FPoints, FPoints.Count - 2).FPosition);
  Flip := True;
  for I := FPoints.Count - 1 downto 0 do
  begin
    It := PointOf(FPoints, I);
    Cur := FManager.Sub_00883180(It.FKeyIndex mod KeyCount);
    Nxt := FManager.Sub_00883180((It.FKeyIndex + 1) mod KeyCount);
    S14 := S14 + It.FLength;
    V84 := Sub_00510528(It.FPosition, CameraPos(rci));
    V84 := V3Normalize(V3Lerp(FManager.FUpVector, V84, FManager.FUpVectorCameraFactor));
    if I > 0 then
    begin
      V9C := It.FDirection;
      if (V3Norm(V9C) > 0) and (V3Norm(V90) > 0) and ((V3Dot(V9C, V90) > 0) xor Flip) then
        Flip := not Flip;
      V90 := V9C;
    end;
    if Flip then
      VA8 := V3Cross(V84, V9C)
    else
      VA8 := V3Cross(V9C, V84);
    S1C := LerpS(Cur.FWaveLength, Nxt.FWaveLength, It.FKeyTime) + FLifePreset.FWaveLength;
    if S1C <> 0 then
    begin
      S24 := c2Pi * It.FLength / S1C + S24;
      Amp := Ext(LerpS(Cur.FAmplitude, Nxt.FAmplitude, It.FKeyTime)) + FLifePreset.FAmplitude;
      SinV := Sin(Ext(S14) / Len * Pi);
      VB4 := V3Add(It.FPosition, V3Scale(VA8, Cos(Ext(S24)) * SinV * Amp));
    end
    else
      VB4 := It.FPosition;
    Col := V4Add(FLifePreset.FColor, V4Lerp(Cur.FColor, Nxt.FColor, It.FKeyTime));
    if S14 < FManager.FSmoothAlphaEndLength then
    begin
      S1C := S14 / FManager.FSmoothAlphaEndLength;
      Col2 := V4Lerp(Col, FManager.FSmoothEndColor, FManager.FSmoothEndColor[3]);
      Col := V4Lerp(Col, Col2, S1C);
      Col[3] := S1C;
    end;
    if Len - FManager.FSmoothAlphaStartLength < S14 then
    begin
      S1C := (Len - S14) / FManager.FSmoothAlphaStartLength;
      Col2 := V4Lerp(Col, FManager.FSmoothStartColor, FManager.FSmoothStartColor[3]);
      Col := V4Lerp(Col, Col2, S1C);
      Col[3] := S1C;
    end;
    case FManager.FRenderMode of
      tfxBillboardMode:
        begin
          glColor4fv(@Col);
          glNormal3fv(@V84);
          V3ScaleInPlace(VA8, LerpS(Cur.FTraceSize, Nxt.FTraceSize, It.FKeyTime) + FLifePreset.FTraceSize);
          V54 := V3Add(VB4, VA8);
          V60 := V3Sub(VB4, VA8);
          S1C := LerpS(Cur.FMatTileLength, Nxt.FMatTileLength, It.FKeyTime) + FLifePreset.FMatTileLength;
          if S1C <> 0 then
            S20 := It.FLength / S1C + S20;
          if FManager.FRayCast and Assigned(FManager.FOnRayCast) then
          begin
            FManager.FOnRayCast(V54[0], V54[2], V54[1]);
            FManager.FOnRayCast(V60[0], V60[2], V60[1]);
          end;
          glTexCoord2f(0, S20);
          glVertex3fv(@V54);
          glTexCoord2f(1, S20);
          glVertex3fv(@V60);
        end;
      tfxLineMode:
        begin
          glColor4fv(@Col);
          if FManager.FRayCast and Assigned(FManager.FOnRayCast) then
            FManager.FOnRayCast(VB4[0], VB4[2], VB4[1]);
          glVertex3fv(@VB4);
        end;
      tfxQuadMode:
        begin
          It.FVertex := VB4;
          It.FColor := Col;
        end;
    end;
  end;
  if FManager.FRenderMode = tfxQuadMode then
  begin
    if FManager.FInternSorting then
    begin
      List := FManager.FSortList;
      List.Clear;
      List.Sub_0089DDF4(FPoints);
      for I := 0 to List.Count - 1 do
      begin
        S14 := V3Distance2(PointOf(List, I).FPosition, CameraPos(rci));
        for J := I + 1 to List.Count - 2 do
        begin
          S1C := V3Distance2(PointOf(List, J).FPosition, CameraPos(rci));
          if S1C < S14 then
          begin
            S14 := S1C;
            List.Sub_0089DEC0(I, J);
          end;
        end;
      end;
    end
    else
      List := FPoints;
    for I := List.Count - 1 downto 0 do
    begin
      It := PointOf(List, I);
      Cur := FManager.Sub_00883180(It.FKeyIndex mod KeyCount);
      Nxt := FManager.Sub_00883180((It.FKeyIndex + 1) mod KeyCount);
      VA8 := Renderer.FRightVector;
      V9C := Renderer.FUpVector;
      V3ScaleInPlace(VA8, (LerpS(Cur.FTraceSize, Nxt.FTraceSize, It.FKeyTime) + FLifePreset.FTraceSize) * 0.5);
      V3ScaleInPlace(V9C, (LerpS(Cur.FTraceSize, Nxt.FTraceSize, It.FKeyTime) + FLifePreset.FTraceSize) * 0.5);
      Rot := Ext(LerpS(Cur.FScaleRotation, Nxt.FScaleRotation, It.FKeyTime)) * It.FWidthScale;
      S1C := LerpS(Cur.FRotation, Nxt.FRotation, It.FKeyTime) + Rot;
      M := Sub_004A3F34(Renderer.FViewVector, S1C);
      VA8 := Sub_004A4910(VA8, M);
      V9C := Sub_004A4910(V9C, M);
      V54 := V3Sub(V3Sub(It.FVertex, VA8), V9C);
      V60 := V3Add(V3Sub(It.FVertex, VA8), V9C);
      V6C := V3Add(V3Add(It.FVertex, VA8), V9C);
      V78 := V3Sub(V3Add(It.FVertex, VA8), V9C);
      glColor4fv(@It.FColor);
      glTexCoord2f(0, 0);
      glVertex3fv(@V54);
      glTexCoord2f(1, 0);
      glVertex3fv(@V60);
      glTexCoord2f(1, 1);
      glVertex3fv(@V6C);
      glTexCoord2f(0, 0);
      glVertex3fv(@V54);
      glTexCoord2f(1, 1);
      glVertex3fv(@V6C);
      glTexCoord2f(0, 1);
      glVertex3fv(@V78);
    end;
  end;
  glEnd;
  glNormal3fv(@SavedNormal);
  glColor4fv(@SavedColor);
end;

{ TXTracerFXManager }

{ 0x882C50 }
constructor TXTracerFXManager.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FMaterial := TOSWMaterial.Create(nil);
  FDispersionPresset := TXTracerFXLifePreset.Create;
  FDispersionPresset.Sub_00884538;
  FPointPool := TPersistentObjectList.Create;
  FPointPool.OwnsItems := False;
  FPointPool.Sub_0089E0C8($100);
  FParticles := TPersistentObjectList.Create;
  FLifePresets := TPersistentObjectList.Create;
  FSortList := TPersistentObjectList.Create;
  FSortList.OwnsItems := False;
  FMaxPoints := 20;
  FMinStep := 1;
  FMatScrollSpeed := 0;
  FFrequency := 0;
  FLineWidth := 1;
  FOffset := cNullVector;
  FUpVector := cYVector;
  FUpVectorCameraFactor := 0;
  FRayCast := False;
  FUseSorting := False;
  FInternSorting := False;
  FWriteZ := False;
  FAutoDivide := False;
  FLibManagerName := '';
end;

{ 0x882DA4 }
destructor TXTracerFXManager.Destroy;
begin
  Sub_00883128(nil);
  Sub_00883154(nil);
  Sub_00883EA0;
  Sub_00883EBC;
  FPointPool.Sub_0089E1B4;
  FParticles.Free;
  FMaterial.Free;
  FLifePresets.Sub_0089E1B4;
  FDispersionPresset.Free;
  FSortList.Free;
  inherited Destroy;
end;

{ 0x882E1C }
procedure TXTracerFXManager.Assign(Source: TPersistent);
var
  S: TXTracerFXManager;
  I: Integer;
begin
  if Source is TXTracerFXManager then
  begin
    S := TXTracerFXManager(Source);
    Sub_00883128(S.FCadencer);
    Sub_00883154(S.FRenderer);
    FOnRayCast := S.FOnRayCast;
    Sub_00883EA0;
    Sub_00883EBC;
    for I := 0 to S.Sub_00883194 - 1 do
      Sub_00883ED4(-1).Sub_0088448C(S.Sub_00883180(I));
    FRenderMode := S.FRenderMode;
    Sub_008831C8(S.Sub_008831C0);
    Sub_008831B4(S.Sub_0088319C);
    FMatScrollSpeed := S.FMatScrollSpeed;
    FFrequency := S.FFrequency;
    FMaxPoints := S.FMaxPoints;
    FMinStep := S.FMinStep;
    FOffset := S.FOffset;
    FAutoDivide := S.FAutoDivide;
    Sub_00883060(S.FUpVector);
    Sub_008830C8(S.FUpVectorCameraFactor);
    FRayCast := S.FRayCast;
    FRepeatable := S.FRepeatable;
    FUseSorting := S.FUseSorting;
    FInternSorting := S.FInternSorting;
    FWriteZ := S.FWriteZ;
    FLineWidth := S.FLineWidth;
    FSmoothAlphaStartLength := S.FSmoothAlphaStartLength;
    FSmoothAlphaEndLength := S.FSmoothAlphaEndLength;
    FSmoothStartColor := S.FSmoothStartColor;
    FSmoothEndColor := S.FSmoothEndColor;
    FDispersionLineWidth := S.FDispersionLineWidth;
    FDispersionMatScrollSpeed := S.FDispersionMatScrollSpeed;
    FDispersionFrequency := S.FDispersionFrequency;
    FDispersionOffset := S.FDispersionOffset;
    FDispersionPhaseOffset := S.FDispersionPhaseOffset;
    FDispersionMatOffset := S.FDispersionMatOffset;
    FLibManagerName := S.FLibManagerName;
  end;
end;

procedure TXTracerFXManager.Sub_00883060(const Value: TAffineVector);
begin
  if Sub_0050FD4C(Value, cNullVector) then
    FUpVector := cYVector
  else
    FUpVector := V3Normalize(Value);
end;

procedure TXTracerFXManager.Sub_008830C8(Value: Single);
begin
  FUpVectorCameraFactor := ClampS(Value, 0, 1);
end;

{ 0x8830EC (VMT slot 12) }
procedure TXTracerFXManager.Sub_00890850(const ProgressTime: TProgressTimes);
var
  I: Integer;
begin
  FProgressTime := ProgressTime;
  for I := FParticles.Count - 1 downto 0 do
    TXTracerParticle(FParticles.Sub_0089DF30(I)).Sub_00881C40(ProgressTime);
end;

procedure TXTracerFXManager.Sub_00883128(Value: TOSWCadencer);
begin
  if FCadencer = Value then Exit;
  if FCadencer <> nil then
    FCadencer.Sub_0050ABEC(Self);
  FCadencer := Value;
  if FCadencer <> nil then
    FCadencer.Sub_0050ABAC(Self);
end;

procedure TXTracerFXManager.Sub_00883154(Value: TXTracerFXRenderer);
begin
  if FRenderer = Value then Exit;
  if FRenderer <> nil then
    FRenderer.Sub_00884430(Self);
  FRenderer := Value;
  if FRenderer <> nil then
    FRenderer.Sub_008843F8(Self);
end;

function TXTracerFXManager.Sub_00883180(Index: Integer): TXTracerFXLifePreset;
begin
  Result := TXTracerFXLifePreset(FLifePresets.Sub_0089DF30(Index));
end;

function TXTracerFXManager.Sub_00883194: Integer;
begin
  Result := FLifePresets.Count;
end;

function TXTracerFXManager.Sub_0088319C: String;
begin
  Result := FMaterial.LibMaterialName;
end;

procedure TXTracerFXManager.Sub_008831B4(const Value: String);
begin
  FMaterial.LibMaterialName := Value;
end;

function TXTracerFXManager.Sub_008831C0: TOSWMaterialLibrary;
begin
  Result := FMaterial.MaterialLibrary;
end;

procedure TXTracerFXManager.Sub_008831C8(Value: TOSWMaterialLibrary);
begin
  FMaterial.MaterialLibrary := Value;
end;

procedure TXTracerFXManager.Sub_008831D4(Point: TXTracerFXPoint);
begin
  FPointPool.Sub_0089E558(Point);
end;

procedure TXTracerFXManager.Sub_008831E0(Points: TPersistentObjectList);
begin
  FPointPool.Sub_0089DDF4(Points);
  Points.Clear;
end;

function TXTracerFXManager.Sub_008831F8: TXTracerFXPoint;
begin
  if FPointPool.Count = 0 then
    Result := TXTracerFXPoint.Create
  else
    Result := TXTracerFXPoint(FPointPool.Sub_0089E560);
end;

function TXTracerFXManager.Sub_00883220(TracerFX: TXTracerFX): TXTracerParticle;
begin
  if TracerFX <> nil then
  begin
    Result := TXTracerParticle.Create(Self);
    Result.FTracerFX := TracerFX;
    FParticles.Sub_0089E558(Result);
    Sub_00883DE4(Result);
  end
  else
    Result := nil;
end;

procedure TXTracerFXManager.Sub_0088325C(Particle: TXTracerParticle);
begin
  Particle.Sub_00881AE4;
  Sub_008831E0(Particle.FPoints);
  FParticles.Sub_0089E038(Particle);
end;

function TXTracerFXManager.Sub_00883280(Node: TOSWParserStruct): Boolean;
var
  I: Integer;
  Presets: TOSWParserStruct;
begin
  Result := False;
  if Node = nil then Exit;
  Sub_00883EBC;
  FRenderMode := TXTracerFXRenderMode(Byte(Sub_00895358(XTracerFXRenderModeNames,
    Node.Sub_00896BAC('FXRenderMode', ''), 0)));
  Sub_008831B4(Node.Sub_00896BAC('MaterialName', ''));
  FMatScrollSpeed := Node.Sub_00896B1C('MatScrollSpeed', 0);
  FLineWidth := Node.Sub_00896B1C('LineWidth', 1);
  FFrequency := Node.Sub_00896B1C('Frequency', 0);
  FMaxPoints := Node.Sub_00896A8C('MaxPoints', 20);
  FMinStep := Node.Sub_00896B1C('MinStep', 1);
  FOffset := Node.Sub_008974F4('Offset', cNullVector, 3);
  Sub_00883060(Node.Sub_008974F4('UpVector', cYVector, 3));
  Sub_008830C8(Node.Sub_00896B1C('UpVectorCameraFactor', 0));
  FRayCast := Node.Sub_008967B4('RayCast', False);
  FRepeatable := Node.Sub_008967B4('Repeatable', False);
  FUseSorting := Node.Sub_008967B4('UseSorting', False);
  FInternSorting := Node.Sub_008967B4('InternSorting', False);
  FWriteZ := Node.Sub_008967B4('WriteZ', False);
  FAutoDivide := Node.Sub_008967B4('AutoDivide', False);
  FSmoothEndColor := Node.Sub_008968D4('SmoothEndColor', cNullHmgVector, 4);
  FSmoothStartColor := Node.Sub_008968D4('SmoothStartColor', cNullHmgVector, 4);
  FSmoothAlphaStartLength := Node.Sub_00896B1C('SmoothAlphaStartLength', 0);
  FSmoothAlphaEndLength := Node.Sub_00896B1C('SmoothAlphaEndLength', 0);
  FDispersionMatScrollSpeed := Node.Sub_00896B1C('DispersionMatScrollSpeed', 0);
  FDispersionFrequency := Node.Sub_00896B1C('DispersionFrequency', 0);
  FDispersionLineWidth := Node.Sub_00896B1C('DispersionLineWidth', 0);
  FDispersionOffset := Node.Sub_008974F4('DispersionOffset', cNullVector, 3);
  FDispersionPresset.Sub_00884570(Node.Sub_008959F8('DispersionPresset'));
  FDispersionPhaseOffset := Node.Sub_00896B1C('DispersionPhaseOffset', 0);
  FDispersionMatOffset := Node.Sub_00896B1C('DispersionMatOffset', 0);
  Presets := Node.Sub_008959F8('Presets');
  if Presets <> nil then
    for I := 0 to Presets.Sub_008959B0 - 1 do
      Sub_00883ED4(-1).Sub_00884570(Presets.Sub_00895D5C(I));
  Result := True;
end;

function TXTracerFXManager.Sub_0088388C(Node: TOSWParserStruct): Boolean;
var
  I: Integer;
  Presets: TOSWParserStruct;
begin
  Result := False;
  if Node = nil then Exit;
  Node.Sub_008971C4('FXRenderMode', XTracerFXRenderModeNames[FRenderMode]);
  Node.Sub_008971C4('MaterialName', Sub_0088319C);
  Node.Sub_0089713C('MatScrollSpeed', FMatScrollSpeed);
  Node.Sub_0089713C('Frequency', FFrequency);
  Node.Sub_0089713C('LineWidth', FLineWidth);
  Node.Sub_008970B0('MaxPoints', FMaxPoints);
  Node.Sub_0089713C('MinStep', FMinStep);
  Node.Sub_00897600('Offset', FOffset, 3);
  Node.Sub_00897600('UpVector', FUpVector, 3);
  Node.Sub_0089713C('UpVectorCameraFactor', FUpVectorCameraFactor);
  Node.Sub_00896E90('RayCast', FRayCast);
  Node.Sub_00896E90('Repeatable', FRepeatable);
  Node.Sub_00896E90('UseSorting', FUseSorting);
  Node.Sub_00896E90('InternSorting', FInternSorting);
  Node.Sub_00896E90('WriteZ', FWriteZ);
  Node.Sub_00896E90('AutoDivide', FAutoDivide);
  Node.Sub_0089713C('SmoothAlphaStartLength', FSmoothAlphaStartLength);
  Node.Sub_0089713C('SmoothAlphaEndLength', FSmoothAlphaEndLength);
  Node.Sub_00896F1C('SmoothEndColor', FSmoothEndColor, 4);
  Node.Sub_00896F1C('SmoothStartColor', FSmoothStartColor, 4);
  Node.Sub_0089713C('DispersionMatScrollSpeed', FDispersionMatScrollSpeed);
  Node.Sub_0089713C('DispersionFrequency', FDispersionFrequency);
  Node.Sub_0089713C('DispersionLineWidth', FDispersionLineWidth);
  Node.Sub_00897600('DispersionOffset', FDispersionOffset, 3);
  FDispersionPresset.Sub_008846E0(Node.Sub_00895430('DispersionPresset'));
  Node.Sub_0089713C('DispersionPhaseOffset', FDispersionPhaseOffset);
  Node.Sub_0089713C('DispersionMatOffset', FDispersionMatOffset);
  Presets := Node.Sub_00895430('Presets');
  for I := 0 to FLifePresets.Count - 1 do
    Sub_00883180(I).Sub_008846E0(Presets.Sub_00895430('*'));
  Result := True;
end;

procedure TXTracerFXManager.Sub_00883DC8(TracerFX: TXTracerFX);
begin
  TracerFX.Sub_00884BD0(Self);
  Sub_00883DE4(TracerFX.FParticle);
end;

procedure TXTracerFXManager.Sub_00883DE4(Particle: TXTracerParticle);
var
  R: Extended;
begin
  if Particle = nil then Exit;
  Particle.FMaxPoints := FMaxPoints;
  Particle.FMinStep := FMinStep;
  R := Random;
  Particle.FOffset := V3Add(FOffset, V3Scale(FDispersionOffset, R));
  Particle.FMatScrollSpeed := Random * FDispersionMatScrollSpeed + FMatScrollSpeed;
  Particle.FFrequency := Random * FDispersionFrequency + FFrequency;
  Particle.FPhase := Random * FDispersionPhaseOffset;
  Particle.FMatOffset := Random * FDispersionMatOffset;
  Particle.FLifePreset.Sub_0088448C(FDispersionPresset);
  Particle.FLifePreset.Sub_008844CC;
end;

procedure TXTracerFXManager.Sub_00883EA0;
begin
  while FParticles.Count > 0 do
    TObject(FParticles.Sub_0089DF30(0)).Free;
end;

procedure TXTracerFXManager.Sub_00883EBC;
begin
  FLifePresets.Sub_0089E1A0;
  FDispersionPresset.Sub_00884538;
end;

function TXTracerFXManager.Sub_00883ED4(Index: Integer): TXTracerFXLifePreset;
begin
  Result := TXTracerFXLifePreset.Create;
  if (Index < 0) or (Index >= FLifePresets.Count) then
    FLifePresets.Sub_0089DD90(Result)
  else
    FLifePresets.Sub_0089DF80(Index, Result);
end;

{ TXTracerFXRenderer }

{ 0x883F14 }
constructor TXTracerFXRenderer.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  { the game ORs the set byte 9 into the ObjectStyle field (+$3C) }
  ObjectStyle := ObjectStyle + [osDirectDraw, osNoVisibilityCulling];
  FManagerList := TPersistentObjectList.Create;
end;

{ 0x883F6C }
destructor TXTracerFXRenderer.Destroy;
begin
  Sub_00884404;
  FManagerList.Free;
  inherited Destroy;
end;

{ 0x883FA4 (VMT slot 36) }
procedure TXTracerFXRenderer.Sub_004C9A0C(var rci: TRenderContextInfo);
var
  Cache: TOSWStateCache;
  SavedDepthMask, DepthMask: Boolean;
  SavedAlphaTest, SavedBlend, SavedState8: Boolean;
  SavedSrc, SavedDst: Byte;
  SavedLineWidth: Single;
  SavedColor: TVector;
  SortList, Parts: TPersistentObjectList;
  M: TXTracerFXManager;
  It, E: TXTracerParticle;
  I, J: Integer;
begin
  Cache := TOSWStateCache(rci.GLStates);
  SavedDepthMask := Cache.DepthWriteMask;
  SavedAlphaTest := stAlphaTest in Cache.States;
  SavedBlend := stBlend in Cache.States;
  SavedSrc := Byte(Cache.BlendSrc);
  SavedDst := Byte(Cache.BlendDst);
  SavedState8 := stLighting in Cache.States;
  SavedLineWidth := Cache.LineWidth;
  glGetFloatv(GL_CURRENT_COLOR, @SavedColor);
  for I := 0 to 2 do
  begin
    FRightVector[I] := rci.modelViewMatrix^[I][0];
    FUpVector[I] := rci.modelViewMatrix^[I][1];
  end;
  FViewVector := V3Cross(FRightVector, FUpVector);
  SortList := TPersistentObjectList.Create;
  glMatrixMode(GL_MODELVIEW);
  glPushMatrix;
  glLoadMatrixf(PGLfloat(rci.modelViewMatrix));
  DepthMask := Cache.DepthWriteMask;
  for I := FManagerList.Count - 1 downto 0 do
  begin
    M := TXTracerFXManager(FManagerList.Sub_0089DF30(I));
    Parts := M.FParticles;
    if M.FUseSorting then
    begin
      for J := Parts.Count - 1 downto 0 do
      begin
        E := TXTracerParticle(Parts.Sub_0089DF30(J));
        E.Sub_008820C8(rci, Self);
        SortList.Sub_0089E558(E);
      end;
    end
    else
    begin
      if M.FWriteZ <> DepthMask then
      begin
        DepthMask := M.FWriteZ;
        Cache.Sub_0088FAF8(DepthMask);
      end;
      if M.FRenderMode in [tfxBillboardMode, tfxQuadMode] then
      begin
        M.FMaterial.Sub_004EF810(rci);
        for J := Parts.Count - 1 downto 0 do
          TXTracerParticle(Parts.Sub_0089DF30(J)).Sub_008820E4(rci, Self);
        M.FMaterial.Sub_004EFAFC(rci);
      end
      else
      begin
        Cache.Sub_0088F0F0(TGLState(2));
        Cache.Sub_0088F0F0(TGLState(0));
        Cache.Sub_0088FB78(6, 7);
        Cache.Sub_0088F148(TGLState(8));
        Cache.Sub_0088FBC0(Random * M.FDispersionLineWidth + M.FLineWidth);
        for J := Parts.Count - 1 downto 0 do
          TXTracerParticle(Parts.Sub_0089DF30(J)).Sub_008820E4(rci, Self);
      end;
    end;
  end;
  for I := 0 to SortList.Count - 2 do
  begin
    It := TXTracerParticle(SortList.Sub_0089DF30(I));
    for J := I + 1 to SortList.Count - 1 do
    begin
      E := TXTracerParticle(SortList.Sub_0089DF30(J));
      if It.FCameraDistance > E.FCameraDistance then
      begin
        SortList.Sub_0089DEC0(I, J);
        It := E;
      end;
    end;
  end;
  for I := 0 to SortList.Count - 1 do
  begin
    It := TXTracerParticle(SortList.Sub_0089DF30(I));
    if It.FManager.FWriteZ <> DepthMask then
    begin
      DepthMask := It.FManager.FWriteZ;
      Cache.Sub_0088FAF8(DepthMask);
    end;
    if It.FManager.FRenderMode in [tfxBillboardMode, tfxQuadMode] then
    begin
      It.FManager.FMaterial.Sub_004EF810(rci);
      It.Sub_008820E4(rci, Self);
      It.FManager.FMaterial.Sub_004EFAFC(rci);
    end
    else
    begin
      Cache.Sub_0088F0F0(TGLState(2));
      Cache.Sub_0088F0F0(TGLState(0));
      Cache.Sub_0088FB78(6, 7);
      Cache.Sub_0088F148(TGLState(8));
      Cache.Sub_0088FBC0(Random * It.FManager.FDispersionLineWidth + It.FManager.FLineWidth);
      It.Sub_008820E4(rci, Self);
    end;
  end;
  glPopMatrix;
  SortList.Free;
  glColor4fv(@SavedColor);
  Cache.Sub_0088FBC0(SavedLineWidth);
  Cache.Sub_0088F0E0(stLighting, SavedState8);
  Cache.Sub_0088F0E0(stBlend, SavedBlend);
  Cache.Sub_0088F0E0(stAlphaTest, SavedAlphaTest);
  Cache.Sub_0088FB78(SavedSrc, SavedDst);
  Cache.Sub_0088FAF8(SavedDepthMask);
end;

procedure TXTracerFXRenderer.Sub_008843F8(Manager: TXTracerFXManager);
begin
  FManagerList.Sub_0089DD90(Manager);
end;

procedure TXTracerFXRenderer.Sub_00884404;
begin
  while FManagerList.Count > 0 do
    TXTracerFXManager(FManagerList.Sub_0089DF30(FManagerList.Count - 1)).Sub_00883154(nil);
end;

procedure TXTracerFXRenderer.Sub_00884430(Manager: TXTracerFXManager);
begin
  FManagerList.Sub_0089E038(Manager);
end;

{ TXTracerFX }

{ 0x884810 (VMT slot 7) }
constructor TXTracerFX.Create(AOwner: TOSWCollection);
begin
  inherited Create(AOwner);
  if AOwner <> nil then
    FSceneObject := Sub_004CC5C8
  else
    FSceneObject := nil;
end;

{ 0x884860 }
destructor TXTracerFX.Destroy;
begin
  Sub_00884BD0(nil);
  inherited Destroy;
end;

{ VMT slot 8 (0x8848BC) }
class function TXTracerFX.FriendlyName: AnsiString;
begin
  Result := 'TracerFX';
end;

{ VMT slot 9 (0x884894) }
class function TXTracerFX.FriendlyDescription: AnsiString;
begin
  Result := 'Tracer FX';
end;

procedure TXTracerFX.Sub_004CC5F8(const ProgressTime: TProgressTimes);
begin
end;

procedure TXTracerFX.Sub_004CCB4C(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo);
begin
end;

procedure TXTracerFX.Sub_004CC7BC(const Name: AnsiString; X, Y, Z, W: Single);
begin
  if FParticle = nil then Exit;
  if not SameText(Name, 'Offset') then Exit;
  FParticle.FOffset[0] := X;
  FParticle.FOffset[1] := Y;
  FParticle.FOffset[2] := Z;
end;

procedure TXTracerFX.Sub_004CC748(const Name: AnsiString; var X, Y, Z, W: Single);
begin
  if (FParticle <> nil) and SameText(Name, 'Offset') then
  begin
    X := FParticle.FOffset[0];
    Y := FParticle.FOffset[1];
    Z := FParticle.FOffset[2];
  end
  else
  begin
    X := 0;
    Y := 0;
    Z := 0;
    W := 0;
  end;
end;

{ PORT: shared tail of 0x8849A0 and 0x884C50 (inlined twice in the game): attach the effect to the tracer manager
  of the particle library item named LibManagerName. }
procedure AttachToLibManager(FX: TXTracerFX; const LibManagerName: String);
var
  Item: TXPFXItem;
begin
  if (LibManagerName <> '') and (FX.Sub_004CC5C8 <> nil) and (G008F4D4C <> nil) then
  begin
    Item := G008F4D4C.Sub_0076046C(LibManagerName);
    if (Item <> nil) and (Item.Manager <> nil) and (TObject(Item.Manager) <> FX.Sub_00884BC0) and
      (Ord(Item.PFXType) = 3) then
      FX.Sub_00884BD0(TXTracerFXManager(Item.Manager));
  end;
end;

function TXTracerFX.Sub_004CC5FC(Struct: TOSWParserStruct): Boolean;
begin
  if Struct <> nil then
  begin
    SetName(Struct.Sub_00896BAC('LibSourceName', Name));
    AttachToLibManager(Self, Struct.Sub_00896BAC('LibManagerName', ''));
    Result := True;
  end
  else
    Result := False;
end;

function TXTracerFX.Sub_004CC670(Struct: TOSWParserStruct): Boolean;
begin
  if Struct <> nil then
  begin
    Struct.Sub_008971C4('ClassName', ClassName);
    Struct.Sub_008971C4('Name', Name);
    Struct.Sub_008971C4('LibSourceName', Name);
    if Sub_00884BC0 <> nil then
      Struct.Sub_008971C4('LibManagerName', Sub_00884BC0.FLibManagerName);
    Result := True;
  end
  else
    Result := False;
end;

function TXTracerFX.Sub_00884BC0: TXTracerFXManager;
begin
  if FParticle <> nil then
    Result := FParticle.FManager
  else
    Result := nil;
end;

procedure TXTracerFX.Sub_00884BD0(Manager: TXTracerFXManager);
begin
  if Sub_00884BC0 = Manager then Exit;
  if FParticle <> nil then
    FParticle.Sub_00881AE4;
  if Manager <> nil then
    FParticle := Manager.Sub_00883220(Self)
  else
    FParticle := nil;
end;

{ 0x884C08 (VMT slot 4) }
procedure TXTracerFX.WriteToFiler(Writer: TWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  if Sub_00884BC0 <> nil then
    Writer.WriteString(Sub_00884BC0.FLibManagerName)
  else
    Writer.WriteString('');
end;

{ 0x884C50 (VMT slot 5) }
procedure TXTracerFX.ReadFromFiler(Reader: TReader);
var
  S: String;
begin
  inherited ReadFromFiler(Reader);
  Reader.ReadInteger;
  S := Reader.ReadString;
  AttachToLibManager(Self, S);
end;

end.
