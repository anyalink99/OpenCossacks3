unit XWaterShader;
{$I oc3.inc}

{ Water shader of the game (native unit XWaterShader). Classes (VMT, size): TXWaterUniforms 0x853610 0x80,
  TXWaterShader 0x853768 0x240 (parent OSWTexture.TOSWShader). Layout from the port/decl skeleton (proved by the
  constructors and RTTI of the game binary); bodies translated from this repository's decomp/ recovery and checked
  against the disassembly of the game binary. Field comments give native offsets. All fields are public: the water
  manager (XWater) writes them directly, as the original did. }

interface

uses
  Classes, SysUtils, OSWContext, OSWPersistentClasses, OSWScene, OSWTexture, OSWVectorTypes, OSWGeometry,
  OSWSerializer, XShadowMap, XLightShader;

type
  TClipPlaneRec = record
    Plane: array[0..3] of Double;
  end;

  { names of the uniforms the water program receives (bit set +7C, names table 0x8FABB0) }
  TXWaterState = (wstReflectTex, wstWaveTex, wstTime, wstEyePos, wstDeepColor, wstShallowColor, wstReflectAmount,
    wstWaterAmount, wstFresnelPower, wstFresnelBias, wstHdrMultiplier, wstWaveFreq, wstWaveAmp, wstDistFactor,
    wstBumpFactor, wstTexScaleS, wstTexScaleT, wstWaveDir0, wstWaveDir1, wstFogEnabled, wstHMapTex, wstHMapWidth,
    wstHMapHeight, wstHMapMin, wstHMapMax, wstShadowed, wstShadowTex, wstShadowSize, wstShadowColor,
    wstCameraModel);
  TXWaterStates = set of TXWaterState;   { 4 bytes }

  TXWaterShader = class;

  { uniform names of the water program (native size 0x80) }
  TXWaterUniforms = class(TObject)
  public
    fReflectTex: AnsiString;                     { 04 }
    fWaveTex: AnsiString;                        { 08 }
    fTime: AnsiString;                           { 0C }
    fEyePos: AnsiString;                         { 10 }
    fDeepColor: AnsiString;                      { 14 }
    fShallowColor: AnsiString;                   { 18 }
    fReflectAmount: AnsiString;                  { 1C }
    fWaterAmount: AnsiString;                    { 20 }
    fFresnelPower: AnsiString;                   { 24 }
    fFresnelBias: AnsiString;                    { 28 }
    fHdrMultiplier: AnsiString;                  { 2C }
    fWaveFreq: AnsiString;                       { 30 }
    fWaveAmp: AnsiString;                        { 34 }
    fDistFactor: AnsiString;                     { 38 }
    fBumpFactor: AnsiString;                     { 3C }
    fTexScaleS: AnsiString;                      { 40 }
    fTexScaleT: AnsiString;                      { 44 }
    fWaveDir0: AnsiString;                       { 48 }
    fWaveDir1: AnsiString;                       { 4C }
    fFogEnabled: AnsiString;                     { 50 }
    fHMapTex: AnsiString;                        { 54 }
    fHMapWidth: AnsiString;                      { 58 }
    fHMapHeight: AnsiString;                     { 5C }
    fHMapMin: AnsiString;                        { 60 }
    fHMapMax: AnsiString;                        { 64 }
    fShadowed: AnsiString;                       { 68 }
    fShadowTex: AnsiString;                      { 6C }
    fShadowSize: AnsiString;                     { 70 }
    fShadowColor: AnsiString;                    { 74 }
    fCameraModel: AnsiString;                    { 78 }
    WaterStates: TXWaterStates;                  { 7C }
    constructor Create;                                                         { 0x853EBC }
    procedure Sub_00853AD4;                                                     { SetDefaults }
    procedure Sub_00853EF0(Source: TXWaterUniforms);                            { Assign }
    procedure Sub_00854054(var rci: TRenderContextInfo; Shader: TXWaterShader); { ApplyUniforms }
    procedure Sub_00854398(Node: TOSWParserStruct);                             { LoadFromNode }
  end;

  TXWaterShader = class(TOSWShader)
  public
    Framebuffer: TOSWFBOHandle; { 48 }
    Member1124: TOSWTextureHandle; { 4C reflection texture }
    Member1267: TOSWProgramHandle; { 50 GLSL program }
    Member1245: Boolean; { 54 }
    Member1120: Boolean; { 55 reflections on }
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
    Member1040: Cardinal; { D8 height map texture target }
    HeightMapTexUnit: Integer; { DC }
    Member1035: TOSWContextHandle; { E0 height map texture handle }
    HMapMin: Single; { E4 }
    HMapMax: Single; { E8 }
    ShadowMap: TXShadowMap; { EC }
    LightShader: TOSWShader; { F0 TXLightShader }
    ShaderUniforms: TXWaterUniforms; { F4 }
    MirrorTexUnit: Integer; { F8 }
    NormalTexUnit: Integer; { FC }
    DiffuseTexUnit: Integer; { 100 }
    BlendingMode: Byte; { 104 }
    DiffuseTexScale0: TVector; { 108 }
    DiffuseTexScale1: TVector; { 118 }
    Member1112: array[0..1] of Integer; { 128 copy of the Double Time at the last reflection }
    Member1246: Boolean; { 130 clip the reflection }
    Member1118: TClipPlaneRec; { 138 }
    Member1125: Integer; { 158 reflection width }
    Member1121: Integer; { 15C reflection height }
    NormalMapMaterial: TOSWLibMaterial; { 160 }
    DiffuseMapMaterial: TOSWLibMaterial; { 164 }
    Materials: TOSWMaterialLibrary; { 168 }
    Member1123: TPersistentObjectList; { 16C reflected objects }
    Member1117: Boolean; { 170 reflection texture must be recreated }
    Member1119: Single; { 174 reflection depth of view }
    Member1253: String; { 178 vertex program }
    Member0670: String; { 17C fragment program }
    TextureCombiners: String; { 180 }
    CustomEnable: Boolean; { 184 }
    CustomShaderID: Integer; { 188 }
    CustomUniforms: TXDynamicUniforms; { 18C }
    CustomUseUniforms: Boolean; { 190 }
    CustomReflection: Boolean; { 191 }
    CustomReflectionUnit: Integer; { 194 }
    CustomMaterial: TOSWLibMaterial; { 198 }
    CustomTexCoord: Boolean; { 19C }
    CustomTexCoordScale: Single; { 1A0 }
    CustomTexReflectMatrix: Boolean; { 1A4 }
    CustomTexReflectMatrixUnit: Integer; { 1A8 }
    Member1150: Boolean; { 1AC saved stBlend }
    Member1146: Boolean; { 1AD saved stAlphaTest }
    Member1152: Boolean; { 1AE saved stCullFace }
    Member1155: Boolean; { 1AF saved stTexture2D }
    Member1151: Byte; { 1B0 saved blend source (alpha) }
    Member1149: Byte; { 1B1 saved blend destination (alpha) }
    Member1144: Byte; { 1B2 saved alpha function }
    Member1145: Single; { 1B4 saved alpha reference }
    Member1153: array[0..3] of TVector; { 1B8 saved front material colours }
    Member1147: array[0..3] of TVector; { 1F8 saved back material colours }
    Member1154: Integer; { 238 saved front shininess }
    Member1148: Integer; { 23C saved back shininess }
    constructor Create(AOwner: TComponent); override;                          { 11: 0x85637C }
    destructor Destroy; override;                                              { 0x856444 }
    procedure Loaded; override;                                                { 3: 0x855B30 }
    procedure DoApply(var rci: TRenderContextInfo; Sender: TObject); override; { 15: 0x856530 }
    function DoUnApply(var rci: TRenderContextInfo): Boolean; override;        { 16: 0x856E2C }
    procedure Sub_00854A08(const FileName: String);                            { load the vertex program }
    procedure Sub_00854A64(const FileName: String);                            { load the fragment program }
    procedure Sub_00854AC0(var S: AnsiString);                                 { vertex program (default text) }
    procedure Sub_008551D8(var S: AnsiString);                                 { fragment program (default text) }
    procedure Sub_00855A80(const S: String);                                   { normal map material by name }
    procedure Sub_00855AB0(const S: String);                                   { diffuse map material by name }
    procedure Sub_00855AE0(const S: String);                                   { custom material by name }
    procedure Sub_00855B10(L: TOSWMaterialLibrary);                            { set the material library }
    procedure Sub_00855B38;                                                    { build the program }
    procedure Sub_00855D10;                                                    { free the program }
    procedure Sub_00855D5C;                                                    { create the frame buffer }
    procedure Sub_00855D78;                                                    { free the frame buffer }
    procedure Sub_00855D90;                                                    { create the reflection texture handle }
    procedure Sub_00855DAC;                                                    { free the reflection texture handle }
    procedure Sub_00855DC4(var rci: TRenderContextInfo);                       { allocate the reflection texture }
    procedure Sub_00855EC4;                                                    { destroy the reflection texture }
    procedure Sub_00855F00;                                                    { destroy the frame buffer }
    procedure Sub_00855F44;                                                    { destroy all handles }
    function Sub_00855FD8: Cardinal;                                           { reflection texture target }
    function Sub_00855FE0: Boolean;                                            { GL_EXT_framebuffer_object }
    function Sub_00855FE8: Boolean;                                            { GLSL supported }
    function Sub_0085600C: Boolean;                                            { shader usable }
    function Sub_00856028(A: Single): Single;                                  { depth to alpha }
    procedure Sub_00856080;                                                    { reset the parameters }
    procedure Sub_008564A0(var rci: TRenderContextInfo);                       { render the reflection }
    procedure Sub_008574A4(W, H: Integer);                                     { reflection size (powers of 2) }
    procedure Sub_0085756C(var rci: TRenderContextInfo);                       { projective texture matrix }
    procedure Sub_008575D4(var rci: TRenderContextInfo);                       { render the reflection texture }
    procedure Sub_00857864(O: TObject);                                        { add a reflected object }
    procedure Sub_00857870;                                                    { clear the reflected objects }
    procedure Sub_0085787C(var rci: TRenderContextInfo);                       { save and set the blending }
    procedure Sub_008579EC(var rci: TRenderContextInfo);                       { restore the blending }
  end;

