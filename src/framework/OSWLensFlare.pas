unit OSWLensFlare;

interface

uses OSWState, Classes, OSWMisc, OSWScene, OSWTexture, OSWSerializer, OSWGeometry, OSWContext;

type
  TFlareElement = (feGlow, feRing, feStreaks, feRays, feSecondaries); // @size $01
  TFlareElements = set of TFlareElement; // @size $01

  TOSWFlareGradient = class(TOSWUpdateAbleObject) // @size $20 @methodorder source
  private
    FFromColor: TOSWColor; // @offset $18
    FToColor: TOSWColor; // @offset $1C
  protected
    procedure SetFromColor(const Value: TOSWColor); // @addr $58031C
    procedure SetToColor(const Value: TOSWColor); // @addr $580328
  public
    constructor Create(AOwner: TPersistent); override; // @addr $58010C
    constructor CreateInitialized(AOwner: TPersistent; const StartColor, EndColor: TVector); // @addr $580164
    destructor Destroy; override; // @addr $5801BC
    procedure Assign(Source: TPersistent); override; // @addr $5801F4
    procedure Lerp(First, Second: TOSWFlareGradient; T: Single); // @addr $580228
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; // @addr $580284
    function SaveToStruct(Node: TOSWParserStruct): Boolean; // @unbound
  published
    property FromColor: TOSWColor read FFromColor write SetFromColor;
    property ToColor: TOSWColor read FToColor write SetToColor;
  end;

  TOSWLensFlare = class(TOSWBaseSceneObject) // @size $128
  public
    constructor Create(AOwner: TComponent); override; // @addr $580334 @slot $2C
  public
    FSize: Integer; // @offset $A0
    FDeltaTime: Single; // @offset $A4
    FCurrSize: Single; // @offset $A8
    FSeed: Integer; // @offset $AC
    FSqueeze: Single; // @offset $B0
    FNumStreaks: Integer; // @offset $B4
    FStreakWidth: Single; // @offset $B8
    FStreakAngle: Single; // @offset $BC
    FNumSecs: Integer; // @offset $C0
    FResolution: Integer; // @offset $C4
    FAutoZTest: Boolean; // @offset $C8
    FElements: TFlareElements; // @offset $C9
    FSin20Res { @offset $CC }, FCos20Res { @offset $D0 }: array of Single;
    FSinRes { @offset $D4 }, FCosRes { @offset $D8 }: array of Single;
    FTexRays: TOSWTextureHandle; // @offset $DC
    FFlareIsNotOccluded: Boolean; // @offset $E0
    FOcclusionQuery: TOSWOcclusionQueryHandle; // @offset $E4
    FGlowGradient: TOSWFlareGradient; // @offset $E8
    FRingGradient: TOSWFlareGradient; // @offset $EC
    FStreaksGradient: TOSWFlareGradient; // @offset $F0
    FRaysGradient: TOSWFlareGradient; // @offset $F4
    FSecondariesGradient: TOSWFlareGradient; // @offset $F8
    FDynamic: Boolean; // @offset $FC
    procedure BuildListSec(var RCI: TRenderContextInfo); // @addr $5811EC
    procedure BuildList(var RCI: TRenderContextInfo); override; // @addr $58177C @slot $90
    procedure PreRender(ActiveBuffer: TOSWSceneBuffer; var RCI: TRenderContextInfo); // @addr $581C48
  public
    FPreRenderPoint: TOSWRenderPoint; // @offset $100
    FFlareInView: Boolean; // @offset $104
    FSavedLineWidth: Single; // @offset $108
    FSavedColor: TVector; // @offset $10C
    FSavedDepthFunc: TComparisonFunction; // @offset $11C
    FSavedBlendSrc: TBlendFunction; // @offset $11D
    FSavedBlendDst: TDstBlendFunction; // @offset $11E
    FSavedLighting: Boolean; // @offset $11F
    FSavedDepthTest: Boolean; // @offset $120
    FSavedFog: Boolean; // @offset $121
    FSavedLineSmooth: Boolean; // @offset $122
    FSavedColorMaterial: Boolean; // @offset $123
    FSavedCullFace: Boolean; // @offset $124
    FSavedDepthWrite: Boolean; // @offset $125
    FSavedBlend: Boolean; // @offset $126
    procedure SetSize(Value: Integer); // @addr $581FD0
    procedure SetSeed(Value: Integer); // @addr $581FE0
    procedure SetSqueeze(Value: Single); // @addr $581FF0
    procedure SetNumStreaks(Value: Integer); // @addr $582024
    procedure SetStreakWidth(Value: Single); // @addr $582034
    procedure SetStreakAngle(Value: Single); // @addr $582068
    procedure SetNumSecs(Value: Integer); // @addr $582080
    procedure SetResolution(Value: Integer); // @addr $582090
    procedure SetDynamic(Value: Boolean); // @unbound
    procedure SetAutoZTest(Value: Boolean); // @addr $58219C
    procedure SetElements(Value: TFlareElements); // @addr $5821B4
    procedure SetGlowGradient(const Value: TOSWFlareGradient); // @addr $581F44
    procedure SetRingGradient(const Value: TOSWFlareGradient); // @addr $581F60
    procedure SetStreaksGradient(const Value: TOSWFlareGradient); // @addr $581F7C
    procedure SetRaysGradient(const Value: TOSWFlareGradient); // @addr $581F98
    procedure SetSecondariesGradient(const Value: TOSWFlareGradient); // @addr $581FB4
    function StoreSqueeze: Boolean; // @addr $582008
    function StoreStreakWidth: Boolean; // @addr $58204C
    procedure DoProgress(const Times: TProgressTimes); override; // @addr $581C2C
    procedure PreRenderPointFreed(Sender: TObject); // @addr $582240
    procedure Assign(Source: TPersistent); override; // @addr $580600
    procedure Lerp(First, Second: TOSWLensFlare; T: Single); // @addr $5806FC
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; // @unbound
    function SaveToStruct(Node: TOSWParserStruct): Boolean; // @unbound
    procedure SetupRenderingOptions(var RCI: TRenderContextInfo); // @addr $580A44
    procedure RestoreRenderingOptions(var RCI: TRenderContextInfo); // @addr $580B7C
    procedure RenderRays(var RCI: TRenderContextInfo; const RaySize: Single); // @addr $580C40
    procedure RenderStreaks(var RCI: TRenderContextInfo); // @addr $580D18
    procedure RenderRing(var RCI: TRenderContextInfo); // @addr $580E18
    procedure RenderSecondaries(var RCI: TRenderContextInfo; const PosVector: TAffineVector); // @addr $581080
    procedure SetPreRenderPoint(const Value: TOSWRenderPoint); // @addr $5821DC
    procedure PreRenderEvent(Sender: TObject; var RCI: TRenderContextInfo); // @addr $58221C
    destructor Destroy; override; // @addr $580584
    procedure Notification(AComponent: TComponent; Operation: TOperation); override; // @addr $580A14
  published
    property GlowGradient: TOSWFlareGradient read FGlowGradient write SetGlowGradient;
    property RingGradient: TOSWFlareGradient read FRingGradient write SetRingGradient;
    property StreaksGradient: TOSWFlareGradient read FStreaksGradient write SetStreaksGradient;
    property RaysGradient: TOSWFlareGradient read FRaysGradient write SetRaysGradient;
    property SecondariesGradient: TOSWFlareGradient read FSecondariesGradient write SetSecondariesGradient;
    property Size: Integer read FSize write SetSize default 50;
    property Seed: Integer read FSeed write SetSeed;
    property Squeeze: Single read FSqueeze write SetSqueeze stored StoreSqueeze;
    property NumStreaks: Integer read FNumStreaks write SetNumStreaks default 4;
    property StreakWidth: Single read FStreakWidth write SetStreakWidth stored StoreStreakWidth;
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

  TOSWTextureLensFlare = class(TOSWBaseSceneObject) // @size $190
  public
    procedure BuildListSec(var RCI: TRenderContextInfo); // @addr $582914
    constructor Create(AOwner: TComponent); override; // @addr $58224C @slot $2C
  public
    FInterpTime: Integer; // @offset $A0
    FSize: Integer; // @offset $A4
    FCurrSize: Single; // @offset $A8
    FNumSecs: Integer; // @offset $AC
    FAutoZTest: Boolean; // @offset $B0
    FDeltaTime: Double; // @offset $B8
    FImgSecondaries: TOSWTexture; // @offset $C0
    FImgSec0: TOSWTexture; // @offset $C4
    FImgSec1: TOSWTexture; // @offset $C8
    FImgSec2: TOSWTexture; // @offset $CC
    FImgSec3: TOSWTexture; // @offset $D0
    FImgSec4: TOSWTexture; // @offset $D4
    FImgSec5: TOSWTexture; // @offset $D8
    FImgRays: TOSWTexture; // @offset $DC
    FImgRing: TOSWTexture; // @offset $E0
    FImgGlow: TOSWTexture; // @offset $E4
    FImgGlowSec: TOSWTexture; // @offset $E8
    FOcclusionQuery: TOSWOcclusionQueryHandle; // @offset $EC
    FSeed: Integer; // @offset $F0
    FGlowScaleX: Single; // @offset $F4
    FGlowScaleY: Single; // @offset $F8
    FGlowSecScaleX: Single; // @offset $FC
    FGlowSecScaleY: Single; // @offset $100
    FRaysScaleX: Single; // @offset $104
    FRaysScaleY: Single; // @offset $108
    FRingScaleX: Single; // @offset $10C
    FRingScaleY: Single; // @offset $110
    FRingMulX: Single; // @offset $114
    FRingMulY: Single; // @offset $118
    FSecondariesScaleX: Single; // @offset $11C
    FSecondariesScaleY: Single; // @offset $120
    FOffsetX: Single; // @offset $124
    FOffsetY: Single; // @offset $128
    FSec0ScaleX: Single; // @offset $12C
    FSec0ScaleY: Single; // @offset $130
    FSec0MulX: Single; // @offset $134
    FSec0MulY: Single; // @offset $138
    FSec1ScaleX: Single; // @offset $13C
    FSec1ScaleY: Single; // @offset $140
    FSec1MulX: Single; // @offset $144
    FSec1MulY: Single; // @offset $148
    FSec2ScaleX: Single; // @offset $14C
    FSec2ScaleY: Single; // @offset $150
    FSec2MulX: Single; // @offset $154
    FSec2MulY: Single; // @offset $158
    FSec3ScaleX: Single; // @offset $15C
    FSec3ScaleY: Single; // @offset $160
    FSec3MulX: Single; // @offset $164
    FSec3MulY: Single; // @offset $168
    FSec4ScaleX: Single; // @offset $16C
    FSec4ScaleY: Single; // @offset $170
    FSec4MulX: Single; // @offset $174
    FSec4MulY: Single; // @offset $178
    FSec5ScaleX: Single; // @offset $17C
    FSec5ScaleY: Single; // @offset $180
    FSec5MulX: Single; // @offset $184
    FSec5MulY: Single; // @offset $188
    FNotOccluded: Boolean; // @offset $18C
    FFlareInView: Boolean; // @offset $18D
    procedure BuildList(var RCI: TRenderContextInfo); override; // @addr $5834C4 @slot $90
    procedure SetSize(Value: Integer); // @addr $58253C
    procedure SetSeed(Value: Integer); // @addr $58449C
    procedure SetNumSecs(Value: Integer); // @addr $582564
    procedure SetAutoZTest(Value: Boolean); // @addr $58257C
    procedure PrepareTextures; // @addr $584398
    procedure SetImgGlow(Value: TOSWTexture); // @addr $5838E4
    procedure SetImgGlowSec(Value: TOSWTexture); // @addr $583900
    procedure SetImgRays(Value: TOSWTexture); // @addr $58391C
    procedure SetImgRing(Value: TOSWTexture); // @addr $583938
    procedure SetImgSecondaries(Value: TOSWTexture); // @addr $583954
    procedure SetImgSec0(Value: TOSWTexture); // @addr $583970
    procedure SetImgSec1(Value: TOSWTexture); // @addr $58398C
    procedure SetImgSec2(Value: TOSWTexture); // @addr $5839A8
    procedure SetImgSec3(Value: TOSWTexture); // @addr $5839C4
    procedure SetImgSec4(Value: TOSWTexture); // @addr $5839E0
    procedure SetImgSec5(Value: TOSWTexture); // @addr $5839FC
    destructor Destroy; override; // @addr $583A18
    procedure DoProgress(const Times: TProgressTimes); override; // @addr $5838CC
    procedure Assign(Source: TPersistent); override; // @addr $583AC4
    procedure Lerp(First, Second: TOSWTextureLensFlare; T: Single; ChangeTextures: Boolean); // @addr $583D7C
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

