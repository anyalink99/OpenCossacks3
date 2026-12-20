unit OSWFireFX;
{$I oc3.inc}

{ Sixth route (class-metadata-witness-6): the effect renderer of the native unit OSWFireFX (RTTI unit name). Its own
  field holds the list of the effect managers drawn by the renderer: the installed constructor creates the OSW
  fork's TPersistentObjectList into it, the installed destructor frees it. The seventh route declares the field with
  that class (declared OSWPersistentClasses, owner decision V1; the sixth route used its nearest declarable ancestor, B2); the name is that of the GLScene ancestor
  (TGLParticleFXRenderer.FManagerList). Methods are outside this description. }

interface

uses Classes, OSWScene, OSWPersistentClasses, OSWVectorTypes, OSWMisc, OSWTexture, OSWCadencer;

type
  TOSWFireFXRenderer = class(TOSWBaseSceneObject)
  private
    FManagerList: TPersistentObjectList;
  end;

  { The fire particle record and array of GLScene GLFireFX (element stride $2C: SetMaxParticles 0x8858C0). }
  PFireParticle = ^TFireParticle;
  TFireParticle = record
    Position: TVector;
    Speed: TVector;
    Alpha: Single;
    TimeToLive, LifeLength: Single;
  end;
  TFireParticleArray = array[0..MAXINT shr 6] of TFireParticle;
  PFireParticleArray = ^TFireParticleArray;

  { Thirty-fourth route (class-metadata-witness-34, CORE14): the fire effect manager (GLScene TGLFireFXManager);
    FProgressTimes is a descriptive name. }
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
    procedure dep_0088582C(Value: TOSWCoordinates);
    procedure dep_00885838(Value: TOSWCoordinates);
    procedure dep_00885844(Value: TOSWCadencer);
    procedure dep_008858C0(Value: Integer);
    function dep_00885870: Boolean;
    procedure dep_00885888(Value: TOSWColor);
    procedure dep_008858A4(Value: TOSWColor);
    procedure dep_0088550C(Value: TOSWFireFXRenderer);
  published
    property FireDir: TOSWCoordinates read FFireDir write dep_0088582C;
    property InitialDir: TOSWCoordinates read FInitialDir write dep_00885838;
    property Cadencer: TOSWCadencer read FCadencer write dep_00885844;
    property MaxParticles: Integer read FMaxParticles write dep_008858C0 default 256;
    property ParticleSize: Single read FParticleSize write FParticleSize stored dep_00885870;
    property InnerColor: TOSWColor read FInnerColor write dep_00885888;
    property OuterColor: TOSWColor read FOuterColor write dep_008858A4;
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
    property Renderer: TOSWFireFXRenderer read FRenderer write dep_0088550C;
    property ManagerName: String read FManagerName write FManagerName;
  end;

implementation

procedure TOSWFireFXManager.dep_0088582C(Value: TOSWCoordinates); begin end;
procedure TOSWFireFXManager.dep_00885838(Value: TOSWCoordinates); begin end;
procedure TOSWFireFXManager.dep_00885844(Value: TOSWCadencer); begin end;
procedure TOSWFireFXManager.dep_008858C0(Value: Integer); begin end;
function TOSWFireFXManager.dep_00885870: Boolean; begin Result := True; end;
procedure TOSWFireFXManager.dep_00885888(Value: TOSWColor); begin end;
procedure TOSWFireFXManager.dep_008858A4(Value: TOSWColor); begin end;
procedure TOSWFireFXManager.dep_0088550C(Value: TOSWFireFXRenderer); begin end;

end.
