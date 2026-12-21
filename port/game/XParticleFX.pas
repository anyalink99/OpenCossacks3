unit XParticleFX;
{$I oc3.inc}

{ The particle effect items, the effect collection and the effect source library of the native unit XParticleFX
  (RTTI unit name, 0x75F3C0..0x761D44): an item owns one manager of its TXPFXType and passes the collection's
  cadencer, renderers, material library and ray cast function to it; the collection creates and deletes the
  effects of a scene object; a library source keeps one template effect of every type and creates a copy bound to
  the manager it names. Translated from the decomp/ recovery and the game binary;
  the managers of the library are kept in the collection. }

interface

uses Classes, OSWMisc, OSWCadencer, OSWParticleFX, OSWFireFX, XTracerFX, OSWThorFX, OSWFountainFX, OSWTrail,
  OSWAtmosphere, OSWSpriteFX, OSWAnimatedSprite, OSWTexture, XMaterialLibraryInterface, OSWScene, OSWSerializer;

type
  { the particle effect type (native TypeInfo 0x75E848, EnumUnitName XParticleFX) }
  TXPFXType = (pfxNone, pfxPerlin, pfxFire, pfxTracer, pfxThor, pfxFountain, pfxTrail, pfxAtmosphere, pfxSprite, pfxAnimatedSprite);

  { The ray cast function of the collection (native method TypeInfo 0x75E9A4). }
  TXRayCastFunction = procedure(const x, z: Single; var y: Single) of object;

  { a particle effect manager of the collection (VMT 0x75E9E4) }
  TXPFXItem = class(TCollectionItem)
  private
    FName: String;                               { 0C }
    FManager: TOSWCadenceAbleComponent;          { 10 }
    procedure dep_00760338(Value: String);
    function dep_0075F3C0: TXPFXType;
    procedure dep_0075F490(Value: TXPFXType);
    function dep_0075F84C: TOSWCadencer;
    procedure dep_0075F858(Value: TOSWCadencer);
    function dep_0075F938: TOSWParticleFXRenderer;
    procedure dep_0075F940(Value: TOSWParticleFXRenderer);
    function dep_0075F960: TOSWFireFXRenderer;
    procedure dep_0075F968(Value: TOSWFireFXRenderer);
    function dep_0075F988: TXTracerFXRenderer;
    procedure dep_0075F990(Value: TXTracerFXRenderer);
    function dep_0075F9B0: TOSWThorFXRenderer;
    procedure dep_0075F9B8(Value: TOSWThorFXRenderer);
    function dep_0075F9D8: TOSWFountainFXRenderer;
    procedure dep_0075F9E0(Value: TOSWFountainFXRenderer);
    function dep_0075FA00: TOSWTrailFXRenderer;
    procedure dep_0075FA08(Value: TOSWTrailFXRenderer);
    function dep_0075FA28: TOSWAtmosphereFXRenderer;
    procedure dep_0075FA30(Value: TOSWAtmosphereFXRenderer);
    function dep_0075FA50: TOSWSpriteFXRenderer;
    procedure dep_0075FA58(Value: TOSWSpriteFXRenderer);
    function dep_0075FA78: TOSWAnimatedSpriteFXRenderer;
    procedure dep_0075FA80(Value: TOSWAnimatedSpriteFXRenderer);
    function dep_00760260: TOSWMaterialLibrary;
    procedure dep_0076026C(Value: TOSWMaterialLibrary);
    function dep_00760300: TXRayCastFunction;
    procedure dep_00760310(Value: TXRayCastFunction);
  public
    constructor Create(ACollection: TCollection); override;          { 0x75FAA0 }
    destructor Destroy; override;                                     { 0x75FB60 }
    procedure Assign(Source: TPersistent); override;                  { 0x75FBA0 }
    function GetPFXType: TXPFXType;                                   { 0x75F3C0 }
    procedure Sub_0075FEC8;                                           { tracer: Sub_00883EA0 of the manager }
    function Sub_0075FEE0(Node: TOSWParserStruct): Boolean;           { load from a struct }
    function Sub_00760124(Node: TOSWParserStruct): Boolean;           { save to a struct (always False) }
  published
    property Name: String read FName write dep_00760338;
    property Manager: TOSWCadenceAbleComponent read FManager;
    property PFXType: TXPFXType read dep_0075F3C0 write dep_0075F490;
    property Cadencer: TOSWCadencer read dep_0075F84C write dep_0075F858;
    property PerlinFXRenderer: TOSWParticleFXRenderer read dep_0075F938 write dep_0075F940;
    property FireFXRenderer: TOSWFireFXRenderer read dep_0075F960 write dep_0075F968;
    property TracerFXRenderer: TXTracerFXRenderer read dep_0075F988 write dep_0075F990;
    property ThorFXRenderer: TOSWThorFXRenderer read dep_0075F9B0 write dep_0075F9B8;
    property FountainFXRenderer: TOSWFountainFXRenderer read dep_0075F9D8 write dep_0075F9E0;
    property TrailFXRenderer: TOSWTrailFXRenderer read dep_0075FA00 write dep_0075FA08;
    property AtmosphereFXRenderer: TOSWAtmosphereFXRenderer read dep_0075FA28 write dep_0075FA30;
    property SpriteFXRenderer: TOSWSpriteFXRenderer read dep_0075FA50 write dep_0075FA58;
    property AnimatedSpriteFXRenderer: TOSWAnimatedSpriteFXRenderer read dep_0075FA78 write dep_0075FA80;
    property MaterialLibrary: TOSWMaterialLibrary read dep_00760260 write dep_0076026C;
    property RayCastFunction: TXRayCastFunction read dep_00760300 write dep_00760310;
  end;

  { the particle effect collection (VMT 0x75EBC8) }
  TXPFXCollection = class(TCollection)
  private
    FEnabled: Boolean;                           { 18 }
    FCadencer: TOSWCadencer;                     { 1C }
    FPerlinFXRenderer: TOSWParticleFXRenderer;   { 20 }
    FFireFXRenderer: TOSWFireFXRenderer;         { 24 }
    FTracerFXRenderer: TXTracerFXRenderer;       { 28 }
    FThorFXRenderer: TOSWThorFXRenderer;         { 2C }
    FFountainFXRenderer: TOSWFountainFXRenderer; { 30 }
    FTrailFXRenderer: TOSWTrailFXRenderer;       { 34 }
    FAtmosphereFXRenderer: TOSWAtmosphereFXRenderer; { 38 }
    FSpriteFXRenderer: TOSWSpriteFXRenderer;     { 3C }
    FAnimatedSpriteFXRenderer: TOSWAnimatedSpriteFXRenderer; { 40 }
    FMaterialInterface: TXMaterialLibraryInterface; { 44 }
    FRayCastFunction: TXRayCastFunction;         { 48 }
    function dep_007604F8: TOSWCadencer;
    procedure dep_007604FC(Value: TOSWCadencer);
    procedure dep_00760534(Value: TOSWParticleFXRenderer);
    procedure dep_0076056C(Value: TOSWFireFXRenderer);
    procedure dep_007605A4(Value: TXTracerFXRenderer);
    procedure dep_007605DC(Value: TOSWThorFXRenderer);
    procedure dep_00760614(Value: TOSWFountainFXRenderer);
    procedure dep_0076064C(Value: TOSWTrailFXRenderer);
    procedure dep_00760684(Value: TOSWAtmosphereFXRenderer);
    procedure dep_007606BC(Value: TOSWSpriteFXRenderer);
    procedure dep_007606F4(Value: TOSWAnimatedSpriteFXRenderer);
    procedure dep_00760DA4(Value: TXMaterialLibraryInterface);
    function dep_00760DE4: TOSWMaterialLibrary;
    procedure dep_00760DF4(Value: TXRayCastFunction);
  public
    constructor Create;                                               { 0x76072C }
    destructor Destroy; override;                                     { 0x7607B4 }
    procedure Assign(Source: TPersistent); override;                  { 0x7607DC }
    function Sub_0076088C: TXPFXItem;                                 { add }
    function Sub_007608A4(const AName: AnsiString): Boolean;          { the named manager is a fire manager }
    function Sub_007608C4(const AName: AnsiString): Boolean;          { tracer }
    function Sub_007608E4(const AName: AnsiString): Boolean;          { thor }
    function Sub_00760904(const AName: AnsiString): Boolean;          { fountain }
    function Sub_00760924(const AName: AnsiString): Boolean;          { trail }
    function Sub_00760944(const AName: AnsiString): Boolean;          { atmosphere }
    function Sub_00760964(const AName: AnsiString): Boolean;          { sprite }
    function Sub_00760984(const AName: AnsiString): Boolean;          { animated sprite }
    procedure Sub_00760CE4(const FileName: AnsiString);              { load a file }
    procedure Sub_00760D44(Stream: TStream);                          { load a stream }
    function Sub_00760444(Index: Integer): TXPFXItem;                 { item by index }
    function Sub_0076046C(const AName: AnsiString): TXPFXItem;        { item by name (SameText) }
    function Sub_007609A4(Obj: TOSWBaseSceneObject; const ManagerName, Key: AnsiString): TObject; { get or create }
    procedure Sub_00760B5C(Obj: TOSWBaseSceneObject; const ManagerName, Key: AnsiString);         { delete }
    procedure Sub_00760CB8;                                           { Sub_0075FEC8 of every item }
    procedure Sub_00760E40(Sender: TObject; PointNo: Integer; var X, Y, Z: Single);  { thor OnCalcPoint }
    procedure Sub_00760F50(Sender: TObject; Particle: PFountainParticle; var Height: Single); { fountain OnCalcFloor }
    procedure Sub_00760F94(Sender: TObject);                          { sprite end time -> owner state }
    procedure Sub_00760FDC(Sender: TObject);                          { animated sprite end time }
    procedure Sub_00761024(Sender: TObject);                          { animated sprite frame changed }
    procedure Sub_0076106C(Sender: TObject);                          { animated sprite end frame }
    procedure Sub_007610B4(Sender: TObject);                          { animated sprite start frame }
  published
    property Cadencer: TOSWCadencer read dep_007604F8 write dep_007604FC;
    property PerlinFXRenderer: TOSWParticleFXRenderer read FPerlinFXRenderer write dep_00760534;
    property FireFXRenderer: TOSWFireFXRenderer read FFireFXRenderer write dep_0076056C;
    property TracerFXRenderer: TXTracerFXRenderer read FTracerFXRenderer write dep_007605A4;
    property ThorFXRenderer: TOSWThorFXRenderer read FThorFXRenderer write dep_007605DC;
    property FountainFXRenderer: TOSWFountainFXRenderer read FFountainFXRenderer write dep_00760614;
    property TrailFXRenderer: TOSWTrailFXRenderer read FTrailFXRenderer write dep_0076064C;
    property AtmosphereFXRenderer: TOSWAtmosphereFXRenderer read FAtmosphereFXRenderer write dep_00760684;
    property SpriteFXRenderer: TOSWSpriteFXRenderer read FSpriteFXRenderer write dep_007606BC;
    property AnimatedSpriteFXRenderer: TOSWAnimatedSpriteFXRenderer read FAnimatedSpriteFXRenderer write dep_007606F4;
    property Enabled: Boolean read FEnabled write FEnabled;
    property MaterialInterface: TXMaterialLibraryInterface read FMaterialInterface write dep_00760DA4;
    property MaterialLibrary: TOSWMaterialLibrary read dep_00760DE4;
    property RayCastFunction: TXRayCastFunction read FRayCastFunction write dep_00760DF4;
  end;

  { a source of the effect library (VMT 0x75F000, size 0x3C): one template effect of every type }
  TXPFXLibSource = class(TCollectionItem)
  private
    FLibSourceID: Integer;                       { 0C }
    FLibSourceName: AnsiString;                  { 10 }
    FLibManagerName: AnsiString;                 { 14 }
    FSource: TOSWSourcePFXEffect;                { 18 }
    FFire: TOSWBFireFX;                          { 1C }
    FTracer: TXTracerFX;                         { 20 }
    FThor: TOSWBThorFX;                          { 24 }
    FFountain: TOSWBFountainFX;                  { 28 }
    FTrail: TOSWBTrailFX;                        { 2C }
    FAtmosphere: TOSWBAtmosphereFX;              { 30 }
    FSprite: TOSWBSpriteFX;                      { 34 }
    FAnimatedSprite: TOSWBAnimatedSpriteFX;      { 38 }
    procedure Sub_007610FC(Value: TOSWSourcePFXEffect);
    procedure Sub_0076110C(Value: TOSWBFireFX);
    procedure Sub_00761110(Value: TXTracerFX);
    procedure Sub_00761114(Value: TOSWBThorFX);
    procedure Sub_00761124(Value: TOSWBFountainFX);
    procedure Sub_00761134(Value: TOSWBTrailFX);
    procedure Sub_00761144(Value: TOSWBAtmosphereFX);
    procedure Sub_00761154(Value: TOSWBSpriteFX);
    procedure Sub_00761164(Value: TOSWBAnimatedSpriteFX);
    function Sub_00761174: TXPFXItem;                                 { GetPFXItem }
    procedure Sub_00761184(Value: TXPFXItem);                         { SetPFXItem }
    function Sub_007611A8: Integer;                                   { GetLibManagerIndex }
    procedure Sub_007611BC(Value: Integer);                           { SetLibManagerIndex }
    procedure Sub_007611EC(const Value: AnsiString);                  { SetLibSourceName }
    procedure Sub_0076176C(Effect: TObject);                          { bind to the manager, copy the template }
  public
    constructor Create(ACollection: TCollection); override;          { 0x761270 }
    destructor Destroy; override;                                     { 0x7613FC }
    procedure Assign(Source: TPersistent); override;                  { 0x76147C }
    function Sub_00761510(Node: TOSWParserStruct): Boolean;           { load from a struct (always False) }
    function Sub_00761960(Obj: TOSWBaseSceneObject; const Key: AnsiString): TObject; { create the effect }
  published
    property LibSourceID: Integer read FLibSourceID write FLibSourceID;
    property LibSourceName: AnsiString read FLibSourceName write Sub_007611EC;
    property LibManagerName: AnsiString read FLibManagerName write FLibManagerName;
    property LibManagerIndex: Integer read Sub_007611A8 write Sub_007611BC;
  public
    property Source: TOSWSourcePFXEffect read FSource write Sub_007610FC;
    property Fire: TOSWBFireFX read FFire write Sub_0076110C;
    property Tracer: TXTracerFX read FTracer write Sub_00761110;
    property Thor: TOSWBThorFX read FThor write Sub_00761114;
    property Fountain: TOSWBFountainFX read FFountain write Sub_00761124;
    property Trail: TOSWBTrailFX read FTrail write Sub_00761134;
    property Atmosphere: TOSWBAtmosphereFX read FAtmosphere write Sub_00761144;
    property Sprite: TOSWBSpriteFX read FSprite write Sub_00761154;
    property AnimatedSprite: TOSWBAnimatedSpriteFX read FAnimatedSprite write Sub_00761164;
  published
    property PFXItem: TXPFXItem read Sub_00761174 write Sub_00761184;
  published
    property SourceData: TOSWSourcePFXEffect read FSource;
    property FireData: TOSWBFireFX read FFire;
    property TracerData: TXTracerFX read FTracer;
    property ThorData: TOSWBThorFX read FThor;
    property FountainData: TOSWBFountainFX read FFountain;
    property TrailData: TOSWBTrailFX read FTrail;
    property AtmosphereData: TOSWBAtmosphereFX read FAtmosphere;
    property SpriteData: TOSWBSpriteFX read FSprite;
    property AnimatedSpriteData: TOSWBAnimatedSpriteFX read FAnimatedSprite;
  end;

  { the effect source library (VMT 0x75F2E0) }
  TXPFXSourceLibrary = class(TCollection)
  public
    FPFXCollection: TXPFXCollection;             { 18 }
    constructor Create;                                               { 0x761B4C }
    destructor Destroy; override;                                     { 0x761B8C }
    procedure Assign(Source: TPersistent); override;                  { 0x761BB4 }
    function Sub_00761A98(Index: Integer): TXPFXLibSource;            { source by index }
    function Sub_00761AC0(const AName: AnsiString): TXPFXLibSource;   { source by LibSourceName }
    function Sub_00761BE0: TXPFXLibSource;                            { add }
    function Sub_00761BF8(Obj: TOSWBaseSceneObject; const AName, Key: AnsiString): TObject; { create by source }
    procedure Sub_00761C34(const FileName: AnsiString);              { load a file }
    procedure Sub_00761C94(Stream: TStream);                          { load a stream }
  published
    property PFXCollection: TXPFXCollection read FPFXCollection write FPFXCollection;
  end;