uses OSWOpenGL, OSWXOpenGL, OSWUtils;

{ @routine $58010C TOSWFlareGradient_Create }
constructor TOSWFlareGradient.Create(AOwner: TPersistent);
begin
  inherited Create(AOwner);
  FFromColor := TOSWColor.Create(Self);
  FToColor := TOSWColor.Create(Self);
end;
{ @end $58010C }

{ @routine $580164 TOSWFlareGradient_CreateInitialized }
constructor TOSWFlareGradient.CreateInitialized(AOwner: TPersistent; const StartColor, EndColor: TVector);
begin
  Create(AOwner);
  FromColor.Initialize(StartColor);
  ToColor.Initialize(EndColor);
end;
{ @end $580164 }

{ @routine $5801BC TOSWFlareGradient_Destroy }
destructor TOSWFlareGradient.Destroy;
begin
  ToColor.Free;
  FromColor.Free;
  inherited;
end;
{ @end $5801BC }

{ @routine $5801F4 TOSWFlareGradient_Assign }
procedure TOSWFlareGradient.Assign(Source: TPersistent);
begin
  if Source is TOSWFlareGradient then
  begin
    FromColor := TOSWFlareGradient(Source).FromColor;
    ToColor := TOSWFlareGradient(Source).ToColor;
  end;
end;
{ @end $5801F4 }

{ @routine $580228 TOSWFlareGradient_Lerp }
procedure TOSWFlareGradient.Lerp(First, Second: TOSWFlareGradient; T: Single);
begin
  FromColor.SetColorVector(VectorLerp(First.FromColor.Channels, Second.FromColor.Channels, T));
  ToColor.SetColorVector(VectorLerp(First.ToColor.Channels, Second.ToColor.Channels, T));
end;
{ @end $580228 }

{ @routine $580284 TOSWFlareGradient_LoadFromStruct }
function TOSWFlareGradient.LoadFromStruct(Node: TOSWParserStruct): Boolean;
var
  Color: TVector;
begin
  Result := False;
  if Node = nil then Exit;
  Color := TVector(XYZWHmgVector);
  Node.DoAsColor(Color, 'fromcolor', 4);
  FromColor.SetColorVector(Color);
  Color := TVector(XYZWHmgVector);
  Node.DoAsColor(Color, 'tocolor', 4);
  ToColor.SetColorVector(Color);
  Result := True;
end;
{ @end $580284 }

function TOSWFlareGradient.SaveToStruct(Node: TOSWParserStruct): Boolean;
var
  Color: TVector;
begin
  Result := False;
  if Node = nil then Exit;
  Color := FromColor.Color;
  Node.DoAsColor(Color, 'fromcolor', 4);
  Color := ToColor.Color;
  Node.DoAsColor(Color, 'tocolor', 4);
  Result := True;
end;

{ @routine $58031C TOSWFlareGradient_SetFromColor }
procedure TOSWFlareGradient.SetFromColor(const Value: TOSWColor);
begin
  FromColor.Assign(Value);
end;
{ @end $58031C }

{ @routine $580328 TOSWFlareGradient_SetToColor }
procedure TOSWFlareGradient.SetToColor(const Value: TOSWColor);
begin
  ToColor.Assign(Value);
end;
{ @end $580328 }

{ @routine $580334 TOSWLensFlare_Create }
constructor TOSWLensFlare.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ObjectStyle:=ObjectStyle+[osDirectDraw, osNoVisibilityCulling];
  FSize:=50;
  FSeed:=1465;
  FSqueeze:=1;
  FNumStreaks:=4;
  FStreakWidth:=2;
  FNumSecs:=8;
  FAutoZTest:=True;
  FlareIsNotOccluded:=True;
  Dynamic:=True;

  SetResolution(64);

  FElements := [feGlow, feRing, feStreaks, feRays, feSecondaries];
  FGlowGradient:=TOSWFlareGradient.CreateInitialized(Self,
  VectorMake(1, 1, 0.8, 0.3), VectorMake(1, 0.2, 0, 0));
  FRingGradient:=TOSWFlareGradient.CreateInitialized(Self,
  VectorMake(0.5, 0.2, 0, 0.1), VectorMake(0.5, 0.4, 0, 0.1));
  FStreaksGradient:=TOSWFlareGradient.CreateInitialized(Self,
  VectorMake(1, 1, 1, 0.2), VectorMake(0.2, 0, 1, 0));
  FRaysGradient:=TOSWFlareGradient.CreateInitialized(Self,
  VectorMake(1, 0.8, 0.5, 0.05), VectorMake(0.5, 0.2, 0, 0));
  FSecondariesGradient:=TOSWFlareGradient.CreateInitialized(Self,
  VectorMake(0, 0.2, 1, 0), VectorMake(0, 0.8, 0.2, 0.15));

  FTexRays:=TOSWTextureHandle.Create;
end;
{ @end $580334 }

{ @routine $580584 TOSWLensFlare_Destroy }
destructor TOSWLensFlare.Destroy;
begin
  SetPreRenderPoint(nil);
  GlowGradient.Free;
  RingGradient.Free;
  StreaksGradient.Free;
  RaysGradient.Free;
  SecondariesGradient.Free;
  FOcclusionQuery.Free;
  FTexRays.Free;
  inherited;
end;
{ @end $580584 }

{ @routine $580600 TOSWLensFlare_Assign }
procedure TOSWLensFlare.Assign(Source: TPersistent);
begin
  if Source is TOSWLensFlare then
  begin
    SetGlowGradient(TOSWLensFlare(Source).GlowGradient);
    SetRingGradient(TOSWLensFlare(Source).RingGradient);
    SetStreaksGradient(TOSWLensFlare(Source).StreaksGradient);
    SetRaysGradient(TOSWLensFlare(Source).RaysGradient);
    SetSecondariesGradient(TOSWLensFlare(Source).SecondariesGradient);
    SetSize(TOSWLensFlare(Source).Size);
    SetSeed(TOSWLensFlare(Source).Seed);
    SetSqueeze(TOSWLensFlare(Source).Squeeze);
    SetNumStreaks(TOSWLensFlare(Source).NumStreaks);
    SetStreakWidth(TOSWLensFlare(Source).StreakWidth);
    SetStreakAngle(TOSWLensFlare(Source).StreakAngle);
    SetNumSecs(TOSWLensFlare(Source).NumSecs);
    SetResolution(TOSWLensFlare(Source).Resolution);
    SetAutoZTest(TOSWLensFlare(Source).AutoZTest);
    SetElements(TOSWLensFlare(Source).Elements);
    Dynamic := TOSWLensFlare(Source).Dynamic;
    SetVisible(TOSWLensFlare(Source).FVisible);
  end;
end;
{ @end $580600 }

{ @routine $5806FC TOSWLensFlare_Lerp }
procedure TOSWLensFlare.Lerp(First, Second: TOSWLensFlare; T: Single);
begin
  SetSize(OSWGeometry.Round(OSWGeometry.Lerp(First.Size, Second.Size, T)));
  SetSeed(OSWGeometry.Round(OSWGeometry.Lerp(First.Seed, Second.Seed, T)));
  SetSqueeze(OSWGeometry.Lerp(First.Squeeze, Second.Squeeze, T));
  SetNumStreaks(OSWGeometry.Round(OSWGeometry.Lerp(First.NumStreaks, Second.NumStreaks, T)));
  SetStreakWidth(OSWGeometry.Lerp(First.StreakWidth, Second.StreakWidth, T));
  SetStreakAngle(OSWGeometry.Lerp(First.StreakAngle, Second.StreakAngle, T));
  SetNumSecs(OSWGeometry.Round(OSWGeometry.Lerp(First.NumSecs, Second.NumSecs, T)));
  SetResolution(OSWGeometry.Round(OSWGeometry.Lerp(First.Resolution, Second.Resolution, T)));
  SetAutoZTest(OSWGeometry.Round(OSWGeometry.Lerp(Byte(First.AutoZTest), Byte(Second.AutoZTest), T)) = 1);
  if T <= 0.5 then SetElements(First.Elements) else SetElements(Second.Elements);
  GlowGradient.Lerp(First.GlowGradient, Second.GlowGradient, T);
  RingGradient.Lerp(First.RingGradient, Second.RingGradient, T);
  StreaksGradient.Lerp(First.StreaksGradient, Second.StreaksGradient, T);
  RaysGradient.Lerp(First.RaysGradient, Second.RaysGradient, T);
  SecondariesGradient.Lerp(First.SecondariesGradient, Second.SecondariesGradient, T);
  Dynamic := OSWGeometry.Round(OSWGeometry.Lerp(Byte(First.Dynamic), Byte(Second.Dynamic), T)) = 1;
  SetVisible(OSWGeometry.Round(OSWGeometry.Lerp(Byte(First.FVisible), Byte(Second.FVisible), T)) = 1);
