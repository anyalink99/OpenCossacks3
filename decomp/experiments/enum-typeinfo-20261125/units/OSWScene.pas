unit OSWScene;

{ Enumerations declared in OSWScene, recovered from their Delphi 7 type information. }

interface

type
  TOSWProxyObjectOption = (pooEffects, pooObjects, pooTransformation);
  TOSWCameraInvarianceMode = (cimNone, cimPosition, cimOrientation);
  TNormalDirection = (ndInside, ndOutside);
  TContextOption = (roDoubleBuffer, roStencilBuffer, roRenderToWindow, roTwoSideLighting, roStereo, roDestinationAlpha, roNoColorBuffer, roNoColorBufferClear, roNoSwapBuffers);
  TLightStyle = (lsSpot, lsOmni, lsParallel);
  TOSWCameraStyle = (csPerspective, csOrthogonal, csOrtho2D, csCustom, csInfinitePerspective);
  TFogMode = (fmLinear, fmExp, fmExp2);
  TFogDistance = (fdDefault, fdEyeRadial, fdEyePlane);
  TOSWDepthPrecision = (dpDefault, dp16bits, dp24bits, dp32bits);
  TOSWColorDepth = (cdDefault, cd8bits, cd16bits, cd24bits, cdFloat64bits, cdFloat128bits);
  TOSWShadeModel = (smDefault, smSmooth, smFlat);

implementation

end.