const
  { 0x8FABB0 }
  cXWaterStateNames: array[0..29] of AnsiString = ('wstReflectTex', 'wstWaveTex', 'wstTime', 'wstEyePos',
    'wstDeepColor', 'wstShallowColor', 'wstReflectAmount', 'wstWaterAmount', 'wstFresnelPower', 'wstFresnelBias',
    'wstHdrMultiplier', 'wstWaveFreq', 'wstWaveAmp', 'wstDistFactor', 'wstBumpFactor', 'wstTexScaleS',
    'wstTexScaleT', 'wstWaveDir0', 'wstWaveDir1', 'wstFogEnabled', 'wstHMapTex', 'wstHMapWidth', 'wstHMapHeight',
    'wstHMapMin', 'wstHMapMax', 'wstShadowed', 'wstShadowTex', 'wstShadowSize', 'wstShadowColor',
    'wstCameraModel');

implementation

uses
  OSWOpenGL, OSWState, OSWUtils, ValueReader, debug, GameUnit154;

const
  GL_TEXTURE0_ = $84C0;
  GL_TEXTURE1_ = $84C1;
  GL_TEXTURE3_ = $84C3;
  GL_TEXTURE_2D_ = $DE1;
  GL_TEXTURE_MATRIX_MODE = $1702;
  GL_MODELVIEW_MODE = $1700;
  GL_CLIP_PLANE0_ = $3000;

{ ------------------------------------------------------------------ TXWaterUniforms }

{ 0x853AD4 }
procedure TXWaterUniforms.Sub_00853AD4;
begin
  fReflectTex := 'reflectionMap';
  fWaveTex := 'waveMap';
  fTime := 'time';
  fEyePos := 'eyePosition';
  fDeepColor := 'deepColor';
  fShallowColor := 'shallowColor';
  fReflectAmount := 'reflectionAmount';
  fWaterAmount := 'waterAmount';
  fFresnelPower := 'fresnelPower';
  fFresnelBias := 'fresnelBias';
  fHdrMultiplier := 'hdrMultiplier';
  fWaveFreq := 'waveFreq';
  fWaveAmp := 'waveAmp';
  fDistFactor := 'distFactor';
  fBumpFactor := 'bumpFactor';
  fTexScaleS := 'texScaleS';
  fTexScaleT := 'texScaleT';
  fWaveDir0 := 'waveDir0';
  fWaveDir1 := 'waveDir1';
  fFogEnabled := 'fogEnabled';
  fHMapTex := 'hmapTex';
  fHMapWidth := 'hmapW';
  fHMapHeight := 'hmapH';
  fHMapMin := 'hmapMin';
  fHMapMax := 'hmapMax';
  fShadowed := 'shadowed';
  fShadowTex := 'shadowMap';
  fShadowSize := 'shadowSize';
  fShadowColor := 'shadowColor';
  fCameraModel := 'cameraModel';
  WaterStates := [Low(TXWaterState)..High(TXWaterState)];   { 0x853EB8 = $3FFFFFFF }
end;

{ 0x853EBC }
constructor TXWaterUniforms.Create;
begin
  inherited Create;
  Sub_00853AD4;
end;

{ 0x853EF0 }
procedure TXWaterUniforms.Sub_00853EF0(Source: TXWaterUniforms);
begin
  if Source <> nil then
  begin
    WaterStates := Source.WaterStates;
    fReflectTex := Source.fReflectTex;
    fWaveTex := Source.fWaveTex;
    fTime := Source.fTime;
    fEyePos := Source.fEyePos;
    fDeepColor := Source.fDeepColor;
    fShallowColor := Source.fShallowColor;
    fReflectAmount := Source.fReflectAmount;
    fWaterAmount := Source.fWaterAmount;
    fFresnelPower := Source.fFresnelPower;
    fFresnelBias := Source.fFresnelBias;
    fHdrMultiplier := Source.fHdrMultiplier;
    fWaveFreq := Source.fWaveFreq;
    fWaveAmp := Source.fWaveAmp;
    fDistFactor := Source.fDistFactor;
    fBumpFactor := Source.fBumpFactor;
    fTexScaleS := Source.fTexScaleS;
    fTexScaleT := Source.fTexScaleT;
    fWaveDir0 := Source.fWaveDir0;
    fWaveDir1 := Source.fWaveDir1;
    fFogEnabled := Source.fFogEnabled;
    fHMapTex := Source.fHMapTex;
    fHMapWidth := Source.fHMapWidth;
    fHMapHeight := Source.fHMapHeight;
    fHMapMin := Source.fHMapMin;
    fHMapMax := Source.fHMapMax;
    fShadowed := Source.fShadowed;
    fShadowTex := Source.fShadowTex;
    fShadowSize := Source.fShadowSize;
    fShadowColor := Source.fShadowColor;
    fCameraModel := Source.fCameraModel;
  end;
end;

{ 0x854054 }
procedure TXWaterUniforms.Sub_00854054(var rci: TRenderContextInfo; Shader: TXWaterShader);
var
  P: TOSWProgramHandle;
  V2: TOSWUniformVector2;