end;
{ @end $5806FC }

{ Both lens flare serializers leave Result unassigned in the original. }
{ @routine $580A14 TOSWLensFlare_Notification }
procedure TOSWLensFlare.Notification(AComponent: TComponent; Operation: TOperation);
begin
  if (Operation = opRemove) and (AComponent = FPreRenderPoint) then SetPreRenderPoint(nil);
  inherited;
end;
{ @end $580A14 }

{ @routine $580A44 TOSWLensFlare_SetupRenderingOptions }
procedure TOSWLensFlare.SetupRenderingOptions(var RCI: TRenderContextInfo);
begin
  FSavedLighting := stLighting in RCI.States.EnabledStates;
  FSavedDepthTest := stDepthTest in RCI.States.EnabledStates;
  FSavedFog := stFog in RCI.States.EnabledStates;
  FSavedColorMaterial := stColorMaterial in RCI.States.EnabledStates;
  FSavedCullFace := stCullFace in RCI.States.EnabledStates;
  FSavedDepthFunc := RCI.States.DepthFunc;
  FSavedDepthWrite := RCI.States.DepthWriteMask;
  FSavedBlend := stBlend in RCI.States.EnabledStates;
  FSavedBlendSrc := RCI.States.BlendSourceAlpha;
  FSavedBlendDst := RCI.States.BlendDestinationAlpha;
  FSavedLineSmooth := stLineSmooth in RCI.States.EnabledStates;
  FSavedLineWidth := RCI.States.LineWidth;
  glGetFloatv($0B00, @FSavedColor);
  RCI.States.Disable(stLighting);
  RCI.States.Disable(stDepthTest);
  RCI.States.Disable(stFog);
  RCI.States.Disable(stColorMaterial);
  RCI.States.Disable(stCullFace);
  RCI.States.SetDepthWriteMask(False);
  RCI.States.Enable(stBlend);
  RCI.States.SetBlendFunc(bfSrcAlpha, bfOne);
end;
{ @end $580A44 }

{ @routine $580B7C TOSWLensFlare_RestoreRenderingOptions }
procedure TOSWLensFlare.RestoreRenderingOptions(var RCI: TRenderContextInfo);
begin
  glColor4fv(@FSavedColor);
  RCI.States.SetLineWidth(FSavedLineWidth);
  RCI.States.SetGLState(stLineSmooth, FSavedLineSmooth);
  RCI.States.SetGLState(stBlend, FSavedBlend);
  RCI.States.SetBlendFunc(FSavedBlendSrc, FSavedBlendDst);
  RCI.States.SetDepthWriteMask(FSavedDepthWrite);
  RCI.States.SetDepthFunc(FSavedDepthFunc);
  RCI.States.SetGLState(stCullFace, FSavedCullFace);
  RCI.States.SetGLState(stColorMaterial, FSavedColorMaterial);
  RCI.States.SetGLState(stFog, FSavedFog);
  RCI.States.SetGLState(stDepthTest, FSavedDepthTest);
  RCI.States.SetGLState(stLighting, FSavedLighting);
end;
{ @end $580B7C }

{ @routine $580C40 TOSWLensFlare_RenderRays }
procedure TOSWLensFlare.RenderRays(var RCI: TRenderContextInfo; const RaySize: Single);
var
  I: Integer;
  Rnd: Single;
begin
  RCI.States.SetLineWidth(1);
  glBegin(1);
  for i:=0 to Resolution*20-1 do begin
     if (i and 1)<>0 then
        rnd:=1.5*Random*RaySize
     else rnd:=Random*RaySize;
     glColor4fv(RaysGradient.FromColor.AsAddress);
     glVertex2f(0, 0);
     glColor4fv(RaysGradient.ToColor.AsAddress);
     glVertex2f(rnd*FCos20Res[i], rnd*FSin20Res[i]*Squeeze);
  end;
  glEnd;
end;
{ @end $580C40 }

{ @routine $580D18 TOSWLensFlare_RenderStreaks }
procedure TOSWLensFlare.RenderStreaks(var RCI: TRenderContextInfo);
var
  I: Integer;
  A, F, S, C: Single;
begin
  RCI.States.Enable(stLineSmooth);
  RCI.States.SetLineWidth(StreakWidth);
  a:=c2PI/NumStreaks;
  f:=1.5*FCurrSize;
  glBegin(1);
  for i:=0 to NumStreaks-1 do begin
     OSWGeometry.SinCos(StreakAngle*cPIdiv180+a*i, f, s, c);
     glColor4fv(StreaksGradient.FromColor.AsAddress);
     glVertex3fv(@NullVector);
     glColor4fv(StreaksGradient.ToColor.AsAddress);
     glVertex2f(c, Squeeze*s);
  end;
  glEnd;
  RCI.States.Disable(stLineSmooth);
end;
{ @end $580D18 }

{ @routine $580E18 TOSWLensFlare_RenderRing }
procedure TOSWLensFlare.RenderRing(var RCI: TRenderContextInfo);
var
  I: Integer;
  RW, S0, C0, S, C: Single;
begin
  rW:=FCurrSize*(1/15);  // Ring width
  glBegin(7);
  s0:=0;
  c0:=0.6;
  for i:=0 to Resolution-1 do begin
     s:=s0;
     c:=c0;
     s0:=FSinRes[i]*0.6*Squeeze;
     c0:=FCosRes[i]*0.6;

     glColor4fv(GlowGradient.ToColor.AsAddress);
     glVertex2f((FCurrSize-rW)*c, (FCurrSize-rW)*s);
     glColor4fv(RingGradient.FromColor.AsAddress);
     glVertex2f(FCurrSize*c, Squeeze*FCurrSize*s);

     glVertex2f(FCurrSize*c0, FCurrSize*s0);
     glColor4fv(GlowGradient.ToColor.AsAddress);
     glVertex2f((FCurrSize-rW)*c0, (FCurrSize-rW)*s0);

     glColor4fv(RingGradient.FromColor.AsAddress);
     glVertex2f(FCurrSize*c, FCurrSize*s);
     glVertex2f(FCurrSize*c0, FCurrSize*s0);

     glColor4fv(GlowGradient.ToColor.AsAddress);
     glVertex2f((FCurrSize+rW)*c0, (FCurrSize+rW)*s0);
     glVertex2f((FCurrSize+rW)*c, (FCurrSize+rW)*s);
  end;
  glEnd;
end;
{ @end $580E18 }

function TOSWLensFlare.LoadFromStruct(Node: TOSWParserStruct): Boolean;
begin
end;

function TOSWLensFlare.SaveToStruct(Node: TOSWParserStruct): Boolean;
begin
end;

{ @routine $581080 TOSWLensFlare_RenderSecondaries }
procedure TOSWLensFlare.RenderSecondaries(var RCI: TRenderContextInfo; const PosVector: TAffineVector);
var
  I: Integer;
  Rnd: Single;
  J: Integer;
  V: TAffineVector;
  Grad: TOSWFlareGradient;
begin
     for j:=1 to NumSecs do begin
     rnd:=2*Random-1;
     if rnd<0 then
        v:=VectorScale(posVector, rnd)
     else v:=VectorScale(posVector, 0.8*rnd);
     if j mod 3=0 then
        grad:=GlowGradient
     else grad:=SecondariesGradient;
     rnd:=(Random+0.1)*FCurrSize*0.25;

     glBegin(6);
        glColor4fv(grad.FromColor.AsAddress);
        glVertex2f(v[0], v[1]);
        glColor4fv(grad.ToColor.AsAddress);
        for i:=0 to Resolution-1 do
           glVertex2f(FCosRes[i]*rnd+v[0], FSinRes[i]*rnd+v[1]);
     glEnd;
  end;
end;
{ @end $581080 }

{ @routine $5811EC TOSWLensFlare_BuildListSec }
procedure TOSWLensFlare.BuildListSec(var RCI: TRenderContextInfo);
var
  PosVector, V, RV, ScreenPos: TAffineVector;
  ProjMatrix, ModelMatrix: TDoubleMatrix;
  M: TMatrix;
  Viewport: array[0..3] of Integer;
  WinX, WinY, WinZ: Double;
  Depth: Single;
  ClipPlaneEnabled: Boolean;
  OldSeed: Integer;
  I: Integer;
  UsedOcclusionQuery: Boolean;
