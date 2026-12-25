unit OSWLensFlare;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWVectorTypes, OSWContext, OSWMisc, OSWSerializer, OSWTexture, OSWScene;

type
  TOSWFlareGradient = class;
  TOSWLensFlare = class;
  TOSWTextureLensFlare = class;
  TFlareElement = (feGlow, feRing, feStreaks, feRays, feSecondaries);
  TFlareElements = set of TFlareElement;

  { InstanceSize 32 }
  TOSWFlareGradient = class(TOSWUpdateAbleObject)
  public
    FFromColor: TOSWColor; // +18
    FToColor: TOSWColor; // +1C
    constructor Create(AOwner: TPersistent); override; // @00594D88
    constructor CreateInitialized(AOwner: TPersistent; const AFromColor, AToColor: TVector); // @00594DE0
    destructor Destroy; override; // @00594E38
    procedure Assign(Source: TPersistent); override; // @00594E70
    procedure Lerp(AFlareGradient, AFlareGradient2: TOSWFlareGradient; Value: Single); // @00594EA4
    function LoadFromStruct(Parser: TOSWParserStruct): Boolean; // @00594F00
    function SaveToStruct(Node: TOSWParserStruct): Boolean;
    procedure SetFromColor(Value: TOSWColor); // @0059501C
    procedure SetToColor(Value: TOSWColor); // @00595028
    property FromColor: TOSWColor read FFromColor write SetFromColor;
    property ToColor: TOSWColor read FToColor write SetToColor;
  end;

  { InstanceSize 296 }
  TOSWLensFlare = class(TOSWBaseSceneObject)
  public
    FSize: Integer; // +A0
    FDeltaTime: Single; // +A4
    FCurrSize: Single; // +A8
    FSeed: Integer; // +AC
    FSqueeze: Single; // +B0
    FNumStreaks: Integer; // +B4
    FStreakWidth: Single; // +B8
    FStreakAngle: Single; // +BC
    FNumSecs: Integer; // +C0
    FResolution: Integer; // +C4
    FAutoZTest: Boolean; // +C8
    FElements: TFlareElements; // +C9
    FSin20Res: array of Single; // +CC
    FCos20Res: array of Single; // +D0
    FSinRes: array of Single; // +D4
    FCosRes: array of Single; // +D8
    FTexRays: TOSWTextureHandle; // +DC
    FFlareIsNotOccluded: Boolean; // +E0
    FOcclusionQuery: TOSWOcclusionQueryHandle; // +E4
    FGlowGradient: TOSWFlareGradient; // +E8
    FRingGradient: TOSWFlareGradient; // +EC
    FStreaksGradient: TOSWFlareGradient; // +F0
    FRaysGradient: TOSWFlareGradient; // +F4
    FSecondariesGradient: TOSWFlareGradient; // +F8
    FDynamic: Boolean; // +FC
    FPreRenderPoint: TOSWRenderPoint; // +100
    FFlareOnScreen: Boolean; // +104
    FSavedLineWidth: Single; // +108
    SavedColor: TVector; // +10C
    FSavedDepthFunc: Byte; // +11C
    FSavedBlendSrc: Byte; // +11D
    FSavedBlendDst: Byte; // +11E
    FSavedState8: Boolean; // +11F
    FSavedState5: Boolean; // +120
    FSavedState7: Boolean; // +121
    FSavedState9: Boolean; // +122
    FSavedState3: Boolean; // +123
    FSavedState4: Boolean; // +124
    FSavedDepthWriteMask: Byte; // +125
    FSavedState2: Boolean; // +126
    procedure SetPosition(Value: TOSWCoordinates); // @004DDABC
    procedure SetObjectsSorting(Value: TOSWObjectsSorting); // @004DDB30
    procedure SetBehaviours(Value: TOSWBehaviours); // @004DDB48
    function GetBehaviours: TOSWBehaviours; // @004DDB60
    procedure SetEffects(Value: TOSWObjectEffects); // @004DDB94
    function GetEffects: TOSWObjectEffects; // @004DDBAC
    constructor Create(AOwner: TComponent); override; // @00595034
    destructor Destroy; override; // @00595284
    procedure Assign(Source: TPersistent); override; // @00595300
    procedure Lerp(ALensFlare, ALensFlare2: TOSWLensFlare; Value: Single); // @005953FC
    procedure Notification(AComponent: TComponent; Operation: TOperation); override; // @00595714
    procedure SetupRenderingOptions(const Value: TRenderContextInfo); // @00595744
    procedure RestoreRenderingOptions(const AValue: TRenderContextInfo); // @0059587C
    procedure RenderRays(const AValue: TRenderContextInfo; Value: Single); // @00595940
    procedure RenderStreaks(const AValue: TRenderContextInfo); // @00595A18
    procedure RenderRing(const AValue: TRenderContextInfo); // @00595B18
    function LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean;
    function SaveToStruct(AParserStruct: TOSWParserStruct): Boolean;
    procedure RenderSecondaries(const AValue: TRenderContextInfo; const V: TAffineVector); // @00595D80
    procedure BuildListSec(var rci: TRenderContextInfo); // @00595EEC
    procedure BuildList(var rci: TRenderContextInfo); override; // @0059647C
    procedure DoProgress(const ProgressTime: TProgressTimes); override; // @0059692C
    procedure PreRender(ASceneBuffer: TOSWSceneBuffer; var AValue: TRenderContextInfo); // @00596948
    procedure SetGlowGradient(Value: TOSWFlareGradient); // @00596C44
    procedure SetRingGradient(Value: TOSWFlareGradient); // @00596C60
    procedure SetStreaksGradient(Value: TOSWFlareGradient); // @00596C7C
    procedure SetRaysGradient(Value: TOSWFlareGradient); // @00596C98
    procedure SetSecondariesGradient(Value: TOSWFlareGradient); // @00596CB4
    procedure SetSize(Value: Integer); // @00596CD0
    procedure SetSeed(Value: Integer); // @00596CE0
    procedure SetSqueeze(Value: Single); // @00596CF0
    function StoreSqueeze: Boolean;
    procedure SetNumStreaks(Value: Integer); // @00596D24
    procedure SetStreakWidth(Value: Single); // @00596D34
    function StoreStreakWidth: Boolean;
    procedure SetStreakAngle(Value: Single); // @00596D68
    procedure SetNumSecs(Value: Integer); // @00596D80
    procedure SetResolution(Value: Integer); // @00596D90
    procedure SetAutoZTest(Value: Boolean); // @00596E9C
    procedure SetElements(Value: TFlareElements); // @00596EB4
    procedure SetDynamic(Value: Boolean);
    procedure SetPreRenderPoint(Value: TOSWRenderPoint); // @00596EDC
    procedure PreRenderEvent(AObject: TObject; var AValue: TRenderContextInfo); // @00596F1C
    procedure PreRenderPointFreed(Sender: TObject);
    property GlowGradient: TOSWFlareGradient read FGlowGradient write SetGlowGradient;
    property RingGradient: TOSWFlareGradient read FRingGradient write SetRingGradient;
    property StreaksGradient: TOSWFlareGradient read FStreaksGradient write SetStreaksGradient;
    property RaysGradient: TOSWFlareGradient read FRaysGradient write SetRaysGradient;
    property SecondariesGradient: TOSWFlareGradient read FSecondariesGradient write SetSecondariesGradient;
    property Size: Integer read FSize write SetSize;
    property Seed: Integer read FSeed write SetSeed;
    property Squeeze: Single read FSqueeze write SetSqueeze;
    property NumStreaks: Integer read FNumStreaks write SetNumStreaks;
    property StreakWidth: Single read FStreakWidth write SetStreakWidth;
    property StreakAngle: Single read FStreakAngle write SetStreakAngle;
    property NumSecs: Integer read FNumSecs write SetNumSecs;
    property Resolution: Integer read FResolution write SetResolution;
    property AutoZTest: Boolean read FAutoZTest write SetAutoZTest;
    property FlareIsNotOccluded: Boolean read FFlareIsNotOccluded write FFlareIsNotOccluded;
    property Elements: TFlareElements read FElements write SetElements;
    property Dynamic: Boolean read FDynamic write FDynamic;
    property PreRenderPoint: TOSWRenderPoint read FPreRenderPoint write SetPreRenderPoint;
    property CurrSize: Single read FCurrSize write FCurrSize; // ?
    property DeltaTime: Single read FDeltaTime write FDeltaTime; // ?
    property FlareInstantaneousSize: Single read FCurrSize write FCurrSize;
    property FlareOnScreen: Boolean read FFlareOnScreen write FFlareOnScreen; // ?
    property OcclusionQuery: TOSWOcclusionQueryHandle read FOcclusionQuery write FOcclusionQuery; // ?
    property SavedBlendDst: Byte read FSavedBlendDst write FSavedBlendDst; // ?
    property SavedBlendSrc: Byte read FSavedBlendSrc write FSavedBlendSrc; // ?
    property SavedDepthFunc: Byte read FSavedDepthFunc write FSavedDepthFunc; // ?
    property SavedDepthWriteMask: Byte read FSavedDepthWriteMask write FSavedDepthWriteMask; // ?
    property SavedLineWidth: Single read FSavedLineWidth write FSavedLineWidth; // ?
    property SavedState2: Boolean read FSavedState2 write FSavedState2; // ?
    property SavedState3: Boolean read FSavedState3 write FSavedState3; // ?
    property SavedState4: Boolean read FSavedState4 write FSavedState4; // ?
    property SavedState5: Boolean read FSavedState5 write FSavedState5; // ?
    property SavedState7: Boolean read FSavedState7 write FSavedState7; // ?
    property SavedState8: Boolean read FSavedState8 write FSavedState8; // ?
    property SavedState9: Boolean read FSavedState9 write FSavedState9; // ?
    property TexRays: TOSWTextureHandle read FTexRays write FTexRays; // ?
    property upRenderingOptions: TRenderContextInfo write SetupRenderingOptions; // ?
  end;

  { InstanceSize 400 }
  TOSWTextureLensFlare = class(TOSWBaseSceneObject)
  public
    FInterpTime: Integer; // +A0
    FSize: Integer; // +A4
    FCurrSize: Single; // +A8
    FNumSecs: Integer; // +AC
    FAutoZTest: Boolean; // +B0
    FDeltaTime: Double; // +B8
    FImgSecondaries: TOSWTexture; // +C0
    FImgSec0: TOSWTexture; // +C4
    FImgSec1: TOSWTexture; // +C8
    FImgSec2: TOSWTexture; // +CC
    FImgSec3: TOSWTexture; // +D0
    FImgSec4: TOSWTexture; // +D4
    FImgSec5: TOSWTexture; // +D8
    FImgRays: TOSWTexture; // +DC
    FImgRing: TOSWTexture; // +E0
    FImgGlow: TOSWTexture; // +E4
    FImgGlowSec: TOSWTexture; // +E8
    FOcclusionQuery: TOSWOcclusionQueryHandle; // +EC
    FSeed: Integer; // +F0
    FGlowScaleX: Single; // +F4
    FGlowScaleY: Single; // +F8
    FGlowSecScaleX: Single; // +FC
    FGlowSecScaleY: Single; // +100
    FRaysScaleX: Single; // +104
    FRaysScaleY: Single; // +108
    FRingScaleX: Single; // +10C
    FRingScaleY: Single; // +110
    FRingMulX: Single; // +114
    FRingMulY: Single; // +118
    FSecondariesScaleX: Single; // +11C
    FSecondariesScaleY: Single; // +120
    FOffsetX: Single; // +124
    FOffsetY: Single; // +128
    FSec0ScaleX: Single; // +12C
    FSec0ScaleY: Single; // +130
    FSec0MulX: Single; // +134
    FSec0MulY: Single; // +138
    FSec1ScaleX: Single; // +13C
    FSec1ScaleY: Single; // +140
    FSec1MulX: Single; // +144
    FSec1MulY: Single; // +148
    FSec2ScaleX: Single; // +14C
    FSec2ScaleY: Single; // +150
    FSec2MulX: Single; // +154
    FSec2MulY: Single; // +158
    FSec3ScaleX: Single; // +15C
    FSec3ScaleY: Single; // +160
    FSec3MulX: Single; // +164
    FSec3MulY: Single; // +168
    FSec4ScaleX: Single; // +16C
    FSec4ScaleY: Single; // +170
    FSec4MulX: Single; // +174
    FSec4MulY: Single; // +178
    FSec5ScaleX: Single; // +17C
    FSec5ScaleY: Single; // +180
    FSec5MulX: Single; // +184
    FSec5MulY: Single; // +188
    FFlareIsNotOccluded: Boolean; // +18C
    FFlareOnScreen: Boolean; // +18D
    procedure SetPosition(Value: TOSWCoordinates); // @004DDABC
    procedure SetObjectsSorting(Value: TOSWObjectsSorting); // @004DDB30
    procedure SetBehaviours(Value: TOSWBehaviours); // @004DDB48
    function GetBehaviours: TOSWBehaviours; // @004DDB60
    procedure SetEffects(Value: TOSWObjectEffects); // @004DDB94
    function GetEffects: TOSWObjectEffects; // @004DDBAC
    constructor Create(AOwner: TComponent); override; // @00596F4C
    procedure SetSize(Value: Integer); // @0059723C
    procedure SetNumSecs(Value: Integer); // @00597264
    procedure SetAutoZTest(Value: Boolean); // @0059727C
    procedure BuildListSec(var rci: TRenderContextInfo); // @00597614
    procedure BuildList(var rci: TRenderContextInfo); override; // @005981C4
    procedure DoProgress(const ProgressTime: TProgressTimes); override; // @005985CC
    procedure SetImgGlow(Value: TOSWTexture); // @005985E4
    procedure SetImgGlowSec(Value: TOSWTexture); // @00598600
    procedure SetImgRays(Value: TOSWTexture); // @0059861C
    procedure SetImgRing(Value: TOSWTexture); // @00598638
    procedure SetImgSecondaries(Value: TOSWTexture); // @00598654
    procedure SetImgSec0(Value: TOSWTexture); // @00598670
    procedure SetImgSec1(Value: TOSWTexture); // @0059868C
    procedure SetImgSec2(Value: TOSWTexture); // @005986A8
    procedure SetImgSec3(Value: TOSWTexture); // @005986C4
    procedure SetImgSec4(Value: TOSWTexture); // @005986E0
    procedure SetImgSec5(Value: TOSWTexture); // @005986FC
    destructor Destroy; override; // @00598718
    procedure Assign(Source: TPersistent); override; // @005987C4
    procedure PrepareTextures; // @00599098
    procedure SetSeed(Value: Integer); // @0059919C
    property Size: Integer read FSize write SetSize;
    property Seed: Integer read FSeed write SetSeed;
    property NumSecs: Integer read FNumSecs write SetNumSecs;
    property AutoZTest: Boolean read FAutoZTest write SetAutoZTest;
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
    property CurrSize: Single read FCurrSize write FCurrSize; // ?
    property DeltaTime: Double read FDeltaTime write FDeltaTime; // ?
    property FlareIsNotOccluded: Boolean read FFlareIsNotOccluded write FFlareIsNotOccluded; // ?
    property FlareOnScreen: Boolean read FFlareOnScreen write FFlareOnScreen; // ?
    property OcclusionQuery: TOSWOcclusionQueryHandle read FOcclusionQuery write FOcclusionQuery; // ?
  end;


