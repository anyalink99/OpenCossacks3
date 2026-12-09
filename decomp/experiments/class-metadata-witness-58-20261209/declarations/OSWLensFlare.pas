unit OSWLensFlare;

{ Declarations of the native unit OSWLensFlare (unit name from the game RTTI or IDR method names).
  Every own field and published property is evidenced by the game RTTI (FieldTable, PropInfo field
  accessors, enumeration TypeInfo). Methods are outside this description except the published
  accessors that are installed static methods of the game: dep_<VA> boundaries (empty bodies; the
  fifth route binds each to its PropInfo accessor and ledger row). }

interface

uses OSWMisc, OSWTexture, OSWContext, OSWScene;

type
  TOSWFlareGradient = class(TOSWUpdateAbleObject)
  private
    FFromColor: TOSWColor;
    FToColor: TOSWColor;
    procedure dep_0058031C(Value: TOSWColor);
    procedure dep_00580328(Value: TOSWColor);
  published
    property FromColor: TOSWColor read FFromColor write dep_0058031C;
    property ToColor: TOSWColor read FToColor write dep_00580328;
  end;

  { Fifty-eighth route (CLS22, wave 14): GLScene TGLTextureLensFlare in the OSW fork. Own fields A0..18D: the
    published fields (PropInfo field accessors of TypeInfo 0x57F868) and five fields evidenced by installed code of
    the class (names descriptive, as the sibling TOSWLensFlare of the same unit; no name reaches the image). The
    published static writers are boundaries of installed bodies (dep_<VA>). }
  TOSWTextureLensFlare = class(TOSWBaseSceneObject)
  private
    FInterpTime: Integer;               { A0 }
    FSize: Integer;                     { A4 }
    FCurrSize: Single;                  { A8 }
    FNumSecs: Integer;                  { AC }
    FAutoZTest: Boolean;                { B0 }
    FDeltaTime: Double;                 { B8 }
    FImgSecondaries: TOSWTexture;       { C0 }
    FImgSec0: TOSWTexture;              { C4 }
    FImgSec1: TOSWTexture;              { C8 }
    FImgSec2: TOSWTexture;              { CC }
    FImgSec3: TOSWTexture;              { D0 }
    FImgSec4: TOSWTexture;              { D4 }
    FImgSec5: TOSWTexture;              { D8 }
    FImgRays: TOSWTexture;              { DC }
    FImgRing: TOSWTexture;              { E0 }
    FImgGlow: TOSWTexture;              { E4 }
    FImgGlowSec: TOSWTexture;           { E8 }
    FOcclusionQuery: TOSWOcclusionQueryHandle; { EC }
    FSeed: Integer;                     { F0 }
    FGlowScaleX: Single;                { F4 }
    FGlowScaleY: Single;                { F8 }
    FGlowSecScaleX: Single;             { FC }
    FGlowSecScaleY: Single;             { 100 }
    FRaysScaleX: Single;                { 104 }
    FRaysScaleY: Single;                { 108 }
    FRingScaleX: Single;                { 10C }
    FRingScaleY: Single;                { 110 }
    FRingMulX: Single;                  { 114 }
    FRingMulY: Single;                  { 118 }
    FSecondariesScaleX: Single;         { 11C }
    FSecondariesScaleY: Single;         { 120 }
    FOffsetX: Single;                   { 124 }
    FOffsetY: Single;                   { 128 }
    FSec0ScaleX: Single;                { 12C }
    FSec0ScaleY: Single;                { 130 }
    FSec0MulX: Single;                  { 134 }
    FSec0MulY: Single;                  { 138 }
    FSec1ScaleX: Single;                { 13C }
    FSec1ScaleY: Single;                { 140 }
    FSec1MulX: Single;                  { 144 }
    FSec1MulY: Single;                  { 148 }
    FSec2ScaleX: Single;                { 14C }
    FSec2ScaleY: Single;                { 150 }
    FSec2MulX: Single;                  { 154 }
    FSec2MulY: Single;                  { 158 }
    FSec3ScaleX: Single;                { 15C }
    FSec3ScaleY: Single;                { 160 }
    FSec3MulX: Single;                  { 164 }
    FSec3MulY: Single;                  { 168 }
    FSec4ScaleX: Single;                { 16C }
    FSec4ScaleY: Single;                { 170 }
    FSec4MulX: Single;                  { 174 }
    FSec4MulY: Single;                  { 178 }
    FSec5ScaleX: Single;                { 17C }
    FSec5ScaleY: Single;                { 180 }
    FSec5MulX: Single;                  { 184 }
    FSec5MulY: Single;                  { 188 }
    FFlareIsNotOccluded: Boolean;       { 18C }
    FFlareInViewPort: Boolean;          { 18D }
    procedure dep_0058253C(Value: Integer);
    procedure dep_0058449C(Value: Integer);
    procedure dep_00582564(Value: Integer);
    procedure dep_0058257C(Value: Boolean);
    procedure dep_005838E4(Value: TOSWTexture);
    procedure dep_00583900(Value: TOSWTexture);
    procedure dep_0058391C(Value: TOSWTexture);
    procedure dep_00583938(Value: TOSWTexture);
    procedure dep_00583954(Value: TOSWTexture);
    procedure dep_00583970(Value: TOSWTexture);
    procedure dep_0058398C(Value: TOSWTexture);
    procedure dep_005839A8(Value: TOSWTexture);
    procedure dep_005839C4(Value: TOSWTexture);
    procedure dep_005839E0(Value: TOSWTexture);
    procedure dep_005839FC(Value: TOSWTexture);
  published
    property Size: Integer read FSize write dep_0058253C default 50;
    property Seed: Integer read FSeed write dep_0058449C;
    property NumSecs: Integer read FNumSecs write dep_00582564 default 8;
    property AutoZTest: Boolean read FAutoZTest write dep_0058257C default True;
    property ImgGlow: TOSWTexture read FImgGlow write dep_005838E4;
    property ImgGlowSec: TOSWTexture read FImgGlowSec write dep_00583900;
    property ImgRays: TOSWTexture read FImgRays write dep_0058391C;
    property ImgRing: TOSWTexture read FImgRing write dep_00583938;
    property ImgSecondaries: TOSWTexture read FImgSecondaries write dep_00583954;
    property ImgSec0: TOSWTexture read FImgSec0 write dep_00583970;
    property ImgSec1: TOSWTexture read FImgSec1 write dep_0058398C;
    property ImgSec2: TOSWTexture read FImgSec2 write dep_005839A8;
    property ImgSec3: TOSWTexture read FImgSec3 write dep_005839C4;
    property ImgSec4: TOSWTexture read FImgSec4 write dep_005839E0;
    property ImgSec5: TOSWTexture read FImgSec5 write dep_005839FC;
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