begin
  if not FVisible or (RCI.States.DrawState = 1) then Exit;
  SetVector(V, GetAbsolutePosition);
  RV := VectorSubtract(V, PAffineVector(@RCI.CameraPosition)^);
  if VectorDotProduct(RCI.CameraDirection, RV) > 0 then
  begin
    OSWGeometry.SetMatrix(ProjMatrix, Scene.CurrentBuffer.ProjectionMatrix);
    OSWGeometry.SetMatrix(ModelMatrix, Scene.CurrentBuffer.ModelViewMatrix);
    Viewport[0] := 0;
    Viewport[1] := 0;
    Viewport[2] := RCI.ViewportSize.cx;
    Viewport[3] := RCI.ViewportSize.cy;
    gluProject(V[0], V[1], V[2], @ModelMatrix, @ProjMatrix, @Viewport, @WinX, @WinY, @WinZ);
    SetVector(ScreenPos, WinX, WinY, WinZ);
    MakeVector(PosVector, ScreenPos[0] - RCI.ViewportSize.cx * 0.5, ScreenPos[1] - RCI.ViewportSize.cy * 0.5, 0);
    FFlareInView := True;
  end
  else
  begin
    FFlareInView := False;
    FlareIsNotOccluded := False;
  end;
  if not FFlareInView then Exit;
  ClipPlaneEnabled := stClipPlane0 in RCI.States.EnabledStates;
  RCI.States.UnSetGLState(stClipPlane0);
  glMatrixMode($1700);
  glPushMatrix;
  glLoadMatrixf(@Scene.CurrentBuffer.ViewMatrix);
  glMatrixMode($1701);
  glPushMatrix;
  M := IdentityHmgMatrix;
  M[0, 0] := 2 / RCI.ViewportSize.cx;
  M[1, 1] := 2 / RCI.ViewportSize.cy;
  glLoadMatrixf(@M);
  if AutoZTest then
  begin
    if Dynamic and (GL_HP_occlusion_test or GL_ARB_occlusion_query) then
    begin
      FlareIsNotOccluded := True;
      glColorMask(False, False, False, False);
      RCI.States.SetDepthWriteMask(False);
      UsedOcclusionQuery := GL_ARB_occlusion_query;
      if UsedOcclusionQuery then
      begin
        if FOcclusionQuery = nil then FOcclusionQuery := TOSWOcclusionQueryHandle.Create;
        if FOcclusionQuery.Handle = 0 then
        begin
          FOcclusionQuery.AllocateHandle;
          FOcclusionQuery.BeginOcclusionQuery;
        end
        else if FOcclusionQuery.RenderingContext = CurrentOSWContext then
          FOcclusionQuery.BeginOcclusionQuery
        else
          UsedOcclusionQuery := False;
      end;
      if not UsedOcclusionQuery then glEnable($8165);
      RCI.States.SetDepthFunc(cfLEqual);
      glBegin(7);
      glVertex3f(PosVector[0] + 2, PosVector[1], 1);
      glVertex3f(PosVector[0], PosVector[1] + 2, 1);
      glVertex3f(PosVector[0] - 2, PosVector[1], 1);
      glVertex3f(PosVector[0], PosVector[1] - 2, 1);
      glEnd;
      RCI.States.SetDepthFunc(cfLess);
      if UsedOcclusionQuery then
      begin
        FOcclusionQuery.EndOcclusionQuery;
        FlareIsNotOccluded := FOcclusionQuery.PixelCount <> 0;
      end
      else
      begin
        glDisable($8165);
        glGetBooleanv($8166, @FlareIsNotOccluded);
      end;
      RCI.States.SetDepthWriteMask(True);
      glColorMask(True, True, True, True);
    end
    else
    begin
      glReadPixels(OSWGeometry.Round(ScreenPos[0]), RCI.ViewportSize.cy - OSWGeometry.Round(RCI.ViewportSize.cy - ScreenPos[1]), 1, 1, $1902, $1406, @Depth);
      FlareIsNotOccluded := Depth >= 1;
    end;
  end;
  if (FCurrSize > 0) and ((feSecondaries in Elements) or (feGlow in Elements)) then
  begin
    OldSeed := RandSeed;
    RandSeed := Seed;
    SetupRenderingOptions(RCI);
    if feGlow in Elements then
    begin
      glTranslatef(PosVector[0], PosVector[1], PosVector[2]);
      glBegin(6);
      glColor4fv(GlowGradient.FromColor.AsAddress);
      glVertex2f(0, 0);
      glColor4fv(GlowGradient.ToColor.AsAddress);
      for I := 0 to Resolution - 1 do
        glVertex2f(FCurrSize * FCosRes[I], Squeeze * FCurrSize * FSinRes[I]);
      glEnd;
      glLoadMatrixf(@M);
    end;
    if feSecondaries in Elements then RenderSecondaries(RCI, PosVector);
    RestoreRenderingOptions(RCI);
    RandSeed := OldSeed;
  end;
  glPopMatrix;
  glMatrixMode($1700);
  glPopMatrix;
  if ClipPlaneEnabled then RCI.States.SetGLState(stClipPlane0);
end;
{ @end $5811EC }

{ @routine $58177C TOSWLensFlare_BuildList }
procedure TOSWLensFlare.BuildList(var RCI: TRenderContextInfo);
var
  PosVector, V, ScreenPos: TAffineVector;
  M: TMatrix;
  ProjMatrix, ModelMatrix: TDoubleMatrix;
  WinX, WinY, WinZ: Double;
  Viewport: array[0..3] of Integer;
  OldSeed: Integer;
  ClipPlaneEnabled: Boolean;
begin
  if not FVisible or (RCI.States.DrawState = 1) or (not FFlareInView and (FCurrSize <= 0)) then Exit;
  if Dynamic then
  begin
    if FFlareInView and FlareIsNotOccluded then
    begin
      FCurrSize := FCurrSize + FDeltaTime * 10 * Size;
      if FCurrSize > Size then FCurrSize := Size;
    end
    else
    begin
      FCurrSize := FCurrSize - FDeltaTime * 10 * Size;
      if FCurrSize < 0 then FCurrSize := 0;
    end;
  end
  else if FFlareInView and FlareIsNotOccluded then FCurrSize := Size else FCurrSize := 0;
  if FCurrSize > 0 then
  begin
    SetVector(V, GetAbsolutePosition);
    OSWGeometry.SetMatrix(ProjMatrix, Scene.CurrentBuffer.ProjectionMatrix);
    OSWGeometry.SetMatrix(ModelMatrix, Scene.CurrentBuffer.ModelViewMatrix);
    Viewport[0] := 0;
    Viewport[1] := 0;
    Viewport[2] := RCI.ViewportSize.cx;
    Viewport[3] := RCI.ViewportSize.cy;
    gluProject(V[0], V[1], V[2], @ModelMatrix, @ProjMatrix, @Viewport, @WinX, @WinY, @WinZ);
    SetVector(ScreenPos, WinX, WinY, WinZ);
    MakeVector(PosVector, ScreenPos[0] - RCI.ViewportSize.cx * 0.5, ScreenPos[1] - RCI.ViewportSize.cy * 0.5, 0);
    ClipPlaneEnabled := stClipPlane0 in RCI.States.EnabledStates;
    RCI.States.UnSetGLState(stClipPlane0);
    glMatrixMode($1700);
    glPushMatrix;
    glLoadMatrixf(@Scene.CurrentBuffer.ViewMatrix);
    glMatrixMode($1701);
    glPushMatrix;
    M := IdentityHmgMatrix;
    M[0, 0] := 2 / RCI.ViewportSize.cx;
    M[1, 1] := 2 / RCI.ViewportSize.cy;
    glLoadMatrixf(@M);
    OldSeed := RandSeed;
    RandSeed := Seed;
    SetupRenderingOptions(RCI);
    if ([feStreaks, feRays, feRing] * Elements) <> [] then
    begin
      glTranslatef(PosVector[0], PosVector[1], PosVector[2]);
      if feStreaks in Elements then RenderStreaks(RCI);
      if feRays in Elements then
      begin
        if FTexRays.Handle <> 0 then
        begin
          RCI.States.SetGLCurrentTexture(0, $0DE1, FTexRays.Handle);
          RCI.States.Enable(stTexture2D);
          glTexEnvi($2300, $2200, $1E01);
          glBegin(7);
          glTexCoord2f(0, 0); glVertex2f(-FCurrSize, -FCurrSize);
          glTexCoord2f(1, 0); glVertex2f(FCurrSize, -FCurrSize);
          glTexCoord2f(1, 1); glVertex2f(FCurrSize, FCurrSize);
          glTexCoord2f(0, 1); glVertex2f(-FCurrSize, FCurrSize);
          glEnd;
          RCI.States.Disable(stTexture2D);
        end
        else RenderRays(RCI, FCurrSize);
      end;
      if feRing in Elements then RenderRing(RCI);
      glLoadMatrixf(@M);
    end;
    RestoreRenderingOptions(RCI);
    RandSeed := OldSeed;
    glPopMatrix;
    glMatrixMode($1700);
    glPopMatrix;
    if ClipPlaneEnabled then RCI.States.SetGLState(stClipPlane0);
  end;
  if GetCount > 0 then RenderChildren(0, GetCount - 1, RCI);
end;
{ @end $58177C }

{ @routine $581C2C TOSWLensFlare_DoProgress }
procedure TOSWLensFlare.DoProgress(const Times: TProgressTimes);
begin
  inherited DoProgress(Times);
  FDeltaTime := Times.DeltaTime;
end;
{ @end $581C2C }

{ @routine $581C48 TOSWLensFlare_PreRender }
procedure TOSWLensFlare.PreRender(ActiveBuffer: TOSWSceneBuffer; var RCI: TRenderContextInfo);
var
  I, TexSize, MaxSize: Integer;
  Buf: Pointer;
begin
  if FTexRays.Handle<>0 then Exit;

  glMatrixMode($1701);
  glPushMatrix;
  glLoadIdentity;
  gluOrtho2D(0, ActiveBuffer.Width, 0, ActiveBuffer.Height);
  glMatrixMode($1700);
  glPushMatrix;
  glLoadIdentity;

  SetupRenderingOptions(RCI);

  texSize:=RoundUpToPowerOf2(Size);
  if texSize<Size*1.5 then
     texSize:=texSize*2;
  glGetIntegerv($0D33, @maxSize);
  if texSize>maxSize then texSize:=maxSize;

  RCI.States.Disable(stBlend);
  glColor4f(0, 0, 0, 0);
  glBegin(7);
     glVertex2f(0, 0);
     glVertex2f(texSize+4, 0);
     glVertex2f(texSize+4, texSize+4);
     glVertex2f(0, texSize+4);
  glEnd;
  RCI.States.Enable(stBlend);

  glTranslatef(texSize*0.5+2, texSize*0.5+2, 0);
  RenderRays(RCI, texSize*0.5);

  FTexRays.AllocateHandle;
  RCI.States.SetGLCurrentTexture(0, $0DE1, FTexRays.Handle);
  if GL_EXT_texture_edge_clamp then
     i:=$812F
  else i:=$2900;
  glTexParameteri($0DE1, $2802, i);
  glTexParameteri($0DE1, $2803, i);
  glTexParameteri($0DE1, $2801, $2601);
  glTexParameteri($0DE1, $2800, $2601);

  GetMem(buf, texSize*texSize*4);
  try
     glReadPixels(2, 2, texSize, texSize, $1908, $1401, buf);
     glTexImage2d($0DE1, 0, $8058, texSize, texSize,
                  0, $1908, $1401, buf);
  finally
     FreeMem(buf);
  end;

  RestoreRenderingOptions(RCI);

  glPopMatrix;
  glMatrixMode($1701);
  glPopMatrix;
  glMatrixMode($1700);

  CheckOpenGLError;
end;
{ @end $581C48 }

{ @routine $581F44 TOSWLensFlare_SetGlowGradient }
procedure TOSWLensFlare.SetGlowGradient(const Value: TOSWFlareGradient);
begin
  GlowGradient.Assign(Value);
  StructureChanged;
end;
{ @end $581F44 }

{ @routine $581F60 TOSWLensFlare_SetRingGradient }
procedure TOSWLensFlare.SetRingGradient(const Value: TOSWFlareGradient);
begin
  RingGradient.Assign(Value);
  StructureChanged;
end;
{ @end $581F60 }

{ @routine $581F7C TOSWLensFlare_SetStreaksGradient }
procedure TOSWLensFlare.SetStreaksGradient(const Value: TOSWFlareGradient);
begin
  StreaksGradient.Assign(Value);
  StructureChanged;
end;
{ @end $581F7C }

{ @routine $581F98 TOSWLensFlare_SetRaysGradient }
procedure TOSWLensFlare.SetRaysGradient(const Value: TOSWFlareGradient);
begin
  RaysGradient.Assign(Value);
  StructureChanged;
end;
{ @end $581F98 }

