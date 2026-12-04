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
  TOSWRenderPoint (OSWScene) as TOSWBaseSceneObject. The depth and blend function enumerations belong to the fork's
  state-cache unit (IDR _Unit104, no established name, no TypeInfo); they are declared here with GLScene's names
  (GLState TDepthFunction/TBlendFunction), their order evidenced by the cache's GL constant table 0x8FB18C and the
  setup call above.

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
    FPreRenderPoint: TOSWBaseSceneObject;    { 100 }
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
  public
    procedure SetResolution(aValue: Integer);
  end;

procedure dep_004A665C(var s, c: array of Single; startAngle, stopAngle: Single);   { PrepareSinCosCache }

implementation

procedure dep_004A665C(var s, c: array of Single; startAngle, stopAngle: Single);
begin
end;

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
