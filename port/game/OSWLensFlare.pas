unit OSWLensFlare;

{$I oc3.inc}

{ Port of the native unit OSWLensFlare (0x0058010C..0x005844E4): the colour gradients of a flare, the
  procedural lens flare TOSWLensFlare and the texture lens flare TOSWTextureLensFlare.
  Field layouts follow the game RTTI (PropInfo field accessors) and the installed code; the 32-bit offsets
  of the game are kept as comments. Virtual overrides of slots that the ancestor introduces without a
  known name carry the name Sub_<VA of the introducing implementation>. }


interface

uses Classes, SysUtils, OC3Random, OSWOpenGL, OSWMisc, OSWVectorTypes, OSWState, OSWSerializer, OSWTexture, OSWContext, OSWScene;

type
  TFlareElement = (feGlow, feRing, feStreaks, feRays, feSecondaries);
  TFlareElements = set of TFlareElement;

  TOSWFlareGradient = class(TOSWUpdateAbleObject)
  private
    FFromColor: TOSWColor;                       { 18 }
    FToColor: TOSWColor;                         { 1C }
    procedure SetFromColor(Value: TOSWColor);
    procedure SetToColor(Value: TOSWColor);
  public
    constructor Create(AOwner: TPersistent); override;
    constructor CreateInitialized(AOwner: TPersistent; const AFromColor, AToColor: TVector);
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
    { 0x00580228: interpolates both colours between two gradients }
    procedure Sub_00580228(A, B: TOSWFlareGradient; T: Single);
    { 0x00580284: reads 'fromcolor' / 'tocolor' from a parser structure }
    function Sub_00580284(Parser: TOSWParserStruct): Boolean;
  published
    property FromColor: TOSWColor read FFromColor write SetFromColor;
    property ToColor: TOSWColor read FToColor write SetToColor;
  end;

  TOSWLensFlare = class(TOSWBaseSceneObject)
  private
    FSize: Integer;                              { A0 }
    FDeltaTime: Single;                          { A4 }
    FCurrSize: Single;                           { A8 }
    FSeed: Integer;                              { AC }
    FSqueeze: Single;                            { B0 }
    FNumStreaks: Integer;                        { B4 }
    FStreakWidth: Single;                        { B8 }
    FStreakAngle: Single;                        { BC }
    FNumSecs: Integer;                           { C0 }
    FResolution: Integer;                        { C4 }
    FAutoZTest: Boolean;                         { C8 }
    FElements: TFlareElements;                   { C9 }
    FSin20Res: array of Single;                  { CC }
    FCos20Res: array of Single;                  { D0 }
    FSinRes: array of Single;                    { D4 }
    FCosRes: array of Single;                    { D8 }
    FTexRays: TOSWTextureHandle;                 { DC }
    FFlareIsNotOccluded: Boolean;                { E0 }
    FOcclusionQuery: TOSWOcclusionQueryHandle;   { E4 }
    FGlowGradient: TOSWFlareGradient;            { E8 }
    FRingGradient: TOSWFlareGradient;            { EC }
    FStreaksGradient: TOSWFlareGradient;         { F0 }
    FRaysGradient: TOSWFlareGradient;            { F4 }
    FSecondariesGradient: TOSWFlareGradient;     { F8 }
    FDynamic: Boolean;                           { FC }
    FPreRenderPoint: TOSWRenderPoint;            { 100 }
    FFlareOnScreen: Boolean;                     { 104 }
    { 108..126: the render states saved by SetupRenderingOptions and restored by RestoreRenderingOptions }
    FSavedLineWidth: Single;                     { 108 }
    FSavedColor: TVector;                        { 10C }
    FSavedDepthFunc: Byte;                       { 11C }
    FSavedBlendSrc: Byte;                        { 11D }
    FSavedBlendDst: Byte;                        { 11E }
    FSavedState8: Boolean;                       { 11F }
    FSavedState5: Boolean;                       { 120 }
    FSavedState7: Boolean;                       { 121 }
    FSavedState9: Boolean;                       { 122 }
    FSavedState3: Boolean;                       { 123 }
    FSavedState4: Boolean;                       { 124 }
    FSavedDepthWriteMask: Byte;                  { 125 }
    FSavedState2: Boolean;                       { 126 }
    procedure SetGlowGradient(Value: TOSWFlareGradient);
    procedure SetRingGradient(Value: TOSWFlareGradient);
    procedure SetStreaksGradient(Value: TOSWFlareGradient);
    procedure SetRaysGradient(Value: TOSWFlareGradient);
    procedure SetSecondariesGradient(Value: TOSWFlareGradient);
    procedure SetSize(Value: Integer);
    procedure SetSeed(Value: Integer);
    procedure SetSqueeze(Value: Single);
    function IsStoredSqueeze: Boolean;
    procedure SetNumStreaks(Value: Integer);
    procedure SetStreakWidth(Value: Single);
    function IsStoredStreakWidth: Boolean;
    procedure SetStreakAngle(Value: Single);
    procedure SetNumSecs(Value: Integer);
    procedure SetResolution(Value: Integer);
    procedure SetAutoZTest(Value: Boolean);
    procedure SetElements(Value: TFlareElements);
    procedure SetPreRenderPoint(Value: TOSWRenderPoint);
    procedure PreRenderEvent(Sender: TObject; var rci: TRenderContextInfo);
    procedure PreRenderPointFreed(Sender: TObject);
  protected
    procedure SetupRenderingOptions(var rci: TRenderContextInfo);       { 0x00580A44 }
    procedure RestoreRenderingOptions(var rci: TRenderContextInfo);     { 0x00580B7C }
    procedure RenderRays(var rci: TRenderContextInfo; const Size: Single); { 0x00580C40 }
    procedure RenderStreaks(var rci: TRenderContextInfo);               { 0x00580D18 }
    procedure RenderRing;                                               { 0x00580E18 }
    procedure RenderSecondaries(var rci: TRenderContextInfo; const PosVector: TAffineVector); { 0x00581080 }
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;
    { 0x005806FC: interpolates every property between two flares }
    procedure Sub_005806FC(A, B: TOSWLensFlare; T: Single);
    { 0x005811EC: computes the screen position and occlusion of the flare and renders its glow }
    procedure Sub_005811EC(var rci: TRenderContextInfo);
    { 0x0058177C: slot $90 (BuildList) }
    procedure Sub_004C9A0C(var rci: TRenderContextInfo); override;
    { 0x00581C2C: slot $30 (DoProgress) }
    procedure Sub_00890850(const ProgressTime: TProgressTimes); override;
    { 0x00581C48: pre-renders the rays texture }
    procedure PreRender(ActiveBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo);
    property FlareInstantaneousSize: Single read FCurrSize write FCurrSize;
  published
    property GlowGradient: TOSWFlareGradient read FGlowGradient write SetGlowGradient;
    property RingGradient: TOSWFlareGradient read FRingGradient write SetRingGradient;
    property StreaksGradient: TOSWFlareGradient read FStreaksGradient write SetStreaksGradient;
    property RaysGradient: TOSWFlareGradient read FRaysGradient write SetRaysGradient;
    property SecondariesGradient: TOSWFlareGradient read FSecondariesGradient write SetSecondariesGradient;
    property Size: Integer read FSize write SetSize default 50;
    property Seed: Integer read FSeed write SetSeed;
    property Squeeze: Single read FSqueeze write SetSqueeze stored IsStoredSqueeze;
    property NumStreaks: Integer read FNumStreaks write SetNumStreaks default 4;
    property StreakWidth: Single read FStreakWidth write SetStreakWidth stored IsStoredStreakWidth;
    property StreakAngle: Single read FStreakAngle write SetStreakAngle;
    property NumSecs: Integer read FNumSecs write SetNumSecs default 8;
    property Resolution: Integer read FResolution write SetResolution default 64;
    property AutoZTest: Boolean read FAutoZTest write SetAutoZTest default True;
    property FlareIsNotOccluded: Boolean read FFlareIsNotOccluded write FFlareIsNotOccluded;
    property Elements: TFlareElements read FElements write SetElements default [feGlow, feRing, feStreaks, feRays, feSecondaries];
    property Dynamic: Boolean read FDynamic write FDynamic default True;
    property PreRenderPoint: TOSWRenderPoint read FPreRenderPoint write SetPreRenderPoint;
    property ObjectsSorting;
    property Position;
    property Visible;
    property OnProgress;
    property Behaviours;
    property Effects;
  end;

  TOSWTextureLensFlare = class(TOSWBaseSceneObject)
  private
    FInterpTime: Integer;                        { A0 }
    FSize: Integer;                              { A4 }
    FCurrSize: Single;                           { A8 }
    FNumSecs: Integer;                           { AC }
    FAutoZTest: Boolean;                         { B0 }
    FDeltaTime: Double;                          { B8 }
    FImgSecondaries: TOSWTexture;                { C0 }
    FImgSec0: TOSWTexture;                       { C4 }
    FImgSec1: TOSWTexture;                       { C8 }
    FImgSec2: TOSWTexture;                       { CC }
    FImgSec3: TOSWTexture;                       { D0 }
    FImgSec4: TOSWTexture;                       { D4 }
    FImgSec5: TOSWTexture;                       { D8 }
    FImgRays: TOSWTexture;                       { DC }
    FImgRing: TOSWTexture;                       { E0 }
    FImgGlow: TOSWTexture;                       { E4 }
    FImgGlowSec: TOSWTexture;                    { E8 }
    FOcclusionQuery: TOSWOcclusionQueryHandle;   { EC }
    FSeed: Integer;                              { F0 }
    FGlowScaleX: Single;                         { F4 }
    FGlowScaleY: Single;                         { F8 }
    FGlowSecScaleX: Single;                      { FC }
    FGlowSecScaleY: Single;                      { 100 }
    FRaysScaleX: Single;                         { 104 }
    FRaysScaleY: Single;                         { 108 }
    FRingScaleX: Single;                         { 10C }
    FRingScaleY: Single;                         { 110 }
    FRingMulX: Single;                           { 114 }
    FRingMulY: Single;                           { 118 }
    FSecondariesScaleX: Single;                  { 11C }
    FSecondariesScaleY: Single;                  { 120 }
    FOffsetX: Single;                            { 124 }
    FOffsetY: Single;                            { 128 }
    FSec0ScaleX: Single;                         { 12C }
    FSec0ScaleY: Single;                         { 130 }
    FSec0MulX: Single;                           { 134 }
    FSec0MulY: Single;                           { 138 }
    FSec1ScaleX: Single;                         { 13C }
    FSec1ScaleY: Single;                         { 140 }
    FSec1MulX: Single;                           { 144 }
    FSec1MulY: Single;                           { 148 }
    FSec2ScaleX: Single;                         { 14C }
    FSec2ScaleY: Single;                         { 150 }
    FSec2MulX: Single;                           { 154 }
    FSec2MulY: Single;                           { 158 }
    FSec3ScaleX: Single;                         { 15C }
    FSec3ScaleY: Single;                         { 160 }
    FSec3MulX: Single;                           { 164 }
    FSec3MulY: Single;                           { 168 }
    FSec4ScaleX: Single;                         { 16C }
    FSec4ScaleY: Single;                         { 170 }
    FSec4MulX: Single;                           { 174 }
    FSec4MulY: Single;                           { 178 }
    FSec5ScaleX: Single;                         { 17C }
    FSec5ScaleY: Single;                         { 180 }
    FSec5MulX: Single;                           { 184 }
    FSec5MulY: Single;                           { 188 }
    FFlareIsNotOccluded: Boolean;                { 18C }
    FFlareOnScreen: Boolean;                     { 18D }
    procedure SetSize(Value: Integer);
    procedure SetSeed(Value: Integer);
    procedure SetNumSecs(Value: Integer);
    procedure SetAutoZTest(Value: Boolean);
    procedure SetImgGlow(Value: TOSWTexture);
    procedure SetImgGlowSec(Value: TOSWTexture);
    procedure SetImgRays(Value: TOSWTexture);
    procedure SetImgRing(Value: TOSWTexture);
    procedure SetImgSecondaries(Value: TOSWTexture);
    procedure SetImgSec0(Value: TOSWTexture);
    procedure SetImgSec1(Value: TOSWTexture);
    procedure SetImgSec2(Value: TOSWTexture);
    procedure SetImgSec3(Value: TOSWTexture);
    procedure SetImgSec4(Value: TOSWTexture);
    procedure SetImgSec5(Value: TOSWTexture);
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
    { 0x00582914: renders the flare with occlusion test and secondaries (not installed in the VMT) }
    procedure Sub_00582914(var rci: TRenderContextInfo);
    { 0x005834C4: slot $90 (BuildList) }
    procedure Sub_004C9A0C(var rci: TRenderContextInfo); override;
    { 0x005838CC: slot $30 (DoProgress) }
    procedure Sub_00890850(const ProgressTime: TProgressTimes); override;
    { 0x00583D7C: interpolates every property between two flares }
    procedure Sub_00583D7C(A, B: TOSWTextureLensFlare; T: Single; Full: Boolean);
    { 0x00584398: prepares every enabled texture that has an image }
    procedure Sub_00584398;
  published
    property Size: Integer read FSize write SetSize default 50;
    property Seed: Integer read FSeed write SetSeed;
    property NumSecs: Integer read FNumSecs write SetNumSecs default 8;
    property AutoZTest: Boolean read FAutoZTest write SetAutoZTest default True;
    property ImgGlow: TOSWTexture read FImgGlow write SetImgGlow;
    property ImgGlowSec: TOSWTexture read FImgGlowSec write SetImgGlowSec;
    property ImgRays: TOSWTexture read FImgRays write SetImgRays;
    property ImgRing: TOSWTexture read FImgRing write SetImgRing;
    property ImgSecondaries: TOSWTexture read FImgSecondaries write SetImgSecondaries;
    property ImgSec0: TOSWTexture read FImgSec0 write SetImgSec0;
    property ImgSec1: TOSWTexture read FImgSec1 write SetImgSec1;
    property ImgSec2: TOSWTexture read FImgSec2 write SetImgSec2;
    property ImgSec3: TOSWTexture read FImgSec3 write SetImgSec3;
    property ImgSec4: TOSWTexture read FImgSec4 write SetImgSec4;
    property ImgSec5: TOSWTexture read FImgSec5 write SetImgSec5;
    property GlowScaleX: Single read FGlowScaleX write FGlowScaleX;
    property GlowScaleY: Single read FGlowScaleY write FGlowScaleY;
    property GlowSecScaleX: Single read FGlowSecScaleX write FGlowSecScaleX;
    property GlowSecScaleY: Single read FGlowSecScaleY write FGlowSecScaleY;
    property RaysScaleX: Single read FRaysScaleX write FRaysScaleX;
    property RaysScaleY: Single read FRaysScaleY write FRaysScaleY;
    property RingScaleX: Single read FRingScaleX write FRingScaleX;
    property RingScaleY: Single read FRingScaleY write FRingScaleY;
    property RingMulX: Single read FRingMulX write FRingMulX;
    property RingMulY: Single read FRingMulY write FRingMulY;
    property SecondariesScaleX: Single read FSecondariesScaleX write FSecondariesScaleX;
    property SecondariesScaleY: Single read FSecondariesScaleY write FSecondariesScaleY;
    property OffsetX: Single read FOffsetX write FOffsetX;
    property OffsetY: Single read FOffsetY write FOffsetY;
    property Sec0ScaleX: Single read FSec0ScaleX write FSec0ScaleX;
    property Sec0ScaleY: Single read FSec0ScaleY write FSec0ScaleY;
    property Sec0MulX: Single read FSec0MulX write FSec0MulX;
    property Sec0MulY: Single read FSec0MulY write FSec0MulY;
    property Sec1ScaleX: Single read FSec1ScaleX write FSec1ScaleX;
    property Sec1ScaleY: Single read FSec1ScaleY write FSec1ScaleY;
    property Sec1MulX: Single read FSec1MulX write FSec1MulX;
    property Sec1MulY: Single read FSec1MulY write FSec1MulY;
    property Sec2ScaleX: Single read FSec2ScaleX write FSec2ScaleX;
    property Sec2ScaleY: Single read FSec2ScaleY write FSec2ScaleY;
    property Sec2MulX: Single read FSec2MulX write FSec2MulX;
    property Sec2MulY: Single read FSec2MulY write FSec2MulY;
    property Sec3ScaleX: Single read FSec3ScaleX write FSec3ScaleX;
    property Sec3ScaleY: Single read FSec3ScaleY write FSec3ScaleY;
    property Sec3MulX: Single read FSec3MulX write FSec3MulX;
    property Sec3MulY: Single read FSec3MulY write FSec3MulY;
    property Sec4ScaleX: Single read FSec4ScaleX write FSec4ScaleX;
    property Sec4ScaleY: Single read FSec4ScaleY write FSec4ScaleY;
    property Sec4MulX: Single read FSec4MulX write FSec4MulX;
    property Sec4MulY: Single read FSec4MulY write FSec4MulY;
    property Sec5ScaleX: Single read FSec5ScaleX write FSec5ScaleX;
    property Sec5ScaleY: Single read FSec5ScaleY write FSec5ScaleY;
    property Sec5MulX: Single read FSec5MulX write FSec5MulX;
    property Sec5MulY: Single read FSec5MulY write FSec5MulY;
    property InterpTime: Integer read FInterpTime write FInterpTime;
    property ObjectsSorting;
    property Position;
    property Visible;
    property OnProgress;
    property Behaviours;
    property Effects;
  end;

