unit OSWFountainFX;
{$I oc3.inc}

{ The fountain particle effect of the game (native unit OSWFountainFX, 0x879884..0x87DD6B): the fountain effect of a
  scene object (it owns and simulates its particles in a singly linked list), the effect manager (cadencer, renderer,
  material library) and the renderer object that draws all managers registered with it. Translated from this
  repository's decomp/ recovery and the disassembly of the game binary.

  Layout (32-bit offsets of the game, from the RTTI, the VMTs and the installed code):
    TOSWFountainFXManager 0x54 (VMT 0x8794CC, parent TOSWCadenceAbleComponent), TOSWBFountainFX 0x128 (VMT 0x879640,
    parent TOSWObjectPostEffect), TOSWFountainFXRenderer 0xA4 (parent TOSWBaseSceneObject), TListSPTR 0x18
    (VMT 0x879474), TFountainParticle 0x80 (the list element size passed at 0x87A418).

  PORT notes:
  - Virtual slots are overridden under the Sub_<VA8> names of the base slot bodies used by the other ported units.
  - The property getters of the effect leave the result undefined for an unknown name in the game (a register that
    was not loaded); the port returns False / 0 / '' there.
  - Random is OC3Random's Delphi-compatible generator; the particle emission consumes it in the game's order. }

interface

uses Classes, OSWScene, OSWPersistentClasses, OSWVectorTypes, OSWMisc, OSWCadencer, OSWTexture, OSWCollection,
  OSWSerializer, OSWParticleFX;

type
  TOSWFountainFXRenderer = class;
  TOSWFountainFXManager = class;
  TOSWBFountainFX = class;

  { the particle record of the fountain (element of TListSPTR, 0x80 bytes) }
  PFountainParticle = ^TFountainParticle;
  TFountainParticle = packed record
    Index: LongInt;                              { 00 serial number of the particle (sprite cell) }
    Position: TAffineVector;                     { 04 }
    Velocity: TAffineVector;                     { 10 }
    Speed: Single;                               { 1C }
    Time: Double;                                { 20 }
    Life: Single;                                { 28 }
    Angle: Single;                               { 2C }
    Bounces: LongInt;                            { 30 }
    Size: Single;                                { 34 }
    Color: TVector;                              { 38 }
    ColorStart: TVector;                         { 48 }
    ColorEnd: TVector;                           { 58 }
    Mass: Single;                                { 68 }
    BoundingFactor: Single;                      { 6C }
    TimeFactor: Double;                          { 70 }
    LifeFactor: Single;                          { 78 }
    Reserved: LongInt;                           { 7C }
  end;

  { the floor height event ('OnCalcFloor'): EAX=Data, EDX=Sender, ECX=particle, stack=@Height }
  TFountainCalcFloorEvent = procedure(Sender: TObject; Particle: PFountainParticle; var Height: Single) of object;

  PListSPTRNode = ^TListSPTRNode;
  TListSPTRNode = record
    Data: Pointer;                               { 00 }
    Next: PListSPTRNode;                         { 04 }
  end;

  TListSPTRFunc = function(Data: Pointer): Boolean;

  { a singly linked list of fixed-size records with a cursor (VMT 0x879474) }
  TListSPTR = class(TObject)
  private
    FHead: Pointer; { 04 }
    FTail: Pointer; { 08 }
    FCurrent: Pointer; { 0C }
    FCount: Cardinal; { 10 }
    FElementSize: Cardinal; { 14 }
  public
    constructor Create(AElementSize: Cardinal);                     { 0x87999C }
    destructor Destroy; override;                                   { 0x8799E0 }
    function Add(Data: Pointer): Boolean;                           { 0x879A0C insert at the head, cursor on it }
    function SetCurrent(Data: Pointer): Boolean;                    { 0x879A7C write the record at the cursor }
    function DeleteCurrent: Boolean;                                { 0x879AA8 }
    function DeleteIf(Func: TListSPTRFunc): Integer;                { 0x879B2C }
    procedure Clear;                                                { 0x879B74 }
    function First(Data: Pointer): Boolean;                         { 0x879BB8 }
    function Next(Data: Pointer): Boolean;                          { 0x879BE8 }
    function Sub_00879A0C(Data: Pointer): Boolean; inline;
    function Sub_00879A7C(Data: Pointer): Boolean; inline;
    function Sub_00879AA8: Boolean; inline;
    function Sub_00879B2C(Func: TListSPTRFunc): Integer; inline;
    procedure Sub_00879B74; inline;
    function Sub_00879BB8(Data: Pointer): Boolean; inline;
    function Sub_00879BE8(Data: Pointer): Boolean; inline;
    property Count: Cardinal read FCount;
  end;

  { the renderer object (VMT size 0xA4) }
  TOSWFountainFXRenderer = class(TOSWBaseSceneObject)
  private
    FManagerList: TPersistentObjectList;         { A0 }
  protected
    procedure RegisterManager(Manager: TOSWFountainFXManager);               { 0x87DB6C }
    procedure UnRegisterManager(Manager: TOSWFountainFXManager);             { 0x87DB94 }
    procedure UnRegisterAll;                                                 { 0x87DBA0 }
  public
    constructor Create(AOwner: TComponent); override;                        { 0x87DBCC }
    destructor Destroy; override;                                            { 0x87DC24 }
    procedure Sub_004C9A0C(var rci: TRenderContextInfo); override;           { 0x87DC5C BuildList }
    procedure Sub_0087DB6C(Manager: TOSWFountainFXManager); inline;
    procedure Sub_0087DB94(Manager: TOSWFountainFXManager); inline;
    procedure Sub_0087DBA0; inline;
  end;

  { the fountain effect manager (VMT 0x8794CC, size 0x54) }
  TOSWFountainFXManager = class(TOSWCadenceAbleComponent)
  private
    FClients: TList;                             { 30 }
    FCadencer: TOSWCadencer;                     { 34 }
    FRenderer: TOSWFountainFXRenderer;           { 38 }
    FManagerName: String;                        { 3C }
    FProgressTimes: TProgressTimes;              { 40 }
    FMaterialLibrary: TOSWMaterialLibrary;       { 50 }
    procedure SetCadencer(Value: TOSWCadencer);                              { 0x879CC4 }
    procedure SetRenderer(Value: TOSWFountainFXRenderer);                    { 0x879C28 }
    procedure SetMaterialLibrary(Value: TOSWMaterialLibrary);                { 0x879CF0 }
    procedure dep_00879CC4(Value: TOSWCadencer); inline;
    procedure dep_00879C28(Value: TOSWFountainFXRenderer); inline;
    procedure dep_00879CF0(Value: TOSWMaterialLibrary); inline;
  protected
    procedure RegisterClient(Client: TOSWBFountainFX);                       { 0x879C54 }
    procedure UnRegisterClient(Client: TOSWBFountainFX);                     { 0x879C7C }
    procedure UnRegisterAll;                                                 { 0x879C90 }
    procedure Notification(AComponent: TComponent; Operation: TOperation); override; { 0x879D24 }
  public
    constructor Create(AOwner: TComponent); override;                        { 0x879D60 }
    destructor Destroy; override;                                            { 0x879DC4 }
    procedure Assign(Source: TPersistent); override;                         { 0x879E14 (no inherited call) }
    procedure Sub_00890850(const ProgressTime: TProgressTimes); override;    { 0x879E5C DoProgress }
    function Sub_00879E6C(Value: TObject): Boolean;                          { Value <> nil }
    function Sub_00879E78(Value: TObject): Boolean;                          { Value <> nil }
    procedure Sub_00879C28(Value: TOSWFountainFXRenderer); inline;
    procedure Sub_00879CC4(Value: TOSWCadencer); inline;
    procedure Sub_00879CF0(Value: TOSWMaterialLibrary); inline;
    property ProgressTimes: TProgressTimes read FProgressTimes;
  published
    property Cadencer: TOSWCadencer read FCadencer write SetCadencer;
    property Renderer: TOSWFountainFXRenderer read FRenderer write SetRenderer;
    property ManagerName: String read FManagerName write FManagerName;
    property MaterialLibrary: TOSWMaterialLibrary read FMaterialLibrary write SetMaterialLibrary;
  end;

  { the fountain effect of a scene object (VMT 0x879640, size 0x128) }
  TOSWBFountainFX = class(TOSWObjectPostEffect)
  private
    FManager: TOSWFountainFXManager;             { 10 }
    FCounter: LongInt;                           { 14 particles created so far }
    FActived: Boolean;                           { 18 }
    FNbParticles: LongInt;                       { 1C }
    FMaxParticles: LongInt;                      { 20 }
    FAddPerTime: LongInt;                        { 24 }
    FDelPerTime: LongInt;                        { 28 }
    FVelocityMax: LongInt;                       { 2C }
    FVelocityMin: LongInt;                       { 30 }
    FAngleStartMax: LongInt;                     { 34 }
    FAngleStartMin: LongInt;                     { 38 }
    FFloor: Single;                              { 3C }
    FPositionDispersion: Single;                 { 40 }
    FPositionDispersionRange: TAffineVector;     { 44 }
    FOffset: TAffineVector;                      { 50 }
    FScaleFactor: TAffineVector;                 { 5C }
    FDirection: TVector;                         { 68 }
    FUp: TVector;                                { 78 }
    FFountainSizeMin: Single;                    { 88 }
    FFountainSizeMax: Single;                    { 8C }
    FParticlesSizeMax: LongInt;                  { 90 }
    FParticlesSizeMin: LongInt;                  { 94 }
    FBoundingFactorMax: Single;                  { 98 }
    FBoundingFactorMin: Single;                  { 9C }
    FParticleMassMin: Single;                    { A0 }
    FParticleMassMax: Single;                    { A4 }
    FTimesFactorMin: Double;                     { A8 }
    FTimesFactorMax: Double;                     { B0 }
    FLifeFactorMin: Single;                      { B8 }
    FLifeFactorMax: Single;                      { BC }
    FBounding: Boolean;                          { C0 }
    FRelative: Boolean;                          { C1 }
    FColorStart: TVector;                        { C4 }
    FColorEnd: TVector;                          { D4 }
    FZWrite: Boolean;                            { E4 }
    FZTest: Boolean;                             { E5 }
    FBlendingMode: TBlendingMode;                { E6 }
    FSpritesPerTexture: TSpritesPerTexture;      { E7 }
    FLibMaterialName: AnsiString;                { E8 }
    FLibMaterial: TOSWLibMaterial;               { EC }
    FGravity: Single;                            { F0 }
    FStartScale: Single;                         { F4 }
    FStopScale: Single;                          { F8 }
    FPowerScale: Single;                         { FC }
    FPowerColor: Single;                         { 100 }
    FReserved104: LongInt;                       { 104 }
    FNewTime: Double;                            { 108 }
    FDeltaTime: Double;                          { 110 }
    FParticles: TListSPTR;                       { 118 }
    FReserved11C: LongInt;                       { 11C }
    FOnCalcFloor: TFountainCalcFloorEvent;       { 120 }
  protected
    procedure SetManager(Value: TOSWFountainFXManager);                      { 0x87A3B4 }
    procedure SetLibMaterialName(const Value: AnsiString);                   { 0x87A3DC }
    procedure CreateParticles;                                               { 0x87A3FC }
    procedure ResetParticles;                                                { 0x87A434 }
    procedure Dispersion(var V: TAffineVector; const S: Single; const Range: TAffineVector); { 0x87A45C }
    procedure EmitParticle;                                                  { 0x87A4D4 }
    procedure DeleteDeadParticles;                                           { 0x87A790 }
    procedure MoveBounding;                                                  { 0x87A7B0 }
    procedure MoveFree;                                                      { 0x87A938 }
    procedure RenderParticles(var rci: TRenderContextInfo);                  { 0x87AA58 }
    procedure SetBlending(Mode: TBlendingMode; var rci: TRenderContextInfo); { 0x87ADB4 }
    function CalcFloor(P: PFountainParticle): Single;                        { 0x87B1C0 }
  public { t7: used by XParticleFX }
    procedure CopyParameters(Source: TPersistent);                           { 0x87B47C }
  protected
  public
    constructor Create(AOwner: TOSWCollection); override;                    { 0x87B200 }
    destructor Destroy; override;                                            { 0x87B434 }
    procedure Assign(Source: TPersistent); override;                         { 0x87B6A8 }
    procedure WriteToFiler(Writer: TWriter); override;                       { 0x879E84 }
    procedure ReadFromFiler(Reader: TReader); override;                      { 0x87A0D8 }
    class function FriendlyName: AnsiString; override;                       { 0x87B720 }
    class function FriendlyDescription: AnsiString; override;                { 0x87B748 }
    procedure Sub_004CC784(const AName: AnsiString; Value: Boolean); override;        { 0x87B770 }
    procedure Sub_004CC790(const AName: AnsiString; Value: Integer); override;        { 0x87B884 }
    procedure Sub_004CC788(const AName: AnsiString; Value: Single); override;         { 0x87BA2C }
    procedure Sub_004CC794(const AName: AnsiString; const Value: AnsiString); override; { 0x87BE0C }
    procedure Sub_004CC7BC(const AName: AnsiString; X, Y, Z, W: Single); override;    { 0x87BF24 }
    procedure Sub_004CC7C4(const AName: AnsiString; X, Y, Z: Single); override;       { 0x87C04C }
    function Sub_004CC728(const AName: AnsiString): Boolean; override;                { 0x87C144 }
    function Sub_004CC738(const AName: AnsiString): Integer; override;                { 0x87C250 }
    function Sub_004CC72C(const AName: AnsiString): Single; override;                 { 0x87C424 }
    function Sub_004CC73C(const AName: AnsiString): AnsiString; override;             { 0x87C804 }
    procedure Sub_004CC748(const AName: AnsiString; var X, Y, Z, W: Single); override; { 0x87C8D0 }
    procedure Sub_004CC768(const AName: AnsiString; var X, Y, Z: Single); override;   { 0x87CA08 }
    function Sub_004CC5FC(Node: TOSWParserStruct): Boolean; override;                 { 0x87CAD4 LoadFromStruct }
    function Sub_004CC670(Node: TOSWParserStruct): Boolean; override;                 { 0x87D3F8 SaveToStruct }
    procedure Sub_004CCB4C(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo); override; { 0x87AEAC Render }
    procedure Sub_004CCB54(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo); override; { 0x87B1A0 PostRender }
    procedure Sub_0087A3B4(Value: TOSWFountainFXManager); inline;
    procedure Sub_0087A3DC(const Value: AnsiString); inline;
    procedure Sub_0087A434; inline;
    property Particles: TListSPTR read FParticles;
    property NbParticles: LongInt read FNbParticles;
    property OnCalcFloor: TFountainCalcFloorEvent read FOnCalcFloor write FOnCalcFloor;
  published
    property Manager: TOSWFountainFXManager read FManager write SetManager;
  end;