implementation

constructor TOSWFlareGradient.Create(AOwner: TPersistent); {@00594D88}
begin
end;

constructor TOSWFlareGradient.CreateInitialized(AOwner: TPersistent; const AFromColor, AToColor: TVector); {@00594DE0}
begin
end;

destructor TOSWFlareGradient.Destroy; {@00594E38}
begin
end;

procedure TOSWFlareGradient.Assign(Source: TPersistent); {@00594E70}
begin
end;

procedure TOSWFlareGradient.Lerp(AFlareGradient, AFlareGradient2: TOSWFlareGradient; Value: Single); {@00594EA4}
begin
end;

function TOSWFlareGradient.LoadFromStruct(Parser: TOSWParserStruct): Boolean; {@00594F00}
begin
end;

function TOSWFlareGradient.SaveToStruct(Node: TOSWParserStruct): Boolean;
var
  Color: TVector;
begin
  Result := False;
  if Node <> nil then
  begin
    Color := FFromColor.Color;
    Node.DoAsColor(Color, 'fromcolor', 4);
    Color := FToColor.Color;
    Node.DoAsColor(Color, 'tocolor', 4);
    Result := True;
  end;
end;

procedure TOSWFlareGradient.SetFromColor(Value: TOSWColor); {@0059501C}
begin
end;

