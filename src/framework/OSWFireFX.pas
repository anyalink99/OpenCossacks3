unit OSWFireFX;

interface

uses OSWGeometry, OSWPersistentClasses, OSWMisc, OSWTexture, Classes, OSWScene, OSWCollection, OSWSerializer, OSWCadencer, OSWState;

type
  TFireParticle = packed record // @size $2C
    Position: TVector; // @offset $00
    Velocity: TVector; // @offset $10
    Density: Single; // @offset $20
    Life: Single; // @offset $24
    InitialLife: Single; // @offset $28
  end;
  TFireParticleArray = array[0..48806445] of TFireParticle;
  PFireParticleArray = ^TFireParticleArray;
  PFireParticle = ^TFireParticle;

  TOSWFireFXRenderer = class;
  TOSWBFireFX = class;
  TOSWFireFXManager = class;

  TOSWFireFXManager = class(TOSWCadenceAbleComponent) // @size $98
  public
    function StoreParticleSize: Boolean; // @addr $885870
    procedure SetOuterColor(Value: TOSWColor); // @addr $8858A4
    procedure SetInnerColor(Value: TOSWColor); // @addr $885888
    procedure SetInitialDir(Value: TOSWCoordinates); // @addr $885838
    procedure SetFireDir(Value: TOSWCoordinates); // @addr $88582C
    procedure Assign(Source: TPersistent); override; // @addr $8856F8 @slot $08
    destructor Destroy; override; // @addr $885680
  public
    FEffects: TList; // @offset $30
    FParticles: PFireParticleArray; // @offset $34
    FFireDir: TOSWCoordinates; // @offset $38
    FInitialDir: TOSWCoordinates; // @offset $3C
    FCadencer: TOSWCadencer; // @offset $40
    FMaxParticles: Integer; // @offset $44
    FParticleLife: Integer; // @offset $48
    FParticleSize: Single; // @offset $4C
    FFireDensity: Single; // @offset $50
    FFireEvaporation: Single; // @offset $54
    FFireCrown: Single; // @offset $58
    FParticleInterval: Single; // @offset $5C
    FSpawnAccumulator: Single; // @offset $60
    FParticleCount: Integer; // @offset $64
    FInnerColor: TOSWColor; // @offset $68
    FOuterColor: TOSWColor; // @offset $6C
    FFireBurst: Single; // @offset $70
    FFireRadius: Single; // @offset $74
    FDisabled: Boolean; // @offset $78
    FPaused: Boolean; // @offset $79
    FUseInterval: Boolean; // @offset $7A
    FNoZWrite: Boolean; // @offset $7B
    FRenderer: TOSWFireFXRenderer; // @offset $7C
    LibManagerName: AnsiString; // @offset $80
    FProgressTimes: TProgressTimes; // @offset $88
    procedure DoProgress(const Times: TProgressTimes); override; // @addr $88592C @slot $30
    procedure UnRegisterAllClients; // @addr $8857F8
    procedure UnRegisterClient(Effect: TOSWBFireFX); // @addr $8857E4
    procedure RegisterClient(Effect: TOSWBFireFX); // @addr $8857BC
    procedure FireInit; // @addr $885940
    procedure SetMaxParticles(Value: Integer); // @addr $8858C0
    procedure IsotropicExplosion(Reference: TOSWBaseSceneObject;
      MinInitialSpeed, MaxInitialSpeed, LifeBoostFactor: Single; Count: Integer); // @addr $885958
    procedure RingExplosion(Reference: TOSWBaseSceneObject;
      MinInitialSpeed, MaxInitialSpeed, LifeBoostFactor: Single;
      const RingX, RingY: TAffineVector; Count: Integer); // @addr $885AE4
    procedure CalcFire(Reference: TOSWBaseSceneObject; DeltaTime: Double;
      ParticleInterval, ParticleLife, FireAlpha: Single); // @addr $885CB0
    procedure AffParticle3D(Color: TVector; const ModelView: TMatrix); // @addr $885EF0 @ida "void __usercall $name(TOSWFireFXManager *Self@<eax>, const float *Color@<edx>, const float *ModelView@<ecx>);"
    procedure SetRenderer(Value: TOSWFireFXRenderer); // @addr $88550C
    procedure SetCadencer(Value: TOSWCadencer); // @addr $885844
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; // @addr $886108
    function SaveToStruct(Node: TOSWParserStruct): Boolean; // @addr $886498
    procedure Notification(AComponent: TComponent; Operation: TOperation); override; // @addr $8858F0 @slot $10
    constructor Create(AOwner: TComponent); override; // @addr $885538 @slot $2C
  published
    property FireDir: TOSWCoordinates read FFireDir write SetFireDir;
    property InitialDir: TOSWCoordinates read FInitialDir write SetInitialDir;
    property Cadencer: TOSWCadencer read FCadencer write SetCadencer;
    property MaxParticles: Integer read FMaxParticles write SetMaxParticles default 256;
    property ParticleSize: Single read FParticleSize write FParticleSize stored StoreParticleSize;
    property InnerColor: TOSWColor read FInnerColor write SetInnerColor;
    property OuterColor: TOSWColor read FOuterColor write SetOuterColor;
    property FireDensity: Single read FFireDensity write FFireDensity;
    property FireEvaporation: Single read FFireEvaporation write FFireEvaporation;
    property FireCrown: Single read FFireCrown write FFireCrown;
    property ParticleLife: Integer read FParticleLife write FParticleLife default 3;
    property FireBurst: Single read FFireBurst write FFireBurst;
    property FireRadius: Single read FFireRadius write FFireRadius;
    property Disabled: Boolean read FDisabled write FDisabled;
    property Paused: Boolean read FPaused write FPaused;
    property ParticleInterval: Single read FParticleInterval write FParticleInterval;
    property UseInterval: Boolean read FUseInterval write FUseInterval;
    property NoZWrite: Boolean read FNoZWrite write FNoZWrite default True;
    property Renderer: TOSWFireFXRenderer read FRenderer write SetRenderer;
    property ManagerName: AnsiString read LibManagerName write LibManagerName;
  end;

  TOSWBFireFX = class(TOSWObjectPostEffect) // @size $30
  public
    procedure Loaded; override; // @addr $886C7C @slot $18
    procedure Assign(Source: TPersistent); override; // @addr $886C84 @slot $08
    procedure ReadFromFiler(Reader: TReader); override; // @addr $886BB4 @slot $14
  public
    FManager: TOSWFireFXManager; // @offset $10
    FUnscale: Boolean; // @offset $14
    FUnrotate: Boolean; // @offset $15
    FUnposition: Boolean; // @offset $16
    FPreviousCullFace: Boolean; // @offset $17
    FPreviousLighting: Boolean; // @offset $18
    FPreviousBlend: Boolean; // @offset $19
    FPreviousTexture2D: Boolean; // @offset $1A
    FPreviousDepthWrite: Boolean; // @offset $1B
    FPreviousBlendSource: TBlendFunction; // @offset $1C
    FPreviousBlendDestination: TDstBlendFunction; // @offset $1D
    FPreviousDepthFunc: TComparisonFunction; // @offset $1E
    FPreviousColor: TVector; // @offset $20
    procedure WriteToFiler(Writer: TWriter); override; // @addr $886B5C @slot $10
    destructor Destroy; override; // @addr $8867FC
    procedure SetManager(Value: TOSWFireFXManager); // @addr $886CC8
    constructor Create(AOwner: TOSWCollection); override; // @addr $8867B8 @slot $1C
    class function FriendlyName: AnsiString; override; // @addr $88682C @slot $20
    class function FriendlyDescription: AnsiString; override; // @addr $886850 @slot $24
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; override; // @addr $886874 @slot $68
    function SaveToStruct(Node: TOSWParserStruct): Boolean; override; // @addr $8869EC @slot $6C
    procedure Render(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo); override; // @addr $886CF0 @slot $88
    procedure PostRender(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo); override; // @addr $88712C @slot $90
  published
    property Manager: TOSWFireFXManager read FManager write SetManager;
    property Unscale: Boolean read FUnscale write FUnscale;
    property Unrotate: Boolean read FUnrotate write FUnrotate;
    property Unposition: Boolean read FUnposition write FUnposition;
  end;

  TOSWFireFXRenderer = class(TOSWBaseSceneObject) // @size $A4
  public
    FManagers: TPersistentObjectList; // @offset $A0
    procedure BuildList(var RCI: TRenderContextInfo); override; // @addr $887240 @slot $90
    destructor Destroy; override; // @addr $887208
    procedure UnRegisterAll; // @addr $887184
    procedure UnRegisterManager(Manager: TOSWFireFXManager); // @addr $887178
    procedure RegisterManager(Manager: TOSWFireFXManager); // @addr $887150
    constructor Create(AOwner: TComponent); override; // @addr $8871B0 @slot $2C
  end;

