unit XWaterShader;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWVectorTypes, OSWContext, OSWPersistentClasses, OSWSerializer, OSWTexture, OSWScene;

type
  TXWaterUniforms = class;
  TXWaterShader = class;
  TXWaterState = (wstReflectTex, wstWaveTex, wstTime, wstEyePos, wstDeepColor, wstShallowColor, wstReflectAmount, wstWaterAmount, wstFresnelPower, wstFresnelBias, wstHdrMultiplier, wstWaveFreq, wstWaveAmp, wstDistFactor, wstBumpFactor, wstTexScaleS, wstTexScaleT, wstWaveDir0, wstWaveDir1, wstFogEnabled, wstHMapTex, wstHMapWidth, wstHMapHeight, wstHMapMin, wstHMapMax, wstShadowed, wstShadowTex, wstShadowSize, wstShadowColor, wstCameraModel);
  TXWaterStates = set of TXWaterState;

  { InstanceSize 128 }
  TXWaterUniforms = class(TObject)
  public
    fReflectTex: string; // +4
    fWaveTex: string; // +8
    fTime: string; // +C
    fEyePos: string; // +10
    fDeepColor: string; // +14
    fShallowColor: string; // +18
    fReflectAmount: string; // +1C
    fWaterAmount: string; // +20
    fFresnelPower: string; // +24
    fFresnelBias: string; // +28
    fHdrMultiplier: string; // +2C
    fWaveFreq: string; // +30
    fWaveAmp: string; // +34
    fDistFactor: string; // +38
    fBumpFactor: string; // +3C
    fTexScaleS: string; // +40
    fTexScaleT: string; // +44
    fWaveDir0: string; // +48
    fWaveDir1: string; // +4C
    fFogEnabled: string; // +50
    fHMapTex: string; // +54
    fHMapWidth: string; // +58
    fHMapHeight: string; // +5C
    fHMapMin: string; // +60
    fHMapMax: string; // +64
    fShadowed: string; // +68
    fShadowTex: string; // +6C
    fShadowSize: string; // +70
    fShadowColor: string; // +74
    fCameraModel: string; // +78
    WaterStates: TXWaterStates; // +7C
    procedure Default; // @009D08DC
    constructor Create; // @009D0CC4
    procedure Assign(Source: TXWaterUniforms); // @009D0CF8
    procedure Bind(var rci: TRenderContextInfo; Shader: TXWaterShader); // @009D0E5C
    procedure SaveToStruct(AParserStruct: TOSWParserStruct); // @009D11A0
    procedure LoadFromStruct(AParserStruct: TOSWParserStruct); // @009D160C
  end;

  { InstanceSize 576 }
  TXWaterShader = class(TOSWShader)
  public
    Framebuffer: TOSWFBOHandle; // +48
    Member1124: TOSWTextureHandle; // +4C
    Member1267: TOSWContextHandle; // +50
    Member1245: Boolean; // +54
    Member1120: Boolean; // +55
    MaxDepth: Single; // +58
    MinDepth: Single; // +5C
    MaxAlpha: Single; // +60
    MinAlpha: Single; // +64
    DeepColor: TVector; // +68
    ShallowColor: TVector; // +78
    ReflectionAmount: Single; // +88
    WaterAmount: Single; // +8C
    FresnelPower: Single; // +90
    FresnelBias: Single; // +94
    HDRMultiplier: Single; // +98
    WaveFreq: Single; // +9C
    WaveAmp: Single; // +A0
    DistFactor: Single; // +A4
    BumpFactor: Single; // +A8
    TexScaleS: Single; // +AC
    TexScaleT: Single; // +B0
    WaveDir0: array[0..1] of Single; // +B4
    WaveDir1: array[0..1] of Single; // +BC
    Speed: Single; // +C4
    Time: Double; // +C8
    HMapWidth: Integer; // +D0
    HMapHeight: Integer; // +D4
    Member1040: Cardinal; // +D8
    HeightMapTexUnit: Integer; // +DC
    Member1035: TOSWContextHandle; // +E0
    HMapMin: Single; // +E4
    HMapMax: Single; // +E8
    ShadowMap: TObject; // +EC
    LightShader: TOSWShader; // +F0
    ShaderUniforms: TObject; // +F4
    MirrorTexUnit: Integer; // +F8
    NormalTexUnit: Integer; // +FC
    DiffuseTexUnit: Integer; // +100
    BlendingMode: Byte; // +104
    DiffuseTexScale0: TVector; // +108
    DiffuseTexScale1: TVector; // +118
    Member1112: array[0..1] of Integer; // +128
    Member1246: Boolean; // +130
    FPad131: array[0..38] of Byte; // +131
    Member1125: Integer; // +158
    Member1121: Integer; // +15C
    NormalMapMaterial: TOSWLibMaterial; // +160
    DiffuseMapMaterial: TOSWLibMaterial; // +164
    Materials: TOSWMaterialLibrary; // +168
    Member1123: TPersistentObjectList; // +16C
    Member1117: Boolean; // +170
    Member1119: Single; // +174
    Member1253: string; // +178
    Member0670: string; // +17C
    TextureCombiners: string; // +180
    CustomEnable: Boolean; // +184
    CustomShaderID: Integer; // +188
    CustomUniforms: TObject; // +18C
    CustomUseUniforms: Boolean; // +190
    CustomReflection: Boolean; // +191
    CustomReflectionUnit: Integer; // +194
    CustomMaterial: TOSWLibMaterial; // +198
    CustomTexCoord: Boolean; // +19C
    CustomTexCoordScale: Single; // +1A0
    CustomTexReflectMatrix: Boolean; // +1A4
    CustomTexReflectMatrixUnit: Integer; // +1A8
    Member1150: Boolean; // +1AC
    Member1146: Boolean; // +1AD
    Member1152: Boolean; // +1AE
    Member1155: Boolean; // +1AF
    Member1151: Byte; // +1B0
    Member1149: Byte; // +1B1
    Member1144: Byte; // +1B2
    Member1145: Single; // +1B4
    Member1153: array[0..15] of Integer; // +1B8
    Member1147: array[0..15] of Integer; // +1F8
    Member1154: Integer; // +238
    Member1148: Integer; // +23C
    constructor Create(AOwner: TComponent); override; // @009D3630
    procedure DoApply(const AValue: TRenderContextInfo; AObject: TObject); override; // @009D37E4
    function DoUnApply(const AValue: TRenderContextInfo): Boolean; override; // @009D40E0
    destructor Destroy; override; // @009D36F8
    procedure LoadVertexProgram(const FileName: string); // @009D1C7C
    procedure LoadFragmentProgram(const FileName: string); // @009D1CD8
    procedure SetfpCode(const Value: string); // @009D1D34
    procedure SetvpCode(const Value: string); // @009D1D54
    function GeneratevpProgram: string; // @009D1D74
    function GeneratefpProgram: string; // @009D248C
    procedure SetNormalMapLibMaterialName(const Value: string); // @009D2D34
    procedure SetDiffuseMapLibMaterialName(const Value: string); // @009D2D64
    procedure SetCustomLibMaterialName(const Value: string); // @009D2D94
    procedure SetMaterialLibrary(AMaterialLibrary: TOSWMaterialLibrary); // @009D2DC4
    procedure CreateReflectionProgram; // @009D2DEC
    procedure DestroyReflectionProgram; // @009D2FC4
    procedure DestroyFramebufferObject; // @009D302C
    procedure CreateMirrorTexture; // @009D3044
    procedure DestroyMirrorTexture; // @009D3060
    procedure DoAllocateMirrorTextureHandle(var rci: TRenderContextInfo); // @009D3078
    procedure DoDestroyMirrorTextureHandle; // @009D3178
    procedure DoDestroyFramebufferObjectHandle; // @009D31B4
    procedure DoDestroyHandles; // @009D31F8
    function GetGLMirrorTextureType: Cardinal; // @009D328C
    function GetGLFBOSupport: Boolean; // @009D3294
    function GetGLSLSupport: Boolean; // @009D329C
    function GetGlslEnable: Boolean; // @009D32C0
    function GetCurrentAlpha(Value: Single): Single; // @009D32DC
    procedure SetDefaultProgram; // @009D3334
    procedure DoRenderMirrorTexture(var rci: TRenderContextInfo); // @009D3754
    procedure SetMirrorTextureSize(Index, Index2: Integer); // @009D4758
    procedure SetupReflectionMatrix(var rci: TRenderContextInfo); // @009D4820
    procedure RenderMirrorTexture(var rci: TRenderContextInfo); // @009D4888
    function ReflectionObjectsAdd(ABaseSceneObject: TOSWBaseSceneObject): Integer; // @009D4B18
    procedure ReflectionObjectsClear; // @009D4B24
    procedure ApplyBlendingMode(var rci: TRenderContextInfo); // @009D4B30
    procedure UnapplyBlendingMode(var rci: TRenderContextInfo); // @009D4CA0
    property GLMirrorTextureType: Cardinal read GetGLMirrorTextureType; // ?
    property GLFBOSupport: Boolean read GetGLFBOSupport; // ?
    property GLSLSupport: Boolean read GetGLSLSupport; // ?
    property GlslEnable: Boolean read GetGlslEnable; // ?
    property CurrentAlpha[Value: Single]: Single read GetCurrentAlpha; // ?
    property fpCode: string write SetfpCode; // ?
    property vpCode: string write SetvpCode; // ?
    property NormalMapLibMaterialName: string write SetNormalMapLibMaterialName; // ?
    property DiffuseMapLibMaterialName: string write SetDiffuseMapLibMaterialName; // ?
    property CustomLibMaterialName: string write SetCustomLibMaterialName; // ?
    property MaterialLibrary: TOSWMaterialLibrary write SetMaterialLibrary; // ?
  end;