implementation

const
  { 0x008F4AF4: the white homogeneous vector the parser defaults start from }
  cWhiteHmgVector: TVector = (1, 1, 1, 1);
  { 0x008F4B44: the identity homogeneous matrix }
  cIdentityHmgMatrix: TMatrix = ((1, 0, 0, 0), (0, 1, 0, 0), (0, 0, 1, 0), (0, 0, 0, 1));
  { 0x008F4A98: the null affine vector }
  cNullVector: TAffineVector = (0, 0, 0);
  { 0x008F4BE8 / 0x008F4BE0 }
  c2PI: Single = 6.2831854820251465;
  cPIdiv180: Single = 0.01745329238474369;

  { the render states of the state cache this unit saves and sets (cache state ordinals) }
  stBlend = 2;
  stAlphaTest = 0;
  stColorMaterial = 3;
  stCullFace = 4;
  stDepthTest = 5;
  stFog = 7;
  stLighting = 8;
  stLineSmooth = 9;
  stTexture2D = $14;
  stScissor = $17;

type
  TDoubleMatrix = array[0..15] of Double;
  TViewport4i = array[0..3] of GLint;
  PAffineVector = ^TAffineVector;

{ ---- small routines of the game's vector geometry unit (_Unit87), written from their installed code ---- }

{ 0x004A21E8 }
procedure VectorMake4(out V: TVector; X, Y, Z, W: Single);
begin
  V[0] := X; V[1] := Y; V[2] := Z; V[3] := W;
end;

{ 0x004A2188 / 0x004A22F4 }
function AffineVectorMake(X, Y, Z: Single): TAffineVector;
begin
  Result[0] := X; Result[1] := Y; Result[2] := Z;
end;

{ 0x004A21A0 }
procedure SetAffineVector(out D: TAffineVector; const S: TVector);
begin
  D[0] := S[0]; D[1] := S[1]; D[2] := S[2];
end;

{ 0x004A2504 }
function VectorSubtract(const A, B: TAffineVector): TAffineVector;
begin
  Result[0] := A[0] - B[0]; Result[1] := A[1] - B[1]; Result[2] := A[2] - B[2];
end;

{ 0x004A2A08 }
function VectorDotProduct(const A, B: TAffineVector): Single;
begin
  Result := A[0] * B[0] + A[1] * B[1] + A[2] * B[2];
end;

{ 0x004A368C }
function VectorScale(const V: TAffineVector; Factor: Single): TAffineVector;
begin
  Result[0] := V[0] * Factor; Result[1] := V[1] * Factor; Result[2] := V[2] * Factor;
end;

{ 0x004A35D4 }
procedure ScaleVector(var V: TAffineVector; Factor: Single);
begin
  V[0] := V[0] * Factor; V[1] := V[1] * Factor; V[2] := V[2] * Factor;
end;

{ 0x004A3D40 }
procedure SetDoubleMatrix(out D: TDoubleMatrix; const S: TMatrix);
var
  I: Integer;
begin
  for I := 0 to 15 do
    D[I] := S[I shr 2][I and 3];
end;

{ 0x004A2B6C }
function Lerp(Start, Stop, T: Single): Single;
begin
  Result := (Stop - Start) * T + Start;
end;

{ 0x004A2DB0 }
function VectorLerp(const A, B: TVector; T: Single): TVector;
begin
  Result[0] := (B[0] - A[0]) * T + A[0];
  Result[1] := (B[1] - A[1]) * T + A[1];
  Result[2] := (B[2] - A[2]) * T + A[2];
  Result[3] := (B[3] - A[3]) * T + A[3];
end;

{ 0x004A6A5C: fistp with the default (to nearest even) rounding }
function RoundInt(X: Single): Integer;
begin
  Result := Round(X);
end;

{ 0x004A6634 }
procedure SinCos1(Theta: Single; out S, C: Single);
begin
  S := Sin(Theta);
  C := Cos(Theta);
end;

{ 0x004A6644 }
procedure SinCosR(Theta, Radius: Single; out S, C: Single);
begin
  S := Sin(Theta) * Radius;
  C := Cos(Theta) * Radius;
end;

{ 0x004A665C: fills sine and cosine tables between two angles (degrees) }
procedure PrepareSinCosCache(var S, C: array of Single; StartAngle, StopAngle: Single);
var
  I, H: Integer;
  D, Alpha, Beta: Single;
begin
  StopAngle := StopAngle + 1e-5;
  H := High(S);
  if H > 0 then
    D := (StopAngle - StartAngle) * cPIdiv180 / H
  else
    D := 0;
  if H < 1000 then
  begin
    Alpha := 2 * Sqr(Sin(D * 0.5));
    Beta := Sin(D);
    SinCos1(StartAngle, S[0], C[0]);
    for I := 0 to H - 1 do
    begin
      C[I + 1] := C[I] - Alpha * C[I] - Beta * S[I];
      S[I + 1] := S[I] - Alpha * S[I] + Beta * C[I];
    end;
  end
  else
    for I := 0 to H do
      SinCos1(I * D + StartAngle, S[I], C[I]);
end;

{ 0x0089A218 (_Unit90) }
function RoundUpToPowerOf2(Value: Integer): Integer;
begin
  Result := 1;
  while Value > Result do
    Result := Result + Result;
end;

{ ---- state cache access (the cache class of _Unit104) ---- }

{ ors the low byte of an object style set with Bits (the game sets style bits by their byte value) }
function StyleOr(const Styles: TOSWObjectStyles; Bits: Byte): TOSWObjectStyles;
begin
  Result := Styles;
  PByte(@Result)^ := PByte(@Result)^ or Bits;
end;

function StateCache(var rci: TRenderContextInfo): TOSWStateCache; inline;
begin
  Result := TOSWStateCache(rci.GLStates);
end;

function CacheHasState(var rci: TRenderContextInfo; State: Integer): Boolean;
begin
  Result := StateCache(rci).Sub_StateEnabled(TOSWState(State));
end;

{ ---------------------------------- TOSWFlareGradient ---------------------------------- }

{ 0x0058010C }
constructor TOSWFlareGradient.Create(AOwner: TPersistent);
begin
  inherited Create(AOwner);
  FFromColor := TOSWColor.Create(Self);
  FToColor := TOSWColor.Create(Self);
end;

{ 0x00580164 }
constructor TOSWFlareGradient.CreateInitialized(AOwner: TPersistent; const AFromColor, AToColor: TVector);
begin
  Create(AOwner);
  FFromColor.Initialize(AFromColor);
  FToColor.Initialize(AToColor);
end;

{ 0x005801BC }
destructor TOSWFlareGradient.Destroy;
begin
  FToColor.Free;
  FFromColor.Free;
  inherited Destroy;
end;

{ 0x005801F4 }
procedure TOSWFlareGradient.Assign(Source: TPersistent);
begin
  if Source is TOSWFlareGradient then
  begin
    SetFromColor(TOSWFlareGradient(Source).FFromColor);
    SetToColor(TOSWFlareGradient(Source).FToColor);
  end;
end;

{ 0x00580228 }
procedure TOSWFlareGradient.Sub_00580228(A, B: TOSWFlareGradient; T: Single);
var
  L: TVector;
begin
  L := VectorLerp(A.FFromColor.Color, B.FFromColor.Color, T);
  FFromColor.SetColor(L);
  L := VectorLerp(A.FToColor.Color, B.FToColor.Color, T);
  FToColor.SetColor(L);
end;

{ 0x00580284 }
function TOSWFlareGradient.Sub_00580284(Parser: TOSWParserStruct): Boolean;
var
  V: TVector;
begin
  Result := False;
  if Parser <> nil then
  begin
    V := cWhiteHmgVector;
    Parser.Sub_0089667C(V, 'fromcolor', 4);
    FFromColor.SetColor(V);
    V := cWhiteHmgVector;
    Parser.Sub_0089667C(V, 'tocolor', 4);
    FToColor.SetColor(V);
    Result := True;
  end;
end;

{ 0x0058031C }
procedure TOSWFlareGradient.SetFromColor(Value: TOSWColor);
begin
  FFromColor.Assign(Value);
end;

{ 0x00580328 }
procedure TOSWFlareGradient.SetToColor(Value: TOSWColor);
begin
  FToColor.Assign(Value);
end;

{ ------------------------------------ TOSWLensFlare ------------------------------------ }

{ 0x00580334 }
constructor TOSWLensFlare.Create(AOwner: TComponent);
var
  V1, V2: TVector;
begin
  inherited Create(AOwner);
  { the game ors the style byte with 9: osDirectDraw and the fourth style (no visibility culling) }
  ObjectStyle := StyleOr(ObjectStyle, 9); { osDirectDraw and the style of ordinal 3 }
  FSize := 50;
  FSeed := 1465;
  FSqueeze := 1;
  FNumStreaks := 4;
  FStreakWidth := 2;
  FNumSecs := 8;
  FAutoZTest := True;
  FFlareIsNotOccluded := True;
  FDynamic := True;
  SetResolution(64);
  FElements := [feGlow, feRing, feStreaks, feRays, feSecondaries];
  VectorMake4(V1, 1, 1, 0.8, 0.3);
  VectorMake4(V2, 1, 0.2, 0, 0);
  FGlowGradient := TOSWFlareGradient.CreateInitialized(Self, V1, V2);
  VectorMake4(V1, 0.5, 0.2, 0, 0.1);
  VectorMake4(V2, 0.5, 0.4, 0, 0.1);
  FRingGradient := TOSWFlareGradient.CreateInitialized(Self, V1, V2);
  VectorMake4(V1, 1, 1, 1, 0.2);
  VectorMake4(V2, 0.2, 0, 1, 0);
  FStreaksGradient := TOSWFlareGradient.CreateInitialized(Self, V1, V2);
  VectorMake4(V1, 1, 0.8, 0.5, 0.05);
  VectorMake4(V2, 0.5, 0.2, 0, 0);
  FRaysGradient := TOSWFlareGradient.CreateInitialized(Self, V1, V2);
  VectorMake4(V1, 0, 0.2, 1, 0);
  VectorMake4(V2, 0, 0.8, 0.2, 0.15);
  FSecondariesGradient := TOSWFlareGradient.CreateInitialized(Self, V1, V2);
  FTexRays := TOSWTextureHandle.Create;
end;

{ 0x00580584 }
destructor TOSWLensFlare.Destroy;
begin
  SetPreRenderPoint(nil);
  FGlowGradient.Free;
  FRingGradient.Free;
  FStreaksGradient.Free;
  FRaysGradient.Free;
  FSecondariesGradient.Free;
  FOcclusionQuery.Free;
  FTexRays.Free;
  inherited Destroy;
end;

{ 0x00580600 }
procedure TOSWLensFlare.Assign(Source: TPersistent);
var
  S: TOSWLensFlare;
begin
  if Source is TOSWLensFlare then
  begin
    S := TOSWLensFlare(Source);
    SetGlowGradient(S.FGlowGradient);
    SetRingGradient(S.FRingGradient);
    SetStreaksGradient(S.FStreaksGradient);
    SetRaysGradient(S.FRaysGradient);
    SetSecondariesGradient(S.FSecondariesGradient);
    SetSize(S.FSize);
    SetSeed(S.FSeed);
    SetSqueeze(S.FSqueeze);
    SetNumStreaks(S.FNumStreaks);
    SetStreakWidth(S.FStreakWidth);
    SetStreakAngle(S.FStreakAngle);
    SetNumSecs(S.FNumSecs);
    SetResolution(S.FResolution);
    SetAutoZTest(S.FAutoZTest);
    SetElements(S.FElements);
    FDynamic := S.FDynamic;
    Visible := S.Visible;
  end;
end;

{ 0x005806FC }
procedure TOSWLensFlare.Sub_005806FC(A, B: TOSWLensFlare; T: Single);
begin
  SetSize(RoundInt(Lerp(A.FSize, B.FSize, T)));
  SetSeed(RoundInt(Lerp(A.FSeed, B.FSeed, T)));
  SetSqueeze(Lerp(A.FSqueeze, B.FSqueeze, T));
  SetNumStreaks(RoundInt(Lerp(A.FNumStreaks, B.FNumStreaks, T)));
  SetStreakWidth(Lerp(A.FStreakWidth, B.FStreakWidth, T));
  SetStreakAngle(Lerp(A.FStreakAngle, B.FStreakAngle, T));
  SetNumSecs(RoundInt(Lerp(A.FNumSecs, B.FNumSecs, T)));
  SetResolution(RoundInt(Lerp(A.FResolution, B.FResolution, T)));
  SetAutoZTest(RoundInt(Lerp(Ord(A.FAutoZTest), Ord(B.FAutoZTest), T)) = 1);
  if T <= 0.5 then
    SetElements(A.FElements)
  else
    SetElements(B.FElements);
  FGlowGradient.Sub_00580228(A.FGlowGradient, B.FGlowGradient, T);
  FRingGradient.Sub_00580228(A.FRingGradient, B.FRingGradient, T);
  FStreaksGradient.Sub_00580228(A.FStreaksGradient, B.FStreaksGradient, T);
  FRaysGradient.Sub_00580228(A.FRaysGradient, B.FRaysGradient, T);
  FSecondariesGradient.Sub_00580228(A.FSecondariesGradient, B.FSecondariesGradient, T);
  FDynamic := RoundInt(Lerp(Ord(A.FDynamic), Ord(B.FDynamic), T)) = 1;
  Visible := RoundInt(Lerp(Ord(A.Visible), Ord(B.Visible), T)) = 1;
end;

{ 0x00580A14 }
procedure TOSWLensFlare.Notification(AComponent: TComponent; Operation: TOperation);
begin
  if (Operation = opRemove) and (AComponent = FPreRenderPoint) then
    SetPreRenderPoint(nil);
  inherited Notification(AComponent, Operation);
end;

{ 0x00580A44 }
procedure TOSWLensFlare.SetupRenderingOptions(var rci: TRenderContextInfo);
var
  Cache: TOSWStateCache;
begin
  Cache := StateCache(rci);
  FSavedState8 := CacheHasState(rci, stLighting);
  FSavedState5 := CacheHasState(rci, stDepthTest);
  FSavedState7 := CacheHasState(rci, stFog);
  FSavedState3 := CacheHasState(rci, stColorMaterial);
  FSavedState4 := CacheHasState(rci, stCullFace);
  FSavedDepthFunc := Byte(Cache.DepthFunc);
  FSavedDepthWriteMask := Byte(Cache.DepthWriteMask);
  FSavedState2 := CacheHasState(rci, stBlend);
  FSavedBlendSrc := Byte(Cache.BlendSrc);
  FSavedBlendDst := Byte(Cache.BlendDst);
  FSavedState9 := CacheHasState(rci, stLineSmooth);
  FSavedLineWidth := Cache.LineWidth;
  glGetFloatv(GL_CURRENT_COLOR, @FSavedColor);
  Cache.Sub_0088EFE8(stLighting);
  Cache.Sub_0088EFE8(stDepthTest);
  Cache.Sub_0088EFE8(stFog);
  Cache.Sub_0088EFE8(stColorMaterial);
  Cache.Sub_0088EFE8(stCullFace);
  Cache.Sub_0088FAF8(False);
  Cache.Sub_0088EF90(stBlend);
  Cache.Sub_0088FB78(6, 1);
end;

{ 0x00580B7C }
procedure TOSWLensFlare.RestoreRenderingOptions(var rci: TRenderContextInfo);
var
  Cache: TOSWStateCache;
begin
  Cache := StateCache(rci);
  glColor4fv(@FSavedColor);
  Cache.Sub_0088FBC0(FSavedLineWidth);
  Cache.Sub_0088F0E0(stLineSmooth, FSavedState9);
  Cache.Sub_0088F0E0(stBlend, FSavedState2);
  Cache.Sub_0088FB78(FSavedBlendSrc, FSavedBlendDst);
  Cache.Sub_0088FAF8(Boolean(FSavedDepthWriteMask));
  Cache.Sub_0088FB14(FSavedDepthFunc);
  Cache.Sub_0088F0E0(stCullFace, FSavedState4);
  Cache.Sub_0088F0E0(stColorMaterial, FSavedState3);
  Cache.Sub_0088F0E0(stFog, FSavedState7);
  Cache.Sub_0088F0E0(stDepthTest, FSavedState5);
  Cache.Sub_0088F0E0(stLighting, FSavedState8);
end;

{ 0x00580C40 }
procedure TOSWLensFlare.RenderRays(var rci: TRenderContextInfo; const Size: Single);
var
  I: Integer;
  RndRadius: Single;
begin
  StateCache(rci).Sub_0088FBC0(1);
  glBegin(GL_LINES);
  for I := 0 to FResolution * 20 - 1 do
  begin
    if (I and 1) <> 0 then
      RndRadius := Random * 1.5 * Size
    else
      RndRadius := Random * Size;
    glColor4fv(FRaysGradient.FromColor.Sub_004E9BEC);
    glVertex2f(0, 0);
    glColor4fv(FRaysGradient.ToColor.Sub_004E9BEC);
    glVertex2f(RndRadius * FCos20Res[I], RndRadius * FSin20Res[I] * FSqueeze);
  end;
  glEnd;
end;

{ 0x00580D18 }
procedure TOSWLensFlare.RenderStreaks(var rci: TRenderContextInfo);
var
  I: Integer;
  A, F, S, C: Single;
begin
  StateCache(rci).Sub_0088EF90(stLineSmooth);
  StateCache(rci).Sub_0088FBC0(FStreakWidth);
  A := c2PI / FNumStreaks;
  F := 1.5 * FCurrSize;
  glBegin(GL_LINES);
  for I := 0 to FNumStreaks - 1 do
  begin
    SinCosR(FStreakAngle * cPIdiv180 + I * A, F, S, C);
    glColor4fv(FStreaksGradient.FromColor.Sub_004E9BEC);
    glVertex3fv(@cNullVector);
    glColor4fv(FStreaksGradient.ToColor.Sub_004E9BEC);
    glVertex2f(C, FSqueeze * S);
  end;
  glEnd;
  StateCache(rci).Sub_0088EFE8(stLineSmooth);
end;

{ 0x00580E18 }
procedure TOSWLensFlare.RenderRing;
var
  I: Integer;
  RW, S0, C0, S, C: Single;
begin
  RW := FCurrSize * (1 / 15);
  glBegin(GL_QUADS);
  S0 := 0;
  C0 := 0.6;
  for I := 0 to FResolution - 1 do
  begin
    S := S0;
    C := C0;
    S0 := FSinRes[I] * 0.6 * FSqueeze;
    C0 := FCosRes[I] * 0.6;

    glColor4fv(FGlowGradient.ToColor.Sub_004E9BEC);
    glVertex2f((FCurrSize - RW) * C, (FCurrSize - RW) * S);
    glColor4fv(FRingGradient.FromColor.Sub_004E9BEC);
    glVertex2f(FCurrSize * C, FSqueeze * FCurrSize * S);

    glVertex2f(FCurrSize * C0, FCurrSize * S0);
    glColor4fv(FGlowGradient.ToColor.Sub_004E9BEC);
    glVertex2f((FCurrSize - RW) * C0, (FCurrSize - RW) * S0);

    glColor4fv(FRingGradient.FromColor.Sub_004E9BEC);
    glVertex2f(FCurrSize * C, FCurrSize * S);
    glVertex2f(FCurrSize * C0, FCurrSize * S0);

    glColor4fv(FGlowGradient.ToColor.Sub_004E9BEC);
    glVertex2f((FCurrSize + RW) * C0, (FCurrSize + RW) * S0);
    glVertex2f((FCurrSize + RW) * C, (FCurrSize + RW) * S);
  end;
  glEnd;
end;

{ 0x00581080 }
procedure TOSWLensFlare.RenderSecondaries(var rci: TRenderContextInfo; const PosVector: TAffineVector);
var
  I, J: Integer;
  Rnd: Single;
  V: TAffineVector;
  Grad: TOSWFlareGradient;
begin
  for J := 1 to FNumSecs do
  begin
    Rnd := Random * 2 - 1;
    if Rnd < 0 then
      V := VectorScale(PosVector, Rnd)
    else
      V := VectorScale(PosVector, 0.8 * Rnd);
    if J mod 3 = 0 then
      Grad := FGlowGradient
    else
      Grad := FSecondariesGradient;
    Rnd := (Random + 0.1) * FCurrSize * 0.25;
    glBegin(GL_TRIANGLE_FAN);
    glColor4fv(Grad.FromColor.Sub_004E9BEC);
    glVertex2f(V[0], V[1]);
    glColor4fv(Grad.ToColor.Sub_004E9BEC);
    for I := 0 to FResolution - 1 do
      glVertex2f(FCosRes[I] * Rnd + V[0], FSinRes[I] * Rnd + V[1]);
    glEnd;
  end;
end;

{ 0x005811EC }
procedure TOSWLensFlare.Sub_005811EC(var rci: TRenderContextInfo);
var
  WX, WY, WZ: Double;
  Depth: Single;
  ScissorOn: Boolean;
  OldSeed: Integer;
  ScreenPos, PosVector, V, Win: TAffineVector;
  MProj, MView: TDoubleMatrix;
  M: TMatrix;
  VP: TViewport4i;
  UseQuery: Boolean;
  I: Integer;
begin
  if not Visible then
    Exit;
  if StateCache(rci).Prop110 = 1 then
    Exit;
  SetAffineVector(PosVector, Sub_004CA428);
  V := VectorSubtract(PosVector, PAffineVector(@rci.cameraPosition)^);
  if VectorDotProduct(PAffineVector(@rci.cameraDirection)^, V) > 0 then
  begin
    SetDoubleMatrix(MProj, Scene.CurrentBuffer.ProjectionMatrix);
    SetDoubleMatrix(MView, Scene.CurrentBuffer.ModelViewMatrix);
    VP[0] := 0;
    VP[1] := 0;
    VP[2] := rci.viewPortSize.cx;
    VP[3] := rci.viewPortSize.cy;
    gluProject(PosVector[0], PosVector[1], PosVector[2], @MView, @MProj, @VP, @WX, @WY, @WZ);
    Win := AffineVectorMake(WX, WY, WZ);
    ScreenPos := AffineVectorMake(Win[0] - rci.viewPortSize.cx * 0.5, Win[1] - rci.viewPortSize.cy * 0.5, 0);
    FFlareOnScreen := True;
  end
  else
  begin
    FFlareOnScreen := False;
    FFlareIsNotOccluded := False;
  end;
  if not FFlareOnScreen then
    Exit;

  ScissorOn := CacheHasState(rci, stScissor);
  StateCache(rci).Sub_0088F148(stScissor);
  glMatrixMode(GL_MODELVIEW);
  glPushMatrix;
  glLoadMatrixf(@Scene.CurrentBuffer.BaseProjectionMatrix);
  glMatrixMode(GL_PROJECTION);
  glPushMatrix;
  M := cIdentityHmgMatrix;
  M[0][0] := 2 / rci.viewPortSize.cx;
  M[1][1] := 2 / rci.viewPortSize.cy;
  glLoadMatrixf(@M);

  if FAutoZTest then
  begin
    if FDynamic and (GL_HP_occlusion_test or GL_ARB_occlusion_query) then
    begin
      FFlareIsNotOccluded := True;
      glColorMask(False, False, False, False);
      StateCache(rci).Sub_0088FAF8(False);
      UseQuery := GL_ARB_occlusion_query;
      if UseQuery then
      begin
        if FOcclusionQuery = nil then
          FOcclusionQuery := TOSWOcclusionQueryHandle.Create;
        if FOcclusionQuery.Handle = 0 then
        begin
          FOcclusionQuery.AllocateHandle;
          FOcclusionQuery.Sub_004C08D0;
        end
        else if Sub_004BFA1C = FOcclusionQuery.RenderingContext then
          FOcclusionQuery.Sub_004C08D0
        else
          UseQuery := False;
      end;
      if not UseQuery then
        glEnable(GL_OCCLUSION_TEST_HP);
      StateCache(rci).Sub_0088FB14(3);
      glBegin(GL_QUADS);
      glVertex3f(ScreenPos[0] + 2, ScreenPos[1], 1);
      glVertex3f(ScreenPos[0], ScreenPos[1] + 2, 1);
      glVertex3f(ScreenPos[0] - 2, ScreenPos[1], 1);
      glVertex3f(ScreenPos[0], ScreenPos[1] - 2, 1);
      glEnd;
      StateCache(rci).Sub_0088FB14(2);
      if UseQuery then
      begin
        FOcclusionQuery.Sub_004C08EC;
        FFlareIsNotOccluded := FOcclusionQuery.Sub_004C0900 <> 0;
      end
      else
      begin
        glDisable(GL_OCCLUSION_TEST_HP);
        glGetBooleanv(GL_OCCLUSION_TEST_RESULT_HP, @FFlareIsNotOccluded);
      end;
      StateCache(rci).Sub_0088FAF8(True);
      glColorMask(True, True, True, True);
    end
    else
    begin
      glReadPixels(RoundInt(Win[0]), rci.viewPortSize.cy - RoundInt(rci.viewPortSize.cy - Win[1]), 1, 1,
        GL_DEPTH_COMPONENT, GL_FLOAT, @Depth);
      FFlareIsNotOccluded := Depth >= 1;
    end;
  end;

  if (FCurrSize > 0) and ((feSecondaries in FElements) or (feGlow in FElements)) then
  begin
    OldSeed := RandSeed;
    RandSeed := FSeed;
    SetupRenderingOptions(rci);
    if feGlow in FElements then
    begin
      glTranslatef(ScreenPos[0], ScreenPos[1], ScreenPos[2]);
      glBegin(GL_TRIANGLE_FAN);
      glColor4fv(FGlowGradient.FromColor.Sub_004E9BEC);
      glVertex2f(0, 0);
      glColor4fv(FGlowGradient.ToColor.Sub_004E9BEC);
      for I := 0 to FResolution - 1 do
        glVertex2f(FCurrSize * FCosRes[I], FSqueeze * FCurrSize * FSinRes[I]);
      glEnd;
      glLoadMatrixf(@M);
    end;
    if feSecondaries in FElements then
      RenderSecondaries(rci, ScreenPos);
    RestoreRenderingOptions(rci);
    RandSeed := OldSeed;
  end;
  glPopMatrix;
  glMatrixMode(GL_MODELVIEW);
  glPopMatrix;
  if ScissorOn then
    StateCache(rci).Sub_0088F0F0(stScissor);
end;

{ 0x0058177C }
procedure TOSWLensFlare.Sub_004C9A0C(var rci: TRenderContextInfo);
var
  WX, WY, WZ: Double;
  ScreenPos, PosVector, Win: TAffineVector;
  M: TMatrix;
  MProj, MView: TDoubleMatrix;
  VP: TViewport4i;
  ScissorOn: Boolean;
  OldSeed, TexHandle: Integer;
begin
  if not Visible then
    Exit;
  if StateCache(rci).Prop110 = 1 then
    Exit;
  if (not FFlareOnScreen) and (FCurrSize <= 0) then
    Exit;
  if FDynamic then
  begin
    if FFlareOnScreen and FFlareIsNotOccluded then
    begin
      FCurrSize := FDeltaTime * 10 * FSize + FCurrSize;
      if FSize < FCurrSize then
        FCurrSize := FSize;
    end
    else
    begin
      FCurrSize := FCurrSize - FDeltaTime * 10 * FSize;
      if FCurrSize < 0 then
        FCurrSize := 0;
    end;
  end
  else if FFlareOnScreen and FFlareIsNotOccluded then
    FCurrSize := FSize
  else
    FCurrSize := 0;

  if FCurrSize > 0 then
  begin
    SetAffineVector(PosVector, Sub_004CA428);
    SetDoubleMatrix(MProj, Scene.CurrentBuffer.ProjectionMatrix);
    SetDoubleMatrix(MView, Scene.CurrentBuffer.ModelViewMatrix);
    VP[0] := 0;
    VP[1] := 0;
    VP[2] := rci.viewPortSize.cx;
    VP[3] := rci.viewPortSize.cy;
    gluProject(PosVector[0], PosVector[1], PosVector[2], @MView, @MProj, @VP, @WX, @WY, @WZ);
    Win := AffineVectorMake(WX, WY, WZ);
    ScreenPos := AffineVectorMake(Win[0] - rci.viewPortSize.cx * 0.5, Win[1] - rci.viewPortSize.cy * 0.5, 0);
    ScissorOn := CacheHasState(rci, stScissor);
    StateCache(rci).Sub_0088F148(stScissor);
    glMatrixMode(GL_MODELVIEW);
    glPushMatrix;
    glLoadMatrixf(@Scene.CurrentBuffer.BaseProjectionMatrix);
    glMatrixMode(GL_PROJECTION);
    glPushMatrix;
    M := cIdentityHmgMatrix;
    M[0][0] := 2 / rci.viewPortSize.cx;
    M[1][1] := 2 / rci.viewPortSize.cy;
    glLoadMatrixf(@M);
    OldSeed := RandSeed;
    RandSeed := FSeed;
    SetupRenderingOptions(rci);
    if [feRing, feStreaks, feRays] * FElements <> [] then
    begin
      glTranslatef(ScreenPos[0], ScreenPos[1], ScreenPos[2]);
      if feStreaks in FElements then
        RenderStreaks(rci);
      if feRays in FElements then
      begin
        TexHandle := FTexRays.Handle;
        if TexHandle <> 0 then
        begin
          StateCache(rci).Sub_0088F8A8(0, GL_TEXTURE_2D, TexHandle);
          StateCache(rci).Sub_0088EF90(stTexture2D);
          glTexEnvi(GL_TEXTURE_ENV, GL_TEXTURE_ENV_MODE, GL_MODULATE);
          glBegin(GL_QUADS);
          glTexCoord2f(0, 0);
          glVertex2f(-FCurrSize, -FCurrSize);
          glTexCoord2f(1, 0);
          glVertex2f(FCurrSize, -FCurrSize);
          glTexCoord2f(1, 1);
          glVertex2f(FCurrSize, FCurrSize);
          glTexCoord2f(0, 1);
          glVertex2f(-FCurrSize, FCurrSize);
          glEnd;
          StateCache(rci).Sub_0088EFE8(stTexture2D);
        end
        else
          RenderRays(rci, FCurrSize);
      end;
      if feRing in FElements then
        RenderRing;
      glLoadMatrixf(@M);
    end;
    RestoreRenderingOptions(rci);
    RandSeed := OldSeed;
    glPopMatrix;
    glMatrixMode(GL_MODELVIEW);
    glPopMatrix;
    if ScissorOn then
      StateCache(rci).Sub_0088F0F0(stScissor);
  end;
  if Sub_004C9D90 > 0 then
    Sub_004CBFB4(0, Sub_004C9D90 - 1, rci);
end;

{ 0x00581C2C }
procedure TOSWLensFlare.Sub_00890850(const ProgressTime: TProgressTimes);
begin
  inherited Sub_00890850(ProgressTime);
  FDeltaTime := ProgressTime.deltaTime;
end;

{ 0x00581C48 }
procedure TOSWLensFlare.PreRender(ActiveBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo);
var
  MaxTex, TexSize, Wrap: Integer;
  Buf: Pointer;
begin
  if FTexRays.Handle <> 0 then
    Exit;
  glMatrixMode(GL_PROJECTION);
  glPushMatrix;
  glLoadIdentity;
  gluOrtho2D(0, ActiveBuffer.Sub_004D1860, 0, ActiveBuffer.Sub_004D1868);
  glMatrixMode(GL_MODELVIEW);
  glPushMatrix;
  glLoadIdentity;
  SetupRenderingOptions(rci);
  TexSize := RoundUpToPowerOf2(FSize);
  if TexSize < FSize * 1.5 then
    TexSize := TexSize * 2;
  glGetIntegerv(GL_MAX_TEXTURE_SIZE, @MaxTex);
  if TexSize > MaxTex then
    TexSize := MaxTex;
  StateCache(rci).Sub_0088EFE8(stBlend);
  glColor4f(0, 0, 0, 0);
  glBegin(GL_QUADS);
  glVertex2f(0, 0);
  glVertex2f(TexSize + 4, 0);
  glVertex2f(TexSize + 4, TexSize + 4);
  glVertex2f(0, TexSize + 4);
  glEnd;
  StateCache(rci).Sub_0088EF90(stBlend);
  glTranslatef(TexSize * 0.5 + 2, TexSize * 0.5 + 2, 0);
  RenderRays(rci, TexSize * 0.5);
  FTexRays.AllocateHandle;
  StateCache(rci).Sub_0088F8A8(0, GL_TEXTURE_2D, FTexRays.Handle);
  if GL_EXT_texture_edge_clamp then
    Wrap := GL_CLAMP_TO_EDGE
  else
    Wrap := GL_CLAMP;
  glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_S, Wrap);
  glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_T, Wrap);
  glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MIN_FILTER, GL_LINEAR);
  glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MAG_FILTER, GL_LINEAR);
  GetMem(Buf, TexSize * TexSize * 4);
  try
    glReadPixels(2, 2, TexSize, TexSize, GL_RGBA, GL_UNSIGNED_BYTE, Buf);
    glTexImage2D(GL_TEXTURE_2D, 0, GL_RGBA8, TexSize, TexSize, 0, GL_RGBA, GL_UNSIGNED_BYTE, Buf);
  finally
    FreeMem(Buf);
  end;
  RestoreRenderingOptions(rci);
  glPopMatrix;
  glMatrixMode(GL_PROJECTION);
  glPopMatrix;
  glMatrixMode(GL_MODELVIEW);
  Sub_004B0304;