function GetOrCreateFireFX(Owner: TOSWBaseSceneObject; const Name: AnsiString): TOSWBFireFX; overload; // @addr $885480

function GetFireFX(Owner: TOSWBaseSceneObject; const Name: AnsiString): TOSWBFireFX; // @addr $885498

function GetOrCreateFireFX(Effects: TOSWObjectEffects; const Name: AnsiString): TOSWBFireFX; overload; // @addr $8853F4 @identity GetOrCreateFireEffectInCollection

implementation

uses OSWOpenGL, OSWXOpenGL, OSWVectorLists, XParticleFX;

{ @routine $8853F4 GetOrCreateFireEffectInCollection }
function GetOrCreateFireFX(Effects: TOSWObjectEffects; const Name: AnsiString): TOSWBFireFX; // @identity GetOrCreateFireEffectInCollection
var
  Index: Integer;
begin
  if Name = '' then
  begin
    Index := Effects.IndexOfClass(TOSWBFireFX);
    if Index >= 0 then
      Result := TOSWBFireFX(Effects.GetEffect(Index))
    else
      Result := TOSWBFireFX.Create(Effects);
  end
  else
  begin
    Index := Effects.IndexOfName(Name, TOSWBFireFX);
    if Index >= 0 then
      Result := Effects.GetEffect(Index) as TOSWBFireFX
    else
    begin
      Result := TOSWBFireFX.Create(Effects);
      Result.SetName(Name);
    end;
  end;
end;
{ @end $8853F4 }

{ @routine $885480 GetOrCreateFireFX }
function GetOrCreateFireFX(Owner: TOSWBaseSceneObject; const Name: AnsiString): TOSWBFireFX;
begin
  Result := GetOrCreateFireFX(Owner.Effects, Name);
end;
{ @end $885480 }

{ @routine $885498 GetFireFX }
function GetFireFX(Owner: TOSWBaseSceneObject; const Name: AnsiString): TOSWBFireFX;
var
  Index: Integer;