const
  cXWaterStateNames: array[TXWaterState] of string = (
    'wstReflectTex', 'wstWaveTex', 'wstTime', 'wstEyePos', 'wstDeepColor', 'wstShallowColor', 'wstReflectAmount',
    'wstWaterAmount', 'wstFresnelPower', 'wstFresnelBias', 'wstHdrMultiplier', 'wstWaveFreq', 'wstWaveAmp',
    'wstDistFactor', 'wstBumpFactor', 'wstTexScaleS', 'wstTexScaleT', 'wstWaveDir0', 'wstWaveDir1',
    'wstFogEnabled', 'wstHMapTex', 'wstHMapWidth', 'wstHMapHeight', 'wstHMapMin', 'wstHMapMax', 'wstShadowed',
    'wstShadowTex', 'wstShadowSize', 'wstShadowColor', 'wstCameraModel');

implementation


procedure TXWaterUniforms.Default; {@009D08DC}
begin
end;

constructor TXWaterUniforms.Create; {@009D0CC4}
begin
end;

procedure TXWaterUniforms.Assign(Source: TXWaterUniforms); {@009D0CF8}
begin
end;

procedure TXWaterUniforms.Bind(var rci: TRenderContextInfo; Shader: TXWaterShader); {@009D0E5C}
begin
end;

