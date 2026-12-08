unit OSWLensFlare;

{ Source revision of GB00582090 (game-template-bodies-131-20261123): TOSWLensFlare.SetResolution in the real unit
  OSWLensFlare, the OSW fork of GLScene's GLLensFlare. The unit's types in their native order: the flare element
  enumeration (TypeInfo 0x57F0BC) and its set, the flare gradient TOSWFlareGradient (VMT 0x57F180, size 0x20, parent
  TOSWUpdateAbleObject) and the flare TOSWLensFlare (VMT 0x57F2BC, size 0x128, parent TOSWBaseSceneObject; InitTable
  0x57F36C: the sine/cosine tables at CC/D0 of type `.3` and D4/D8 of type `.4`). Delphi 7 numbers a unit's anonymous
  types in declaration order, every class declaration takes one number before its fields: TOSWFlareGradient `.1`,
  TOSWLensFlare `.2`, GLScene's `FSin20Res, FCos20Res: array of Single` `.3` (0x57F220) and
  `FSinRes, FCosRes: array of Single` `.4` (0x57F248), which this body sizes. TOSWTextureLensFlare (VMT 0x57F79C)
  follows and is outside this description.

  Layout of TOSWLensFlare: GLScene TGLLensFlare's fields at A0..100 with the fork's types (published properties of
  TypeInfo 0x57F3A8 read these offsets directly: Size A0, Seed AC, Squeeze B0, NumStreaks B4, StreakWidth B8,
  StreakAngle BC, NumSecs C0, Resolution C4, AutoZTest C8, Elements C9, FlareIsNotOccluded E0, the five gradients
  E8..F8, Dynamic FC, PreRenderPoint 100; the constructor 0x580334 sets the GLScene defaults; DoProgress/BuildList
  0x58177C/0x5811F0 use FDeltaTime A4 and FCurrSize A8; the renderer reads FTexRays DC and FOcclusionQuery E4).
  The fork adds, after FPreRenderPoint:
    104 FFlareInViewPort: GLScene BuildList's local flareInViewPort, kept as a field (BuildList 0x581352/0x58135B
        sets it, 0x581369/0x5817A4/0x5817CF/0x58185E test it);
    108..126 the rendering state that SetupRenderingOptions 0x580A44 saves from the context's state cache and
        RestoreRenderingOptions 0x580B7C restores (GLScene pushes it with glPushAttrib instead): the line width
        (Single, restored through the cache's line-width setter 0x88FBC0), the current color (glGetFloatv
        GL_CURRENT_COLOR 0x0B00 / glColor4fv), the depth function and the blend source/destination factors (the
        cache's bytes +0x115/+0x131/+0x133, restored through 0x88FB14 and the blend-function setter 0x88FB78, which
        SetupRenderingOptions calls with bfSrcAlpha, bfOne), and the flags of the states lighting, depth test, fog,
        line smooth, color material, cull face (state bits 8, 5, 7, 9, 3, 4; restored by state index through
        0x88F0E0), the depth write mask (+0x114, 0x88FAF8) and blend (state 2).
  Field names of the fork's additions are invented (they do not reach the image). Classes of units not declared here
  are typed with their nearest declarable ancestor (owner decision B2): the gradients' TOSWColor and the colors as
  TOSWUpdateAbleObject, the texture and occlusion-query handles (OSWContext) as TObject, the render point
  TOSWRenderPoint (OSWScene) as TOSWBaseSceneObject in v1; v2 types it with its real class (a type stub of the
  companion OSWScene). The depth and blend function enumerations belong to the fork's
  state-cache unit (IDR _Unit104, no established name, no TypeInfo); they are declared here with GLScene's names
  (GLState TDepthFunction/TBlendFunction), their order evidenced by the cache's GL constant table 0x8FB18C and the
  setup call above.

  Source revision v2 (CLS21, wave 14; COORDINATOR 2026-12-09): the published section of TypeInfo 0x57F3A8 in its
  native order (24 properties: the five gradients, Size, Seed, Squeeze, NumStreaks, StreakWidth, StreakAngle, NumSecs,
  Resolution, AutoZTest, FlareIsNotOccluded, Elements, Dynamic, PreRenderPoint, then the republished ObjectsSorting,
  Position, Visible, OnProgress, Behaviours, Effects), with the native defaults and stored specifiers. The readers and
  the FlareIsNotOccluded/Dynamic writers are the fields; the other writers and the two stored functions are boundaries
  of installed bodies (dep_<VA>, GLScene names in the comments: 0x581F44..0x581FB4, 0x581FD0, 0x581FE0, 0x581FF0,
  0x582008, 0x582024, 0x582034, 0x58204C, 0x582068, 0x582080, 0x58219C, 0x5821B4, 0x5821DC); Resolution is written by
  this layer's own body SetResolution (0x582090).

  PrepareSinCosCache (0x4A665C, IDR _Unit87) stays the round's `dep_<VA>` boundary; StructureChanged is the virtual
  slot 40 (VMT+0xA0) of the declared TOSWBaseSceneObject (OSWScene, owner decision V2). }