procedure TOSWFlareGradient.SetToColor(Value: TOSWColor); {@00595028}
begin
end;

procedure TOSWLensFlare.SetPosition(Value: TOSWCoordinates); {@004DDABC}
begin
end;

procedure TOSWLensFlare.SetObjectsSorting(Value: TOSWObjectsSorting); {@004DDB30}
begin
end;

procedure TOSWLensFlare.SetBehaviours(Value: TOSWBehaviours); {@004DDB48}
begin
end;

function TOSWLensFlare.GetBehaviours: TOSWBehaviours; {@004DDB60}
begin
end;

procedure TOSWLensFlare.SetEffects(Value: TOSWObjectEffects); {@004DDB94}
begin
end;

function TOSWLensFlare.GetEffects: TOSWObjectEffects; {@004DDBAC}
begin
end;

constructor TOSWLensFlare.Create(AOwner: TComponent); {@00595034}
begin
end;

destructor TOSWLensFlare.Destroy; {@00595284}
begin
end;

procedure TOSWLensFlare.Assign(Source: TPersistent); {@00595300}
begin
end;

procedure TOSWLensFlare.Lerp(ALensFlare, ALensFlare2: TOSWLensFlare; Value: Single); {@005953FC}
begin
end;

procedure TOSWLensFlare.Notification(AComponent: TComponent; Operation: TOperation); {@00595714}
begin
end;

