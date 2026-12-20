unit XPHDRToneMapShader;
{$I oc3.inc}

{ Wave 2 (class-metadata-witness-202-20261214, Niotid): declared class layouts; methods stay native. }

interface

uses OSWTexture, OSWVectorTypes;

type

  { Wave 2 (class-metadata-witness-202-20261214, Niotid): RTTI unit name. }
  TXPHDRToneMapShader = class(TOSWShader)
  private
    FEnabled: Boolean; { 48 }
    FPrograms: array[0..19] of Pointer; { 4C }
    FField0940: String; { 9C }
    FField0866: String; { A0 }
    FField0936: String; { A4 }
    FField0864: String; { A8 }
    FField0930: String; { AC }
    FField0898: String; { B0 }
    FField0920: String; { B4 }
    FField0888: String; { B8 }
    FField0928: String; { BC }
    FField0896: String; { C0 }
    FField0918: String; { C4 }
    FField0886: String; { C8 }
    FField0904: String; { CC }
    FField0872: String; { D0 }
    FField0910: String; { D4 }
    FField0878: String; { D8 }
    FField0926: String; { DC }
    FField0894: String; { E0 }
    FField0916: String; { E4 }
    FField0884: String; { E8 }
    FField0932: String; { EC }
    FField0860: String; { F0 }
    FField0934: String; { F4 }
    FField0862: String; { F8 }
    FField0900: String; { FC }
    FField0868: String; { 100 }
    FField0906: String; { 104 }
    FField0874: String; { 108 }
    FField0922: String; { 10C }
    FField0890: String; { 110 }
    FField0912: String; { 114 }
    FField0880: String; { 118 }
    FField0902: String; { 11C }
    FField0870: String; { 120 }
    FField0908: String; { 124 }
    FField0876: String; { 128 }
    FField0924: String; { 12C }
    FField0892: String; { 130 }
    FField0914: String; { 134 }
    FField0882: String; { 138 }
    FField0941: String; { 13C }
    FField0867: String; { 140 }
    FField0937: String; { 144 }
    FField0865: String; { 148 }
    FField0931: String; { 14C }
    FField0899: String; { 150 }
    FField0921: String; { 154 }
    FField0889: String; { 158 }
    FField0929: String; { 15C }
    FField0897: String; { 160 }
    FField0919: String; { 164 }
    FField0887: String; { 168 }
    FField0905: String; { 16C }
    FField0873: String; { 170 }
    FField0911: String; { 174 }
    FField0879: String; { 178 }
    FField0927: String; { 17C }
    FField0895: String; { 180 }
    FField0917: String; { 184 }
    FField0885: String; { 188 }
    FField0933: String; { 18C }
    FField0861: String; { 190 }
    FField0935: String; { 194 }
    FField0863: String; { 198 }
    FField0901: String; { 19C }
    FField0869: String; { 1A0 }
    FField0907: String; { 1A4 }
    FField0875: String; { 1A8 }
    FField0923: String; { 1AC }
    FField0891: String; { 1B0 }
    FField0913: String; { 1B4 }
    FField0881: String; { 1B8 }
    FField0903: String; { 1BC }
    FField0871: String; { 1C0 }
    FField0909: String; { 1C4 }
    FField0877: String; { 1C8 }
    FField0925: String; { 1CC }
    FField0893: String; { 1D0 }
    FField0915: String; { 1D4 }
    FField0883: String; { 1D8 }
    FBlurOpacity: Single; { 1DC }
    FField0375: Single; { 1E0 }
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
    FField0331: Integer; { 230 }
    FSSAODepthMul: Single; { 234 }
    FSSAODepthTolerance: Single; { 238 }
    FSSAOCap: Single; { 23C }
    FSSAOMultiplier: Single; { 240 }
    FSSAORange: Single; { 244 }
    FSSAOToneHDRIntMul: Single; { 248 }
    FSSAOColor: TAffineVector; { 24C }
    FField0939: Byte; { 258 }
    FFeatures: Byte; { 259 }
  end;


implementation

end.