interface

uses
  OSWVectorTypes, OSWMisc, OSWScene;

type
  TFlareElement = (feGlow, feRing, feStreaks, feRays, feSecondaries);
  TFlareElements = set of TFlareElement;

  TDepthFunction = (cfNever, cfAlways, cfLess, cfLEqual, cfEqual, cfGreater, cfNotEqual, cfGEqual);
  TBlendFunction = (bfZero, bfOne, bfSrcColor, bfOneMinusSrcColor, bfDstColor, bfOneMinusDstColor, bfSrcAlpha,
    bfOneMinusSrcAlpha, bfDstAlpha, bfOneMinusDstAlpha);

  TOSWFlareGradient = class(TOSWUpdateAbleObject)
  private
    FFromColor: TOSWUpdateAbleObject;        { 18 }
    FToColor: TOSWUpdateAbleObject;          { 1C }
  end;

  TOSWLensFlare = class(TOSWBaseSceneObject)
  private
    FSize: Integer;                          { A0 }
    FDeltaTime: Single;                      { A4 }
    FCurrSize: Single;                       { A8 }
    FSeed: Integer;                          { AC }
    FSqueeze: Single;                        { B0 }
    FNumStreaks: Integer;                    { B4 }
    FStreakWidth, FStreakAngle: Single;      { B8 }
    FNumSecs: Integer;                       { C0 }
    FResolution: Integer;                    { C4 }
    FAutoZTest: Boolean;                     { C8 }
    FElements: TFlareElements;               { C9 }
    FSin20Res, FCos20Res: array of Single;   { CC }
    FSinRes, FCosRes: array of Single;       { D4 }
    FTexRays: TObject;                       { DC }
    FFlareIsNotOccluded: Boolean;            { E0 }
    FOcclusionQuery: TObject;                { E4 }
    FGlowGradient: TOSWFlareGradient;        { E8 }
    FRingGradient: TOSWFlareGradient;        { EC }
    FStreaksGradient: TOSWFlareGradient;     { F0 }
    FRaysGradient: TOSWFlareGradient;        { F4 }
    FSecondariesGradient: TOSWFlareGradient; { F8 }
    FDynamic: Boolean;                       { FC }
    FPreRenderPoint: TOSWRenderPoint;        { 100 }
    FFlareInViewPort: Boolean;               { 104 }
    FSavedLineWidth: Single;                 { 108 }
    FSavedColor: TVector;                    { 10C }
    FSavedDepthFunc: TDepthFunction;         { 11C }
    FSavedBlendSrc, FSavedBlendDst: TBlendFunction; { 11D }
    FSavedLighting: Boolean;                 { 11F }
    FSavedDepthTest: Boolean;                { 120 }
    FSavedFog: Boolean;                      { 121 }
    FSavedLineSmooth: Boolean;               { 122 }
    FSavedColorMaterial: Boolean;            { 123 }
    FSavedCullFace: Boolean;                 { 124 }
    FSavedDepthMask: Boolean;                { 125 }
    FSavedBlend: Boolean;                    { 126 }
    { v2: the method accessors of the published section, boundaries of the installed bodies (dep_<VA>) }
    procedure dep_00581F44(Value: TOSWFlareGradient);  { SetGlowGradient }
    procedure dep_00581F60(Value: TOSWFlareGradient);  { SetRingGradient }
    procedure dep_00581F7C(Value: TOSWFlareGradient);  { SetStreaksGradient }
    procedure dep_00581F98(Value: TOSWFlareGradient);  { SetRaysGradient }
    procedure dep_00581FB4(Value: TOSWFlareGradient);  { SetSecondariesGradient }
    procedure dep_00581FD0(Value: Integer);            { SetSize }
    procedure dep_00581FE0(Value: Integer);            { SetSeed }
    procedure dep_00581FF0(Value: Single);             { SetSqueeze }
    function dep_00582008: Boolean;                    { StoreSqueeze }
    procedure dep_00582024(Value: Integer);            { SetNumStreaks }
    procedure dep_00582034(Value: Single);             { SetStreakWidth }
    function dep_0058204C: Boolean;                    { StoreStreakWidth }
    procedure dep_00582068(Value: Single);             { SetStreakAngle }
    procedure dep_00582080(Value: Integer);            { SetNumSecs }
    procedure dep_0058219C(Value: Boolean);            { SetAutoZTest }
    procedure dep_005821B4(Value: TFlareElements);     { SetElements }
    procedure dep_005821DC(Value: TOSWRenderPoint);    { SetPreRenderPoint }
  public
    procedure SetResolution(aValue: Integer);
  published
    property GlowGradient: TOSWFlareGradient read FGlowGradient write dep_00581F44;
    property RingGradient: TOSWFlareGradient read FRingGradient write dep_00581F60;
    property StreaksGradient: TOSWFlareGradient read FStreaksGradient write dep_00581F7C;
    property RaysGradient: TOSWFlareGradient read FRaysGradient write dep_00581F98;
    property SecondariesGradient: TOSWFlareGradient read FSecondariesGradient write dep_00581FB4;
    property Size: Integer read FSize write dep_00581FD0 default 50;
    property Seed: Integer read FSeed write dep_00581FE0;
    property Squeeze: Single read FSqueeze write dep_00581FF0 stored dep_00582008;
    property NumStreaks: Integer read FNumStreaks write dep_00582024 default 4;
    property StreakWidth: Single read FStreakWidth write dep_00582034 stored dep_0058204C;
    property StreakAngle: Single read FStreakAngle write dep_00582068;
    property NumSecs: Integer read FNumSecs write dep_00582080 default 8;
    property Resolution: Integer read FResolution write SetResolution default 64;
    property AutoZTest: Boolean read FAutoZTest write dep_0058219C default True;
    property FlareIsNotOccluded: Boolean read FFlareIsNotOccluded write FFlareIsNotOccluded;
    property Elements: TFlareElements read FElements write dep_005821B4 default [feGlow, feRing, feStreaks, feRays, feSecondaries];
    property Dynamic: Boolean read FDynamic write FDynamic default True;
    property PreRenderPoint: TOSWRenderPoint read FPreRenderPoint write dep_005821DC;
    property ObjectsSorting;
    property Position;
    property Visible;
    property OnProgress;
    property Behaviours;
    property Effects;
  end;