function GetOrCreateFountainFX(Effects: TOSWObjectEffects; const Name: AnsiString = ''): TOSWBFountainFX; overload;
function GetOrCreateFountainFX(Obj: TOSWBaseSceneObject; const Name: AnsiString = ''): TOSWBFountainFX; overload;
function GetFountainFX(Obj: TOSWBaseSceneObject; const Name: AnsiString = ''): TOSWBFountainFX;

function Sub_00879884(Effects: TOSWObjectEffects; const Name: AnsiString): TOSWBFountainFX;
function Sub_00879910(Obj: TOSWBaseSceneObject; const Name: AnsiString): TOSWBFountainFX;
function Sub_00879928(Obj: TOSWBaseSceneObject; const Name: AnsiString): TOSWBFountainFX;

implementation

uses OC3Random, SysUtils, OSWOpenGL, OSWState, OSWGeometry, XParticleFX;

const
  { the OSWGeometry / OSWTexture vector constants the game reads through pointers }
  cXYZVector: TAffineVector = (1, 1, 1);        { 0x8F4A8C }
  cNullVector: TAffineVector = (0, 0, 0);       { 0x8F4A98 }
  cYHmgVector: TVector = (0, 1, 0, 0);          { 0x8F4AB4 }
  cZHmgVector: TVector = (0, 0, 1, 0);          { 0x8F4AC4 }
  cWHmgVector: TVector = (0, 0, 0, 1);          { 0x8F4AD4 }
  cColorWhite: TVector = (1, 1, 1, 1);          { 0x8F590C }

type
  TTexPoint2 = array[0..1] of Single;
  TQuadTexCoords = array[0..3] of TTexPoint2;

const
  { 0x8FAEC0: the whole texture; 0x8FAEE0: the four quarters (sptFour, cell = Index and 3) }
  cFountainQuadTexCoords: TQuadTexCoords = ((0, 0), (1, 0), (1, 1), (0, 1));
  cFountainAtlasTexCoords: array[0..3] of TQuadTexCoords = (
    ((0.5, 0.5), (1, 0.5), (1, 1), (0.5, 1)),
    ((0, 0.5), (0.5, 0.5), (0.5, 1), (0, 1)),
    ((0.5, 0), (1, 0), (1, 0.5), (0.5, 0.5)),
    ((0, 0), (0.5, 0), (0.5, 0.5), (0, 0.5)));

{ ---------------------------------------------------------------------------------------------------------- }
{ unit routines                                                                                             }
{ ---------------------------------------------------------------------------------------------------------- }

{ 0x879884 }
function GetOrCreateFountainFX(Effects: TOSWObjectEffects; const Name: AnsiString): TOSWBFountainFX;
var
  I: Integer;
begin
  if Name = '' then
  begin
    I := Effects.IndexOfClass(TOSWBFountainFX);
    if I >= 0 then
      Result := TOSWBFountainFX(Effects.Items[I])
    else
      Result := TOSWBFountainFX.Create(Effects);
  end
  else
  begin
    I := Effects.IndexOfNameAndClass(Name, TOSWBFountainFX);
    if I >= 0 then
      Result := Effects.Items[I] as TOSWBFountainFX
    else
    begin
      Result := TOSWBFountainFX.Create(Effects);
      Result.Name := Name;
    end;
  end;
end;

{ 0x879910 }
function GetOrCreateFountainFX(Obj: TOSWBaseSceneObject; const Name: AnsiString): TOSWBFountainFX;
begin
  Result := GetOrCreateFountainFX(Obj.Effects, Name);
end;

{ 0x879928 }
function GetFountainFX(Obj: TOSWBaseSceneObject; const Name: AnsiString): TOSWBFountainFX;
var
  I: Integer;
begin
  if Name = '' then
  begin
    I := Obj.Effects.IndexOfClass(TOSWBFountainFX);
    if I >= 0 then
      Result := TOSWBFountainFX(Obj.Effects.Items[I])
    else
      Result := nil;
  end
  else
  begin
    I := Obj.Effects.IndexOfNameAndClass(Name, TOSWBFountainFX);
    if I >= 0 then
      Result := Obj.Effects.Items[I] as TOSWBFountainFX
    else
      Result := nil;
  end;