end;

{ 0x00581F44 }
procedure TOSWLensFlare.SetGlowGradient(Value: TOSWFlareGradient);
begin
  FGlowGradient.Assign(Value);
  Sub_004CB85C;
end;

{ 0x00581F60 }
procedure TOSWLensFlare.SetRingGradient(Value: TOSWFlareGradient);
begin
  FRingGradient.Assign(Value);
  Sub_004CB85C;
end;

{ 0x00581F7C }
procedure TOSWLensFlare.SetStreaksGradient(Value: TOSWFlareGradient);
begin
  FStreaksGradient.Assign(Value);
  Sub_004CB85C;
end;

{ 0x00581F98 }
procedure TOSWLensFlare.SetRaysGradient(Value: TOSWFlareGradient);
begin
  FRaysGradient.Assign(Value);
  Sub_004CB85C;
end;

{ 0x00581FB4 }
procedure TOSWLensFlare.SetSecondariesGradient(Value: TOSWFlareGradient);
begin
  FSecondariesGradient.Assign(Value);
  Sub_004CB85C;
end;

{ 0x00581FD0 }
procedure TOSWLensFlare.SetSize(Value: Integer);
begin
  FSize := Value;
  Sub_004CB85C;
end;

{ 0x00581FE0 }
procedure TOSWLensFlare.SetSeed(Value: Integer);
begin
  FSeed := Value;
  Sub_004CB85C;