begin
  P := Shader.Member1267;
  if wstReflectTex in WaterStates then P.Sub_004C0FB8(fReflectTex, Shader.MirrorTexUnit);
  if wstWaveTex in WaterStates then P.Sub_004C0FB8(fWaveTex, Shader.NormalTexUnit);
  if wstTime in WaterStates then P.Sub_004C0F90(fTime, Shader.Time * Shader.Speed);
  if wstEyePos in WaterStates then P.Sub_004C102C(fEyePos, rci.cameraPosition);
  if wstDeepColor in WaterStates then P.Sub_004C102C(fDeepColor, Shader.DeepColor);
  if wstShallowColor in WaterStates then P.Sub_004C102C(fShallowColor, Shader.ShallowColor);
  if wstReflectAmount in WaterStates then P.Sub_004C0F90(fReflectAmount, Shader.ReflectionAmount);
  if wstWaterAmount in WaterStates then P.Sub_004C0F90(fWaterAmount, Shader.WaterAmount);
  if wstFresnelPower in WaterStates then P.Sub_004C0F90(fFresnelPower, Shader.FresnelPower);
  if wstFresnelBias in WaterStates then P.Sub_004C0F90(fFresnelBias, Shader.FresnelBias);
  if wstHdrMultiplier in WaterStates then P.Sub_004C0F90(fHdrMultiplier, Shader.HDRMultiplier);
  if wstWaveFreq in WaterStates then P.Sub_004C0F90(fWaveFreq, Shader.WaveFreq);
  if wstWaveAmp in WaterStates then P.Sub_004C0F90(fWaveAmp, Shader.WaveAmp);
  if wstDistFactor in WaterStates then P.Sub_004C0F90(fDistFactor, Shader.DistFactor);
  if wstBumpFactor in WaterStates then P.Sub_004C0F90(fBumpFactor, Shader.BumpFactor);
  if wstTexScaleS in WaterStates then P.Sub_004C0F90(fTexScaleS, Shader.TexScaleS);
  if wstTexScaleT in WaterStates then P.Sub_004C0F90(fTexScaleT, Shader.TexScaleT);
  if wstWaveDir0 in WaterStates then
  begin
    V2[0] := Shader.WaveDir0[0];
    V2[1] := Shader.WaveDir0[1];
    P.Sub_004C0FDC(fWaveDir0, V2);
  end;
  if wstWaveDir1 in WaterStates then
  begin
    V2[0] := Shader.WaveDir1[0];
    V2[1] := Shader.WaveDir1[1];
    P.Sub_004C0FDC(fWaveDir1, V2);
  end;
  if wstFogEnabled in WaterStates then
  begin
    if stFog in rci.GLStates.States then
      P.Sub_004C0FB8(fFogEnabled, Ord(TOSWSceneBuffer(rci.buffer).FFogEnvironment.FogMode) + 1)
    else
      P.Sub_004C0FB8(fFogEnabled, 0);
  end;
  if (Shader.Member1035 <> nil) and (Shader.Member1035.Handle <> 0) then
  begin
    if wstHMapTex in WaterStates then P.Sub_004C0FB8(fHMapTex, Shader.HeightMapTexUnit);
    if wstHMapWidth in WaterStates then P.Sub_004C0FB8(fHMapWidth, Shader.HMapWidth);
    if wstHMapHeight in WaterStates then P.Sub_004C0FB8(fHMapHeight, Shader.HMapHeight);
    if wstHMapMin in WaterStates then P.Sub_004C0F90(fHMapMin, Shader.HMapMin);
    if wstHMapMax in WaterStates then P.Sub_004C0F90(fHMapMax, Shader.HMapMax);
  end;
  if Shader.ShadowMap <> nil then
  begin
    if wstShadowed in WaterStates then
      P.Sub_004C0FB8(fShadowed, Ord(Shader.ShadowMap.GetShadowed and (Shader.ShadowMap.GetDepthHandle <> 0)));
    if wstShadowTex in WaterStates then P.Sub_004C0FB8(fShadowTex, Shader.ShadowMap.GetDepthUnit);
    if wstShadowSize in WaterStates then P.Sub_004C0FB8(fShadowSize, Shader.ShadowMap.FViewportWidth);
    if wstShadowColor in WaterStates then P.Sub_004C102C(fShadowColor, Shader.ShadowMap.FBlendingDiffuse.FColor);
    if wstCameraModel in WaterStates then
      { light shader +C0 (condition) +24: camera model matrix }
      P.Sub_004C1058(fCameraModel, PMatrix(@TXLightShader(Shader.LightShader).FCondition.FUnknown14[4])^);
  end;
end;

{ 0x854398 }
procedure TXWaterUniforms.Sub_00854398(Node: TOSWParserStruct);
begin
  Node.Sub_00898004('fWaterStates', cXWaterStateNames, @WaterStates, 4);
  fReflectTex := Node.Sub_00896BAC('fReflectTex', fReflectTex);
  fWaveTex := Node.Sub_00896BAC('fWaveTex', fWaveTex);
  fTime := Node.Sub_00896BAC('fTime', fTime);
  fEyePos := Node.Sub_00896BAC('fEyePos', fEyePos);
  fDeepColor := Node.Sub_00896BAC('fDeepColor', fDeepColor);
  fShallowColor := Node.Sub_00896BAC('fShallowColor', fShallowColor);
  fReflectAmount := Node.Sub_00896BAC('fReflectAmount', fReflectAmount);
  fWaterAmount := Node.Sub_00896BAC('fWaterAmount', fWaterAmount);
  fFresnelPower := Node.Sub_00896BAC('fFresnelPower', fFresnelPower);
  fFresnelBias := Node.Sub_00896BAC('fFresnelBias', fFresnelBias);
  fHdrMultiplier := Node.Sub_00896BAC('fHdrMultiplier', fHdrMultiplier);
  fWaveFreq := Node.Sub_00896BAC('fWaveFreq', fWaveFreq);
  fWaveAmp := Node.Sub_00896BAC('fWaveAmp', fWaveAmp);
  fDistFactor := Node.Sub_00896BAC('fDistFactor', fDistFactor);
  fBumpFactor := Node.Sub_00896BAC('fBumpFactor', fBumpFactor);
  fTexScaleS := Node.Sub_00896BAC('fTexScaleS', fTexScaleS);
  fTexScaleT := Node.Sub_00896BAC('fTexScaleT', fTexScaleT);
  fWaveDir0 := Node.Sub_00896BAC('fWaveDir0', fWaveDir0);
  fWaveDir1 := Node.Sub_00896BAC('fWaveDir1', fWaveDir1);
  fFogEnabled := Node.Sub_00896BAC('fFogEnabled', fFogEnabled);
  fHMapTex := Node.Sub_00896BAC('fHMapTex', fHMapTex);
  fHMapWidth := Node.Sub_00896BAC('fHMapWidth', fHMapWidth);
  fHMapHeight := Node.Sub_00896BAC('fHMapHeight', fHMapHeight);
  fHMapMin := Node.Sub_00896BAC('fHMapMin', fHMapMin);
  fHMapMax := Node.Sub_00896BAC('fHMapMax', fHMapMax);
  fShadowed := Node.Sub_00896BAC('fShadowed', fShadowed);
  fShadowTex := Node.Sub_00896BAC('fShadowTex', fShadowTex);
  fShadowSize := Node.Sub_00896BAC('fShadowSize', fShadowSize);
  fShadowColor := Node.Sub_00896BAC('fShadowColor', fShadowColor);
  fCameraModel := Node.Sub_00896BAC('fCameraModel', fCameraModel);
end;

{ ------------------------------------------------------------------ TXWaterShader }

{ 0x854A08 }
procedure TXWaterShader.Sub_00854A08(const FileName: String);
begin
  Sub_00855D10;
  Member1253 := Sub_0089A764(FileName);
end;

{ 0x854A64 }
procedure TXWaterShader.Sub_00854A64(const FileName: String);
begin
  Sub_00855D10;
  Member0670 := Sub_0089A764(FileName);
end;

