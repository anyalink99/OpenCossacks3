unit OSWLensFlare;

interface

uses OSWBase, OSWState;

type
  TOSWFlareGradient = class(TOSWUpdateAbleObject);
  TFlareElement = (feGlow, feRing, feStreaks, feRays, feSecondaries);
  TFlareElements = set of TFlareElement;

  TOSWLensFlare = class(TOSWBaseSceneObject)
  public
    FSize: Integer;
    FDeltaTime: Single;
    FCurrSize: Single;
    FSeed: Integer;
    FSqueeze: Single;
    FNumStreaks: Integer;
    FStreakWidth: Single;
    FStreakAngle: Single;
    FNumSecs: Integer;
    FResolution: Integer;
    FAutoZTest: Boolean;
    FElements: TFlareElements;
    FSin20Res, FCos20Res: array of Single;
    FSinRes, FCosRes: array of Single;
    FTexRays: TOSWTextureHandle;
    FFlareIsNotOccluded: Boolean;
    FOcclusionQuery: TOSWOcclusionQueryHandle;
    FGlowGradient: TOSWFlareGradient;
    FRingGradient: TOSWFlareGradient;
    FStreaksGradient: TOSWFlareGradient;
    FRaysGradient: TOSWFlareGradient;
    FSecondariesGradient: TOSWFlareGradient;
    FDynamic: Boolean;
    FPreRenderPoint: TOSWRenderPoint;
    FFlareInView: Boolean;
    FSavedLineWidth: Single;
    FSavedColor: TVector;
    FSavedDepthFunc: TComparisonFunction;
    FSavedBlendSrc: TBlendFunction;
    FSavedBlendDst: TDstBlendFunction;
    FSavedLighting: Boolean;
    FSavedDepthTest: Boolean;
    FSavedFog: Boolean;
    FSavedLineSmooth: Boolean;
    FSavedColorMaterial: Boolean;
    FSavedCullFace: Boolean;
    FSavedDepthWrite: Boolean;
    FSavedBlend: Boolean;
  end;

  TOSWTextureLensFlare = class(TOSWBaseSceneObject)
  public
    FInterpTime: Integer;
    FSize: Integer;
    FCurrSize: Single;
    FNumSecs: Integer;
    FAutoZTest: Boolean;
    FDeltaTime: Double;
    FImgSecondaries: TOSWTexture;
    FImgSec0: TOSWTexture;
    FImgSec1: TOSWTexture;
    FImgSec2: TOSWTexture;
    FImgSec3: TOSWTexture;
    FImgSec4: TOSWTexture;
    FImgSec5: TOSWTexture;
    FImgRays: TOSWTexture;
    FImgRing: TOSWTexture;
    FImgGlow: TOSWTexture;
    FImgGlowSec: TOSWTexture;
    FOcclusionQuery: TOSWOcclusionQueryHandle;
    FSeed: Integer;
    FGlowScaleX: Single;
    FGlowScaleY: Single;
    FGlowSecScaleX: Single;
    FGlowSecScaleY: Single;
    FRaysScaleX: Single;
    FRaysScaleY: Single;
    FRingScaleX: Single;
    FRingScaleY: Single;
    FRingMulX: Single;
    FRingMulY: Single;
    FSecondariesScaleX: Single;
    FSecondariesScaleY: Single;
    FOffsetX: Single;
    FOffsetY: Single;
    FSec0ScaleX: Single;
    FSec0ScaleY: Single;
    FSec0MulX: Single;
    FSec0MulY: Single;
    FSec1ScaleX: Single;
    FSec1ScaleY: Single;
    FSec1MulX: Single;
    FSec1MulY: Single;
    FSec2ScaleX: Single;
    FSec2ScaleY: Single;
    FSec2MulX: Single;
    FSec2MulY: Single;
    FSec3ScaleX: Single;
    FSec3ScaleY: Single;
    FSec3MulX: Single;
    FSec3MulY: Single;
    FSec4ScaleX: Single;
    FSec4ScaleY: Single;
    FSec4MulX: Single;
    FSec4MulY: Single;
    FSec5ScaleX: Single;
    FSec5ScaleY: Single;
    FSec5MulX: Single;
    FSec5MulY: Single;
    FNotOccluded: Boolean;
    FFlareInView: Boolean;
  end;

implementation

end.