begin
  if Name = '' then
  begin
    Index := Owner.Effects.IndexOfClass(TOSWBFireFX);
    if Index >= 0 then
      Result := TOSWBFireFX(Owner.Effects.GetEffect(Index))
    else
      Result := nil;
  end
  else
  begin
    Index := Owner.Effects.IndexOfName(Name, TOSWBFireFX);
    if Index >= 0 then
      Result := Owner.Effects.GetEffect(Index) as TOSWBFireFX
    else
      Result := nil;
  end;
end;
{ @end $885498 }

{ @routine $88550C TOSWFireFXManager_SetRenderer }
procedure TOSWFireFXManager.SetRenderer(Value: TOSWFireFXRenderer);
begin
  if Value <> FRenderer then
  begin
    if Assigned(FRenderer) then
      FRenderer.UnRegisterManager(Self);
    FRenderer := Value;
    if Assigned(FRenderer) then
      FRenderer.RegisterManager(Self);
  end;
end;
{ @end $88550C }

{ @routine $885538 TOSWFireFXManager_Create }
constructor TOSWFireFXManager.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FEffects := TList.Create;
  RegisterManager(Self);
  FFireDir := TOSWCoordinates.CreateInitialized(Self, VectorMake(0, 0.5, 0, 0), csUnknown);
  FInitialDir := TOSWCoordinates.CreateInitialized(Self, YHmgVector, csUnknown);
  FMaxParticles := 256;
  FParticleSize := 1;
  FInnerColor := TOSWColor.Create(Self);
  FInnerColor.Initialize(clrYellow);
  FOuterColor := TOSWColor.Create(Self);
  FOuterColor.Initialize(clrOrange);
  FFireDensity := 1;
  FFireEvaporation := 0.86;
  FFireCrown := 0;
  FParticleLife := 3;
  FFireBurst := 0;
  FFireRadius := 1;
  FParticleInterval := 0.1;
  FDisabled := False;
  FPaused := False;
  FUseInterval := True;
  FNoZWrite := True;
  FSpawnAccumulator := 0;
  FireInit;
  FRenderer := nil;
  FCadencer := nil;
  LibManagerName := '';
end;
{ @end $885538 }

{ @routine $885680 TOSWFireFXManager_Destroy }
destructor TOSWFireFXManager.Destroy;
begin
  SetCadencer(nil);
  SetRenderer(nil);
  UnRegisterAllClients;
  OSWMisc.UnregisterManager(Self);
  FreeMem(FParticles);
  FInnerColor.Free;
  FOuterColor.Free;
  FEffects.Free;
  FFireDir.Free;
  FInitialDir.Free;
  inherited Destroy;
end;
{ @end $885680 }

{ @routine $8856F8 TOSWFireFXManager_Assign }
procedure TOSWFireFXManager.Assign(Source: TPersistent);
begin
  if Source is TOSWFireFXManager then
    with TOSWFireFXManager(Source) do
    begin
      Self.SetFireDir(FFireDir);
      Self.SetInitialDir(FInitialDir);
      Self.SetCadencer(FCadencer);
      Self.SetMaxParticles(FMaxParticles);
      Self.FParticleSize := FParticleSize;
      Self.SetInnerColor(FInnerColor);
      Self.SetOuterColor(FOuterColor);
      Self.FFireDensity := FFireDensity;
      Self.FFireEvaporation := FFireEvaporation;
      Self.FFireCrown := FFireCrown;
      Self.FParticleLife := FParticleLife;
      Self.FFireBurst := FFireBurst;
      Self.FFireRadius := FFireRadius;
      Self.FDisabled := FDisabled;
      Self.FPaused := FPaused;
      Self.FParticleInterval := FParticleInterval;
      Self.FUseInterval := FUseInterval;
      Self.FNoZWrite := FNoZWrite;
      Self.SetRenderer(FRenderer);
      Self.LibManagerName := LibManagerName;
    end;
end;
{ @end $8856F8 }

{ @routine $8857BC TOSWFireFXManager_RegisterClient }
procedure TOSWFireFXManager.RegisterClient(Effect: TOSWBFireFX);
begin
  if Assigned(Effect) and (FEffects.IndexOf(Effect) < 0) then
  begin
    FEffects.Add(Effect);
    Effect.FManager := Self;
  end;
end;
{ @end $8857BC }

{ @routine $8857E4 TOSWFireFXManager_UnRegisterClient }
procedure TOSWFireFXManager.UnRegisterClient(Effect: TOSWBFireFX);
begin
  if Assigned(Effect) then
  begin
    Effect.FManager := nil;
    FEffects.Remove(Effect);
  end;
end;
{ @end $8857E4 }

{ @routine $8857F8 TOSWFireFXManager_UnRegisterAllClients }
procedure TOSWFireFXManager.UnRegisterAllClients;
var
  I: Integer;
begin
  for I := 0 to FEffects.Count - 1 do
    TOSWBFireFX(FEffects[I]).FManager := nil;
  FEffects.Clear;
end;
{ @end $8857F8 }

{ @routine $88582C TOSWFireFXManager_SetFireDir }
procedure TOSWFireFXManager.SetFireDir(Value: TOSWCoordinates);
begin
  FFireDir.Assign(Value);
end;
{ @end $88582C }

{ @routine $885838 TOSWFireFXManager_SetInitialDir }
procedure TOSWFireFXManager.SetInitialDir(Value: TOSWCoordinates);
begin
  FInitialDir.Assign(Value);
end;
{ @end $885838 }

