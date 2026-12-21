unit OSWAtmosphere;
{$I oc3.inc}

{ The atmosphere effect of the game (native unit OSWAtmosphere, 0x7FEE5C..0x801923; the OSW fork of GLScene's
  GLAtmosphere plus an effect/manager/renderer layer like OSWFireFX): the atmosphere scene object that draws the
  scattering halo around a planet, the atmosphere effect of a scene object (it owns an atmosphere), the effect
  manager and the renderer object that draws all managers registered with it. Translated from this repository's
  decomp/ recovery and the disassembly of the game binary.

  Layout (32-bit offsets of the game, from the RTTI, the VMTs and the installed code):
    TOSWCustomAtmosphere / TOSWAtmosphere 0xD8 (parent TOSWBaseSceneObject 0xA0), TOSWAtmosphereFXManager 0x40
    (parent TOSWCadenceAbleComponent), TOSWBAtmosphereFX 0x1C (parent TOSWObjectPostEffect),
    TOSWAtmosphereFXRenderer 0xA4 (parent TOSWBaseSceneObject).

  PORT notes:
  - Virtual slots are overridden under the Sub_<VA8> names of the base slot bodies used by the other ported units.
  - The Extended constants of the original are loaded bit-exact (initialization) so the float results match.
  - The integer 'Sun' property (script interface, struct key 'Sun') carries an object reference as a 32-bit integer
    like the original. }

interface

uses Classes, SysUtils, OSWScene, OSWPersistentClasses, OSWVectorTypes, OSWMisc, OSWTexture, OSWCadencer,
  OSWCollection, OSWSerializer, OSWState;

type
  EOSWAtmosphereException = class(Exception);

  TOSWAtmosphereBlendingMode = (abmOneMinusDstColor, abmOneMinusSrcAlpha);

  TSingleDynArray = array of Single;
  TVectorBuf = array[0..MaxInt shr 5] of TVector;
  PVectorBuf = ^TVectorBuf;

  { VMT 0x7FE5BC, size 0xD8 }
  TOSWCustomAtmosphere = class(TOSWBaseSceneObject)
  public
    FCosCache: TSingleDynArray;                  { A0 }
    FSinCache: TSingleDynArray;                  { A4 }
    FVertices: PVectorBuf;                       { A8 }
    FColors: PVectorBuf;                         { AC }
    FSlices: Integer;                            { B0 }
    FBlendingMode: TOSWAtmosphereBlendingMode;   { B4 }
    FPlanetRadius: Single;                       { B8 }
    FAtmosphereRadius: Single;                   { BC }
    FOpacity: Single;                            { C0 }
    FLowAtmColor: TOSWColor;                     { C4 }
    FHighAtmColor: TOSWColor;                    { C8 }
    FSun: TOSWBaseSceneObject;                   { CC }
    FOwn: TOSWBaseSceneObject;                   { D0 }
    FAlpha: Single;                              { D4 owner alpha blend while the effect renders, else 1 }
  protected
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;   { 0x7FF9A8 }
    procedure SetSun(const Value: TOSWBaseSceneObject);                               { 0x7FF930 }
    procedure SetOwn(const Value: TOSWBaseSceneObject);                               { 0x7FF960 }
    procedure SetAtmosphereRadius(const Value: Single);                               { 0x7FF9E8 }
    procedure SetPlanetRadius(const Value: Single);                                   { 0x7FFA28 }
    procedure SetSlices(const Value: Integer);                                        { 0x7FFB50 }
    procedure SetHighAtmColor(const AValue: TOSWColor);                               { 0x7FFC3C }
    procedure SetLowAtmColor(const AValue: TOSWColor);                                { 0x7FFC48 }
    function IsStoredAtmosphereRadius: Boolean;                                       { 0x7FFA9C }
    function IsStoredOpacity: Boolean;                                                { 0x7FFAD8 }
    function IsStoredPlanetRadius: Boolean;                                           { 0x7FFB14 }
    function IsStoredHighAtmColor: Boolean;                                           { 0x7FFC54 }
    function IsStoredLowAtmColor: Boolean;                                            { 0x7FFC88 }
  public
    constructor Create(AOwner: TComponent); override;                                 { 0x7FEECC }
    destructor Destroy; override;                                                     { 0x7FEFCC }
    procedure Assign(Source: TPersistent); override;                                  { 0x7FF8E4 }
    function Sub_004CA690: TVector; override;                                         { 0x7FF990 AxisAlignedDimensionsUnscaled }
    procedure Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override; { 0x7FF2E0 DoRender }
    procedure Sub_007FEE5C(const Value: Single);                                      { 'OptimalAtmosphere' }
    procedure Sub_007FEE94(const Value: Single);                                      { 'OptimalAtmosphere2' }
    procedure Sub_007FF81C;                                                           { toggle the blending mode }
    procedure Sub_007FF838(Source: TPersistent);                                      { copy the parameters (no sun/own) }
    procedure Sub_007FFA68(States: TOSWStateCache);                                   { blending setup }
    property Sun: TOSWBaseSceneObject read FSun write SetSun;
    property Own: TOSWBaseSceneObject read FOwn write SetOwn;
    property Slices: Integer read FSlices write SetSlices default 60;
    property Opacity: Single read FOpacity write FOpacity;
    property AtmosphereRadius: Single read FAtmosphereRadius write SetAtmosphereRadius;
    property PlanetRadius: Single read FPlanetRadius write SetPlanetRadius;
    property LowAtmColor: TOSWColor read FLowAtmColor write SetLowAtmColor;
    property HighAtmColor: TOSWColor read FHighAtmColor write SetHighAtmColor;
    property BlendingMode: TOSWAtmosphereBlendingMode read FBlendingMode write FBlendingMode default abmOneMinusSrcAlpha;
  end;

  { VMT 0x7FE71C }
  TOSWAtmosphere = class(TOSWCustomAtmosphere)
  published
    property Sun;
    property Own;
    property Slices;
    property Opacity stored IsStoredOpacity;
    property AtmosphereRadius stored IsStoredAtmosphereRadius;
    property PlanetRadius stored IsStoredPlanetRadius;
    property LowAtmColor stored IsStoredLowAtmColor;
    property HighAtmColor stored IsStoredHighAtmColor;
    property BlendingMode;
    property Position;
    property ObjectsSorting;
    property ShowAxes;
    property Visible;
    property OnProgress;
    property Behaviours;
    property Effects;
  end;

  TOSWAtmosphereFXManager = class;
  TOSWBAtmosphereFX = class;

  { VMT 0x7FED20, size 0xA4 }
  TOSWAtmosphereFXRenderer = class(TOSWBaseSceneObject)
  private
    FManagerList: TPersistentObjectList;         { A0 }
  protected
    procedure RegisterManager(Manager: TOSWAtmosphereFXManager);                      { 0x801590 }
    procedure UnRegisterManager(Manager: TOSWAtmosphereFXManager);                    { 0x8015B8 }
    procedure UnRegisterAll;                                                          { 0x8015C4 }
  public
    constructor Create(AOwner: TComponent); override;                                 { 0x8015F0 }
    destructor Destroy; override;                                                     { 0x801648 }
    procedure Sub_004C9A0C(var rci: TRenderContextInfo); override;                    { 0x801680 BuildList }
    procedure Sub_00801590(Manager: TOSWAtmosphereFXManager); inline;
    procedure Sub_008015B8(Manager: TOSWAtmosphereFXManager); inline;
    procedure Sub_008015C4; inline;
  end;

  { VMT 0x7FEA98, size 0x40 }
  TOSWAtmosphereFXManager = class(TOSWCadenceAbleComponent)
  private
    FClients: TList;                             { 30 }
    FCadencer: TOSWCadencer;                     { 34 }
    FRenderer: TOSWAtmosphereFXRenderer;         { 38 }
    FManagerName: String;                        { 3C }
    procedure SetCadencer(Value: TOSWCadencer);                                       { 0x7FFD60 }
    procedure SetRenderer(Value: TOSWAtmosphereFXRenderer);                           { 0x7FFCC4 }
  protected
    procedure RegisterClient(Client: TOSWBAtmosphereFX);                              { 0x7FFCF0 }
    procedure UnRegisterClient(Client: TOSWBAtmosphereFX);                            { 0x7FFD18 }
    procedure UnRegisterAll;                                                          { 0x7FFD2C }
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;  { 0x7FFD8C }
  public
    constructor Create(AOwner: TComponent); override;                                 { 0x7FFDC8 }
    destructor Destroy; override;                                                     { 0x7FFE28 }
    procedure Assign(Source: TPersistent); override;                                  { 0x7FFE78 }
    procedure Sub_00890850(const ProgressTime: TProgressTimes); override;             { 0x7FFEB8 DoProgress (empty) }
    function Sub_007FFEBC(Value: TObject): Boolean;                                   { Value <> nil }
    function Sub_007FFEC8(Value: TObject): Boolean;                                   { Value <> nil }
    procedure dep_007FFD60(Value: TOSWCadencer); inline;
    procedure dep_007FFCC4(Value: TOSWAtmosphereFXRenderer); inline;
  published
    property Cadencer: TOSWCadencer read FCadencer write SetCadencer;
    property Renderer: TOSWAtmosphereFXRenderer read FRenderer write SetRenderer;
    property ManagerName: String read FManagerName write FManagerName;
  end;

  { VMT 0x7FEBE8, size 0x1C }
  TOSWBAtmosphereFX = class(TOSWObjectPostEffect)
  private
    FManager: TOSWAtmosphereFXManager;           { 10 }
    FAtmosphere: TOSWAtmosphere;                 { 14 }
    FUnscale: Boolean;                           { 18 }
    FUnrotate: Boolean;                          { 19 }
    FUnposition: Boolean;                        { 1A }
  protected
    procedure SetManager(Value: TOSWAtmosphereFXManager);                             { 0x800278 }
  public
    constructor Create(AOwner: TOSWCollection); override;                             { 0x8002A0 }
    destructor Destroy; override;                                                     { 0x80033C }
    procedure Assign(Source: TPersistent); override;                                  { 0x8003B0 }
    procedure Sub_00800374(Source: TPersistent);                                      { copy the parameters }
    procedure WriteToFiler(Writer: TWriter); override;                                { 0x7FFED4 }
    procedure ReadFromFiler(Reader: TReader); override;                               { 0x800070 }
    class function FriendlyName: AnsiString; override;                                { 0x800404 }
    class function FriendlyDescription: AnsiString; override;                         { 0x800430 }
    procedure Sub_004CC5F8(const ProgressTime: TProgressTimes); override;             { 0x8003E8 DoProgress }
    procedure Sub_004CC784(const AName: AnsiString; Value: Boolean); override;        { 0x80045C }
    procedure Sub_004CC790(const AName: AnsiString; Value: Integer); override;        { 0x80050C }
    procedure Sub_004CC788(const AName: AnsiString; Value: Single); override;         { 0x80057C }
    procedure Sub_004CC794(const AName: AnsiString; const Value: AnsiString); override; { 0x800698 }
    procedure Sub_004CC7BC(const AName: AnsiString; X, Y, Z, W: Single); override;    { 0x800764 }
    procedure Sub_004CC7C4(const AName: AnsiString; X, Y, Z: Single); override;       { 0x8007F8 }
    function Sub_004CC728(const AName: AnsiString): Boolean; override;                { 0x800840 }
    function Sub_004CC738(const AName: AnsiString): Integer; override;                { 0x8008EC }
    function Sub_004CC72C(const AName: AnsiString): Single; override;                 { 0x80094C }
    function Sub_004CC73C(const AName: AnsiString): AnsiString; override;             { 0x800A00 }
    procedure Sub_004CC748(const AName: AnsiString; var X, Y, Z, W: Single); override; { 0x800A58 }
    procedure Sub_004CC768(const AName: AnsiString; var X, Y, Z: Single); override;   { 0x800B2C }
    function Sub_004CC5FC(Node: TOSWParserStruct): Boolean; override;                 { 0x800B94 LoadFromStruct }
    function Sub_004CC670(Node: TOSWParserStruct): Boolean; override;                 { 0x801100 SaveToStruct }
    procedure Sub_004CCB4C(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo); override; { 0x80150C Render }
    procedure Sub_004CCB54(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo); override; { 0x80156C PostRender }
    property Atmosphere: TOSWAtmosphere read FAtmosphere;
  published
    property Manager: TOSWAtmosphereFXManager read FManager write SetManager;
    property Unscale: Boolean read FUnscale write FUnscale;
    property Unrotate: Boolean read FUnrotate write FUnrotate;
    property Unposition: Boolean read FUnposition write FUnposition;
  end;

