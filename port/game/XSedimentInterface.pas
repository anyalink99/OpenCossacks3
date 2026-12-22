unit XSedimentInterface;
{$I oc3.inc}

{ Sediment particles (rain, snow, dust...) of the game (native unit XSedimentInterface, RTTI/IDR unit name).
  Ported from this repository's decomp/ recovery and the disassembly of decomp/game-g/cossacks.exe.

  Classes (VMT, parent, InstanceSize in the game image):
    TXParticleItem        0x5944CC  TCollectionItem       $84  one particle definition (published properties)
    TXParticleCollection  0x5948FC  TCollection           $1C  the particle definitions of a cube
    TXParticleCube        0x5949F4  TOSWBaseSceneObject   $E8  a box of particles that follows the camera
    TXParticleCubeManager 0x594C94  TObject               $20  owns the cubes and their material library

  Virtual slots overridden by TXParticleCube (VMT index: own implementation / introducing implementation):
    11 Create (TComponent)   12 DoProgress 0x5962C4 (OSWMisc 0x890850)   38 DoRender 0x5958B0 (OSWScene 0x4CBF58)
  TXParticleItem overrides slot 2 Assign (0x594E5C) and slot 7, the virtual constructor of TCollectionItem.

  Floating point: the original evaluates every expression on the x87 FPU and rounds only when it stores a
  Single; the helpers below keep the intermediate values in Extended in the same order.

  The unit's initialization (0x596FD8) and finalization (0x596FA8) only maintain the compiler's unit
  initialization counter; there is no unit state. }

interface

uses
  Classes, SysUtils, OC3Random, OSWVectorTypes, OSWVectorLists, OSWPersistentClasses, OSWMisc, OSWTexture,
  OSWScene, OSWState, OSWSerializer, OSWApplicationFileIO, OSWOpenGL, OSWGeometry, XAir, XDateTimeManager,
  XMaterialLibraryInterface;

type
  { native TypeInfo 0x594434 (EnumUnitName XSedimentInterface) }
  TXBillboardType = (btNone, btBillboard, btYOnly);

  TXParticleCubeManager = class;

  { one particle definition: material, size, motion, weather and month window }
  TXParticleItem = class(TCollectionItem)
  private
    FName: String;                               { 0C }
    FLibMaterialName: String;                    { 10 }
    FHeight: Single;                             { 14 }
    FWidth: Single;                              { 18 }
    FAlphaChannel: Single;                       { 1C }
    FNoZWrite: Boolean;                          { 20 }
    FMirrorU: Boolean;                           { 21 }
    FMirrorV: Boolean;                           { 22 }
    FWindInteraction: Boolean;                   { 23 }
    FWeatherInteraction: Boolean;                { 24 }
    FRotation: Single;                           { 28 }
    FRotationSpeed: Single;                      { 2C }
    FSpiralRotatingRadius: Single;               { 30 }
    FSpiralRotatingSpeed: Single;                { 34 }
    FCreatingCubeStart: TAffineVector;           { 38 }
    FCreatingCubeEnd: TAffineVector;             { 44 }
    FMoveDirection: TAffineVector;               { 50 }
    FBillboardType: TXBillboardType;             { 5C }
    FWeatherStart: Word;                         { 5E }
    FWeatherEnd: Word;                           { 60 }
    FMonthStart: Word;                           { 62 }
    FMonthEnd: Word;                             { 64 }
    FSpeed: Single;                              { 68 }
    FCount: LongInt;                             { 6C }
    FCameraSpeedFactor: Single;                  { 70 }
    FPositions: TAffineVectorList;               { 74 }
    FCurrentDirection: TAffineVector;            { 78 normalized last motion of the particles }
  public
    constructor Create(Collection: TCollection); override;
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
    procedure Sub_00594F7C;
    procedure SetCount(Value: LongInt);
    procedure Sub_00595074(Value: LongInt); inline;
    function Sub_00595078(Struct: TOSWParserStruct): Boolean;
  published
    property Name: String read FName write FName;
    property LibMaterialName: String read FLibMaterialName write FLibMaterialName;
    property Width: Single read FWidth write FWidth;
    property Height: Single read FHeight write FHeight;
    property AlphaChannel: Single read FAlphaChannel write FAlphaChannel;
    property NoZWrite: Boolean read FNoZWrite write FNoZWrite;
    property MirrorU: Boolean read FMirrorU write FMirrorU;
    property MirrorV: Boolean read FMirrorV write FMirrorV;
    property WindInteraction: Boolean read FWindInteraction write FWindInteraction;
    property WeatherInteraction: Boolean read FWeatherInteraction write FWeatherInteraction;
    property Rotation: Single read FRotation write FRotation;
    property RotationSpeed: Single read FRotationSpeed write FRotationSpeed;
    property SpiralRotatingRadius: Single read FSpiralRotatingRadius write FSpiralRotatingRadius;
    property SpiralRotatingSpeed: Single read FSpiralRotatingSpeed write FSpiralRotatingSpeed;
    property BillboardType: TXBillboardType read FBillboardType write FBillboardType;
    property WeatherStart: Word read FWeatherStart write FWeatherStart;
    property WeatherEnd: Word read FWeatherEnd write FWeatherEnd;
    property MonthStart: Word read FMonthStart write FMonthStart;
    property MonthEnd: Word read FMonthEnd write FMonthEnd;
    property Speed: Single read FSpeed write FSpeed;
    property Count: LongInt read FCount write SetCount;
    property CameraSpeedFactor: Single read FCameraSpeedFactor write FCameraSpeedFactor;
    property Positions: TAffineVectorList read FPositions;
  end;

  TXParticleCollection = class(TCollection)
  private
    FFileName: String;                           { 18 }
  public
    constructor Create;
    function Sub_00595684: TXParticleItem;
    function Sub_0059569C(Index: LongInt): TXParticleItem;
    procedure Sub_005956C4(const FileName: String);
    procedure Sub_00595730(Stream: TStream);
  published
    property FileName: String read FFileName;
  end;

  TXParticleCube = class(TOSWBaseSceneObject)
  private
    FName: String;                               { A0 }
    FActive: Boolean;                            { A4 }
    FWidth: Single;                              { A8 }
    FHeight: Single;                             { AC }
    FDepth: Single;                              { B0 }
    FAutoOffsetFromCamera: Boolean;              { B4 }
    FParticleCollection: TXParticleCollection;   { B8 }
    FParticleCubeManager: TXParticleCubeManager; { BC }
    FVectors: TAffineVectorList;                 { C0 created and destroyed here, not used by this unit }
    FTotalTime: Double;                          { C8 sum of the progress delta times }
    FPrevCameraPos: TAffineVector;               { D0 camera position of the previous frame }
    FCameraPos: TAffineVector;                   { DC camera position of the current frame }
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Sub_00890850(const ProgressTime: TProgressTimes); override;
    procedure Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override;
    procedure Sub_00595830;
    function Sub_00596A10(Struct: TOSWParserStruct): Boolean;
  published
    property Name: String read FName write FName;
    property Visible;
    property Active: Boolean read FActive write FActive;
    property Width: Single read FWidth write FWidth;
    property Height: Single read FHeight write FHeight;
    property Depth: Single read FDepth write FDepth;
    property AutoOffsetFromCamera: Boolean read FAutoOffsetFromCamera write FAutoOffsetFromCamera;
    property ParticleCollection: TXParticleCollection read FParticleCollection write FParticleCollection;
    property ParticleCubeManager: TXParticleCubeManager read FParticleCubeManager write FParticleCubeManager;
  end;

  { the cube manager (layout from the type skeleton) }
  TXParticleCubeManager = class(TObject)
  public { t7b: FAir written by XRenderer 0x5DAB28 }
    FAir: TXAir; { 04 }
  private
    FVisible: Boolean; { 08 }
    FFileName: String; { 0C }
    FReserved10: Cardinal; { 10 }
    FCubes: TPersistentObjectList; { 14 }
    FMaterialLibraryInterface: TXMaterialLibraryInterface; { 18 }
    FMaterialLibraryFileName: String; { 1C }
  public
    constructor Create;
    destructor Destroy; override;
    procedure Sub_00596CCC(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean);
    procedure Sub_00596D24(const ProgressTime: TProgressTimes);
    procedure Sub_00596D54;
    function Sub_00596D6C: TXParticleCube;
    function Sub_00596D9C(Index: LongInt): TXParticleCube;
    function Sub_00596DB0(Index: LongInt): TXParticleCube;
    function Sub_00596DC4(const Name: String): LongInt;
    function Sub_00596E48(const Name: String): TXParticleCube;
    function GetCount: LongInt;
    function Sub_00596ED4: LongInt; inline;
    procedure Sub_00596EDC(const FileName: String);
    procedure Sub_00596F48(Stream: TStream);
    property MaterialLibraryInterface: TXMaterialLibraryInterface read FMaterialLibraryInterface;
  end;

