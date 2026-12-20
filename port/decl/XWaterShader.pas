unit XWaterShader;
{$I oc3.inc}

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
    Member1124: TOSWTextureHandle; { 4C }
    Member1267: TOSWContextHandle; { 50 }
    Member1245: Boolean; { 54 }
    Member1120: Boolean; { 55 }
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
    Member1040: Cardinal; { D8 }
    HeightMapTexUnit: Integer; { DC }
    Member1035: TOSWContextHandle; { E0 }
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
    Member1112: array[0..1] of Integer; { 128 }
    Member1246: Boolean; { 130 }
    Member1118: TClipPlaneRec; { 138 }
    Member1125: Integer; { 158 }
    Member1121: Integer; { 15C }
    NormalMapMaterial: TOSWLibMaterial; { 160 }
    DiffuseMapMaterial: TOSWLibMaterial; { 164 }
    Materials: TOSWMaterialLibrary; { 168 }
    Member1123: TPersistentObjectList; { 16C }
    Member1117: Boolean; { 170 }
    Member1119: Single; { 174 }
    Member1253: String; { 178 }
    Member0670: String; { 17C }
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
    Member1150: Boolean; { 1AC }
    Member1146: Boolean; { 1AD }
    Member1152: Boolean; { 1AE }
    Member1155: Boolean; { 1AF }
    Member1151: Byte; { 1B0 }
    Member1149: Byte; { 1B1 }
    Member1144: Byte; { 1B2 }
    Member1145: Single; { 1B4 }
    Member1153: array[0..15] of Integer; { 1B8 }
    Member1147: array[0..15] of Integer; { 1F8 }
    Member1154: Integer; { 238 }
    Member1148: Integer; { 23C }
  end;


implementation

end.