end;

function Sub_00879884(Effects: TOSWObjectEffects; const Name: AnsiString): TOSWBFountainFX;
begin
  Result := GetOrCreateFountainFX(Effects, Name);
end;

function Sub_00879910(Obj: TOSWBaseSceneObject; const Name: AnsiString): TOSWBFountainFX;
begin
  Result := GetOrCreateFountainFX(Obj, Name);
end;

function Sub_00879928(Obj: TOSWBaseSceneObject; const Name: AnsiString): TOSWBFountainFX;
begin
  Result := GetFountainFX(Obj, Name);
end;

{ ---------------------------------------------------------------------------------------------------------- }
{ TListSPTR                                                                                                 }
{ ---------------------------------------------------------------------------------------------------------- }

{ 0x87999C }
constructor TListSPTR.Create(AElementSize: Cardinal);
begin
  inherited Create;
  Clear;
  FElementSize := AElementSize;
end;

{ 0x8799E0 }
destructor TListSPTR.Destroy;
begin
  Clear;
  inherited Destroy;
end;

{ 0x879A0C }
function TListSPTR.Add(Data: Pointer): Boolean;
var
  N: PListSPTRNode;
  D: Pointer;
begin
  GetMem(N, 8);
  FillChar(N^, 8, 0);
  Result := N <> nil;
  if Result then
  begin
    GetMem(D, FElementSize);
    N^.Data := D;
    FillChar(D^, FElementSize, 0);
    Result := N^.Data <> nil;
    if Result then
    begin
      N^.Next := FHead;
      FHead := N;
      FCurrent := N;
      Move(Data^, N^.Data^, FElementSize);
      Inc(FCount);
    end;
  end;
end;

{ 0x879A7C }
function TListSPTR.SetCurrent(Data: Pointer): Boolean;
begin
  Result := (FCurrent <> nil) and (Data <> nil);
  if Result then
    Move(Data^, PListSPTRNode(FCurrent)^.Data^, FElementSize);
end;

{ 0x879AA8 }
function TListSPTR.DeleteCurrent: Boolean;
var
  N, P: PListSPTRNode;
begin
  Result := (FCurrent <> nil) and (FCount > 0);
  if not Result then Exit;
  N := FCurrent;
  P := FHead;
  if N = P then
  begin
    FHead := N^.Next;
    FCurrent := PListSPTRNode(FCurrent)^.Next;
    FreeMem(N^.Data);
    FreeMem(N);
    Dec(FCount);
  end
  else
  begin
    while (P <> nil) and (N <> P^.Next) do
      P := P^.Next;
    if P <> nil then
    begin
      P^.Next := N^.Next;
      FCurrent := PListSPTRNode(FCurrent)^.Next;
      FreeMem(N^.Data);
      FreeMem(N);
      Dec(FCount);
    end;
  end;
end;

{ 0x879B2C: deletes every record for which Func is True, returns the number deleted; the cursor is kept }
function TListSPTR.DeleteIf(Func: TListSPTRFunc): Integer;
var
  Save: Pointer;
  N: PListSPTRNode;
begin
  Result := 0;
  Save := FCurrent;
  N := FHead;
  while N <> nil do
  begin
    if Func(N^.Data) then
    begin
      FCurrent := N;
      DeleteCurrent;
      N := FCurrent;
      Inc(Result);
    end
    else
      N := N^.Next;
  end;
  FCurrent := Save;
end;

{ 0x879B74 }
procedure TListSPTR.Clear;
var
  N: PListSPTRNode;
begin
  if FHead <> nil then
    while FHead <> nil do
    begin
      N := FHead;
      FHead := N^.Next;
      FreeMem(N^.Data);
      FreeMem(N);
    end;
  FHead := nil;
  FTail := nil;
  FCurrent := nil;
  FCount := 0;
end;

{ 0x879BB8 }
function TListSPTR.First(Data: Pointer): Boolean;
begin
  Result := (FHead <> nil) and (Data <> nil);
  if Result then
  begin
    Move(PListSPTRNode(FHead)^.Data^, Data^, FElementSize);
    FCurrent := FHead;
  end;
end;

{ 0x879BE8 }
function TListSPTR.Next(Data: Pointer): Boolean;
begin
  Result := (FCount > 0) and (PListSPTRNode(FCurrent)^.Next <> nil) and (Data <> nil);
  if Result then
  begin
    Move(PListSPTRNode(FCurrent)^.Next^.Data^, Data^, FElementSize);
    FCurrent := PListSPTRNode(FCurrent)^.Next;
  end;
end;

function TListSPTR.Sub_00879A0C(Data: Pointer): Boolean; begin Result := Add(Data); end;
function TListSPTR.Sub_00879A7C(Data: Pointer): Boolean; begin Result := SetCurrent(Data); end;
function TListSPTR.Sub_00879AA8: Boolean; begin Result := DeleteCurrent; end;
function TListSPTR.Sub_00879B2C(Func: TListSPTRFunc): Integer; begin Result := DeleteIf(Func); end;
procedure TListSPTR.Sub_00879B74; begin Clear; end;
function TListSPTR.Sub_00879BB8(Data: Pointer): Boolean; begin Result := First(Data); end;
function TListSPTR.Sub_00879BE8(Data: Pointer): Boolean; begin Result := Next(Data); end;

{ ---------------------------------------------------------------------------------------------------------- }
{ TOSWFountainFXManager                                                                                     }
{ ---------------------------------------------------------------------------------------------------------- }

{ 0x879C28 }
procedure TOSWFountainFXManager.SetRenderer(Value: TOSWFountainFXRenderer);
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

{ 0x879C54 }
procedure TOSWFountainFXManager.RegisterClient(Client: TOSWBFountainFX);
begin
  if Client = nil then Exit;
  if FClients.IndexOf(Client) >= 0 then Exit;
  FClients.Add(Client);
  Client.FManager := Self;
end;

{ 0x879C7C }
procedure TOSWFountainFXManager.UnRegisterClient(Client: TOSWBFountainFX);
begin
  if Client = nil then Exit;
  Client.FManager := nil;
  FClients.Remove(Client);
end;

{ 0x879C90 }
procedure TOSWFountainFXManager.UnRegisterAll;
var
  I: Integer;
begin
  for I := 0 to FClients.Count - 1 do
    TOSWBFountainFX(FClients[I]).FManager := nil;
  FClients.Clear;
end;

{ 0x879CC4 }
procedure TOSWFountainFXManager.SetCadencer(Value: TOSWCadencer);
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

{ 0x879CF0: the clients look their material up again in the new library }
procedure TOSWFountainFXManager.SetMaterialLibrary(Value: TOSWMaterialLibrary);
var
  I: Integer;
  C: TOSWBFountainFX;
begin
  FMaterialLibrary := Value;
  for I := 0 to FClients.Count - 1 do
  begin
    C := TOSWBFountainFX(FClients[I]);
    C.SetLibMaterialName(C.FLibMaterialName);
  end;
end;

procedure TOSWFountainFXManager.dep_00879CC4(Value: TOSWCadencer); begin SetCadencer(Value); end;
procedure TOSWFountainFXManager.dep_00879C28(Value: TOSWFountainFXRenderer); begin SetRenderer(Value); end;
procedure TOSWFountainFXManager.dep_00879CF0(Value: TOSWMaterialLibrary); begin SetMaterialLibrary(Value); end;
procedure TOSWFountainFXManager.Sub_00879C28(Value: TOSWFountainFXRenderer); begin SetRenderer(Value); end;
procedure TOSWFountainFXManager.Sub_00879CC4(Value: TOSWCadencer); begin SetCadencer(Value); end;
procedure TOSWFountainFXManager.Sub_00879CF0(Value: TOSWMaterialLibrary); begin SetMaterialLibrary(Value); end;

{ 0x879D24 }
procedure TOSWFountainFXManager.Notification(AComponent: TComponent; Operation: TOperation);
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

{ 0x879D60 }
constructor TOSWFountainFXManager.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FClients := TList.Create;
  Sub_0089072C(Self);                                   { RegisterManager }
  FCadencer := nil;
  FRenderer := nil;
  FManagerName := '';
  FMaterialLibrary := nil;
end;

{ 0x879DC4 }
destructor TOSWFountainFXManager.Destroy;
begin
  SetCadencer(nil);
  SetRenderer(nil);
  UnRegisterAll;
  Sub_00890768(Self);                                   { DeRegisterManager }
  FClients.Free;
  inherited Destroy;
end;

{ 0x879E14 }
procedure TOSWFountainFXManager.Assign(Source: TPersistent);
var
  S: TOSWFountainFXManager;
begin
  if not (Source is TOSWFountainFXManager) then Exit;
  S := TOSWFountainFXManager(Source);
  SetCadencer(S.FCadencer);
  SetRenderer(S.FRenderer);
  FManagerName := S.FManagerName;
  SetMaterialLibrary(S.FMaterialLibrary);
end;

{ 0x879E5C }
procedure TOSWFountainFXManager.Sub_00890850(const ProgressTime: TProgressTimes);
begin
  FProgressTimes := ProgressTime;
end;

{ 0x879E6C }
function TOSWFountainFXManager.Sub_00879E6C(Value: TObject): Boolean;
begin
  Result := False;
  if Value <> nil then Result := True;
end;