implementation

uses
  D7Compare;

const
  { TGLState ordinals passed to the state cache (GLScene order: stAlphaTest, stAutoNormal, stBlend,
    stColorMaterial, stCullFace, ...) }
  stBlend = 2;
  stCullFace = 4;

  GL_CURRENT_COLOR_ = $0B00;
  GL_MODELVIEW_MATRIX_ = $0BA6;

  { single constants of the image, by their bits }
  cOneFifteenthBits: Cardinal = $3D888889;       { 0x5953B3 / 0x595056: 1/15 }
  cPIdiv180Bits: Cardinal = $3C8EFA35;           { 0x8F4BE0 }

  { 0x8F4A98 (reached through the pointer at 0x8FC308): the homogeneous null point }
  cNullHmgPoint: TVector = (0, 0, 0, 1);

{ ---- tiny vector routines of OSWGeometry, same arithmetic (x87: Extended intermediates) ---- }

{ value conversions to the FPU type (an explicit Extended(...) cast is refused where Extended = Double) }
function Ext(const S: Single): Extended; overload; inline;
begin
  Result := S;
end;

function Ext(const D: Double): Extended; overload; inline;
begin
  Result := D;
end;

function Ext(const I: LongInt): Extended; overload; inline;
begin
  Result := I;
end;

function BitsToSingle(const Bits: Cardinal): Single; inline;
begin
  Result := PSingle(@Bits)^;
end;

{ 0x4A22F4 / 0x4A2188 }
procedure SetVector(var V: TAffineVector; X, Y, Z: Single);
begin
  V[0] := X;
  V[1] := Y;
  V[2] := Z;
end;

{ 0x4A225C }
procedure SetVector4(var V: TVector; X, Y, Z, W: Single);
begin
  V[0] := X;
  V[1] := Y;
  V[2] := Z;
  V[3] := W;
end;

{ 0x4A21A0: copies the first three components (affine or homogeneous source) }
procedure SetAffine(var V: TAffineVector; const Src);
begin
  V[0] := PSingle(@Src)^;
  V[1] := PSingle(PByte(@Src) + 4)^;
  V[2] := PSingle(PByte(@Src) + 8)^;
end;

{ 0x4A227C }
procedure MakeVector(var R: TVector; const V: TAffineVector; W: Single);
begin
  R[0] := V[0];
  R[1] := V[1];
  R[2] := V[2];
  R[3] := W;
end;

{ 0x4A2338 }
function VectorAdd(const A, B: TAffineVector): TAffineVector;
begin
  Result[0] := Ext(A[0]) + B[0];
  Result[1] := Ext(A[1]) + B[1];
  Result[2] := Ext(A[2]) + B[2];
end;

{ 0x4A2504 }
function VectorSubtract(const A, B: TAffineVector): TAffineVector;
begin
  Result[0] := Ext(A[0]) - B[0];
  Result[1] := Ext(A[1]) - B[1];
  Result[2] := Ext(A[2]) - B[2];
end;

