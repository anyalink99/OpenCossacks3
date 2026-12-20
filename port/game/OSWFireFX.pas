unit OSWFireFX;
{$I oc3.inc}

{ The fire particle effect of the game (native unit OSWFireFX, 0x8853F4..0x8873A7; the OSW fork of GLScene's
  GLFireFX): the fire manager that simulates the particles, the fire effect of a scene object that renders them
  and the renderer object that draws all managers registered with it.

  Layout (32-bit offsets of the game, from the RTTI, the VMTs and the installed code):
    TOSWFireFXManager 0x98 (parent TOSWCadenceAbleComponent), TOSWBFireFX 0x30 (parent TOSWObjectPostEffect),
    TOSWFireFXRenderer 0xA4 (parent TOSWBaseSceneObject), TFireParticle 0x2C.

  PORT notes:
  - Virtual slots are overridden under the Sub_<VA8> names of the base slot bodies used by the other ported
    units (DoProgress 0x890850, Render 0x4CCB4C, PostRender 0x4CCB54, LoadFromStruct 0x4CC5FC, SaveToStruct
    0x4CC670, BuildList 0x4C9A0C).
  - Routines without an original name carry the name of the GLScene routine they were forked from; the
    Sub_<VA8> aliases keep the address names callable.
  - Random is OC3Random's Delphi-compatible generator; expressions that consume several Random values are
    evaluated into locals in the order of the game code (the effect consumes the shared generator). }

interface

uses Classes, OSWScene, OSWPersistentClasses, OSWVectorTypes, OSWMisc, OSWTexture, OSWCadencer, OSWCollection,
  OSWSerializer;