const
  { 0x8FA624: the names of the blending modes (struct/script text) }
  cAtmosphereBlendingModeNames: array[TOSWAtmosphereBlendingMode] of AnsiString =
    ('abmOneMinusDstColor', 'abmOneMinusSrcAlpha');
  { 0x8FA62C: 1/N for N = 2..20 }
  cIntDivTable: array[2..20] of Single = (1 / 2, 1 / 3, 1 / 4, 1 / 5, 1 / 6, 1 / 7, 1 / 8, 1 / 9, 1 / 10, 1 / 11,
    1 / 12, 1 / 13, 1 / 14, 1 / 15, 1 / 16, 1 / 17, 1 / 18, 1 / 19, 1 / 20);

function GetOrCreateAtmosphereFX(Effects: TOSWObjectEffects; const Name: AnsiString = ''): TOSWBAtmosphereFX; overload;
function GetOrCreateAtmosphereFX(Obj: TOSWBaseSceneObject; const Name: AnsiString = ''): TOSWBAtmosphereFX; overload;
function GetAtmosphereFX(Obj: TOSWBaseSceneObject; const Name: AnsiString = ''): TOSWBAtmosphereFX;

function Sub_008017A8(Effects: TOSWObjectEffects; const Name: AnsiString): TOSWBAtmosphereFX;
function Sub_00801834(Obj: TOSWBaseSceneObject; const Name: AnsiString): TOSWBAtmosphereFX;
function Sub_0080184C(Obj: TOSWBaseSceneObject; const Name: AnsiString): TOSWBAtmosphereFX;

implementation

uses OSWOpenGL, OSWGeometry, XParticleFX, XGameObject, XProject, XPlayer, XSpacePartition;

type
  TExtBytes = array[0..9] of Byte;