end;

{ 0x00581FF0 }
procedure TOSWLensFlare.SetSqueeze(Value: Single);
begin
  FSqueeze := Value;
  Sub_004CB85C;
end;

{ 0x00582008 }
function TOSWLensFlare.IsStoredSqueeze: Boolean;
begin
  Result := FSqueeze <> 1;
end;

{ 0x00582024 }
procedure TOSWLensFlare.SetNumStreaks(Value: Integer);
begin
  FNumStreaks := Value;
  Sub_004CB85C;
end;

{ 0x00582034 }
procedure TOSWLensFlare.SetStreakWidth(Value: Single);
begin
  FStreakWidth := Value;
  Sub_004CB85C;
end;

{ 0x0058204C }
function TOSWLensFlare.IsStoredStreakWidth: Boolean;
begin
  Result := FStreakWidth <> 2;
end;

{ 0x00582068 }
procedure TOSWLensFlare.SetStreakAngle(Value: Single);
begin
  FStreakAngle := Value;
  Sub_004CB85C;
end;

{ 0x00582080 }
procedure TOSWLensFlare.SetNumSecs(Value: Integer);
begin
  FNumSecs := Value;
  Sub_004CB85C;
end;

{ 0x00582090 }
procedure TOSWLensFlare.SetResolution(Value: Integer);
begin
  if FResolution <> Value then
  begin
    FResolution := Value;
    Sub_004CB85C;
    SetLength(FSin20Res, 20 * FResolution);
    SetLength(FCos20Res, 20 * FResolution);
    PrepareSinCosCache(FSin20Res, FCos20Res, 0, 360);
    SetLength(FSinRes, FResolution);
    SetLength(FCosRes, FResolution);
    PrepareSinCosCache(FSinRes, FCosRes, 0, 360);
  end;