type
  TOSWFireFXManager = class;
  TOSWBFireFX = class;

  TOSWFireFXRenderer = class(TOSWBaseSceneObject)
  private
    FManagerList: TPersistentObjectList;         { A0 }
  protected
    procedure RegisterManager(Manager: TOSWFireFXManager);       { 0x887150 }
    procedure UnRegisterManager(Manager: TOSWFireFXManager);     { 0x887178 }
    procedure UnRegisterAll;                                     { 0x887184 }
  public
    constructor Create(AOwner: TComponent); override;            { 0x8871B0 }
    destructor Destroy; override;                                { 0x887208 }
    procedure Sub_004C9A0C(var rci: TRenderContextInfo); override; { 0x887240 BuildList }
  end;

  { The fire particle record and array of GLScene GLFireFX (element stride $2C: SetMaxParticles 0x8858C0). }
  PFireParticle = ^TFireParticle;
  TFireParticle = record
    Position: TVector;                           { 00 }
    Speed: TVector;                              { 10 }
    Alpha: Single;                               { 20 }
    TimeToLive, LifeLength: Single;              { 24, 28 }
  end;
  TFireParticleArray = array[0..MAXINT shr 6] of TFireParticle;
  PFireParticleArray = ^TFireParticleArray;

  TOSWFireFXManager = class(TOSWCadenceAbleComponent)
  private
    FClients: TList;                             { 30 }
    FFireParticles: PFireParticleArray;          { 34 }
    FFireDir: TOSWCoordinates;                   { 38 }
    FInitialDir: TOSWCoordinates;                { 3C }
    FCadencer: TOSWCadencer;                     { 40 }
    FMaxParticles: Integer;                      { 44 }
    FParticleLife: Integer;                      { 48 }
    FParticleSize: Single;                       { 4C }
    FFireDensity: Single;                        { 50 }
    FFireEvaporation: Single;                    { 54 }
    FFireCrown: Single;                          { 58 }
    FParticleInterval: Single;                   { 5C }
    IntervalDelta: Single;                       { 60 }
    NP: Integer;                                 { 64 }
    FInnerColor: TOSWColor;                      { 68 }
    FOuterColor: TOSWColor;                      { 6C }
    FFireBurst: Single;                          { 70 }
    FFireRadius: Single;                         { 74 }
    FDisabled: Boolean;                          { 78 }
    FPaused: Boolean;                            { 79 }
    FUseInterval: Boolean;                       { 7A }
    FNoZWrite: Boolean;                          { 7B }
    FRenderer: TOSWFireFXRenderer;               { 7C }
    FManagerName: String;                        { 80 }
    FProgressTimes: TProgressTimes;              { 88 }
    procedure SetFireDir(Value: TOSWCoordinates);                { 0x88582C }
    procedure SetInitialDir(Value: TOSWCoordinates);             { 0x885838 }
    procedure SetCadencer(Value: TOSWCadencer);                  { 0x885844 }
    function StoreParticleSize: Boolean;                         { 0x885870 }
    procedure SetInnerColor(Value: TOSWColor);                   { 0x885888 }
    procedure SetOuterColor(Value: TOSWColor);                   { 0x8858A4 }
    procedure SetRenderer(Value: TOSWFireFXRenderer);            { 0x88550C }
  protected
    procedure RegisterClient(Client: TOSWBFireFX);               { 0x8857BC }
    procedure UnRegisterClient(Client: TOSWBFireFX);             { 0x8857E4 }
    procedure UnRegisterAll;                                     { 0x8857F8 }
    procedure Notification(AComponent: TComponent; Operation: TOperation); override; { 0x8858F0 }
  public
    constructor Create(AOwner: TComponent); override;            { 0x885538 }
    destructor Destroy; override;                                { 0x885680 }
    procedure Assign(Source: TPersistent); override;             { 0x8856F8 }
    procedure Sub_00890850(const ProgressTime: TProgressTimes); override; { 0x88592C DoProgress }
    procedure SetMaxParticles(Value: Integer);                   { 0x8858C0 }
    procedure FireInit;                                          { 0x885940 }
    procedure IsotropicExplosion(Obj: TOSWBaseSceneObject; MinInitialSpeed, MaxInitialSpeed,
      LifeBoostFactor: Single; NbParticles: Integer = -1);       { 0x885958 }
    procedure RingExplosion(Obj: TOSWBaseSceneObject; MinInitialSpeed, MaxInitialSpeed, LifeBoostFactor: Single;
      const RingVectorX, RingVectorY: TAffineVector; NbParticles: Integer = -1); { 0x885AE4 }
    procedure CalcFire(Obj: TOSWBaseSceneObject; DeltaTime: Double; ParticleInterval, ParticleLife,
      FireAlpha: Single);                                        { 0x885CB0 }
    procedure AffParticle3d(Color2: TVector; const Mat: TMatrix); { 0x885EF0 }
    function LoadFromStruct(Struct: TOSWParserStruct): Boolean;  { 0x886108 }
    function SaveToStruct(Struct: TOSWParserStruct): Boolean;    { 0x886498 }
    { address names }
    procedure Sub_008858C0(Value: Integer); inline;
    procedure Sub_00885940; inline;
    procedure Sub_00885958(Obj: TOSWBaseSceneObject; NbParticles: Integer; MinInitialSpeed, MaxInitialSpeed,
      LifeBoostFactor: Single); inline;
    procedure Sub_00885CB0(Obj: TOSWBaseSceneObject; DeltaTime: Double; ParticleInterval, ParticleLife,
      FireAlpha: Single); inline;
    function Sub_00886108(Struct: TOSWParserStruct): Boolean; inline;
    function Sub_00886498(Struct: TOSWParserStruct): Boolean; inline;
    property ParticleCount: Integer read NP;
    property Particles: PFireParticleArray read FFireParticles;
    property ProgressTimes: TProgressTimes read FProgressTimes;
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
    property ManagerName: String read FManagerName write FManagerName;
  end;

  { The fire effect of a scene object (0x30). The GL state it changes is saved in the effect itself. }
  TOSWBFireFX = class(TOSWObjectPostEffect)
  private
    FManager: TOSWFireFXManager;                 { 10 }
    FUnscale: Boolean;                           { 14 }
    FUnrotate: Boolean;                          { 15 }
    FUnposition: Boolean;                        { 16 }
    FSavedCullFace: Boolean;                     { 17 }
    FSavedLighting: Boolean;                     { 18 }
    FSavedBlend: Boolean;                        { 19 }
    FSavedTexture2D: Boolean;                    { 1A }
    FSavedDepthMask: Boolean;                    { 1B }
    FSavedBlendSrc: Byte;                        { 1C }
    FSavedBlendDst: Byte;                        { 1D }
    FSavedDepthFunc: Byte;                       { 1E }
    FSavedColor: TVector;                        { 20 }
  protected
    procedure SetManager(Value: TOSWFireFXManager);              { 0x886CC8 }
  public
    constructor Create(AOwner: TOSWCollection); override;        { 0x8867B8 }
    destructor Destroy; override;                                { 0x8867FC }
    procedure Assign(Source: TPersistent); override;             { 0x886C84 }
    procedure WriteToFiler(Writer: TWriter); override;           { 0x886B5C }
    procedure ReadFromFiler(Reader: TReader); override;          { 0x886BB4 }
    procedure Loaded; override;                                  { 0x886C7C }
    class function FriendlyName: AnsiString; override;           { 0x88682C }
    class function FriendlyDescription: AnsiString; override;    { 0x886850 }
    function Sub_004CC5FC(Node: TOSWParserStruct): Boolean; override; { 0x886874 LoadFromStruct }
    function Sub_004CC670(Node: TOSWParserStruct): Boolean; override; { 0x8869EC SaveToStruct }
    procedure Sub_004CCB4C(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo); override; { 0x886CF0 Render }
    procedure Sub_004CCB54(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo); override; { 0x88712C PostRender }
  published
    property Manager: TOSWFireFXManager read FManager write SetManager;
    property Unscale: Boolean read FUnscale write FUnscale;
    property Unrotate: Boolean read FUnrotate write FUnrotate;
    property Unposition: Boolean read FUnposition write FUnposition;
  end;

function GetOrCreateFireFX(Effects: TOSWObjectEffects; const Name: AnsiString = ''): TOSWBFireFX; overload;
function GetOrCreateFireFX(Obj: TOSWBaseSceneObject; const Name: AnsiString = ''): TOSWBFireFX; overload;
function GetFireFX(Obj: TOSWBaseSceneObject; const Name: AnsiString = ''): TOSWBFireFX;

function Sub_008853F4(Effects: TOSWObjectEffects; const Name: AnsiString): TOSWBFireFX;
function Sub_00885480(Obj: TOSWBaseSceneObject; const Name: AnsiString): TOSWBFireFX;
function Sub_00885498(Obj: TOSWBaseSceneObject; const Name: AnsiString): TOSWBFireFX;

implementation

uses OC3Random, OSWOpenGL, OSWState, OSWGeometry, OSWVectorLists, XParticleFX;

const
  { the OSWGeometry / OSWTexture vector constants the game reads through pointers }
  cNullVector: TAffineVector = (0, 0, 0);       { 0x8F4A98 }
  cYHmgVector: TVector = (0, 1, 0, 0);          { 0x8F4AB4 }
  cNullHmgVector: TVector = (0, 0, 0, 0);       { 0x8F4B04 }
  cNullHmgPoint: TVector = (0, 0, 0, 1);        { 0x8F4B34 }
  cColorYellow: TVector = (1, 1, 0, 1);         { 0x8F597C }
  cColorOrange: TVector = (1, 0.5, 0, 1);       { 0x8F593C }

  cCoordsStyle2 = TOSWCoordinatesStyle(2);      { the style the game passes to both coordinates }