const
  cTransparent: TVector = (0, 0, 0, 0);         { 0x8F58BC clrTransparent }
  cNullHmgPoint: TVector = (0, 0, 0, 1);        { 0x8F4B34 }

  B007: TExtBytes = ($29, $5C, $8F, $C2, $F5, $28, $5C, $8F, $FB, $3F);     { 0.07 }
  B1div11: TExtBytes = ($2E, $BA, $E8, $A2, $8B, $2E, $BA, $E8, $FE, $3F); { 1/1.1 }
  B01: TExtBytes = ($CD, $CC, $CC, $CC, $CC, $CC, $CC, $CC, $FB, $3F);     { 0.1 }
  B02: TExtBytes = ($CD, $CC, $CC, $CC, $CC, $CC, $CC, $CC, $FC, $3F);     { 0.2 }
  B51: TExtBytes = ($33, $33, $33, $33, $33, $33, $33, $A3, $01, $40);     { 5.1 }
  B1div69: TExtBytes = ($7E, $46, $89, $9F, $51, $E2, $67, $94, $FC, $3F); { 1/6.9 }
  B101: TExtBytes = ($AE, $47, $E1, $7A, $14, $AE, $47, $81, $FF, $3F);    { 1.01 }
  B355: TExtBytes = ($33, $33, $33, $33, $33, $33, $33, $E3, $00, $40);    { 3.55 }
  B21: TExtBytes = ($66, $66, $66, $66, $66, $66, $66, $86, $00, $40);     { 2.1 }
  B3395: TExtBytes = ($AE, $47, $E1, $7A, $14, $AE, $47, $D9, $00, $40);   { 3.395 }
  B00001: TExtBytes = ($2C, $65, $19, $E2, $58, $17, $B7, $D1, $F1, $3F);  { 0.0001 }

var
  cX007, cX1div11, cX01, cX02, cX51, cX1div69, cX101, cX355, cX21, cX3395, cX00001: Extended;

procedure SetExt(var X: Extended; const B: TExtBytes; const Fallback: Double);
begin
  if SizeOf(Extended) = 10 then Move(B, X, 10) else X := Fallback;
end;

{ ---------------------------------------------------------------------------------------------------------- }
{ unit routines                                                                                             }
{ ---------------------------------------------------------------------------------------------------------- }

{ 0x8017A8 }
function GetOrCreateAtmosphereFX(Effects: TOSWObjectEffects; const Name: AnsiString): TOSWBAtmosphereFX;
var
  I: Integer;
begin
  if Name = '' then
  begin
    I := Effects.IndexOfClass(TOSWBAtmosphereFX);
    if I >= 0 then
      Result := TOSWBAtmosphereFX(Effects.Sub_004CCCA0(I))
    else
      Result := TOSWBAtmosphereFX.Create(Effects);
  end
  else
  begin
    I := Effects.IndexOfNameAndClass(Name, TOSWBAtmosphereFX);
    if I >= 0 then
      Result := Effects.Sub_004CCCA0(I) as TOSWBAtmosphereFX
    else
    begin
      Result := TOSWBAtmosphereFX.Create(Effects);
      Result.Name := Name;
    end;
  end;
end;

{ 0x801834 }
function GetOrCreateAtmosphereFX(Obj: TOSWBaseSceneObject; const Name: AnsiString): TOSWBAtmosphereFX;
begin
  Result := GetOrCreateAtmosphereFX(Obj.Effects, Name);
end;

{ 0x80184C }
function GetAtmosphereFX(Obj: TOSWBaseSceneObject; const Name: AnsiString): TOSWBAtmosphereFX;
var
  I: Integer;
begin
  if Name = '' then
  begin
    I := Obj.Effects.IndexOfClass(TOSWBAtmosphereFX);
    if I >= 0 then
      Result := TOSWBAtmosphereFX(Obj.Effects.Sub_004CCCA0(I))
    else
      Result := nil;
  end
  else
  begin
    I := Obj.Effects.IndexOfNameAndClass(Name, TOSWBAtmosphereFX);
    if I >= 0 then
      Result := Obj.Effects.Sub_004CCCA0(I) as TOSWBAtmosphereFX
    else
      Result := nil;
  end;
end;

function Sub_008017A8(Effects: TOSWObjectEffects; const Name: AnsiString): TOSWBAtmosphereFX;
begin
  Result := GetOrCreateAtmosphereFX(Effects, Name);
end;

function Sub_00801834(Obj: TOSWBaseSceneObject; const Name: AnsiString): TOSWBAtmosphereFX;
begin
  Result := GetOrCreateAtmosphereFX(Obj, Name);
end;

function Sub_0080184C(Obj: TOSWBaseSceneObject; const Name: AnsiString): TOSWBAtmosphereFX;
begin
  Result := GetAtmosphereFX(Obj, Name);
end;

{ ---------------------------------------------------------------------------------------------------------- }
{ TOSWCustomAtmosphere                                                                                      }
{ ---------------------------------------------------------------------------------------------------------- }

{ 0x7FEECC }
constructor TOSWCustomAtmosphere.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FLowAtmColor := TOSWColor.Create(Self);
  FHighAtmColor := TOSWColor.Create(Self);
  FOpacity := 2.1;
  SetSlices(60);
  FAtmosphereRadius := 3.55;
  FPlanetRadius := 3.395;
  FLowAtmColor.Sub_004E9A90(Sub_004A21E8(1, 1, 1, 1));
  FHighAtmColor.Sub_004E9A90(Sub_004A21E8(0, 0, 1, 1));
  FBlendingMode := abmOneMinusSrcAlpha;
  FSun := nil;
  FOwn := nil;
  FAlpha := 1;
end;

{ 0x7FEFCC }
destructor TOSWCustomAtmosphere.Destroy;
begin
  FLowAtmColor.Free;
  FHighAtmColor.Free;
  FreeMem(FVertices);
  FreeMem(FColors);
  inherited Destroy;
end;

{ 0x7FEE5C }
procedure TOSWCustomAtmosphere.Sub_007FEE5C(const Value: Single);
begin
  FAtmosphereRadius := Value + 0.25;
  FPlanetRadius := Value - cX007;
end;

{ 0x7FEE94 }
procedure TOSWCustomAtmosphere.Sub_007FEE94(const Value: Single);
begin
  FAtmosphereRadius := Value / 15 + Value;
  FPlanetRadius := Value - Value / 50;
end;

{ 0x7FF2E0, with the nested routines 0x7FF020 (AtmosphereColor) and 0x7FF218 (ComputeColor) }
procedure TOSWCustomAtmosphere.Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean);
var
  InvAtmosphereHeight: Single;
  LightingVector, EyePos: TVector;

  { 0x7FF020 }
  procedure AtmosphereColor(const RayStart, RayEnd: TVector; var Result: TVector);
  var
    I, N: Integer;
    AtmPoint, Normal, AltColor: TVector;
    Alt, RayLength, Contrib, Decay, Intensity, DivN: Single;
  begin
    Result := cTransparent;
    RayLength := Sub_004A3930(RayStart, RayEnd);
    N := Sub_004A6A5C(3 * RayLength * InvAtmosphereHeight) + 2;
    if N > 10 then N := 10;
    DivN := cIntDivTable[N];
    Contrib := RayLength * DivN * FOpacity;
    Decay := 1 - Contrib * 0.5;
    Contrib := cX1div11 * Contrib;
    for I := N - 1 downto 0 do
    begin
      Sub_004A2DF4(RayStart, RayEnd, AtmPoint, I * DivN);
      Normal := Sub_004A34A0(AtmPoint);
      Intensity := Sub_004A29E8(Normal, LightingVector) + cX01;
      if PInteger(@Intensity)^ > 0 then
      begin
        Intensity := Intensity * Contrib;
        Alt := (Sub_004A3224(AtmPoint) - FPlanetRadius) * InvAtmosphereHeight;
        Sub_004A2DF4(FLowAtmColor.FColor, FHighAtmColor.FColor, AltColor, Alt);
        Result[0] := Result[0] * Decay + AltColor[0] * Intensity;
        Result[1] := Result[1] * Decay + AltColor[1] * Intensity;
        Result[2] := Result[2] * Decay + AltColor[2] * Intensity;
      end
      else
      begin
        Result[0] := Result[0] * Decay;
        Result[1] := Result[1] * Decay;
        Result[2] := Result[2] * Decay;
      end;
    end;
    Result[3] := N * Contrib * FOpacity * cX01 * FAlpha;
  end;

  { 0x7FF218: the ray end point becomes the first atmosphere intersection }
  procedure ComputeColor(var RayDest: TVector; MayHitGround: Boolean; var Result: TVector);
  var
    AI1, AI2, PI1, PI2, RayVector, C: TVector;
  begin
    RayVector := Sub_004A34A0(Sub_004A257C(RayDest, EyePos));
    if Sub_004A76EC(EyePos, RayVector, cNullHmgPoint, FAtmosphereRadius, AI1, AI2) > 1 then
    begin
      if MayHitGround and (Sub_004A76EC(EyePos, RayVector, cNullHmgPoint, FPlanetRadius, PI1, PI2) > 0) then
        AtmosphereColor(AI1, PI1, C)
      else
        AtmosphereColor(AI1, AI2, C);
      Result := C;
      RayDest := AI1;
    end
    else
      Result := cTransparent;
  end;

