unit XWaterShader;

{ Wave 2 (class-metadata-witness-202-20261214, Niotid): declared class layouts; methods stay native. }

interface

uses OSWContext, OSWPersistentClasses, OSWScene, OSWTexture, OSWVectorTypes, XShadowMap;

type
  TClipPlaneRec = record
    Plane: array[0..3] of Double;
  end;


  { Wave 2 (class-metadata-witness-202-20261214, Niotid): RTTI unit name. }
  TXWaterShader = class(TOSWShader)
  private
    Framebuffer: TOSWFBOHandle; { 48 }
    ReflectionTexture: TOSWTextureHandle; { 4C }
    WaterProgram: TOSWContextHandle; { 50 }
    UseProgram: Boolean; { 54 }
    ReflectionEnabled: Boolean; { 55 }
    MaxDepth: Single; { 58 }
    MinDepth: Single; { 5C }
    MaxAlpha: Single; { 60 }
    MinAlpha: Single; { 64 }
    DeepColor: TVector; { 68 }
    ShallowColor: TVector; { 78 }
    ReflectionAmount: Single; { 88 }
    WaterAmount: Single; { 8C }
    FresnelPower: Single; { 90 }
    FresnelBias: Single; { 94 }
    HDRMultiplier: Single; { 98 }
    WaveFreq: Single; { 9C }
    WaveAmp: Single; { A0 }
    DistFactor: Single; { A4 }
    BumpFactor: Single; { A8 }
    TexScaleS: Single; { AC }
    TexScaleT: Single; { B0 }
    WaveDir0: array[0..1] of Single; { B4 }
    WaveDir1: array[0..1] of Single; { BC }
    Speed: Single; { C4 }
    Time: Double; { C8 }
    HMapWidth: Integer; { D0 }
    HMapHeight: Integer; { D4 }
    HMapTarget: Cardinal; { D8 }
    HeightMapTexUnit: Integer; { DC }
    HeightMapTexture: TOSWContextHandle; { E0 }
    HMapMin: Single; { E4 }
    HMapMax: Single; { E8 }
    ShadowMap: TXShadowMap; { EC }
    LightShader: TOSWShader; { F0 }
    ShaderUniforms: TObject; { F4 }
    MirrorTexUnit: Integer; { F8 }
    NormalTexUnit: Integer; { FC }
    DiffuseTexUnit: Integer; { 100 }
    BlendingMode: Byte; { 104 }
    DiffuseTexScale0: TVector; { 108 }
    DiffuseTexScale1: TVector; { 118 }
    PreviousTime: array[0..1] of Integer; { 128 }
    UseReflection: Boolean; { 130 }
    ReflectionClipPlane: TClipPlaneRec; { 138 }
    ReflectionWidth: Integer; { 158 }
    ReflectionHeight: Integer; { 15C }
    NormalMapMaterial: TOSWLibMaterial; { 160 }
    DiffuseMapMaterial: TOSWLibMaterial; { 164 }
    Materials: TOSWMaterialLibrary; { 168 }
    ReflectionObjects: TPersistentObjectList; { 16C }
    ReflectionActive: Boolean; { 170 }
    ReflectionDistance: Single; { 174 }
    VertexProgramSource: String; { 178 }
    FragmentProgramSource: String; { 17C }
    TextureCombiners: String; { 180 }
    CustomEnable: Boolean; { 184 }
    CustomShaderID: Integer; { 188 }
    CustomUniforms: TObject; { 18C }
    CustomUseUniforms: Boolean; { 190 }
    CustomReflection: Boolean; { 191 }
    CustomReflectionUnit: Integer; { 194 }
    CustomMaterial: TOSWLibMaterial; { 198 }
    CustomTexCoord: Boolean; { 19C }
    CustomTexCoordScale: Single; { 1A0 }
    CustomTexReflectMatrix: Boolean; { 1A4 }
    CustomTexReflectMatrixUnit: Integer; { 1A8 }
    SavedBlendEnabled: Boolean; { 1AC }
    SavedAlphaTestEnabled: Boolean; { 1AD }
    SavedCullFaceEnabled: Boolean; { 1AE }
    SavedTextureEnabled: Boolean; { 1AF }
    SavedBlendSource: Byte; { 1B0 }
    SavedBlendDestination: Byte; { 1B1 }
    SavedAlphaFunction: Byte; { 1B2 }
    SavedAlphaReference: Single; { 1B4 }
    SavedFrontColors: array[0..15] of Integer; { 1B8 }
    SavedBackColors: array[0..15] of Integer; { 1F8 }
    SavedFrontShininess: Integer; { 238 }
    SavedBackShininess: Integer; { 23C }
  end;


implementation

end.