end;

{ 0x0058219C }
procedure TOSWLensFlare.SetAutoZTest(Value: Boolean);
begin
  if FAutoZTest <> Value then
  begin
    FAutoZTest := Value;
    Sub_004CB85C;
  end;
end;

{ 0x005821B4 }
procedure TOSWLensFlare.SetElements(Value: TFlareElements);
begin
  if FElements <> Value then
  begin
    FElements := Value;
    Sub_004CB85C;
  end;
end;

{ 0x005821DC }
procedure TOSWLensFlare.SetPreRenderPoint(Value: TOSWRenderPoint);
begin
  if Value <> FPreRenderPoint then
  begin
    if Assigned(FPreRenderPoint) then
      FPreRenderPoint.Sub_004CEFB0(PreRenderEvent);
    FPreRenderPoint := Value;
    if Assigned(FPreRenderPoint) then
      FPreRenderPoint.Sub_004CEF34(PreRenderEvent, PreRenderPointFreed);
  end;
end;

{ 0x0058221C }
procedure TOSWLensFlare.PreRenderEvent(Sender: TObject; var rci: TRenderContextInfo);
begin
  PreRender((rci.scene as TOSWScene).CurrentBuffer, rci);
end;

{ 0x00582240 }
procedure TOSWLensFlare.PreRenderPointFreed(Sender: TObject);
begin
  FPreRenderPoint := nil;
end;

{ -------------------------------- TOSWTextureLensFlare -------------------------------- }