{ 0x4A2A60 }
function VectorCrossProduct(const V1, V2: TAffineVector): TAffineVector;
begin
  Result[0] := Ext(V1[1]) * V2[2] - Ext(V1[2]) * V2[1];
  Result[1] := Ext(V1[2]) * V2[0] - Ext(V1[0]) * V2[2];
  Result[2] := Ext(V1[0]) * V2[1] - Ext(V1[1]) * V2[0];
end;

{ 0x4A3356 (the x87 path of 0x4A3308; the 3DNow! path is taken only on CPUs that have it) }
function VectorNormalize(const V: TAffineVector): TAffineVector;
var
  InvLen: Extended;
begin
  InvLen := 1 / Sqrt(Ext(V[0]) * V[0] + Ext(V[1]) * V[1] + Ext(V[2]) * V[2]);
  Result[0] := InvLen * V[0];
  Result[1] := InvLen * V[1];
  Result[2] := InvLen * V[2];
end;

{ 0x4A32DA (the x87 path of 0x4A328C) }
procedure NormalizeVector(var V: TAffineVector);
var
  InvLen: Extended;
begin
  InvLen := 1 / Sqrt(Ext(V[0]) * V[0] + Ext(V[1]) * V[1] + Ext(V[2]) * V[2]);
  V[0] := InvLen * V[0];
  V[1] := InvLen * V[1];
  V[2] := InvLen * V[2];
end;

{ 0x4A368C }
function VectorScale(const V: TAffineVector; Factor: Single): TAffineVector;
begin
  Result[0] := Ext(V[0]) * Factor;
  Result[1] := Ext(V[1]) * Factor;
  Result[2] := Ext(V[2]) * Factor;
end;

{ 0x4A36CC }
function VectorScale4(const V: TVector; Factor: Single): TVector;
begin
  Result[0] := Ext(V[0]) * Factor;
  Result[1] := Ext(V[1]) * Factor;
  Result[2] := Ext(V[2]) * Factor;
  Result[3] := Ext(V[3]) * Factor;
end;

{ 0x4A3C30: rotation around the Y axis; FSINCOS results are stored as Single (0x4A6634) }
function VectorRotateAroundY(const V: TAffineVector; Alpha: Single): TAffineVector;
var
  S, C: Single;
begin
  S := Sin(Ext(Alpha));
  C := Cos(Ext(Alpha));
  Result[1] := V[1];
  Result[0] := Ext(C) * V[0] + Ext(S) * V[2];
  Result[2] := Ext(C) * V[2] - Ext(S) * V[0];
end;

{ 0x4A64E4 (the result stays on the FPU) }
function DegToRad(Degrees: Single): Extended;
begin
  Result := Ext(Degrees) * BitsToSingle(cPIdiv180Bits);
end;

{ 0x4A6B7C }
function MinFloat(A, B: Single): Single;
begin
  if A >= B then
    Result := B
  else
    Result := A;
end;

{ 0x4A2B6C }
function Lerp(Start, Stop, T: Single): Single;
begin
  Result := (Ext(Stop) - Start) * T + Start;
end;

function ParticleCount(Item: TXParticleItem): LongInt; inline;
begin
  Result := Item.FPositions.Count;
end;

{ ---------------------------------------- TXParticleItem ---------------------------------------- }

{ 0x594DE8 }
constructor TXParticleItem.Create(Collection: TCollection);
begin
  inherited Create(Collection);
  FPositions := TAffineVectorList.Create;
end;

{ 0x594E2C }
destructor TXParticleItem.Destroy;
begin
  FPositions.Destroy;
  inherited Destroy;
end;

{ 0x594E5C: TPersistent.Assign runs first; the positions list is assigned from Source itself, as in the
  original }
procedure TXParticleItem.Assign(Source: TPersistent);
var
  Src: TXParticleItem;
begin
  inherited Assign(Source);
  if Source is TXParticleItem then
  begin
    Src := TXParticleItem(Source);
    FName := Src.FName;
    FLibMaterialName := Src.FLibMaterialName;
    FHeight := Src.FHeight;
    FWidth := Src.FWidth;
    FAlphaChannel := Src.FAlphaChannel;
    FNoZWrite := Src.FNoZWrite;
    FMirrorU := Src.FMirrorU;
    FMirrorV := Src.FMirrorV;
    FWindInteraction := Src.FWindInteraction;
    FWeatherInteraction := Src.FWeatherInteraction;
    FRotation := Src.FRotation;
    FRotationSpeed := Src.FRotationSpeed;
    FSpiralRotatingRadius := Src.FSpiralRotatingRadius;
    FSpiralRotatingSpeed := Src.FSpiralRotatingSpeed;
    FCreatingCubeStart := Src.FCreatingCubeStart;
    FCreatingCubeEnd := Src.FCreatingCubeEnd;
    FMoveDirection := Src.FMoveDirection;
    FBillboardType := Src.FBillboardType;
    FWeatherStart := Src.FWeatherStart;
    FWeatherEnd := Src.FWeatherEnd;
    FMonthStart := Src.FMonthStart;
    FMonthEnd := Src.FMonthEnd;
    FSpeed := Src.FSpeed;
    SetCount(Src.FCount);
    FCurrentDirection := Src.FCurrentDirection;
    FCameraSpeedFactor := Src.FCameraSpeedFactor;
    FPositions.Assign(Source);
  end;
end;

{ 0x594F7C: default values of a new definition }
procedure TXParticleItem.Sub_00594F7C;
begin
  FName := 'ParticleDef';
  FLibMaterialName := '';
  FHeight := 1;
  FWidth := 1;
  FAlphaChannel := 1;
  FNoZWrite := False;
  FMirrorU := False;
  FMirrorV := False;
  FWindInteraction := False;
  FWeatherInteraction := False;
  FRotation := 0;
  FRotationSpeed := 0;
  FSpiralRotatingRadius := 0;
  FSpiralRotatingSpeed := 2;
  SetVector(FCreatingCubeStart, -15, -15, -15);
  SetVector(FCreatingCubeEnd, -10, -10, -10);
  SetVector(FMoveDirection, 0, -1, 0);
  FCurrentDirection := FMoveDirection;
  FBillboardType := btBillboard;
  FWeatherStart := 50;
  FWeatherEnd := 100;
  FMonthStart := 4;
  FMonthEnd := 9;
  FSpeed := 10;
  SetCount(1000);
  FCameraSpeedFactor := BitsToSingle(cOneFifteenthBits);