{ @routine $885844 TOSWFireFXManager_SetCadencer }
procedure TOSWFireFXManager.SetCadencer(Value: TOSWCadencer);
begin
  if Value <> FCadencer then
  begin
    if Assigned(FCadencer) then
      FCadencer.Unsubscribe(Self);
    FCadencer := Value;
    if Assigned(FCadencer) then
      FCadencer.Subscribe(Self);
  end;
end;
{ @end $885844 }

{ @routine $885870 TOSWFireFXManager_StoreParticleSize }
function TOSWFireFXManager.StoreParticleSize: Boolean;
begin
  Result := FParticleSize <> 1;
end;
{ @end $885870 }

{ @routine $885888 TOSWFireFXManager_SetInnerColor }
procedure TOSWFireFXManager.SetInnerColor(Value: TOSWColor);
begin
  if Value <> FInnerColor then
  begin
    FInnerColor.SetColorVector(Value.Channels);
    FireInit;
  end;
end;
{ @end $885888 }

{ @routine $8858A4 TOSWFireFXManager_SetOuterColor }
procedure TOSWFireFXManager.SetOuterColor(Value: TOSWColor);
begin
  if Value <> FOuterColor then
  begin
    FOuterColor.SetColorVector(Value.Channels);
    FireInit;
  end;
end;
{ @end $8858A4 }

{ @routine $8858C0 TOSWFireFXManager_SetMaxParticles }
procedure TOSWFireFXManager.SetMaxParticles(Value: Integer);
begin
  if Value <> FMaxParticles then
  begin
    if Value > 0 then
      FMaxParticles := Value
    else
      FMaxParticles := 0;
    ReallocMem(FParticles, FMaxParticles * SizeOf(TFireParticle));
    if FParticleCount > FMaxParticles then
      FParticleCount := FMaxParticles;
  end;
end;
{ @end $8858C0 }

{ @routine $8858F0 TOSWFireFXManager_Notification }
procedure TOSWFireFXManager.Notification(AComponent: TComponent; Operation: TOperation);
begin
  if Operation = opRemove then
  begin
    if AComponent = FCadencer then
      SetCadencer(nil)
    else if AComponent = FRenderer then
      SetRenderer(nil);
  end;
  inherited Notification(AComponent, Operation);
end;
{ @end $8858F0 }

{ @routine $88592C TOSWFireFXManager_DoProgress }
procedure TOSWFireFXManager.DoProgress(const Times: TProgressTimes);
begin
  FProgressTimes := Times;
end;
{ @end $88592C }

{ @routine $885940 TOSWFireFXManager_FireInit }
procedure TOSWFireFXManager.FireInit;
begin
  FSpawnAccumulator := 0;
  FParticleCount := 0;
  ReallocMem(FParticles, FMaxParticles * SizeOf(TFireParticle));
end;
{ @end $885940 }

{ @routine $885958 TOSWFireFXManager_IsotropicExplosion }
procedure TOSWFireFXManager.IsotropicExplosion(Reference: TOSWBaseSceneObject;
  MinInitialSpeed, MaxInitialSpeed, LifeBoostFactor: Single; Count: Integer);
var
  Remaining: Integer;
  Speed, RefPosition: TVector;
begin
  if Count < 0 then
    Remaining := MaxInt
  else
    Remaining := Count;
  if Assigned(Reference) then
    RefPosition := Reference.GetAbsolutePosition
  else
    RefPosition := NullHmgPoint;
  while (FParticleCount < FMaxParticles) and (Remaining > 0) do
  begin
    SetVector(Speed, Random - 0.5, Random - 0.5, Random - 0.5, 0);
    NormalizeVector(Speed);
    ScaleVector(Speed, Random * (MaxInitialSpeed - MinInitialSpeed) + MinInitialSpeed);
    with FParticles^[FParticleCount] do
    begin
      Position := VectorAdd(RefPosition, VectorMake((Random * 2 - 1) * FFireRadius,
        (Random * 2 - 1) * FFireRadius, (Random * 2 - 1) * FFireRadius, 0));
      Velocity := Speed;
      Life := FParticleLife * (Random * 0.5 + 0.5) * LifeBoostFactor;
      InitialLife := Life;
      Density := FFireDensity;
    end;
    Inc(FParticleCount);
    Dec(Remaining);
  end;
end;
{ @end $885958 }

{ @routine $885AE4 TOSWFireFXManager_RingExplosion }
procedure TOSWFireFXManager.RingExplosion(Reference: TOSWBaseSceneObject;
  MinInitialSpeed, MaxInitialSpeed, LifeBoostFactor: Single;
  const RingX, RingY: TAffineVector; Count: Integer);
var
  Remaining: Integer;
  Speed, RefPosition: TVector;
  X, Y, Scale: Single;
begin
  if Count < 0 then
    Remaining := MaxInt
  else
    Remaining := Count;
  if Assigned(Reference) then
    RefPosition := Reference.GetAbsolutePosition
  else
    RefPosition := NullHmgPoint;
  while (FParticleCount < FMaxParticles) and (Remaining > 0) do
  begin
    X := Random - 0.5;
    Y := Random - 0.5;
    Scale := RSqrt(Sqr(X) + Sqr(Y));
    PAffineVector(@Speed)^ := VectorCombine(RingX, RingY, X * Scale, Y * Scale);
    Speed[3] := 1;
    ScaleVector(Speed, Random * (MaxInitialSpeed - MinInitialSpeed) + MinInitialSpeed);
    with FParticles^[FParticleCount] do
    begin
      Position := VectorAdd(RefPosition, VectorMake((Random * 2 - 1) * FFireRadius,
        (Random * 2 - 1) * FFireRadius, (Random * 2 - 1) * FFireRadius, 0));
      Velocity := Speed;
      Life := FParticleLife * (Random * 0.5 + 0.5) * LifeBoostFactor;
      InitialLife := Life;
      Density := FFireDensity;
    end;
    Inc(FParticleCount);
    Dec(Remaining);
  end;