{ @routine $581FB4 TOSWLensFlare_SetSecondariesGradient }
procedure TOSWLensFlare.SetSecondariesGradient(const Value: TOSWFlareGradient);
begin
  SecondariesGradient.Assign(Value);
  StructureChanged;
end;
{ @end $581FB4 }

{ @routine $581FD0 TOSWLensFlare_SetSize }
procedure TOSWLensFlare.SetSize(Value: Integer);
begin
  FSize := Value;
  StructureChanged;
end;
{ @end $581FD0 }

{ @routine $581FE0 TOSWLensFlare_SetSeed }
procedure TOSWLensFlare.SetSeed(Value: Integer);
begin
  FSeed := Value;
  StructureChanged;
end;
{ @end $581FE0 }

{ @routine $581FF0 TOSWLensFlare_SetSqueeze }
procedure TOSWLensFlare.SetSqueeze(Value: Single);
begin
  FSqueeze := Value;
  StructureChanged;
end;
{ @end $581FF0 }

{ @routine $582008 TOSWLensFlare_StoreSqueeze }
function TOSWLensFlare.StoreSqueeze: Boolean;
begin
  Result := Squeeze <> 1;
end;
{ @end $582008 }

{ @routine $582024 TOSWLensFlare_SetNumStreaks }
procedure TOSWLensFlare.SetNumStreaks(Value: Integer);
begin
  FNumStreaks := Value;
  StructureChanged;
end;
{ @end $582024 }

{ @routine $582034 TOSWLensFlare_SetStreakWidth }
procedure TOSWLensFlare.SetStreakWidth(Value: Single);
begin
  FStreakWidth := Value;
  StructureChanged;
end;
{ @end $582034 }

{ @routine $58204C TOSWLensFlare_StoreStreakWidth }
function TOSWLensFlare.StoreStreakWidth: Boolean;
begin
  Result := StreakWidth <> 2;
end;
{ @end $58204C }

{ @routine $582068 TOSWLensFlare_SetStreakAngle }
procedure TOSWLensFlare.SetStreakAngle(Value: Single);
begin
  FStreakAngle := Value;
  StructureChanged;
end;
{ @end $582068 }

{ @routine $582080 TOSWLensFlare_SetNumSecs }
procedure TOSWLensFlare.SetNumSecs(Value: Integer);
begin
  FNumSecs := Value;
  StructureChanged;
end;
{ @end $582080 }

{ @routine $582090 TOSWLensFlare_SetResolution }
procedure TOSWLensFlare.SetResolution(Value: Integer);
begin
  if Resolution<>Value then begin
     FResolution:=Value;
     StructureChanged;
     SetLength(FSin20Res, 20*Resolution);
     SetLength(FCos20Res, 20*Resolution);
     PrepareSinCosCache(FSin20Res, FCos20Res, 0, 360);
     SetLength(FSinRes, Resolution);
     SetLength(FCosRes, Resolution);
     PrepareSinCosCache(FSinRes, FCosRes, 0, 360);
  end;
end;
{ @end $582090 }

{ @routine $58219C TOSWLensFlare_SetAutoZTest }
procedure TOSWLensFlare.SetAutoZTest(Value: Boolean);
begin
  if AutoZTest <> Value then
  begin
    FAutoZTest := Value;
    StructureChanged;
  end;
end;
{ @end $58219C }

{ @routine $5821B4 TOSWLensFlare_SetElements }
procedure TOSWLensFlare.SetElements(Value: TFlareElements);
begin
  if Elements <> Value then
  begin
    FElements := Value;
    StructureChanged;
  end;
end;
{ @end $5821B4 }

procedure TOSWLensFlare.SetDynamic(Value: Boolean);
begin
  if FDynamic <> Value then
  begin
    FDynamic := Value;
    NotifyChange(Self);
  end;
end;

{ @routine $5821DC TOSWLensFlare_SetPreRenderPoint }
procedure TOSWLensFlare.SetPreRenderPoint(const Value: TOSWRenderPoint);
begin
  if Value <> FPreRenderPoint then
  begin
    if FPreRenderPoint <> nil then FPreRenderPoint.UnRegisterCallBack(PreRenderEvent);
    FPreRenderPoint := Value;
    if FPreRenderPoint <> nil then FPreRenderPoint.RegisterCallBack(PreRenderEvent, PreRenderPointFreed);
  end;
end;
{ @end $5821DC }

{ @routine $58221C TOSWLensFlare_PreRenderEvent }
procedure TOSWLensFlare.PreRenderEvent(Sender: TObject; var RCI: TRenderContextInfo);
begin
  PreRender((RCI.Scene as TOSWScene).CurrentBuffer, RCI);
end;
{ @end $58221C }

{ @routine $582240 TOSWLensFlare_PreRenderPointFreed }
procedure TOSWLensFlare.PreRenderPointFreed(Sender: TObject);
begin
  FPreRenderPoint := nil;
end;
{ @end $582240 }

{ @routine $58224C TOSWTextureLensFlare_Create }
constructor TOSWTextureLensFlare.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Randomize;
  FSeed := Random(2000) + 465;
  ObjectStyle := ObjectStyle + [osDirectDraw, osNoVisibilityCulling];
  FSize := 50;
  FCurrSize := Size;
  FNumSecs := 8;
  FAutoZTest := True;
  GlowScaleX := 1;
  GlowScaleY := 1;
  GlowSecScaleX := 1;
  GlowSecScaleY := 1;
  RaysScaleX := 1;
  RaysScaleY := 1;
  RingScaleX := 1;
  RingScaleY := 1;
  RingMulX := 1.1;
  RingMulY := 1.1;
  SecondariesScaleX := 1;
  SecondariesScaleY := 1;
  OffsetX := 0;
  OffsetY := 0;
  Sec0ScaleX := 1;
  Sec0ScaleY := 1;
  Sec0MulX := 1.15;
  Sec0MulY := 1.15;
  Sec1ScaleX := 1;
  Sec1ScaleY := 1;
  Sec1MulX := 1.2;
  Sec1MulY := 1.2;
  Sec2ScaleX := 1;
  Sec2ScaleY := 1;
  Sec2MulX := 1.25;
  Sec2MulY := 1.25;
  Sec3ScaleX := 1;
  Sec3ScaleY := 1;
  Sec3MulX := 1.3;
  Sec3MulY := 1.3;
  Sec4ScaleX := 1;
  Sec4ScaleY := 1;
  Sec4MulX := 1.35;
  Sec4MulY := 1.35;
  Sec5ScaleX := 1;
  Sec5ScaleY := 1;
  Sec5MulX := 1.4;
  Sec5MulY := 1.4;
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
  InterpTime := 200;
end;
{ @end $58224C }

{ @routine $58253C TOSWTextureLensFlare_SetSize }
procedure TOSWTextureLensFlare.SetSize(Value: Integer);
begin
  if Size <> Value then
  begin
    FSize := Value;
    FCurrSize := Size;
    StructureChanged;
  end;
end;
{ @end $58253C }

{ @routine $582564 TOSWTextureLensFlare_SetNumSecs }
procedure TOSWTextureLensFlare.SetNumSecs(Value: Integer);
begin
  if NumSecs <> Value then
  begin
    FNumSecs := Value;
    StructureChanged;
  end;
end;
{ @end $582564 }

{ @routine $58257C TOSWTextureLensFlare_SetAutoZTest }
procedure TOSWTextureLensFlare.SetAutoZTest(Value: Boolean);
begin
  if AutoZTest <> Value then
  begin
    FAutoZTest := Value;
    StructureChanged;
  end;
end;
{ @end $58257C }

{ @routine $582914 TOSWTextureLensFlare_BuildListSec }
procedure TOSWTextureLensFlare.BuildListSec(var RCI: TRenderContextInfo);
var
  V, RV, ScreenPos, PosVector: TAffineVector;
  UsedOcclusionQuery: Boolean;
  Depth, Factor: Single;
  ProjMatrix, ModelMatrix: TDoubleMatrix;
  UnusedMatrix, M: TMatrix;
  WinX, WinY, WinZ: Double;
  Viewport: array[0..3] of Integer;
  SavedDepthTest, SavedFog, SavedLighting, SavedClipPlane, SavedBlend, SavedAlphaTest: Boolean;
  SavedSource: TBlendFunction;
  SavedDestination: TDstBlendFunction;
  OldSeed: Integer;
  I: Integer;
  // @nested $582594 SetupRenderingOptions
  procedure SetupRenderingOptions; // @addr $582594
  begin
    SavedDepthTest := stDepthTest in RCI.States.EnabledStates;
    RCI.States.Disable(stDepthTest);
    SavedLighting := stLighting in RCI.States.EnabledStates;
    RCI.States.Disable(stLighting);
    SavedFog := stFog in RCI.States.EnabledStates;
    RCI.States.Disable(stFog);
    SavedClipPlane := stClipPlane0 in RCI.States.EnabledStates;
    RCI.States.Disable(stClipPlane0);
    SavedBlend := stBlend in RCI.States.EnabledStates;
    RCI.States.Enable(stBlend);
    SavedAlphaTest := stAlphaTest in RCI.States.EnabledStates;
    RCI.States.Enable(stAlphaTest);
    SavedSource := RCI.States.BlendSourceAlpha;
    SavedDestination := RCI.States.BlendDestinationAlpha;
    RCI.States.SetBlendFunc(bfSrcAlpha, bfOne);
  end;
  // @nested $58267C RestoreRenderingOptions
  procedure RestoreRenderingOptions; // @addr $58267C
  begin
    RCI.States.SetGLState(stDepthTest, SavedDepthTest);
    RCI.States.SetGLState(stLighting, SavedLighting);
    RCI.States.SetGLState(stFog, SavedFog);
    RCI.States.SetGLState(stClipPlane0, SavedClipPlane);
    RCI.States.SetGLState(stBlend, SavedBlend);
    RCI.States.SetGLState(stAlphaTest, SavedAlphaTest);
    RCI.States.SetBlendFunc(SavedSource, SavedDestination);
  end;
  // @nested $582700 RenderImage
  procedure RenderImage(Texture: TOSWTexture; Radius, ScaleX, ScaleY: Single); // @addr $582700
  begin
    Texture.Apply(RCI);
    glBegin(7);
    glTexCoord2f(0, 0);
    glVertex3f(-Radius * ScaleX, -Radius * ScaleY, 0);
    glTexCoord2f(1, 0);
    glVertex3f(Radius * ScaleX, -Radius * ScaleY, 0);
    glTexCoord2f(1, 1);
    glVertex3f(Radius * ScaleX, Radius * ScaleY, 0);
    glTexCoord2f(0, 1);
    glVertex3f(-Radius * ScaleX, Radius * ScaleY, 0);
    glEnd;
    Texture.UnApply(RCI);
  end;
  // @nested $5827F0 RenderTranslateImage
  procedure RenderTranslateImage(Texture: TOSWTexture; Radius, ScaleX, ScaleY, MulX, MulY: Single); // @addr $5827F0
  begin
    glPushMatrix;
    glTranslatef(PosVector[0] * MulX, PosVector[1] * MulY, PosVector[2]);
    Texture.Apply(RCI);
    glBegin(7);
    glTexCoord2f(0, 0);
    glVertex3f(-Radius * ScaleX, -Radius * ScaleY, 0);
    glTexCoord2f(1, 0);
    glVertex3f(Radius * ScaleX, -Radius * ScaleY, 0);
    glTexCoord2f(1, 1);
    glVertex3f(Radius * ScaleX, Radius * ScaleY, 0);
    glTexCoord2f(0, 1);
    glVertex3f(-Radius * ScaleX, Radius * ScaleY, 0);
    glEnd;
    Texture.UnApply(RCI);
    glPopMatrix;
  end;