{ 0x0058224C }
constructor TOSWTextureLensFlare.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Randomize;
  FSeed := Random(2000) + 465;
  { the game ors the style byte with 9: osDirectDraw and the fourth style (no visibility culling) }
  ObjectStyle := StyleOr(ObjectStyle, 9); { osDirectDraw and the style of ordinal 3 }
  FSize := 50;
  FCurrSize := FSize;
  FNumSecs := 8;
  FAutoZTest := True;
  FGlowScaleX := 1.0;
  FGlowScaleY := 1.0;
  FGlowSecScaleX := 1.0;
  FGlowSecScaleY := 1.0;
  FRaysScaleX := 1.0;
  FRaysScaleY := 1.0;
  FRingScaleX := 1.0;
  FRingScaleY := 1.0;
  FRingMulX := 1.1;
  FRingMulY := 1.1;
  FSecondariesScaleX := 1.0;
  FSecondariesScaleY := 1.0;
  FOffsetX := 0.0;
  FOffsetY := 0.0;
  FSec0ScaleX := 1.0;
  FSec0ScaleY := 1.0;
  FSec0MulX := 1.15;
  FSec0MulY := 1.15;
  FSec1ScaleX := 1.0;
  FSec1ScaleY := 1.0;
  FSec1MulX := 1.2;
  FSec1MulY := 1.2;
  FSec2ScaleX := 1.0;
  FSec2ScaleY := 1.0;
  FSec2MulX := 1.25;
  FSec2MulY := 1.25;
  FSec3ScaleX := 1.0;
  FSec3ScaleY := 1.0;
  FSec3MulX := 1.3;
  FSec3MulY := 1.3;
  FSec4ScaleX := 1.0;
  FSec4ScaleY := 1.0;
  FSec4MulX := 1.35;
  FSec4MulY := 1.35;
  FSec5ScaleX := 1.0;
  FSec5ScaleY := 1.0;
  FSec5MulX := 1.4;
  FSec5MulY := 1.4;
  FImgRays := TOSWTexture.Create(Self);
  FImgSecondaries := TOSWTexture.Create(Self);
  FImgSec0 := TOSWTexture.Create(Self);
  FImgSec1 := TOSWTexture.Create(Self);
  FImgSec2 := TOSWTexture.Create(Self);
  FImgSec3 := TOSWTexture.Create(Self);
  FImgSec4 := TOSWTexture.Create(Self);
  FImgSec5 := TOSWTexture.Create(Self);
  FImgRing := TOSWTexture.Create(Self);
  FImgGlow := TOSWTexture.Create(Self);
  FImgGlowSec := TOSWTexture.Create(Self);
  FInterpTime := 200;
end;

{ 0x0058253C }
procedure TOSWTextureLensFlare.SetSize(Value: Integer);
begin
  if Value <> FSize then
  begin
    FSize := Value;
    FCurrSize := FSize;
    Sub_004CB85C;
  end;
end;

{ 0x00582564 }
procedure TOSWTextureLensFlare.SetNumSecs(Value: Integer);
begin
  if Value <> FNumSecs then
  begin
    FNumSecs := Value;
    Sub_004CB85C;
  end;
end;

{ 0x0058257C }
procedure TOSWTextureLensFlare.SetAutoZTest(Value: Boolean);
begin
  if Value <> FAutoZTest then
  begin
    FAutoZTest := Value;
    Sub_004CB85C;
  end;
end;

{ 0x00582914 (nested routines 0x00582594, 0x0058267C, 0x00582700, 0x005827F0) }
procedure TOSWTextureLensFlare.Sub_00582914(var rci: TRenderContextInfo);
var
  SavedDepthTest, SavedLighting, SavedFog, SavedScissor, SavedBlend, SavedAlphaTest: Boolean;
  SavedBlendSrc, SavedBlendDst: Byte;
  ScreenPos: TAffineVector;
  UseQuery: Boolean;
  Depth, Rnd: Single;
  WX, WY, WZ: Double;
  PosVector, V, Win: TAffineVector;
  MProj, MView: TDoubleMatrix;
  M: TMatrix;
  VP: TViewport4i;
  OldSeed, K: Integer;

  { 0x00582594 }
  procedure SetupStates;
  var
    Cache: TOSWStateCache;
  begin
    Cache := StateCache(rci);
    SavedDepthTest := CacheHasState(rci, stDepthTest);
    Cache.Sub_0088EFE8(stDepthTest);
    SavedLighting := CacheHasState(rci, stLighting);
    Cache.Sub_0088EFE8(stLighting);
    SavedFog := CacheHasState(rci, stFog);
    Cache.Sub_0088EFE8(stFog);
    SavedScissor := CacheHasState(rci, stScissor);
    Cache.Sub_0088EFE8(stScissor);
    SavedBlend := CacheHasState(rci, stBlend);
    Cache.Sub_0088EF90(stBlend);
    SavedAlphaTest := CacheHasState(rci, stAlphaTest);
    Cache.Sub_0088EF90(stAlphaTest);
    SavedBlendSrc := Byte(Cache.BlendSrc);
    SavedBlendDst := Byte(Cache.BlendDst);
    Cache.Sub_0088FB78(6, 1);
  end;

  { 0x0058267C }
  procedure RestoreStates;
  var
    Cache: TOSWStateCache;
  begin
    Cache := StateCache(rci);
    Cache.Sub_0088F0E0(stDepthTest, SavedDepthTest);
    Cache.Sub_0088F0E0(stLighting, SavedLighting);
    Cache.Sub_0088F0E0(stFog, SavedFog);
    Cache.Sub_0088F0E0(stScissor, SavedScissor);
    Cache.Sub_0088F0E0(stBlend, SavedBlend);
    Cache.Sub_0088F0E0(stAlphaTest, SavedAlphaTest);
    Cache.Sub_0088FB78(SavedBlendSrc, SavedBlendDst);
  end;

  { 0x00582700 }
  procedure RenderQuad(Tex: TOSWTexture; ASize, ScaleX, ScaleY: Single);
  begin
    Tex.Apply(rci);
    glBegin(GL_QUADS);
    glTexCoord2f(0, 0);
    glVertex3f(-ASize * ScaleX, -ASize * ScaleY, 0);
    glTexCoord2f(1, 0);
    glVertex3f(ASize * ScaleX, -ASize * ScaleY, 0);
    glTexCoord2f(1, 1);
    glVertex3f(ASize * ScaleX, ASize * ScaleY, 0);
    glTexCoord2f(0, 1);
    glVertex3f(-ASize * ScaleX, ASize * ScaleY, 0);
    glEnd;
    Tex.Sub_004ECB24(rci);
  end;

  { 0x005827F0 }
  procedure RenderQuadAt(Tex: TOSWTexture; ASize, ScaleX, ScaleY, MulX, MulY: Single);
  begin
    glPushMatrix;
    glTranslatef(ScreenPos[0] * MulX, ScreenPos[1] * MulY, ScreenPos[2]);
    Tex.Apply(rci);
    glBegin(GL_QUADS);
    glTexCoord2f(0, 0);
    glVertex3f(-ASize * ScaleX, -ASize * ScaleY, 0);
    glTexCoord2f(1, 0);
    glVertex3f(ASize * ScaleX, -ASize * ScaleY, 0);
    glTexCoord2f(1, 1);
    glVertex3f(ASize * ScaleX, ASize * ScaleY, 0);
    glTexCoord2f(0, 1);
    glVertex3f(-ASize * ScaleX, ASize * ScaleY, 0);
    glEnd;
    Tex.Sub_004ECB24(rci);
    glPopMatrix;
  end;

  function Usable(Tex: TOSWTexture): Boolean;
  begin
    Result := (not Tex.Disabled) and (Tex.Image <> nil);
  end;

begin
  if not Visible then
    Exit;
  if StateCache(rci).Prop110 = 1 then
    Exit;
  SetAffineVector(PosVector, Sub_004CA428);
  V := VectorSubtract(PosVector, PAffineVector(@rci.cameraPosition)^);
  if VectorDotProduct(PAffineVector(@rci.cameraDirection)^, V) > 0 then
  begin
    SetDoubleMatrix(MProj, Scene.CurrentBuffer.ProjectionMatrix);
    SetDoubleMatrix(MView, Scene.CurrentBuffer.ModelViewMatrix);
    VP[0] := 0;
    VP[1] := 0;
    VP[2] := rci.viewPortSize.cx;
    VP[3] := rci.viewPortSize.cy;
    gluProject(PosVector[0], PosVector[1], PosVector[2], @MView, @MProj, @VP, @WX, @WY, @WZ);
    Win := AffineVectorMake(WX, WY, WZ);
    ScreenPos := AffineVectorMake(Win[0] - rci.viewPortSize.cx / 2 + FOffsetX,
      Win[1] - rci.viewPortSize.cy / 2 + FOffsetY, 0);
    FFlareOnScreen := True;
  end
  else
  begin
    FFlareOnScreen := False;
    FFlareIsNotOccluded := False;
  end;
  if not FFlareOnScreen then
    Exit;
  glMatrixMode(GL_MODELVIEW);
  glPushMatrix;
  glLoadMatrixf(@Scene.CurrentBuffer.BaseProjectionMatrix);
  glMatrixMode(GL_PROJECTION);
  glPushMatrix;
  M := cIdentityHmgMatrix;
  M[0][0] := 2 / rci.viewPortSize.cx;
  M[1][1] := 2 / rci.viewPortSize.cy;
  glLoadMatrixf(@M);
  if FAutoZTest then
  begin
    if GL_HP_occlusion_test or GL_ARB_occlusion_query then
    begin
      FFlareIsNotOccluded := True;
      glColorMask(False, False, False, False);
      StateCache(rci).Sub_0088FAF8(False);
      UseQuery := GL_ARB_occlusion_query;
      if UseQuery then
      begin
        if FOcclusionQuery = nil then
          FOcclusionQuery := TOSWOcclusionQueryHandle.Create;
        if FOcclusionQuery.Handle = 0 then
        begin
          FOcclusionQuery.AllocateHandle;
          FOcclusionQuery.Sub_004C08D0;
        end
        else if Sub_004BFA1C = FOcclusionQuery.RenderingContext then
          FOcclusionQuery.Sub_004C08D0
        else
          UseQuery := False;
      end;
      if not UseQuery then
        glEnable(GL_OCCLUSION_TEST_HP);
      StateCache(rci).Sub_0088FB14(3);
      glBegin(GL_QUADS);
      glVertex3f(ScreenPos[0] + 2, ScreenPos[1], 1);
      glVertex3f(ScreenPos[0], ScreenPos[1] + 2, 1);
      glVertex3f(ScreenPos[0] - 2, ScreenPos[1], 1);
      glVertex3f(ScreenPos[0], ScreenPos[1] - 2, 1);
      glEnd;
      StateCache(rci).Sub_0088FB14(2);
      if UseQuery then
      begin
        FOcclusionQuery.Sub_004C08EC;
        FFlareIsNotOccluded := FOcclusionQuery.Sub_004C0900 <> 0;
      end
      else
      begin
        glDisable(GL_OCCLUSION_TEST_HP);
        glGetBooleanv(GL_OCCLUSION_TEST_RESULT_HP, @FFlareIsNotOccluded);
      end;
      StateCache(rci).Sub_0088FAF8(True);
      glColorMask(True, True, True, True);
    end
    else
    begin
      glReadPixels(RoundInt(Win[0]), rci.viewPortSize.cy - RoundInt(rci.viewPortSize.cy - Win[1]), 1, 1,
        GL_DEPTH_COMPONENT, GL_FLOAT, @Depth);
      FFlareIsNotOccluded := Depth >= 1;
    end;
  end
  else
    FFlareIsNotOccluded := True;

  if FCurrSize > 0 then
  begin
    OldSeed := RandSeed;
    RandSeed := FSeed;
    SetupStates;
    glPushMatrix;
    glTranslatef(ScreenPos[0], ScreenPos[1], ScreenPos[2]);
    if Usable(FImgGlowSec) then
      RenderQuad(FImgGlowSec, FCurrSize, FGlowSecScaleX, FGlowSecScaleY);
    glPopMatrix;
    if Usable(FImgSecondaries) then
    begin
      glPushMatrix;
      FImgSecondaries.Apply(rci);
      for K := 1 to FNumSecs do
      begin
        Rnd := Random * 2 - 1;
        PosVector := ScreenPos;
        if Rnd < 0 then
          ScaleVector(PosVector, Rnd)
        else
          ScaleVector(PosVector, 0.8 * Rnd);
        glPushMatrix;
        glTranslatef(PosVector[0], PosVector[1], PosVector[2]);
        Rnd := Random * 0.5 + 0.1;
        glBegin(GL_QUADS);
        glTexCoord2f(0, 0);
        glVertex3f(-FCurrSize * Rnd * FSecondariesScaleX, -FCurrSize * Rnd * FSecondariesScaleY, 0);
        glTexCoord2f(1, 0);
        glVertex3f(FCurrSize * Rnd * FSecondariesScaleX, -FCurrSize * Rnd * FSecondariesScaleY, 0);
        glTexCoord2f(1, 1);
        glVertex3f(FCurrSize * Rnd * FSecondariesScaleX, FCurrSize * Rnd * FSecondariesScaleY, 0);
        glTexCoord2f(0, 1);
        glVertex3f(-FCurrSize * Rnd * FSecondariesScaleX, FCurrSize * Rnd * FSecondariesScaleY, 0);
        glEnd;
        glPopMatrix;
      end;
      FImgSecondaries.Sub_004ECB24(rci);
      glPopMatrix;
    end;
    if Usable(FImgSec0) then
      RenderQuadAt(FImgSec0, FCurrSize, FSec0ScaleX, FSec0ScaleY, FSec0MulX, FSec0MulY);
    if Usable(FImgSec1) then
      RenderQuadAt(FImgSec1, FCurrSize, FSec1ScaleX, FSec1ScaleY, FSec1MulX, FSec1MulY);
    if Usable(FImgSec2) then
      RenderQuadAt(FImgSec2, FCurrSize, FSec2ScaleX, FSec2ScaleY, FSec2MulX, FSec2MulY);
    if Usable(FImgSec3) then
      RenderQuadAt(FImgSec3, FCurrSize, FSec3ScaleX, FSec3ScaleY, FSec3MulX, FSec3MulY);
    if Usable(FImgSec4) then
      RenderQuadAt(FImgSec4, FCurrSize, FSec4ScaleX, FSec4ScaleY, FSec4MulX, FSec4MulY);
    if Usable(FImgSec5) then
      RenderQuadAt(FImgSec5, FCurrSize, FSec5ScaleX, FSec5ScaleY, FSec5MulX, FSec5MulY);
    RestoreStates;
    RandSeed := OldSeed;
  end;
  glMatrixMode(GL_PROJECTION);
  glPopMatrix;
  glMatrixMode(GL_MODELVIEW);
  glPopMatrix;
