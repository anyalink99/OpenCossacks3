unit GB0088C508_G2;
interface
uses Classes, GC0088C508_G2;
type
  TProgressTimes = record
    deltaTime, newTime: Double;
  end;
  TAffineVector = array[0..2] of Single;
  { OSWMisc: GLScene TGLCadenceAbleComponent / TGLUpdateAbleComponent (VMT slots $30 / $34) }
  TOSWCadenceAbleComponent = class(TComponent)
  public
    procedure DoProgress(const progressTime: TProgressTimes); virtual;
  end;
  TOSWUpdateAbleComponent = class(TOSWCadenceAbleComponent)
  public
    procedure NotifyChange(Sender: TObject); virtual;
  end;
  { OSWCadencer: GLScene TGLCustomCadencedComponent / TGLCadencedComponent (Cadencer at +30) }
  TOSWCustomCadencedComponent = class(TOSWUpdateAbleComponent)
  private
    FCadencer: TComponent;
  end;
  TOSWCadencedComponent = class(TOSWCustomCadencedComponent)
  end;
  TBlendingMode = (bmOpaque, bmTransparency, bmAdditive, bmAlphaTest50, bmAlphaTest100, bmModulate);
  TPFXCreateParticleEvent = procedure(Sender: TObject; aParticle: TObject) of object;
  { OSWParticleFX.TOSWParticleFXManager (instance size $64; published Renderer +38, OnCreateParticle +48,
    ManagerName +58, ZTest +5C, ZSort +5E, NoFog +5F; BlendingMode +34) }
  TOSWParticleFXManager = class(TOSWCadencedComponent)
  private
    FBlendingMode: TBlendingMode;
    FRenderer: TComponent;
    FParticles: TObject;
    FNextID: Integer;
    FOnCreateParticle: TPFXCreateParticleEvent;
    FAutoFreeWhenEmpty: Boolean;
    FUsers: TList;
    FManagerName: string;
    FZTest: Boolean;
    FOldDepthTest: ByteBool;
    FZSort: Boolean;
    FNoFog: Boolean;
    FOldFog: Boolean;
  public
    constructor Create(AOwner: TComponent); override;
  end;
  { OSWParticleFX.TOSWDynamicPFXManager (instance size $84; published Acceleration +68, Friction +6C;
    CurrentTime +70 written by DoProgress 0088C3E4) }
  TOSWDynamicPFXManager = class(TOSWParticleFXManager)
  private
    FAcceleration: TPersistent;
    FFriction: Single;
    FCurrentTime: Double;
    FRotationCenter: TAffineVector;
  public
    constructor Create(AOwner: TComponent); override;
  end;
  { OSWColor.TOSWColor (class reference slot 004E6CA4) }
  TC004E6CA4 = class(TPersistent)
  public
    constructor dep_004E99CC(AOwner: TPersistent; const Color: TVector; changeEvent: TNotifyEvent = nil);  { CreateInitialized }
  end;
  TOSWColor = TC004E6CA4;
  { OSWParticleFX.TPFXLifeColor / TPFXLifeColors (class reference slot 008883DC) }
  TPFXLifeColor = class(TCollectionItem)
  private
    FColorInner: TOSWColor;
    FColorOuter: TOSWColor;
    FLifeTime: Single;
    procedure dep_0088C134(const val: Single);  { SetLifeTime }
  public
    property LifeTime: Single read FLifeTime write dep_0088C134;
  end;
  TC008883DC = class(TOwnedCollection)
  public
    constructor dep_0088C1D8(AOwner: TPersistent);  { Create }
    function dep_0088C228: TPFXLifeColor;  { Add }
  end;
  TPFXLifeColors = TC008883DC;
  { OSWParticleFX.TOSWLifeColoredPFXManager (instance size $B4; published LifeColors +88, ColorInner +94,
    ColorOuter +98, ParticleSize +9C) }
  TOSWLifeColoredPFXManager = class(TOSWDynamicPFXManager)
  private
    FLifeColors: TPFXLifeColors;
    FLifeColorsLookup: TList;
    FLifeRotations: Boolean;
    FLifeScaling: Boolean;
    FColorInner: TOSWColor;
    FColorOuter: TOSWColor;
    FParticleSize: Single;
    FA0: Boolean;
    FA4: Single;
    FA8: TAffineVector;
  public
    constructor Create(AOwner: TComponent); override;
  end;
implementation
procedure TOSWCadenceAbleComponent.DoProgress(const progressTime: TProgressTimes); begin end;
procedure TOSWUpdateAbleComponent.NotifyChange(Sender: TObject); begin end;
constructor TOSWParticleFXManager.Create(AOwner: TComponent); begin inherited; end;
constructor TOSWDynamicPFXManager.Create(AOwner: TComponent); begin inherited; end;
constructor TC004E6CA4.dep_004E99CC(AOwner: TPersistent; const Color: TVector; changeEvent: TNotifyEvent); begin end;
procedure TPFXLifeColor.dep_0088C134(const val: Single); begin end;
constructor TC008883DC.dep_0088C1D8(AOwner: TPersistent); begin end;
function TC008883DC.dep_0088C228: TPFXLifeColor; begin Result := nil; end;

constructor TOSWLifeColoredPFXManager.Create(AOwner: TComponent);
begin
  inherited;
  FLifeColors := TPFXLifeColors.dep_0088C1D8(Self);
  FColorInner := TOSWColor.dep_004E99CC(Self, dep_008F597C);
  FColorOuter := TOSWColor.dep_004E99CC(Self, dep_008F4B04);
  with FLifeColors.dep_0088C228 do
    LifeTime := 3;
  FParticleSize := 1;
  FA0 := False;
  FA4 := 0.25;
end;
end.