end;
{ @end $885AE4 }

{ @routine $885CB0 TOSWFireFXManager_CalcFire }
procedure TOSWFireFXManager.CalcFire(Reference: TOSWBaseSceneObject; DeltaTime: Double;
  ParticleInterval, ParticleLife, FireAlpha: Single);
var
  N, I: Integer;
  Remainder: Single;
  Point, RefPosition: TVector;
begin
  N := 0;
  I := 0;
  while N < FParticleCount do
  begin
    FParticles^[I].Life := FParticles^[I].Life - DeltaTime;
    if FParticles^[I].Life <= 0 then
    begin
      Dec(FParticleCount);
      FParticles^[I] := FParticles^[FParticleCount];
    end
    else
    begin
      with FParticles^[I] do
      begin
        Velocity := VectorCombine(Velocity, FFireDir.FCoords, 1, DeltaTime);
        Position := VectorCombine(Position, Velocity, 1, DeltaTime);
      end;
      Inc(N);
      Inc(I);
    end;
  end;
  if not FDisabled then
  begin
    if Assigned(Reference) then
      RefPosition := Reference.GetAbsolutePosition
    else
      RefPosition := NullHmgPoint;
    FSpawnAccumulator := DeltaTime / ParticleInterval + FSpawnAccumulator;
    if not FUseInterval or (FSpawnAccumulator > 1) then
    begin
      Remainder := Frac(FSpawnAccumulator);
      while FParticleCount < FMaxParticles do
      begin
        SetVector(Point, (Random * 2 - 1) * FFireRadius, (Random * 2 - 1) * FFireRadius,
          (Random * 2 - 1) * FFireRadius + FFireCrown, 0);
        RotateVectorAroundY(PAffineVector(@Point)^, Random * 2 * Pi);
        AddVector(Point, RefPosition);
        with FParticles^[FParticleCount] do
        begin
          Position := Point;
          Velocity := FInitialDir.FCoords;
          Life := (Random * 0.5 + 0.5) * ParticleLife;
          InitialLife := Life;
          Density := FireAlpha;
        end;
        Inc(FParticleCount);
        if FUseInterval then
          Break;
      end;
      FSpawnAccumulator := Remainder;
    end;
  end;
end;
{ @end $885CB0 }

{ @routine $885EF0 TOSWFireFXManager_AffParticle3D }
procedure TOSWFireFXManager.AffParticle3D(Color: TVector; const ModelView: TMatrix);
var
  Right, Up: TVector;
  I: Integer;
begin
  for I := 0 to 2 do
  begin
    Right[I] := ModelView[I][0] * FParticleSize;
    Up[I] := ModelView[I][1] * FParticleSize;
  end;
  glBegin(6);
  glVertex3fv(@NullVector);
  glColor4f(Color[0], Color[1], Color[2], 0);
  glVertex3f(-Right[0], -Right[1], -Right[2]);
  glVertex3f(-0.5 * Right[0] + FFireEvaporation * Up[0],
    -0.5 * Right[1] + FFireEvaporation * Up[1], -0.5 * Right[2] + FFireEvaporation * Up[2]);
  glVertex3f(0.5 * Right[0] + FFireEvaporation * Up[0],
    0.5 * Right[1] + FFireEvaporation * Up[1], 0.5 * Right[2] + FFireEvaporation * Up[2]);
  glVertex3f(Right[0], Right[1], Right[2]);
  glVertex3f(0.5 * Right[0] - FFireEvaporation * Up[0],
    0.5 * Right[1] - FFireEvaporation * Up[1], 0.5 * Right[2] - FFireEvaporation * Up[2]);
  glVertex3f(-0.5 * Right[0] - FFireEvaporation * Up[0],
    -0.5 * Right[1] - FFireEvaporation * Up[1], -0.5 * Right[2] - FFireEvaporation * Up[2]);
  glVertex3f(-Right[0], -Right[1], -Right[2]);
  glEnd;
end;
{ @end $885EF0 }

{ @routine $886108 TOSWFireFXManager_LoadFromStruct }
function TOSWFireFXManager.LoadFromStruct(Node: TOSWParserStruct): Boolean;
var
  Scalar: Single;
  Int: Integer;
  Vec: TVector;
  Flag: Boolean;