procedure TXWaterUniforms.SaveToStruct(AParserStruct: TOSWParserStruct);
begin
  AParserStruct.WriteAsEnumerate('fWaterStates', cXWaterStateNames, WaterStates, SizeOf(WaterStates));
  AParserStruct.WriteAsString('fReflectTex', fReflectTex);
  AParserStruct.WriteAsString('fWaveTex', fWaveTex);
  AParserStruct.WriteAsString('fTime', fTime);
  AParserStruct.WriteAsString('fEyePos', fEyePos);
  AParserStruct.WriteAsString('fDeepColor', fDeepColor);
  AParserStruct.WriteAsString('fShallowColor', fShallowColor);
  AParserStruct.WriteAsString('fReflectAmount', fReflectAmount);
  AParserStruct.WriteAsString('fWaterAmount', fWaterAmount);
  AParserStruct.WriteAsString('fFresnelPower', fFresnelPower);
  AParserStruct.WriteAsString('fFresnelBias', fFresnelBias);
  AParserStruct.WriteAsString('fHdrMultiplier', fHdrMultiplier);
  AParserStruct.WriteAsString('fWaveFreq', fWaveFreq);
  AParserStruct.WriteAsString('fWaveAmp', fWaveAmp);
  AParserStruct.WriteAsString('fDistFactor', fDistFactor);
  AParserStruct.WriteAsString('fBumpFactor', fBumpFactor);
  AParserStruct.WriteAsString('fTexScaleS', fTexScaleS);
  AParserStruct.WriteAsString('fTexScaleT', fTexScaleT);
  AParserStruct.WriteAsString('fWaveDir0', fWaveDir0);
  AParserStruct.WriteAsString('fWaveDir1', fWaveDir1);
  AParserStruct.WriteAsString('fFogEnabled', fFogEnabled);
  AParserStruct.WriteAsString('fHMapTex', fHMapTex);
  AParserStruct.WriteAsString('fHMapWidth', fHMapWidth);
  AParserStruct.WriteAsString('fHMapHeight', fHMapHeight);
  AParserStruct.WriteAsString('fHMapMin', fHMapMin);
  AParserStruct.WriteAsString('fHMapMax', fHMapMax);
  AParserStruct.WriteAsString('fShadowed', fShadowed);
  AParserStruct.WriteAsString('fShadowTex', fShadowTex);
  AParserStruct.WriteAsString('fShadowSize', fShadowSize);
  AParserStruct.WriteAsString('fShadowColor', fShadowColor);
  AParserStruct.WriteAsString('fCameraModel', fCameraModel);