{ 0x854AC0 }
procedure TXWaterShader.Sub_00854AC0(var S: AnsiString);
begin
  if Length(Member1253) = 0 then
    Member1253 := 'uniform vec4 eyePosition;'#13#10 +
      'uniform float time;'#13#10 +
      'uniform float waveFreq;'#13#10 +
      'uniform float waveAmp;'#13#10 +
      'uniform float texScaleS; //0.01'#13#10 +
      'uniform float texScaleT; //0.02'#13#10 +
      'uniform vec2 waveDir0; //vec2(-1.0, 0.0)'#13#10 +
      'uniform vec2 waveDir1; //vec2(-0.7, 0.7)'#13#10 +
      'uniform int fogEnabled;'#13#10 +
      #13#10 +
      'varying vec3 eyeVector;'#13#10 +
      'varying float alphaDepth;'#13#10 +
      'varying float fogFragCoord;'#13#10 +
      #13#10 +
      '// wave functions'#13#10 +
      'struct Wave {'#13#10 +
      '  float freq;  // 2*PI / wavelength'#13#10 +
      '  float amp;   // amplitude'#13#10 +
      '  float phase; // speed*2*PI / wavelength'#13#10 +
      '  vec2 dir;'#13#10 +
      '};'#13#10 +
      #13#10 +
      'void main()'#13#10 +
      '{'#13#10 +
      '    #define NWAVES 2'#13#10 +
      '    Wave wave[NWAVES];'#13#10 +
      #13#10 +
      '    wave[0].freq  = waveFreq;'#13#10 +
      '    wave[0].amp   = waveAmp;'#13#10 +
      '    wave[0].phase = 0.5;'#13#10 +
      '    wave[0].dir   = waveDir0;'#13#10 +
      #13#10 +
      '    wave[1].freq  = 3.0*waveFreq;'#13#10 +
      '    wave[1].amp   = 0.33*waveAmp;'#13#10 +
      '    wave[1].phase = 1.7;'#13#10 +
      '    wave[1].dir   = waveDir1;'#13#10 +
      #13#10 +
      '    vec4 P = gl_Vertex;'#13#10 +
      #13#10 +
      '    // sum waves'#13#10 +
      '    float ddx = 0.0, ddy = 0.0;'#13#10 +
      '    float deriv;'#13#10 +
      '    float angle;'#13#10 +
      #13#10 +
      '    // wave synthesis using two sine waves at different frequencies and phase shift'#13#10 +
      '    for(int i = 0; i<NWAVES; ++i)'#13#10 +
      '    {'#13#10 +
      '     angle = dot(wave[i].dir, P.xz)*wave[i].freq+time*wave[i].phase;'#13#10 +
      '     P.y += wave[i].amp*sin( angle );'#13#10 +
      '     // calculate derivate of wave function'#13#10 +
      '     deriv = wave[i].freq*wave[i].amp*cos(angle);'#13#10 +
      '     ddx += deriv*wave[i].dir.x;'#13#10 +
      '     ddy += deriv*wave[i].dir.y;'#13#10 +
      '    }'#13#10 +
      #13#10 +
      '    gl_TexCoord[0] = gl_TextureMatrix[0]*P;'#13#10 +
      '    gl_TexCoord[1] = P*texScaleS+time*0.02;'#13#10 +
      '    gl_TexCoord[2] = P*texScaleT+time*0.02;'#13#10 +
      #13#10 +
      '    eyeVector = P.xyz-eyePosition.xyz;'#13#10 +
      '    gl_Position = gl_ModelViewProjectionMatrix*P;'#13#10 +
      #13#10 +
      '#vendor_ifdef ATI'#13#10 +
      '    fogFragCoord = abs(gl_Position.z);'#13#10 +
      '#vendor_else'#13#10 +
      '    fogFragCoord = length(gl_Position);'#13#10 +
      '#vendor_endif'#13#10 +
      #13#10 +
      '    alphaDepth = gl_Color.r;'#13#10 +
      #13#10 +
      '}';
  S := Member1253;
end;

{ 0x8551D8 }
procedure TXWaterShader.Sub_008551D8(var S: AnsiString);
begin
  if Length(Member0670) = 0 then
    Member0670 := 'uniform sampler2D waveMap;'#13#10 +
      '//#ifndef __GLSL_CG_DATA_TYPES'#13#10 +
      'uniform sampler2D reflectionMap;'#13#10 +
      '//#else'#13#10 +
      '//uniform sampler2DRect reflectionMap;'#13#10 +
      '//#endif'#13#10 +
      #13#10 +
      'uniform vec4 deepColor;'#13#10 +
      'uniform vec4 shallowColor;'#13#10 +
      'uniform float reflectionAmount;'#13#10 +
      'uniform float waterAmount;'#13#10 +
      'uniform float fresnelPower;'#13#10 +
      'uniform float fresnelBias;'#13#10 +
      'uniform float hdrMultiplier;'#13#10 +
      'uniform float distFactor;'#13#10 +
      'uniform float bumpFactor;'#13#10 +
      'uniform int fogEnabled;'#13#10 +
      #13#10 +
      'varying vec3 eyeVector;'#13#10 +
      'varying float alphaDepth;'#13#10 +
      'varying float fogFragCoord;'#13#10 +
      #13#10 +
      'void main()'#13#10 +
      '{'#13#10 +
      '    vec3 t0 = texture2D(waveMap, gl_TexCoord[1].xz).xyz;'#13#10 +
      '    vec3 t1 = texture2D(waveMap, gl_TexCoord[2].xz).xyz;'#13#10 +
      '    vec3 t = normalize(t0+t1-vec3(1.0, 1.0, 0.0));'#13#10 +
      #13#10 +
      '   float fDist = distFactor/length(eyeVector);'#13#10 +
      #13#10 +
      '    float facing = 1.0+eyeVector.y*fDist*(0.1-t.y*bumpFactor);'#13#10 +
      '    float fresnel = clamp(fresnelBias+pow(facing, fresnelPower), 0.0, 1.0);'#13#10 +
      #13#10 +
      '    vec2 waveJitter = t.xy*fDist;'#13#10 +
      '    waveJitter.y = abs(waveJitter.y);'#13#10 +
      #13#10 +
      '//#ifndef __GLSL_CG_DATA_TYPES'#13#10 +
      '    vec3 reflecUV = gl_TexCoord[0].xyw;'#13#10 +
      '    reflecUV.xy -= waveJitter*reflecUV.z;'#13#10 +
      '    vec4 reflecColor = texture2DProj(reflectionMap, reflecUV);'#13#10 +
      '//#else'#13#10 +
      '//    vec3 reflecUV = gl_TexCoord[0].xyw;'#13#10 +
      '//    reflecUV.xy -= waveJitter*250.0*reflecUV.z;'#13#10 +
      '//    vec4 reflecColor = texture2DRectProj(reflectionMap, reflecUV);'#13#10 +
      '//#endif'#13#10 +
      #13#10 +
      '    reflecColor.rgb *= (reflecColor.r +'#13#10 +
      '                        reflecColor.g +'#13#10 +
      '                        reflecColor.b)*hdrMultiplier;'#13#10 +
      #13#10 +
      '    vec4 waterColor = mix(shallowColor, deepColor, facing)*waterAmount;'#13#10 +
      '    reflecColor = mix(waterColor, reflecColor, fresnel)*reflectionAmount;'#13#10 +
      #13#10 +
      '    gl_FragColor = waterColor+reflecColor;'#13#10 +
      '    gl_FragColor.a = alphaDepth;'#13#10 +
      #13#10 +
      '    float fog = 1.0;'#13#10 +
      '    if (fogEnabled == 1)'#13#10 +
      '    fog = clamp((gl_Fog.end-fogFragCoord)*gl_Fog.scale, 0.0, 1.0);'#13#10 +
      '    else'#13#10 +
      '    if (fogEnabled == 2)'#13#10 +
      '    fog = clamp(exp2(-gl_Fog.density*fogFragCoord*1.442695), 0.0, 1.0);'#13#10 +
      '    else'#13#10 +
      '    if (fogEnabled == 3)'#13#10 +
      '    fog = clamp(exp2(-pow(gl_Fog.density*fogFragCoord, 2.0)*1.442695), 0.0, 1.0);'#13#10 +
      #13#10 +
      '    gl_FragColor = vec4(mix( vec3(gl_Fog.color), vec3(gl_FragColor), fog), gl_FragColor.a);'#13#10 +
      '}';
  S := Member0670;
end;

{ 0x855A80 }
procedure TXWaterShader.Sub_00855A80(const S: String);
begin
  if Materials <> nil then
    NormalMapMaterial := Materials.Sub_004F20B4(S)
  else
    NormalMapMaterial := nil;
end;

{ 0x855AB0 }
procedure TXWaterShader.Sub_00855AB0(const S: String);
begin
  if Materials <> nil then
    DiffuseMapMaterial := Materials.Sub_004F20B4(S)
  else
    DiffuseMapMaterial := nil;
end;

{ 0x855AE0 }
procedure TXWaterShader.Sub_00855AE0(const S: String);
begin
  if Materials <> nil then
    CustomMaterial := Materials.Sub_004F20B4(S)
  else
    CustomMaterial := nil;
end;

{ 0x855B10 }
procedure TXWaterShader.Sub_00855B10(L: TOSWMaterialLibrary);
begin
  Materials := L;
  NormalMapMaterial := nil;
  DiffuseMapMaterial := nil;
  CustomMaterial := nil;