begin
  if not FVisible or (RCI.States.DrawState = 1) then Exit;
  SetVector(V, GetAbsolutePosition);
  RV := VectorSubtract(V, PAffineVector(@RCI.CameraPosition)^);
  if VectorDotProduct(RCI.CameraDirection, RV) > 0 then
  begin
    OSWGeometry.SetMatrix(ProjMatrix, Scene.CurrentBuffer.ProjectionMatrix);
    OSWGeometry.SetMatrix(ModelMatrix, Scene.CurrentBuffer.ModelViewMatrix);
    Viewport[0] := 0;
    Viewport[1] := 0;
    Viewport[2] := RCI.ViewportSize.cx;
    Viewport[3] := RCI.ViewportSize.cy;
    gluProject(V[0], V[1], V[2], @ModelMatrix, @ProjMatrix, @Viewport, @WinX, @WinY, @WinZ);
    SetVector(ScreenPos, WinX, WinY, WinZ);
    MakeVector(PosVector, ScreenPos[0] - RCI.ViewportSize.cx / 2 + OffsetX, ScreenPos[1] - RCI.ViewportSize.cy / 2 + OffsetY, 0);
    FFlareInView := True;
  end
  else
  begin
    FFlareInView := False;
    FNotOccluded := False;
  end;
  if not FFlareInView then Exit;
  glMatrixMode($1700);
  glPushMatrix;
  glLoadMatrixf(@Scene.CurrentBuffer.ViewMatrix);
  glMatrixMode($1701);
  glPushMatrix;
  M := IdentityHmgMatrix;
  M[0, 0] := 2 / RCI.ViewportSize.cx;
  M[1, 1] := 2 / RCI.ViewportSize.cy;
  glLoadMatrixf(@M);
  if AutoZTest then
    begin
      if GL_HP_occlusion_test or GL_ARB_occlusion_query then
      begin
        FNotOccluded := True;
        glColorMask(False, False, False, False);
        RCI.States.SetDepthWriteMask(False);
        UsedOcclusionQuery := GL_ARB_occlusion_query;
        if UsedOcclusionQuery then
        begin
          if FOcclusionQuery = nil then FOcclusionQuery := TOSWOcclusionQueryHandle.Create;
          if FOcclusionQuery.Handle = 0 then
          begin
            FOcclusionQuery.AllocateHandle;
            FOcclusionQuery.BeginOcclusionQuery;
          end
          else if FOcclusionQuery.RenderingContext = CurrentOSWContext then
            FOcclusionQuery.BeginOcclusionQuery
          else
            UsedOcclusionQuery := False;
        end;
        if not UsedOcclusionQuery then glEnable($8165);
        RCI.States.SetDepthFunc(cfLEqual);
        glBegin(7);
        glVertex3f(PosVector[0] + 2, PosVector[1], 1);
        glVertex3f(PosVector[0], PosVector[1] + 2, 1);
        glVertex3f(PosVector[0] - 2, PosVector[1], 1);
        glVertex3f(PosVector[0], PosVector[1] - 2, 1);
        glEnd;
        RCI.States.SetDepthFunc(cfLess);
        if UsedOcclusionQuery then
        begin
          FOcclusionQuery.EndOcclusionQuery;
          FNotOccluded := FOcclusionQuery.PixelCount <> 0;
        end
        else
        begin
          glDisable($8165);
          glGetBooleanv($8166, @FNotOccluded);
        end;
        RCI.States.SetDepthWriteMask(True);
        glColorMask(True, True, True, True);
      end
      else
      begin
        glReadPixels(OSWGeometry.Round(ScreenPos[0]), RCI.ViewportSize.cy - OSWGeometry.Round(RCI.ViewportSize.cy - ScreenPos[1]), 1, 1, $1902, $1406, @Depth);
        FNotOccluded := Depth >= 1;
      end;
    end
    else FNotOccluded := True;
  if FCurrSize > 0 then
  begin
    OldSeed := RandSeed;
    RandSeed := Seed;
    SetupRenderingOptions;
    glPushMatrix;
    glTranslatef(PosVector[0], PosVector[1], PosVector[2]);
    if not ImgGlowSec.Disabled and (ImgGlowSec.Image <> nil) then
      RenderImage(ImgGlowSec, FCurrSize, GlowSecScaleX, GlowSecScaleY);
    glPopMatrix;
    if not ImgSecondaries.Disabled and (ImgSecondaries.Image <> nil) then
    begin
      glPushMatrix;
      ImgSecondaries.Apply(RCI);
      for I := 1 to NumSecs do
      begin
        Factor := Random * 2 - 1;
        V := PosVector;
        if Factor < 0 then ScaleVector(V, Factor) else ScaleVector(V, 0.8 * Factor);
        glPushMatrix;
        glTranslatef(V[0], V[1], V[2]);
        Factor := Random * 0.5 + 0.1;
        glBegin(7);
        glTexCoord2f(0, 0);
        glVertex3f(-FCurrSize * Factor * SecondariesScaleX, -FCurrSize * Factor * SecondariesScaleY, 0);
        glTexCoord2f(1, 0);
        glVertex3f(FCurrSize * Factor * SecondariesScaleX, -FCurrSize * Factor * SecondariesScaleY, 0);
        glTexCoord2f(1, 1);
        glVertex3f(FCurrSize * Factor * SecondariesScaleX, FCurrSize * Factor * SecondariesScaleY, 0);
        glTexCoord2f(0, 1);
        glVertex3f(-FCurrSize * Factor * SecondariesScaleX, FCurrSize * Factor * SecondariesScaleY, 0);
        glEnd;
        glPopMatrix;
      end;
      ImgSecondaries.UnApply(RCI);
      glPopMatrix;
    end;
    if not ImgSec0.Disabled and (ImgSec0.Image <> nil) then
      RenderTranslateImage(ImgSec0, FCurrSize, Sec0ScaleX, Sec0ScaleY, Sec0MulX, Sec0MulY);
    if not ImgSec1.Disabled and (ImgSec1.Image <> nil) then
      RenderTranslateImage(ImgSec1, FCurrSize, Sec1ScaleX, Sec1ScaleY, Sec1MulX, Sec1MulY);
    if not ImgSec2.Disabled and (ImgSec2.Image <> nil) then
      RenderTranslateImage(ImgSec2, FCurrSize, Sec2ScaleX, Sec2ScaleY, Sec2MulX, Sec2MulY);
    if not ImgSec3.Disabled and (ImgSec3.Image <> nil) then
      RenderTranslateImage(ImgSec3, FCurrSize, Sec3ScaleX, Sec3ScaleY, Sec3MulX, Sec3MulY);
    if not ImgSec4.Disabled and (ImgSec4.Image <> nil) then
      RenderTranslateImage(ImgSec4, FCurrSize, Sec4ScaleX, Sec4ScaleY, Sec4MulX, Sec4MulY);
    if not ImgSec5.Disabled and (ImgSec5.Image <> nil) then
      RenderTranslateImage(ImgSec5, FCurrSize, Sec5ScaleX, Sec5ScaleY, Sec5MulX, Sec5MulY);
    RestoreRenderingOptions;
    RandSeed := OldSeed;
  end;
  glMatrixMode($1701);
  glPopMatrix;
  glMatrixMode($1700);
  glPopMatrix;
end;
{ @end $582914 }

{ @routine $5834C4 TOSWTextureLensFlare_BuildList }
procedure TOSWTextureLensFlare.BuildList(var RCI: TRenderContextInfo);
var
  V, ScreenPos, PosVector: TAffineVector;
  ProjMatrix, ModelMatrix: TDoubleMatrix;
  UnusedMatrix, M: TMatrix;
  Viewport: array[0..3] of Integer;
  WinX, WinY, WinZ: Double;
  SavedDepthTest, SavedFog, SavedLighting, SavedClipPlane, SavedBlend, SavedAlphaTest: Boolean;
  SavedSource: TBlendFunction;
  SavedDestination: TDstBlendFunction;
  OldSeed, Duration: Integer;
  // @nested $583144 SetupRenderingOptions
  procedure SetupRenderingOptions; // @addr $583144
  begin
    SavedDepthTest := stDepthTest in RCI.States.EnabledStates;
    RCI.States.Disable(stDepthTest);
    SavedLighting := stLighting in RCI.States.EnabledStates;
    RCI.States.Disable(stLighting);
    SavedFog := stFog in RCI.States.EnabledStates;
    RCI.States.Disable(stFog);
    SavedClipPlane := stClipPlane0 in RCI.States.EnabledStates;
    RCI.States.Disable(stClipPlane0);
    SavedBlend := stBlend in RCI.States.EnabledStates;
    RCI.States.Enable(stBlend);
    SavedAlphaTest := stAlphaTest in RCI.States.EnabledStates;
    RCI.States.Enable(stAlphaTest);
    SavedSource := RCI.States.BlendSourceAlpha;
    SavedDestination := RCI.States.BlendDestinationAlpha;
    RCI.States.SetBlendFunc(bfSrcAlpha, bfOne);
  end;
  // @nested $58322C RestoreRenderingOptions
  procedure RestoreRenderingOptions; // @addr $58322C
  begin
    RCI.States.SetGLState(stDepthTest, SavedDepthTest);
    RCI.States.SetGLState(stLighting, SavedLighting);
    RCI.States.SetGLState(stFog, SavedFog);
    RCI.States.SetGLState(stClipPlane0, SavedClipPlane);
    RCI.States.SetGLState(stBlend, SavedBlend);
    RCI.States.SetGLState(stAlphaTest, SavedAlphaTest);
    RCI.States.SetBlendFunc(SavedSource, SavedDestination);
  end;
  // @nested $5832B0 RenderImage
  procedure RenderImage(Texture: TOSWTexture; Radius, ScaleX, ScaleY: Single); // @addr $5832B0
  begin
    Texture.Apply(RCI);
    glBegin(7);
    glTexCoord2f(0, 0);
    glVertex3f(-Radius * ScaleX, -Radius * ScaleY, 0);
    glTexCoord2f(1, 0);
    glVertex3f(Radius * ScaleX, -Radius * ScaleY, 0);
    glTexCoord2f(1, 1);
    glVertex3f(Radius * ScaleX, Radius * ScaleY, 0);
    glTexCoord2f(0, 1);
    glVertex3f(-Radius * ScaleX, Radius * ScaleY, 0);
    glEnd;
    Texture.UnApply(RCI);
  end;
  // @nested $5833A0 RenderTranslateImage
  procedure RenderTranslateImage(Texture: TOSWTexture; Radius, ScaleX, ScaleY, MulX, MulY: Single); // @addr $5833A0
  begin
    glPushMatrix;
    glTranslatef(PosVector[0] * MulX, PosVector[1] * MulY, PosVector[2]);
    Texture.Apply(RCI);
    glBegin(7);
    glTexCoord2f(0, 0);
    glVertex3f(-Radius * ScaleX, -Radius * ScaleY, 0);
    glTexCoord2f(1, 0);
    glVertex3f(Radius * ScaleX, -Radius * ScaleY, 0);
    glTexCoord2f(1, 1);
    glVertex3f(Radius * ScaleX, Radius * ScaleY, 0);
    glTexCoord2f(0, 1);
    glVertex3f(-Radius * ScaleX, Radius * ScaleY, 0);
    glEnd;
    Texture.UnApply(RCI);
    glPopMatrix;
  end;