{ ---------------------------------------------------------------------------------------------------------- }
{ unit routines                                                                                             }
{ ---------------------------------------------------------------------------------------------------------- }

{ 0x8853F4 }
function GetOrCreateFireFX(Effects: TOSWObjectEffects; const Name: AnsiString): TOSWBFireFX;
var
  I: Integer;
begin
  if Name = '' then
  begin
    I := Effects.IndexOfClass(TOSWBFireFX);
    if I >= 0 then
      Result := TOSWBFireFX(Effects.Items[I])
    else
      Result := TOSWBFireFX.Create(Effects);
  end
  else
  begin
    I := Effects.IndexOfNameAndClass(Name, TOSWBFireFX);
    if I >= 0 then
      Result := Effects.Items[I] as TOSWBFireFX
    else
    begin
      Result := TOSWBFireFX.Create(Effects);
      Result.Name := Name;
    end;
  end;
end;

{ 0x885480 }
function GetOrCreateFireFX(Obj: TOSWBaseSceneObject; const Name: AnsiString): TOSWBFireFX;
begin
  Result := GetOrCreateFireFX(Obj.Effects, Name);
end;

{ 0x885498 }
function GetFireFX(Obj: TOSWBaseSceneObject; const Name: AnsiString): TOSWBFireFX;
var
  I: Integer;
begin
  if Name = '' then
  begin
    I := Obj.Effects.IndexOfClass(TOSWBFireFX);
    if I >= 0 then
      Result := TOSWBFireFX(Obj.Effects.Items[I])
    else
      Result := nil;
  end
  else
  begin
    I := Obj.Effects.IndexOfNameAndClass(Name, TOSWBFireFX);
    if I >= 0 then
      Result := Obj.Effects.Items[I] as TOSWBFireFX
    else
      Result := nil;
  end;
end;

function Sub_008853F4(Effects: TOSWObjectEffects; const Name: AnsiString): TOSWBFireFX;
begin
  Result := GetOrCreateFireFX(Effects, Name);
end;

function Sub_00885480(Obj: TOSWBaseSceneObject; const Name: AnsiString): TOSWBFireFX;
begin
  Result := GetOrCreateFireFX(Obj, Name);
end;

function Sub_00885498(Obj: TOSWBaseSceneObject; const Name: AnsiString): TOSWBFireFX;
begin
  Result := GetFireFX(Obj, Name);
end;

{ ---------------------------------------------------------------------------------------------------------- }
{ TOSWFireFXManager                                                                                         }
{ ---------------------------------------------------------------------------------------------------------- }

{ 0x885538 }
constructor TOSWFireFXManager.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FClients := TList.Create;
  Sub_0089072C(Self);                                   { RegisterManager }
  FFireDir := TOSWCoordinates.Create(Self, Sub_004A21E8(0, 0.5, 0, 0), cCoordsStyle2);
  FInitialDir := TOSWCoordinates.Create(Self, cYHmgVector, cCoordsStyle2);
  FMaxParticles := 256;
  FParticleSize := 1;
  FInnerColor := TOSWColor.Create(Self);
  FInnerColor.Sub_004E9A58(cColorYellow);
  FOuterColor := TOSWColor.Create(Self);
  FOuterColor.Sub_004E9A58(cColorOrange);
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
  IntervalDelta := 0;
  FireInit;
  FRenderer := nil;
  FCadencer := nil;
  FManagerName := '';
end;

{ 0x885680 }
destructor TOSWFireFXManager.Destroy;
begin
  SetCadencer(nil);
  SetRenderer(nil);
  UnRegisterAll;
  Sub_00890768(Self);                                   { DeRegisterManager }
  FreeMem(FFireParticles);
  FInnerColor.Free;
  FOuterColor.Free;
  FClients.Free;
  FFireDir.Free;
  FInitialDir.Free;
  inherited Destroy;
end;

{ 0x8856F8 (no inherited call, as in the game) }
procedure TOSWFireFXManager.Assign(Source: TPersistent);
var
  S: TOSWFireFXManager;
begin
  if Source is TOSWFireFXManager then
  begin
    S := TOSWFireFXManager(Source);
    SetFireDir(S.FFireDir);
    SetInitialDir(S.FInitialDir);
    SetCadencer(S.FCadencer);
    SetMaxParticles(S.FMaxParticles);
    FParticleSize := S.FParticleSize;
    SetInnerColor(S.FInnerColor);
    SetOuterColor(S.FOuterColor);
    FFireDensity := S.FFireDensity;
    FFireEvaporation := S.FFireEvaporation;
    FFireCrown := S.FFireCrown;
    FParticleLife := S.FParticleLife;
    FFireBurst := S.FFireBurst;
    FFireRadius := S.FFireRadius;
    FDisabled := S.FDisabled;
    FPaused := S.FPaused;
    FParticleInterval := S.FParticleInterval;
    FUseInterval := S.FUseInterval;
    FNoZWrite := S.FNoZWrite;
    SetRenderer(S.FRenderer);
    FManagerName := S.FManagerName;
  end;
end;

{ 0x88550C }
procedure TOSWFireFXManager.SetRenderer(Value: TOSWFireFXRenderer);
begin
  if FRenderer <> Value then
  begin
    if Assigned(FRenderer) then
      FRenderer.UnRegisterManager(Self);
    FRenderer := Value;
    if Assigned(FRenderer) then
      FRenderer.RegisterManager(Self);
  end;