end;

{ 0x595074 }
procedure TXParticleItem.SetCount(Value: LongInt);
begin
  FCount := Value;
end;

procedure TXParticleItem.Sub_00595074(Value: LongInt);
begin
  SetCount(Value);
end;

{ 0x595078: reads the definition from a parser struct }
function TXParticleItem.Sub_00595078(Struct: TOSWParserStruct): Boolean;
var
  S, L: String;
  F: Single;
  B: Boolean;
  W: Word;
  I: LongInt;
  V: TVector;
begin
  Result := False;
  if Struct <> nil then
  begin
    S := '';
    Struct.Sub_00895F6C(S, 'Name');
    FName := S;
    S := '';
    Struct.Sub_00895F6C(S, 'LibMaterialName');
    FLibMaterialName := S;
    F := 1;
    Struct.Sub_00895F10(F, 'Width');
    FWidth := F;
    F := 1;
    Struct.Sub_00895F10(F, 'Height');
    FHeight := F;
    F := 1;
    Struct.Sub_00895F10(F, 'AlphaChannel');
    FAlphaChannel := F;
    B := False;
    Struct.Sub_00895DFC(B, 'NoZWrite');
    FNoZWrite := B;
    B := False;
    Struct.Sub_00895DFC(B, 'MirrorV');
    FMirrorV := B;
    B := False;
    Struct.Sub_00895DFC(B, 'MirrorU');
    FMirrorU := B;
    B := True;
    Struct.Sub_00895DFC(B, 'WindInteraction');
    FWindInteraction := B;
    B := True;
    Struct.Sub_00895DFC(B, 'WeatherInteraction');
    FWeatherInteraction := B;
    F := 0;
    Struct.Sub_00895F10(F, 'Rotation');
    FRotation := F;
    F := 0;
    Struct.Sub_00895F10(F, 'RotationSpeed');
    FRotationSpeed := F;
    F := 0;
    Struct.Sub_00895F10(F, 'SpiralRotatingRadius');
    FSpiralRotatingRadius := F;
    F := 0;
    Struct.Sub_00895F10(F, 'SpiralRotatingSpeed');
    FSpiralRotatingSpeed := F;
    S := '';
    Struct.Sub_00895F6C(S, 'BillboardType');
    L := LowerCase(S);
    S := L;
    if S = 'btyonly' then
      FBillboardType := btYOnly
    else if S = 'btbillboard' then
      FBillboardType := btBillboard
    else
      FBillboardType := btNone;
    SetVector4(V, -10, -10, -10, 0);
    Struct.Sub_00896550(V, 'CreatingCubeStart', 3);
    SetAffine(FCreatingCubeStart, V);
    SetVector4(V, -10, -10, -10, 0);
    Struct.Sub_00896550(V, 'CreatingCubeEnd', 3);
    SetAffine(FCreatingCubeEnd, V);
    SetVector4(V, 0, -1, 0, 0);
    Struct.Sub_00896550(V, 'MoveDirection', 3);
    SetAffine(FMoveDirection, V);
    W := 50;
    Struct.Sub_00895EB4(W, 'WeatherStart');
    FWeatherStart := W;
    W := 100;
    Struct.Sub_00895EB4(W, 'WeatherEnd');
    FWeatherEnd := W;
    W := 4;
    Struct.Sub_00895EB4(W, 'MonthStart');
    FMonthStart := W;
    W := 9;
    Struct.Sub_00895EB4(W, 'MonthEnd');
    FMonthEnd := W;
    F := 10;
    Struct.Sub_00895F10(F, 'Speed');
    FSpeed := F;
    I := 1000;
    Struct.Sub_00895E58(I, 'Count');
    SetCount(I);
    F := BitsToSingle(cOneFifteenthBits);
    Struct.Sub_00895F10(F, 'CameraSpeedFactor');
    FCameraSpeedFactor := F;
    Result := True;
  end;
end;

{ ------------------------------------- TXParticleCollection ------------------------------------- }

{ 0x595648 }
constructor TXParticleCollection.Create;
begin
  inherited Create(TXParticleItem);
end;

{ 0x595684: adds a definition with the default values }
function TXParticleCollection.Sub_00595684: TXParticleItem;
begin
  Result := TXParticleItem(Add);
  Result.Sub_00594F7C;
end;

{ 0x59569C: the definition at Index, nil out of range }
function TXParticleCollection.Sub_0059569C(Index: LongInt): TXParticleItem;
begin
  if (Index >= 0) and (Index < Count) then
  begin
    Result := TXParticleItem(Items[Index]);
    Exit;
  end;
  Result := nil;
end;

{ 0x5956C4: loads the definitions from a file of the application file system }
procedure TXParticleCollection.Sub_005956C4(const FileName: String);
var
  Stream: TStream;
begin
  if Sub_004C3618(FileName) then
  begin
    Stream := Sub_004C32FC(FileName, $20, False);
    try
      Sub_00595730(Stream);
      FFileName := FileName;
    finally
      Stream.Free;
    end;
  end;
end;

{ 0x595730: loads the definitions from a parser stream (one root struct per definition); the struct is
  fetched before the definition is added, as in the original }
procedure TXParticleCollection.Sub_00595730(Stream: TStream);
var
  Parser: TOSWParserEx;
  N, I: LongInt;
  Struct: TOSWParserStruct;
begin
  Clear;
  Parser := TOSWParserEx.Create;
  Parser.Sub_0089917C(Stream);
  N := Parser.Sub_0089909C;
  for I := 0 to N - 1 do
  begin
    Struct := Parser.Sub_008990A4(I);
    Sub_00595684.Sub_00595078(Struct);
  end;
  Parser.Free;