begin
  if not FVisible or (RCI.States.DrawState = 1) or not (FFlareInView or (FCurrSize > 0)) then Exit;
  Duration := InterpTime;
  if Duration > 0 then
  begin
    if FNotOccluded and (FCurrSize < Size) then FCurrSize := FCurrSize + FDeltaTime * 1000 / Duration * Size;
    if not FNotOccluded and (FCurrSize > 0) then FCurrSize := FCurrSize - FDeltaTime * 1000 / InterpTime * Size;
  end
  else if FNotOccluded then FCurrSize := Size else FCurrSize := 0;
  if FCurrSize < 0 then FCurrSize := 0;
  if FCurrSize > Size then FCurrSize := Size;
  if FCurrSize > 0 then
  begin
    SetVector(V, GetAbsolutePosition);
    OSWGeometry.SetMatrix(ProjMatrix, Scene.CurrentBuffer.ProjectionMatrix);
    OSWGeometry.SetMatrix(ModelMatrix, Scene.CurrentBuffer.ModelViewMatrix);
    Viewport[0] := 0;
    Viewport[1] := 0;
    Viewport[2] := RCI.ViewportSize.cx;
    Viewport[3] := RCI.ViewportSize.cy;
    gluProject(V[0], V[1], V[2], @ModelMatrix, @ProjMatrix, @Viewport, @WinX, @WinY, @WinZ);
    SetVector(ScreenPos, WinX, WinY, WinZ);
    MakeVector(PosVector, ScreenPos[0] - RCI.ViewportSize.cx / 2 + OffsetX, ScreenPos[1] - RCI.ViewportSize.cy / 2 + OffsetY, 0);
    glMatrixMode($1700);
    glPushMatrix;
    glLoadMatrixf(@Scene.CurrentBuffer.ViewMatrix);
    glMatrixMode($1701);
    glPushMatrix;
    M := IdentityHmgMatrix;
    M[0, 0] := 2 / RCI.ViewportSize.cx;
    M[1, 1] := 2 / RCI.ViewportSize.cy;
    glLoadMatrixf(@M);
    OldSeed := RandSeed;
    RandSeed := Seed;
    SetupRenderingOptions;
    glPushMatrix;
    glTranslatef(PosVector[0], PosVector[1], PosVector[2]);
    if not ImgGlow.Disabled and (ImgGlow.Image <> nil) then
      RenderImage(ImgGlow, FCurrSize, GlowScaleX, GlowScaleY);
    if not ImgRays.Disabled and (ImgRays.Image <> nil) then
      RenderImage(ImgRays, FCurrSize, RaysScaleX, RaysScaleY);
    glPopMatrix;
    if not ImgRing.Disabled and (ImgRing.Image <> nil) then
      RenderTranslateImage(ImgRing, FCurrSize, RingScaleX, RingScaleY, RingMulX, RingMulY);
    RestoreRenderingOptions;
    RandSeed := OldSeed;
    glMatrixMode($1701);
    glPopMatrix;
    glMatrixMode($1700);
    glPopMatrix;
  end;
  if GetCount > 0 then RenderChildren(0, GetCount - 1, RCI);
end;
{ @end $5834C4 }

{ @routine $5838CC TOSWTextureLensFlare_DoProgress }
procedure TOSWTextureLensFlare.DoProgress(const Times: TProgressTimes);
begin
  FDeltaTime := Times.DeltaTime;
  inherited DoProgress(Times);
end;
{ @end $5838CC }

{ @routine $5838E4 TOSWTextureLensFlare_SetImgGlow }
procedure TOSWTextureLensFlare.SetImgGlow(Value: TOSWTexture);
begin
  ImgGlow.Assign(Value);
  StructureChanged;
end;
{ @end $5838E4 }

{ @routine $583900 TOSWTextureLensFlare_SetImgGlowSec }
procedure TOSWTextureLensFlare.SetImgGlowSec(Value: TOSWTexture);
begin
  ImgGlowSec.Assign(Value);
  StructureChanged;
end;
{ @end $583900 }

{ @routine $58391C TOSWTextureLensFlare_SetImgRays }
procedure TOSWTextureLensFlare.SetImgRays(Value: TOSWTexture);
begin
  ImgRays.Assign(Value);
  StructureChanged;
end;
{ @end $58391C }

{ @routine $583938 TOSWTextureLensFlare_SetImgRing }
procedure TOSWTextureLensFlare.SetImgRing(Value: TOSWTexture);
begin
  ImgRing.Assign(Value);
  StructureChanged;
end;
{ @end $583938 }

{ @routine $583954 TOSWTextureLensFlare_SetImgSecondaries }
procedure TOSWTextureLensFlare.SetImgSecondaries(Value: TOSWTexture);
begin
  ImgSecondaries.Assign(Value);
  StructureChanged;
end;
{ @end $583954 }

{ @routine $583970 TOSWTextureLensFlare_SetImgSec0 }
procedure TOSWTextureLensFlare.SetImgSec0(Value: TOSWTexture);
begin
  ImgSec0.Assign(Value);
  StructureChanged;
end;
{ @end $583970 }

{ @routine $58398C TOSWTextureLensFlare_SetImgSec1 }
procedure TOSWTextureLensFlare.SetImgSec1(Value: TOSWTexture);
begin
  ImgSec1.Assign(Value);
  StructureChanged;
end;
{ @end $58398C }

{ @routine $5839A8 TOSWTextureLensFlare_SetImgSec2 }
procedure TOSWTextureLensFlare.SetImgSec2(Value: TOSWTexture);
begin
  ImgSec2.Assign(Value);
  StructureChanged;
end;
{ @end $5839A8 }

{ @routine $5839C4 TOSWTextureLensFlare_SetImgSec3 }
procedure TOSWTextureLensFlare.SetImgSec3(Value: TOSWTexture);
begin
  ImgSec3.Assign(Value);
  StructureChanged;
end;
{ @end $5839C4 }

{ @routine $5839E0 TOSWTextureLensFlare_SetImgSec4 }
procedure TOSWTextureLensFlare.SetImgSec4(Value: TOSWTexture);
begin
  ImgSec4.Assign(Value);
  StructureChanged;
end;
{ @end $5839E0 }

{ @routine $5839FC TOSWTextureLensFlare_SetImgSec5 }
procedure TOSWTextureLensFlare.SetImgSec5(Value: TOSWTexture);
begin
  ImgSec5.Assign(Value);
  StructureChanged;
end;
{ @end $5839FC }

{ @routine $583A18 TOSWTextureLensFlare_Destroy }
destructor TOSWTextureLensFlare.Destroy;
begin
  ImgRays.Free;
  ImgSecondaries.Free;
  ImgSec0.Free;
  ImgSec1.Free;
  ImgSec2.Free;
  ImgSec3.Free;
  ImgSec4.Free;
  ImgSec5.Free;
  ImgRing.Free;
  ImgGlow.Free;
  ImgGlowSec.Free;
  FOcclusionQuery.Free;
  inherited;
end;
{ @end $583A18 }