end;

{ 0x8857BC }
procedure TOSWFireFXManager.RegisterClient(Client: TOSWBFireFX);
begin
  if Client = nil then Exit;
  if FClients.IndexOf(Client) >= 0 then Exit;
  FClients.Add(Client);
  Client.FManager := Self;
end;

{ 0x8857E4 }
procedure TOSWFireFXManager.UnRegisterClient(Client: TOSWBFireFX);
begin
  if Client = nil then Exit;
  Client.FManager := nil;
  FClients.Remove(Client);
end;

{ 0x8857F8 }
procedure TOSWFireFXManager.UnRegisterAll;
var
  I: Integer;
begin
  for I := 0 to FClients.Count - 1 do
    TOSWBFireFX(FClients[I]).FManager := nil;
  FClients.Clear;
end;

{ 0x88582C }
procedure TOSWFireFXManager.SetFireDir(Value: TOSWCoordinates);
begin
  FFireDir.Assign(Value);
end;

{ 0x885838 }
procedure TOSWFireFXManager.SetInitialDir(Value: TOSWCoordinates);
begin
  FInitialDir.Assign(Value);
end;

{ 0x885844 }
procedure TOSWFireFXManager.SetCadencer(Value: TOSWCadencer);
begin
  if FCadencer <> Value then
  begin
    if Assigned(FCadencer) then
      FCadencer.Sub_0050ABEC(Self);                     { UnSubscribe }
    FCadencer := Value;
    if Assigned(FCadencer) then
      FCadencer.Sub_0050ABAC(Self);                     { Subscribe }
  end;
end;

{ 0x885870 }
function TOSWFireFXManager.StoreParticleSize: Boolean;
begin
  Result := FParticleSize <> 1;
end;

{ 0x885888 }
procedure TOSWFireFXManager.SetInnerColor(Value: TOSWColor);
begin
  if FInnerColor <> Value then
  begin
    FInnerColor.Sub_004E9A90(Value.FColor);
    FireInit;
  end;
end;

{ 0x8858A4 }
procedure TOSWFireFXManager.SetOuterColor(Value: TOSWColor);
begin
  if FOuterColor <> Value then
  begin
    FOuterColor.Sub_004E9A90(Value.FColor);
    FireInit;
  end;
end;

{ 0x8858C0 }
procedure TOSWFireFXManager.SetMaxParticles(Value: Integer);
begin
  if Value <> FMaxParticles then
  begin
    if Value > 0 then
      FMaxParticles := Value
    else
      FMaxParticles := 0;
    ReallocMem(FFireParticles, FMaxParticles * SizeOf(TFireParticle));
    if NP > FMaxParticles then
      NP := FMaxParticles;
  end;
end;

{ 0x8858F0 }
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

{ 0x88592C }
procedure TOSWFireFXManager.Sub_00890850(const ProgressTime: TProgressTimes);
begin
  FProgressTimes := ProgressTime;
end;

{ 0x885940 }
procedure TOSWFireFXManager.FireInit;
begin
  IntervalDelta := 0;
  NP := 0;
  ReallocMem(FFireParticles, FMaxParticles * SizeOf(TFireParticle));
end;

{ 0x885958 }
procedure TOSWFireFXManager.IsotropicExplosion(Obj: TOSWBaseSceneObject; MinInitialSpeed, MaxInitialSpeed,
  LifeBoostFactor: Single; NbParticles: Integer);
var
  V, Pos: TVector;
  Nb: Integer;
  RX, RY, RZ, S: Single;
  P: PFireParticle;
begin
  if NbParticles < 0 then
    Nb := MaxInt
  else
    Nb := NbParticles;
  if Obj <> nil then
    Pos := Obj.Sub_004CA428
  else
    Pos := cNullHmgPoint;
  while (NP < FMaxParticles) and (Nb > 0) do
  begin
    RX := Random - 0.5;
    RY := Random - 0.5;
    RZ := Random - 0.5;
    Sub_004A225C(V, RX, RY, RZ, 0);
    Sub_004A3418(V);
    S := Random * (MaxInitialSpeed - MinInitialSpeed) + MinInitialSpeed;
    Sub_004A35F4(V, S);
    P := @FFireParticles^[NP];
    RX := (Random * 2 - 1) * FFireRadius;
    RY := (Random * 2 - 1) * FFireRadius;
    RZ := (Random * 2 - 1) * FFireRadius;
    P^.Position := Sub_004A238C(Pos, Sub_004A21E8(RX, RY, RZ, 0));
    P^.Speed := V;
    P^.TimeToLive := (Random * 0.5 + 0.5) * FParticleLife * LifeBoostFactor;
    P^.LifeLength := P^.TimeToLive;
    P^.Alpha := FFireDensity;
    Inc(NP);
    Dec(Nb);
  end;
end;

{ 0x885AE4 }
procedure TOSWFireFXManager.RingExplosion(Obj: TOSWBaseSceneObject; MinInitialSpeed, MaxInitialSpeed,
  LifeBoostFactor: Single; const RingVectorX, RingVectorY: TAffineVector; NbParticles: Integer);
var
  FX, FY, D, S, RX, RY, RZ: Single;
  V, Pos: TVector;
  A: TAffineVector;
  Nb: Integer;
  P: PFireParticle;