end;

{ 0x005834C4 (nested routines 0x00583144, 0x0058322C, 0x005832B0, 0x005833A0) }
procedure TOSWTextureLensFlare.Sub_004C9A0C(var rci: TRenderContextInfo);
var
  SavedDepthTest, SavedLighting, SavedFog, SavedScissor, SavedBlend, SavedAlphaTest: Boolean;
  SavedBlendSrc, SavedBlendDst: Byte;
  ScreenPos: TAffineVector;
  WX, WY, WZ: Double;
  N: Integer;
  PosVector, Win: TAffineVector;
  MProj, MView: TDoubleMatrix;
  M: TMatrix;
  VP: TViewport4i;
  OldSeed: Integer;

  { 0x00583144 }
  procedure SetupStates;
  var
    Cache: TOSWStateCache;
  begin
    Cache := StateCache(rci);
    SavedDepthTest := CacheHasState(rci, stDepthTest);
    Cache.Sub_0088EFE8(stDepthTest);
    SavedLighting := CacheHasState(rci, stLighting);
    Cache.Sub_0088EFE8(stLighting);
    SavedFog := CacheHasState(rci, stFog);
    Cache.Sub_0088EFE8(stFog);
    SavedScissor := CacheHasState(rci, stScissor);
    Cache.Sub_0088EFE8(stScissor);
    SavedBlend := CacheHasState(rci, stBlend);
    Cache.Sub_0088EF90(stBlend);
    SavedAlphaTest := CacheHasState(rci, stAlphaTest);
    Cache.Sub_0088EF90(stAlphaTest);
    SavedBlendSrc := Byte(Cache.BlendSrc);
    SavedBlendDst := Byte(Cache.BlendDst);
    Cache.Sub_0088FB78(6, 1);
  end;

  { 0x0058322C }
  procedure RestoreStates;
  var
    Cache: TOSWStateCache;
  begin
    Cache := StateCache(rci);
    Cache.Sub_0088F0E0(stDepthTest, SavedDepthTest);
    Cache.Sub_0088F0E0(stLighting, SavedLighting);
    Cache.Sub_0088F0E0(stFog, SavedFog);
    Cache.Sub_0088F0E0(stScissor, SavedScissor);
    Cache.Sub_0088F0E0(stBlend, SavedBlend);
    Cache.Sub_0088F0E0(stAlphaTest, SavedAlphaTest);
    Cache.Sub_0088FB78(SavedBlendSrc, SavedBlendDst);
  end;

  { 0x005832B0 }
  procedure RenderQuad(Tex: TOSWTexture; ASize, ScaleX, ScaleY: Single);
  begin
    Tex.Apply(rci);
    glBegin(GL_QUADS);
    glTexCoord2f(0, 0);
    glVertex3f(-ASize * ScaleX, -ASize * ScaleY, 0);
    glTexCoord2f(1, 0);
    glVertex3f(ASize * ScaleX, -ASize * ScaleY, 0);
    glTexCoord2f(1, 1);
    glVertex3f(ASize * ScaleX, ASize * ScaleY, 0);
    glTexCoord2f(0, 1);
    glVertex3f(-ASize * ScaleX, ASize * ScaleY, 0);
    glEnd;
    Tex.Sub_004ECB24(rci);
  end;

  { 0x005833A0 }
  procedure RenderQuadAt(Tex: TOSWTexture; ASize, ScaleX, ScaleY, MulX, MulY: Single);
  begin
    glPushMatrix;
    glTranslatef(ScreenPos[0] * MulX, ScreenPos[1] * MulY, ScreenPos[2]);
    Tex.Apply(rci);
    glBegin(GL_QUADS);
    glTexCoord2f(0, 0);
    glVertex3f(-ASize * ScaleX, -ASize * ScaleY, 0);
    glTexCoord2f(1, 0);
    glVertex3f(ASize * ScaleX, -ASize * ScaleY, 0);
    glTexCoord2f(1, 1);
    glVertex3f(ASize * ScaleX, ASize * ScaleY, 0);
    glTexCoord2f(0, 1);
    glVertex3f(-ASize * ScaleX, ASize * ScaleY, 0);
    glEnd;
    Tex.Sub_004ECB24(rci);
    glPopMatrix;
  end;

  function Usable(Tex: TOSWTexture): Boolean;
  begin
    Result := (not Tex.Disabled) and (Tex.Image <> nil);
  end;

begin
  if Visible and (StateCache(rci).Prop110 <> 1) and (FFlareOnScreen or (FCurrSize > 0)) then
  begin
    N := FInterpTime;
    if N > 0 then
    begin
      if FFlareIsNotOccluded and (FSize > FCurrSize) then
        FCurrSize := FCurrSize + FDeltaTime * 1000 / N * FSize;
      if (not FFlareIsNotOccluded) and (FCurrSize > 0) then
        FCurrSize := FCurrSize - FDeltaTime * 1000 / FInterpTime * FSize;
    end
    else if FFlareIsNotOccluded then
      FCurrSize := FSize
    else
      FCurrSize := 0;
    if FCurrSize < 0 then
      FCurrSize := 0;
    if FSize < FCurrSize then
      FCurrSize := FSize;
    if FCurrSize > 0 then
    begin
      SetAffineVector(PosVector, Sub_004CA428);
      SetDoubleMatrix(MProj, Scene.CurrentBuffer.ProjectionMatrix);
      SetDoubleMatrix(MView, Scene.CurrentBuffer.ModelViewMatrix);
      VP[0] := 0;
      VP[1] := 0;
      VP[2] := rci.viewPortSize.cx;
      VP[3] := rci.viewPortSize.cy;
      gluProject(PosVector[0], PosVector[1], PosVector[2], @MView, @MProj, @VP, @WX, @WY, @WZ);
      Win := AffineVectorMake(WX, WY, WZ);
      ScreenPos := AffineVectorMake(Win[0] - rci.viewPortSize.cx / 2 + FOffsetX,
        Win[1] - rci.viewPortSize.cy / 2 + FOffsetY, 0);
      glMatrixMode(GL_MODELVIEW);
      glPushMatrix;
      glLoadMatrixf(@Scene.CurrentBuffer.BaseProjectionMatrix);
      glMatrixMode(GL_PROJECTION);
      glPushMatrix;
      M := cIdentityHmgMatrix;
      M[0][0] := 2 / rci.viewPortSize.cx;
      M[1][1] := 2 / rci.viewPortSize.cy;
      glLoadMatrixf(@M);
      OldSeed := RandSeed;
      RandSeed := FSeed;
      SetupStates;
      glPushMatrix;
      glTranslatef(ScreenPos[0], ScreenPos[1], ScreenPos[2]);
      if Usable(FImgGlow) then
        RenderQuad(FImgGlow, FCurrSize, FGlowScaleX, FGlowScaleY);
      if Usable(FImgRays) then
        RenderQuad(FImgRays, FCurrSize, FRaysScaleX, FRaysScaleY);
      glPopMatrix;
      if Usable(FImgRing) then
        RenderQuadAt(FImgRing, FCurrSize, FRingScaleX, FRingScaleY, FRingMulX, FRingMulY);
      RestoreStates;
      RandSeed := OldSeed;
      glMatrixMode(GL_PROJECTION);
      glPopMatrix;
      glMatrixMode(GL_MODELVIEW);
      glPopMatrix;
    end;
    if Sub_004C9D90 > 0 then
      Sub_004CBFB4(0, Sub_004C9D90 - 1, rci);
  end;
end;

{ 0x005838CC }
procedure TOSWTextureLensFlare.Sub_00890850(const ProgressTime: TProgressTimes);
begin
  FDeltaTime := ProgressTime.deltaTime;
  inherited Sub_00890850(ProgressTime);
end;

{ 0x005838E4 }
procedure TOSWTextureLensFlare.SetImgGlow(Value: TOSWTexture);
begin
  FImgGlow.Assign(Value);
  Sub_004CB85C;
end;

{ 0x00583900 }
procedure TOSWTextureLensFlare.SetImgGlowSec(Value: TOSWTexture);
begin
  FImgGlowSec.Assign(Value);
  Sub_004CB85C;
end;

{ 0x0058391C }
procedure TOSWTextureLensFlare.SetImgRays(Value: TOSWTexture);
begin
  FImgRays.Assign(Value);
  Sub_004CB85C;