end;

{ ---------------------------------------- TXParticleCube ---------------------------------------- }

{ 0x595790: the lists are created before the inherited constructor runs }
constructor TXParticleCube.Create(AOwner: TComponent);
begin
  FVectors := TAffineVectorList.Create;
  FParticleCollection := TXParticleCollection.Create;
  inherited Create(AOwner);
end;

{ 0x5957F0 }
destructor TXParticleCube.Destroy;
begin
  FVectors.Destroy;
  FParticleCollection.Destroy;
  inherited Destroy;
end;

{ 0x595830: default values of a new cube }
procedure TXParticleCube.Sub_00595830;
begin
  Visible := True;
  FActive := True;
  FName := 'Particles';
  FWidth := 50;
  FHeight := 50;
  FDepth := 50;
  FAutoOffsetFromCamera := True;
  FTotalTime := 0;
  { 0x5958AC: the style set constant $08 (fourth style of the fork) }
  ObjectStyle := ObjectStyle - [TOSWObjectStyle(3)];
end;

{ 0x5958B0: slot 38 (DoRender), draws every active definition as camera facing quads }
procedure TXParticleCube.Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean);
var
  Cache: TOSWStateCache;
  LibMat: TOSWLibMaterial;                       { -24 }
  IntervalFactor: Single;                        { -20 }
  TexS0, TexS1, TexT0, TexT1: Single;            { -0C, -10, -14, -18 }
  WeatherOk, MonthOk: Boolean;                   { -19, -1A }
  SavedCullFace, SavedDepthWrite, SavedBlend: Boolean; { -25, -26, -27 }
  Q: TVector;                                    { -40 }
  M: TMatrix;                                    { -80 }
  P: TAffineVector;                              { -8C }
  CamRight, CamUp, CamDir: TAffineVector;        { -98, -A4, -B0 }
  Axis: TAffineVector;                           { -BC }
  Side, Up: TAffineVector;                       { -C8, -D4 }
  Spiral: TAffineVector;                         { -E0 }
  SavedColor: TVector;                           { -F0 }
  I, J, N, K: LongInt;
  Month: Word;