begin
  if NbParticles < 0 then
    Nb := MaxInt
  else
    Nb := NbParticles;
  if Obj <> nil then
    Pos := Obj.Sub_004CA428
  else
    Pos := cNullHmgPoint;
  while (NP < FMaxParticles) and (Nb > 0) do
  begin
    FX := Random - 0.5;
    FY := Random - 0.5;
    D := Sub_004A6934(Sqr(FX) + Sqr(FY));             { RSqrt }
    A := Sub_004A27D0(RingVectorX, RingVectorY, FX * D, FY * D);
    V[0] := A[0];
    V[1] := A[1];
    V[2] := A[2];
    V[3] := 1;
    S := Random * (MaxInitialSpeed - MinInitialSpeed) + MinInitialSpeed;
    Sub_004A35F4(V, S);
    P := @FFireParticles^[NP];
    RX := (Random * 2 - 1) * FFireRadius;
    RY := (Random * 2 - 1) * FFireRadius;
    RZ := (Random * 2 - 1) * FFireRadius;
    P^.Position := Sub_004A238C(Pos, Sub_004A21E8(RX, RY, RZ, 0));
    P^.Speed := V;
    P^.TimeToLive := (Random * 0.5 + 0.5) * FParticleLife * LifeBoostFactor;
    P^.LifeLength := P^.TimeToLive;
    P^.Alpha := FFireDensity;
    Inc(NP);
    Dec(Nb);
  end;
end;

{ 0x885CB0 }
procedure TOSWFireFXManager.CalcFire(Obj: TOSWBaseSceneObject; DeltaTime: Double; ParticleInterval, ParticleLife,
  FireAlpha: Single);
var
  N, I: Integer;
  FDelta, RX, RY, RZ, Angle: Single;
  V, Org: TVector;
  P: PFireParticle;
begin
  { age and move the particles; a dead particle is replaced by the last one }
  N := 0;
  I := 0;
  while N < NP do
  begin
    P := @FFireParticles^[I];
    P^.TimeToLive := P^.TimeToLive - DeltaTime;
    if P^.TimeToLive <= 0 then
    begin
      Dec(NP);
      FFireParticles^[I] := FFireParticles^[NP];
    end
    else
    begin
      P^.Speed := Sub_004A2888(P^.Speed, FFireDir.FCoords, 1, DeltaTime);
      P^.Position := Sub_004A2888(P^.Position, P^.Speed, 1, DeltaTime);
      Inc(N);
      Inc(I);
    end;
  end;
  { create new particles }
  if FDisabled then Exit;
  if Obj <> nil then
    Org := Obj.Sub_004CA428
  else
    Org := cNullHmgPoint;
  IntervalDelta := DeltaTime / ParticleInterval + IntervalDelta;
  if FUseInterval and (IntervalDelta <= 1) then Exit;
  FDelta := Sub_004A69FC(IntervalDelta);                { Frac }
  while NP < FMaxParticles do
  begin
    RX := (Random * 2 - 1) * FFireRadius;
    RY := (Random * 2 - 1) * FFireRadius;
    RZ := (Random * 2 - 1) * FFireRadius + FFireCrown;
    Sub_004A225C(V, RX, RY, RZ, 0);
    Angle := Random * 2 * Pi;
    Sub_004A3B9C(PAffineVector(@V)^, Angle);            { RotateVectorAroundY }
    Sub_004A2430(V, Org);
    P := @FFireParticles^[NP];
    P^.Position := V;
    P^.Speed := FInitialDir.FCoords;
    P^.TimeToLive := (Random * 0.5 + 0.5) * ParticleLife;
    P^.LifeLength := P^.TimeToLive;
    P^.Alpha := FireAlpha;
    Inc(NP);
    if FUseInterval then Break;
  end;
  IntervalDelta := FDelta;
end;

{ 0x885EF0 }
procedure TOSWFireFXManager.AffParticle3d(Color2: TVector; const Mat: TMatrix);
var
  VX, VY: TVector;
  I: Integer;
begin
  for I := 0 to 2 do
  begin
    VX[I] := Mat[I][0] * FParticleSize;
    VY[I] := Mat[I][1] * FParticleSize;
  end;
  glBegin(GL_TRIANGLE_FAN);
  glVertex3fv(@cNullVector);
  glColor4f(Color2[0], Color2[1], Color2[2], 0.0);
  glVertex3f(-VX[0], -VX[1], -VX[2]);
  glVertex3f(-0.5 * VX[0] + FFireEvaporation * VY[0],
             -0.5 * VX[1] + FFireEvaporation * VY[1],
             -0.5 * VX[2] + FFireEvaporation * VY[2]);
  glVertex3f(0.5 * VX[0] + FFireEvaporation * VY[0],
             0.5 * VX[1] + FFireEvaporation * VY[1],
             0.5 * VX[2] + FFireEvaporation * VY[2]);
  glVertex3f(VX[0], VX[1], VX[2]);
  glVertex3f(0.5 * VX[0] - FFireEvaporation * VY[0],
             0.5 * VX[1] - FFireEvaporation * VY[1],
             0.5 * VX[2] - FFireEvaporation * VY[2]);
  glVertex3f(-0.5 * VX[0] - FFireEvaporation * VY[0],
             -0.5 * VX[1] - FFireEvaporation * VY[1],
             -0.5 * VX[2] - FFireEvaporation * VY[2]);
  glVertex3f(-VX[0], -VX[1], -VX[2]);
  glEnd;
end;

{ 0x886108 }
function TOSWFireFXManager.LoadFromStruct(Struct: TOSWParserStruct): Boolean;
var
  V: TVector;
  S: Single;
  I: Integer;
  B: Boolean;