var
  Radius: Single;
  SunPos, DiskNormal, DiskRight, DiskUp, Tmp: TVector;
  SavedDepthMask, SavedLighting, SavedBlend: Boolean;
  States: TOSWStateCache;
  I, J, K, Off, Other: Integer;
begin
  if (FSun <> nil) and (FAtmosphereRadius > FPlanetRadius) then
  begin
    if (FParent = nil) and (FOwn <> nil) then
    begin
      SunPos := Sub_004A257C(FSun.Sub_004CA428, FOwn.Sub_004CA428);
      EyePos := Sub_004A257C(rci.cameraPosition, FOwn.Sub_004CA428);
    end
    else
    begin
      SunPos := Sub_004A257C(FSun.Sub_004CA428, Sub_004CA428);
      EyePos := Sub_004A257C(rci.cameraPosition, Sub_004CA428);
    end;
    DiskNormal := Sub_004A357C(EyePos);
    Sub_004A3418(DiskNormal);
    DiskRight := Sub_004A2A94(rci.cameraUp, DiskNormal);
    Sub_004A3418(DiskRight);
    DiskUp := Sub_004A2A94(DiskNormal, DiskRight);
    Sub_004A3418(DiskUp);
    InvAtmosphereHeight := 1 / (FAtmosphereRadius - FPlanetRadius);
    LightingVector := Sub_004A34A0(SunPos);
    States := TOSWStateCache(rci.GLStates);
    SavedDepthMask := States.DepthWriteMask;
    SavedLighting := stLighting in States.States;
    SavedBlend := stBlend in States.States;
    States.Sub_0088FAF8(False);
    States.Sub_0088F148(stLighting);
    States.Sub_0088F0F0(stBlend);
    Sub_007FFA68(States);
    for I := 0 to 13 do
    begin
      if I < 5 then
        Radius := Sqrt(I * cX02) * FPlanetRadius
      else
        Radius := (FAtmosphereRadius - FPlanetRadius) * (I - cX51) * cX1div69 + FPlanetRadius;
      Radius := Sub_004A7B80(Sub_004A3224(EyePos), Radius);
      Off := (I and 1) * (FSlices + 1);
      Other := (FSlices + 1) - Off;
      for J := 0 to FSlices do
      begin
        Sub_004A28D4(DiskRight, DiskUp, FCosCache[J] * Radius, FSinCache[J] * Radius, FVertices^[J + Off]);
        if I < 13 then
        begin
          ComputeColor(FVertices^[J + Off], I <= 7, Tmp);
          FColors^[J + Off] := Tmp;
        end;
        if I = 0 then Break;
      end;
      if I > 1 then
      begin
        if I = 13 then
        begin
          glBegin(GL_QUAD_STRIP);
          for J := FSlices downto 0 do
          begin
            glColor4fv(PGLfloat(@FColors^[Other + J]));
            glVertex3fv(PGLfloat(@FVertices^[Other + J]));
            glColor4fv(PGLfloat(@cTransparent));
            glVertex3fv(PGLfloat(@FVertices^[J + Off]));
          end;
          glEnd;
        end
        else
        begin
          glBegin(GL_QUAD_STRIP);
          for J := FSlices downto 0 do
          begin
            glColor4fv(PGLfloat(@FColors^[Other + J]));
            glVertex3fv(PGLfloat(@FVertices^[Other + J]));
            glColor4fv(PGLfloat(@FColors^[J + Off]));
            glVertex3fv(PGLfloat(@FVertices^[J + Off]));
          end;
          glEnd;
        end;
      end
      else if I = 1 then
      begin
        glBegin(GL_TRIANGLE_FAN);
        glColor4fv(PGLfloat(@FColors^[Other]));
        glVertex3fv(PGLfloat(@FVertices^[Other]));
        for K := FSlices + Off downto Off do
        begin
          glColor4fv(PGLfloat(@FColors^[K]));
          glVertex3fv(PGLfloat(@FVertices^[K]));
        end;
        glEnd;
      end;
    end;
    if not SavedBlend then States.Sub_0088F148(stBlend);
    if SavedLighting then States.Sub_0088F0F0(stLighting);
    States.Sub_0088FAF8(SavedDepthMask);
  end;
  inherited Sub_004CBF58(rci, ARenderSelf, ARenderChildren);
end;

{ 0x7FF81C }
procedure TOSWCustomAtmosphere.Sub_007FF81C;
begin
  if FBlendingMode = abmOneMinusSrcAlpha then FBlendingMode := abmOneMinusDstColor
  else FBlendingMode := abmOneMinusSrcAlpha;
end;

{ 0x7FF838 }
procedure TOSWCustomAtmosphere.Sub_007FF838(Source: TPersistent);
var
  S: TOSWCustomAtmosphere;
  M: TMatrix;
begin
  if Source is TOSWCustomAtmosphere then
  begin
    S := TOSWCustomAtmosphere(Source);
    SetSlices(S.FSlices);
    FOpacity := S.FOpacity;
    FAtmosphereRadius := S.FAtmosphereRadius;
    FPlanetRadius := S.FPlanetRadius;
    FLowAtmColor.Sub_004E9A90(S.FLowAtmColor.FColor);
    FHighAtmColor.Sub_004E9A90(S.FHighAtmColor.FColor);
    FBlendingMode := S.FBlendingMode;
    M := S.Sub_004CC268;
    Sub_004CC298(M);
    SetVisible(S.FVisible);
  end;
end;

{ 0x7FF8E4 }
procedure TOSWCustomAtmosphere.Assign(Source: TPersistent);
begin
  if Source is TOSWCustomAtmosphere then
  begin
    Sub_007FF838(Source);
    SetSun(TOSWCustomAtmosphere(Source).FSun);
    SetOwn(TOSWCustomAtmosphere(Source).FOwn);
  end;
  inherited Assign(Source);
end;

{ 0x7FF930 }
procedure TOSWCustomAtmosphere.SetSun(const Value: TOSWBaseSceneObject);
begin
  if FSun <> nil then Sub_00890844(FSun, Self);
  FSun := Value;
  if FSun <> nil then FSun.FreeNotification(Self);
end;

{ 0x7FF960 }
procedure TOSWCustomAtmosphere.SetOwn(const Value: TOSWBaseSceneObject);
begin
  if FOwn <> nil then Sub_00890844(FOwn, Self);
  FOwn := Value;
  if FOwn <> nil then FOwn.FreeNotification(Self);
end;

{ 0x7FF990 }
function TOSWCustomAtmosphere.Sub_004CA690: TVector;
begin
  Result[0] := FAtmosphereRadius;
  Result[1] := Result[0];
  Result[2] := Result[0];
  Result[3] := 0;
end;