end;

{ 0x855B30: TComponent.Loaded }
procedure TXWaterShader.Loaded;
begin
  inherited Loaded;
end;

{ 0x855B38 }
procedure TXWaterShader.Sub_00855B38;
var
  Failed: Boolean;
  S: AnsiString;
begin
  if Member1267 = nil then
  begin
    Member1267 := TOSWProgramHandle.CreateAndAllocate(True);
    Sub_00854AC0(S);
    Sub_00848410(Member1253);
    Sub_008551D8(S);
    Sub_00848410(Member0670);
    Failed := False;
    try
      Member1267.Sub_004C0C9C(TOSWVertexShaderHandle, Member1253, False);
    except
      Failed := True;
      Sub_008CECB0('WaterShaderVP - ' + Member1267.Sub_004C093C);
    end;
    try
      if not Failed then
        Member1267.Sub_004C0C9C(TOSWFragmentShaderHandle, Member0670, False);
    except
      Failed := True;
      Sub_008CECB0('WaterShaderFP - ' + Member1267.Sub_004C093C);
    end;
    if (not Member1267.Sub_004C0EB4) or (not Member1267.Sub_004C0EE8) or Failed then
      Sub_004B03B8;
  end;
end;

{ 0x855D10 }
procedure TXWaterShader.Sub_00855D10;
begin
  if Member1267 <> nil then
  begin
    try
      Member1267.Free;
    except
    end;
    Member1267 := nil;
  end;
end;

{ 0x855D5C }
procedure TXWaterShader.Sub_00855D5C;
begin
  if Framebuffer = nil then
    Framebuffer := TOSWFBOHandle.Create;
end;

{ 0x855D78 }
procedure TXWaterShader.Sub_00855D78;
begin
  if Framebuffer <> nil then
  begin
    Framebuffer.Free;
    Framebuffer := nil;
  end;
end;

{ 0x855D90 }
procedure TXWaterShader.Sub_00855D90;
begin
  if Member1124 = nil then
    Member1124 := TOSWTextureHandle.Create;
end;

{ 0x855DAC }
procedure TXWaterShader.Sub_00855DAC;
begin
  if Member1124 <> nil then
    Member1124.Free;
  Member1124 := nil;
end;

{ 0x855DC4 }
procedure TXWaterShader.Sub_00855DC4(var rci: TRenderContextInfo);
begin
  if Member1124 = nil then Exit;
  if Member1124.Handle <> 0 then Exit;
  Member1124.Sub_004C06C0;
  glBindTexture(Sub_00855FD8, Member1124.Handle);
  glTexParameteri(Sub_00855FD8, $2802, $812F);   { GL_TEXTURE_WRAP_S, GL_CLAMP_TO_EDGE }
  glTexParameteri(Sub_00855FD8, $2803, $812F);   { GL_TEXTURE_WRAP_T }
  glTexParameteri(Sub_00855FD8, $2801, $2601);   { GL_TEXTURE_MIN_FILTER, GL_LINEAR }
  glTexParameteri(Sub_00855FD8, $2800, $2601);   { GL_TEXTURE_MAG_FILTER }
  glTexImage2D(Sub_00855FD8, 0, $8058, Member1125, Member1121, 0, $1908, $1401, nil);  { RGBA8 }
  if not Sub_00855FE0 then Exit;
  Framebuffer.Sub_004C0710;
  Framebuffer.Sub_004C18C0(Sub_00855FD8, Member1124.Handle, Member1125, Member1121, Framebuffer.DepthBuffer,
    False);
end;

{ 0x855EC4 }
procedure TXWaterShader.Sub_00855EC4;
begin
  try
    if Member1124 <> nil then
      Member1124.Sub_004C0710;
  except
  end;
end;

{ 0x855F00 }
procedure TXWaterShader.Sub_00855F00;
begin
  try
    if (Framebuffer <> nil) and (Framebuffer.Handle <> 0) then
      Framebuffer.Sub_004C0710;
  except
  end;
end;

{ 0x855F44 }
procedure TXWaterShader.Sub_00855F44;
begin
  Sub_00855D10;
  try
    if Member1035 <> nil then
      Member1035.Sub_004C0710;
  except
  end;
  try
    if NormalMapMaterial <> nil then
      NormalMapMaterial.FMaterial.Sub_004EFD18;
  except
  end;
  Sub_00855EC4;
  Sub_00855F00;
end;

{ 0x855FD8 }
function TXWaterShader.Sub_00855FD8: Cardinal;
begin
  Result := GL_TEXTURE_2D_;
end;

{ 0x855FE0 }
function TXWaterShader.Sub_00855FE0: Boolean;
begin
  Result := GL_EXT_framebuffer_object;
end;

{ 0x855FE8 }
function TXWaterShader.Sub_00855FE8: Boolean;
begin
  if (not GL_ARB_shader_objects) or (not GL_ARB_fragment_shader) or (not GL_ARB_vertex_shader) then
  begin
    Result := False;
    Exit;
  end;
  Result := True;
end;

{ 0x85600C }
function TXWaterShader.Sub_0085600C: Boolean;
begin
  Result := Sub_00855FE8 and Member1245;
end;

{ 0x856028 }
function TXWaterShader.Sub_00856028(A: Single): Single;
begin
  if A > MaxDepth then
    A := MaxDepth
  else if A < MinDepth then
    A := MinDepth;
  Result := Sub_004A2B6C(MinAlpha, MaxAlpha, (A - MinDepth) / (MaxDepth - MinDepth));
end;

{ 0x856080 }
procedure TXWaterShader.Sub_00856080;
var
  T: TTexPoint;
begin
  Member1245 := True;
  Member1120 := True;
  MaxDepth := 1;
  MinDepth := 0;
  MaxAlpha := 1;
  MinAlpha := 0;
  DeepColor := Sub_004A21E8(0, 0, 0, 0.5);
  ShallowColor := Sub_004A21E8(0, 0, 0, 0.5);
  ReflectionAmount := 0.4;
  WaterAmount := 0.3;
  FresnelPower := 4;
  FresnelBias := 0.1;
  HDRMultiplier := 0.5;
  WaveFreq := 1;
  WaveAmp := 0.05;
  DistFactor := 2;
  BumpFactor := 0.02;
  TexScaleS := 0.4;
  TexScaleT := 0.8;
  T := Sub_004A211C(-1, 0);
  WaveDir0[0] := T.S;
  WaveDir0[1] := T.T;
  T := Sub_004A211C(-0.7, 0.7);
  WaveDir1[0] := T.S;
  WaveDir1[1] := T.T;
  Speed := 1;
  Time := 0;
  Member1112[0] := 0;
  Member1112[1] := 0;
  Member1246 := False;
  Member1118.Plane[0] := 0;
  Member1118.Plane[1] := 0;
  Member1118.Plane[2] := 0;
  Member1118.Plane[3] := 1;
  NormalMapMaterial := nil;
  DiffuseMapMaterial := nil;
  Member1119 := 50;
  CustomEnable := False;
  CustomUseUniforms := False;
  CustomShaderID := 0;
  CustomUniforms.Sub_008590D4;
  CustomReflection := False;
  CustomReflectionUnit := 0;
  CustomMaterial := nil;
  CustomTexCoord := True;
  CustomTexCoordScale := 1;
  CustomTexReflectMatrix := False;
  CustomTexReflectMatrixUnit := 0;
  HMapWidth := 0;
  HMapHeight := 0;
  Member1040 := GL_TEXTURE_2D_;
  HeightMapTexUnit := 2;
  Member1035 := nil;
  HMapMin := 0;
  HMapMax := 0;
  ShadowMap := nil;
  ShaderUniforms.Sub_00853AD4;
  MirrorTexUnit := 0;
  NormalTexUnit := 1;
  DiffuseTexUnit := 0;
  BlendingMode := 1;
  DiffuseTexScale0 := Sub_004A21E8(0.8, 0.8, 0.05, 0.05);
  DiffuseTexScale1 := Sub_004A21E8(1.6, 1.6, 0.15, 0.0165);
  TextureCombiners := 'Tex0:=Tex1*Tex0;'#13#10'Tex1:=Tex0+Col;';
end;