begin
  Result := False;
  if not Assigned(Node) then Exit;
  Vec := YHmgVector;
  Node.DoAsVector(Vec, 'FireDir', 3);
  FFireDir.SetAsVector(Vec);
  Vec := YHmgVector;
  Node.DoAsVector(Vec, 'InitialDir', 3);
  FInitialDir.SetAsVector(Vec);
  Int := 256;
  Node.DoAsInteger(Int, 'MaxParticles');
  SetMaxParticles(Int);
  Scalar := 1;
  Node.DoAsSingle(Scalar, 'ParticleSize');
  FParticleSize := Scalar;
  Vec := NullHmgVector;
  Node.DoAsColor(Vec, 'InnerColor', 4);
  FInnerColor.SetColorVector(Vec);
  Vec := NullHmgVector;
  Node.DoAsColor(Vec, 'OuterColor', 4);
  FOuterColor.SetColorVector(Vec);
  Scalar := 1;
  Node.DoAsSingle(Scalar, 'FireDensity');
  FFireDensity := Scalar;
  Scalar := 0.86;
  Node.DoAsSingle(Scalar, 'FireEvaporation');
  FFireEvaporation := Scalar;
  Scalar := 0;
  Node.DoAsSingle(Scalar, 'FireCrown');
  FFireCrown := Scalar;
  Int := 3;
  Node.DoAsInteger(Int, 'ParticleLife');
  FParticleLife := Int;
  Scalar := 0;
  Node.DoAsSingle(Scalar, 'FireBurst');
  FFireBurst := Scalar;
  Scalar := 0;
  Node.DoAsSingle(Scalar, 'FireRadius');
  FFireRadius := Scalar;
  Flag := False;
  Node.DoAsBoolean(Flag, 'Disabled');
  FDisabled := Flag;
  Flag := False;
  Node.DoAsBoolean(Flag, 'Paused');
  FPaused := Flag;
  Scalar := 0.1;
  Node.DoAsSingle(Scalar, 'ParticleInterval');
  FParticleInterval := Scalar;
  Flag := False;
  Node.DoAsBoolean(Flag, 'UseInterval');
  FUseInterval := Flag;
  Flag := False;
  Node.DoAsBoolean(Flag, 'NoZWrite');
  FNoZWrite := Flag;
  Result := True;
end;
{ @end $886108 }

{ @routine $886498 TOSWFireFXManager_SaveToStruct }
function TOSWFireFXManager.SaveToStruct(Node: TOSWParserStruct): Boolean;
var
  Int: Integer;
  Scalar: Single;
  Vec: TVector;
  Flag: Boolean;
begin
  Result := False;
  if not Assigned(Node) then Exit;
  Vec := FFireDir.FCoords;
  Node.DoAsVector(Vec, 'FireDir', 3);
  Vec := FInitialDir.FCoords;
  Node.DoAsVector(Vec, 'InitialDir', 3);
  Int := FMaxParticles;
  Node.DoAsInteger(Int, 'MaxParticles');
  Scalar := FParticleSize;
  Node.DoAsSingle(Scalar, 'ParticleSize');
  Vec := FInnerColor.Channels;
  Node.DoAsColor(Vec, 'InnerColor', 4);
  Vec := FOuterColor.Channels;
  Node.DoAsColor(Vec, 'OuterColor', 4);
  Scalar := FFireDensity;
  Node.DoAsSingle(Scalar, 'FireDensity');
  Scalar := FFireEvaporation;
  Node.DoAsSingle(Scalar, 'FireEvaporation');
  Scalar := FFireCrown;
  Node.DoAsSingle(Scalar, 'FireCrown');
  Int := FParticleLife;
  Node.DoAsInteger(Int, 'ParticleLife');
  Scalar := FFireBurst;
  Node.DoAsSingle(Scalar, 'FireBurst');
  Scalar := FFireRadius;
  Node.DoAsSingle(Scalar, 'FireRadius');
  Flag := FDisabled;
  Node.DoAsBoolean(Flag, 'Disabled');
  Flag := FPaused;
  Node.DoAsBoolean(Flag, 'Paused');
  Scalar := FParticleInterval;
  Node.DoAsSingle(Scalar, 'ParticleInterval');
  Flag := FUseInterval;
  Node.DoAsBoolean(Flag, 'UseInterval');
  Flag := FNoZWrite;
  Node.DoAsBoolean(Flag, 'NoZWrite');
  Result := True;
end;
{ @end $886498 }

{ @routine $8867B8 TOSWBFireFX_Create }
constructor TOSWBFireFX.Create(AOwner: TOSWCollection);
begin
  inherited Create(AOwner);
  FUnscale := True;
  FUnrotate := False;
  FUnposition := False;
end;
{ @end $8867B8 }

{ @routine $8867FC TOSWBFireFX_Destroy }
destructor TOSWBFireFX.Destroy;
begin
  SetManager(nil);
  inherited Destroy;
end;
{ @end $8867FC }

{ @routine $88682C TOSWBFireFX_FriendlyName }
class function TOSWBFireFX.FriendlyName: AnsiString;
begin
  Result := 'FireFX';
end;
{ @end $88682C }

{ @routine $886850 TOSWBFireFX_FriendlyDescription }
class function TOSWBFireFX.FriendlyDescription: AnsiString;
begin
  Result := 'Fire FX';
end;
{ @end $886850 }

{ @routine $886874 TOSWBFireFX_LoadFromStruct }
function TOSWBFireFX.LoadFromStruct(Node: TOSWParserStruct): Boolean;
var
  Item: TXPFXItem;
  ManagerName: AnsiString;
begin
  if Assigned(Node) then
  begin
    SetName(Node.ReadAsString('LibSourceName', FName));
    ManagerName := Node.ReadAsString('LibManagerName', '');
    if (ManagerName <> '') and (OwnerBaseSceneObject <> nil) and Assigned(gManagerCollection) then
    begin
      Item := TXPFXCollection(gManagerCollection).GetItemsByName(ManagerName);
      if Assigned(Item) and Assigned(Item.FManager) and (Item.FManager <> FManager) and
        (Item.PFXType = pfxFire) then
        SetManager(TOSWFireFXManager(Item.FManager));
    end;
    FUnscale := Node.ReadAsBoolean('Unscale', FUnscale);
    FUnrotate := Node.ReadAsBoolean('Unrotate', FUnrotate);
    FUnposition := Node.ReadAsBoolean('Unposition', FUnposition);
    Result := True;
  end
  else
    Result := False;