procedure TOSWLensFlare.SetupRenderingOptions(const Value: TRenderContextInfo); {@00595744}
begin
end;

procedure TOSWLensFlare.RestoreRenderingOptions(const AValue: TRenderContextInfo); {@0059587C}
begin
end;

procedure TOSWLensFlare.RenderRays(const AValue: TRenderContextInfo; Value: Single); {@00595940}
begin
end;

procedure TOSWLensFlare.RenderStreaks(const AValue: TRenderContextInfo); {@00595A18}
begin
end;

procedure TOSWLensFlare.RenderRing(const AValue: TRenderContextInfo); {@00595B18}
begin
end;

function TOSWLensFlare.LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean;
begin
end;

function TOSWLensFlare.SaveToStruct(AParserStruct: TOSWParserStruct): Boolean;
begin
end;

procedure TOSWLensFlare.RenderSecondaries(const AValue: TRenderContextInfo; const V: TAffineVector); {@00595D80}
begin
end;

procedure TOSWLensFlare.BuildListSec(var rci: TRenderContextInfo); {@00595EEC}
begin
end;

procedure TOSWLensFlare.BuildList(var rci: TRenderContextInfo); {@0059647C}
begin
end;

procedure TOSWLensFlare.DoProgress(const ProgressTime: TProgressTimes); {@0059692C}
begin
end;