var
  G008F4D4C: TXPFXCollection;   { 0x8F4D4C, the global effect collection (read through the pointer 0x8FBFA0) }

function Sub_0076046C(C: TXPFXCollection; const AName: AnsiString): TXPFXItem;
function Sub_007609A4(C: TXPFXCollection; Obj: TOSWBaseSceneObject; const ManagerName, Key: AnsiString): TObject;
procedure Sub_00760B5C(C: TXPFXCollection; Obj: TOSWBaseSceneObject; const ManagerName, Key: AnsiString);
function Sub_00761BF8(L: TCollection; Obj: TOSWBaseSceneObject; const AName, Key: AnsiString): TObject;

implementation

uses SysUtils, OSWVectorTypes, OSWPerlinPFX, OSWCollection, OSWApplicationFileIO, XGameObject, XDScriptMisc;

const
  { 0x8FA52C: names of TXPFXType }
  cXPFXTypeNames: array[0..9] of AnsiString = ('pfxNone', 'pfxPerlin', 'pfxFire', 'pfxTracer', 'pfxThor',
    'pfxFountain', 'pfxTrail', 'pfxAtmosphere', 'pfxSprite', 'pfxAnimatedSprite');

{ 0x75F3C0: the effect type from the class of the manager }
function TXPFXItem.GetPFXType: TXPFXType;
begin
  if FManager is TOSWPerlinPFXManager then Result := pfxPerlin
  else if FManager is TOSWFireFXManager then Result := pfxFire
  else if FManager is TXTracerFXManager then Result := pfxTracer
  else if FManager is TOSWThorFXManager then Result := pfxThor
  else if FManager is TOSWFountainFXManager then Result := pfxFountain
  else if FManager is TOSWTrailFXManager then Result := pfxTrail
  else if FManager is TOSWAtmosphereFXManager then Result := pfxAtmosphere
  else if FManager is TOSWSpriteFXManager then Result := pfxSprite
  else if FManager is TOSWAnimatedSpriteFXManager then Result := pfxAnimatedSprite
  else Result := pfxNone;