begin
  if not Visible then
    Exit;
  if Sub_00872CE4 <> nil then
    IntervalFactor := Sub_00872CE4.GetCurrentIntervalFactor
  else
    IntervalFactor := 1;
  Cache := TOSWStateCache(rci.GLStates);
  SavedCullFace := TGLState(stCullFace) in Cache.States;
  SavedDepthWrite := Cache.DepthWriteMask;
  SavedBlend := TGLState(stBlend) in Cache.States;
  glGetFloatv(GL_CURRENT_COLOR_, @SavedColor[0]);
  Cache.Sub_0088EFE8(TGLState(stCullFace));
  glMatrixMode(GL_MODELVIEW);
  glPushMatrix;
  if FAutoOffsetFromCamera then
  begin
    glTranslatef(rci.cameraPosition[0], rci.cameraPosition[1], rci.cameraPosition[2]);
    FPrevCameraPos := FCameraPos;
    FCameraPos[0] := rci.cameraPosition[0];
    FCameraPos[1] := rci.cameraPosition[1];
    FCameraPos[2] := rci.cameraPosition[2];
  end
  else
    glTranslatef(Position.X, Position.Y, Position.Z);
  glGetFloatv(GL_MODELVIEW_MATRIX_, @M[0][0]);
  SetVector(CamRight, M[0][0], M[1][0], M[2][0]);
  SetVector(CamUp, M[0][1], M[1][1], M[2][1]);
  CamRight := VectorNormalize(CamRight);
  CamUp := VectorNormalize(CamUp);
  CamDir := VectorCrossProduct(CamRight, CamUp);
  if FAutoOffsetFromCamera then
  begin
    Axis := VectorScale(CamDir, -Ext(MinFloat(FDepth, FWidth)) / 2);
    glTranslatef(Axis[0], Axis[1], Axis[2]);
  end;
  LibMat := nil;
  N := FParticleCollection.Count;
  for I := 0 to N - 1 do
  begin
    WeatherOk := False;
    if FParticleCubeManager.FAir = nil then
      WeatherOk := True
    else if (FParticleCollection.Sub_0059569C(I).FWeatherStart <= FParticleCubeManager.FAir.Weather) and
      (FParticleCollection.Sub_0059569C(I).FWeatherEnd >= FParticleCubeManager.FAir.Weather) then
      WeatherOk := True;
    MonthOk := False;
    if Sub_00872CE4 = nil then
      MonthOk := True
    { the render test selects the month branch with WeatherStart <= MonthEnd (the progress routine uses
      MonthStart <= MonthEnd), as in the original }
    else if FParticleCollection.Sub_0059569C(I).FWeatherStart <= FParticleCollection.Sub_0059569C(I).FMonthEnd then
    begin
      Month := Sub_00872CE4.GetMonth;
      if FParticleCollection.Sub_0059569C(I).FMonthStart <= Month then
      begin
        Month := Sub_00872CE4.GetMonth;
        if FParticleCollection.Sub_0059569C(I).FMonthEnd >= Month then
          MonthOk := True;
      end;
    end
    else
    begin
      Month := Sub_00872CE4.GetMonth;
      if FParticleCollection.Sub_0059569C(I).FMonthStart <= Month then
        MonthOk := True
      else
      begin
        Month := Sub_00872CE4.GetMonth;
        if FParticleCollection.Sub_0059569C(I).FMonthEnd >= Month then
          MonthOk := True;
      end;
    end;
    if MonthOk and WeatherOk then
    begin
      case Ord(FParticleCollection.Sub_0059569C(I).FBillboardType) of
        0:
          begin
            SetVector(Side, 1, 0, 0);
            NormalizeVector(Side);
            Up := VectorNormalize(FParticleCollection.Sub_0059569C(I).FMoveDirection);
          end;
        1:
          begin
            Side := CamRight;
            Up := CamUp;
          end;
        2:
          begin
            Side := CamRight;
            Up := VectorNormalize(FParticleCollection.Sub_0059569C(I).FMoveDirection);
          end;
      end;
      Side := VectorScale(Side, FParticleCollection.Sub_0059569C(I).FHeight);
      Up := VectorScale(Up, FParticleCollection.Sub_0059569C(I).FWidth);
      Axis := VectorCrossProduct(Side, Up);
      MakeVector(Q, Side, 0);
      Sub_004A3A48(Q, Axis, DegToRad(FParticleCollection.Sub_0059569C(I).FRotation));
      SetAffine(Side, Q);
      MakeVector(Q, Up, 0);
      Sub_004A3A48(Q, Axis, DegToRad(FParticleCollection.Sub_0059569C(I).FRotation));
      SetAffine(Up, Q);
      if FParticleCollection.Sub_0059569C(I).FMirrorU then
      begin
        TexT0 := 0;
        TexT1 := 1;
      end
      else
      begin
        TexT0 := 1;
        TexT1 := 0;
      end;
      if FParticleCollection.Sub_0059569C(I).FMirrorV then
      begin
        TexS0 := 0;
        TexS1 := 1;
      end
      else
      begin
        TexS0 := 1;
        TexS1 := 0;
      end;
      LibMat := FParticleCubeManager.FMaterialLibraryInterface.Sub_00870B20(
        FParticleCollection.Sub_0059569C(I).FLibMaterialName);
      if LibMat <> nil then
        LibMat.Sub_004F00DC(rci);
      Cache.Sub_0088FAF8(not FParticleCollection.Sub_0059569C(I).FNoZWrite);
      Cache.Sub_0088EF90(TGLState(stBlend));
      glBegin(GL_QUADS);
      glColor4f(1, 1, 1, FParticleCollection.Sub_0059569C(I).FAlphaChannel);
      SetVector(Axis, 1, 0, 0);
      K := ParticleCount(FParticleCollection.Sub_0059569C(I));
      for J := 0 to K - 1 do
      begin
        if FParticleCollection.Sub_0059569C(I).FBillboardType = btNone then
          Side := VectorRotateAroundY(Side,
            Ext(J) / (ParticleCount(FParticleCollection.Sub_0059569C(I)) - 1) * Pi / 2);
        Spiral := VectorRotateAroundY(Axis,
          DegToRad(FParticleCollection.Sub_0059569C(I).FSpiralRotatingSpeed) * (J + Ext(FTotalTime)) *
          IntervalFactor);
        Spiral := VectorScale(Spiral, FParticleCollection.Sub_0059569C(I).FSpiralRotatingRadius);
        P := VectorAdd(FParticleCollection.Sub_0059569C(I).FPositions.Sub_004A9D98(J), Spiral);
        glTexCoord2f(TexS1, TexT1);
        glVertex3d(Ext(P[0]) - Side[0] - Up[0], Ext(P[1]) - Side[1] - Up[1],
          Ext(P[2]) - Side[2] - Up[2]);
        glTexCoord2f(TexS0, TexT1);
        glVertex3d(Ext(P[0]) + Side[0] - Up[0], Ext(P[1]) + Side[1] - Up[1],
          Ext(P[2]) + Side[2] - Up[2]);
        glTexCoord2f(TexS0, TexT0);
        glVertex3d(Ext(P[0]) + Side[0] + Up[0], Ext(P[1]) + Side[1] + Up[1],
          Ext(P[2]) + Side[2] + Up[2]);
        glTexCoord2f(TexS1, TexT0);
        glVertex3d(Ext(P[0]) - Side[0] + Up[0], Ext(P[1]) - Side[1] + Up[1],
          Ext(P[2]) - Side[2] + Up[2]);
      end;
      glEnd;
      Cache.Sub_0088FAF8(SavedDepthWrite);
      { called whether or not the library material was found, as in the original }
      LibMat.Sub_004F025C(rci);
    end;
  end;
  inherited Sub_004CBF58(rci, ARenderSelf, ARenderChildren);
  glMatrixMode(GL_MODELVIEW);
  glPopMatrix;
  glColor4fv(@SavedColor[0]);
  Cache.Sub_0088F0E0(TGLState(stBlend), SavedBlend);
  Cache.Sub_0088F0E0(TGLState(stCullFace), SavedCullFace);
end;

{ 0x5962C4: slot 12 (DoProgress), spawns, removes and moves the particles of every active definition
  (the spawn positions draw on the global Delphi generator, OC3Random) }
procedure TXParticleCube.Sub_00890850(const ProgressTime: TProgressTimes);
var
  Item: TXParticleItem;
  Air: TXAir;
  Fact: Single;                                  { +04 }
  IntervalFactor: Single;                        { +08 }
  WeatherOk, MonthOk: Boolean;                   { +0C, +0D }
  V: TAffineVector;                              { +14 }
  Tmp, Tmp2: TAffineVector;
  I, J, N, K: LongInt;
  Month: Word;