procedure TOSWLensFlare.PreRender(ASceneBuffer: TOSWSceneBuffer; var AValue: TRenderContextInfo); {@00596948}
begin
end;

procedure TOSWLensFlare.SetGlowGradient(Value: TOSWFlareGradient); {@00596C44}
begin
end;

procedure TOSWLensFlare.SetRingGradient(Value: TOSWFlareGradient); {@00596C60}
begin
end;

procedure TOSWLensFlare.SetStreaksGradient(Value: TOSWFlareGradient); {@00596C7C}
begin
end;

procedure TOSWLensFlare.SetRaysGradient(Value: TOSWFlareGradient); {@00596C98}
begin
end;

procedure TOSWLensFlare.SetSecondariesGradient(Value: TOSWFlareGradient); {@00596CB4}
begin
end;

procedure TOSWLensFlare.SetSize(Value: Integer); {@00596CD0}
begin
end;

procedure TOSWLensFlare.SetSeed(Value: Integer); {@00596CE0}
begin
end;

procedure TOSWLensFlare.SetSqueeze(Value: Single); {@00596CF0}
begin
end;

function TOSWLensFlare.StoreSqueeze: Boolean;
begin
end;

procedure TOSWLensFlare.SetNumStreaks(Value: Integer); {@00596D24}
begin
end;

procedure TOSWLensFlare.SetStreakWidth(Value: Single); {@00596D34}
begin
end;

function TOSWLensFlare.StoreStreakWidth: Boolean;
begin
end;

procedure TOSWLensFlare.SetStreakAngle(Value: Single); {@00596D68}
begin
end;