end;

{ 0x760444 }
function TXPFXCollection.Sub_00760444(Index: Integer): TXPFXItem;
begin
  if (Index >= 0) and (Index < Count) then
    Result := TXPFXItem(GetItem(Index))
  else
    Result := nil;
end;

{ 0x76046C }
function TXPFXCollection.Sub_0076046C(const AName: AnsiString): TXPFXItem;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if SameText(Sub_00760444(I).FName, AName) then
    begin
      Result := Sub_00760444(I);
      Break;
    end;
end;

function Sub_0076046C(C: TXPFXCollection; const AName: AnsiString): TXPFXItem;
begin
  Result := C.Sub_0076046C(AName);
end;

function Sub_007609A4(C: TXPFXCollection; Obj: TOSWBaseSceneObject; const ManagerName, Key: AnsiString): TObject;
begin
  Result := C.Sub_007609A4(Obj, ManagerName, Key);
end;

procedure Sub_00760B5C(C: TXPFXCollection; Obj: TOSWBaseSceneObject; const ManagerName, Key: AnsiString);
begin
  C.Sub_00760B5C(Obj, ManagerName, Key);
end;

function Sub_00761BF8(L: TCollection; Obj: TOSWBaseSceneObject; const AName, Key: AnsiString): TObject;
begin
  Result := TXPFXSourceLibrary(L).Sub_00761BF8(Obj, AName, Key);
end;