begin
  Result := False;
  if Struct = nil then Exit;
  V := cYHmgVector;
  Struct.Sub_00896550(V, 'FireDir', 3);
  FFireDir.Sub_00890CD0(V);
  V := cYHmgVector;
  Struct.Sub_00896550(V, 'InitialDir', 3);
  FInitialDir.Sub_00890CD0(V);
  I := 256;
  Struct.Sub_00895E58(I, 'MaxParticles');
  SetMaxParticles(I);
  S := 1;
  Struct.Sub_00895F10(S, 'ParticleSize');
  FParticleSize := S;
  V := cNullHmgVector;
  Struct.Sub_0089667C(V, 'InnerColor', 4);
  FInnerColor.Sub_004E9A90(V);
  V := cNullHmgVector;
  Struct.Sub_0089667C(V, 'OuterColor', 4);
  FOuterColor.Sub_004E9A90(V);
  S := 1;
  Struct.Sub_00895F10(S, 'FireDensity');
  FFireDensity := S;
  S := 0.86;
  Struct.Sub_00895F10(S, 'FireEvaporation');
  FFireEvaporation := S;
  S := 0;
  Struct.Sub_00895F10(S, 'FireCrown');
  FFireCrown := S;
  I := 3;
  Struct.Sub_00895E58(I, 'ParticleLife');
  FParticleLife := I;
  S := 0;
  Struct.Sub_00895F10(S, 'FireBurst');
  FFireBurst := S;
  S := 0;
  Struct.Sub_00895F10(S, 'FireRadius');
  FFireRadius := S;
  B := False;
  Struct.Sub_00895DFC(B, 'Disabled');
  FDisabled := B;
  B := False;
  Struct.Sub_00895DFC(B, 'Paused');
  FPaused := B;
  S := 0.1;
  Struct.Sub_00895F10(S, 'ParticleInterval');
  FParticleInterval := S;
  B := False;
  Struct.Sub_00895DFC(B, 'UseInterval');
  FUseInterval := B;
  B := False;
  Struct.Sub_00895DFC(B, 'NoZWrite');
  FNoZWrite := B;
  Result := True;
end;

{ 0x886498 }
function TOSWFireFXManager.SaveToStruct(Struct: TOSWParserStruct): Boolean;
var
  V: TVector;
  S: Single;
  I: Integer;
  B: Boolean;
begin
  Result := False;
  if Struct = nil then Exit;
  V := FFireDir.FCoords;
  Struct.Sub_00896550(V, 'FireDir', 3);
  V := FInitialDir.FCoords;
  Struct.Sub_00896550(V, 'InitialDir', 3);
  I := FMaxParticles;
  Struct.Sub_00895E58(I, 'MaxParticles');
  S := FParticleSize;
  Struct.Sub_00895F10(S, 'ParticleSize');
  V := FInnerColor.FColor;
  Struct.Sub_0089667C(V, 'InnerColor', 4);
  V := FOuterColor.FColor;
  Struct.Sub_0089667C(V, 'OuterColor', 4);
  S := FFireDensity;
  Struct.Sub_00895F10(S, 'FireDensity');
  S := FFireEvaporation;
  Struct.Sub_00895F10(S, 'FireEvaporation');
  S := FFireCrown;
  Struct.Sub_00895F10(S, 'FireCrown');
  I := FParticleLife;
  Struct.Sub_00895E58(I, 'ParticleLife');
  S := FFireBurst;
  Struct.Sub_00895F10(S, 'FireBurst');
  S := FFireRadius;
  Struct.Sub_00895F10(S, 'FireRadius');
  B := FDisabled;
  Struct.Sub_00895DFC(B, 'Disabled');
  B := FPaused;
  Struct.Sub_00895DFC(B, 'Paused');
  S := FParticleInterval;
  Struct.Sub_00895F10(S, 'ParticleInterval');
  B := FUseInterval;
  Struct.Sub_00895DFC(B, 'UseInterval');
  B := FNoZWrite;
  Struct.Sub_00895DFC(B, 'NoZWrite');
  Result := True;
end;

procedure TOSWFireFXManager.Sub_008858C0(Value: Integer);
begin
  SetMaxParticles(Value);
end;

procedure TOSWFireFXManager.Sub_00885940;
begin
  FireInit;
end;

procedure TOSWFireFXManager.Sub_00885958(Obj: TOSWBaseSceneObject; NbParticles: Integer; MinInitialSpeed,
  MaxInitialSpeed, LifeBoostFactor: Single);
begin
  IsotropicExplosion(Obj, MinInitialSpeed, MaxInitialSpeed, LifeBoostFactor, NbParticles);
end;

procedure TOSWFireFXManager.Sub_00885CB0(Obj: TOSWBaseSceneObject; DeltaTime: Double; ParticleInterval,
  ParticleLife, FireAlpha: Single);
begin
  CalcFire(Obj, DeltaTime, ParticleInterval, ParticleLife, FireAlpha);
end;

function TOSWFireFXManager.Sub_00886108(Struct: TOSWParserStruct): Boolean;
begin
  Result := LoadFromStruct(Struct);
end;

function TOSWFireFXManager.Sub_00886498(Struct: TOSWParserStruct): Boolean;
begin
  Result := SaveToStruct(Struct);
end;

{ ---------------------------------------------------------------------------------------------------------- }
{ TOSWBFireFX                                                                                               }
{ ---------------------------------------------------------------------------------------------------------- }

{ 0x8867B8 }
constructor TOSWBFireFX.Create(AOwner: TOSWCollection);
begin
  inherited Create(AOwner);
  FUnscale := True;
  FUnrotate := False;
  FUnposition := False;
end;

{ 0x8867FC }
destructor TOSWBFireFX.Destroy;
begin
  SetManager(nil);
  inherited Destroy;
end;

{ 0x88682C }
class function TOSWBFireFX.FriendlyName: AnsiString;
begin
  Result := 'FireFX';