procedure TOSWLensFlare.SetNumSecs(Value: Integer); {@00596D80}
begin
end;

procedure TOSWLensFlare.SetResolution(Value: Integer); {@00596D90}
begin
end;

procedure TOSWLensFlare.SetAutoZTest(Value: Boolean); {@00596E9C}
begin
end;

procedure TOSWLensFlare.SetElements(Value: TFlareElements); {@00596EB4}
begin
end;

procedure TOSWLensFlare.SetDynamic(Value: Boolean);
begin
end;

procedure TOSWLensFlare.SetPreRenderPoint(Value: TOSWRenderPoint); {@00596EDC}
begin
end;

procedure TOSWLensFlare.PreRenderEvent(AObject: TObject; var AValue: TRenderContextInfo); {@00596F1C}
begin
end;

procedure TOSWLensFlare.PreRenderPointFreed(Sender: TObject);
begin
end;

procedure TOSWTextureLensFlare.SetPosition(Value: TOSWCoordinates); {@004DDABC}
begin
end;

procedure TOSWTextureLensFlare.SetObjectsSorting(Value: TOSWObjectsSorting); {@004DDB30}
begin
end;

procedure TOSWTextureLensFlare.SetBehaviours(Value: TOSWBehaviours); {@004DDB48}
begin
end;

function TOSWTextureLensFlare.GetBehaviours: TOSWBehaviours; {@004DDB60}
begin
end;

procedure TOSWTextureLensFlare.SetEffects(Value: TOSWObjectEffects); {@004DDB94}
begin
end;

function TOSWTextureLensFlare.GetEffects: TOSWObjectEffects; {@004DDBAC}
begin
end;

constructor TOSWTextureLensFlare.Create(AOwner: TComponent); {@00596F4C}
begin
end;

procedure TOSWTextureLensFlare.SetSize(Value: Integer); {@0059723C}
begin
end;

procedure TOSWTextureLensFlare.SetNumSecs(Value: Integer); {@00597264}
begin
end;

procedure TOSWTextureLensFlare.SetAutoZTest(Value: Boolean); {@0059727C}
begin
end;

procedure TOSWTextureLensFlare.BuildListSec(var rci: TRenderContextInfo); {@00597614}
begin
end;

procedure TOSWTextureLensFlare.BuildList(var rci: TRenderContextInfo); {@005981C4}
begin
end;

procedure TOSWTextureLensFlare.DoProgress(const ProgressTime: TProgressTimes); {@005985CC}
begin
end;

procedure TOSWTextureLensFlare.SetImgGlow(Value: TOSWTexture); {@005985E4}
begin
end;

procedure TOSWTextureLensFlare.SetImgGlowSec(Value: TOSWTexture); {@00598600}
begin
end;

procedure TOSWTextureLensFlare.SetImgRays(Value: TOSWTexture); {@0059861C}
begin
end;

procedure TOSWTextureLensFlare.SetImgRing(Value: TOSWTexture); {@00598638}
begin
end;

procedure TOSWTextureLensFlare.SetImgSecondaries(Value: TOSWTexture); {@00598654}
begin
end;

procedure TOSWTextureLensFlare.SetImgSec0(Value: TOSWTexture); {@00598670}
begin
end;

procedure TOSWTextureLensFlare.SetImgSec1(Value: TOSWTexture); {@0059868C}
begin
end;

procedure TOSWTextureLensFlare.SetImgSec2(Value: TOSWTexture); {@005986A8}
begin
end;

procedure TOSWTextureLensFlare.SetImgSec3(Value: TOSWTexture); {@005986C4}
begin
end;

procedure TOSWTextureLensFlare.SetImgSec4(Value: TOSWTexture); {@005986E0}
begin
end;

procedure TOSWTextureLensFlare.SetImgSec5(Value: TOSWTexture); {@005986FC}
begin
end;

destructor TOSWTextureLensFlare.Destroy; {@00598718}
begin
end;

procedure TOSWTextureLensFlare.Assign(Source: TPersistent); {@005987C4}
begin
end;

procedure TOSWTextureLensFlare.PrepareTextures; {@00599098}
begin
end;

procedure TOSWTextureLensFlare.SetSeed(Value: Integer); {@0059919C}
begin
end;

end.