{ @routine $583AC4 TOSWTextureLensFlare_Assign }
procedure TOSWTextureLensFlare.Assign(Source: TPersistent);
begin
  if Source is TOSWTextureLensFlare then
  begin
    SetSize(TOSWTextureLensFlare(Source).Size);
    SetSeed(TOSWTextureLensFlare(Source).Seed);
    SetNumSecs(TOSWTextureLensFlare(Source).NumSecs);
    SetAutoZTest(TOSWTextureLensFlare(Source).AutoZTest);
    SetImgGlow(TOSWTextureLensFlare(Source).ImgGlow);
    SetImgGlowSec(TOSWTextureLensFlare(Source).ImgGlowSec);
    SetImgRays(TOSWTextureLensFlare(Source).ImgRays);
    SetImgRing(TOSWTextureLensFlare(Source).ImgRing);
    SetImgSecondaries(TOSWTextureLensFlare(Source).ImgSecondaries);
    SetImgSec0(TOSWTextureLensFlare(Source).ImgSec0);
    SetImgSec1(TOSWTextureLensFlare(Source).ImgSec1);
    SetImgSec2(TOSWTextureLensFlare(Source).ImgSec2);
    SetImgSec3(TOSWTextureLensFlare(Source).ImgSec3);
    SetImgSec4(TOSWTextureLensFlare(Source).ImgSec4);
    SetImgSec5(TOSWTextureLensFlare(Source).ImgSec5);
    GlowScaleX := TOSWTextureLensFlare(Source).GlowScaleX;
    GlowScaleY := TOSWTextureLensFlare(Source).GlowScaleY;
    GlowSecScaleX := TOSWTextureLensFlare(Source).GlowSecScaleX;
    GlowSecScaleY := TOSWTextureLensFlare(Source).GlowSecScaleY;
    RaysScaleX := TOSWTextureLensFlare(Source).RaysScaleX;
    RaysScaleY := TOSWTextureLensFlare(Source).RaysScaleY;
    RingScaleX := TOSWTextureLensFlare(Source).RingScaleX;
    RingScaleY := TOSWTextureLensFlare(Source).RingScaleY;
    RingMulX := TOSWTextureLensFlare(Source).RingMulX;
    RingMulY := TOSWTextureLensFlare(Source).RingMulY;
    SecondariesScaleX := TOSWTextureLensFlare(Source).SecondariesScaleX;
    SecondariesScaleY := TOSWTextureLensFlare(Source).SecondariesScaleY;
    OffsetX := TOSWTextureLensFlare(Source).OffsetX;
    OffsetY := TOSWTextureLensFlare(Source).OffsetY;
    Sec0ScaleX := TOSWTextureLensFlare(Source).Sec0ScaleX;
    Sec0ScaleY := TOSWTextureLensFlare(Source).Sec0ScaleY;
    Sec0MulX := TOSWTextureLensFlare(Source).Sec0MulX;
    Sec0MulY := TOSWTextureLensFlare(Source).Sec0MulY;
    Sec1ScaleX := TOSWTextureLensFlare(Source).Sec1ScaleX;
    Sec1ScaleY := TOSWTextureLensFlare(Source).Sec1ScaleY;
    Sec1MulX := TOSWTextureLensFlare(Source).Sec1MulX;
    Sec1MulY := TOSWTextureLensFlare(Source).Sec1MulY;
    Sec2ScaleX := TOSWTextureLensFlare(Source).Sec2ScaleX;
    Sec2ScaleY := TOSWTextureLensFlare(Source).Sec2ScaleY;
    Sec2MulX := TOSWTextureLensFlare(Source).Sec2MulX;
    Sec2MulY := TOSWTextureLensFlare(Source).Sec2MulY;
    Sec3ScaleX := TOSWTextureLensFlare(Source).Sec3ScaleX;
    Sec3ScaleY := TOSWTextureLensFlare(Source).Sec3ScaleY;
    Sec3MulX := TOSWTextureLensFlare(Source).Sec3MulX;
    Sec3MulY := TOSWTextureLensFlare(Source).Sec3MulY;
    Sec4ScaleX := TOSWTextureLensFlare(Source).Sec4ScaleX;
    Sec4ScaleY := TOSWTextureLensFlare(Source).Sec4ScaleY;
    Sec4MulX := TOSWTextureLensFlare(Source).Sec4MulX;
    Sec4MulY := TOSWTextureLensFlare(Source).Sec4MulY;
    Sec5ScaleX := TOSWTextureLensFlare(Source).Sec5ScaleX;
    Sec5ScaleY := TOSWTextureLensFlare(Source).Sec5ScaleY;
    Sec5MulX := TOSWTextureLensFlare(Source).Sec5MulX;
    Sec5MulY := TOSWTextureLensFlare(Source).Sec5MulY;
    SetVisible(TOSWTextureLensFlare(Source).FVisible);
  end;
end;
{ @end $583AC4 }

{ @routine $583D7C TOSWTextureLensFlare_Lerp }
procedure TOSWTextureLensFlare.Lerp(First, Second: TOSWTextureLensFlare; T: Single; ChangeTextures: Boolean);
var
  Source: TOSWTextureLensFlare;
begin
  SetSize(OSWGeometry.Round(OSWGeometry.Lerp(First.Size, Second.Size, T)));
  SetSeed(OSWGeometry.Round(OSWGeometry.Lerp(First.Seed, Second.Seed, T)));
  SetNumSecs(OSWGeometry.Round(OSWGeometry.Lerp(First.NumSecs, Second.NumSecs, T)));
  SetAutoZTest(OSWGeometry.Round(OSWGeometry.Lerp(Byte(First.AutoZTest), Byte(Second.AutoZTest), T)) = 1);
  if ChangeTextures then
  begin
    if OSWGeometry.Round(T) = 0 then Source := First else Source := Second;
    SetImgSecondaries(Source.ImgSecondaries);
    SetImgSec0(Source.ImgSec0);
    SetImgSec1(Source.ImgSec1);
    SetImgSec2(Source.ImgSec2);
    SetImgSec3(Source.ImgSec3);
    SetImgSec4(Source.ImgSec4);
    SetImgSec5(Source.ImgSec5);
    SetImgRays(Source.ImgRays);
    SetImgRing(Source.ImgRing);
    SetImgGlow(Source.ImgGlow);
    SetImgGlowSec(Source.ImgGlowSec);
  end;
  GlowScaleX := OSWGeometry.Lerp(First.GlowScaleX, Second.GlowScaleX, T);
  GlowScaleY := OSWGeometry.Lerp(First.GlowScaleY, Second.GlowScaleY, T);
  GlowSecScaleX := OSWGeometry.Lerp(First.GlowSecScaleX, Second.GlowSecScaleX, T);
  GlowSecScaleY := OSWGeometry.Lerp(First.GlowSecScaleY, Second.GlowSecScaleY, T);
  RaysScaleX := OSWGeometry.Lerp(First.RaysScaleX, Second.RaysScaleX, T);
  RaysScaleY := OSWGeometry.Lerp(First.RaysScaleY, Second.RaysScaleY, T);
  RingScaleX := OSWGeometry.Lerp(First.RingScaleX, Second.RingScaleX, T);
  RingScaleY := OSWGeometry.Lerp(First.RingScaleY, Second.RingScaleY, T);
  RingMulX := OSWGeometry.Lerp(First.RingMulX, Second.RingMulX, T);
  RingMulY := OSWGeometry.Lerp(First.RingMulY, Second.RingMulY, T);
  SecondariesScaleX := OSWGeometry.Lerp(First.SecondariesScaleX, Second.SecondariesScaleX, T);
  SecondariesScaleY := OSWGeometry.Lerp(First.SecondariesScaleY, Second.SecondariesScaleY, T);
  OffsetX := OSWGeometry.Lerp(First.OffsetX, Second.OffsetX, T);
  OffsetY := OSWGeometry.Lerp(First.OffsetY, Second.OffsetY, T);
  Sec0ScaleX := OSWGeometry.Lerp(First.Sec0ScaleX, Second.Sec0ScaleX, T);
  Sec0ScaleY := OSWGeometry.Lerp(First.Sec0ScaleY, Second.Sec0ScaleY, T);
  Sec0MulX := OSWGeometry.Lerp(First.Sec0MulX, Second.Sec0MulX, T);
  Sec0MulY := OSWGeometry.Lerp(First.Sec0MulY, Second.Sec0MulY, T);
  Sec1ScaleX := OSWGeometry.Lerp(First.Sec1ScaleX, Second.Sec1ScaleX, T);
  Sec1ScaleY := OSWGeometry.Lerp(First.Sec1ScaleY, Second.Sec1ScaleY, T);
  Sec1MulX := OSWGeometry.Lerp(First.Sec1MulX, Second.Sec1MulX, T);
  Sec1MulY := OSWGeometry.Lerp(First.Sec1MulY, Second.Sec1MulY, T);
  Sec2ScaleX := OSWGeometry.Lerp(First.Sec2ScaleX, Second.Sec2ScaleX, T);
  Sec2ScaleY := OSWGeometry.Lerp(First.Sec2ScaleY, Second.Sec2ScaleY, T);
  Sec2MulX := OSWGeometry.Lerp(First.Sec2MulX, Second.Sec2MulX, T);
  Sec2MulY := OSWGeometry.Lerp(First.Sec2MulY, Second.Sec2MulY, T);
  Sec3ScaleX := OSWGeometry.Lerp(First.Sec3ScaleX, Second.Sec3ScaleX, T);
  Sec3ScaleY := OSWGeometry.Lerp(First.Sec3ScaleY, Second.Sec3ScaleY, T);
  Sec3MulX := OSWGeometry.Lerp(First.Sec3MulX, Second.Sec3MulX, T);
  Sec3MulY := OSWGeometry.Lerp(First.Sec3MulY, Second.Sec3MulY, T);
  Sec4ScaleX := OSWGeometry.Lerp(First.Sec4ScaleX, Second.Sec4ScaleX, T);
  Sec4ScaleY := OSWGeometry.Lerp(First.Sec4ScaleY, Second.Sec4ScaleY, T);
  Sec4MulX := OSWGeometry.Lerp(First.Sec4MulX, Second.Sec4MulX, T);
  Sec4MulY := OSWGeometry.Lerp(First.Sec4MulY, Second.Sec4MulY, T);
  Sec5ScaleX := OSWGeometry.Lerp(First.Sec5ScaleX, Second.Sec5ScaleX, T);
  Sec5ScaleY := OSWGeometry.Lerp(First.Sec5ScaleY, Second.Sec5ScaleY, T);
  Sec5MulX := OSWGeometry.Lerp(First.Sec5MulX, Second.Sec5MulX, T);
  Sec5MulY := OSWGeometry.Lerp(First.Sec5MulY, Second.Sec5MulY, T);
  SetVisible(OSWGeometry.Round(OSWGeometry.Lerp(Byte(First.FVisible), Byte(Second.FVisible), T)) = 1);
end;
{ @end $583D7C }

{ @routine $584398 TOSWTextureLensFlare_PrepareTextures }
procedure TOSWTextureLensFlare.PrepareTextures;
begin
  if not ImgSecondaries.Disabled and (ImgSecondaries.Image <> nil) then ImgSecondaries.GetHandle;
  if not ImgSec0.Disabled and (ImgSec0.Image <> nil) then ImgSec0.GetHandle;
  if not ImgSec1.Disabled and (ImgSec1.Image <> nil) then ImgSec1.GetHandle;
  if not ImgSec2.Disabled and (ImgSec2.Image <> nil) then ImgSec2.GetHandle;
  if not ImgSec3.Disabled and (ImgSec3.Image <> nil) then ImgSec3.GetHandle;
  if not ImgSec4.Disabled and (ImgSec4.Image <> nil) then ImgSec4.GetHandle;
  if not ImgSec5.Disabled and (ImgSec5.Image <> nil) then ImgSec5.GetHandle;
  if not ImgRays.Disabled and (ImgRays.Image <> nil) then ImgRays.GetHandle;
  if not ImgRing.Disabled and (ImgRing.Image <> nil) then ImgRing.GetHandle;
  if not ImgGlow.Disabled and (ImgGlow.Image <> nil) then ImgGlow.GetHandle;
  if not ImgGlowSec.Disabled and (ImgGlowSec.Image <> nil) then ImgGlowSec.GetHandle;
end;
{ @end $584398 }

{ @routine $58449C TOSWTextureLensFlare_SetSeed }
procedure TOSWTextureLensFlare.SetSeed(Value: Integer);
begin
  FSeed := Value;
  StructureChanged;
end;
{ @end $58449C }

// @unit-initialization $5844DC
// @unit-finalization $5844AC
initialization
end.
