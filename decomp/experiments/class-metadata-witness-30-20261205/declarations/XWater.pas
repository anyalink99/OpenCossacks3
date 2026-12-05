unit XWater;

{ Classes of the native unit XWater declared by the thirtieth class witness route (class-metadata-witness-30, META18).
  The water collection of the native unit XWater (IDR segment _Unit340; unit name from the segment's TypeInfo
  records, Q-META12-1): names after the XML attributes that the installed load routine reads into the fields; the
  item list and the material library descriptive.
  Only the layout is described: the methods stay native. }

interface

uses OSWMisc, OSWPersistentClasses, OSWVectorTypes, OSWTexture;

type
  { Two Singles (GLScene VectorTypes' TVector2f; OSWVectorTypes declares no two-Single type): the wave directions
    of TXWaterItem. }
  TVector2f = array[0..1] of Single;

  { Thirtieth route (class-metadata-witness-30, META18), fourth batch: One water definition of the native unit
    XWater's collection: every field named after the XML attribute that the installed load routine sub_00852298 reads
    into it (the constructor initializes each one). }
  TXWaterItem = class(TObject)
  private
    FName: String;                               { 04 }
    FMaxDepth: Single;                           { 08 }
    FMinDepth: Single;                           { 0C }
    FMaxAlpha: Single;                           { 10 }
    FMinAlpha: Single;                           { 14 }
    FDeepColor: TVector;                         { 18 }
    FShallowColor: TVector;                      { 28 }
    FReflectionAmount: Single;                   { 38 }
    FWaterAmount: Single;                        { 3C }
    FFresnelPower: Single;                       { 40 }
    FFresnelBias: Single;                        { 44 }
    FHDRMultiplier: Single;                      { 48 }
    FWaveFreq: Single;                           { 4C }
    FWaveAmp: Single;                            { 50 }
    FDistFactor: Single;                         { 54 }
    FBumpFactor: Single;                         { 58 }
    FTexScaleS: Single;                          { 5C }
    FTexScaleT: Single;                          { 60 }
    FWaveDir0: TVector2f;                        { 64 }
    FWaveDir1: TVector2f;                        { 6C }
    FSpeed: Single;                              { 74 }
    FNormalMapLibMaterialName: String;           { 78 }
    FDiffuseMapLibMaterialName: String;          { 7C }
    FWidth: Single;                              { 80 }
    FHeight: Single;                             { 84 }
    FOffset: Single;                             { 88 }
    FLayerCount: Integer;                        { 8C }
    FCustomEnable: Boolean;                      { 90 }
    FCustomShaderID: Integer;                    { 94 }
    FCustomUniforms: TObject;                    { 98 TXDynamicUniforms }
    FCustomReflection: Boolean;                  { 9C }
    FCustomReflectionUnit: Integer;              { A0 }
    FCustomLibMaterialName: String;              { A4 }
    FCustomTexCoord: Boolean;                    { A8 }
    FCustomTexCoordScale: Single;                { AC }
    FCustomTexReflectMatrix: Boolean;            { B0 }
    FCustomTexReflectMatrixUnit: Integer;        { B4 }
    FCustomUseUniforms: Boolean;                 { B8 }
    FHeightMapEnable: Boolean;                   { B9 }
    FHeightMapTexUnit: Integer;                  { BC }
    FShadowMapEnable: Boolean;                   { C0 }
    FShaderUniforms: TObject;                    { C4 TXWaterUniforms }
    FMirrorTexUnit: Integer;                     { C8 }
    FNormalTexUnit: Integer;                     { CC }
    FDiffuseTexUnit: Integer;                    { D0 }
    FBlendingMode: TBlendingMode;                { D4 }
    FDiffuseTexScale0: TVector;                  { D8 }
    FDiffuseTexScale1: TVector;                  { E8 }
    FTextureCombiners: String;                   { F8 }
  end;

  TXWaterCollection = class(TObject)
  private
    FItems: TPersistentObjectList;               { 04 }
    FMaterialLibrary: TOSWCadenceAbleComponent;  { 08 TOSWMaterialLibrary }
    FMaterialLibraryFileName: String;            { 0C }
    FDefaultWaterIndex: Integer;                 { 10 }
    FTag: Integer;                               { 14 }
    FVertexProgramFileName: String;              { 18 }
    FFragmentProgramFileName: String;            { 1C }
    FVertexProgramLODFileName: String;           { 20 }
    FFragmentProgramLODFileName: String;         { 24 }
  end;

implementation

end.