end;

{ 0x886850 }
class function TOSWBFireFX.FriendlyDescription: AnsiString;
begin
  Result := 'Fire FX';
end;

{ The particle library item named LibManagerName becomes the manager when it is a fire manager (0x886874,
  0x886BB4). }
procedure AttachToLibManager(FX: TOSWBFireFX; const LibManagerName: AnsiString);
var
  Item: TXPFXItem;
begin
  if (LibManagerName <> '') and (FX.Sub_004CC5C8 <> nil) and (G008F4D4C <> nil) then
  begin
    Item := G008F4D4C.Sub_0076046C(LibManagerName);
    if (Item <> nil) and (Item.Manager <> nil) and (Item.Manager <> FX.FManager) and
      (Item.GetPFXType = pfxFire) then
      FX.SetManager(TOSWFireFXManager(Item.Manager));
  end;
end;

{ 0x886874 }
function TOSWBFireFX.Sub_004CC5FC(Node: TOSWParserStruct): Boolean;
begin
  if Node <> nil then
  begin
    Name := Node.Sub_00896BAC('LibSourceName', Name);
    AttachToLibManager(Self, Node.Sub_00896BAC('LibManagerName', ''));
    FUnscale := Node.Sub_008967B4('Unscale', FUnscale);
    FUnrotate := Node.Sub_008967B4('Unrotate', FUnrotate);
    FUnposition := Node.Sub_008967B4('Unposition', FUnposition);
    Result := True;
  end
  else
    Result := False;
end;

{ 0x8869EC }
function TOSWBFireFX.Sub_004CC670(Node: TOSWParserStruct): Boolean;
begin
  if Node <> nil then
  begin
    Node.Sub_008971C4('ClassName', ClassName);
    Node.Sub_008971C4('Name', Name);
    Node.Sub_008971C4('LibSourceName', Name);
    if FManager <> nil then
      Node.Sub_008971C4('LibManagerName', FManager.FManagerName);
    Node.Sub_00896E90('Unscale', FUnscale);
    Node.Sub_00896E90('Unrotate', FUnrotate);
    Node.Sub_00896E90('Unposition', FUnposition);
    Result := True;
  end
  else
    Result := False;
end;

