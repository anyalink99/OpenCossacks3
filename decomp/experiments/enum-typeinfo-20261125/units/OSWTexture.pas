unit OSWTexture;

{ Enumerations declared in OSWTexture, recovered from their Delphi 7 type information. }

interface

type
  TDrawState = (dsRendering, dsPicking, dsPrinting, dsCustom);
  TOSWTextureImageAlpha = (tiaDefault, tiaAlphaFromIntensity, tiaSuperBlackTransparent, tiaLuminance, tiaLuminanceSqrt, tiaOpaque, tiaTopLeftPointColorTransparent, tiaInverseLuminance, tiaInverseLuminanceSqrt);
  TOSWTextureFormat = (tfDefault, tfRGB, tfRGBA, tfRGB16, tfRGBA16, tfAlpha, tfLuminance, tfLuminanceAlpha, tfIntensity, tfDepth, tfDepth16, tfDepth24, tfNormalMap, tfRGBAFloat16, tfRGBAFloat32);
  TOSWTextureCompression = (tcDefault, tcNone, tcStandard, tcHighQuality, tcHighSpeed);
  TOSWTextureFilteringQuality = (tfNone, tfIsotropic, tfAnisotropic, tfAnisotropic4x, tfAnisotropic8x, tfAnisotropic16x);
  TOSWTextureMappingMode = (tmmUser, tmmObjectLinear, tmmEyeLinear, tmmSphere, tmmCubeMapReflection, tmmCubeMapNormal, tmmCubeMapLight0, tmmEyePlane, tmmCubeMapCamera);
  TOSWTextureMode = (tmDecal, tmModulate, tmBlend, tmReplace);
  TOSWTextureWrap = (twBoth, twNone, twVertical, twHorizontal);
  TBlendingMode = (bmOpaque, bmTransparency, bmAdditive, bmAlphaTest50, bmAlphaTest100, bmModulate);
  TFaceCulling = (fcBufferDefault, fcCull, fcNoCull);
  TMaterialOption = (moIgnoreFog, moNoLighting);

implementation

end.