{ 0x85637C: the inherited constructor gets no owner, as in the game }
constructor TXWaterShader.Create(AOwner: TComponent);
begin
  inherited Create(nil);
  ShaderStyle := TOSWShaderStyle(2);
  Member1123 := TPersistentObjectList.Create;
  CustomUniforms := TXDynamicUniforms.Create;
  ShaderUniforms := TXWaterUniforms.Create;
  LightShader := nil;
  Sub_00856080;
  Sub_00855D5C;
  Sub_00855D90;
  Sub_008574A4(512, 512);
  Member1117 := False;
  Member1253 := '';
  Member0670 := '';
  TextureCombiners := '';
end;

{ 0x856444 }
destructor TXWaterShader.Destroy;
begin
  FreeAndNil(ShaderUniforms);
  FreeAndNil(CustomUniforms);
  FreeAndNil(Member1123);
  Sub_00855D10;
  Sub_00855DAC;
  Sub_00855D78;
  inherited Destroy;
end;

{ 0x8564A0 }
procedure TXWaterShader.Sub_008564A0(var rci: TRenderContextInfo);
var
  B: Boolean;
begin
  glActiveTextureARB(GL_TEXTURE3_);
  B := glIsEnabled(GL_TEXTURE_2D_);
  if B then
    glDisable(GL_TEXTURE_2D_);
  glActiveTextureARB(GL_TEXTURE0_);
  Sub_008575D4(rci);
  if B then
  begin
    glActiveTextureARB(GL_TEXTURE3_);
    glEnable(GL_TEXTURE_2D_);
    glActiveTextureARB(GL_TEXTURE0_);
  end;
  Member1112[0] := PInteger(@Time)^;
  Member1112[1] := PInteger(PByte(@Time) + 4)^;
end;

{ binds a texture on a unit like the game: unit, enable the target state, current texture, back to unit 0 }
procedure BindTex(var rci: TRenderContextInfo; TexUnit: Integer; Target, Handle: LongInt);
begin
  glActiveTextureARB(TexUnit + GL_TEXTURE0_);
  rci.GLStates.Sub_0088F040(rci.GLStates.Sub_0088FD34(Target));
  rci.GLStates.Sub_0088F8A8(TexUnit, Target, Handle);
  glActiveTextureARB(GL_TEXTURE0_);
end;

{ 0x856530 (slot 15) }
procedure TXWaterShader.DoApply(var rci: TRenderContextInfo; Sender: TObject);
var
  V: TXCustomShader;
  LS: TXLightShader;
  M1, M2: TMatrix;
  Tex: TOSWTexture;
  H, Tg: LongInt;
begin
  LS := TXLightShader(LightShader);
  if CustomEnable and GL_ARB_multitexture then
  begin
    Member1155 := stTexture2D in rci.GLStates.States;
    if Sub_0085600C and LS.Sub_0085AF44(CustomShaderID) then
    begin
      V := LS.Sub_0085AF74(CustomShaderID);
      LS.Sub_0085B184(CustomShaderID);
      LS.DoApply(rci, Self);
      if CustomUseUniforms then
      begin
        ShaderUniforms.Sub_00854054(rci, Self);
        if (V <> nil) and (3 in rci.GLStates.SpecialTags) then
          V.Sub_0085A694(CustomUniforms);
      end;
    end;
    if CustomMaterial <> nil then
    begin
      rci.currentLibMaterial := CustomMaterial;
      CustomMaterial.Sub_004F00DC(rci);
      if 2 in rci.GLStates.SpecialTags then
        CustomMaterial.FShaderTexEx.Sub_004EEC6C(rci);
    end;
    if CustomReflection and Member1120 and Sub_00855FE0 and (Member1124 <> nil) and (Member1124.Handle <> 0) then
    begin
      glActiveTextureARB(CustomReflectionUnit + GL_TEXTURE0_);
      rci.GLStates.Sub_0088F040(rci.GLStates.Sub_0088FD34(Sub_00855FD8));
      rci.GLStates.Sub_0088F8A8(CustomReflectionUnit, Sub_00855FD8, Member1124.Handle);
      glMatrixMode(GL_TEXTURE_MATRIX_MODE);
      glPushMatrix;
      Sub_0085756C(rci);
      glMatrixMode(GL_MODELVIEW_MODE);
      glActiveTextureARB(GL_TEXTURE0_);
    end;
    if CustomTexReflectMatrix then
    begin
      glActiveTextureARB(CustomTexReflectMatrixUnit + GL_TEXTURE0_);
      glMatrixMode(GL_TEXTURE_MATRIX_MODE);
      glPushMatrix;
      Sub_0085756C(rci);
      glMatrixMode(GL_MODELVIEW_MODE);
      glActiveTextureARB(GL_TEXTURE0_);
    end;
    if (Member1035 <> nil) and (Member1035.Handle <> 0) then
      BindTex(rci, HeightMapTexUnit, Member1040, Member1035.Handle);
    if (ShadowMap <> nil) and ShadowMap.GetShadowed and (ShadowMap.GetDepthHandle <> 0) then
    begin
      glActiveTextureARB(ShadowMap.GetDepthUnit + GL_TEXTURE0_);
      rci.GLStates.Sub_0088F040(rci.GLStates.Sub_0088FD34(ShadowMap.GetDepthTarget));
      H := ShadowMap.GetDepthHandle;
      Tg := ShadowMap.GetDepthTarget;
      rci.GLStates.Sub_0088F8A8(ShadowMap.GetDepthUnit, Tg, H);
      glActiveTextureARB(GL_TEXTURE0_);
    end;
  end
  else if Sub_0085600C and GL_ARB_multitexture then
  begin
    Member1155 := stTexture2D in rci.GLStates.States;
    if Member1267 = nil then
      Sub_00855B38;
    Member1267.Sub_004C0F5C;
    ShaderUniforms.Sub_00854054(rci, Self);
    if NormalMapMaterial <> nil then
    begin
      glActiveTextureARB(NormalTexUnit + GL_TEXTURE0_);
      rci.GLStates.Sub_0088F040(rci.GLStates.Sub_0088FD34(
        NormalMapMaterial.FMaterial.GetTexture.FImage.NativeTextureTarget));
      Tex := NormalMapMaterial.FMaterial.GetTexture;
      H := Tex.Sub_004ED14C;
      Tg := NormalMapMaterial.FMaterial.GetTexture.FImage.NativeTextureTarget;
      rci.GLStates.Sub_0088F8A8(NormalTexUnit, Tg, H);
      glActiveTextureARB(GL_TEXTURE0_);
    end;
    if Member1120 and Sub_00855FE0 and (Member1124 <> nil) and (Member1124.Handle <> 0) then
    begin
      glActiveTextureARB(MirrorTexUnit + GL_TEXTURE0_);
      rci.GLStates.Sub_0088F040(rci.GLStates.Sub_0088FD34(Sub_00855FD8));
      rci.GLStates.Sub_0088F8A8(MirrorTexUnit, Sub_00855FD8, Member1124.Handle);
      glMatrixMode(GL_TEXTURE_MATRIX_MODE);
      glPushMatrix;
      Sub_0085756C(rci);
      glMatrixMode(GL_MODELVIEW_MODE);
      glActiveTextureARB(GL_TEXTURE0_);
    end;
    if (Member1035 <> nil) and (Member1035.Handle <> 0) then
      BindTex(rci, HeightMapTexUnit, Member1040, Member1035.Handle);
    if (ShadowMap <> nil) and ShadowMap.GetShadowed and (ShadowMap.GetDepthHandle <> 0) then
    begin
      glActiveTextureARB(ShadowMap.GetDepthUnit + GL_TEXTURE0_);
      rci.GLStates.Sub_0088F040(rci.GLStates.Sub_0088FD34(ShadowMap.GetDepthTarget));
      H := ShadowMap.GetDepthHandle;
      Tg := ShadowMap.GetDepthTarget;
      rci.GLStates.Sub_0088F8A8(ShadowMap.GetDepthUnit, Tg, H);
      glActiveTextureARB(GL_TEXTURE0_);
    end;
    Sub_0085787C(rci);
  end
  else if DiffuseMapMaterial <> nil then
  begin
    Member1155 := stTexture2D in rci.GLStates.States;
    Member1152 := stCullFace in rci.GLStates.States;
    Member1153[0] := rci.GLStates.Sub_0088F750($404);
    Member1153[1] := rci.GLStates.Sub_0088F764($404);
    Member1153[2] := rci.GLStates.Sub_0088F778($404);
    Member1153[3] := rci.GLStates.Sub_0088F78C($404);
    Member1147[0] := rci.GLStates.Sub_0088F750($405);
    Member1147[1] := rci.GLStates.Sub_0088F764($405);
    Member1147[2] := rci.GLStates.Sub_0088F778($405);
    Member1147[3] := rci.GLStates.Sub_0088F78C($405);
    Member1154 := rci.GLStates.Sub_0088F7B4($404);
    Member1148 := rci.GLStates.Sub_0088F7B4($405);
    rci.GLStates.Sub_0088F040(stTexture2D);
    rci.GLStates.Sub_0088F8A8(0, GL_TEXTURE_2D_, DiffuseMapMaterial.FMaterial.GetTexture.Sub_004ED14C);
    glMatrixMode(GL_TEXTURE_MATRIX_MODE);
    glPushMatrix;
    M1 := IdentityHmgMatrix;
    M1[0][0] := DiffuseTexScale0[0];
    M1[1][1] := DiffuseTexScale0[1];
    M1[3][0] := Time * DiffuseTexScale0[2];
    M1[3][1] := Time * DiffuseTexScale0[3];
    glLoadMatrixf(@M1);
    glMatrixMode(GL_MODELVIEW_MODE);
    if GL_ARB_multitexture then
    begin
      glActiveTextureARB(GL_TEXTURE1_);
      rci.GLStates.Sub_0088F040(stTexture2D);
      rci.GLStates.Sub_0088F8A8(1, GL_TEXTURE_2D_, DiffuseMapMaterial.FMaterial.GetTexture.Sub_004ED14C);
      glMatrixMode(GL_TEXTURE_MATRIX_MODE);
      glPushMatrix;
      M2 := IdentityHmgMatrix;
      M2[0][0] := DiffuseTexScale1[0];
      M2[1][1] := DiffuseTexScale1[1];
      M2[3][0] := Time * DiffuseTexScale1[2];
      M2[3][1] := Time * DiffuseTexScale1[3];
      glLoadMatrixf(@M2);
      glMatrixMode(GL_MODELVIEW_MODE);
      glActiveTextureARB(GL_TEXTURE0_);
      GameUnit154.Sub_00545880(TextureCombiners);
    end;
    Sub_0085787C(rci);
    rci.GLStates.Sub_0088EFE8(stCullFace);
    rci.GLStates.Sub_0088F4EC(OSWTexture.clrBlack, DeepColor, ShallowColor, OSWTexture.clrBlack, $40);
  end;