{ the scene object that owns an effect: the owner of the effect's collection }
function XPFXEffectOwner(FX: TObject): TPersistent;
begin
  Result := TOSWCollection(TOSWCollectionItem(FX).Owner).Owner;
end;

{ TXPFXItem }

{ 0x75FAA0 }
constructor TXPFXItem.Create(ACollection: TCollection);
begin
  inherited Create(ACollection);
  FName := Format('PFXManager%d', [ACollection.Count]);
  FManager := nil;
end;

{ 0x75FB60 }
destructor TXPFXItem.Destroy;
begin
  if FManager <> nil then
  begin
    FManager.Destroy;
    FManager := nil;
  end;
  inherited Destroy;
end;

{ 0x75F490: a new manager of the type, bound to the collection's cadencer, renderer and material library }
procedure TXPFXItem.dep_0075F490(Value: TXPFXType);
var
  M: TMethod;
begin
  if GetPFXType = Value then Exit;
  if FManager <> nil then
  begin
    FManager.Destroy;
    FManager := nil;
  end;
  case Value of
    pfxPerlin:
      begin
        FManager := TOSWPerlinPFXManager.Create(nil);
        TOSWPerlinPFXManager(FManager).LifeColors.Clear;
        TOSWPerlinPFXManager(FManager).Cadencer := dep_0075F84C;
        TOSWPerlinPFXManager(FManager).Renderer := dep_0075F938;
        TOSWPerlinPFXManager(FManager).ShareMaterialLibrary := dep_00760260;
        TOSWPerlinPFXManager(FManager).ManagerName := FName;
      end;
    pfxFire:
      begin
        FManager := TOSWFireFXManager.Create(nil);
        TOSWFireFXManager(FManager).Cadencer := dep_0075F84C;
        TOSWFireFXManager(FManager).Renderer := dep_0075F960;
        TOSWFireFXManager(FManager).ManagerName := FName;
      end;
    pfxTracer:
      begin
        FManager := TXTracerFXManager.Create(nil);
        TXTracerFXManager(FManager).Sub_00883128(dep_0075F84C);
        TXTracerFXManager(FManager).Sub_00883154(dep_0075F988);
        TXTracerFXManager(FManager).Sub_008831C8(dep_00760260);
        M := TMethod(dep_00760300);
        TXTracerFXManager(FManager).OnRayCast := TXTracerRayCastFunction(M);
        TXTracerFXManager(FManager).LibManagerName := FName;
      end;
    pfxThor:
      begin
        FManager := TOSWThorFXManager.Create(nil);
        TOSWThorFXManager(FManager).Cadencer := dep_0075F84C;
        TOSWThorFXManager(FManager).Renderer := dep_0075F9B0;
        TOSWThorFXManager(FManager).ManagerName := FName;
      end;
    pfxFountain:
      begin
        FManager := TOSWFountainFXManager.Create(nil);
        TOSWFountainFXManager(FManager).Cadencer := dep_0075F84C;
        TOSWFountainFXManager(FManager).Renderer := dep_0075F9D8;
        TOSWFountainFXManager(FManager).MaterialLibrary := dep_00760260;
        TOSWFountainFXManager(FManager).ManagerName := FName;
      end;
    pfxTrail:
      begin
        FManager := TOSWTrailFXManager.Create(nil);
        TOSWTrailFXManager(FManager).Cadencer := dep_0075F84C;
        TOSWTrailFXManager(FManager).Renderer := dep_0075FA00;
        TOSWTrailFXManager(FManager).MaterialLibrary := dep_00760260;
        TOSWTrailFXManager(FManager).ManagerName := FName;
      end;
    pfxAtmosphere:
      begin
        FManager := TOSWAtmosphereFXManager.Create(nil);
        TOSWAtmosphereFXManager(FManager).Cadencer := dep_0075F84C;
        TOSWAtmosphereFXManager(FManager).Renderer := dep_0075FA28;
        TOSWAtmosphereFXManager(FManager).ManagerName := FName;
      end;
    pfxSprite:
      begin
        FManager := TOSWSpriteFXManager.Create(nil);
        TOSWSpriteFXManager(FManager).Cadencer := dep_0075F84C;
        TOSWSpriteFXManager(FManager).Renderer := dep_0075FA50;
        TOSWSpriteFXManager(FManager).MaterialLibrary := dep_00760260;
        TOSWSpriteFXManager(FManager).OnEndTimeReached := TXPFXCollection(Collection).Sub_00760F94;
        TOSWSpriteFXManager(FManager).ManagerName := FName;
      end;
    pfxAnimatedSprite:
      begin
        FManager := TOSWAnimatedSpriteFXManager.Create(nil);
        TOSWAnimatedSpriteFXManager(FManager).Cadencer := dep_0075F84C;
        TOSWAnimatedSpriteFXManager(FManager).Renderer := dep_0075FA78;
        TOSWAnimatedSpriteFXManager(FManager).MaterialLibrary := dep_00760260;
        TOSWAnimatedSpriteFXManager(FManager).OnEndTimeReached := TXPFXCollection(Collection).Sub_00760FDC;
        TOSWAnimatedSpriteFXManager(FManager).OnFrameChanged := TXPFXCollection(Collection).Sub_00761024;
        TOSWAnimatedSpriteFXManager(FManager).OnEndFrameReached := TXPFXCollection(Collection).Sub_0076106C;
        TOSWAnimatedSpriteFXManager(FManager).OnStartFrameReached := TXPFXCollection(Collection).Sub_007610B4;
        TOSWAnimatedSpriteFXManager(FManager).ManagerName := FName;
      end;
  end;
end;

function TXPFXItem.dep_0075F3C0: TXPFXType;
begin
  Result := GetPFXType;
end;

{ 0x75F84C }
function TXPFXItem.dep_0075F84C: TOSWCadencer;
begin
  Result := TXPFXCollection(Collection).FCadencer;
end;

{ 0x75F858 }
procedure TXPFXItem.dep_0075F858(Value: TOSWCadencer);
begin
  case GetPFXType of
    pfxPerlin: TOSWPerlinPFXManager(FManager).Cadencer := Value;
    pfxFire: TOSWFireFXManager(FManager).Cadencer := Value;
    pfxTracer: TXTracerFXManager(FManager).Sub_00883128(Value);
    pfxThor: TOSWThorFXManager(FManager).Cadencer := Value;
    pfxFountain: TOSWFountainFXManager(FManager).Cadencer := Value;
    pfxTrail: TOSWTrailFXManager(FManager).Cadencer := Value;
    pfxAtmosphere: TOSWAtmosphereFXManager(FManager).Cadencer := Value;
    pfxSprite: TOSWSpriteFXManager(FManager).Cadencer := Value;
    pfxAnimatedSprite: TOSWAnimatedSpriteFXManager(FManager).Cadencer := Value;
  end;
end;

{ 0x75F938..0x75FA80: the renderers live in the collection; the setters pass them to a manager of the type }
function TXPFXItem.dep_0075F938: TOSWParticleFXRenderer;
begin
  Result := TXPFXCollection(Collection).FPerlinFXRenderer;
end;

procedure TXPFXItem.dep_0075F940(Value: TOSWParticleFXRenderer);
begin
  if GetPFXType = pfxPerlin then TOSWPerlinPFXManager(FManager).Renderer := Value;
end;

function TXPFXItem.dep_0075F960: TOSWFireFXRenderer;
begin
  Result := TXPFXCollection(Collection).FFireFXRenderer;
end;

procedure TXPFXItem.dep_0075F968(Value: TOSWFireFXRenderer);
begin
  if GetPFXType = pfxFire then TOSWFireFXManager(FManager).Renderer := Value;
end;

function TXPFXItem.dep_0075F988: TXTracerFXRenderer;
begin
  Result := TXPFXCollection(Collection).FTracerFXRenderer;
end;

procedure TXPFXItem.dep_0075F990(Value: TXTracerFXRenderer);
begin
  if GetPFXType = pfxTracer then TXTracerFXManager(FManager).Sub_00883154(Value);
end;

function TXPFXItem.dep_0075F9B0: TOSWThorFXRenderer;
begin
  Result := TXPFXCollection(Collection).FThorFXRenderer;
end;

procedure TXPFXItem.dep_0075F9B8(Value: TOSWThorFXRenderer);
begin
  if GetPFXType = pfxThor then TOSWThorFXManager(FManager).Renderer := Value;
end;

function TXPFXItem.dep_0075F9D8: TOSWFountainFXRenderer;
begin
  Result := TXPFXCollection(Collection).FFountainFXRenderer;
end;

procedure TXPFXItem.dep_0075F9E0(Value: TOSWFountainFXRenderer);
begin
  if GetPFXType = pfxFountain then TOSWFountainFXManager(FManager).Renderer := Value;
end;

function TXPFXItem.dep_0075FA00: TOSWTrailFXRenderer;
begin
  Result := TXPFXCollection(Collection).FTrailFXRenderer;
end;

procedure TXPFXItem.dep_0075FA08(Value: TOSWTrailFXRenderer);
begin
  if GetPFXType = pfxTrail then TOSWTrailFXManager(FManager).Renderer := Value;
end;

function TXPFXItem.dep_0075FA28: TOSWAtmosphereFXRenderer;
begin
  Result := TXPFXCollection(Collection).FAtmosphereFXRenderer;
end;

procedure TXPFXItem.dep_0075FA30(Value: TOSWAtmosphereFXRenderer);
begin
  if GetPFXType = pfxAtmosphere then TOSWAtmosphereFXManager(FManager).Renderer := Value;
end;

function TXPFXItem.dep_0075FA50: TOSWSpriteFXRenderer;
begin
  Result := TXPFXCollection(Collection).FSpriteFXRenderer;
end;

procedure TXPFXItem.dep_0075FA58(Value: TOSWSpriteFXRenderer);
begin
  if GetPFXType = pfxSprite then TOSWSpriteFXManager(FManager).Renderer := Value;
end;

function TXPFXItem.dep_0075FA78: TOSWAnimatedSpriteFXRenderer;
begin
  Result := TXPFXCollection(Collection).FAnimatedSpriteFXRenderer;
end;

procedure TXPFXItem.dep_0075FA80(Value: TOSWAnimatedSpriteFXRenderer);
begin
  if GetPFXType = pfxAnimatedSprite then TOSWAnimatedSpriteFXManager(FManager).Renderer := Value;
end;

{ 0x75FEC8 }
procedure TXPFXItem.Sub_0075FEC8;
begin
  if GetPFXType = pfxTracer then TXTracerFXManager(FManager).Sub_00883EA0;
end;

{ 0x75FEE0: PFXType selects the manager, Name renames it, then the manager loads its own fields; the manager
  name is set again afterwards }
function TXPFXItem.Sub_0075FEE0(Node: TOSWParserStruct): Boolean;
var
  T: Integer;
begin
  Result := False;
  if Node = nil then Exit;
  T := Sub_00895358(cXPFXTypeNames, Node.Sub_00896BAC('PFXType', ''), 0);
  if T = 0 then Exit;
  dep_0075F490(TXPFXType(T));
  dep_00760338(Node.Sub_00896BAC('Name', FName));
  case GetPFXType of
    pfxPerlin:
      begin
        Result := TOSWPerlinPFXManager(FManager).Sub_0050C7BC(Node);
        TOSWPerlinPFXManager(FManager).ManagerName := FName;
      end;
    pfxFire:
      begin
        Result := TOSWFireFXManager(FManager).Sub_00886108(Node);
        TOSWFireFXManager(FManager).ManagerName := FName;
      end;
    pfxTracer:
      begin
        Result := TXTracerFXManager(FManager).Sub_00883280(Node);
        TXTracerFXManager(FManager).LibManagerName := FName;
      end;
    pfxThor:
      begin
        Result := TOSWThorFXManager(FManager).Sub_0087E598(Node);
        TOSWThorFXManager(FManager).ManagerName := FName;
      end;
    pfxFountain:
      begin
        Result := TOSWFountainFXManager(FManager).Sub_00879E6C(Node);
        TOSWFountainFXManager(FManager).ManagerName := FName;
      end;
    pfxTrail:
      begin
        Result := TOSWTrailFXManager(FManager).Sub_008033D4(Node);
        TOSWTrailFXManager(FManager).ManagerName := FName;
      end;
    pfxAtmosphere:
      begin
        Result := TOSWAtmosphereFXManager(FManager).Sub_007FFEBC(Node);
        TOSWAtmosphereFXManager(FManager).ManagerName := FName;
      end;
    pfxSprite:
      begin
        Result := TOSWSpriteFXManager(FManager).Sub_007F9028(Node);
        TOSWSpriteFXManager(FManager).ManagerName := FName;
      end;
    pfxAnimatedSprite:
      begin
        Result := TOSWAnimatedSpriteFXManager(FManager).Sub_007F00DC(Node);
        TOSWAnimatedSpriteFXManager(FManager).ManagerName := FName;
      end;
  end;
end;

{ 0x760124: the native returns False whatever the manager's save returns }
function TXPFXItem.Sub_00760124(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if Node = nil then Exit;
  Node.Sub_008971C4('Name', FName);
  Node.Sub_008971C4('PFXType', cXPFXTypeNames[Ord(GetPFXType) and $7F]);
  case GetPFXType of
    pfxFire: TOSWFireFXManager(FManager).Sub_00886498(Node);
    pfxPerlin: TOSWPerlinPFXManager(FManager).Sub_0050CF2C(Node);
    pfxTracer: TXTracerFXManager(FManager).Sub_0088388C(Node);
    pfxThor: TOSWThorFXManager(FManager).Sub_0087E5D8(Node);
    pfxFountain: TOSWFountainFXManager(FManager).Sub_00879E78(Node);
    pfxTrail: TOSWTrailFXManager(FManager).Sub_00803414(Node);
    pfxAtmosphere: TOSWAtmosphereFXManager(FManager).Sub_007FFEC8(Node);
    pfxSprite: TOSWSpriteFXManager(FManager).Sub_007F90AC(Node);
    pfxAnimatedSprite: TOSWAnimatedSpriteFXManager(FManager).Sub_007F01BC(Node);
  end;
end;

{ 0x760260 }
function TXPFXItem.dep_00760260: TOSWMaterialLibrary;
begin
  Result := TXPFXCollection(Collection).dep_00760DE4;
end;

{ 0x76026C }
procedure TXPFXItem.dep_0076026C(Value: TOSWMaterialLibrary);
begin
  case GetPFXType of
    pfxTracer: TXTracerFXManager(FManager).Sub_008831C8(Value);
    pfxPerlin: TOSWPerlinPFXManager(FManager).ShareMaterialLibrary := Value;
    pfxFountain: TOSWFountainFXManager(FManager).MaterialLibrary := Value;
    pfxTrail: TOSWTrailFXManager(FManager).MaterialLibrary := Value;
    pfxSprite: TOSWSpriteFXManager(FManager).MaterialLibrary := Value;
    pfxAnimatedSprite: TOSWAnimatedSpriteFXManager(FManager).MaterialLibrary := Value;
  end;
end;

{ 0x760300 }
function TXPFXItem.dep_00760300: TXRayCastFunction;
begin
  Result := TXPFXCollection(Collection).FRayCastFunction;
end;

{ 0x760310 }
procedure TXPFXItem.dep_00760310(Value: TXRayCastFunction);
var
  M: TMethod;
begin
  if GetPFXType = pfxTracer then
  begin
    M := TMethod(Value);
    TXTracerFXManager(FManager).OnRayCast := TXTracerRayCastFunction(M);
  end;
end;

{ 0x760338 }
procedure TXPFXItem.dep_00760338(Value: String);
begin
  FName := Value;
  case GetPFXType of
    pfxPerlin: TOSWPerlinPFXManager(FManager).ManagerName := Value;
    pfxFire: TOSWFireFXManager(FManager).ManagerName := Value;
    pfxTracer: TXTracerFXManager(FManager).LibManagerName := Value;
    pfxThor: TOSWThorFXManager(FManager).ManagerName := Value;
    pfxFountain: TOSWFountainFXManager(FManager).ManagerName := Value;
    pfxTrail: TOSWTrailFXManager(FManager).ManagerName := Value;
    pfxAtmosphere: TOSWAtmosphereFXManager(FManager).ManagerName := Value;
    pfxSprite: TOSWSpriteFXManager(FManager).ManagerName := Value;
    pfxAnimatedSprite: TOSWAnimatedSpriteFXManager(FManager).ManagerName := Value;
  end;
end;

{ TXPFXCollection }

{ 0x76072C }
constructor TXPFXCollection.Create;
begin
  inherited Create(TXPFXItem);
  FEnabled := False;
  FCadencer := nil;
  FPerlinFXRenderer := nil;
  FFireFXRenderer := nil;
  FTracerFXRenderer := nil;
  FThorFXRenderer := nil;
  FFountainFXRenderer := nil;
  FTrailFXRenderer := nil;
  FAtmosphereFXRenderer := nil;
  FSpriteFXRenderer := nil;
  FAnimatedSpriteFXRenderer := nil;
  FMaterialInterface := nil;
  FRayCastFunction := nil;
  G008F4D4C := Self;
end;

{ 0x7607B4 }
destructor TXPFXCollection.Destroy;
begin
  inherited Destroy;
end;

{ 0x7609A4: nothing while the collection is disabled; Thor and Fountain effects get the collection's callbacks }
function TXPFXCollection.Sub_007609A4(Obj: TOSWBaseSceneObject; const ManagerName, Key: AnsiString): TObject;
var
  Item: TXPFXItem;
  Tracer: TXTracerFX;
begin
  Result := nil;
  if not FEnabled then Exit;
  Item := Sub_0076046C(ManagerName);
  if Item = nil then Exit;
  if Item.GetPFXType = pfxPerlin then
  begin
    Result := Sub_00888994(Obj, Key);
    TOSWSourcePFXEffect(Result).Manager := TOSWParticleFXManager(Item.FManager);
  end
  else if Item.GetPFXType = pfxFire then
  begin
    Result := Sub_00885480(Obj, Key);
    TOSWBFireFX(Result).Manager := TOSWFireFXManager(Item.FManager);
  end
  else if Item.GetPFXType = pfxTracer then
  begin
    Tracer := Sub_00881908(Obj, Key);
    Result := Tracer;
    if Tracer.Sub_00884BC0 = nil then
      TXTracerFXManager(Item.FManager).Sub_00883DC8(Tracer);
  end
  else if Item.GetPFXType = pfxThor then
  begin
    Result := Sub_00881310(Obj, Key);
    TOSWBThorFX(Result).Manager := TOSWThorFXManager(Item.FManager);
    TOSWBThorFX(Result).OnCalcPoint := Sub_00760E40;
  end
  else if Item.GetPFXType = pfxFountain then
  begin
    Result := Sub_00879910(Obj, Key);
    TOSWBFountainFX(Result).Manager := TOSWFountainFXManager(Item.FManager);
    TOSWBFountainFX(Result).OnCalcFloor := Sub_00760F50;
  end
  else if Item.GetPFXType = pfxTrail then
  begin
    Result := Sub_0080546C(Obj, Key);
    TOSWBTrailFX(Result).Manager := TOSWTrailFXManager(Item.FManager);
  end
  else if Item.GetPFXType = pfxAtmosphere then
  begin
    Result := Sub_00801834(Obj, Key);
    TOSWBAtmosphereFX(Result).Manager := TOSWAtmosphereFXManager(Item.FManager);
  end
  else if Item.GetPFXType = pfxSprite then
  begin
    Result := Sub_007FE390(Obj, Key);
    TOSWBSpriteFX(Result).Manager := TOSWSpriteFXManager(Item.FManager);
  end
  else if Item.GetPFXType = pfxAnimatedSprite then
  begin
    Result := Sub_007F86F8(Obj, Key);
    TOSWBAnimatedSpriteFX(Result).Manager := TOSWAnimatedSpriteFXManager(Item.FManager);
  end;
end;

{ 0x760B5C: frees the effect of the manager's type (not checking Enabled) }
procedure TXPFXCollection.Sub_00760B5C(Obj: TOSWBaseSceneObject; const ManagerName, Key: AnsiString);
var
  Item: TXPFXItem;
begin
  Item := Sub_0076046C(ManagerName);
  if Item = nil then Exit;
  if Item.GetPFXType = pfxPerlin then Sub_00888A38(Obj, Key).Free
  else if Item.GetPFXType = pfxFire then Sub_00885498(Obj, Key).Free
  else if Item.GetPFXType = pfxTracer then Sub_008819AC(Obj, Key).Free
  else if Item.GetPFXType = pfxThor then Sub_008813AC(Obj, Key).Free
  else if Item.GetPFXType = pfxFountain then Sub_00879928(Obj, Key).Free
  else if Item.GetPFXType = pfxTrail then Sub_00805484(Obj, Key).Free
  else if Item.GetPFXType = pfxAtmosphere then Sub_0080184C(Obj, Key).Free
  else if Item.GetPFXType = pfxSprite then Sub_007FE3A8(Obj, Key).Free
  else if Item.GetPFXType = pfxAnimatedSprite then Sub_007F8710(Obj, Key).Free;
end;

{ 0x760CB8 }
procedure TXPFXCollection.Sub_00760CB8;
var
  I: Integer;
begin
  for I := Count - 1 downto 0 do
    Sub_00760444(I).Sub_0075FEC8;
end;

{ 0x760E40: the owner's script state computes the point; Sender, PointNo and MaxPoints go in through the
  integer registers 0..2, the point comes back in the float registers 0..2; the registers are restored }
procedure TXPFXCollection.Sub_00760E40(Sender: TObject; PointNo: Integer; var X, Y, Z: Single);
var
  O: TPersistent;
  F0, F1, F2: Single;
  I0: TObject;
  I1, I2: Integer;
begin
  if TOSWBThorFX(Sender).OnCalcPointState = '' then Exit;
  O := XPFXEffectOwner(Sender);
  if not ((O is TXGameObject) and TXGameObject(O).Sub_007C330C) then Exit;
  F0 := G0090448C;
  F1 := G00904490;
  F2 := G00904494;
  I0 := G00904464;
  I1 := G00904468;
  I2 := G0090446C;
  G00904464 := Sender;
  G00904468 := PointNo;
  G0090446C := TOSWBThorFX(Sender).Manager.MaxPoints;
  TXGameObject(O).Sub_007CA360(TOSWBThorFX(Sender).OnCalcPointState);
  X := G0090448C;
  Y := G00904490;
  Z := G00904494;
  G0090448C := F0;
  G00904490 := F1;
  G00904494 := F2;
  G00904464 := I0;
  G00904468 := I1;
  G0090446C := I2;
end;

{ 0x760F50: the floor under the particle from the ray cast function }
procedure TXPFXCollection.Sub_00760F50(Sender: TObject; Particle: PFountainParticle; var Height: Single);
var
  V: TAffineVector;
begin
  if Assigned(FRayCastFunction) then
  begin
    V := TOSWBaseSceneObject(XPFXEffectOwner(Sender)).Sub_004CA538(Particle^.Position);
    FRayCastFunction(V[0], V[2], Height);
  end;
end;

{ 0x760F94..0x7610B4: Sender is the client sprite, its TagObject the effect; the effect's state name goes to the
  owning game object }
procedure XPFXStateCallback(FX: TObject; const State: AnsiString);
var
  O: TPersistent;
begin
  if State <> '' then
  begin
    O := XPFXEffectOwner(FX);
    if (O is TXGameObject) and TXGameObject(O).Sub_007C330C then
      TXGameObject(O).Sub_007CA360(State);
  end;
end;

procedure TXPFXCollection.Sub_00760F94(Sender: TObject);
var
  FX: TOSWBSpriteFX;
begin
  FX := TOSWBSpriteFX(TOSWBaseSceneObject(Sender).TagObject);
  XPFXStateCallback(FX, FX.FOnEndTimeState);
end;

procedure TXPFXCollection.Sub_00760FDC(Sender: TObject);
var
  FX: TOSWBAnimatedSpriteFX;
begin
  FX := TOSWBAnimatedSpriteFX(TOSWBaseSceneObject(Sender).TagObject);
  XPFXStateCallback(FX, FX.FOnEndTimeState);
end;

procedure TXPFXCollection.Sub_00761024(Sender: TObject);
var
  FX: TOSWBAnimatedSpriteFX;
begin
  FX := TOSWBAnimatedSpriteFX(TOSWBaseSceneObject(Sender).TagObject);
  XPFXStateCallback(FX, FX.FOnFrameState);
end;

procedure TXPFXCollection.Sub_0076106C(Sender: TObject);
var
  FX: TOSWBAnimatedSpriteFX;
begin
  FX := TOSWBAnimatedSpriteFX(TOSWBaseSceneObject(Sender).TagObject);
  XPFXStateCallback(FX, FX.FOnEndFrameState);
end;

procedure TXPFXCollection.Sub_007610B4(Sender: TObject);
var
  FX: TOSWBAnimatedSpriteFX;
begin
  FX := TOSWBAnimatedSpriteFX(TOSWBaseSceneObject(Sender).TagObject);
  XPFXStateCallback(FX, FX.FOnStartFrameState);
end;

{ 0x7604F8 }
function TXPFXCollection.dep_007604F8: TOSWCadencer;
begin
  Result := FCadencer;
end;

{ 0x7604FC..0x7606F4: store and pass to every item }
procedure TXPFXCollection.dep_007604FC(Value: TOSWCadencer);
var
  I: Integer;
begin
  if Value <> FCadencer then
  begin
    FCadencer := Value;
    for I := 0 to Count - 1 do
      Sub_00760444(I).dep_0075F858(FCadencer);
  end;
end;

procedure TXPFXCollection.dep_00760534(Value: TOSWParticleFXRenderer);
var
  I: Integer;
begin
  if Value <> FPerlinFXRenderer then
  begin
    FPerlinFXRenderer := Value;
    for I := 0 to Count - 1 do
      Sub_00760444(I).dep_0075F940(FPerlinFXRenderer);
  end;
end;

procedure TXPFXCollection.dep_0076056C(Value: TOSWFireFXRenderer);
var
  I: Integer;
begin
  if Value <> FFireFXRenderer then
  begin
    FFireFXRenderer := Value;
    for I := 0 to Count - 1 do
      Sub_00760444(I).dep_0075F968(FFireFXRenderer);
  end;
end;

procedure TXPFXCollection.dep_007605A4(Value: TXTracerFXRenderer);
var
  I: Integer;
begin
  if Value <> FTracerFXRenderer then
  begin
    FTracerFXRenderer := Value;
    for I := 0 to Count - 1 do
      Sub_00760444(I).dep_0075F990(FTracerFXRenderer);
  end;
end;

procedure TXPFXCollection.dep_007605DC(Value: TOSWThorFXRenderer);
var
  I: Integer;
begin
  if Value <> FThorFXRenderer then
  begin
    FThorFXRenderer := Value;
    for I := 0 to Count - 1 do
      Sub_00760444(I).dep_0075F9B8(FThorFXRenderer);
  end;
end;

procedure TXPFXCollection.dep_00760614(Value: TOSWFountainFXRenderer);
var
  I: Integer;
begin
  if Value <> FFountainFXRenderer then
  begin
    FFountainFXRenderer := Value;
    for I := 0 to Count - 1 do
      Sub_00760444(I).dep_0075F9E0(FFountainFXRenderer);
  end;
end;

procedure TXPFXCollection.dep_0076064C(Value: TOSWTrailFXRenderer);
var
  I: Integer;
begin
  if Value <> FTrailFXRenderer then
  begin
    FTrailFXRenderer := Value;
    for I := 0 to Count - 1 do
      Sub_00760444(I).dep_0075FA08(FTrailFXRenderer);
  end;
end;

procedure TXPFXCollection.dep_00760684(Value: TOSWAtmosphereFXRenderer);
var
  I: Integer;
begin
  if Value <> FAtmosphereFXRenderer then
  begin
    FAtmosphereFXRenderer := Value;
    for I := 0 to Count - 1 do
      Sub_00760444(I).dep_0075FA30(FAtmosphereFXRenderer);
  end;
end;

procedure TXPFXCollection.dep_007606BC(Value: TOSWSpriteFXRenderer);
var
  I: Integer;
begin
  if Value <> FSpriteFXRenderer then
  begin
    FSpriteFXRenderer := Value;
    for I := 0 to Count - 1 do
      Sub_00760444(I).dep_0075FA58(FSpriteFXRenderer);
  end;
end;

procedure TXPFXCollection.dep_007606F4(Value: TOSWAnimatedSpriteFXRenderer);
var
  I: Integer;
begin
  if Value <> FAnimatedSpriteFXRenderer then
  begin
    FAnimatedSpriteFXRenderer := Value;
    for I := 0 to Count - 1 do
      Sub_00760444(I).dep_0075FA80(FAnimatedSpriteFXRenderer);
  end;
end;

{ 0x760DA4 }
procedure TXPFXCollection.dep_00760DA4(Value: TXMaterialLibraryInterface);
var
  I: Integer;
begin
  if Value <> FMaterialInterface then
  begin
    FMaterialInterface := Value;
    for I := 0 to Count - 1 do
      Sub_00760444(I).dep_0076026C(dep_00760DE4);
  end;
end;

{ 0x760DE4 }
function TXPFXCollection.dep_00760DE4: TOSWMaterialLibrary;
begin
  if FMaterialInterface <> nil then
    Result := FMaterialInterface.MaterialLibrary
  else
    Result := nil;
end;

{ 0x760DF4: compares the code pointers only }
procedure TXPFXCollection.dep_00760DF4(Value: TXRayCastFunction);
var
  I: Integer;
begin
  if TMethod(Value).Code <> TMethod(FRayCastFunction).Code then
  begin
    FRayCastFunction := Value;
    for I := 0 to Count - 1 do
      Sub_00760444(I).dep_00760310(Value);
  end;
end;

{ 0x75FBA0: copies the name (without renaming the manager), the type and the manager, then binds it again to
  the collection's cadencer, renderer, material library and callbacks }
procedure TXPFXItem.Assign(Source: TPersistent);
var
  S: TXPFXItem;
  M: TMethod;
begin
  if not (Source is TXPFXItem) then Exit;
  S := TXPFXItem(Source);
  FName := S.FName;
  dep_0075F490(S.GetPFXType);
  if GetPFXType = pfxPerlin then
  begin
    FManager.Assign(S.FManager);
    TOSWPerlinPFXManager(FManager).Cadencer := dep_0075F84C;
    TOSWPerlinPFXManager(FManager).Renderer := dep_0075F938;
    TOSWPerlinPFXManager(FManager).ShareMaterialLibrary := dep_00760260;
  end
  else if GetPFXType = pfxFire then
  begin
    FManager.Assign(S.FManager);
    TOSWFireFXManager(FManager).Cadencer := dep_0075F84C;
    TOSWFireFXManager(FManager).Renderer := dep_0075F960;
  end
  else if GetPFXType = pfxTracer then
  begin
    FManager.Assign(S.FManager);
    TXTracerFXManager(FManager).Sub_00883128(dep_0075F84C);
    TXTracerFXManager(FManager).Sub_00883154(dep_0075F988);
    TXTracerFXManager(FManager).Sub_008831C8(dep_00760260);
    M := TMethod(dep_00760300);
    TXTracerFXManager(FManager).OnRayCast := TXTracerRayCastFunction(M);
  end
  else if GetPFXType = pfxThor then
  begin
    FManager.Assign(S.FManager);
    TOSWThorFXManager(FManager).Cadencer := dep_0075F84C;
    TOSWThorFXManager(FManager).Renderer := dep_0075F9B0;
  end
  else if GetPFXType = pfxFountain then
  begin
    FManager.Assign(S.FManager);
    TOSWFountainFXManager(FManager).Cadencer := dep_0075F84C;
    TOSWFountainFXManager(FManager).Renderer := dep_0075F9D8;
    TOSWFountainFXManager(FManager).MaterialLibrary := dep_00760260;
  end
  else if GetPFXType = pfxTrail then
  begin
    FManager.Assign(S.FManager);
    TOSWTrailFXManager(FManager).Cadencer := dep_0075F84C;
    TOSWTrailFXManager(FManager).Renderer := dep_0075FA00;
    TOSWTrailFXManager(FManager).MaterialLibrary := dep_00760260;
  end
  else if GetPFXType = pfxAtmosphere then
  begin
    FManager.Assign(S.FManager);
    TOSWAtmosphereFXManager(FManager).Cadencer := dep_0075F84C;
    TOSWAtmosphereFXManager(FManager).Renderer := dep_0075FA28;
  end
  else if GetPFXType = pfxSprite then
  begin
    FManager.Assign(S.FManager);
    TOSWSpriteFXManager(FManager).Cadencer := dep_0075F84C;
    TOSWSpriteFXManager(FManager).Renderer := dep_0075FA50;
    TOSWSpriteFXManager(FManager).MaterialLibrary := dep_00760260;
    TOSWSpriteFXManager(FManager).OnEndTimeReached := TXPFXCollection(Collection).Sub_00760F94;
  end
  else if GetPFXType = pfxAnimatedSprite then
  begin
    FManager.Assign(S.FManager);
    TOSWAnimatedSpriteFXManager(FManager).Cadencer := dep_0075F84C;
    TOSWAnimatedSpriteFXManager(FManager).Renderer := dep_0075FA78;
    TOSWAnimatedSpriteFXManager(FManager).MaterialLibrary := dep_00760260;
    TOSWAnimatedSpriteFXManager(FManager).OnEndTimeReached := TXPFXCollection(Collection).Sub_00760FDC;
    TOSWAnimatedSpriteFXManager(FManager).OnFrameChanged := TXPFXCollection(Collection).Sub_00761024;
    TOSWAnimatedSpriteFXManager(FManager).OnEndFrameReached := TXPFXCollection(Collection).Sub_0076106C;
    TOSWAnimatedSpriteFXManager(FManager).OnStartFrameReached := TXPFXCollection(Collection).Sub_007610B4;
  end;
end;

{ 0x7607DC: the items, then disabled, then the bindings through the setters }
procedure TXPFXCollection.Assign(Source: TPersistent);
var
  S: TXPFXCollection;
begin
  inherited Assign(Source);
  if not (Source is TXPFXCollection) then Exit;
  FEnabled := False;
  S := TXPFXCollection(Source);
  dep_007604FC(S.dep_007604F8);
  dep_00760534(S.FPerlinFXRenderer);
  dep_0076056C(S.FFireFXRenderer);
  dep_007605A4(S.FTracerFXRenderer);
  dep_007605DC(S.FThorFXRenderer);
  dep_00760614(S.FFountainFXRenderer);
  dep_0076064C(S.FTrailFXRenderer);
  dep_00760684(S.FAtmosphereFXRenderer);
  dep_007606BC(S.FSpriteFXRenderer);
  dep_007606F4(S.FAnimatedSpriteFXRenderer);
  dep_00760DA4(S.FMaterialInterface);
  dep_00760DF4(S.FRayCastFunction);
end;

{ 0x76088C }
function TXPFXCollection.Sub_0076088C: TXPFXItem;
begin
  Result := Add as TXPFXItem;
end;

{ 0x7608A4..0x760984 }
function XPFXIsType(C: TXPFXCollection; const AName: AnsiString; T: TXPFXType): Boolean;
var
  Item: TXPFXItem;
begin
  Item := C.Sub_0076046C(AName);
  Result := (Item <> nil) and (Item.GetPFXType = T);
end;

function TXPFXCollection.Sub_007608A4(const AName: AnsiString): Boolean;
begin
  Result := XPFXIsType(Self, AName, pfxFire);
end;

function TXPFXCollection.Sub_007608C4(const AName: AnsiString): Boolean;
begin
  Result := XPFXIsType(Self, AName, pfxTracer);
end;

function TXPFXCollection.Sub_007608E4(const AName: AnsiString): Boolean;
begin
  Result := XPFXIsType(Self, AName, pfxThor);
end;

function TXPFXCollection.Sub_00760904(const AName: AnsiString): Boolean;
begin
  Result := XPFXIsType(Self, AName, pfxFountain);
end;

function TXPFXCollection.Sub_00760924(const AName: AnsiString): Boolean;
begin
  Result := XPFXIsType(Self, AName, pfxTrail);
end;

function TXPFXCollection.Sub_00760944(const AName: AnsiString): Boolean;
begin
  Result := XPFXIsType(Self, AName, pfxAtmosphere);
end;

function TXPFXCollection.Sub_00760964(const AName: AnsiString): Boolean;
begin
  Result := XPFXIsType(Self, AName, pfxSprite);
end;

function TXPFXCollection.Sub_00760984(const AName: AnsiString): Boolean;
begin
  Result := XPFXIsType(Self, AName, pfxAnimatedSprite);
end;

{ 0x760CE4 }
procedure TXPFXCollection.Sub_00760CE4(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if not Sub_004C3618(FileName) then Exit;
  Stream := Sub_004C32FC(FileName, $20, False);
  try
    Sub_00760D44(Stream);
  finally
    Stream.Free;
  end;
end;

{ 0x760D44 }
procedure TXPFXCollection.Sub_00760D44(Stream: TStream);
var
  Doc: TOSWParserEx;
  I, N: Integer;
begin
  Doc := TOSWParserEx.Create;
  Doc.Sub_0089917C(Stream);
  Clear;
  N := Doc.Sub_0089909C;
  for I := 0 to N - 1 do
    Sub_0076088C.Sub_0075FEE0(Doc.Sub_008990A4(I));
  Doc.Free;
end;

{ TXPFXLibSource }

{ 0x7610FC..0x761164: assigning a template copies its parameters (fire and tracer copy nothing) }
procedure TXPFXLibSource.Sub_007610FC(Value: TOSWSourcePFXEffect);
begin
  if Value <> nil then FSource.AssignFields(Value);
end;

procedure TXPFXLibSource.Sub_0076110C(Value: TOSWBFireFX);
begin
end;

procedure TXPFXLibSource.Sub_00761110(Value: TXTracerFX);
begin
end;

procedure TXPFXLibSource.Sub_00761114(Value: TOSWBThorFX);
begin
  if Value <> nil then FThor.Sub_0088037C(Value);
end;

procedure TXPFXLibSource.Sub_00761124(Value: TOSWBFountainFX);
begin
  if Value <> nil then FFountain.CopyParameters(Value);
end;

procedure TXPFXLibSource.Sub_00761134(Value: TOSWBTrailFX);
begin
  if Value <> nil then FTrail.Sub_00803970(Value);
end;

procedure TXPFXLibSource.Sub_00761144(Value: TOSWBAtmosphereFX);
begin
  if Value <> nil then FAtmosphere.Sub_00800374(Value);
end;

procedure TXPFXLibSource.Sub_00761154(Value: TOSWBSpriteFX);
begin
  if Value <> nil then FSprite.CopyParameters(Value);
end;

procedure TXPFXLibSource.Sub_00761164(Value: TOSWBAnimatedSpriteFX);
begin
  if Value <> nil then FAnimatedSprite.Sub_007F1B20(Value);
end;

{ 0x761174 }
function TXPFXLibSource.Sub_00761174: TXPFXItem;
begin
  Result := TXPFXSourceLibrary(Collection).FPFXCollection.Sub_0076046C(FLibManagerName);
end;

{ 0x761184 }
procedure TXPFXLibSource.Sub_00761184(Value: TXPFXItem);
begin
  if Value <> nil then
    FLibManagerName := Value.FName
  else
    FLibManagerName := '';
end;

{ 0x7611A8 }
function TXPFXLibSource.Sub_007611A8: Integer;
var
  P: TXPFXItem;
begin
  P := Sub_00761174;
  if P <> nil then Result := P.Index else Result := -1;
end;

{ 0x7611BC }
procedure TXPFXLibSource.Sub_007611BC(Value: Integer);
var
  P: TXPFXItem;
begin
  P := TXPFXSourceLibrary(Collection).FPFXCollection.Sub_00760444(Value);
  if P <> nil then
    FLibManagerName := P.FName
  else
    FLibManagerName := '';
end;

{ 0x7611EC: the native renames the thor and fountain templates twice }
procedure TXPFXLibSource.Sub_007611EC(const Value: AnsiString);
begin
  FSource.Name := Value;
  FFire.Name := Value;
  FTracer.Name := Value;
  FThor.Name := Value;
  FThor.Name := Value;
  FFountain.Name := Value;
  FFountain.Name := Value;
  FTrail.Name := Value;
  FAtmosphere.Name := Value;
  FSprite.Name := Value;
  FAnimatedSprite.Name := Value;
  FLibSourceName := Value;
end;

{ 0x761270 }
constructor TXPFXLibSource.Create(ACollection: TCollection);
begin
  inherited Create(ACollection);
  FSource := TOSWSourcePFXEffect.Create(nil);
  FFire := TOSWBFireFX.Create(nil);
  FTracer := TXTracerFX.Create(nil);
  FThor := TOSWBThorFX.Create(nil);
  FThor.OnCalcPoint := TXPFXSourceLibrary(ACollection).FPFXCollection.Sub_00760E40;
  FFountain := TOSWBFountainFX.Create(nil);
  FFountain.OnCalcFloor := TXPFXSourceLibrary(ACollection).FPFXCollection.Sub_00760F50;
  FTrail := TOSWBTrailFX.Create(nil);
  FAtmosphere := TOSWBAtmosphereFX.Create(nil);
  FSprite := TOSWBSpriteFX.Create(nil);
  FAnimatedSprite := TOSWBAnimatedSpriteFX.Create(nil);
  FLibManagerName := '';
  FLibSourceID := ACollection.Count;
  Sub_007611EC(Format('LibSourceName%d', [ACollection.Count]));
end;

{ 0x7613FC }
destructor TXPFXLibSource.Destroy;
begin
  FSource.Destroy;
  FFire.Destroy;
  FTracer.Destroy;
  FThor.Destroy;
  FFountain.Destroy;
  FTrail.Destroy;
  FAtmosphere.Destroy;
  FSprite.Destroy;
  FAnimatedSprite.Destroy;
  inherited Destroy;
end;

{ 0x76147C }
procedure TXPFXLibSource.Assign(Source: TPersistent);
var
  S: TXPFXLibSource;
begin
  if not (Source is TXPFXLibSource) then Exit;
  S := TXPFXLibSource(Source);
  Sub_007610FC(S.FSource);
  Sub_0076110C(S.FFire);
  Sub_00761110(S.FTracer);
  Sub_00761114(S.FThor);
  Sub_00761124(S.FFountain);
  Sub_00761134(S.FTrail);
  Sub_00761144(S.FAtmosphere);
  Sub_00761154(S.FSprite);
  Sub_00761164(S.FAnimatedSprite);
  FLibManagerName := S.FLibManagerName;
  FLibSourceID := S.FLibSourceID;
  Sub_007611EC(S.FLibSourceName);
end;

{ 0x761510: the source template reads the 'source' child or the node itself }
function TXPFXLibSource.Sub_00761510(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if Node.Sub_008959F8('source') = nil then
    FSource.Sub_004CC5FC(Node)
  else
    FSource.Sub_004CC5FC(Node.Sub_008959F8('source'));
  FFire.Sub_004CC5FC(Node.Sub_008959F8('fire'));
  FTracer.Sub_004CC5FC(Node.Sub_008959F8('tracer'));
  FThor.Sub_004CC5FC(Node.Sub_008959F8('thor'));
  FFountain.Sub_004CC5FC(Node.Sub_008959F8('fountain'));
  FTrail.Sub_004CC5FC(Node.Sub_008959F8('trail'));
  FAtmosphere.Sub_004CC5FC(Node.Sub_008959F8('atmosphere'));
  FSprite.Sub_004CC5FC(Node.Sub_008959F8('sprite'));
  FAnimatedSprite.Sub_004CC5FC(Node.Sub_008959F8('animatedsprite'));
  FLibManagerName := Node.Sub_00896BAC('LibManagerName', '');
  FLibSourceID := Node.Sub_00896A8C('LibSourceID', 0);
  Sub_007611EC(Node.Sub_00896BAC('LibSourceName', ''));
end;

{ 0x76176C: binds the effect to the named manager and copies the template of its type }
procedure TXPFXLibSource.Sub_0076176C(Effect: TObject);
var
  O: TXPFXItem;
begin
  O := Sub_0076046C(TXPFXSourceLibrary(Collection).FPFXCollection, FLibManagerName);
  if O = nil then Exit;
  if (O.GetPFXType = pfxPerlin) and (Effect is TOSWSourcePFXEffect) then
  begin
    TOSWSourcePFXEffect(Effect).Manager := TOSWParticleFXManager(O.FManager);
    TOSWSourcePFXEffect(Effect).AssignFields(FSource);
  end
  else if (O.GetPFXType = pfxFire) and (Effect is TOSWBFireFX) then
    TOSWBFireFX(Effect).Manager := TOSWFireFXManager(O.FManager)
  else if (O.GetPFXType = pfxTracer) and (Effect is TXTracerFX) then
    TXTracerFXManager(O.FManager).Sub_00883DC8(TXTracerFX(Effect))
  else if (O.GetPFXType = pfxThor) and (Effect is TOSWBThorFX) then
  begin
    TOSWBThorFX(Effect).Manager := TOSWThorFXManager(O.FManager);
    TOSWBThorFX(Effect).Sub_0088037C(FThor);
  end
  else if (O.GetPFXType = pfxFountain) and (Effect is TOSWBFountainFX) then
  begin
    TOSWBFountainFX(Effect).Manager := TOSWFountainFXManager(O.FManager);
    TOSWBFountainFX(Effect).CopyParameters(FFountain);
  end
  else if (O.GetPFXType = pfxTrail) and (Effect is TOSWBTrailFX) then
  begin
    TOSWBTrailFX(Effect).Manager := TOSWTrailFXManager(O.FManager);
    TOSWBTrailFX(Effect).Sub_00803970(FTrail);
  end
  else if (O.GetPFXType = pfxAtmosphere) and (Effect is TOSWBAtmosphereFX) then
  begin
    TOSWBAtmosphereFX(Effect).Manager := TOSWAtmosphereFXManager(O.FManager);
    TOSWBAtmosphereFX(Effect).Sub_00800374(FAtmosphere);
  end
  else if (O.GetPFXType = pfxSprite) and (Effect is TOSWBSpriteFX) then
  begin
    TOSWBSpriteFX(Effect).Manager := TOSWSpriteFXManager(O.FManager);
    TOSWBSpriteFX(Effect).CopyParameters(FSprite);
  end
  else if (O.GetPFXType = pfxAnimatedSprite) and (Effect is TOSWBAnimatedSpriteFX) then
  begin
    TOSWBAnimatedSpriteFX(Effect).Manager := TOSWAnimatedSpriteFXManager(O.FManager);
    TOSWBAnimatedSpriteFX(Effect).Sub_007F1B20(FAnimatedSprite);
  end;
end;

{ 0x761960: get or create the effect of the manager's type (tracer: only an existing one), then bind it }
function TXPFXLibSource.Sub_00761960(Obj: TOSWBaseSceneObject; const Key: AnsiString): TObject;
var
  Item: TXPFXItem;
begin
  Item := Sub_0076046C(TXPFXSourceLibrary(Collection).FPFXCollection, FLibManagerName);
  if (Item <> nil) and (Item.GetPFXType = pfxPerlin) then Result := Sub_00888994(Obj, Key)
  else if (Item <> nil) and (Item.GetPFXType = pfxFire) then Result := Sub_00885480(Obj, Key)
  else if (Item <> nil) and (Item.GetPFXType = pfxTracer) then Result := Sub_008819AC(Obj, Key)
  else if (Item <> nil) and (Item.GetPFXType = pfxThor) then Result := Sub_00881310(Obj, Key)
  else if (Item <> nil) and (Item.GetPFXType = pfxFountain) then Result := Sub_00879910(Obj, Key)
  else if (Item <> nil) and (Item.GetPFXType = pfxTrail) then Result := Sub_0080546C(Obj, Key)
  else if (Item <> nil) and (Item.GetPFXType = pfxAtmosphere) then Result := Sub_00801834(Obj, Key)
  else if (Item <> nil) and (Item.GetPFXType = pfxSprite) then Result := Sub_007FE390(Obj, Key)
  else if (Item <> nil) and (Item.GetPFXType = pfxAnimatedSprite) then Result := Sub_007F86F8(Obj, Key)
  else Result := nil;
  if Result <> nil then Sub_0076176C(Result);
end;

{ TXPFXSourceLibrary }

{ 0x761B4C }
constructor TXPFXSourceLibrary.Create;
begin
  inherited Create(TXPFXLibSource);
  FPFXCollection := nil;
end;

{ 0x761B8C }
destructor TXPFXSourceLibrary.Destroy;
begin
  inherited Destroy;
end;

{ 0x761BB4 }
procedure TXPFXSourceLibrary.Assign(Source: TPersistent);
begin
  inherited Assign(Source);
  if not (Source is TXPFXSourceLibrary) then Exit;
  FPFXCollection := TXPFXSourceLibrary(Source).FPFXCollection;
end;

{ 0x761A98 }
function TXPFXSourceLibrary.Sub_00761A98(Index: Integer): TXPFXLibSource;
begin
  if (Index >= 0) and (Index < Count) then
    Result := TXPFXLibSource(Items[Index])
  else
    Result := nil;
end;

{ 0x761AC0 }
function TXPFXSourceLibrary.Sub_00761AC0(const AName: AnsiString): TXPFXLibSource;
var
  I, N: Integer;
begin
  Result := nil;
  N := Count;
  for I := 0 to N - 1 do
    if SameText(Sub_00761A98(I).FLibSourceName, AName) then
    begin
      Result := Sub_00761A98(I);
      Break;
    end;
end;

{ 0x761BE0 }
function TXPFXSourceLibrary.Sub_00761BE0: TXPFXLibSource;
begin
  Result := Add as TXPFXLibSource;
end;

{ 0x761BF8: only for an object while the effect collection is enabled }
function TXPFXSourceLibrary.Sub_00761BF8(Obj: TOSWBaseSceneObject; const AName, Key: AnsiString): TObject;
var
  S: TXPFXLibSource;
begin
  if (Obj <> nil) and (FPFXCollection <> nil) and FPFXCollection.FEnabled then
    S := Sub_00761AC0(AName)
  else
    S := nil;
  if S <> nil then
    Result := S.Sub_00761960(Obj, Key)
  else
    Result := nil;
end;

{ 0x761C34 }
procedure TXPFXSourceLibrary.Sub_00761C34(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if not Sub_004C3618(FileName) then Exit;
  Stream := Sub_004C32FC(FileName, $20, False);
  try
    Sub_00761C94(Stream);
  finally
    Stream.Free;
  end;
end;

{ 0x761C94 }
procedure TXPFXSourceLibrary.Sub_00761C94(Stream: TStream);
var
  Doc: TOSWParserEx;
  I, N: Integer;
begin
  Doc := TOSWParserEx.Create;
  Doc.Sub_0089917C(Stream);
  Clear;
  N := Doc.Sub_0089909C;
  for I := 0 to N - 1 do
    Sub_00761BE0.Sub_00761510(Doc.Sub_008990A4(I));
  Doc.Free;
end;

end.