procedure TOSWFlareGradient.dep_0058031C(Value: TOSWColor); begin end;
procedure TOSWFlareGradient.dep_00580328(Value: TOSWColor); begin end;
procedure TOSWTextureLensFlare.dep_0058253C(Value: Integer); begin end;
procedure TOSWTextureLensFlare.dep_0058449C(Value: Integer); begin end;
procedure TOSWTextureLensFlare.dep_00582564(Value: Integer); begin end;
procedure TOSWTextureLensFlare.dep_0058257C(Value: Boolean); begin end;
procedure TOSWTextureLensFlare.dep_005838E4(Value: TOSWTexture); begin end;
procedure TOSWTextureLensFlare.dep_00583900(Value: TOSWTexture); begin end;
procedure TOSWTextureLensFlare.dep_0058391C(Value: TOSWTexture); begin end;
procedure TOSWTextureLensFlare.dep_00583938(Value: TOSWTexture); begin end;
procedure TOSWTextureLensFlare.dep_00583954(Value: TOSWTexture); begin end;
procedure TOSWTextureLensFlare.dep_00583970(Value: TOSWTexture); begin end;
procedure TOSWTextureLensFlare.dep_0058398C(Value: TOSWTexture); begin end;
procedure TOSWTextureLensFlare.dep_005839A8(Value: TOSWTexture); begin end;
procedure TOSWTextureLensFlare.dep_005839C4(Value: TOSWTexture); begin end;
procedure TOSWTextureLensFlare.dep_005839E0(Value: TOSWTexture); begin end;
procedure TOSWTextureLensFlare.dep_005839FC(Value: TOSWTexture); begin end;

end.
