unit GB0075FBA0_P10;
{ SYM TC0075E9E4.Assign }
{ KEEPCLASS TC0075E9E4 }
interface
uses Classes;
type
  TXPFXType = (pfxNone, pfxPerlin, pfxFire, pfxTracer, pfxThor, pfxFountain, pfxTrail,
    pfxAtmosphere, pfxSprite, pfxAnimatedSprite);

  TOSWCadencer = class(TComponent) end;
  TOSWMaterialLibrary = class(TComponent) end;
  TOSWFXRenderer = class(TComponent) end;
  TXParticleEvent = procedure(Sender: TObject) of object;
  TXRayCastFunction = function(Sender: TObject): Boolean of object;
  TAffineVector = array[0..2] of Single;
  TColorVector = array[0..3] of Single;
  TProgressTimes = record
    deltaTime, newTime: Double;
  end;

  { OSWMisc / OSWCadencer component bases }
  TOSWCadenceAbleComponent = class(TComponent)
  public
    procedure DoProgress(const progressTime: TProgressTimes); virtual;
  end;
  TOSWCadencedComponent = class(TOSWCadenceAbleComponent)
  private
    procedure dep_0050B7A4(const Val: TOSWCadencer);
  public
    property Cadencer: TOSWCadencer write dep_0050B7A4;
  end;

  { OSWParticleFX managers }
  TOSWParticleFXManager = class(TOSWCadencedComponent)
  private
    procedure dep_008890AC(const Val: TOSWFXRenderer);
  public
    property Renderer: TOSWFXRenderer write dep_008890AC;
  end;
  TOSWBaseSpritePFXManager = class(TOSWParticleFXManager)
  private
    procedure dep_0088CFA4(const Val: TOSWMaterialLibrary);
  public
    property ShareMaterialLibrary: TOSWMaterialLibrary write dep_0088CFA4;
  end;

  TOSWFireFXManager = class(TOSWCadenceAbleComponent)
  private
    procedure dep_0088550C(const Val: TOSWFXRenderer);
    procedure dep_00885844(const Val: TOSWCadencer);
  public
    property Renderer: TOSWFXRenderer write dep_0088550C;
    property Cadencer: TOSWCadencer write dep_00885844;
  end;

  { OSWPersistentClasses.TPersistentObjectList (VMT 0x89D228) }
  TPersistentObjectList = class(TPersistent) end;
  { OSWTexture.TOSWMaterial (VMT 0x4E8AC4): the manager's tracer material }
  TOSWMaterial = class(TPersistent) end;
  TXTracerFXRenderer = TOSWFXRenderer;
  TXTracerFXPoint = class(TObject) end;
  TXTracerParticle = class(TObject) end;
  TXTracerFXLifePreset = class(TObject) end;

  { XTracerFX.TXTracerFXManager (VMT 0x8816FC, size 0xF4): fields at the offsets its Create 0x882C50, Assign 0x882E1C
    and methods use; the methods it implements after Create/Destroy/Assign, in MAP order 0x883060..0x883ED4 }
  TXTracerFXManager = class(TOSWCadenceAbleComponent)
  private
    FCurrentTime: TProgressTimes;                    // 30 (DoProgress)
    FCadencer: TOSWCadencer;                         // 40
    FPointPool: TPersistentObjectList;               // 44
    FTracers: TPersistentObjectList;                 // 48
    FLifePresets: TPersistentObjectList;             // 4C
    FPoints: TPersistentObjectList;                  // 50
    FRenderer: TXTracerFXRenderer;                   // 54
    F58: Boolean;                                    // 58
    FRayCastFunction: TXRayCastFunction;             // 60
    FMaterial: TOSWMaterial;                         // 68
    F6C: Single;                                     // 6C
    F70: Single;                                     // 70
    F74: Single;                                     // 74
    F78: Integer;                                    // 78
    F7C: Single;                                     // 7C
    F80: TAffineVector;                              // 80
    FDirection: TAffineVector;                       // 8C
    F98: Single;                                     // 98
    F9C: Boolean;                                    // 9C
    F9D: Boolean;                                    // 9D
    F9E: Boolean;                                    // 9E
    F9F: Boolean;                                    // 9F
    FA0: Boolean;                                    // A0
    FA1: Boolean;                                    // A1
    FA4: Single;                                     // A4
    FA8: Single;                                     // A8
    FAC: TColorVector;                               // AC
    FBC: TColorVector;                               // BC
    FCC: Single;                                     // CC
    FD0: Single;                                     // D0
    FD4: Single;                                     // D4
    FD8: TAffineVector;                              // D8
    FLifePreset: TXTracerFXLifePreset;               // E4
    FE8: Single;                                     // E8
    FEC: Single;                                     // EC
    FF0: string;                                     // F0
    procedure dep_00883060(const Value: TAffineVector);
    procedure dep_008830C8(Value: Single);
  protected
    procedure DoProgress(const progressTime: TProgressTimes); override;
  private
    procedure dep_00883128(const Value: TOSWCadencer);
    procedure dep_00883154(const Value: TXTracerFXRenderer);
    function dep_00883180(Index: Integer): TXTracerFXLifePreset;
    function dep_00883194: Integer;
    function dep_0088319C: string;
    procedure dep_008831B4(const Value: string);
    function dep_008831C0: TOSWMaterialLibrary;
    procedure dep_008831C8(const Value: TOSWMaterialLibrary);
    procedure dep_008831D4(Point: TXTracerFXPoint);
    procedure dep_008831E0(Point: TXTracerFXPoint);
    function dep_008831F8: TXTracerFXPoint;
    function dep_00883220(AObject: TObject): TXTracerParticle;
    procedure dep_0088325C(Tracer: TXTracerParticle);
    procedure dep_00883280(Tracer: TXTracerParticle);
    procedure dep_0088388C(Tracer: TXTracerParticle);
    procedure dep_00883DC8(Tracer: TXTracerParticle);
    procedure dep_00883DE4(Point: TXTracerFXPoint);
    procedure dep_00883EA0;
    procedure dep_00883EBC;
    function dep_00883ED4(Index: Integer): TXTracerFXLifePreset;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
    property Cadencer: TOSWCadencer read FCadencer write dep_00883128;
    property Renderer: TXTracerFXRenderer read FRenderer write dep_00883154;
    property MaterialLibrary: TOSWMaterialLibrary read dep_008831C0 write dep_008831C8;
    property RayCastFunction: TXRayCastFunction read FRayCastFunction write FRayCastFunction;
  end;

  TOSWThorFXManager = class(TOSWCadenceAbleComponent)
  private
    procedure dep_0087E460(const Val: TOSWFXRenderer);
    procedure dep_0087E678(const Val: TOSWCadencer);
  public
    property Renderer: TOSWFXRenderer write dep_0087E460;
    property Cadencer: TOSWCadencer write dep_0087E678;
  end;

  TOSWFountainFXManager = class(TOSWCadenceAbleComponent)
  private
    procedure dep_00879C28(const Val: TOSWFXRenderer);
    procedure dep_00879CC4(const Val: TOSWCadencer);
    procedure dep_00879CF0(const Val: TOSWMaterialLibrary);
  public
    property Renderer: TOSWFXRenderer write dep_00879C28;
    property Cadencer: TOSWCadencer write dep_00879CC4;
    property MaterialLibrary: TOSWMaterialLibrary write dep_00879CF0;
  end;

  TOSWTrailFXManager = class(TOSWCadenceAbleComponent)
  private
    procedure dep_00803150(const Val: TOSWFXRenderer);
    procedure dep_00803210(const Val: TOSWCadencer);
    procedure dep_0080323C(const Val: TOSWMaterialLibrary);
  public
    property Renderer: TOSWFXRenderer write dep_00803150;
    property Cadencer: TOSWCadencer write dep_00803210;
    property MaterialLibrary: TOSWMaterialLibrary write dep_0080323C;
  end;

  TOSWAtmosphereFXManager = class(TOSWCadenceAbleComponent)
  private
    procedure dep_007FFCC4(const Val: TOSWFXRenderer);
    procedure dep_007FFD60(const Val: TOSWCadencer);
  public
    property Renderer: TOSWFXRenderer write dep_007FFCC4;
    property Cadencer: TOSWCadencer write dep_007FFD60;
  end;

  TOSWSpriteFXManager = class(TOSWCadenceAbleComponent)
  private
    Pad30: array[$30..$47] of Byte;
    FOnSpriteProgress: TXParticleEvent;       // 48
    procedure dep_007F8D7C(const Val: TOSWFXRenderer);
    procedure dep_007F8E50(const Val: TOSWCadencer);
    procedure dep_007F8E7C(const Val: TOSWMaterialLibrary);
  public
    property Renderer: TOSWFXRenderer write dep_007F8D7C;
    property Cadencer: TOSWCadencer write dep_007F8E50;
    property MaterialLibrary: TOSWMaterialLibrary write dep_007F8E7C;
    property OnSpriteProgress: TXParticleEvent write FOnSpriteProgress;
  end;

  TOSWAnimatedSpriteFXManager = class(TOSWCadenceAbleComponent)
  private
    Pad30: array[$30..$47] of Byte;
    FOnSpriteProgress: TXParticleEvent;       // 48
    FOnSpriteCreate: TXParticleEvent;         // 50
    FOnSpriteDestroy: TXParticleEvent;        // 58
    FOnSpriteFrame: TXParticleEvent;          // 60
    procedure dep_007EFCC0(const Val: TOSWFXRenderer);
    procedure dep_007EFE0C(const Val: TOSWCadencer);
    procedure dep_007EFE38(const Val: TOSWMaterialLibrary);
  public
    property Renderer: TOSWFXRenderer write dep_007EFCC0;
    property Cadencer: TOSWCadencer write dep_007EFE0C;
    property MaterialLibrary: TOSWMaterialLibrary write dep_007EFE38;
    property OnSpriteProgress: TXParticleEvent write FOnSpriteProgress;
    property OnSpriteCreate: TXParticleEvent write FOnSpriteCreate;
    property OnSpriteDestroy: TXParticleEvent write FOnSpriteDestroy;
    property OnSpriteFrame: TXParticleEvent write FOnSpriteFrame;
  end;

  { XParticleFX.TXPFXCollection (VMT 0x75ED48): owner of the items, handles the sprite events }
  TXPFXCollection = class(TCollection)
  public
    procedure dep_00760F94(Sender: TObject);
    procedure dep_00760FDC(Sender: TObject);
    procedure dep_00761024(Sender: TObject);
    procedure dep_0076106C(Sender: TObject);
    procedure dep_007610B4(Sender: TObject);
  end;

  { XParticleFX.TXPFXItem (VMT 0x75EA30, size 0x14; the TC<VMT-76 slot> name binds its VMT for `is`):
    fields from Create 0x75FAA0, methods in MAP order 0x75F3C0..0x76046C, properties from RTTI }
  TC0075E9E4 = class(TCollectionItem)
  private
    FName: string;                            // 0C
    FManager: TOSWCadenceAbleComponent;       // 10
    function dep_0075F3C0: TXPFXType;
    procedure dep_0075F490(const Val: TXPFXType);
    function dep_0075F84C: TOSWCadencer;
    procedure dep_0075F858(const Val: TOSWCadencer);
    function dep_0075F938: TOSWFXRenderer;
    procedure dep_0075F940(const Val: TOSWFXRenderer);
    function dep_0075F960: TOSWFXRenderer;
    procedure dep_0075F968(const Val: TOSWFXRenderer);
    function dep_0075F988: TOSWFXRenderer;
    procedure dep_0075F990(const Val: TOSWFXRenderer);
    function dep_0075F9B0: TOSWFXRenderer;
    procedure dep_0075F9B8(const Val: TOSWFXRenderer);
    function dep_0075F9D8: TOSWFXRenderer;
    procedure dep_0075F9E0(const Val: TOSWFXRenderer);
    function dep_0075FA00: TOSWFXRenderer;
    procedure dep_0075FA08(const Val: TOSWFXRenderer);
    function dep_0075FA28: TOSWFXRenderer;
    procedure dep_0075FA30(const Val: TOSWFXRenderer);
    function dep_0075FA50: TOSWFXRenderer;
    procedure dep_0075FA58(const Val: TOSWFXRenderer);
    function dep_0075FA78: TOSWFXRenderer;
    procedure dep_0075FA80(const Val: TOSWFXRenderer);
  public
    procedure Assign(Source: TPersistent); override;
  private
    function dep_00760260: TOSWMaterialLibrary;
    procedure dep_0076026C(const Val: TOSWMaterialLibrary);
    function dep_00760300: TXRayCastFunction;
    procedure dep_00760310(const Val: TXRayCastFunction);
  public
    property Manager: TOSWCadenceAbleComponent read FManager;
    property PFXType: TXPFXType read dep_0075F3C0 write dep_0075F490;
    property Cadencer: TOSWCadencer read dep_0075F84C write dep_0075F858;
    property PerlinFXRenderer: TOSWFXRenderer read dep_0075F938 write dep_0075F940;
    property FireFXRenderer: TOSWFXRenderer read dep_0075F960 write dep_0075F968;
    property TracerFXRenderer: TOSWFXRenderer read dep_0075F988 write dep_0075F990;
    property ThorFXRenderer: TOSWFXRenderer read dep_0075F9B0 write dep_0075F9B8;
    property FountainFXRenderer: TOSWFXRenderer read dep_0075F9D8 write dep_0075F9E0;
    property TrailFXRenderer: TOSWFXRenderer read dep_0075FA00 write dep_0075FA08;
    property AtmosphereFXRenderer: TOSWFXRenderer read dep_0075FA28 write dep_0075FA30;
    property SpriteFXRenderer: TOSWFXRenderer read dep_0075FA50 write dep_0075FA58;
    property AnimatedSpriteFXRenderer: TOSWFXRenderer read dep_0075FA78 write dep_0075FA80;
    property MaterialLibrary: TOSWMaterialLibrary read dep_00760260 write dep_0076026C;
    property RayCastFunction: TXRayCastFunction read dep_00760300 write dep_00760310;
  end;
  TXPFXItem = TC0075E9E4;

implementation

procedure TOSWCadenceAbleComponent.DoProgress(const progressTime: TProgressTimes); begin end;
procedure TOSWCadencedComponent.dep_0050B7A4(const Val: TOSWCadencer); begin end;
procedure TOSWParticleFXManager.dep_008890AC(const Val: TOSWFXRenderer); begin end;
procedure TOSWBaseSpritePFXManager.dep_0088CFA4(const Val: TOSWMaterialLibrary); begin end;
procedure TOSWFireFXManager.dep_0088550C(const Val: TOSWFXRenderer); begin end;
procedure TOSWFireFXManager.dep_00885844(const Val: TOSWCadencer); begin end;
procedure TXTracerFXManager.dep_00883060(const Value: TAffineVector); begin end;
procedure TXTracerFXManager.dep_008830C8(Value: Single); begin end;
procedure TXTracerFXManager.DoProgress(const progressTime: TProgressTimes); begin end;
procedure TXTracerFXManager.dep_00883128(const Value: TOSWCadencer); begin end;
procedure TXTracerFXManager.dep_00883154(const Value: TXTracerFXRenderer); begin end;
function TXTracerFXManager.dep_00883180(Index: Integer): TXTracerFXLifePreset; begin Result := nil; end;
function TXTracerFXManager.dep_00883194: Integer; begin Result := 0; end;
function TXTracerFXManager.dep_0088319C: string; begin Result := ''; end;
procedure TXTracerFXManager.dep_008831B4(const Value: string); begin end;
function TXTracerFXManager.dep_008831C0: TOSWMaterialLibrary; begin Result := nil; end;
procedure TXTracerFXManager.dep_008831C8(const Value: TOSWMaterialLibrary); begin end;
procedure TXTracerFXManager.dep_008831D4(Point: TXTracerFXPoint); begin end;
procedure TXTracerFXManager.dep_008831E0(Point: TXTracerFXPoint); begin end;
function TXTracerFXManager.dep_008831F8: TXTracerFXPoint; begin Result := nil; end;
function TXTracerFXManager.dep_00883220(AObject: TObject): TXTracerParticle; begin Result := nil; end;
procedure TXTracerFXManager.dep_0088325C(Tracer: TXTracerParticle); begin end;
procedure TXTracerFXManager.dep_00883280(Tracer: TXTracerParticle); begin end;
procedure TXTracerFXManager.dep_0088388C(Tracer: TXTracerParticle); begin end;
procedure TXTracerFXManager.dep_00883DC8(Tracer: TXTracerParticle); begin end;
procedure TXTracerFXManager.dep_00883DE4(Point: TXTracerFXPoint); begin end;
procedure TXTracerFXManager.dep_00883EA0; begin end;
procedure TXTracerFXManager.dep_00883EBC; begin end;
function TXTracerFXManager.dep_00883ED4(Index: Integer): TXTracerFXLifePreset; begin Result := nil; end;
constructor TXTracerFXManager.Create(AOwner: TComponent); begin end;
destructor TXTracerFXManager.Destroy; begin end;
procedure TXTracerFXManager.Assign(Source: TPersistent); begin end;
procedure TOSWThorFXManager.dep_0087E460(const Val: TOSWFXRenderer); begin end;
procedure TOSWThorFXManager.dep_0087E678(const Val: TOSWCadencer); begin end;
procedure TOSWFountainFXManager.dep_00879C28(const Val: TOSWFXRenderer); begin end;
procedure TOSWFountainFXManager.dep_00879CC4(const Val: TOSWCadencer); begin end;
procedure TOSWFountainFXManager.dep_00879CF0(const Val: TOSWMaterialLibrary); begin end;
procedure TOSWTrailFXManager.dep_00803150(const Val: TOSWFXRenderer); begin end;
procedure TOSWTrailFXManager.dep_00803210(const Val: TOSWCadencer); begin end;
procedure TOSWTrailFXManager.dep_0080323C(const Val: TOSWMaterialLibrary); begin end;
procedure TOSWAtmosphereFXManager.dep_007FFCC4(const Val: TOSWFXRenderer); begin end;
procedure TOSWAtmosphereFXManager.dep_007FFD60(const Val: TOSWCadencer); begin end;
procedure TOSWSpriteFXManager.dep_007F8D7C(const Val: TOSWFXRenderer); begin end;
procedure TOSWSpriteFXManager.dep_007F8E50(const Val: TOSWCadencer); begin end;
procedure TOSWSpriteFXManager.dep_007F8E7C(const Val: TOSWMaterialLibrary); begin end;
procedure TOSWAnimatedSpriteFXManager.dep_007EFCC0(const Val: TOSWFXRenderer); begin end;
procedure TOSWAnimatedSpriteFXManager.dep_007EFE0C(const Val: TOSWCadencer); begin end;
procedure TOSWAnimatedSpriteFXManager.dep_007EFE38(const Val: TOSWMaterialLibrary); begin end;
procedure TXPFXCollection.dep_00760F94(Sender: TObject); begin end;
procedure TXPFXCollection.dep_00760FDC(Sender: TObject); begin end;
procedure TXPFXCollection.dep_00761024(Sender: TObject); begin end;
procedure TXPFXCollection.dep_0076106C(Sender: TObject); begin end;
procedure TXPFXCollection.dep_007610B4(Sender: TObject); begin end;
function TXPFXItem.dep_0075F3C0: TXPFXType; begin Result := pfxNone; end;
procedure TXPFXItem.dep_0075F490(const Val: TXPFXType); begin end;
function TXPFXItem.dep_0075F84C: TOSWCadencer; begin Result := nil; end;
procedure TXPFXItem.dep_0075F858(const Val: TOSWCadencer); begin end;
function TXPFXItem.dep_0075F938: TOSWFXRenderer; begin Result := nil; end;
procedure TXPFXItem.dep_0075F940(const Val: TOSWFXRenderer); begin end;
function TXPFXItem.dep_0075F960: TOSWFXRenderer; begin Result := nil; end;
procedure TXPFXItem.dep_0075F968(const Val: TOSWFXRenderer); begin end;
function TXPFXItem.dep_0075F988: TOSWFXRenderer; begin Result := nil; end;
procedure TXPFXItem.dep_0075F990(const Val: TOSWFXRenderer); begin end;
function TXPFXItem.dep_0075F9B0: TOSWFXRenderer; begin Result := nil; end;
procedure TXPFXItem.dep_0075F9B8(const Val: TOSWFXRenderer); begin end;
function TXPFXItem.dep_0075F9D8: TOSWFXRenderer; begin Result := nil; end;
procedure TXPFXItem.dep_0075F9E0(const Val: TOSWFXRenderer); begin end;
function TXPFXItem.dep_0075FA00: TOSWFXRenderer; begin Result := nil; end;
procedure TXPFXItem.dep_0075FA08(const Val: TOSWFXRenderer); begin end;
function TXPFXItem.dep_0075FA28: TOSWFXRenderer; begin Result := nil; end;
procedure TXPFXItem.dep_0075FA30(const Val: TOSWFXRenderer); begin end;
function TXPFXItem.dep_0075FA50: TOSWFXRenderer; begin Result := nil; end;
procedure TXPFXItem.dep_0075FA58(const Val: TOSWFXRenderer); begin end;
function TXPFXItem.dep_0075FA78: TOSWFXRenderer; begin Result := nil; end;
procedure TXPFXItem.dep_0075FA80(const Val: TOSWFXRenderer); begin end;
function TXPFXItem.dep_00760260: TOSWMaterialLibrary; begin Result := nil; end;
procedure TXPFXItem.dep_0076026C(const Val: TOSWMaterialLibrary); begin end;
function TXPFXItem.dep_00760300: TXRayCastFunction; begin Result := nil; end;
procedure TXPFXItem.dep_00760310(const Val: TXRayCastFunction); begin end;

procedure TXPFXItem.Assign(Source: TPersistent);
begin
  if Source is TXPFXItem then
    with TXPFXItem(Source) do
    begin
      Self.FName := FName;
      Self.PFXType := PFXType;
      if Self.PFXType = pfxPerlin then
      begin
        Self.FManager.Assign(FManager);
        TOSWBaseSpritePFXManager(Self.FManager).Cadencer := Self.Cadencer;
        TOSWBaseSpritePFXManager(Self.FManager).Renderer := Self.PerlinFXRenderer;
        TOSWBaseSpritePFXManager(Self.FManager).ShareMaterialLibrary := Self.MaterialLibrary;
      end
      else if Self.PFXType = pfxFire then
      begin
        Self.FManager.Assign(FManager);
        TOSWFireFXManager(Self.FManager).Cadencer := Self.Cadencer;
        TOSWFireFXManager(Self.FManager).Renderer := Self.FireFXRenderer;
      end
      else if Self.PFXType = pfxTracer then
      begin
        TXTracerFXManager(Self.FManager).Assign(FManager);
        TXTracerFXManager(Self.FManager).Cadencer := Self.Cadencer;
        TXTracerFXManager(Self.FManager).Renderer := Self.TracerFXRenderer;
        TXTracerFXManager(Self.FManager).MaterialLibrary := Self.MaterialLibrary;
        TXTracerFXManager(Self.FManager).RayCastFunction := Self.RayCastFunction;
      end
      else if Self.PFXType = pfxThor then
      begin
        Self.FManager.Assign(FManager);
        TOSWThorFXManager(Self.FManager).Cadencer := Self.Cadencer;
        TOSWThorFXManager(Self.FManager).Renderer := Self.ThorFXRenderer;
      end
      else if Self.PFXType = pfxFountain then
      begin
        Self.FManager.Assign(FManager);
        TOSWFountainFXManager(Self.FManager).Cadencer := Self.Cadencer;
        TOSWFountainFXManager(Self.FManager).Renderer := Self.FountainFXRenderer;
        TOSWFountainFXManager(Self.FManager).MaterialLibrary := Self.MaterialLibrary;
      end
      else if Self.PFXType = pfxTrail then
      begin
        Self.FManager.Assign(FManager);
        TOSWTrailFXManager(Self.FManager).Cadencer := Self.Cadencer;
        TOSWTrailFXManager(Self.FManager).Renderer := Self.TrailFXRenderer;
        TOSWTrailFXManager(Self.FManager).MaterialLibrary := Self.MaterialLibrary;
      end
      else if Self.PFXType = pfxAtmosphere then
      begin
        Self.FManager.Assign(FManager);
        TOSWAtmosphereFXManager(Self.FManager).Cadencer := Self.Cadencer;
        TOSWAtmosphereFXManager(Self.FManager).Renderer := Self.AtmosphereFXRenderer;
      end
      else if Self.PFXType = pfxSprite then
      begin
        Self.FManager.Assign(FManager);
        TOSWSpriteFXManager(Self.FManager).Cadencer := Self.Cadencer;
        TOSWSpriteFXManager(Self.FManager).Renderer := Self.SpriteFXRenderer;
        TOSWSpriteFXManager(Self.FManager).MaterialLibrary := Self.MaterialLibrary;
        TOSWSpriteFXManager(Self.FManager).OnSpriteProgress := TXPFXCollection(Self.Collection).dep_00760F94;
      end
      else if Self.PFXType = pfxAnimatedSprite then
      begin
        Self.FManager.Assign(FManager);
        TOSWAnimatedSpriteFXManager(Self.FManager).Cadencer := Self.Cadencer;
        TOSWAnimatedSpriteFXManager(Self.FManager).Renderer := Self.AnimatedSpriteFXRenderer;
        TOSWAnimatedSpriteFXManager(Self.FManager).MaterialLibrary := Self.MaterialLibrary;
        with TOSWAnimatedSpriteFXManager(Self.FManager) do
        begin
          OnSpriteProgress := TXPFXCollection(Self.Collection).dep_00760FDC;
          OnSpriteCreate := TXPFXCollection(Self.Collection).dep_00761024;
          OnSpriteDestroy := TXPFXCollection(Self.Collection).dep_0076106C;
          OnSpriteFrame := TXPFXCollection(Self.Collection).dep_007610B4;
        end;
      end;
    end;
end;

end.