end;

{ unbinds a texture on a unit like the game: unit, current texture 0, disable the target state, back to unit 0 }
procedure UnbindTex(var rci: TRenderContextInfo; TexUnit: Integer; Target: LongInt);
begin
  glActiveTextureARB(TexUnit + GL_TEXTURE0_);
  rci.GLStates.Sub_0088F8A8(TexUnit, Target, 0);
  rci.GLStates.Sub_0088F088(rci.GLStates.Sub_0088FD34(Target));
  glActiveTextureARB(GL_TEXTURE0_);
end;

procedure UnbindTexMatrix(var rci: TRenderContextInfo; TexUnit: Integer; Target: LongInt);
begin
  glActiveTextureARB(TexUnit + GL_TEXTURE0_);
  rci.GLStates.Sub_0088F8A8(TexUnit, Target, 0);
  rci.GLStates.Sub_0088F088(rci.GLStates.Sub_0088FD34(Target));
  glMatrixMode(GL_TEXTURE_MATRIX_MODE);
  glPopMatrix;
  glMatrixMode(GL_MODELVIEW_MODE);
  glActiveTextureARB(GL_TEXTURE0_);
end;

{ 0x856E2C (slot 16): always answers False }
function TXWaterShader.DoUnApply(var rci: TRenderContextInfo): Boolean;
var
  LS: TXLightShader;
begin
  Result := False;
  LS := TXLightShader(LightShader);
  if CustomEnable and GL_ARB_multitexture then
  begin
    if (ShadowMap <> nil) and ShadowMap.GetShadowed and (ShadowMap.GetDepthHandle <> 0) then
      UnbindTex(rci, ShadowMap.GetDepthUnit, ShadowMap.GetDepthTarget);
    if (Member1035 <> nil) and (Member1035.Handle <> 0) then
      UnbindTex(rci, HeightMapTexUnit, Member1040);
    if CustomTexReflectMatrix then
    begin
      glActiveTextureARB(CustomTexReflectMatrixUnit + GL_TEXTURE0_);
      glMatrixMode(GL_TEXTURE_MATRIX_MODE);
      glPopMatrix;
      glMatrixMode(GL_MODELVIEW_MODE);
      glActiveTextureARB(GL_TEXTURE0_);
    end;
    if CustomReflection and Member1120 and Sub_00855FE0 and (Member1124 <> nil) and (Member1124.Handle <> 0) then
      UnbindTexMatrix(rci, CustomReflectionUnit, Sub_00855FD8);
    if CustomMaterial <> nil then
    begin
      if 2 in rci.GLStates.SpecialTags then
        CustomMaterial.FShaderTexEx.Sub_004EECC8(rci);
      CustomMaterial.Sub_004F025C(rci);
      rci.currentLibMaterial := nil;
    end;
    if Sub_0085600C and LS.Sub_0085AF44(CustomShaderID) then
      LS.DoUnApply(rci);
    if Member1117 and Sub_00855FE0 and (rci.drawState = TDrawState(2)) and (Member1124 <> nil) and
      (Member1124.Handle <> 0) then
    begin
      Sub_00855EC4;
      Sub_00855F00;
      Member1117 := False;
    end;
    rci.GLStates.Sub_0088F0D0(stTexture2D, Member1155);
  end
  else if Sub_0085600C and GL_ARB_multitexture then
  begin
    Sub_008579EC(rci);
    if (ShadowMap <> nil) and ShadowMap.GetShadowed and (ShadowMap.GetDepthHandle <> 0) then
      UnbindTex(rci, ShadowMap.GetDepthUnit, ShadowMap.GetDepthTarget);
    if (Member1035 <> nil) and (Member1035.Handle <> 0) then
      UnbindTex(rci, HeightMapTexUnit, Member1040);
    if Member1120 and Sub_00855FE0 and (Member1124 <> nil) and (Member1124.Handle <> 0) then
      UnbindTexMatrix(rci, MirrorTexUnit, Sub_00855FD8);
    if NormalMapMaterial <> nil then
    begin
      glActiveTextureARB(NormalTexUnit + GL_TEXTURE0_);
      rci.GLStates.Sub_0088F8A8(NormalTexUnit,
        NormalMapMaterial.FMaterial.GetTexture.FImage.NativeTextureTarget, 0);
      rci.GLStates.Sub_0088F088(rci.GLStates.Sub_0088FD34(
        NormalMapMaterial.FMaterial.GetTexture.FImage.NativeTextureTarget));
      glActiveTextureARB(GL_TEXTURE0_);
    end;
    Member1267.Sub_004C0F6C;
    if Member1117 and Sub_00855FE0 and (rci.drawState = TDrawState(2)) and (Member1124 <> nil) and
      (Member1124.Handle <> 0) then
    begin
      Sub_00855EC4;
      Sub_00855F00;
      Member1117 := False;
    end;
    rci.GLStates.Sub_0088F0D0(stTexture2D, Member1155);
  end
  else if DiffuseMapMaterial <> nil then
  begin
    rci.GLStates.Sub_0088F3E8($404, Member1153[0], Member1153[1], Member1153[2], Member1153[3], Member1154);
    rci.GLStates.Sub_0088F3E8($405, Member1147[0], Member1147[1], Member1147[2], Member1147[3], Member1148);
    rci.GLStates.Sub_0088F0E0(stCullFace, Member1152);
    Sub_008579EC(rci);
    if GL_ARB_multitexture then
    begin
      glActiveTextureARB(GL_TEXTURE1_);
      rci.GLStates.Sub_0088F8A8(1, GL_TEXTURE_2D_, 0);
      rci.GLStates.Sub_0088F088(stTexture2D);
      glMatrixMode(GL_TEXTURE_MATRIX_MODE);
      glPopMatrix;
      glMatrixMode(GL_MODELVIEW_MODE);
      glActiveTextureARB(GL_TEXTURE0_);
    end;
    rci.GLStates.Sub_0088F8A8(0, GL_TEXTURE_2D_, 0);
    rci.GLStates.Sub_0088F088(stTexture2D);
    glMatrixMode(GL_TEXTURE_MATRIX_MODE);
    glPopMatrix;
    glMatrixMode(GL_MODELVIEW_MODE);
    rci.GLStates.Sub_0088F0D0(stTexture2D, Member1155);
  end;