{ 0x879E78 }
function TOSWFountainFXManager.Sub_00879E78(Value: TObject): Boolean;
begin
  Result := False;
  if Value <> nil then Result := True;
end;

{ ---------------------------------------------------------------------------------------------------------- }
{ TOSWBFountainFX                                                                                           }
{ ---------------------------------------------------------------------------------------------------------- }

{ The particle library item named LibManagerName becomes the manager when it is a fountain manager (0x87A0D8,
  0x87CAD4). }
procedure AttachToLibManager(FX: TOSWBFountainFX; const LibManagerName: AnsiString);
var
  Item: TXPFXItem;
begin
  if (LibManagerName <> '') and (FX.Sub_004CC5C8 <> nil) and (G008F4D4C <> nil) then
  begin
    Item := G008F4D4C.Sub_0076046C(LibManagerName);
    if (Item <> nil) and (Item.Manager <> nil) and (Item.Manager <> FX.FManager) and
      (Item.GetPFXType = pfxFountain) then
      FX.SetManager(TOSWFountainFXManager(Item.Manager));
  end;
end;

{ 0x879E84 }
procedure TOSWBFountainFX.WriteToFiler(Writer: TWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  if FManager <> nil then
    Writer.WriteString(FManager.FManagerName)
  else
    Writer.WriteString('');
  Writer.WriteBoolean(FActived);
  Writer.WriteInteger(FMaxParticles);
  Writer.WriteInteger(FAddPerTime);
  Writer.WriteInteger(FDelPerTime);
  Writer.WriteInteger(FVelocityMax);
  Writer.WriteInteger(FVelocityMin);
  Writer.WriteInteger(FAngleStartMin);
  Writer.WriteInteger(FAngleStartMax);
  Writer.WriteSingle(FFloor);
  Writer.WriteSingle(FPositionDispersion);
  Writer.Write(FPositionDispersionRange, 12);
  Writer.Write(FOffset, 12);
  Writer.Write(FScaleFactor, 12);
  Writer.Write(FDirection, 16);
  Writer.Write(FUp, 16);
  Writer.WriteSingle(FFountainSizeMin);
  Writer.WriteSingle(FFountainSizeMax);
  Writer.WriteInteger(FParticlesSizeMax);
  Writer.WriteInteger(FParticlesSizeMin);
  Writer.WriteSingle(FBoundingFactorMin);
  Writer.WriteSingle(FBoundingFactorMax);
  Writer.WriteSingle(FParticleMassMin);
  Writer.WriteSingle(FParticleMassMax);
  Writer.WriteSingle(FTimesFactorMin);                  { Double field written as Single }
  Writer.WriteSingle(FTimesFactorMax);
  Writer.WriteSingle(FLifeFactorMin);
  Writer.WriteSingle(FLifeFactorMax);
  Writer.WriteBoolean(FBounding);
  Writer.WriteBoolean(FRelative);
  Writer.Write(FColorStart, 16);
  Writer.Write(FColorEnd, 16);
  Writer.WriteBoolean(FZWrite);
  Writer.WriteBoolean(FZTest);
  Writer.WriteInteger(Ord(FBlendingMode));
  Writer.WriteInteger(Ord(FSpritesPerTexture));
  Writer.WriteString(FLibMaterialName);
  Writer.WriteSingle(FGravity);
  Writer.WriteSingle(FStartScale);
  Writer.WriteSingle(FStopScale);
  Writer.WriteSingle(FPowerScale);
  Writer.WriteSingle(FPowerColor);
end;

{ 0x87A0D8 }
procedure TOSWBFountainFX.ReadFromFiler(Reader: TReader);
var
  S: AnsiString;
begin
  inherited ReadFromFiler(Reader);
  Reader.ReadInteger;
  S := Reader.ReadString;
  AttachToLibManager(Self, S);
  FActived := Reader.ReadBoolean;
  FMaxParticles := Reader.ReadInteger;
  FAddPerTime := Reader.ReadInteger;
  FDelPerTime := Reader.ReadInteger;
  FVelocityMax := Reader.ReadInteger;
  FVelocityMin := Reader.ReadInteger;
  FAngleStartMin := Reader.ReadInteger;
  FAngleStartMax := Reader.ReadInteger;
  FFloor := Reader.ReadSingle;
  FPositionDispersion := Reader.ReadSingle;
  Reader.Read(FPositionDispersionRange, 12);
  Reader.Read(FOffset, 12);
  Reader.Read(FScaleFactor, 12);
  Reader.Read(FDirection, 16);
  Reader.Read(FUp, 16);
  FFountainSizeMin := Reader.ReadSingle;
  FFountainSizeMax := Reader.ReadSingle;
  FParticlesSizeMax := Reader.ReadInteger;
  FParticlesSizeMin := Reader.ReadInteger;
  FBoundingFactorMin := Reader.ReadSingle;
  FBoundingFactorMax := Reader.ReadSingle;
  FParticleMassMin := Reader.ReadSingle;
  FParticleMassMax := Reader.ReadSingle;
  FTimesFactorMin := Reader.ReadSingle;
  FTimesFactorMax := Reader.ReadSingle;
  FLifeFactorMin := Reader.ReadSingle;
  FLifeFactorMax := Reader.ReadSingle;
  FBounding := Reader.ReadBoolean;
  FRelative := Reader.ReadBoolean;
  Reader.Read(FColorStart, 16);
  Reader.Read(FColorEnd, 16);
  FZWrite := Reader.ReadBoolean;
  FZTest := Reader.ReadBoolean;
  FBlendingMode := TBlendingMode(Byte(Reader.ReadInteger));
  FSpritesPerTexture := TSpritesPerTexture(Byte(Reader.ReadInteger));
  SetLibMaterialName(Reader.ReadString);
  FGravity := Reader.ReadSingle;
  FStartScale := Reader.ReadSingle;
  FStopScale := Reader.ReadSingle;
  FPowerScale := Reader.ReadSingle;
  FPowerColor := Reader.ReadSingle;
  ResetParticles;
end;

{ 0x87A3B4 }
procedure TOSWBFountainFX.SetManager(Value: TOSWFountainFXManager);
begin
  if FManager = Value then Exit;
  if FManager <> nil then
    FManager.UnRegisterClient(Self);
  if Value = nil then Exit;
  Value.RegisterClient(Self);
end;

{ 0x87A3DC }
procedure TOSWBFountainFX.SetLibMaterialName(const Value: AnsiString);
begin
  FLibMaterialName := Value;
  FLibMaterial := nil;
end;

{ 0x87A3FC }
procedure TOSWBFountainFX.CreateParticles;
begin
  if FParticles <> nil then
  begin
    FNbParticles := 0;
    FreeAndNil(FParticles);
  end;
  FParticles := TListSPTR.Create(SizeOf(TFountainParticle));
end;

{ 0x87A434 }
procedure TOSWBFountainFX.ResetParticles;
begin
  if FParticles <> nil then
  begin
    FNbParticles := 0;
    FreeAndNil(FParticles);
  end;
  CreateParticles;
end;

procedure TOSWBFountainFX.Sub_0087A3B4(Value: TOSWFountainFXManager); begin SetManager(Value); end;
procedure TOSWBFountainFX.Sub_0087A3DC(const Value: AnsiString); begin SetLibMaterialName(Value); end;
procedure TOSWBFountainFX.Sub_0087A434; begin ResetParticles; end;

{ 0x87A45C }
procedure TOSWBFountainFX.Dispersion(var V: TAffineVector; const S: Single; const Range: TAffineVector);
var
  R, T: TAffineVector;
begin
  R := Range;
  Sub_004A368C(R, 2 * S, T);
  V[0] := (Random - 0.5) * T[0];
  V[1] := (Random - 0.5) * T[1];
  V[2] := (Random - 0.5) * T[2];
end;

{ 0x87A4D4 }
procedure TOSWBFountainFX.EmitParticle;
var
  P: TFountainParticle;
  K, H: Single;
  D: TAffineVector;
  AbsPos: TVector;
  R: LongInt;
begin
  if not (FActived and (FNbParticles < FMaxParticles)) then Exit;
  P.Index := FCounter;
  if FRelative then
  begin
    P.Position[0] := 0 + FOffset[0];
    P.Position[2] := 0 + FOffset[2];
    P.Position[1] := CalcFloor(@P) + FOffset[1];
  end
  else
  begin
    AbsPos := Sub_004CC5C8.Sub_004CA428;
    Sub_004A21A0(P.Position, AbsPos);
    Sub_004A23F8(P.Position, FOffset);
  end;
  Dispersion(D, FPositionDispersion, FPositionDispersionRange);
  Sub_004A2354(P.Position, D, P.Position);
  H := CalcFloor(@P);
  if P.Position[1] < H then
    P.Position[1] := H;
  R := Random(FAngleStartMax - FAngleStartMin) + FAngleStartMin;
  P.Angle := R;
  R := Random(FVelocityMax - FVelocityMin) + FVelocityMin;
  P.Speed := R * 0.1;
  K := Random * (FFountainSizeMax - FFountainSizeMin) + FFountainSizeMin;
  P.Velocity[0] := Cos(Sub_004A64E4(P.Angle)) * P.Speed * K;
  P.Velocity[1] := 0;
  P.Velocity[2] := Sin(Sub_004A64E4(P.Angle)) * P.Speed * K;
  P.Time := 0;
  P.Life := 1;
  if FBounding then
    P.Bounces := 0
  else
    P.Bounces := 1;
  R := Random(FParticlesSizeMax - FParticlesSizeMin) + FParticlesSizeMin;
  P.Size := R * 0.1;
  P.TimeFactor := Random * (FTimesFactorMax - FTimesFactorMin) + FTimesFactorMin;
  P.LifeFactor := Random * (FLifeFactorMax - FLifeFactorMin) + FLifeFactorMin;
  P.Color := FColorStart;
  P.ColorStart := FColorStart;
  P.ColorEnd := FColorEnd;
  P.Mass := Random * (FParticleMassMax - FParticleMassMin) + FParticleMassMin;
  P.BoundingFactor := Random * (FBoundingFactorMax - FBoundingFactorMin) + FBoundingFactorMin;
  if FParticles.Add(@P) then
  begin
    Inc(FNbParticles);
    Inc(FCounter);
  end;
end;

{ 0x87A770: a bounced particle whose life is over }
function IsDeadParticle(Data: Pointer): Boolean;
begin
  if (PFountainParticle(Data)^.Bounces <= 0) or (PFountainParticle(Data)^.Life > 0) then
    Result := False
  else
    Result := True;
end;

{ 0x87A790 }
procedure TOSWBFountainFX.DeleteDeadParticles;
begin
  if FActived then
    Dec(FNbParticles, FParticles.DeleteIf(IsDeadParticle));
end;

{ 0x87A7B0: particles bounce on the floor }
procedure TOSWBFountainFX.MoveBounding;
var
  P: TFountainParticle;
  L, D: Single;
begin
  if not FActived then Exit;
  if not FParticles.First(@P) then Exit;
  repeat
    L := CalcFloor(@P);
    if P.Position[1] < L then
    begin
      if P.Life > 0 then
      begin
        P.Time := 0;
        D := P.Speed * P.BoundingFactor * 0.01;
        P.Speed := P.Speed - D;
        P.Position[0] := P.Position[0] + P.Velocity[0] - D;
        P.Position[2] := P.Position[2] + P.Velocity[2] - D;
        P.Position[1] := L;
        Inc(P.Bounces);
      end;
    end
    else
    begin
      if P.Bounces > 0 then
        P.Life := P.Life - P.LifeFactor;
      P.Position[0] := P.Position[0] + P.Velocity[0];
      P.Position[1] := P.Position[1] + P.Time + P.Speed - Sqr(P.Time) * (FGravity + P.Mass);
      P.Position[2] := P.Position[2] + P.Velocity[2];
    end;
    P.Color := Sub_004A2DB0(P.ColorStart, P.ColorEnd, Sub_004A6410(Sub_004A6E64(1 - P.Life, 0, 1), FPowerColor));
    P.Time := P.Time + P.TimeFactor;
    FParticles.SetCurrent(@P);
  until not FParticles.Next(@P);
end;

{ 0x87A938: particles fall through the floor }
procedure TOSWBFountainFX.MoveFree;
var
  P: TFountainParticle;
  L: Single;
begin
  if not FActived then Exit;
  if not FParticles.First(@P) then Exit;
  repeat
    L := CalcFloor(@P);
    if P.Position[1] >= L then
    begin
      P.Life := P.Life - P.LifeFactor;
      P.Position[0] := P.Position[0] + P.Velocity[0];
      P.Position[1] := P.Position[1] + P.Time + P.Speed - Sqr(P.Time) * (FGravity + P.Mass);
      P.Position[2] := P.Position[2] + P.Velocity[2];
    end
    else
      P.Life := P.Life - P.LifeFactor;
    P.Color := Sub_004A2DB0(P.ColorStart, P.ColorEnd, Sub_004A6410(Sub_004A6E64(1 - P.Life, 0, 1), FPowerColor));
    P.Time := P.Time + P.TimeFactor;
    FParticles.SetCurrent(@P);
  until not FParticles.Next(@P);
end;

{ 0x87AA58: one camera-facing quad per particle }
procedure TOSWBFountainFX.RenderParticles(var rci: TRenderContextInfo);
var
  P: TFountainParticle;
  Alpha, S: Single;
  M: array[0..15] of Single;
  R, U0, V, U, C1, C2, C3, C4: TAffineVector;
  T: ^TQuadTexCoords;
begin
  if not FParticles.First(@P) then Exit;
  Alpha := Sub_004A6E64(Sub_004CCB68, 0, 1);
  glGetFloatv(GL_MODELVIEW_MATRIX, @M);
  R := Sub_004A2144(M[0], M[4], M[8]);
  U0 := Sub_004A2144(M[1], M[5], M[9]);
  Sub_004A328C(R);
  Sub_004A328C(U0);
  glBegin(GL_QUADS);
  repeat
    if Ord(FSpritesPerTexture) = 1 then
      T := @cFountainAtlasTexCoords[P.Index and 3]
    else
      T := @cFountainQuadTexCoords;
    Sub_004A36AC(R, P.Size * 0.5, V);
    Sub_004A36AC(U0, P.Size * 0.5, U);
    S := Sub_004A2B6C(FStartScale, FStopScale, Sub_004A6410(Sub_004A6E64(1 - P.Life, 0, 1), FPowerScale));
    Sub_004A36AC(V, S, V);
    Sub_004A36AC(U, S, U);
    Sub_004A2188(C1, P.Position[0] - (V[0] + U[0]), P.Position[1] - (V[1] + U[1]), P.Position[2] - (V[2] + U[2]));
    Sub_004A2188(C2, V[0] - U[0] + P.Position[0], V[1] - U[1] + P.Position[1], V[2] - U[2] + P.Position[2]);
    Sub_004A2188(C3, V[0] + U[0] + P.Position[0], V[1] + U[1] + P.Position[1], V[2] + U[2] + P.Position[2]);
    Sub_004A2188(C4, P.Position[0] - (V[0] - U[0]), P.Position[1] - (V[1] - U[1]), P.Position[2] - (V[2] - U[2]));
    glColor4f(P.Color[0], P.Color[1], P.Color[2], P.Life * P.Color[3] * Alpha);
    glTexCoord2fv(@T^[0]);
    glVertex3fv(@C1);
    glTexCoord2fv(@T^[1]);
    glVertex3fv(@C2);
    glTexCoord2fv(@T^[2]);
    glVertex3fv(@C3);
    glTexCoord2fv(@T^[3]);
    glVertex3fv(@C4);
    FParticles.SetCurrent(@P);
  until not FParticles.Next(@P);
  glEnd;
end;

{ 0x87ADB4 }
procedure TOSWBFountainFX.SetBlending(Mode: TBlendingMode; var rci: TRenderContextInfo);
var
  States: TOSWStateCache;
begin
  States := TOSWStateCache(rci.GLStates);
  case Ord(Mode) of
    0: begin States.Sub_0088F148(2); States.Sub_0088F148(0); end;
    1: begin States.Sub_0088F0F0(2); States.Sub_0088F0F0(0); States.Sub_0088FB78(6, 7); end;
    2: begin States.Sub_0088F0F0(2); States.Sub_0088F0F0(0); States.Sub_0088FB78(6, 1); end;
    3: begin States.Sub_0088F148(2); States.Sub_0088F0F0(0); States.Sub_0088FB34(7, 0.5); end;
    4: begin States.Sub_0088F148(2); States.Sub_0088F0F0(0); States.Sub_0088FB34(7, 1.0); end;
    5: begin States.Sub_0088F0F0(2); States.Sub_0088F0F0(0); States.Sub_0088FB78(4, 0); end;
  end;
end;

{ 0x87AEAC }
procedure TOSWBFountainFX.Sub_004CCB4C(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo);
var
  I: Integer;
  States: TOSWStateCache;
  SavedDepthMask, SavedDepthTest, SavedBlend, SavedAlphaTest, SavedCullFace, SavedLighting: Boolean;
  SavedBlendSrc, SavedBlendDst, SavedCullMode, SavedAlphaFunc: Byte;
  SavedAlphaRef: Single;
  M: TMatrix;
  LM: TOSWLibMaterial;
begin
  if (FManager = nil) or not FActived or not Sub_004CC5D8 then Exit;
  FNewTime := FManager.FProgressTimes.newTime;
  FDeltaTime := FManager.FProgressTimes.deltaTime;
  for I := 0 to FAddPerTime - 1 do
    EmitParticle;
  for I := 0 to FDelPerTime - 1 do
    DeleteDeadParticles;
  if FBounding then
    MoveBounding
  else
    MoveFree;

  States := TOSWStateCache(rci.GLStates);
  SavedDepthMask := States.DepthWriteMask;
  SavedDepthTest := TOSWState(5) in States.States;
  SavedBlend := TOSWState(2) in States.States;
  SavedAlphaTest := TOSWState(0) in States.States;
  SavedBlendSrc := Ord(States.BlendSrcAlpha);           { +131 }
  SavedBlendDst := Ord(States.BlendDstAlpha);           { +133 }
  SavedAlphaRef := States.AlphaRef;
  SavedAlphaFunc := Ord(States.AlphaFunc);
  SavedCullMode := Ord(States.CullFaceMode);
  SavedCullFace := TOSWState(4) in States.States;
  SavedLighting := TOSWState(8) in States.States;

  glPushMatrix;
  if not FZWrite then
    States.Sub_0088FAF8(False);
  if not FZTest then
    States.Sub_0088F148(5);
  SetBlending(FBlendingMode, rci);
  States.Sub_0088FC28(1);
  States.Sub_0088F0F0(4);
  States.Sub_0088F148(8);
  if (FLibMaterial = nil) and (FLibMaterialName <> '') and (FManager.FMaterialLibrary <> nil) then
    FLibMaterial := FManager.FMaterialLibrary.Sub_004F20B4(FLibMaterialName);
  LM := FLibMaterial;
  if LM <> nil then
  begin
    States.Sub_0088F8A8(0, GL_TEXTURE_2D, LongInt(LM.Material.GetTexture.Sub_004ED14C));
    States.Sub_0088EF90(20);
  end
  else
  begin
    States.Sub_0088F8A8(0, GL_TEXTURE_2D, 0);
    States.Sub_0088EFE8(20);
  end;
  Sub_004A36F8(Sub_004A2A94(FUp, FDirection), FScaleFactor[0], M[0]);
  Sub_004A36F8(FUp, FScaleFactor[1], M[1]);
  Sub_004A36F8(FDirection, FScaleFactor[2], M[2]);
  Sub_004A229C(M[3], cWHmgVector);
  glMultMatrixf(@M);
  RenderParticles(rci);
  if not FZTest then
    States.Sub_0088F0E0(5, SavedDepthTest);
  if not FZWrite then
    States.Sub_0088FAF8(SavedDepthMask);
  glPopMatrix;
  States.Sub_0088F0E0(8, SavedLighting);
  States.Sub_0088F0E0(4, SavedCullFace);
  States.Sub_0088FC28(SavedCullMode);
  States.Sub_0088F0E0(2, SavedBlend);
  States.Sub_0088F0E0(0, SavedAlphaTest);
  States.Sub_0088FB78(SavedBlendSrc, SavedBlendDst);
  States.Sub_0088FB34(SavedAlphaFunc, SavedAlphaRef);
end;

{ 0x87B1A0: renders here only when the manager has no renderer }
procedure TOSWBFountainFX.Sub_004CCB54(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo);
begin
  if (FManager <> nil) and (FManager.FRenderer = nil) then
    Sub_004CCB4C(SceneBuffer, rci);
end;

{ 0x87B1C0 }
function TOSWBFountainFX.CalcFloor(P: PFountainParticle): Single;
var
  V: Single;
begin
  if Assigned(FOnCalcFloor) then
  begin
    FOnCalcFloor(Self, P, V);
    Result := V + FFloor;
  end
  else
    Result := FFloor;
end;

{ 0x87B200 }
constructor TOSWBFountainFX.Create(AOwner: TOSWCollection);
begin
  inherited Create(AOwner);
  FNewTime := 0;
  FDeltaTime := 0;
  FActived := True;
  FNbParticles := 0;
  FMaxParticles := 150;
  FAddPerTime := 1;
  FDelPerTime := 1;
  FVelocityMin := 14;
  FVelocityMax := 15;
  FAngleStartMin := 0;
  FAngleStartMax := 360;
  FFloor := 0;
  FPositionDispersion := 0;
  FPositionDispersionRange := cXYZVector;
  FOffset := cNullVector;
  FScaleFactor := cXYZVector;
  FDirection := cZHmgVector;
  FUp := cYHmgVector;
  FFountainSizeMin := 0.2;
  FFountainSizeMax := 0.2;
  FParticlesSizeMin := 20;
  FParticlesSizeMax := 40;
  FBoundingFactorMin := 55;
  FBoundingFactorMax := 55;
  FParticleMassMin := 5;
  FParticleMassMax := 5;
  FTimesFactorMin := 0.005;
  FTimesFactorMax := 0.005;
  FLifeFactorMin := 0.005;
  FLifeFactorMax := 0.005;
  FBounding := False;
  FRelative := False;
  FColorStart := cColorWhite;
  FColorEnd := cColorWhite;
  FZWrite := False;
  FZTest := True;
  FBlendingMode := TBlendingMode(2);
  FSpritesPerTexture := TSpritesPerTexture(0);
  FLibMaterialName := '';
  FLibMaterial := nil;
  FGravity := 9.81;
  FStartScale := 1;
  FStopScale := 1;
  FPowerScale := 0.5;
  FPowerColor := 0.5;
  FCounter := 0;
  FOnCalcFloor := nil;
  CreateParticles;
end;

{ 0x87B434 }
destructor TOSWBFountainFX.Destroy;
begin
  FNbParticles := 0;
  if FParticles <> nil then
    FreeAndNil(FParticles);
  SetManager(nil);
  inherited Destroy;
end;

{ 0x87B47C }
procedure TOSWBFountainFX.CopyParameters(Source: TPersistent);
var
  S: TOSWBFountainFX;
begin
  if not (Source is TOSWBFountainFX) then Exit;
  S := TOSWBFountainFX(Source);
  FActived := S.FActived;
  FMaxParticles := S.FMaxParticles;
  FAddPerTime := S.FAddPerTime;
  FDelPerTime := S.FDelPerTime;
  FVelocityMax := S.FVelocityMax;
  FVelocityMin := S.FVelocityMin;
  FAngleStartMin := S.FAngleStartMin;
  FAngleStartMax := S.FAngleStartMax;
  FFloor := S.FFloor;
  FPositionDispersion := S.FPositionDispersion;
  FPositionDispersionRange := S.FPositionDispersionRange;
  FOffset := S.FOffset;
  FScaleFactor := S.FScaleFactor;
  FDirection := S.FDirection;
  FUp := S.FUp;
  FFountainSizeMin := S.FFountainSizeMin;
  FFountainSizeMax := S.FFountainSizeMax;
  FParticlesSizeMax := S.FParticlesSizeMax;
  FParticlesSizeMin := S.FParticlesSizeMin;
  FBoundingFactorMin := S.FBoundingFactorMin;
  FBoundingFactorMax := S.FBoundingFactorMax;
  FParticleMassMin := S.FParticleMassMin;
  FParticleMassMax := S.FParticleMassMax;
  FTimesFactorMin := S.FTimesFactorMin;
  FTimesFactorMax := S.FTimesFactorMax;
  FLifeFactorMin := S.FLifeFactorMin;
  FLifeFactorMax := S.FLifeFactorMax;
  FBounding := S.FBounding;
  FRelative := S.FRelative;
  FColorStart := S.FColorStart;
  FColorEnd := S.FColorEnd;
  FZWrite := S.FZWrite;
  FZTest := S.FZTest;
  FBlendingMode := S.FBlendingMode;
  FSpritesPerTexture := S.FSpritesPerTexture;
  SetLibMaterialName(S.FLibMaterialName);
  FGravity := S.FGravity;
  FStartScale := S.FStartScale;
  FStopScale := S.FStopScale;
  FPowerScale := S.FPowerScale;
  FPowerColor := S.FPowerColor;
  FOnCalcFloor := S.FOnCalcFloor;
end;

{ 0x87B6A8 }
procedure TOSWBFountainFX.Assign(Source: TPersistent);
var
  S: TOSWBFountainFX;
begin
  if Source is TOSWBFountainFX then
  begin
    S := TOSWBFountainFX(Source);
    SetManager(S.FManager);
    CopyParameters(Source);
    FCounter := S.FCounter;
    FNewTime := S.FNewTime;
    FDeltaTime := S.FDeltaTime;
    ResetParticles;
  end;
  inherited Assign(Source);
end;

{ 0x87B720 }
class function TOSWBFountainFX.FriendlyName: AnsiString;
begin
  Result := 'FountainFX';
end;

{ 0x87B748 }
class function TOSWBFountainFX.FriendlyDescription: AnsiString;
begin
  Result := 'Fountain FX';
end;

{ 0x87B770 }
procedure TOSWBFountainFX.Sub_004CC784(const AName: AnsiString; Value: Boolean);
begin
  if SameText(AName, 'Actived') then FActived := Value
  else if SameText(AName, 'Bounding') then FBounding := Value
  else if SameText(AName, 'Relative') then FRelative := Value
  else if SameText(AName, 'ZWrite') then FZWrite := Value
  else if SameText(AName, 'ZTest') then FZTest := Value
  else if SameText(AName, 'OnCalcFloor') then
  begin
    if not Value then
      FOnCalcFloor := nil;
  end;
end;

{ 0x87B884 }
procedure TOSWBFountainFX.Sub_004CC790(const AName: AnsiString; Value: Integer);
begin
  if SameText(AName, 'MaxParticles') then FMaxParticles := Value
  else if SameText(AName, 'AddPerTime') then FAddPerTime := Value
  else if SameText(AName, 'DelPerTime') then FDelPerTime := Value
  else if SameText(AName, 'VelocityMax') then FVelocityMax := Value
  else if SameText(AName, 'VelocityMin') then FVelocityMin := Value
  else if SameText(AName, 'AngleStartMax') then FAngleStartMax := Value
  else if SameText(AName, 'AngleStartMin') then FAngleStartMin := Value
  else if SameText(AName, 'ParticlesSizeMax') then FParticlesSizeMax := Value
  else if SameText(AName, 'ParticlesSizeMin') then FParticlesSizeMin := Value;
end;

{ 0x87BA2C }
procedure TOSWBFountainFX.Sub_004CC788(const AName: AnsiString; Value: Single);
begin
  if SameText(AName, 'Floor') then FFloor := Value
  else if SameText(AName, 'PositionDispersion') then FPositionDispersion := Value
  else if SameText(AName, 'FountainSizeMin') then FFountainSizeMin := Value
  else if SameText(AName, 'FountainSizeMax') then FFountainSizeMax := Value
  else if SameText(AName, 'BoundingFactorMin') then FBoundingFactorMin := Value
  else if SameText(AName, 'BoundingFactorMax') then FBoundingFactorMax := Value
  else if SameText(AName, 'ParticleMassMin') then FParticleMassMin := Value
  else if SameText(AName, 'ParticleMassMax') then FParticleMassMax := Value
  else if SameText(AName, 'TimesFactorMin') then FTimesFactorMin := Value
  else if SameText(AName, 'TimesFactorMax') then FTimesFactorMax := Value
  else if SameText(AName, 'LifeFactorMin') then FLifeFactorMin := Value
  else if SameText(AName, 'LifeFactorMax') then FLifeFactorMax := Value
  else if SameText(AName, 'Gravity') then FGravity := Value
  else if SameText(AName, 'StartScale') then FStartScale := Value
  else if SameText(AName, 'StopScale') then FStopScale := Value
  else if SameText(AName, 'PowerScale') then FPowerScale := Value
  else if SameText(AName, 'PowerColor') then FPowerColor := Value
  else if SameText(AName, 'NewTime') then FNewTime := Value
  else if SameText(AName, 'DeltaTime') then FDeltaTime := Value;
end;

{ 0x87BE0C }
procedure TOSWBFountainFX.Sub_004CC794(const AName: AnsiString; const Value: AnsiString);
begin
  if SameText(AName, 'BlendingMode') then
    FBlendingMode := TBlendingMode(Byte(Sub_00895358(cOSWBlendingModeNames, Value, Ord(FBlendingMode))))
  else if SameText(AName, 'LibMaterialName') then
    FLibMaterialName := Value
  else if SameText(AName, 'SpritesPerTexture') then
    FSpritesPerTexture := TSpritesPerTexture(Byte(Sub_00895358(G008FAF8C, Value, Ord(FSpritesPerTexture))));
end;

{ 0x87BF24 }
procedure TOSWBFountainFX.Sub_004CC7BC(const AName: AnsiString; X, Y, Z, W: Single);
begin
  if SameText(AName, 'ColorStart') then FColorStart := Sub_004A21E8(X, Y, Z, W)
  else if SameText(AName, 'ColorEnd') then FColorEnd := Sub_004A21E8(X, Y, Z, W)
  else if SameText(AName, 'Direction') then FDirection := Sub_004A21E8(X, Y, Z, W)
  else if SameText(AName, 'Up') then FUp := Sub_004A21E8(X, Y, Z, W);
end;

{ 0x87C04C }
procedure TOSWBFountainFX.Sub_004CC7C4(const AName: AnsiString; X, Y, Z: Single);
begin
  if SameText(AName, 'PositionDispersionRange') then FPositionDispersionRange := Sub_004A2144(X, Y, Z)
  else if SameText(AName, 'Offset') then FOffset := Sub_004A2144(X, Y, Z)
  else if SameText(AName, 'ScaleFactor') then FScaleFactor := Sub_004A2144(X, Y, Z);
end;

{ 0x87C144 }
function TOSWBFountainFX.Sub_004CC728(const AName: AnsiString): Boolean;
begin
  Result := False;
  if SameText(AName, 'Actived') then Result := FActived
  else if SameText(AName, 'Bounding') then Result := FBounding
  else if SameText(AName, 'Relative') then Result := FRelative
  else if SameText(AName, 'ZWrite') then Result := FZWrite
  else if SameText(AName, 'ZTest') then Result := FZTest
  else if SameText(AName, 'OnCalcFloor') then Result := Assigned(FOnCalcFloor);
end;

{ 0x87C250 }
function TOSWBFountainFX.Sub_004CC738(const AName: AnsiString): Integer;
begin
  Result := 0;
  if SameText(AName, 'NbParticles') then Result := FNbParticles
  else if SameText(AName, 'MaxParticles') then Result := FMaxParticles
  else if SameText(AName, 'AddPerTime') then Result := FAddPerTime
  else if SameText(AName, 'DelPerTime') then Result := FDelPerTime
  else if SameText(AName, 'VelocityMax') then Result := FVelocityMax
  else if SameText(AName, 'VelocityMin') then Result := FVelocityMin
  else if SameText(AName, 'AngleStartMax') then Result := FAngleStartMax
  else if SameText(AName, 'AngleStartMin') then Result := FAngleStartMin
  else if SameText(AName, 'ParticlesSizeMax') then Result := FParticlesSizeMax
  else if SameText(AName, 'ParticlesSizeMin') then Result := FParticlesSizeMin;
end;

{ 0x87C424 }
function TOSWBFountainFX.Sub_004CC72C(const AName: AnsiString): Single;
begin
  Result := 0;
  if SameText(AName, 'Floor') then Result := FFloor
  else if SameText(AName, 'PositionDispersion') then Result := FPositionDispersion
  else if SameText(AName, 'FountainSizeMin') then Result := FFountainSizeMin
  else if SameText(AName, 'FountainSizeMax') then Result := FFountainSizeMax
  else if SameText(AName, 'BoundingFactorMin') then Result := FBoundingFactorMin
  else if SameText(AName, 'BoundingFactorMax') then Result := FBoundingFactorMax
  else if SameText(AName, 'ParticleMassMin') then Result := FParticleMassMin
  else if SameText(AName, 'ParticleMassMax') then Result := FParticleMassMax
  else if SameText(AName, 'TimesFactorMin') then Result := FTimesFactorMin
  else if SameText(AName, 'TimesFactorMax') then Result := FTimesFactorMax
  else if SameText(AName, 'LifeFactorMin') then Result := FLifeFactorMin
  else if SameText(AName, 'LifeFactorMax') then Result := FLifeFactorMax
  else if SameText(AName, 'Gravity') then Result := FGravity
  else if SameText(AName, 'StartScale') then Result := FStartScale
  else if SameText(AName, 'StopScale') then Result := FStopScale
  else if SameText(AName, 'PowerScale') then Result := FPowerScale
  else if SameText(AName, 'PowerColor') then Result := FPowerColor
  else if SameText(AName, 'NewTime') then Result := FNewTime
  else if SameText(AName, 'DeltaTime') then Result := FDeltaTime;
end;

{ 0x87C804 }
function TOSWBFountainFX.Sub_004CC73C(const AName: AnsiString): AnsiString;
begin
  Result := '';
  if SameText(AName, 'BlendingMode') then Result := cOSWBlendingModeNames[FBlendingMode]
  else if SameText(AName, 'LibMaterialName') then Result := FLibMaterialName
  else if SameText(AName, 'SpritesPerTexture') then Result := G008FAF8C[FSpritesPerTexture];
end;

{ 0x87C8D0 }
procedure TOSWBFountainFX.Sub_004CC748(const AName: AnsiString; var X, Y, Z, W: Single);
begin
  if SameText(AName, 'ColorStart') then
  begin
    X := FColorStart[0]; Y := FColorStart[1]; Z := FColorStart[2]; W := FColorStart[3];
  end
  else if SameText(AName, 'ColorEnd') then
  begin
    X := FColorEnd[0]; Y := FColorEnd[1]; Z := FColorEnd[2]; W := FColorEnd[3];
  end
  else if SameText(AName, 'Direction') then
  begin
    X := FDirection[0]; Y := FDirection[1]; Z := FDirection[2]; W := FDirection[3];
  end
  else if SameText(AName, 'Up') then
  begin
    X := FUp[0]; Y := FUp[1]; Z := FUp[2]; W := FUp[3];
  end;
end;

{ 0x87CA08 }
procedure TOSWBFountainFX.Sub_004CC768(const AName: AnsiString; var X, Y, Z: Single);
begin
  if SameText(AName, 'PositionDispersionRange') then
  begin
    X := FPositionDispersionRange[0]; Y := FPositionDispersionRange[1]; Z := FPositionDispersionRange[2];
  end
  else if SameText(AName, 'Offset') then
  begin
    X := FOffset[0]; Y := FOffset[1]; Z := FOffset[2];
  end
  else if SameText(AName, 'ScaleFactor') then
  begin
    X := FScaleFactor[0]; Y := FScaleFactor[1]; Z := FScaleFactor[2];
  end;
end;

{ 0x87CAD4 }
function TOSWBFountainFX.Sub_004CC5FC(Node: TOSWParserStruct): Boolean;
begin
  if Node = nil then
  begin
    Result := False;
    Exit;
  end;
  Name := Node.Sub_00896BAC('LibSourceName', Name);
  AttachToLibManager(Self, Node.Sub_00896BAC('LibManagerName', ''));
  FActived := Node.Sub_008967B4('Actived', FActived);
  FMaxParticles := Node.Sub_00896A8C('MaxParticles', FMaxParticles);
  FAddPerTime := Node.Sub_00896A8C('AddPerTime', FAddPerTime);
  FDelPerTime := Node.Sub_00896A8C('DelPerTime', FDelPerTime);
  FVelocityMax := Node.Sub_00896A8C('VelocityMax', FVelocityMax);
  FVelocityMin := Node.Sub_00896A8C('VelocityMin', FVelocityMin);
  FAngleStartMin := Node.Sub_00896A8C('AngleStartMin', FAngleStartMin);
  FAngleStartMax := Node.Sub_00896A8C('AngleStartMax', FAngleStartMax);
  FFloor := Node.Sub_00896B1C('Floor', FFloor);
  FPositionDispersion := Node.Sub_00896B1C('PositionDispersion', FPositionDispersion);
  FPositionDispersionRange := Node.Sub_008974F4('PositionDispersionRange', FPositionDispersionRange, 3);
  FOffset := Node.Sub_008974F4('Offset', FOffset, 3);
  FScaleFactor := Node.Sub_008974F4('ScaleFactor', FScaleFactor, 3);
  FDirection := Node.Sub_00896CD4('Direction', FDirection, 4);
  FUp := Node.Sub_00896CD4('Up', FUp, 4);
  FFountainSizeMin := Node.Sub_00896B1C('FountainSizeMin', FFountainSizeMin);
  FFountainSizeMax := Node.Sub_00896B1C('FountainSizeMax', FFountainSizeMax);
  FParticlesSizeMax := Node.Sub_00896A8C('ParticlesSizeMax', FParticlesSizeMax);
  FParticlesSizeMin := Node.Sub_00896A8C('ParticlesSizeMin', FParticlesSizeMin);
  FBoundingFactorMin := Node.Sub_00896B1C('BoundingFactorMin', FBoundingFactorMin);
  FBoundingFactorMax := Node.Sub_00896B1C('BoundingFactorMax', FBoundingFactorMax);
  FParticleMassMin := Node.Sub_00896B1C('ParticleMassMin', FParticleMassMin);
  FParticleMassMax := Node.Sub_00896B1C('ParticleMassMax', FParticleMassMax);
  FTimesFactorMin := Node.Sub_00896B1C('TimesFactorMin', FTimesFactorMin);
  FTimesFactorMax := Node.Sub_00896B1C('TimesFactorMax', FTimesFactorMax);
  FLifeFactorMin := Node.Sub_00896B1C('LifeFactorMin', FLifeFactorMin);
  FLifeFactorMax := Node.Sub_00896B1C('LifeFactorMax', FLifeFactorMax);
  FBounding := Node.Sub_008967B4('Bounding', FBounding);
  FRelative := Node.Sub_008967B4('Relative', FRelative);
  FColorStart := Node.Sub_00896CD4('ColorStart', FColorStart, 4);
  FColorEnd := Node.Sub_00896CD4('ColorEnd', FColorEnd, 4);
  FZWrite := Node.Sub_008967B4('ZWrite', FZWrite);
  FZTest := Node.Sub_008967B4('ZTest', FZTest);
  FBlendingMode := TBlendingMode(Byte(Sub_00895358(cOSWBlendingModeNames,
    Node.Sub_00896BAC('BlendingMode', cOSWBlendingModeNames[FBlendingMode]), Ord(FBlendingMode))));
  FSpritesPerTexture := TSpritesPerTexture(Byte(Sub_00895358(G008FAF8C,
    Node.Sub_00896BAC('SpritesPerTexture', G008FAF8C[FSpritesPerTexture]), Ord(FSpritesPerTexture))));
  SetLibMaterialName(Node.Sub_00896BAC('LibMaterialName', FLibMaterialName));
  FGravity := Node.Sub_00896B1C('Gravity', FGravity);
  FStartScale := Node.Sub_00896B1C('StartScale', FStartScale);
  FStopScale := Node.Sub_00896B1C('StopScale', FStopScale);
  FPowerScale := Node.Sub_00896B1C('PowerScale', FPowerScale);
  FPowerColor := Node.Sub_00896B1C('PowerColor', FPowerColor);
  ResetParticles;
  Result := True;
end;

{ 0x87D3F8 }
function TOSWBFountainFX.Sub_004CC670(Node: TOSWParserStruct): Boolean;
begin
  if Node = nil then
  begin
    Result := False;
    Exit;
  end;
  Node.Sub_008971C4('ClassName', ClassName);
  Node.Sub_008971C4('Name', Name);
  Node.Sub_008971C4('LibSourceName', Name);
  if FManager <> nil then
    Node.Sub_008971C4('LibManagerName', FManager.FManagerName);
  Node.Sub_00896E90('Actived', FActived);
  Node.Sub_008970B0('MaxParticles', FMaxParticles);
  Node.Sub_008970B0('AddPerTime', FAddPerTime);
  Node.Sub_008970B0('DelPerTime', FDelPerTime);
  Node.Sub_008970B0('VelocityMax', FVelocityMax);
  Node.Sub_008970B0('VelocityMin', FVelocityMin);
  Node.Sub_008970B0('AngleStartMin', FAngleStartMin);
  Node.Sub_008970B0('AngleStartMax', FAngleStartMax);
  Node.Sub_0089713C('Floor', FFloor);
  Node.Sub_0089713C('PositionDispersion', FPositionDispersion);
  Node.Sub_00897600('PositionDispersionRange', FPositionDispersionRange, 3);
  Node.Sub_00897600('Offset', FOffset, 3);
  Node.Sub_00897600('ScaleFactor', FScaleFactor, 3);
  Node.Sub_008972DC('Direction', FDirection, 4);
  Node.Sub_008972DC('Up', FUp, 4);
  Node.Sub_0089713C('FountainSizeMin', FFountainSizeMin);
  Node.Sub_0089713C('FountainSizeMax', FFountainSizeMax);
  Node.Sub_008970B0('ParticlesSizeMax', FParticlesSizeMax);
  Node.Sub_008970B0('ParticlesSizeMin', FParticlesSizeMin);
  Node.Sub_0089713C('BoundingFactorMin', FBoundingFactorMin);
  Node.Sub_0089713C('BoundingFactorMax', FBoundingFactorMax);
  Node.Sub_0089713C('ParticleMassMin', FParticleMassMin);
  Node.Sub_0089713C('ParticleMassMax', FParticleMassMax);
  Node.Sub_0089713C('TimesFactorMin', FTimesFactorMin);
  Node.Sub_0089713C('TimesFactorMax', FTimesFactorMax);
  Node.Sub_0089713C('LifeFactorMin', FLifeFactorMin);
  Node.Sub_0089713C('LifeFactorMax', FLifeFactorMax);
  Node.Sub_00896E90('Bounding', FBounding);
  Node.Sub_00896E90('Relative', FRelative);
  Node.Sub_008972DC('ColorStart', FColorStart, 4);
  Node.Sub_008972DC('ColorEnd', FColorEnd, 4);
  Node.Sub_00896E90('ZWrite', FZWrite);
  Node.Sub_00896E90('ZTest', FZTest);
  Node.Sub_008971C4('BlendingMode', cOSWBlendingModeNames[FBlendingMode]);
  Node.Sub_008971C4('SpritesPerTexture', G008FAF8C[FSpritesPerTexture]);
  Node.Sub_008971C4('LibMaterialName', FLibMaterialName);
  Node.Sub_0089713C('Gravity', FGravity);
  Node.Sub_0089713C('StartScale', FStartScale);
  Node.Sub_0089713C('StopScale', FStopScale);
  Node.Sub_0089713C('PowerScale', FPowerScale);
  Node.Sub_0089713C('PowerColor', FPowerColor);
  Result := True;
end;

{ ---------------------------------------------------------------------------------------------------------- }
{ TOSWFountainFXRenderer                                                                                    }
{ ---------------------------------------------------------------------------------------------------------- }

{ 0x87DB6C }
procedure TOSWFountainFXRenderer.RegisterManager(Manager: TOSWFountainFXManager);
begin
  if FManagerList.IndexOf(Manager) = -1 then
    FManagerList.Add(Manager);
end;

{ 0x87DB94 }
procedure TOSWFountainFXRenderer.UnRegisterManager(Manager: TOSWFountainFXManager);
begin
  FManagerList.Remove(Manager);
end;

{ 0x87DBA0 }
procedure TOSWFountainFXRenderer.UnRegisterAll;
begin
  while FManagerList.Count > 0 do
    TOSWFountainFXManager(FManagerList[FManagerList.Count - 1]).SetRenderer(nil);
end;

procedure TOSWFountainFXRenderer.Sub_0087DB6C(Manager: TOSWFountainFXManager); begin RegisterManager(Manager); end;
procedure TOSWFountainFXRenderer.Sub_0087DB94(Manager: TOSWFountainFXManager); begin UnRegisterManager(Manager); end;
procedure TOSWFountainFXRenderer.Sub_0087DBA0; begin UnRegisterAll; end;

{ 0x87DBCC }
constructor TOSWFountainFXRenderer.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ObjectStyle := ObjectStyle + [osDirectDraw, osNoVisibilityCulling]; { or $09 }
  FManagerList := TPersistentObjectList.Create;
end;

{ 0x87DC24 }
destructor TOSWFountainFXRenderer.Destroy;
begin
  UnRegisterAll;
  FManagerList.Free;
  inherited Destroy;
end;

{ 0x87DC5C }
procedure TOSWFountainFXRenderer.Sub_004C9A0C(var rci: TRenderContextInfo);
var
  I, J: Integer;
  Manager: TOSWFountainFXManager;
  FX: TOSWBFountainFX;
begin
  glMatrixMode(GL_MODELVIEW);
  glPushMatrix;
  for I := FManagerList.Count - 1 downto 0 do
  begin
    Manager := TOSWFountainFXManager(FManagerList.List^[I]);
    for J := Manager.FClients.Count - 1 downto 0 do
    begin
      FX := TOSWBFountainFX(Manager.FClients[J]);
      glLoadMatrixf(PGLfloat(rci.modelViewMatrix));
      if FX.FRelative then
        glMultMatrixf(PGLfloat(FX.Sub_004CC5C8.Sub_004CA154));
      FX.Sub_004CCB4C(TOSWScene(rci.scene).CurrentBuffer, rci);
    end;
  end;
  glPopMatrix;
end;

initialization
  { 0x87DD58 }
  RegisterOSWCollectionItemClass(TOSWBFountainFX);

finalization
  { 0x87DD1C }
  UnregisterOSWCollectionItemClass(TOSWBFountainFX);

end.