procedure dep_004A665C(var s, c: array of Single; startAngle, stopAngle: Single);   { PrepareSinCosCache }

implementation

procedure dep_004A665C(var s, c: array of Single; startAngle, stopAngle: Single);
begin
end;

procedure TOSWLensFlare.dep_00581F44(Value: TOSWFlareGradient); begin end;
procedure TOSWLensFlare.dep_00581F60(Value: TOSWFlareGradient); begin end;
procedure TOSWLensFlare.dep_00581F7C(Value: TOSWFlareGradient); begin end;
procedure TOSWLensFlare.dep_00581F98(Value: TOSWFlareGradient); begin end;
procedure TOSWLensFlare.dep_00581FB4(Value: TOSWFlareGradient); begin end;
procedure TOSWLensFlare.dep_00581FD0(Value: Integer); begin end;
procedure TOSWLensFlare.dep_00581FE0(Value: Integer); begin end;
procedure TOSWLensFlare.dep_00581FF0(Value: Single); begin end;
function TOSWLensFlare.dep_00582008: Boolean; begin Result := False; end;
procedure TOSWLensFlare.dep_00582024(Value: Integer); begin end;
procedure TOSWLensFlare.dep_00582034(Value: Single); begin end;
function TOSWLensFlare.dep_0058204C: Boolean; begin Result := False; end;
procedure TOSWLensFlare.dep_00582068(Value: Single); begin end;
procedure TOSWLensFlare.dep_00582080(Value: Integer); begin end;
procedure TOSWLensFlare.dep_0058219C(Value: Boolean); begin end;
procedure TOSWLensFlare.dep_005821B4(Value: TFlareElements); begin end;
procedure TOSWLensFlare.dep_005821DC(Value: TOSWRenderPoint); begin end;

procedure TOSWLensFlare.SetResolution(aValue: Integer);
begin
  if FResolution <> aValue then
  begin
    FResolution := aValue;
    dep_004CB85C;
    SetLength(FSin20Res, 20 * FResolution);
    SetLength(FCos20Res, 20 * FResolution);
    dep_004A665C(FSin20Res, FCos20Res, 0, 360);
    SetLength(FSinRes, FResolution);
    SetLength(FCosRes, FResolution);
    dep_004A665C(FSinRes, FCosRes, 0, 360);
  end;
end;

end.
