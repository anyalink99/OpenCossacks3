unit XParticleFX;
{$I oc3.inc}

{ PARTIAL SKELETON (r19): port/decl/XParticleFX.pas plus the lookup routines and the global collection that
  OSWParticleFX/XTracerFX call. The property accessors are still empty `PORT: TODO` stubs: replace with the real
  port of the bundle (104 routines).
  The particle effect items and collection of the native unit XParticleFX (RTTI unit name), declared by the
  thirty-seventh class witness route (class-metadata-witness-37, CORE14). Only the layout and the published
  properties are described: the methods stay native. }

interface

uses Classes, OSWMisc, OSWCadencer, OSWParticleFX, OSWFireFX, XTracerFX, OSWThorFX, OSWFountainFX, OSWTrail,
  OSWAtmosphere, OSWSpriteFX, OSWAnimatedSprite, OSWTexture, XMaterialLibraryInterface;

type
  { the particle effect type (native TypeInfo 0x75E848, EnumUnitName XParticleFX) }
  TXPFXType = (pfxNone, pfxPerlin, pfxFire, pfxTracer, pfxThor, pfxFountain, pfxTrail, pfxAtmosphere, pfxSprite, pfxAnimatedSprite);

  { The ray cast function of the collection (native method TypeInfo 0x75E9A4). }
  TXRayCastFunction = procedure(const x, z: Single; var y: Single) of object;

  { Thirty-seventh route: a particle effect of the collection. }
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
    function GetPFXType: TXPFXType;                                   { 0x75F3C0 }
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

  { Thirty-seventh route: the particle effect collection. }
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
    function Sub_00760444(Index: Integer): TXPFXItem;                 { item by index }
    function Sub_0076046C(const AName: AnsiString): TXPFXItem;        { item by name (SameText) }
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

var
  G008F4D4C: TXPFXCollection;   { 0x8F4D4C, the global effect collection (read through the pointer 0x8FBFA0) }

function Sub_0076046C(C: TXPFXCollection; const AName: AnsiString): TXPFXItem;

implementation

uses SysUtils;

// PORT: TODO all empty accessor bodies below (skeleton from port/decl)

{ 0x75F3C0: the effect type from the class of the manager }
function TXPFXItem.GetPFXType: TXPFXType;
begin
  // PORT: TODO OSWPerlinPFX is unported: `FManager is TOSWPerlinPFXManager` approximated by the class name
  if (FManager <> nil) and FManager.ClassNameIs('TOSWPerlinPFXManager') then Result := pfxPerlin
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

procedure TXPFXItem.dep_00760338(Value: String); begin end;
function TXPFXItem.dep_0075F3C0: TXPFXType; begin Result := GetPFXType; end;
procedure TXPFXItem.dep_0075F490(Value: TXPFXType); begin end;
function TXPFXItem.dep_0075F84C: TOSWCadencer; begin end;
procedure TXPFXItem.dep_0075F858(Value: TOSWCadencer); begin end;
function TXPFXItem.dep_0075F938: TOSWParticleFXRenderer; begin end;
procedure TXPFXItem.dep_0075F940(Value: TOSWParticleFXRenderer); begin end;
function TXPFXItem.dep_0075F960: TOSWFireFXRenderer; begin end;
procedure TXPFXItem.dep_0075F968(Value: TOSWFireFXRenderer); begin end;
function TXPFXItem.dep_0075F988: TXTracerFXRenderer; begin end;
procedure TXPFXItem.dep_0075F990(Value: TXTracerFXRenderer); begin end;
function TXPFXItem.dep_0075F9B0: TOSWThorFXRenderer; begin end;
procedure TXPFXItem.dep_0075F9B8(Value: TOSWThorFXRenderer); begin end;
function TXPFXItem.dep_0075F9D8: TOSWFountainFXRenderer; begin end;
procedure TXPFXItem.dep_0075F9E0(Value: TOSWFountainFXRenderer); begin end;
function TXPFXItem.dep_0075FA00: TOSWTrailFXRenderer; begin end;
procedure TXPFXItem.dep_0075FA08(Value: TOSWTrailFXRenderer); begin end;
function TXPFXItem.dep_0075FA28: TOSWAtmosphereFXRenderer; begin end;
procedure TXPFXItem.dep_0075FA30(Value: TOSWAtmosphereFXRenderer); begin end;
function TXPFXItem.dep_0075FA50: TOSWSpriteFXRenderer; begin end;
procedure TXPFXItem.dep_0075FA58(Value: TOSWSpriteFXRenderer); begin end;
function TXPFXItem.dep_0075FA78: TOSWAnimatedSpriteFXRenderer; begin end;
procedure TXPFXItem.dep_0075FA80(Value: TOSWAnimatedSpriteFXRenderer); begin end;
function TXPFXItem.dep_00760260: TOSWMaterialLibrary; begin end;
procedure TXPFXItem.dep_0076026C(Value: TOSWMaterialLibrary); begin end;
function TXPFXItem.dep_00760300: TXRayCastFunction; begin end;
procedure TXPFXItem.dep_00760310(Value: TXRayCastFunction); begin end;
function TXPFXCollection.dep_007604F8: TOSWCadencer; begin end;
procedure TXPFXCollection.dep_007604FC(Value: TOSWCadencer); begin end;
procedure TXPFXCollection.dep_00760534(Value: TOSWParticleFXRenderer); begin end;
procedure TXPFXCollection.dep_0076056C(Value: TOSWFireFXRenderer); begin end;
procedure TXPFXCollection.dep_007605A4(Value: TXTracerFXRenderer); begin end;
procedure TXPFXCollection.dep_007605DC(Value: TOSWThorFXRenderer); begin end;
procedure TXPFXCollection.dep_00760614(Value: TOSWFountainFXRenderer); begin end;
procedure TXPFXCollection.dep_0076064C(Value: TOSWTrailFXRenderer); begin end;
procedure TXPFXCollection.dep_00760684(Value: TOSWAtmosphereFXRenderer); begin end;
procedure TXPFXCollection.dep_007606BC(Value: TOSWSpriteFXRenderer); begin end;
procedure TXPFXCollection.dep_007606F4(Value: TOSWAnimatedSpriteFXRenderer); begin end;
procedure TXPFXCollection.dep_00760DA4(Value: TXMaterialLibraryInterface); begin end;
function TXPFXCollection.dep_00760DE4: TOSWMaterialLibrary; begin end;
procedure TXPFXCollection.dep_00760DF4(Value: TXRayCastFunction); begin end;

end.