begin
  if not FActive then
    Exit;
  FTotalTime := FTotalTime + ProgressTime.deltaTime;
  if Sub_00872CE4 <> nil then
    IntervalFactor := Sub_00872CE4.GetCurrentIntervalFactor
  else
    IntervalFactor := 1;
  { not initialized by the original (stack contents) }
  V[0] := 0;
  V[1] := 0;
  V[2] := 0;
  N := FParticleCollection.Count;
  for I := 0 to N - 1 do
  begin
    WeatherOk := False;
    Fact := 1;
    Air := FParticleCubeManager.FAir;
    if Air = nil then
      WeatherOk := True
    else if (FParticleCollection.Sub_0059569C(I).FWeatherStart <= Air.Weather) and
      (FParticleCollection.Sub_0059569C(I).FWeatherEnd >= Air.Weather) then
    begin
      WeatherOk := True;
      if FParticleCollection.Sub_0059569C(I).FWeatherInteraction then
        Fact := Lerp(0, 1,
          (LongInt(Air.Weather) - LongInt(FParticleCollection.Sub_0059569C(I).FWeatherStart)) /
          (LongInt(FParticleCollection.Sub_0059569C(I).FWeatherEnd) -
           LongInt(FParticleCollection.Sub_0059569C(I).FWeatherStart)));
    end;
    MonthOk := False;
    if Sub_00872CE4 = nil then
      MonthOk := True
    else if FParticleCollection.Sub_0059569C(I).FMonthStart <= FParticleCollection.Sub_0059569C(I).FMonthEnd then
    begin
      Month := Sub_00872CE4.GetMonth;
      if FParticleCollection.Sub_0059569C(I).FMonthStart <= Month then
      begin
        Month := Sub_00872CE4.GetMonth;
        if FParticleCollection.Sub_0059569C(I).FMonthEnd >= Month then
          MonthOk := True;
      end;
    end
    else
    begin
      Month := Sub_00872CE4.GetMonth;
      if FParticleCollection.Sub_0059569C(I).FMonthStart <= Month then
        MonthOk := True
      else
      begin
        Month := Sub_00872CE4.GetMonth;
        if FParticleCollection.Sub_0059569C(I).FMonthEnd >= Month then
          MonthOk := True;
      end;
    end;
    if MonthOk and WeatherOk then
    begin
      { spawn up to Count * Fact particles in the creating cube }
      while Ext(FParticleCollection.Sub_0059569C(I).FCount) * Fact >
        ParticleCount(FParticleCollection.Sub_0059569C(I)) do
      begin
        V[0] := Lerp(FParticleCollection.Sub_0059569C(I).FCreatingCubeStart[0],
          FParticleCollection.Sub_0059569C(I).FCreatingCubeEnd[0], Random);
        V[1] := Lerp(FParticleCollection.Sub_0059569C(I).FCreatingCubeStart[1],
          FParticleCollection.Sub_0059569C(I).FCreatingCubeEnd[1], Random);
        V[2] := Lerp(FParticleCollection.Sub_0059569C(I).FCreatingCubeStart[2],
          FParticleCollection.Sub_0059569C(I).FCreatingCubeEnd[2], Random);
        FParticleCollection.Sub_0059569C(I).FPositions.Sub_004A9C10(V);
      end;
      { and remove the particles above it (an unordered compare continues, as JB) }
      while not (Ext(FParticleCollection.Sub_0059569C(I).FCount) * Fact >=
        ParticleCount(FParticleCollection.Sub_0059569C(I))) do
        FParticleCollection.Sub_0059569C(I).FPositions.Sub_004A96E8(
          ParticleCount(FParticleCollection.Sub_0059569C(I)) - 1);
      Item := FParticleCollection.Sub_0059569C(I);
      Item.FRotation := FParticleCollection.Sub_0059569C(I).FRotation +
        Ext(FParticleCollection.Sub_0059569C(I).FRotationSpeed) * ProgressTime.deltaTime * IntervalFactor;
      K := ParticleCount(FParticleCollection.Sub_0059569C(I));
      for J := 0 to K - 1 do
      begin
        { without air the motion of the previous particle (or the last spawn position) is kept }
        if FParticleCubeManager.FAir <> nil then
        begin
          if FParticleCollection.Sub_0059569C(I).FWindInteraction then
            SetAffine(V, VectorScale4(FParticleCubeManager.FAir.WindVector,
              ProgressTime.deltaTime * IntervalFactor))
          else
            SetAffine(V, cNullHmgPoint);
        end;
        Tmp := VectorScale(FParticleCollection.Sub_0059569C(I).FMoveDirection,
          Ext(FParticleCollection.Sub_0059569C(I).FSpeed) * ProgressTime.deltaTime * IntervalFactor);
        V := VectorAdd(V, Tmp);
        FParticleCollection.Sub_0059569C(I).FCurrentDirection := VectorNormalize(V);
        Tmp := VectorAdd(FParticleCollection.Sub_0059569C(I).FPositions.Sub_004A9D98(J), V);
        FParticleCollection.Sub_0059569C(I).FPositions.Sub_004A9E64(J, Tmp);
        if FAutoOffsetFromCamera then
        begin
          Tmp2 := VectorScale(VectorSubtract(FPrevCameraPos, FCameraPos),
            FParticleCollection.Sub_0059569C(I).FCameraSpeedFactor);
          Tmp := VectorAdd(FParticleCollection.Sub_0059569C(I).FPositions.Sub_004A9D98(J), Tmp2);
          FParticleCollection.Sub_0059569C(I).FPositions.Sub_004A9E64(J, Tmp);
        end;
        { a particle that left the cube is created again in the creating cube (unordered compares
          respawn, as JB / JAE) }
        if NotTrue(Ext(FWidth) / 2 >= Abs(FParticleCollection.Sub_0059569C(I).FPositions.Sub_004A9D98(J)[0])) or
          NotTrue(Ext(FHeight) / 2 >= Abs(FParticleCollection.Sub_0059569C(I).FPositions.Sub_004A9D98(J)[1])) or
          NotTrue(Ext(FDepth) / 2 >= Abs(FParticleCollection.Sub_0059569C(I).FPositions.Sub_004A9D98(J)[2])) then
        begin
          V[0] := Lerp(FParticleCollection.Sub_0059569C(I).FCreatingCubeStart[0],
            FParticleCollection.Sub_0059569C(I).FCreatingCubeEnd[0], Random);
          V[1] := Lerp(FParticleCollection.Sub_0059569C(I).FCreatingCubeStart[1],
            FParticleCollection.Sub_0059569C(I).FCreatingCubeEnd[1], Random);
          V[2] := Lerp(FParticleCollection.Sub_0059569C(I).FCreatingCubeStart[2],
            FParticleCollection.Sub_0059569C(I).FCreatingCubeEnd[2], Random);
          FParticleCollection.Sub_0059569C(I).FPositions.Sub_004A9E64(J, V);
        end;
      end;
    end;
  end;
