unit XPHDR;

{ Classes of the native unit XPHDR declared by the twenty-first class witness route (class-metadata-witness-21, META15).
  Classes of detached-TypeInfo units whose fields the record's published field accessors name, and the fields their
  installed code evidences (declarations.json: name_evidence).
  Only the layout is described: the methods stay native. }

interface

uses Classes, OSWMisc, OSWPersistentClasses, OSWVectorTypes;

type
  TXPHDRCollection = class(TObject)
  private
    FItems: TPersistentObjectList;               { 04 }
    FCurrentHDRIndex: Integer;                   { 08 }
    FHDR: TObject;                               { 0C TXPHDR }
    FLightShader: TOSWUpdateAbleComponent;       { 10 TXLightShader }
    FLightPatterns: TCollection;                 { 14 TXLightPatterns }
  end;

type
  { Forty-second route (class-metadata-witness-42, META15W): a post-processing preset; names after the XML attributes
    of its load routine, FGammaLibMaterial descriptive. }
  TXPHDRItem = class(TObject)
  private
    FName: String;                               { 04 }
    FEnabled: Boolean;                           { 08 }
    FBlurOffset: Single;                         { 0C }
    FBlurNumPasses: Integer;                     { 10 }
    FHDRNumPasses: Integer;                      { 14 }
    FContrastBright: Single;                     { 18 }
    FContrastSaturate: Single;                   { 1C }
    FContrastContrast: Single;                   { 20 }
    FContrastAvgLumR: Single;                    { 24 }
    FContrastAvgLumG: Single;                    { 28 }
    FContrastAvgLumB: Single;                    { 2C }
    FContrastAfterBlur: Single;                  { 30 }
    FContrastVignetteInner: Single;              { 34 }
    FContrastVignetteOuter: Single;              { 38 }
    FContrastVignetteAdjust: Single;             { 3C }
    FTMBlurOpacity: Single;                      { 40 }
    FTMHDRIntencity: Single;                     { 44 }
    FTMMulColor: TVector;                        { 48 }
    FTMBrightMax: Single;                        { 58 }
    FDOFEnable: Boolean;                         { 5C }
    FFocalLength: Single;                        { 60 }
    FFocalDNear: Single;                         { 64 }
    FFocalDFar: Single;                          { 68 }
    FHDRFilterColor: TVector;                    { 6C }
    FHDRFilterStart: Single;                     { 7C }
    FHDRFilterEnd: Single;                       { 80 }
    FHDRSmoothStart: Single;                     { 84 }
    FHDRSmoothEnd: Single;                       { 88 }
    FContrastEnabled: Boolean;                   { 8C }
    FTwoSideHDREnabled: Boolean;                 { 8D }
    FSecondHDRIndex: Integer;                    { 90 }
    FGammaEnabled: Boolean;                      { 94 }
    FGammaFade: Single;                          { 98 }
    FGammaTexName: String;                       { 9C }
    FGammaLibMaterial: TCollectionItem;          { A0 TOSWLibMaterial }
    FSSAOEnable: Boolean;                        { A4 }
    FSSAODepthMul: Single;                       { A8 }
    FSSAODepthTolerance: Single;                 { AC }
    FSSAOCap: Single;                            { B0 }
    FSSAOMultiplier: Single;                     { B4 }
    FSSAORange: Single;                          { B8 }
    FSSAOToneHDRIntMul: Single;                  { BC }
    FSSAOColor: TAffineVector;                   { C0 }
    FFXAAEnable: Boolean;                        { CC }
  end;

implementation

end.
