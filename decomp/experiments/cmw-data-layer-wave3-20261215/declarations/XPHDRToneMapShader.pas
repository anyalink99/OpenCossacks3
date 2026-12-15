unit XPHDRToneMapShader;

{ Wave 2 (class-metadata-witness-202-20261214, Niotid): declared class layouts; methods stay native. }

interface

uses OSWTexture, OSWVectorTypes;

type

  { Wave 2 (class-metadata-witness-202-20261214, Niotid): RTTI unit name. }
  TXPHDRToneMapShader = class(TOSWShader)
  private
    FEnabled: Boolean; { 48 }
    FPrograms: array[0..19] of Pointer; { 4C }
    FToneVertexFile: String; { 9C }
    FToneContVertexFile: String; { A0 }
    FToneGammaVertexFile: String; { A4 }
    FToneContGammaVertexFile: String; { A8 }
    FToneDOFVertexFile: String; { AC }
    FToneDOFContVertexFile: String; { B0 }
    FToneDOFGammaVertexFile: String; { B4 }
    FToneDOFContGammaVertexFile: String; { B8 }
    FToneDOFSSAOVertexFile: String; { BC }
    FToneDOFContSSAOVertexFile: String; { C0 }
    FToneDOFGammaSSAOVertexFile: String; { C4 }
    FToneDOFContGammaSSAOVertexFile: String; { C8 }
    FToneDOFFXAAVertexFile: String; { CC }
    FToneDOFContFXAAVertexFile: String; { D0 }
    FToneDOFGammaFXAAVertexFile: String; { D4 }
    FToneDOFContGammaFXAAVertexFile: String; { D8 }
    FToneDOFSSAOFXAAVertexFile: String; { DC }
    FToneDOFContSSAOFXAAVertexFile: String; { E0 }
    FToneDOFGammaSSAOFXAAVertexFile: String; { E4 }
    FToneDOFContGammaSSAOFXAAVertexFile: String; { E8 }
    FToneFragmentFile: String; { EC }
    FToneContFragmentFile: String; { F0 }
    FToneGammaFragmentFile: String; { F4 }
    FToneContGammaFragmentFile: String; { F8 }
    FToneDOFFragmentFile: String; { FC }
    FToneDOFContFragmentFile: String; { 100 }
    FToneDOFGammaFragmentFile: String; { 104 }
    FToneDOFContGammaFragmentFile: String; { 108 }
    FToneDOFSSAOFragmentFile: String; { 10C }
    FToneDOFContSSAOFragmentFile: String; { 110 }
    FToneDOFGammaSSAOFragmentFile: String; { 114 }
    FToneDOFContGammaSSAOFragmentFile: String; { 118 }
    FToneDOFFXAAFragmentFile: String; { 11C }
    FToneDOFContFXAAFragmentFile: String; { 120 }
    FToneDOFGammaFXAAFragmentFile: String; { 124 }
    FToneDOFContGammaFXAAFragmentFile: String; { 128 }
    FToneDOFSSAOFXAAFragmentFile: String; { 12C }
    FToneDOFContSSAOFXAAFragmentFile: String; { 130 }
    FToneDOFGammaSSAOFXAAFragmentFile: String; { 134 }
    FToneDOFContGammaSSAOFXAAFragmentFile: String; { 138 }
    FToneVertexSource: String; { 13C }
    FToneContVertexSource: String; { 140 }
    FToneGammaVertexSource: String; { 144 }
    FToneContGammaVertexSource: String; { 148 }
    FToneDOFVertexSource: String; { 14C }
    FToneDOFContVertexSource: String; { 150 }
    FToneDOFGammaVertexSource: String; { 154 }
    FToneDOFContGammaVertexSource: String; { 158 }
    FToneDOFSSAOVertexSource: String; { 15C }
    FToneDOFContSSAOVertexSource: String; { 160 }
    FToneDOFGammaSSAOVertexSource: String; { 164 }
    FToneDOFContGammaSSAOVertexSource: String; { 168 }
    FToneDOFFXAAVertexSource: String; { 16C }
    FToneDOFContFXAAVertexSource: String; { 170 }
    FToneDOFGammaFXAAVertexSource: String; { 174 }
    FToneDOFContGammaFXAAVertexSource: String; { 178 }
    FToneDOFSSAOFXAAVertexSource: String; { 17C }
    FToneDOFContSSAOFXAAVertexSource: String; { 180 }
    FToneDOFGammaSSAOFXAAVertexSource: String; { 184 }
    FToneDOFContGammaSSAOFXAAVertexSource: String; { 188 }
    FToneFragmentSource: String; { 18C }
    FToneContFragmentSource: String; { 190 }
    FToneGammaFragmentSource: String; { 194 }
    FToneContGammaFragmentSource: String; { 198 }
    FToneDOFFragmentSource: String; { 19C }
    FToneDOFContFragmentSource: String; { 1A0 }
    FToneDOFGammaFragmentSource: String; { 1A4 }
    FToneDOFContGammaFragmentSource: String; { 1A8 }
    FToneDOFSSAOFragmentSource: String; { 1AC }
    FToneDOFContSSAOFragmentSource: String; { 1B0 }
    FToneDOFGammaSSAOFragmentSource: String; { 1B4 }
    FToneDOFContGammaSSAOFragmentSource: String; { 1B8 }
    FToneDOFFXAAFragmentSource: String; { 1BC }
    FToneDOFContFXAAFragmentSource: String; { 1C0 }
    FToneDOFGammaFXAAFragmentSource: String; { 1C4 }
    FToneDOFContGammaFXAAFragmentSource: String; { 1C8 }
    FToneDOFSSAOFXAAFragmentSource: String; { 1CC }
    FToneDOFContSSAOFXAAFragmentSource: String; { 1D0 }
    FToneDOFGammaSSAOFXAAFragmentSource: String; { 1D4 }
    FToneDOFContGammaSSAOFXAAFragmentSource: String; { 1D8 }
    FBlurOpacity: Single; { 1DC }
    FHDRIntensity: Single; { 1E0 }
    FMulColor: TVector; { 1E4 }
    FBrightMax: Single; { 1F4 }
    FFocalLength: Single; { 1F8 }
    FFocalDNear: Single; { 1FC }
    FFocalDFar: Single; { 200 }
    FBright: Single; { 204 }
    FSaturate: Single; { 208 }
    FContrast: Single; { 20C }
    FAvgLumR: Single; { 210 }
    FAvgLumG: Single; { 214 }
    FAvgLumB: Single; { 218 }
    FAfterBlur: Single; { 21C }
    FVignetteInner: Single; { 220 }
    FVignetteOuter: Single; { 224 }
    FVignetteAdjust: Single; { 228 }
    FGammaFade: Single; { 22C }
    FGammaTexture: Integer; { 230 }
    FSSAODepthMul: Single; { 234 }
    FSSAODepthTolerance: Single; { 238 }
    FSSAOCap: Single; { 23C }
    FSSAOMultiplier: Single; { 240 }
    FSSAORange: Single; { 244 }
    FSSAOToneHDRIntMul: Single; { 248 }
    FSSAOColor: TAffineVector; { 24C }
    FToneMapMode: Byte; { 258 }
    FFeatures: Byte; { 259 }
  end;


implementation

end.