end;

procedure TXWaterUniforms.LoadFromStruct(AParserStruct: TOSWParserStruct); {@009D160C}
begin
end;

procedure TXWaterShader.LoadVertexProgram(const FileName: string); {@009D1C7C}
begin
end;

procedure TXWaterShader.LoadFragmentProgram(const FileName: string); {@009D1CD8}
begin
end;

procedure TXWaterShader.SetFPCode(const Value: string);
begin
  DestroyReflectionProgram;
  Member0670 := Value;
end;

procedure TXWaterShader.SetVPCode(const Value: string);
begin
  DestroyReflectionProgram;
  Member1253 := Value;
end;

function TXWaterShader.GeneratevpProgram: string; {@009D1D74}
begin
end;

function TXWaterShader.GeneratefpProgram: string; {@009D248C}
begin
end;

procedure TXWaterShader.SetNormalMapLibMaterialName(const Value: string); {@009D2D34}
begin
end;

procedure TXWaterShader.SetDiffuseMapLibMaterialName(const Value: string); {@009D2D64}
begin
end;

procedure TXWaterShader.SetCustomLibMaterialName(const Value: string); {@009D2D94}
begin
end;

procedure TXWaterShader.SetMaterialLibrary(AMaterialLibrary: TOSWMaterialLibrary); {@009D2DC4}
begin
end;

procedure TXWaterShader.CreateReflectionProgram; {@009D2DEC}
begin
end;

procedure TXWaterShader.DestroyReflectionProgram; {@009D2FC4}
begin
end;

procedure TXWaterShader.DestroyFramebufferObject; {@009D302C}
begin
end;

procedure TXWaterShader.CreateMirrorTexture; {@009D3044}
begin
end;

procedure TXWaterShader.DestroyMirrorTexture; {@009D3060}
begin
end;

procedure TXWaterShader.DoAllocateMirrorTextureHandle(var rci: TRenderContextInfo); {@009D3078}
begin
end;

procedure TXWaterShader.DoDestroyMirrorTextureHandle; {@009D3178}
begin
end;

procedure TXWaterShader.DoDestroyFramebufferObjectHandle; {@009D31B4}
begin
end;

procedure TXWaterShader.DoDestroyHandles; {@009D31F8}
begin
end;

function TXWaterShader.GetGLMirrorTextureType: Cardinal; {@009D328C}
begin
end;

function TXWaterShader.GetGLFBOSupport: Boolean; {@009D3294}
begin
end;

function TXWaterShader.GetGLSLSupport: Boolean; {@009D329C}
begin
end;

function TXWaterShader.GetGlslEnable: Boolean; {@009D32C0}
begin
end;

function TXWaterShader.GetCurrentAlpha(Value: Single): Single; {@009D32DC}
begin
end;

procedure TXWaterShader.SetDefaultProgram; {@009D3334}
begin
end;

constructor TXWaterShader.Create(AOwner: TComponent); {@009D3630}
begin
end;

destructor TXWaterShader.Destroy; {@009D36F8}
begin
end;

procedure TXWaterShader.DoRenderMirrorTexture(var rci: TRenderContextInfo); {@009D3754}
begin
end;

procedure TXWaterShader.DoApply(const AValue: TRenderContextInfo; AObject: TObject); {@009D37E4}
begin
end;

function TXWaterShader.DoUnApply(const AValue: TRenderContextInfo): Boolean; {@009D40E0}
begin
end;

procedure TXWaterShader.SetMirrorTextureSize(Index, Index2: Integer); {@009D4758}
begin
end;

procedure TXWaterShader.SetupReflectionMatrix(var rci: TRenderContextInfo); {@009D4820}
begin
end;

procedure TXWaterShader.RenderMirrorTexture(var rci: TRenderContextInfo); {@009D4888}
begin
end;

function TXWaterShader.ReflectionObjectsAdd(ABaseSceneObject: TOSWBaseSceneObject): Integer; {@009D4B18}
begin
end;

procedure TXWaterShader.ReflectionObjectsClear; {@009D4B24}
begin
end;

procedure TXWaterShader.ApplyBlendingMode(var rci: TRenderContextInfo); {@009D4B30}
begin
end;

procedure TXWaterShader.UnapplyBlendingMode(var rci: TRenderContextInfo); {@009D4CA0}
begin
end;

end.