{ 0x7FF9A8: calls the cadence-able component's handler directly, as the original }
procedure TOSWCustomAtmosphere.Notification(AComponent: TComponent; Operation: TOperation);
begin
  inherited Notification(AComponent, Operation);
  if Operation = opRemove then
  begin
    if AComponent = FSun then FSun := nil
    else if AComponent = FOwn then FOwn := nil;
  end;
end;

{ 0x7FF9E8 }
procedure TOSWCustomAtmosphere.SetAtmosphereRadius(const Value: Single);
begin
  FAtmosphereRadius := Value;
  if Value <= FPlanetRadius then FPlanetRadius := FAtmosphereRadius / cX101;
end;

{ 0x7FFA28 }
procedure TOSWCustomAtmosphere.SetPlanetRadius(const Value: Single);
begin
  FPlanetRadius := Value;
  if Value >= FAtmosphereRadius then FAtmosphereRadius := FPlanetRadius * cX101;
end;

{ 0x7FFA68 }
procedure TOSWCustomAtmosphere.Sub_007FFA68(States: TOSWStateCache);
begin
  case FBlendingMode of
    abmOneMinusDstColor: States.Sub_0088FB78(bfDstAlpha, bfOneMinusDstColor);
    abmOneMinusSrcAlpha: States.Sub_0088FB78(bfDstAlpha, bfOneMinusSrcAlpha);
  end;
  States.Sub_0088F0F0(stAlphaTest);
end;

{ 0x7FFA9C }
function TOSWCustomAtmosphere.IsStoredAtmosphereRadius: Boolean;
begin
  Result := Abs(FAtmosphereRadius - cX355) > cX00001;
end;

{ 0x7FFAD8 }
function TOSWCustomAtmosphere.IsStoredOpacity: Boolean;
begin
  Result := Abs(FOpacity - cX21) > cX00001;
end;

{ 0x7FFB14 }
function TOSWCustomAtmosphere.IsStoredPlanetRadius: Boolean;
begin
  Result := Abs(FPlanetRadius - cX3395) > cX00001;
end;

{ 0x7FFB50: the vertex and colour buffers of a previous slice count are not freed (as in the original) }
procedure TOSWCustomAtmosphere.SetSlices(const Value: Integer);
begin
  if Value > 0 then
  begin
    FSlices := Value;
    SetLength(FCosCache, FSlices + 1);
    SetLength(FSinCache, FSlices + 1);
    Sub_004A665C(FSinCache, FCosCache, 0, 360);
    GetMem(FVertices, (FSlices + 1) * 2 * 16);
    GetMem(FColors, (FSlices + 1) * 2 * 16);
  end
  else
    raise EOSWAtmosphereException.Create('Slices must be more than0!');
end;

{ 0x7FFC3C }
procedure TOSWCustomAtmosphere.SetHighAtmColor(const AValue: TOSWColor);
begin
  FHighAtmColor.Assign(AValue);
end;

{ 0x7FFC48 }
procedure TOSWCustomAtmosphere.SetLowAtmColor(const AValue: TOSWColor);
begin
  FLowAtmColor.Assign(AValue);
end;

{ 0x7FFC54 }
function TOSWCustomAtmosphere.IsStoredHighAtmColor: Boolean;
begin
  Result := not Sub_004A3830(FHighAtmColor.FColor, Sub_004A21E8(0, 0, 1, 1));
end;

{ 0x7FFC88 }
function TOSWCustomAtmosphere.IsStoredLowAtmColor: Boolean;
begin
  Result := not Sub_004A3830(FLowAtmColor.FColor, Sub_004A21E8(1, 1, 1, 1));
end;

{ ---------------------------------------------------------------------------------------------------------- }
{ TOSWAtmosphereFXManager                                                                                   }
{ ---------------------------------------------------------------------------------------------------------- }

{ 0x7FFDC8 }
constructor TOSWAtmosphereFXManager.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FClients := TList.Create;
  Sub_0089072C(Self);
  FCadencer := nil;
  FRenderer := nil;
  FManagerName := '';
end;

{ 0x7FFE28 }
destructor TOSWAtmosphereFXManager.Destroy;
begin
  SetCadencer(nil);
  SetRenderer(nil);
  UnRegisterAll;
  Sub_00890768(Self);
  FClients.Free;
  inherited Destroy;
end;

{ 0x7FFE78: no inherited call }
procedure TOSWAtmosphereFXManager.Assign(Source: TPersistent);
begin
  if Source is TOSWAtmosphereFXManager then
  begin
    SetCadencer(TOSWAtmosphereFXManager(Source).FCadencer);
    SetRenderer(TOSWAtmosphereFXManager(Source).FRenderer);
    FManagerName := TOSWAtmosphereFXManager(Source).FManagerName;
  end;
end;

{ 0x7FFCC4 }
procedure TOSWAtmosphereFXManager.SetRenderer(Value: TOSWAtmosphereFXRenderer);
begin
  if FRenderer <> Value then
  begin
    if FRenderer <> nil then FRenderer.UnRegisterManager(Self);
    FRenderer := Value;
    if FRenderer <> nil then FRenderer.RegisterManager(Self);
  end;
end;

{ 0x7FFCF0 }
procedure TOSWAtmosphereFXManager.RegisterClient(Client: TOSWBAtmosphereFX);
begin
  if Client = nil then Exit;
  if FClients.IndexOf(Client) >= 0 then Exit;
  FClients.Add(Client);
  Client.FManager := Self;
end;

{ 0x7FFD18 }
procedure TOSWAtmosphereFXManager.UnRegisterClient(Client: TOSWBAtmosphereFX);
begin
  if Client = nil then Exit;
  Client.FManager := nil;
  FClients.Remove(Client);
end;

{ 0x7FFD2C }
procedure TOSWAtmosphereFXManager.UnRegisterAll;
var
  I: Integer;
begin
  for I := 0 to FClients.Count - 1 do
    TOSWBAtmosphereFX(FClients[I]).FManager := nil;
  FClients.Clear;
end;

{ 0x7FFD60 }
procedure TOSWAtmosphereFXManager.SetCadencer(Value: TOSWCadencer);
begin
  if FCadencer <> Value then
  begin
    if FCadencer <> nil then FCadencer.Sub_0050ABEC(Self);
    FCadencer := Value;
    if FCadencer <> nil then FCadencer.Sub_0050ABAC(Self);
  end;
end;

{ 0x7FFD8C }
procedure TOSWAtmosphereFXManager.Notification(AComponent: TComponent; Operation: TOperation);
begin
  if Operation = opRemove then
  begin
    if AComponent = FCadencer then SetCadencer(nil)
    else if AComponent = FRenderer then SetRenderer(nil);
  end;
  inherited Notification(AComponent, Operation);
end;

{ 0x7FFEB8 }
procedure TOSWAtmosphereFXManager.Sub_00890850(const ProgressTime: TProgressTimes);
begin
end;

{ 0x7FFEBC }
function TOSWAtmosphereFXManager.Sub_007FFEBC(Value: TObject): Boolean;
begin
  Result := Value <> nil;
end;

{ 0x7FFEC8 }
function TOSWAtmosphereFXManager.Sub_007FFEC8(Value: TObject): Boolean;
begin
  Result := Value <> nil;
end;

procedure TOSWAtmosphereFXManager.dep_007FFD60(Value: TOSWCadencer);
begin
  SetCadencer(Value);
end;

procedure TOSWAtmosphereFXManager.dep_007FFCC4(Value: TOSWAtmosphereFXRenderer);
begin
  SetRenderer(Value);
end;

{ ---------------------------------------------------------------------------------------------------------- }
{ TOSWBAtmosphereFX                                                                                         }
{ ---------------------------------------------------------------------------------------------------------- }

{ 0x8002A0 }
constructor TOSWBAtmosphereFX.Create(AOwner: TOSWCollection);
var
  Owner: TOSWBaseSceneObject;
begin
  inherited Create(AOwner);
  FManager := nil;
  FAtmosphere := TOSWAtmosphere.Create(nil);
  Owner := Sub_004CC5C8;
  if Owner <> nil then
  begin
    if Owner.FScene <> nil then
      FAtmosphere.SetSun(Owner.FScene.Sub_004D0890);
    FAtmosphere.SetOwn(Sub_004CC5C8);
  end;
  FUnscale := True;
  FUnrotate := False;
  FUnposition := False;
end;

{ 0x80033C }
destructor TOSWBAtmosphereFX.Destroy;
begin
  SetManager(nil);
  FAtmosphere.Free;
  inherited Destroy;
end;

{ 0x800278 }
procedure TOSWBAtmosphereFX.SetManager(Value: TOSWAtmosphereFXManager);
begin
  if FManager = Value then Exit;
  if FManager <> nil then FManager.UnRegisterClient(Self);
  if Value <> nil then Value.RegisterClient(Self);
end;

{ 0x800374 }
procedure TOSWBAtmosphereFX.Sub_00800374(Source: TPersistent);
begin
  if Source is TOSWBAtmosphereFX then
  begin
    FAtmosphere.Sub_007FF838(TOSWBAtmosphereFX(Source).FAtmosphere);
    FUnscale := TOSWBAtmosphereFX(Source).FUnscale;
    FUnrotate := TOSWBAtmosphereFX(Source).FUnrotate;
    FUnposition := TOSWBAtmosphereFX(Source).FUnposition;
  end;
end;

{ 0x8003B0 }
procedure TOSWBAtmosphereFX.Assign(Source: TPersistent);
begin
  if Source is TOSWBAtmosphereFX then
  begin
    SetManager(TOSWBAtmosphereFX(Source).FManager);
    Sub_00800374(Source);
  end;
  inherited Assign(Source);
end;

{ The particle library item named LibManagerName becomes the manager when it is an atmosphere manager (0x800070,
  0x800B94). }
procedure AttachToLibManager(FX: TOSWBAtmosphereFX; const LibManagerName: AnsiString);
var
  Item: TXPFXItem;
begin
  if (LibManagerName <> '') and (FX.Sub_004CC5C8 <> nil) and (G008F4D4C <> nil) then
  begin
    Item := G008F4D4C.Sub_0076046C(LibManagerName);
    if (Item <> nil) and (Item.Manager <> nil) and (TObject(Item.Manager) <> FX.FManager) and
      (Item.GetPFXType = pfxAtmosphere) then
      FX.SetManager(TOSWAtmosphereFXManager(Item.Manager));
  end;
end;

{ The sun of a game object's atmosphere: by unique id, else by player and custom name (0x800070, 0x800B94). }
procedure AttachSun(FX: TOSWBAtmosphereFX; UID: Integer; const PlayerName, CustomName: AnsiString);
begin
  if (FX.Sub_004CC5C8 <> nil) and (FX.Sub_004CC5C8 is TXGameObject) then
  begin
    if UID > 0 then
      FX.FAtmosphere.SetSun(TOSWBaseSceneObject(GProject.GetSpacePartition.Sub_00828528(UID)))
    else if CustomName <> '' then
      FX.FAtmosphere.SetSun(GProject.Players.Sub_0078F998(PlayerName, CustomName))
    else
      FX.FAtmosphere.SetSun(nil);
  end
  else
    FX.FAtmosphere.SetSun(nil);
end;

{ 0x7FFED4 }
procedure TOSWBAtmosphereFX.WriteToFiler(Writer: TWriter);
var
  Sun: TOSWBaseSceneObject;
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  if FManager <> nil then
    Writer.WriteString(FManager.FManagerName)
  else
    Writer.WriteString('');
  Sun := FAtmosphere.FSun;
  if (Sun <> nil) and (Sun is TXGameObject) then
  begin
    Writer.WriteInteger(TXGameObject(Sun).UniqueID);
    Writer.WriteString(TXGameObject(FAtmosphere.FSun).Sub_007C7E58);
    Writer.WriteString(TXGameObject(FAtmosphere.FSun).Sub_007C7D48);
  end
  else
  begin
    Writer.WriteInteger(0);
    Writer.WriteString('');
    Writer.WriteString('');
  end;
  Writer.WriteInteger(FAtmosphere.FSlices);
  Writer.WriteSingle(FAtmosphere.FOpacity);
  Writer.WriteSingle(FAtmosphere.FAtmosphereRadius);
  Writer.WriteSingle(FAtmosphere.FPlanetRadius);
  FAtmosphere.FLowAtmColor.Sub_004E9AF0(Writer);
  FAtmosphere.FHighAtmColor.Sub_004E9AF0(Writer);
  Writer.WriteInteger(Ord(FAtmosphere.FBlendingMode));
  FAtmosphere.FPosition.Sub_00890980(Writer);
  Writer.WriteBoolean(FAtmosphere.FVisible);
  Writer.WriteBoolean(FUnscale);
  Writer.WriteBoolean(FUnrotate);
  Writer.WriteBoolean(FUnposition);
end;

{ 0x800070 }
procedure TOSWBAtmosphereFX.ReadFromFiler(Reader: TReader);
var
  S, PlayerName, CustomName: AnsiString;
  UID: Integer;
begin
  inherited ReadFromFiler(Reader);
  Reader.ReadInteger;
  S := Reader.ReadString;
  AttachToLibManager(Self, S);
  UID := Reader.ReadInteger;
  PlayerName := Reader.ReadString;
  CustomName := Reader.ReadString;
  AttachSun(Self, UID, PlayerName, CustomName);
  FAtmosphere.SetSlices(Reader.ReadInteger);
  FAtmosphere.FOpacity := Reader.ReadSingle;
  FAtmosphere.SetAtmosphereRadius(Reader.ReadSingle);
  FAtmosphere.SetPlanetRadius(Reader.ReadSingle);
  FAtmosphere.FLowAtmColor.Sub_004E9B14(Reader);
  FAtmosphere.FHighAtmColor.Sub_004E9B14(Reader);
  FAtmosphere.FBlendingMode := TOSWAtmosphereBlendingMode(Byte(Reader.ReadInteger));
  FAtmosphere.FPosition.Sub_008909D0(Reader);
  FAtmosphere.SetVisible(Reader.ReadBoolean);
  FUnscale := Reader.ReadBoolean;
  FUnrotate := Reader.ReadBoolean;
  FUnposition := Reader.ReadBoolean;
end;

{ 0x800404 }
class function TOSWBAtmosphereFX.FriendlyName: AnsiString;
begin
  Result := 'AtmosphereFX';
end;

{ 0x800430 }
class function TOSWBAtmosphereFX.FriendlyDescription: AnsiString;
begin
  Result := 'Atmosphere FX';
end;

{ 0x8003E8 }
procedure TOSWBAtmosphereFX.Sub_004CC5F8(const ProgressTime: TProgressTimes);
begin
  inherited Sub_004CC5F8(ProgressTime);
  FAtmosphere.Sub_00890850(ProgressTime);
end;

{ 0x80045C }
procedure TOSWBAtmosphereFX.Sub_004CC784(const AName: AnsiString; Value: Boolean);
begin
  if SameText(AName, 'Visible') then FAtmosphere.SetVisible(Value)
  else if SameText(AName, 'Unscale') then FUnscale := Value
  else if SameText(AName, 'Unrotate') then FUnrotate := Value
  else if SameText(AName, 'Unposition') then FUnposition := Value;
end;

{ 0x80050C: the value is an object reference for 'Sun' }
procedure TOSWBAtmosphereFX.Sub_004CC790(const AName: AnsiString; Value: Integer);
begin
  if SameText(AName, 'Sun') and (TObject(PtrInt(Value)) is TOSWBaseSceneObject) then
    FAtmosphere.SetSun(TOSWBaseSceneObject(PtrInt(Value)))
  else if SameText(AName, 'Slices') then
    FAtmosphere.SetSlices(Value);
end;

{ 0x80057C }
procedure TOSWBAtmosphereFX.Sub_004CC788(const AName: AnsiString; Value: Single);
begin
  if SameText(AName, 'Opacity') then FAtmosphere.FOpacity := Value
  else if SameText(AName, 'AtmosphereRadius') then FAtmosphere.SetAtmosphereRadius(Value)
  else if SameText(AName, 'PlanetRadius') then FAtmosphere.SetPlanetRadius(Value)
  else if SameText(AName, 'OptimalAtmosphere') then FAtmosphere.Sub_007FEE5C(Value)
  else if SameText(AName, 'OptimalAtmosphere2') then FAtmosphere.Sub_007FEE94(Value);
end;

{ 0x800698 }
procedure TOSWBAtmosphereFX.Sub_004CC794(const AName: AnsiString; const Value: AnsiString);
begin
  if SameText(AName, 'BlendingMode') then
    FAtmosphere.FBlendingMode := TOSWAtmosphereBlendingMode(Byte(Sub_00895358(cAtmosphereBlendingModeNames, Value,
      Ord(FAtmosphere.FBlendingMode))))
  else if SameText(AName, 'ToggleBlendingMode') then
    FAtmosphere.Sub_007FF81C;
end;

{ 0x800764 }
procedure TOSWBAtmosphereFX.Sub_004CC7BC(const AName: AnsiString; X, Y, Z, W: Single);
begin
  if SameText(AName, 'LowAtmColor') then FAtmosphere.FLowAtmColor.Sub_004E9BF0(X, Y, Z, W)
  else if SameText(AName, 'HighAtmColor') then FAtmosphere.FHighAtmColor.Sub_004E9BF0(X, Y, Z, W);
end;

{ 0x8007F8 }
procedure TOSWBAtmosphereFX.Sub_004CC7C4(const AName: AnsiString; X, Y, Z: Single);
begin
  if SameText(AName, 'Position') then FAtmosphere.FPosition.Sub_00890CA4(X, Y, Z);
end;

{ 0x800840 }
function TOSWBAtmosphereFX.Sub_004CC728(const AName: AnsiString): Boolean;
begin
  if SameText(AName, 'Visible') then Result := FAtmosphere.FVisible
  else if SameText(AName, 'Unscale') then Result := FUnscale
  else if SameText(AName, 'Unrotate') then Result := FUnrotate
  else if SameText(AName, 'Unposition') then Result := FUnposition
  else Result := False;
end;

{ 0x8008EC }
function TOSWBAtmosphereFX.Sub_004CC738(const AName: AnsiString): Integer;
begin
  if SameText(AName, 'Sun') then Result := Integer(PtrInt(FAtmosphere.FSun)) // PORT: 32-bit reference as in the original
  else if SameText(AName, 'Slices') then Result := FAtmosphere.FSlices
  else Result := 0;
end;

{ 0x80094C }
function TOSWBAtmosphereFX.Sub_004CC72C(const AName: AnsiString): Single;
begin
  if SameText(AName, 'Opacity') then Result := FAtmosphere.FOpacity
  else if SameText(AName, 'AtmosphereRadius') then Result := FAtmosphere.FAtmosphereRadius
  else if SameText(AName, 'PlanetRadius') then Result := FAtmosphere.FPlanetRadius
  else Result := 0;
end;

{ 0x800A00 }
function TOSWBAtmosphereFX.Sub_004CC73C(const AName: AnsiString): AnsiString;
begin
  if SameText(AName, 'BlendingMode') then Result := cAtmosphereBlendingModeNames[FAtmosphere.FBlendingMode]
  else Result := '';
end;

{ 0x800A58 }
procedure TOSWBAtmosphereFX.Sub_004CC748(const AName: AnsiString; var X, Y, Z, W: Single);
var
  C: TOSWColor;
begin
  if SameText(AName, 'LowAtmColor') then C := FAtmosphere.FLowAtmColor
  else if SameText(AName, 'HighAtmColor') then C := FAtmosphere.FHighAtmColor
  else C := nil;
  if C <> nil then
  begin
    X := C.FColor[0];
    Y := C.FColor[1];
    Z := C.FColor[2];
    W := C.FColor[3];
  end
  else
  begin
    X := 0;
    Y := 0;
    Z := 0;
    W := 0;
  end;
end;

{ 0x800B2C }
procedure TOSWBAtmosphereFX.Sub_004CC768(const AName: AnsiString; var X, Y, Z: Single);
begin
  if SameText(AName, 'Position') then
  begin
    X := FAtmosphere.FPosition.FCoords[0];
    Y := FAtmosphere.FPosition.FCoords[1];
    Z := FAtmosphere.FPosition.FCoords[2];
  end
  else
  begin
    X := 0;
    Y := 0;
    Z := 0;
  end;
end;

{ 0x800B94: the key 'Sun' holds an object reference (32-bit integer) }
function TOSWBAtmosphereFX.Sub_004CC5FC(Node: TOSWParserStruct): Boolean;
var
  SunRef, UID: Integer;
  PlayerName, CustomName: AnsiString;
  A: TOSWAtmosphere;
  C: TVector;
begin
  if Node <> nil then
  begin
    Name := Node.Sub_00896BAC('LibSourceName', Name);
    AttachToLibManager(Self, Node.Sub_00896BAC('LibManagerName', ''));
    SunRef := Node.Sub_00896A8C('Sun', 0);
    if SunRef <> 0 then
      FAtmosphere.SetSun(TOSWBaseSceneObject(PtrInt(SunRef))) // PORT: 32-bit reference as in the original
    else
    begin
      if (FAtmosphere.FSun <> nil) and (FAtmosphere.FSun is TXGameObject) then
      begin
        UID := TXGameObject(FAtmosphere.FSun).UniqueID;
        PlayerName := TXGameObject(FAtmosphere.FSun).Sub_007C7E58;
        CustomName := TXGameObject(FAtmosphere.FSun).Sub_007C7D48;
      end
      else
      begin
        UID := 0;
        PlayerName := '';
        CustomName := '';
      end;
      UID := Node.Sub_00896A8C('SunUID', UID);
      PlayerName := Node.Sub_00896BAC('SunPlayerName', PlayerName);
      CustomName := Node.Sub_00896BAC('SunCustomName', CustomName);
      AttachSun(Self, UID, PlayerName, CustomName);
    end;
    A := FAtmosphere;
    A.SetSlices(Node.Sub_00896A8C('Slices', A.FSlices));
    FAtmosphere.FOpacity := Node.Sub_00896B1C('Opacity', FAtmosphere.FOpacity);
    A := FAtmosphere;
    A.SetAtmosphereRadius(Node.Sub_00896B1C('AtmosphereRadius', A.FAtmosphereRadius));
    A := FAtmosphere;
    A.SetPlanetRadius(Node.Sub_00896B1C('PlanetRadius', A.FPlanetRadius));
    C := Node.Sub_00896CD4('LowAtmColor', @FAtmosphere.FLowAtmColor.FColor, 4);
    FAtmosphere.FLowAtmColor.FColor := C;
    C := Node.Sub_00896CD4('HighAtmColor', @FAtmosphere.FHighAtmColor.FColor, 4);
    FAtmosphere.FHighAtmColor.FColor := C;
    FAtmosphere.FBlendingMode := TOSWAtmosphereBlendingMode(Byte(Sub_00895358(cAtmosphereBlendingModeNames,
      Node.Sub_00896BAC('BlendingMode', cAtmosphereBlendingModeNames[FAtmosphere.FBlendingMode]),
      Ord(FAtmosphere.FBlendingMode))));
    A := FAtmosphere;
    A.FPosition.Sub_00890D00(Node.Sub_008974F4('Position', A.FPosition.Sub_00890D28, 3));
    A := FAtmosphere;
    A.SetVisible(Node.Sub_008967B4('Visible', A.FVisible));
    FUnscale := Node.Sub_008967B4('Unscale', FUnscale);
    FUnrotate := Node.Sub_008967B4('Unrotate', FUnrotate);
    FUnposition := Node.Sub_008967B4('Unposition', FUnposition);
    Result := True;
  end
  else
    Result := False;
end;

{ 0x801100 }
function TOSWBAtmosphereFX.Sub_004CC670(Node: TOSWParserStruct): Boolean;
var
  Sun: TOSWBaseSceneObject;
begin
  if Node <> nil then
  begin
    Node.Sub_008971C4('ClassName', ClassName);
    Node.Sub_008971C4('Name', Name);
    Node.Sub_008971C4('LibSourceName', Name);
    if FManager <> nil then
      Node.Sub_008971C4('LibManagerName', FManager.FManagerName);
    Sun := FAtmosphere.FSun;
    if (Sun <> nil) and (Sun is TXGameObject) then
    begin
      Node.Sub_008970B0('SunUID', TXGameObject(Sun).UniqueID);
      Node.Sub_008971C4('SunPlayerName', TXGameObject(FAtmosphere.FSun).Sub_007C7E58);
      Node.Sub_008971C4('SunCustomName', TXGameObject(FAtmosphere.FSun).Sub_007C7D48);
    end
    else
    begin
      Node.Sub_008970B0('SunUID', 0);
      Node.Sub_008971C4('SunPlayerName', '');
      Node.Sub_008971C4('SunCustomName', '');
    end;
    Node.Sub_008970B0('Slices', FAtmosphere.FSlices);
    Node.Sub_0089713C('Opacity', FAtmosphere.FOpacity);
    Node.Sub_0089713C('AtmosphereRadius', FAtmosphere.FAtmosphereRadius);
    Node.Sub_0089713C('PlanetRadius', FAtmosphere.FPlanetRadius);
    Node.Sub_008972DC('LowAtmColor', FAtmosphere.FLowAtmColor.FColor, 4);
    Node.Sub_008972DC('HighAtmColor', FAtmosphere.FHighAtmColor.FColor, 4);
    Node.Sub_008971C4('BlendingMode', cAtmosphereBlendingModeNames[FAtmosphere.FBlendingMode]);
    Node.Sub_00897600('Position', FAtmosphere.FPosition.Sub_00890D28, 3);
    Node.Sub_00896E90('Visible', FAtmosphere.FVisible);
    Node.Sub_00896E90('Unscale', FUnscale);
    Node.Sub_00896E90('Unrotate', FUnrotate);
    Node.Sub_00896E90('Unposition', FUnposition);
    Result := True;
  end
  else
    Result := False;
end;

{ 0x80150C: the atmosphere is drawn with the owner's alpha blend (clamped to 0..1) }
procedure TOSWBAtmosphereFX.Sub_004CCB4C(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo);
begin
  if FAtmosphere.FVisible and Sub_004CC5D8 then
  begin
    FAtmosphere.FAlpha := Sub_004A6E64(Sub_004CCB68, 0, 1);
    FAtmosphere.Sub_004CBF58(rci, True, True);
    FAtmosphere.FAlpha := 1;
  end;
end;

{ 0x80156C }
procedure TOSWBAtmosphereFX.Sub_004CCB54(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo);
begin
  if (FManager <> nil) and (FManager.FRenderer = nil) then
    Sub_004CCB4C(SceneBuffer, rci);
end;

{ ---------------------------------------------------------------------------------------------------------- }
{ TOSWAtmosphereFXRenderer                                                                                  }
{ ---------------------------------------------------------------------------------------------------------- }

{ 0x8015F0 }
constructor TOSWAtmosphereFXRenderer.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ObjectStyle := ObjectStyle + [osDirectDraw, osNoVisibilityCulling]; { or $09 }
  FManagerList := TPersistentObjectList.Create;
end;

{ 0x801648 }
destructor TOSWAtmosphereFXRenderer.Destroy;
begin
  UnRegisterAll;
  FManagerList.Free;
  inherited Destroy;
end;

{ 0x801590 }
procedure TOSWAtmosphereFXRenderer.RegisterManager(Manager: TOSWAtmosphereFXManager);
begin
  if FManagerList.Sub_0089DF38(Manager) = -1 then
    FManagerList.Sub_0089DD90(Manager);
end;

{ 0x8015B8 }
procedure TOSWAtmosphereFXRenderer.UnRegisterManager(Manager: TOSWAtmosphereFXManager);
begin
  FManagerList.Sub_0089E038(Manager);
end;

{ 0x8015C4 }
procedure TOSWAtmosphereFXRenderer.UnRegisterAll;
begin
  while FManagerList.Count > 0 do
    TOSWAtmosphereFXManager(FManagerList.Sub_0089DF30(FManagerList.Count - 1)).SetRenderer(nil);
end;

procedure TOSWAtmosphereFXRenderer.Sub_00801590(Manager: TOSWAtmosphereFXManager);
begin
  RegisterManager(Manager);
end;

procedure TOSWAtmosphereFXRenderer.Sub_008015B8(Manager: TOSWAtmosphereFXManager);
begin
  UnRegisterManager(Manager);
end;

procedure TOSWAtmosphereFXRenderer.Sub_008015C4;
begin
  UnRegisterAll;
end;

{ 0x801680: like the fire renderer, plus the atmosphere's own local matrix }
procedure TOSWAtmosphereFXRenderer.Sub_004C9A0C(var rci: TRenderContextInfo);
var
  M: TMatrix;
  I, J: Integer;
  Manager: TOSWAtmosphereFXManager;
  FX: TOSWBAtmosphereFX;
begin
  glMatrixMode(GL_MODELVIEW);
  glPushMatrix;
  for I := FManagerList.Count - 1 downto 0 do
  begin
    Manager := TOSWAtmosphereFXManager(FManagerList.List^[I]);
    for J := Manager.FClients.Count - 1 downto 0 do
    begin
      FX := TOSWBAtmosphereFX(Manager.FClients[J]);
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
      glMultMatrixf(PGLfloat(FX.FAtmosphere.Sub_004CC288));
      FX.Sub_004CCB4C(TOSWScene(rci.scene).CurrentBuffer, rci);
    end;
  end;
  glPopMatrix;
end;

initialization
  SetExt(cX007, B007, 0.07);
  SetExt(cX1div11, B1div11, 1 / 1.1);
  SetExt(cX01, B01, 0.1);
  SetExt(cX02, B02, 0.2);
  SetExt(cX51, B51, 5.1);
  SetExt(cX1div69, B1div69, 1 / 6.9);
  SetExt(cX101, B101, 1.01);
  SetExt(cX355, B355, 3.55);
  SetExt(cX21, B21, 2.1);
  SetExt(cX3395, B3395, 3.395);
  SetExt(cX00001, B00001, 0.0001);
  { 0x801910 }
  RegisterOSWCollectionItemClass(TOSWBAtmosphereFX);

finalization
  { 0x8018C0 }
  UnregisterOSWCollectionItemClass(TOSWBAtmosphereFX);

end.
