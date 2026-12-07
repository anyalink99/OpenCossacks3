unit XWaterShader;

{ Classes of the native unit XWaterShader declared by the forty-second class witness route
  (class-metadata-witness-42, META15W). TXWaterUniforms: unit from its IDR method prefix. }

interface

type
  { the water shader uniforms (no native TypeInfo; values: the name table 0x8FABB0 of the load routine sub_00854398 in table order; type names descriptive after the attribute fWaterStates) }
  TXWaterState = (wstReflectTex, wstWaveTex, wstTime, wstEyePos, wstDeepColor, wstShallowColor, wstReflectAmount, wstWaterAmount, wstFresnelPower, wstFresnelBias, wstHdrMultiplier, wstWaveFreq, wstWaveAmp, wstDistFactor, wstBumpFactor, wstTexScaleS, wstTexScaleT, wstWaveDir0, wstWaveDir1, wstFogEnabled, wstHMapTex, wstHMapWidth, wstHMapHeight, wstHMapMin, wstHMapMax, wstShadowed, wstShadowTex, wstShadowSize, wstShadowColor, wstCameraModel);
  TXWaterStates = set of TXWaterState;

  { Forty-second route (class-metadata-witness-42, META15W): the uniform names of the water shader; names after the
    XML attributes of its load routine. }
  TXWaterUniforms = class(TObject)
  private
    FReflectTex: String;                         { 04 }
    FWaveTex: String;                            { 08 }
    FTime: String;                               { 0C }
    FEyePos: String;                             { 10 }
    FDeepColor: String;                          { 14 }
    FShallowColor: String;                       { 18 }
    FReflectAmount: String;                      { 1C }
    FWaterAmount: String;                        { 20 }
    FFresnelPower: String;                       { 24 }
    FFresnelBias: String;                        { 28 }
    FHdrMultiplier: String;                      { 2C }
    FWaveFreq: String;                           { 30 }
    FWaveAmp: String;                            { 34 }
    FDistFactor: String;                         { 38 }
    FBumpFactor: String;                         { 3C }
    FTexScaleS: String;                          { 40 }
    FTexScaleT: String;                          { 44 }
    FWaveDir0: String;                           { 48 }
    FWaveDir1: String;                           { 4C }
    FFogEnabled: String;                         { 50 }
    FHMapTex: String;                            { 54 }
    FHMapWidth: String;                          { 58 }
    FHMapHeight: String;                         { 5C }
    FHMapMin: String;                            { 60 }
    FHMapMax: String;                            { 64 }
    FShadowed: String;                           { 68 }
    FShadowTex: String;                          { 6C }
    FShadowSize: String;                         { 70 }
    FShadowColor: String;                        { 74 }
    FCameraModel: String;                        { 78 }
    FWaterStates: TXWaterStates;                 { 7C }
  end;

implementation

end.