end;

{ 0x596A10: reads the cube from a parser struct and loads its definitions file }
function TXParticleCube.Sub_00596A10(Struct: TOSWParserStruct): Boolean;
var
  S: String;
  F: Single;
  B: Boolean;
  V: TVector;
begin
  Result := False;
  if Struct <> nil then
  begin
    S := '';
    Struct.Sub_00895F6C(S, 'name');
    FName := S;
    B := True;
    Struct.Sub_00895DFC(B, 'visible');
    Visible := B;
    B := True;
    Struct.Sub_00895DFC(B, 'active');
    FActive := B;
    F := 50;
    Struct.Sub_00895F10(F, 'width');
    FWidth := F;
    F := 50;
    Struct.Sub_00895F10(F, 'height');
    FHeight := F;
    F := 50;
    Struct.Sub_00895F10(F, 'depth');
    FDepth := F;
    SetVector4(V, 0, 0, 0, 0);
    Struct.Sub_00896550(V, 'position', 3);
    Position.Sub_00890CD0(V);
    B := True;
    Struct.Sub_00895DFC(B, 'autooffsetfromcamera');
    FAutoOffsetFromCamera := B;
    S := '';
    Struct.Sub_00895F6C(S, 'particlecollectionfilename');
    FParticleCollection.Sub_005956C4(S);
    Result := True;
  end;
end;

{ ------------------------------------ TXParticleCubeManager ------------------------------------- }

{ 0x596C44 }
constructor TXParticleCubeManager.Create;
begin
  inherited Create;
  FCubes := TPersistentObjectList.Create;
  FMaterialLibraryInterface := TXMaterialLibraryInterface.Create(nil);
  FVisible := True;
end;

{ 0x596C94 }
destructor TXParticleCubeManager.Destroy;
begin
  FCubes.CleanAndDestroy;
  FMaterialLibraryInterface.Destroy;
  inherited Destroy;
end;

{ 0x596CCC: renders every cube (their slot 38) }
procedure TXParticleCubeManager.Sub_00596CCC(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean);
var
  I, N: LongInt;
begin
  if FVisible then
  begin
    N := FCubes.Count;
    for I := 0 to N - 1 do
      TXParticleCube(FCubes.Get(I)).Sub_004CBF58(rci, ARenderSelf, ARenderChildren);
  end;
end;

{ 0x596D24: progresses every cube (their slot 12) }
procedure TXParticleCubeManager.Sub_00596D24(const ProgressTime: TProgressTimes);
var
  I, N: LongInt;
begin
  N := FCubes.Count;
  for I := 0 to N - 1 do
    TXParticleCube(FCubes.Get(I)).Sub_00890850(ProgressTime);
end;

{ 0x596D54: frees the cubes and clears the material library interface }
procedure TXParticleCubeManager.Sub_00596D54;
begin
  FCubes.Clean;
  FMaterialLibraryInterface.Sub_00870AF4;
end;

{ 0x596D6C: adds a cube with the default values }
function TXParticleCubeManager.Sub_00596D6C: TXParticleCube;
var
  Cube: TXParticleCube;
begin
  Cube := TXParticleCube.Create(nil);
  Cube.Sub_00595830;
  Cube.FParticleCubeManager := Self;
  FCubes.Add(Cube);
  Result := Cube;
end;

{ 0x596D9C }
function TXParticleCubeManager.Sub_00596D9C(Index: LongInt): TXParticleCube;
begin
  Result := TXParticleCube(FCubes.Get(Index));
end;

{ 0x596DB0 }
function TXParticleCubeManager.Sub_00596DB0(Index: LongInt): TXParticleCube;
begin
  Result := TXParticleCube(FCubes.Get(Index));
end;

{ 0x596DC4: index of the cube named Name (case-insensitive), -1 if none }
function TXParticleCubeManager.Sub_00596DC4(const Name: String): LongInt;
var
  I, N: LongInt;
begin
  Result := -1;
  N := FCubes.Count;
  for I := 0 to N - 1 do
    if SameText(Sub_00596D9C(I).FName, Name) then
    begin
      Result := I;
      Break;
    end;
end;

{ 0x596E48: the cube named Name (case-insensitive), nil if none }
function TXParticleCubeManager.Sub_00596E48(const Name: String): TXParticleCube;
var
  I, N: LongInt;
begin
  Result := nil;
  N := FCubes.Count;
  for I := 0 to N - 1 do
    if SameText(Sub_00596D9C(I).FName, Name) then
    begin
      Result := Sub_00596D9C(I);
      Break;
    end;
end;

{ 0x596ED4 }
function TXParticleCubeManager.GetCount: LongInt;
begin
  Result := FCubes.Count;
end;

function TXParticleCubeManager.Sub_00596ED4: LongInt;
begin
  Result := GetCount;
end;

{ 0x596EDC: loads the cubes from a file of the application file system }
procedure TXParticleCubeManager.Sub_00596EDC(const FileName: String);
var
  Stream: TStream;
begin
  if Sub_004C3618(FileName) then
  begin
    Stream := Sub_004C32FC(FileName, $20, False);
    try
      Sub_00596F48(Stream);
      FFileName := FileName;
    finally
      Stream.Free;
    end;
  end;
end;

{ 0x596F48: loads the cubes from a parser stream (one root struct per cube); the struct is fetched before
  the cube is added, as in the original }
procedure TXParticleCubeManager.Sub_00596F48(Stream: TStream);
var
  Parser: TOSWParserEx;
  N, I: LongInt;
  Struct: TOSWParserStruct;
begin
  Sub_00596D54;
  Parser := TOSWParserEx.Create;
  Parser.Sub_0089917C(Stream);
  N := Parser.Sub_0089909C;
  for I := 0 to N - 1 do
  begin
    Struct := Parser.Sub_008990A4(I);
    Sub_00596D6C.Sub_00596A10(Struct);
  end;
  Parser.Free;
end;

end.