{ 0x886B5C }
procedure TOSWBFireFX.WriteToFiler(Writer: TWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  if FManager <> nil then
    Writer.WriteString(FManager.FManagerName)
  else
    Writer.WriteString('');
  Writer.WriteBoolean(FUnscale);
  Writer.WriteBoolean(FUnrotate);
  Writer.WriteBoolean(FUnposition);
end;

{ 0x886BB4 }
procedure TOSWBFireFX.ReadFromFiler(Reader: TReader);
var
  S: AnsiString;
begin
  inherited ReadFromFiler(Reader);
  Reader.ReadInteger;
  S := Reader.ReadString;
  AttachToLibManager(Self, S);
  FUnscale := Reader.ReadBoolean;
  FUnrotate := Reader.ReadBoolean;
  FUnposition := Reader.ReadBoolean;
end;

{ 0x886C7C: the game calls TOSWCollectionItem.Loaded directly }
procedure TOSWBFireFX.Loaded;
begin
  inherited Loaded;
end;

{ 0x886C84 }
procedure TOSWBFireFX.Assign(Source: TPersistent);
begin
  if Source is TOSWBFireFX then
  begin
    SetManager(TOSWBFireFX(Source).FManager);
    FUnscale := TOSWBFireFX(Source).FUnscale;
    FUnrotate := TOSWBFireFX(Source).FUnrotate;
    FUnposition := TOSWBFireFX(Source).FUnposition;
  end;
  inherited Assign(Source);
end;

{ 0x886CC8 }
procedure TOSWBFireFX.SetManager(Value: TOSWFireFXManager);
begin
  if FManager = Value then Exit;
  if FManager <> nil then
    FManager.UnRegisterClient(Self);
  if Value <> nil then
    Value.RegisterClient(Self);
end;

{ 0x886CF0 }
procedure TOSWBFireFX.Sub_004CCB4C(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo);
var
  N, I, LastIdx: Integer;
  DistList: TSingleList;
  ObjList: TList;
  ListIdx: Cardinal;
  InnerColor: TVector;
  LastTr: TAffineVector;
  Mat: TMatrix;
  FP: PFireParticle;
  M: TOSWFireFXManager;
  States: TOSWStateCache;
begin
  if (FManager = nil) or not Sub_004CC5D8 then Exit;
  M := FManager;
  if not M.FPaused and (M.FParticleInterval > 0) then
    M.CalcFire(Sub_004CC5C8, (Abs(M.FFireBurst) + 1) * M.FProgressTimes.deltaTime, M.FParticleInterval,
      M.FParticleLife, Sub_004A6E64(Sub_004CCB68, 0, 1) * M.FFireDensity);

  States := TOSWStateCache(rci.GLStates);
  FSavedCullFace := TOSWState(4) in States.States;
  FSavedLighting := TOSWState(8) in States.States;
  FSavedBlend := TOSWState(2) in States.States;
  FSavedBlendSrc := Ord(States.BlendSrcAlpha);          { +131 }
  FSavedBlendDst := Ord(States.BlendDstAlpha);          { +133 }
  FSavedTexture2D := TOSWState(20) in States.States;
  FSavedDepthFunc := Ord(States.DepthFunc);
  FSavedDepthMask := States.DepthWriteMask;

  glGetFloatv(GL_CURRENT_COLOR, @FSavedColor);
  glPushMatrix;
  glLoadMatrixf(@Sub_004CC5C8.Scene.CurrentBuffer.ModelViewMatrix);

  States.Sub_0088F148(4);
  States.Sub_0088EFE8(20);
  States.Sub_0088F148(8);
  States.Sub_0088FB78(6, 1);
  States.Sub_0088F0F0(2);
  States.Sub_0088FB14(3);
  if FManager.FNoZWrite then
    States.Sub_0088FAF8(False);

  N := FManager.NP;
  if N > 1 then
  begin
    DistList := TSingleList.Create;
    ObjList := TList.Create;
    for I := 0 to N - 1 do
    begin
      FP := @FManager.FFireParticles^[I];
      DistList.Sub_004AA7AC(Sub_004A29E8(rci.cameraDirection, FP^.Position));
      ObjList.Add(FP);
    end;
    LastIdx := N - 1;
    Sub_004A917C(0, LastIdx, DistList, ObjList);

    glGetFloatv(GL_MODELVIEW_MATRIX, @Mat);
    ListIdx := glGenLists(1);
    try
      glNewList(ListIdx, GL_COMPILE);
      FManager.AffParticle3d(FManager.FOuterColor.FColor, Mat);
      glEndList;

      glPushMatrix;
      LastTr := cNullVector;
      Sub_004A229C(InnerColor, FManager.FInnerColor.FColor);
      for I := LastIdx downto 0 do
      begin
        FP := PFireParticle(ObjList[I]);
        glTranslatef(FP^.Position[0] - LastTr[0], FP^.Position[1] - LastTr[1], FP^.Position[2] - LastTr[2]);
        Sub_004A21A0(LastTr, FP^.Position);
        InnerColor[3] := FP^.Alpha * FP^.TimeToLive / Sqr(FP^.LifeLength);
        glColor4fv(@InnerColor);
        glCallList(ListIdx);
      end;
      glPopMatrix;
    finally
      glDeleteLists(ListIdx, 1);
    end;
    ObjList.Free;
    DistList.Free;
  end;

  glPopMatrix;
  glColor4fv(@FSavedColor);
  if FManager.FNoZWrite then
    States.Sub_0088FAF8(FSavedDepthMask);
  States.Sub_0088FB14(FSavedDepthFunc);
  States.Sub_0088F0E0(2, FSavedBlend);
  States.Sub_0088FB78(FSavedBlendSrc, FSavedBlendDst);
  States.Sub_0088F0E0(8, FSavedLighting);
  States.Sub_0088F0E0(20, FSavedTexture2D);
  States.Sub_0088F0E0(4, FSavedCullFace);
end;

{ 0x88712C: renders here only when the manager has no renderer }
procedure TOSWBFireFX.Sub_004CCB54(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo);
begin
  if (FManager <> nil) and (FManager.FRenderer = nil) then
    Sub_004CCB4C(SceneBuffer, rci);
end;

{ ---------------------------------------------------------------------------------------------------------- }
{ TOSWFireFXRenderer                                                                                        }
{ ---------------------------------------------------------------------------------------------------------- }

{ 0x8871B0 }
constructor TOSWFireFXRenderer.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ObjectStyle := ObjectStyle + [osDirectDraw, osNoVisibilityCulling]; { or $09 }
  FManagerList := TPersistentObjectList.Create;
end;

{ 0x887208 }
destructor TOSWFireFXRenderer.Destroy;
begin
  UnRegisterAll;
  FManagerList.Free;
  inherited Destroy;
end;

{ 0x887150 }
procedure TOSWFireFXRenderer.RegisterManager(Manager: TOSWFireFXManager);
begin
  if FManagerList.IndexOf(Manager) = -1 then
    FManagerList.Add(Manager);
end;

{ 0x887178 }
procedure TOSWFireFXRenderer.UnRegisterManager(Manager: TOSWFireFXManager);
begin
  FManagerList.Remove(Manager);
end;

{ 0x887184 }
procedure TOSWFireFXRenderer.UnRegisterAll;
begin
  while FManagerList.Count > 0 do
    TOSWFireFXManager(FManagerList[FManagerList.Count - 1]).SetRenderer(nil);
end;

{ 0x887240 }
procedure TOSWFireFXRenderer.Sub_004C9A0C(var rci: TRenderContextInfo);
var
  M: TMatrix;
  I, J: Integer;
  Manager: TOSWFireFXManager;
  FX: TOSWBFireFX;
begin
  glMatrixMode(GL_MODELVIEW);
  glPushMatrix;
  for I := FManagerList.Count - 1 downto 0 do
  begin
    Manager := TOSWFireFXManager(FManagerList.List^[I]);
    for J := Manager.FClients.Count - 1 downto 0 do
    begin
      FX := TOSWBFireFX(Manager.FClients[J]);
      glLoadMatrixf(PGLfloat(rci.modelViewMatrix));
      if FX.FUnscale or FX.FUnrotate or FX.FUnposition then
      begin
        if FX.FUnrotate or FX.FUnposition then
          M := FX.Sub_004CC5C8.Sub_004CA08C(FX.FUnscale, FX.FUnrotate, FX.FUnposition)
        else
          FX.Sub_004CC5C8.Sub_004CA1E0(M);
        glMultMatrixf(@M);
      end
      else
        glMultMatrixf(PGLfloat(FX.Sub_004CC5C8.Sub_004CA154));
      FX.Sub_004CCB4C(TOSWScene(rci.scene).CurrentBuffer, rci);
    end;
  end;
  glPopMatrix;
end;

initialization
  { 0x887394 }
  RegisterOSWCollectionItemClass(TOSWBFireFX);

finalization
  { 0x887358 }
  UnregisterOSWCollectionItemClass(TOSWBFireFX);

end.