end;

{ 0x8574A4: only powers of two are taken }
procedure TXWaterShader.Sub_008574A4(W, H: Integer);
begin
  if (W <> Member1125) or (H <> Member1121) then
    if Sub_004A69D8(Ln(W) / Ln(2)) = 0 then
      if Sub_004A69D8(Ln(H) / Ln(2)) = 0 then
      begin
        Member1125 := W;
        Member1121 := H;
        Sub_00855F00;
        Sub_00855EC4;
      end;
end;

{ 0x85756C }
procedure TXWaterShader.Sub_0085756C(var rci: TRenderContextInfo);
begin
  glLoadIdentity;
  glTranslatef(0.5, 0.5, 0);
  glScalef(0.5, 0.5, 0);
  TOSWScene(rci.scene).FCurrentGLCamera.Sub_004CDD9C(TOSWSceneBuffer(rci.buffer).FViewPort, rci.viewPortSize.cx,
    rci.viewPortSize.cy, $60);
  TOSWScene(rci.scene).FCurrentGLCamera.Sub_004CDBDC;
  glScalef(1, -1, 1);
end;

{ 0x8575D4 }
procedure TXWaterShader.Sub_008575D4(var rci: TRenderContextInfo);
var
  O: TObject;
  CCW, ClipOn: Boolean;
  SavedClip: array[0..3] of Double;
  M: TMatrix;
  R: TRectangle;
  Cam: TOSWCamera;
  ScaleX, ScaleY, SavedDepth, SavedNear: Single;
begin
  if CustomEnable and not CustomReflection then Exit;
  if not Member1120 then Exit;
  if not GL_ARB_multitexture then Exit;
  if not Sub_00855FE0 then Exit;
  if not Sub_00855FE8 then Exit;
  Sub_008574A4(Member1125, Member1121);
  if Member1124.Handle = 0 then
  begin
    Sub_00855EC4;
    O := rci.GLStates.Sub_0088F2B8;
    if O <> nil then
      rci.GLStates.Sub_0088F318(O);
    Sub_00855DC4(rci);
    if O <> nil then
      rci.GLStates.Sub_0088F2D0(O);
  end;
  CCW := rci.GLStates.Sub_0088F9F4;
  glGetClipPlane(GL_CLIP_PLANE0_, @SavedClip[0]);
  ClipOn := stClipPlane0 in rci.GLStates.States;
  glPushMatrix;
  M := Sub_004A84A0(NullVector, YVector);
  R.Left := 0;
  R.Top := 0;
  R.Width := Member1125;
  R.Height := Member1121;
  Cam := TOSWScene(rci.scene).FCurrentGLCamera;
  ScaleX := Cam.FSceneScaleX;
  ScaleY := Cam.FSceneScaleY;
  Cam.SetSceneScaleX(Member1125 / rci.viewPortSize.cx * ScaleX);
  TOSWScene(rci.scene).FCurrentGLCamera.SetSceneScaleY(Member1121 / rci.viewPortSize.cy * ScaleY);
  Cam := TOSWScene(rci.scene).FCurrentGLCamera;
  SavedDepth := Cam.FDepthOfView;
  SavedNear := Cam.FNearPlane;
  Cam.SetDepthOfView(Member1119);
  rci.GLStates.Sub_0088F2D0(Framebuffer);
  if Member1246 then
  begin
    glClear($100);   { GL_DEPTH_BUFFER_BIT }
    rci.GLStates.Sub_0088F9B4;
    glClipPlane(GL_CLIP_PLANE0_, @Member1118.Plane[0]);
    rci.GLStates.Sub_0088EF90(stClipPlane0);
  end;
  rci.GLStates.F110 := 1;
  TOSWScene(rci.scene).FCurrentGLCamera.Sub_004CE23C(R, $60, Member1123, rci, True, M, True);
  rci.GLStates.F110 := 0;
  if Member1246 then
  begin
    if CCW then
      rci.GLStates.Sub_0088F9D4
    else
      rci.GLStates.Sub_0088F9B4;
    rci.GLStates.Sub_0088F0E0(stClipPlane0, ClipOn);
    glClipPlane(GL_CLIP_PLANE0_, @SavedClip[0]);
  end;
  rci.GLStates.Sub_0088F318(Framebuffer);
  Cam := TOSWScene(rci.scene).FCurrentGLCamera;
  Cam.FNearPlane := SavedNear;
  Cam.SetDepthOfView(SavedDepth);
  TOSWScene(rci.scene).FCurrentGLCamera.SetSceneScaleX(ScaleX);
  TOSWScene(rci.scene).FCurrentGLCamera.SetSceneScaleY(ScaleY);
  glPopMatrix;
end;

{ 0x857864 }
procedure TXWaterShader.Sub_00857864(O: TObject);
begin
  Member1123.Sub_0089DD90(O);
end;

{ 0x857870 }
procedure TXWaterShader.Sub_00857870;
begin
  Member1123.Clear;
end;

{ 0x85787C }
procedure TXWaterShader.Sub_0085787C(var rci: TRenderContextInfo);
begin
  if not rci.ignoreBlendingRequests then
  begin
    Member1150 := stBlend in rci.GLStates.States;
    Member1146 := stAlphaTest in rci.GLStates.States;
    Member1151 := Ord(rci.GLStates.BlendSrcAlpha);
    Member1149 := Ord(rci.GLStates.BlendDstAlpha);
    Member1144 := Ord(rci.GLStates.AlphaFunc);
    Member1145 := rci.GLStates.AlphaRef;
    case BlendingMode of
      0:
        begin
          rci.GLStates.Sub_0088F148(stBlend);
          rci.GLStates.Sub_0088F148(stAlphaTest);
        end;
      1:
        begin
          rci.GLStates.Sub_0088F0F0(stBlend);
          rci.GLStates.Sub_0088FB78(Byte(6), Byte(7));
        end;
      2:
        begin
          rci.GLStates.Sub_0088F0F0(stBlend);
          rci.GLStates.Sub_0088FB78(Byte(6), Byte(1));
        end;
      3:
        begin
          rci.GLStates.Sub_0088F148(stBlend);
          rci.GLStates.Sub_0088F148(stAlphaTest);
          rci.GLStates.Sub_0088F0F0(stAlphaTest);
          rci.GLStates.Sub_0088FB34(Byte(7), 0.5);
        end;
      4:
        begin
          rci.GLStates.Sub_0088F148(stBlend);
          rci.GLStates.Sub_0088F148(stAlphaTest);
          rci.GLStates.Sub_0088F0F0(stAlphaTest);
          rci.GLStates.Sub_0088FB34(Byte(7), 1);
        end;
      5:
        begin
          rci.GLStates.Sub_0088F0F0(stBlend);
          rci.GLStates.Sub_0088FB78(Byte(4), Byte(0));
        end;
    else
      Sub_008CE250(False, '');
    end;
  end;
end;

{ 0x8579EC }
procedure TXWaterShader.Sub_008579EC(var rci: TRenderContextInfo);
begin
  if not rci.ignoreBlendingRequests then
  begin
    rci.GLStates.Sub_0088F0E0(stBlend, Member1150);
    rci.GLStates.Sub_0088F0E0(stAlphaTest, Member1146);
    rci.GLStates.Sub_0088FB78(Member1151, Member1149);
    rci.GLStates.Sub_0088FB34(Member1144, Member1145);
  end;
end;

end.