end;
{ @end $886874 }

{ @routine $8869EC TOSWBFireFX_SaveToStruct }
function TOSWBFireFX.SaveToStruct(Node: TOSWParserStruct): Boolean;
begin
  if Assigned(Node) then
  begin
    Node.WriteAsString('ClassName', ClassName);
    Node.WriteAsString('Name', FName);
    Node.WriteAsString('LibSourceName', FName);
    if Assigned(FManager) then
      Node.WriteAsString('LibManagerName', FManager.LibManagerName);
    Node.WriteAsBoolean('Unscale', FUnscale);
    Node.WriteAsBoolean('Unrotate', FUnrotate);
    Node.WriteAsBoolean('Unposition', FUnposition);
    Result := True;
  end
  else
    Result := False;
end;
{ @end $8869EC }

{ @routine $886B5C TOSWBFireFX_WriteToFiler }
procedure TOSWBFireFX.WriteToFiler(Writer: TWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  if Assigned(FManager) then
    Writer.WriteString(FManager.LibManagerName)
  else
    Writer.WriteString('');
  Writer.WriteBoolean(FUnscale);
  Writer.WriteBoolean(FUnrotate);
  Writer.WriteBoolean(FUnposition);
end;
{ @end $886B5C }

{ @routine $886BB4 TOSWBFireFX_ReadFromFiler }
procedure TOSWBFireFX.ReadFromFiler(Reader: TReader);
var
  ManagerName: AnsiString;
  Item: TXPFXItem;
begin
  inherited ReadFromFiler(Reader);
  Reader.ReadInteger;
  ManagerName := Reader.ReadString;
  if (ManagerName <> '') and (OwnerBaseSceneObject <> nil) and Assigned(gManagerCollection) then
  begin
    Item := TXPFXCollection(gManagerCollection).GetItemsByName(ManagerName);
    if Assigned(Item) and Assigned(Item.FManager) and (Item.FManager <> FManager) and
      (Item.PFXType = pfxFire) then
      SetManager(TOSWFireFXManager(Item.FManager));
  end;
  FUnscale := Reader.ReadBoolean;
  FUnrotate := Reader.ReadBoolean;
  FUnposition := Reader.ReadBoolean;
end;
{ @end $886BB4 }

{ @routine $886C7C TOSWBFireFX_Loaded }
procedure TOSWBFireFX.Loaded;
begin
  inherited Loaded;
end;
{ @end $886C7C }

{ @routine $886C84 TOSWBFireFX_Assign }
procedure TOSWBFireFX.Assign(Source: TPersistent);
begin
  if Source is TOSWBFireFX then
    with TOSWBFireFX(Source) do
    begin
      Self.SetManager(FManager);
      Self.FUnscale := FUnscale;
      Self.FUnrotate := FUnrotate;
      Self.FUnposition := FUnposition;
    end;
  inherited Assign(Source);
end;
{ @end $886C84 }

{ @routine $886CC8 TOSWBFireFX_SetManager }
procedure TOSWBFireFX.SetManager(Value: TOSWFireFXManager);
begin
  if Value <> FManager then
  begin
    if Assigned(FManager) then
      FManager.UnRegisterClient(Self);
    if Assigned(Value) then
      Value.RegisterClient(Self);
  end;
end;
{ @end $886CC8 }

{ @routine $886CF0 TOSWBFireFX_Render }
procedure TOSWBFireFX.Render(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo);
var
  Count, I: Integer;
  Color: TVector;
  LastPosition: TAffineVector;
  Distances: TSingleList;
  Particles: TList;
  Particle: PFireParticle;
  DisplayList: Cardinal;
  ModelView: TMatrix;
begin
  if Assigned(FManager) and OwnerHierarchicalVisibility then
  begin
    if not FManager.FPaused and (FManager.FParticleInterval > 0) then
      FManager.CalcFire(OwnerBaseSceneObject, FManager.FProgressTimes.DeltaTime * (1 + Abs(FManager.FFireBurst)),
        FManager.FParticleInterval, FManager.FParticleLife,
        FManager.FFireDensity * ClampValue(GetOwnerAlphaBlend, 0, 1));

    FPreviousCullFace := stCullFace in RCI.States.EnabledStates;
    FPreviousLighting := stLighting in RCI.States.EnabledStates;
    FPreviousBlend := stBlend in RCI.States.EnabledStates;
    FPreviousBlendSource := RCI.States.BlendSourceAlpha;
    FPreviousBlendDestination := RCI.States.BlendDestinationAlpha;
    FPreviousTexture2D := stTexture2D in RCI.States.EnabledStates;
    FPreviousDepthFunc := RCI.States.DepthFunc;
    FPreviousDepthWrite := RCI.States.DepthWriteMask;
    glGetFloatv($0B00, @FPreviousColor);
    glPushMatrix;
    glLoadMatrixf(@OwnerBaseSceneObject.Scene.CurrentBuffer.ModelViewMatrix);
    RCI.States.UnSetGLState(stCullFace);
    RCI.States.Disable(stTexture2D);
    RCI.States.UnSetGLState(stLighting);
    RCI.States.SetBlendFunc(bfSrcAlpha, bfOne);
    RCI.States.SetGLState(stBlend);
    RCI.States.SetDepthFunc(cfLEqual);
    if FManager.FNoZWrite then
      RCI.States.SetDepthWriteMask(False);

    Count := FManager.FParticleCount;
    if Count > 1 then
    begin
      Distances := TSingleList.Create;
      Particles := TList.Create;
      for I := 0 to Count - 1 do
      begin
        Particle := @FManager.FParticles^[I];
        Distances.Add(VectorDotProduct(RCI.CameraDirection, Particle^.Position));
        Particles.Add(Particle);
      end;
      QuickSortLists(0, Count - 1, Distances, Particles);
      glGetFloatv($0BA6, @ModelView);
      DisplayList := glGenLists(1);
      try
        glNewList(DisplayList, $1300);
        FManager.AffParticle3D(FManager.FOuterColor.Channels, ModelView);
        glEndList;
        glPushMatrix;
        LastPosition := NullVector;
        SetVector(Color, FManager.FInnerColor.Channels);
        for I := Count - 1 downto 0 do
        begin
          Particle := PFireParticle(Particles[I]);
          glTranslatef(Particle^.Position[0] - LastPosition[0],
            Particle^.Position[1] - LastPosition[1], Particle^.Position[2] - LastPosition[2]);
          SetVector(LastPosition, Particle^.Position);
          Color[3] := Particle^.Density * Particle^.Life / Sqr(Particle^.InitialLife);
          glColor4fv(@Color);
          glCallList(DisplayList);
        end;
        glPopMatrix;
      finally
        glDeleteLists(DisplayList, 1);
      end;
      Particles.Free;
      Distances.Free;
    end;

    glPopMatrix;
    glColor4fv(@FPreviousColor);
    if FManager.FNoZWrite then
      RCI.States.SetDepthWriteMask(FPreviousDepthWrite);
    RCI.States.SetDepthFunc(FPreviousDepthFunc);
    RCI.States.SetGLState(stBlend, FPreviousBlend);
    RCI.States.SetBlendFunc(FPreviousBlendSource, FPreviousBlendDestination);
    RCI.States.SetGLState(stLighting, FPreviousLighting);
    RCI.States.SetGLState(stTexture2D, FPreviousTexture2D);
    RCI.States.SetGLState(stCullFace, FPreviousCullFace);
  end;
end;
{ @end $886CF0 }

{ @routine $88712C TOSWBFireFX_PostRender }
procedure TOSWBFireFX.PostRender(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo);
begin
  if Assigned(FManager) and not Assigned(FManager.FRenderer) then
    Render(Buffer, RCI);
end;
{ @end $88712C }

{ @routine $887150 TOSWFireFXRenderer_RegisterManager }
procedure TOSWFireFXRenderer.RegisterManager(Manager: TOSWFireFXManager);
begin
  if FManagers.IndexOf(Manager) = -1 then
    FManagers.Add(Manager);
end;
{ @end $887150 }

{ @routine $887178 TOSWFireFXRenderer_UnRegisterManager }
procedure TOSWFireFXRenderer.UnRegisterManager(Manager: TOSWFireFXManager);
begin
  FManagers.Remove(Manager);
end;
{ @end $887178 }

{ @routine $887184 TOSWFireFXRenderer_UnRegisterAll }
procedure TOSWFireFXRenderer.UnRegisterAll;
begin
  while FManagers.Count > 0 do
    TOSWFireFXManager(FManagers[FManagers.Count - 1]).SetRenderer(nil);
end;
{ @end $887184 }

{ @routine $8871B0 TOSWFireFXRenderer_Create }
constructor TOSWFireFXRenderer.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ObjectStyle := ObjectStyle + [osDirectDraw, osNoVisibilityCulling];
  FManagers := TPersistentObjectList.Create;
end;
{ @end $8871B0 }

{ @routine $887208 TOSWFireFXRenderer_Destroy }
destructor TOSWFireFXRenderer.Destroy;
begin
  UnRegisterAll;
  FManagers.Free;
  inherited Destroy;
end;
{ @end $887208 }

{ @routine $887240 TOSWFireFXRenderer_BuildList }
procedure TOSWFireFXRenderer.BuildList(var RCI: TRenderContextInfo);
var
  I, J: Integer;
  Manager: TOSWFireFXManager;
  Effect: TOSWBFireFX;
  Matrix: TMatrix;
begin
  glMatrixMode($1700);
  glPushMatrix;
  for I := FManagers.Count - 1 downto 0 do
  begin
    Manager := TOSWFireFXManager(FManagers.List^[I]);
    for J := Manager.FEffects.Count - 1 downto 0 do
    begin
      Effect := TOSWBFireFX(Manager.FEffects[J]);
      glLoadMatrixf(@RCI.ViewMatrix^[0, 0]);
      if Effect.FUnscale or Effect.FUnrotate or Effect.FUnposition then
      begin
        if Effect.FUnrotate or Effect.FUnposition then
          Matrix := Effect.OwnerBaseSceneObject.BuildAbsoluteMatrix(Effect.FUnscale,
            Effect.FUnrotate, Effect.FUnposition)
        else
          Matrix := Effect.OwnerBaseSceneObject.UnscaleAbsoluteMatrix;
        glMultMatrixf(@Matrix);
      end
      else
        glMultMatrixf(Effect.OwnerBaseSceneObject.AbsoluteMatrixAsAddress);
      Effect.Render(TOSWScene(RCI.Scene).CurrentBuffer, RCI);
    end;
  end;
  glPopMatrix;
end;
{ @end $887240 }

// @unit-initialization $887394
initialization
  RegisterOSWCollectionItemClass(TOSWBFireFX);
// @unit-finalization $887358
finalization
  UnregisterOSWCollectionItemClass(TOSWBFireFX);
end.