end;

{ 0x00583938 }
procedure TOSWTextureLensFlare.SetImgRing(Value: TOSWTexture);
begin
  FImgRing.Assign(Value);
  Sub_004CB85C;
end;

{ 0x00583954 }
procedure TOSWTextureLensFlare.SetImgSecondaries(Value: TOSWTexture);
begin
  FImgSecondaries.Assign(Value);
  Sub_004CB85C;
end;

{ 0x00583970 }
procedure TOSWTextureLensFlare.SetImgSec0(Value: TOSWTexture);
begin
  FImgSec0.Assign(Value);
  Sub_004CB85C;
end;

{ 0x0058398C }
procedure TOSWTextureLensFlare.SetImgSec1(Value: TOSWTexture);
begin
  FImgSec1.Assign(Value);
  Sub_004CB85C;
end;

{ 0x005839A8 }
procedure TOSWTextureLensFlare.SetImgSec2(Value: TOSWTexture);
begin
  FImgSec2.Assign(Value);
  Sub_004CB85C;
end;

{ 0x005839C4 }
procedure TOSWTextureLensFlare.SetImgSec3(Value: TOSWTexture);
begin
  FImgSec3.Assign(Value);
  Sub_004CB85C;
end;

{ 0x005839E0 }
procedure TOSWTextureLensFlare.SetImgSec4(Value: TOSWTexture);
begin
  FImgSec4.Assign(Value);
  Sub_004CB85C;
end;

{ 0x005839FC }
procedure TOSWTextureLensFlare.SetImgSec5(Value: TOSWTexture);
begin
  FImgSec5.Assign(Value);
  Sub_004CB85C;
end;

{ 0x00583A18 }
destructor TOSWTextureLensFlare.Destroy;
begin
  FImgRays.Free;
  FImgSecondaries.Free;
  FImgSec0.Free;
  FImgSec1.Free;
  FImgSec2.Free;
  FImgSec3.Free;
  FImgSec4.Free;
  FImgSec5.Free;
  FImgRing.Free;
  FImgGlow.Free;
  FImgGlowSec.Free;
  FOcclusionQuery.Free;
  inherited Destroy;
end;

{ 0x00583AC4 }
procedure TOSWTextureLensFlare.Assign(Source: TPersistent);
var
  S: TOSWTextureLensFlare;
begin
  if Source is TOSWTextureLensFlare then
  begin
    S := TOSWTextureLensFlare(Source);
    SetSize(S.FSize);
    SetSeed(S.FSeed);
    SetNumSecs(S.FNumSecs);
    SetAutoZTest(S.FAutoZTest);
    SetImgGlow(S.FImgGlow);
    SetImgGlowSec(S.FImgGlowSec);
    SetImgRays(S.FImgRays);
    SetImgRing(S.FImgRing);
    SetImgSecondaries(S.FImgSecondaries);
    SetImgSec0(S.FImgSec0);
    SetImgSec1(S.FImgSec1);
    SetImgSec2(S.FImgSec2);
    SetImgSec3(S.FImgSec3);
    SetImgSec4(S.FImgSec4);
    SetImgSec5(S.FImgSec5);
    FGlowScaleX := S.FGlowScaleX;
    FGlowScaleY := S.FGlowScaleY;
    FGlowSecScaleX := S.FGlowSecScaleX;
    FGlowSecScaleY := S.FGlowSecScaleY;
    FRaysScaleX := S.FRaysScaleX;
    FRaysScaleY := S.FRaysScaleY;
    FRingScaleX := S.FRingScaleX;
    FRingScaleY := S.FRingScaleY;
    FRingMulX := S.FRingMulX;
    FRingMulY := S.FRingMulY;
    FSecondariesScaleX := S.FSecondariesScaleX;
    FSecondariesScaleY := S.FSecondariesScaleY;
    FOffsetX := S.FOffsetX;
    FOffsetY := S.FOffsetY;
    FSec0ScaleX := S.FSec0ScaleX;
    FSec0ScaleY := S.FSec0ScaleY;
    FSec0MulX := S.FSec0MulX;
    FSec0MulY := S.FSec0MulY;
    FSec1ScaleX := S.FSec1ScaleX;
    FSec1ScaleY := S.FSec1ScaleY;
    FSec1MulX := S.FSec1MulX;
    FSec1MulY := S.FSec1MulY;
    FSec2ScaleX := S.FSec2ScaleX;
    FSec2ScaleY := S.FSec2ScaleY;
    FSec2MulX := S.FSec2MulX;
    FSec2MulY := S.FSec2MulY;
    FSec3ScaleX := S.FSec3ScaleX;
    FSec3ScaleY := S.FSec3ScaleY;
    FSec3MulX := S.FSec3MulX;
    FSec3MulY := S.FSec3MulY;
    FSec4ScaleX := S.FSec4ScaleX;
    FSec4ScaleY := S.FSec4ScaleY;
    FSec4MulX := S.FSec4MulX;
    FSec4MulY := S.FSec4MulY;
    FSec5ScaleX := S.FSec5ScaleX;
    FSec5ScaleY := S.FSec5ScaleY;
    FSec5MulX := S.FSec5MulX;
    FSec5MulY := S.FSec5MulY;
    Visible := S.Visible;
  end;
end;

{ 0x00583D7C }
procedure TOSWTextureLensFlare.Sub_00583D7C(A, B: TOSWTextureLensFlare; T: Single; Full: Boolean);
var
  P: TOSWTextureLensFlare;
begin
  SetSize(RoundInt(Lerp(A.FSize, B.FSize, T)));
  SetSeed(RoundInt(Lerp(A.FSeed, B.FSeed, T)));
  SetNumSecs(RoundInt(Lerp(A.FNumSecs, B.FNumSecs, T)));
  SetAutoZTest(RoundInt(Lerp(Ord(A.FAutoZTest), Ord(B.FAutoZTest), T)) = 1);
  if Full then
  begin
    if RoundInt(T) = 0 then
      P := A
    else
      P := B;
    SetImgSecondaries(P.FImgSecondaries);
    SetImgSec0(P.FImgSec0);
    SetImgSec1(P.FImgSec1);
    SetImgSec2(P.FImgSec2);
    SetImgSec3(P.FImgSec3);
    SetImgSec4(P.FImgSec4);
    SetImgSec5(P.FImgSec5);
    SetImgRays(P.FImgRays);
    SetImgRing(P.FImgRing);
    SetImgGlow(P.FImgGlow);
    SetImgGlowSec(P.FImgGlowSec);
  end;
  FGlowScaleX := Lerp(A.FGlowScaleX, B.FGlowScaleX, T);
  FGlowScaleY := Lerp(A.FGlowScaleY, B.FGlowScaleY, T);
  FGlowSecScaleX := Lerp(A.FGlowSecScaleX, B.FGlowSecScaleX, T);
  FGlowSecScaleY := Lerp(A.FGlowSecScaleY, B.FGlowSecScaleY, T);
  FRaysScaleX := Lerp(A.FRaysScaleX, B.FRaysScaleX, T);
  FRaysScaleY := Lerp(A.FRaysScaleY, B.FRaysScaleY, T);
  FRingScaleX := Lerp(A.FRingScaleX, B.FRingScaleX, T);
  FRingScaleY := Lerp(A.FRingScaleY, B.FRingScaleY, T);
  FRingMulX := Lerp(A.FRingMulX, B.FRingMulX, T);
  FRingMulY := Lerp(A.FRingMulY, B.FRingMulY, T);
  FSecondariesScaleX := Lerp(A.FSecondariesScaleX, B.FSecondariesScaleX, T);
  FSecondariesScaleY := Lerp(A.FSecondariesScaleY, B.FSecondariesScaleY, T);
  FOffsetX := Lerp(A.FOffsetX, B.FOffsetX, T);
  FOffsetY := Lerp(A.FOffsetY, B.FOffsetY, T);
  FSec0ScaleX := Lerp(A.FSec0ScaleX, B.FSec0ScaleX, T);
  FSec0ScaleY := Lerp(A.FSec0ScaleY, B.FSec0ScaleY, T);
  FSec0MulX := Lerp(A.FSec0MulX, B.FSec0MulX, T);
  FSec0MulY := Lerp(A.FSec0MulY, B.FSec0MulY, T);
  FSec1ScaleX := Lerp(A.FSec1ScaleX, B.FSec1ScaleX, T);
  FSec1ScaleY := Lerp(A.FSec1ScaleY, B.FSec1ScaleY, T);
  FSec1MulX := Lerp(A.FSec1MulX, B.FSec1MulX, T);
  FSec1MulY := Lerp(A.FSec1MulY, B.FSec1MulY, T);
  FSec2ScaleX := Lerp(A.FSec2ScaleX, B.FSec2ScaleX, T);
  FSec2ScaleY := Lerp(A.FSec2ScaleY, B.FSec2ScaleY, T);
  FSec2MulX := Lerp(A.FSec2MulX, B.FSec2MulX, T);
  FSec2MulY := Lerp(A.FSec2MulY, B.FSec2MulY, T);
  FSec3ScaleX := Lerp(A.FSec3ScaleX, B.FSec3ScaleX, T);
  FSec3ScaleY := Lerp(A.FSec3ScaleY, B.FSec3ScaleY, T);
  FSec3MulX := Lerp(A.FSec3MulX, B.FSec3MulX, T);
  FSec3MulY := Lerp(A.FSec3MulY, B.FSec3MulY, T);
  FSec4ScaleX := Lerp(A.FSec4ScaleX, B.FSec4ScaleX, T);
  FSec4ScaleY := Lerp(A.FSec4ScaleY, B.FSec4ScaleY, T);
  FSec4MulX := Lerp(A.FSec4MulX, B.FSec4MulX, T);
  FSec4MulY := Lerp(A.FSec4MulY, B.FSec4MulY, T);
  FSec5ScaleX := Lerp(A.FSec5ScaleX, B.FSec5ScaleX, T);
  FSec5ScaleY := Lerp(A.FSec5ScaleY, B.FSec5ScaleY, T);
  FSec5MulX := Lerp(A.FSec5MulX, B.FSec5MulX, T);
  FSec5MulY := Lerp(A.FSec5MulY, B.FSec5MulY, T);
  Visible := RoundInt(Lerp(Ord(A.Visible), Ord(B.Visible), T)) = 1;
end;

{ 0x00584398 }
procedure TOSWTextureLensFlare.Sub_00584398;

  procedure PrepareTex(Tex: TOSWTexture);
  begin
    if (not Tex.Disabled) and (Tex.Image <> nil) then
      Tex.Sub_004ED14C;
  end;

begin
  PrepareTex(FImgSecondaries);
  PrepareTex(FImgSec0);
  PrepareTex(FImgSec1);
  PrepareTex(FImgSec2);
  PrepareTex(FImgSec3);
  PrepareTex(FImgSec4);
  PrepareTex(FImgSec5);
  PrepareTex(FImgRays);
  PrepareTex(FImgRing);
  PrepareTex(FImgGlow);
  PrepareTex(FImgGlowSec);
end;

{ 0x0058449C }
procedure TOSWTextureLensFlare.SetSeed(Value: Integer);
begin
  FSeed := Value;
  Sub_004CB85C;
end;

{ 0x005844DC / 0x005844AC: the unit's initialization and finalization only count the unit init counter. }

end.
