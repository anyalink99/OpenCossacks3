unit XWaterShader;

interface

uses OSWScene, OSWVectorTypes, Classes, OSWGeometry, OSWTexture, OSWSerializer, OSWContext, OSWPersistentClasses, OSWState, XLightShader, XShadowMap;

type
  TXWaterState = (wstReflectTex, wstWaveTex, wstTime, wstEyePos, wstDeepColor, wstShallowColor, wstReflectAmount, wstWaterAmount, wstFresnelPower, wstFresnelBias, wstHdrMultiplier, wstWaveFreq, wstWaveAmp, wstDistFactor, wstBumpFactor, wstTexScaleS, wstTexScaleT, wstWaveDir0, wstWaveDir1, wstFogEnabled, wstHMapTex, wstHMapWidth, wstHMapHeight, wstHMapMin, wstHMapMax, wstShadowed, wstShadowTex, wstShadowSize, wstShadowColor, wstCameraModel); // @size $01
  TXWaterStates = set of TXWaterState; // @size $04

  TXUnderWaterDepthEvent = procedure(const x, y, z: Single; var depth: Single) of object;
  TXWaterShader = class;

  TXWaterUniforms = class(TObject) // @size $80
  private
    FCachedProgram: Integer;
    FCachedLocations: array[TXWaterState] of Integer;
  public
    ReflectTex: AnsiString; // @offset $04
    WaveTex: AnsiString; // @offset $08
    Time: AnsiString; // @offset $0C
    EyePos: AnsiString; // @offset $10
    DeepColor: AnsiString; // @offset $14
    ShallowColor: AnsiString; // @offset $18
    ReflectAmount: AnsiString; // @offset $1C
    WaterAmount: AnsiString; // @offset $20
    FresnelPower: AnsiString; // @offset $24
    FresnelBias: AnsiString; // @offset $28
    HdrMultiplier: AnsiString; // @offset $2C
    WaveFreq: AnsiString; // @offset $30
    WaveAmp: AnsiString; // @offset $34
    DistFactor: AnsiString; // @offset $38
    BumpFactor: AnsiString; // @offset $3C
    TexScaleS: AnsiString; // @offset $40
    TexScaleT: AnsiString; // @offset $44
    WaveDir0: AnsiString; // @offset $48
    WaveDir1: AnsiString; // @offset $4C
    FogEnabled: AnsiString; // @offset $50
    HMapTex: AnsiString; // @offset $54
    HMapWidth: AnsiString; // @offset $58
    HMapHeight: AnsiString; // @offset $5C
    HMapMin: AnsiString; // @offset $60
    HMapMax: AnsiString; // @offset $64
    Shadowed: AnsiString; // @offset $68
    ShadowTex: AnsiString; // @offset $6C
    ShadowSize: AnsiString; // @offset $70
    ShadowColor: AnsiString; // @offset $74
    CameraModel: AnsiString; // @offset $78
    States: TXWaterStates; // @offset $7C
    procedure Bind(var RCI: TRenderContextInfo; Shader: TXWaterShader); // @addr $854054
    procedure Default; // @addr $853AD4
    procedure Assign(Source: TXWaterUniforms); // @addr $853EF0
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $854398
    procedure InvalidateCache;
    constructor Create; // @addr $853EBC
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
  end;

  TXWaterShader = class(TOSWShader) // @size $240
  public
    procedure DoApply(var RCI: TRenderContextInfo; Sender: TObject); override; // @addr $856530 @slot $3C
    function DoUnApply(var RCI: TRenderContextInfo): Boolean; override; // @addr $856E2C @slot $40
    procedure PushUniform; override;
    procedure PopUniform; override;
    function GetAttribLocation(const Name: AnsiString): Integer; override;
    function GetUniformLocation(const Name: AnsiString): Integer; override;
    procedure Loaded; override; // @addr $855B30 @slot $0C
    function GenerateVPProgram: AnsiString; // @addr $854AC0
    function GenerateFPProgram: AnsiString; // @addr $8551D8
    procedure CreateReflectionProgram; // @addr $855B38
    procedure DoRenderMirrorTexture(var RCI: TRenderContextInfo); // @addr $8564A0
    procedure SetupReflectionMatrix(var RCI: TRenderContextInfo); // @addr $85756C
    procedure RenderMirrorTexture(var RCI: TRenderContextInfo); // @addr $8575D4
    procedure ApplyBlendingMode(var RCI: TRenderContextInfo); // @addr $85787C
    procedure UnApplyBlendingMode(var RCI: TRenderContextInfo); // @addr $8579EC
    procedure DoDestroyHandles; // @addr $855F44
    procedure DestroyReflectionProgram; // @addr $855D10
    procedure CreateFrameBufferObject; // @addr $855D5C
    procedure DestroyFrameBufferObject; // @addr $855D78
    procedure CreateMirrorTexture; // @addr $855D90
    procedure DestroyMirrorTexture; // @addr $855DAC
    procedure DoAllocateMirrorTextureHandle(var RCI: TRenderContextInfo); // @addr $855DC4
    procedure DoDestroyMirrorTextureHandle; // @addr $855EC4
    procedure DoDestroyFrameBufferObjectHandle; // @addr $855F00
    function GetGLMirrorTextureType: Cardinal; // @addr $855FD8
    procedure SetNormalMapLibMaterialName(const Name: AnsiString); // @addr $855A80
    procedure SetDiffuseMapLibMaterialName(const Name: AnsiString); // @addr $855AB0
    procedure SetCustomLibMaterialName(const Name: AnsiString); // @addr $855AE0
    procedure SetMirrorTextureSize(Width, Height: Integer); // @addr $8574A4
    destructor Destroy; override; // @addr $856444
    function GetCurrentAlpha(Depth: Single): Single; // @addr $856028
    function GetGLSLSupport: Boolean; // @addr $855FE8
    function GetGLFBOSupport: Boolean; // @addr $855FE0
    procedure LoadFragmentProgram(const Value: AnsiString); // @addr $854A64
    procedure LoadVertexProgram(const Value: AnsiString); // @addr $854A08
    function GetGLSLEnable: Boolean; // @addr $85600C
    procedure SetDefaultProgram; // @addr $856080
    procedure SetMaterialLibrary(Value: TOSWMaterialLibrary); // @addr $855B10
    constructor Create(AOwner: TComponent); override; // @addr $85637C
  public
    Framebuffer: TOSWFBOHandle; // @offset $48
    ReflectionTexture: TOSWTextureHandle; // @offset $4C
    WaterProgram: TOSWProgramHandle; // @offset $50
    UseProgram: Boolean; // @offset $54
    ReflectionEnabled: Boolean; // @offset $55
    MaxDepth: Single; // @offset $58
    MinDepth: Single; // @offset $5C
    MaxAlpha: Single; // @offset $60
    MinAlpha: Single; // @offset $64
    DeepColor: TVector; // @offset $68
    ShallowColor: TVector; // @offset $78
    ReflectionAmount: Single; // @offset $88
    WaterAmount: Single; // @offset $8C
    FresnelPower: Single; // @offset $90
    FresnelBias: Single; // @offset $94
    HDRMultiplier: Single; // @offset $98
    WaveFreq: Single; // @offset $9C
    WaveAmp: Single; // @offset $A0
    DistFactor: Single; // @offset $A4
    BumpFactor: Single; // @offset $A8
    TexScaleS: Single; // @offset $AC
    TexScaleT: Single; // @offset $B0
    WaveDir0: TVector2f; // @offset $B4
    WaveDir1: TVector2f; // @offset $BC
    Speed: Single; // @offset $C4
    Time: Double; // @offset $C8
    HMapWidth: Integer; // @offset $D0
    HMapHeight: Integer; // @offset $D4
    HMapTarget: Cardinal; // @offset $D8
    HeightMapTexUnit: Integer; // @offset $DC
    HeightMapTexture: TOSWContextHandle; // @offset $E0
    HMapMin: Single; // @offset $E4
    HMapMax: Single; // @offset $E8
    ShadowMap: TXShadowMap; // @offset $EC
    LightShader: TXLightShader; // @offset $F0
    ShaderUniforms: TXWaterUniforms; // @offset $F4
    MirrorTexUnit: Integer; // @offset $F8
    NormalTexUnit: Integer; // @offset $FC
    DiffuseTexUnit: Integer; // @offset $100
    BlendingMode: TBlendingMode; // @offset $104
    DiffuseTexScale0: TVector; // @offset $108
    DiffuseTexScale1: TVector; // @offset $118
    PreviousTime: Double; // @offset $128
    UseReflection: Boolean; // @offset $130
    ReflectionClipPlane: TVector4d; // @offset $138
    ReflectionWidth: Integer; // @offset $158
    ReflectionHeight: Integer; // @offset $15C
    NormalMapMaterial: TOSWLibMaterial; // @offset $160
    DiffuseMapMaterial: TOSWLibMaterial; // @offset $164
    Materials: TOSWMaterialLibrary; // @offset $168
    function ReflectionObjectsAdd(Value: TOSWBaseSceneObject): Integer; // @addr $857864
    procedure ReflectionObjectsClear; // @addr $857870
  public
    ReflectionObjects: TPersistentObjectList; // @offset $16C
    ReflectionActive: Boolean; // @offset $170
    ReflectionDistance: Single; // @offset $174
    VertexProgramSource: AnsiString; // @offset $178
    FragmentProgramSource: AnsiString; // @offset $17C
    TextureCombiners: AnsiString; // @offset $180
    CustomEnable: Boolean; // @offset $184
    CustomShaderID: Integer; // @offset $188
    CustomUniforms: TXDynamicUniforms; // @offset $18C
    CustomUseUniforms: Boolean; // @offset $190
    CustomReflection: Boolean; // @offset $191
    CustomReflectionUnit: Integer; // @offset $194
    CustomMaterial: TOSWLibMaterial; // @offset $198
    CustomTexCoord: Boolean; // @offset $19C
    CustomTexCoordScale: Single; // @offset $1A0
    CustomTexReflectMatrix: Boolean; // @offset $1A4
    CustomTexReflectMatrixUnit: Integer; // @offset $1A8
    SavedBlendEnabled: Boolean; // @offset $1AC
    SavedAlphaTestEnabled: Boolean; // @offset $1AD
    SavedCullFaceEnabled: Boolean; // @offset $1AE
    SavedTextureEnabled: Boolean; // @offset $1AF
    SavedBlendSource: TBlendFunction; // @offset $1B0
    SavedBlendDestination: TDstBlendFunction; // @offset $1B1
    SavedAlphaFunction: TComparisonFunction; // @offset $1B2
    SavedAlphaReference: Single; // @offset $1B4
    SavedFrontColors: TOSWMaterialColors; // @offset $1B8
    SavedBackColors: TOSWMaterialColors; // @offset $1F8
    SavedFrontShininess: Integer; // @offset $238
    SavedBackShininess: Integer; // @offset $23C
    procedure SetFPCode(const Value: AnsiString); // @unbound
    procedure SetVPCode(const Value: AnsiString); // @unbound
    function GetNormalMapLibMaterialName: AnsiString; // @unbound
    function GetDiffuseMapLibMaterialName: AnsiString; // @unbound
    function GetCustomLibMaterialName: AnsiString; // @unbound
    procedure DoAllocateFrameBufferObjectHandle; // @unbound
    function GetGLMaxTextureUnits: Integer; // @unbound
    function GetGLTextureRectSupport: Boolean; // @unbound
    function ReflectionObjectsCount: Integer; // @unbound
    function ReflectionObjectsIndexOf(Value: TOSWBaseSceneObject): Integer; // @unbound
    procedure ReflectionObjectsDelete(Index: Integer); // @unbound
    procedure ReflectionObjectsRemove(Value: TOSWBaseSceneObject); // @unbound
    function ReflectionObjectsGet(Index: Integer): TOSWBaseSceneObject; // @unbound
    procedure ReflectionObjectsSet(Index: Integer; Value: TOSWBaseSceneObject); // @unbound
  end;

implementation

uses XMisc, OSWUtils, SysUtils, Math, OSWOpenGL, OSWXOpenGL, OSWTextureCombiners, debug;

const
  WaterTexture2D = $0DE1;
  WaterTextureUnit0 = $84C0;
  WaterTextureUnit3 = $84C3;
  WaterClipPlane = $3000;
  WaterDepthBufferBit = $0100;

  WaterUniformNames: array[TXWaterState] of AnsiString = (
    'wstReflectTex', 'wstWaveTex', 'wstTime', 'wstEyePos',
    'wstDeepColor', 'wstShallowColor', 'wstReflectAmount', 'wstWaterAmount',
    'wstFresnelPower', 'wstFresnelBias', 'wstHdrMultiplier', 'wstWaveFreq',
    'wstWaveAmp', 'wstDistFactor', 'wstBumpFactor', 'wstTexScaleS',
    'wstTexScaleT', 'wstWaveDir0', 'wstWaveDir1', 'wstFogEnabled',
    'wstHMapTex', 'wstHMapWidth', 'wstHMapHeight', 'wstHMapMin',
    'wstHMapMax', 'wstShadowed', 'wstShadowTex', 'wstShadowSize',
    'wstShadowColor', 'wstCameraModel'); // @addr $8FABB0


{ @routine $853AD4 TXWaterUniforms_Default }
procedure TXWaterUniforms.Default;
begin
  ReflectTex := 'reflectionMap';
  WaveTex := 'waveMap';
  Time := 'time';
  EyePos := 'eyePosition';
  DeepColor := 'deepColor';
  ShallowColor := 'shallowColor';
  ReflectAmount := 'reflectionAmount';
  WaterAmount := 'waterAmount';
  FresnelPower := 'fresnelPower';
  FresnelBias := 'fresnelBias';
  HdrMultiplier := 'hdrMultiplier';
  WaveFreq := 'waveFreq';
  WaveAmp := 'waveAmp';
  DistFactor := 'distFactor';
  BumpFactor := 'bumpFactor';
  TexScaleS := 'texScaleS';
  TexScaleT := 'texScaleT';
  WaveDir0 := 'waveDir0';
  WaveDir1 := 'waveDir1';
  FogEnabled := 'fogEnabled';
  HMapTex := 'hmapTex';
  HMapWidth := 'hmapW';
  HMapHeight := 'hmapH';
  HMapMin := 'hmapMin';
  HMapMax := 'hmapMax';
  Shadowed := 'shadowed';
  ShadowTex := 'shadowMap';
  ShadowSize := 'shadowSize';
  ShadowColor := 'shadowColor';
  CameraModel := 'cameraModel';
  States := [Low(TXWaterState)..High(TXWaterState)];
  InvalidateCache;
end;
{ @end $853AD4 }

procedure TXWaterUniforms.InvalidateCache;
begin
  FCachedProgram := 0;
end;

{ @routine $853EBC TXWaterUniforms_Create }
constructor TXWaterUniforms.Create;
begin
  Default;
end;
{ @end $853EBC }

{ @routine $853EF0 TXWaterUniforms_Assign }
procedure TXWaterUniforms.Assign(Source: TXWaterUniforms);
begin
  if Assigned(Source) then
  begin
    States := Source.States;
    ReflectTex := Source.ReflectTex;
    WaveTex := Source.WaveTex;
    Time := Source.Time;
    EyePos := Source.EyePos;
    DeepColor := Source.DeepColor;
    ShallowColor := Source.ShallowColor;
    ReflectAmount := Source.ReflectAmount;
    WaterAmount := Source.WaterAmount;
    FresnelPower := Source.FresnelPower;
    FresnelBias := Source.FresnelBias;
    HdrMultiplier := Source.HdrMultiplier;
    WaveFreq := Source.WaveFreq;
    WaveAmp := Source.WaveAmp;
    DistFactor := Source.DistFactor;
    BumpFactor := Source.BumpFactor;
    TexScaleS := Source.TexScaleS;
    TexScaleT := Source.TexScaleT;
    WaveDir0 := Source.WaveDir0;
    WaveDir1 := Source.WaveDir1;
    FogEnabled := Source.FogEnabled;
    HMapTex := Source.HMapTex;
    HMapWidth := Source.HMapWidth;
    HMapHeight := Source.HMapHeight;
    HMapMin := Source.HMapMin;
    HMapMax := Source.HMapMax;
    Shadowed := Source.Shadowed;
    ShadowTex := Source.ShadowTex;
    ShadowSize := Source.ShadowSize;
    ShadowColor := Source.ShadowColor;
    CameraModel := Source.CameraModel;
    InvalidateCache;
  end;
end;
{ @end $853EF0 }

{ @routine $854054 TXWaterUniforms_Bind }
procedure TXWaterUniforms.Bind(var RCI: TRenderContextInfo; Shader: TXWaterShader);
var
  Prog: TOSWProgramHandle;
  Applied: TXCustomShader;
begin
  if Shader = nil then Exit;
  Prog := Shader.WaterProgram;
  if (Prog = nil) and Shader.CustomEnable and Assigned(Shader.LightShader) then
  begin
    Applied := Shader.LightShader.GetAppliedShader;
    if Applied <> nil then
      Prog := Applied.FProgramHandle;
  end;
  if (Prog = nil) or (Prog.Handle = 0) then Exit;

  if FCachedProgram <> Prog.Handle then
  begin
    FCachedLocations[wstReflectTex] := Prog.GetUniformLocation(ReflectTex);
    FCachedLocations[wstWaveTex] := Prog.GetUniformLocation(WaveTex);
    FCachedLocations[wstTime] := Prog.GetUniformLocation(Time);
    FCachedLocations[wstEyePos] := Prog.GetUniformLocation(EyePos);
    FCachedLocations[wstDeepColor] := Prog.GetUniformLocation(DeepColor);
    FCachedLocations[wstShallowColor] := Prog.GetUniformLocation(ShallowColor);
    FCachedLocations[wstReflectAmount] := Prog.GetUniformLocation(ReflectAmount);
    FCachedLocations[wstWaterAmount] := Prog.GetUniformLocation(WaterAmount);
    FCachedLocations[wstFresnelPower] := Prog.GetUniformLocation(FresnelPower);
    FCachedLocations[wstFresnelBias] := Prog.GetUniformLocation(FresnelBias);
    FCachedLocations[wstHdrMultiplier] := Prog.GetUniformLocation(HdrMultiplier);
    FCachedLocations[wstWaveFreq] := Prog.GetUniformLocation(WaveFreq);
    FCachedLocations[wstWaveAmp] := Prog.GetUniformLocation(WaveAmp);
    FCachedLocations[wstDistFactor] := Prog.GetUniformLocation(DistFactor);
    FCachedLocations[wstBumpFactor] := Prog.GetUniformLocation(BumpFactor);
    FCachedLocations[wstTexScaleS] := Prog.GetUniformLocation(TexScaleS);
    FCachedLocations[wstTexScaleT] := Prog.GetUniformLocation(TexScaleT);
    FCachedLocations[wstWaveDir0] := Prog.GetUniformLocation(WaveDir0);
    FCachedLocations[wstWaveDir1] := Prog.GetUniformLocation(WaveDir1);
    FCachedLocations[wstFogEnabled] := Prog.GetUniformLocation(FogEnabled);
    FCachedLocations[wstHMapTex] := Prog.GetUniformLocation(HMapTex);
    FCachedLocations[wstHMapWidth] := Prog.GetUniformLocation(HMapWidth);
    FCachedLocations[wstHMapHeight] := Prog.GetUniformLocation(HMapHeight);
    FCachedLocations[wstHMapMin] := Prog.GetUniformLocation(HMapMin);
    FCachedLocations[wstHMapMax] := Prog.GetUniformLocation(HMapMax);
    FCachedLocations[wstShadowed] := Prog.GetUniformLocation(Shadowed);
    FCachedLocations[wstShadowTex] := Prog.GetUniformLocation(ShadowTex);
    FCachedLocations[wstShadowSize] := Prog.GetUniformLocation(ShadowSize);
    FCachedLocations[wstShadowColor] := Prog.GetUniformLocation(ShadowColor);
    FCachedLocations[wstCameraModel] := Prog.GetUniformLocation(CameraModel);
    FCachedProgram := Prog.Handle;
  end;

  if (wstReflectTex in States) and (FCachedLocations[wstReflectTex] >= 0) then
    Prog.SetUniformL1i(FCachedLocations[wstReflectTex], Shader.MirrorTexUnit);
  if (wstWaveTex in States) and (FCachedLocations[wstWaveTex] >= 0) then
    Prog.SetUniformL1i(FCachedLocations[wstWaveTex], Shader.NormalTexUnit);
  if (wstTime in States) and (FCachedLocations[wstTime] >= 0) then
    Prog.SetUniformL1f(FCachedLocations[wstTime], Shader.Time * Shader.Speed);
  if (wstEyePos in States) and (FCachedLocations[wstEyePos] >= 0) then
    Prog.SetUniformL4f(FCachedLocations[wstEyePos], RCI.CameraPosition);
  if (wstDeepColor in States) and (FCachedLocations[wstDeepColor] >= 0) then
    Prog.SetUniformL4f(FCachedLocations[wstDeepColor], Shader.DeepColor);
  if (wstShallowColor in States) and (FCachedLocations[wstShallowColor] >= 0) then
    Prog.SetUniformL4f(FCachedLocations[wstShallowColor], Shader.ShallowColor);
  if (wstReflectAmount in States) and (FCachedLocations[wstReflectAmount] >= 0) then
    Prog.SetUniformL1f(FCachedLocations[wstReflectAmount], Shader.ReflectionAmount);
  if (wstWaterAmount in States) and (FCachedLocations[wstWaterAmount] >= 0) then
    Prog.SetUniformL1f(FCachedLocations[wstWaterAmount], Shader.WaterAmount);
  if (wstFresnelPower in States) and (FCachedLocations[wstFresnelPower] >= 0) then
    Prog.SetUniformL1f(FCachedLocations[wstFresnelPower], Shader.FresnelPower);
  if (wstFresnelBias in States) and (FCachedLocations[wstFresnelBias] >= 0) then
    Prog.SetUniformL1f(FCachedLocations[wstFresnelBias], Shader.FresnelBias);
  if (wstHdrMultiplier in States) and (FCachedLocations[wstHdrMultiplier] >= 0) then
    Prog.SetUniformL1f(FCachedLocations[wstHdrMultiplier], Shader.HDRMultiplier);
  if (wstWaveFreq in States) and (FCachedLocations[wstWaveFreq] >= 0) then
    Prog.SetUniformL1f(FCachedLocations[wstWaveFreq], Shader.WaveFreq);
  if (wstWaveAmp in States) and (FCachedLocations[wstWaveAmp] >= 0) then
    Prog.SetUniformL1f(FCachedLocations[wstWaveAmp], Shader.WaveAmp);
  if (wstDistFactor in States) and (FCachedLocations[wstDistFactor] >= 0) then
    Prog.SetUniformL1f(FCachedLocations[wstDistFactor], Shader.DistFactor);
  if (wstBumpFactor in States) and (FCachedLocations[wstBumpFactor] >= 0) then
    Prog.SetUniformL1f(FCachedLocations[wstBumpFactor], Shader.BumpFactor);
  if (wstTexScaleS in States) and (FCachedLocations[wstTexScaleS] >= 0) then
    Prog.SetUniformL1f(FCachedLocations[wstTexScaleS], Shader.TexScaleS);
  if (wstTexScaleT in States) and (FCachedLocations[wstTexScaleT] >= 0) then
    Prog.SetUniformL1f(FCachedLocations[wstTexScaleT], Shader.TexScaleT);
  if (wstWaveDir0 in States) and (FCachedLocations[wstWaveDir0] >= 0) then
    Prog.SetUniformL2f(FCachedLocations[wstWaveDir0], Shader.WaveDir0);
  if (wstWaveDir1 in States) and (FCachedLocations[wstWaveDir1] >= 0) then
    Prog.SetUniformL2f(FCachedLocations[wstWaveDir1], Shader.WaveDir1);
  if (wstFogEnabled in States) and (FCachedLocations[wstFogEnabled] >= 0) then
  begin
    if (stFog in RCI.States.EnabledStates) and Assigned(RCI.Buffer) then
      Prog.SetUniformL1i(FCachedLocations[wstFogEnabled], Ord(TOSWSceneBuffer(RCI.Buffer).FogEnvironment.FogMode) + 1)
    else
      Prog.SetUniformL1i(FCachedLocations[wstFogEnabled], 0);
  end;
  if Assigned(Shader.HeightMapTexture) and (Shader.HeightMapTexture.Handle <> 0) then
  begin
    if (wstHMapTex in States) and (FCachedLocations[wstHMapTex] >= 0) then
      Prog.SetUniformL1i(FCachedLocations[wstHMapTex], Shader.HeightMapTexUnit);
    if (wstHMapWidth in States) and (FCachedLocations[wstHMapWidth] >= 0) then
      Prog.SetUniformL1i(FCachedLocations[wstHMapWidth], Shader.HMapWidth);
    if (wstHMapHeight in States) and (FCachedLocations[wstHMapHeight] >= 0) then
      Prog.SetUniformL1i(FCachedLocations[wstHMapHeight], Shader.HMapHeight);
    if (wstHMapMin in States) and (FCachedLocations[wstHMapMin] >= 0) then
      Prog.SetUniformL1f(FCachedLocations[wstHMapMin], Shader.HMapMin);
    if (wstHMapMax in States) and (FCachedLocations[wstHMapMax] >= 0) then
      Prog.SetUniformL1f(FCachedLocations[wstHMapMax], Shader.HMapMax);
  end;
  if Assigned(Shader.ShadowMap) then
  begin
    if (wstShadowed in States) and (FCachedLocations[wstShadowed] >= 0) then
      Prog.SetUniformL1i(FCachedLocations[wstShadowed], Integer(Shader.ShadowMap.GetShadowed and
        (Shader.ShadowMap.GetDepthHandle <> 0)));
    if (wstShadowTex in States) and (FCachedLocations[wstShadowTex] >= 0) then
      Prog.SetUniformL1i(FCachedLocations[wstShadowTex], Shader.ShadowMap.GetDepthUnit);
    if (wstShadowSize in States) and (FCachedLocations[wstShadowSize] >= 0) then
      Prog.SetUniformL1i(FCachedLocations[wstShadowSize], Shader.ShadowMap.FViewportWidth);
    if (wstShadowColor in States) and (FCachedLocations[wstShadowColor] >= 0) then
      Prog.SetUniformL4f(FCachedLocations[wstShadowColor], Shader.ShadowMap.FLightDiffuse.Channels);
    if (wstCameraModel in States) and (FCachedLocations[wstCameraModel] >= 0) and
       Assigned(Shader.LightShader) and Assigned(Shader.LightShader.Environment) then
      Prog.SetUniformMatrixL4f(FCachedLocations[wstCameraModel], Shader.LightShader.Environment.CameraMVM);
  end;
end;
{ @end $854054 }

procedure TXWaterUniforms.SaveToStruct(Node: TOSWParserStruct);
begin
  Node.WriteAsEnumerate('fWaterStates', WaterUniformNames, States, SizeOf(States));
  Node.WriteAsString('fReflectTex', ReflectTex);
  Node.WriteAsString('fWaveTex', WaveTex);
  Node.WriteAsString('fTime', Time);
  Node.WriteAsString('fEyePos', EyePos);
  Node.WriteAsString('fDeepColor', DeepColor);
  Node.WriteAsString('fShallowColor', ShallowColor);
  Node.WriteAsString('fReflectAmount', ReflectAmount);
  Node.WriteAsString('fWaterAmount', WaterAmount);
  Node.WriteAsString('fFresnelPower', FresnelPower);
  Node.WriteAsString('fFresnelBias', FresnelBias);
  Node.WriteAsString('fHdrMultiplier', HdrMultiplier);
  Node.WriteAsString('fWaveFreq', WaveFreq);
  Node.WriteAsString('fWaveAmp', WaveAmp);
  Node.WriteAsString('fDistFactor', DistFactor);
  Node.WriteAsString('fBumpFactor', BumpFactor);
  Node.WriteAsString('fTexScaleS', TexScaleS);
  Node.WriteAsString('fTexScaleT', TexScaleT);
  Node.WriteAsString('fWaveDir0', WaveDir0);
  Node.WriteAsString('fWaveDir1', WaveDir1);
  Node.WriteAsString('fFogEnabled', FogEnabled);
  Node.WriteAsString('fHMapTex', HMapTex);
  Node.WriteAsString('fHMapWidth', HMapWidth);
  Node.WriteAsString('fHMapHeight', HMapHeight);
  Node.WriteAsString('fHMapMin', HMapMin);
  Node.WriteAsString('fHMapMax', HMapMax);
  Node.WriteAsString('fShadowed', Shadowed);
  Node.WriteAsString('fShadowTex', ShadowTex);
  Node.WriteAsString('fShadowSize', ShadowSize);
  Node.WriteAsString('fShadowColor', ShadowColor);
  Node.WriteAsString('fCameraModel', CameraModel);
end;

{ @routine $854398 TXWaterUniforms_LoadFromStruct }
procedure TXWaterUniforms.LoadFromStruct(Node: TOSWParserStruct);
begin
  Node.ReadAsEnumerate('fWaterStates', WaterUniformNames, States, SizeOf(States));
  ReflectTex := Node.ReadAsString('fReflectTex', ReflectTex);
  WaveTex := Node.ReadAsString('fWaveTex', WaveTex);
  Time := Node.ReadAsString('fTime', Time);
  EyePos := Node.ReadAsString('fEyePos', EyePos);
  DeepColor := Node.ReadAsString('fDeepColor', DeepColor);
  ShallowColor := Node.ReadAsString('fShallowColor', ShallowColor);
  ReflectAmount := Node.ReadAsString('fReflectAmount', ReflectAmount);
  WaterAmount := Node.ReadAsString('fWaterAmount', WaterAmount);
  FresnelPower := Node.ReadAsString('fFresnelPower', FresnelPower);
  FresnelBias := Node.ReadAsString('fFresnelBias', FresnelBias);
  HdrMultiplier := Node.ReadAsString('fHdrMultiplier', HdrMultiplier);
  WaveFreq := Node.ReadAsString('fWaveFreq', WaveFreq);
  WaveAmp := Node.ReadAsString('fWaveAmp', WaveAmp);
  DistFactor := Node.ReadAsString('fDistFactor', DistFactor);
  BumpFactor := Node.ReadAsString('fBumpFactor', BumpFactor);
  TexScaleS := Node.ReadAsString('fTexScaleS', TexScaleS);
  TexScaleT := Node.ReadAsString('fTexScaleT', TexScaleT);
  WaveDir0 := Node.ReadAsString('fWaveDir0', WaveDir0);
  WaveDir1 := Node.ReadAsString('fWaveDir1', WaveDir1);
  FogEnabled := Node.ReadAsString('fFogEnabled', FogEnabled);
  HMapTex := Node.ReadAsString('fHMapTex', HMapTex);
  HMapWidth := Node.ReadAsString('fHMapWidth', HMapWidth);
  HMapHeight := Node.ReadAsString('fHMapHeight', HMapHeight);
  HMapMin := Node.ReadAsString('fHMapMin', HMapMin);
  HMapMax := Node.ReadAsString('fHMapMax', HMapMax);
  Shadowed := Node.ReadAsString('fShadowed', Shadowed);
  ShadowTex := Node.ReadAsString('fShadowTex', ShadowTex);
  ShadowSize := Node.ReadAsString('fShadowSize', ShadowSize);
  ShadowColor := Node.ReadAsString('fShadowColor', ShadowColor);
  CameraModel := Node.ReadAsString('fCameraModel', CameraModel);
  InvalidateCache;
end;
{ @end $854398 }

{ @routine $854A08 TXWaterShader_LoadVertexProgram }
procedure TXWaterShader.LoadVertexProgram(const Value: AnsiString);
begin
  DestroyReflectionProgram;
  VertexProgramSource := LoadStringFromFile(Value);
end;
{ @end $854A08 }

{ @routine $854A64 TXWaterShader_LoadFragmentProgram }
procedure TXWaterShader.LoadFragmentProgram(const Value: AnsiString);
begin
  DestroyReflectionProgram;
  FragmentProgramSource := LoadStringFromFile(Value);
end;
{ @end $854A64 }

procedure TXWaterShader.SetFPCode(const Value: AnsiString);
begin
  DestroyReflectionProgram;
  FragmentProgramSource := Value;
end;

procedure TXWaterShader.SetVPCode(const Value: AnsiString);
begin
  DestroyReflectionProgram;
  VertexProgramSource := Value;
end;

{ @routine $854AC0 TXWaterShader_GenerateVPProgram }
function TXWaterShader.GenerateVPProgram: AnsiString;
begin
  if Length(VertexProgramSource) = 0 then
    VertexProgramSource :=
      'uniform vec4 eyePosition;'#13#10 +
      'uniform float time;'#13#10 +
      'uniform float waveFreq;'#13#10 +
      'uniform float waveAmp;'#13#10 +
      'uniform float texScaleS; //0.01'#13#10 +
      'uniform float texScaleT; //0.02'#13#10 +
      'uniform vec2 waveDir0; //vec2(-1.0, 0.0)'#13#10 +
      'uniform vec2 waveDir1; //vec2(-0.7, 0.7)'#13#10 +
      'uniform int fogEnabled;'#13#10 +
      ''#13#10 +
      'varying vec3 eyeVector;'#13#10 +
      'varying float alphaDepth;'#13#10 +
      'varying float fogFragCoord;'#13#10 +
      ''#13#10 +
      '// wave functions'#13#10 +
      'struct Wave {'#13#10 +
      '  float freq;  // 2*PI / wavelength'#13#10 +
      '  float amp;   // amplitude'#13#10 +
      '  float phase; // speed*2*PI / wavelength'#13#10 +
      '  vec2 dir;'#13#10 +
      '};'#13#10 +
      ''#13#10 +
      'void main()'#13#10 +
      '{'#13#10 +
      '    #define NWAVES 2'#13#10 +
      '    Wave wave[NWAVES];'#13#10 +
      ''#13#10 +
      '    wave[0].freq  = waveFreq;'#13#10 +
      '    wave[0].amp   = waveAmp;'#13#10 +
      '    wave[0].phase = 0.5;'#13#10 +
      '    wave[0].dir   = waveDir0;'#13#10 +
      ''#13#10 +
      '    wave[1].freq  = 3.0*waveFreq;'#13#10 +
      '    wave[1].amp   = 0.33*waveAmp;'#13#10 +
      '    wave[1].phase = 1.7;'#13#10 +
      '    wave[1].dir   = waveDir1;'#13#10 +
      ''#13#10 +
      '    vec4 P = gl_Vertex;'#13#10 +
      ''#13#10 +
      '    // sum waves'#13#10 +
      '    float ddx = 0.0, ddy = 0.0;'#13#10 +
      '    float deriv;'#13#10 +
      '    float angle;'#13#10 +
      ''#13#10 +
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
      ''#13#10 +
      '    gl_TexCoord[0] = gl_TextureMatrix[0]*P;'#13#10 +
      '    gl_TexCoord[1] = P*texScaleS+time*0.02;'#13#10 +
      '    gl_TexCoord[2] = P*texScaleT+time*0.02;'#13#10 +
      ''#13#10 +
      '    eyeVector = P.xyz-eyePosition.xyz;'#13#10 +
      '    gl_Position = gl_ModelViewProjectionMatrix*P;'#13#10 +
      ''#13#10 +
      '#vendor_ifdef ATI'#13#10 +
      '    fogFragCoord = abs(gl_Position.z);'#13#10 +
      '#vendor_else'#13#10 +
      '    fogFragCoord = length(gl_Position);'#13#10 +
      '#vendor_endif'#13#10 +
      ''#13#10 +
      '    alphaDepth = gl_Color.r;'#13#10 +
      ''#13#10 +
      '}';
  Result := VertexProgramSource;
end;
{ @end $854AC0 }

{ @routine $8551D8 TXWaterShader_GenerateFPProgram }
function TXWaterShader.GenerateFPProgram: AnsiString;
begin
  if Length(FragmentProgramSource) = 0 then
    FragmentProgramSource :=
      'uniform sampler2D waveMap;'#13#10 +
      '//#ifndef __GLSL_CG_DATA_TYPES'#13#10 +
      'uniform sampler2D reflectionMap;'#13#10 +
      '//#else'#13#10 +
      '//uniform sampler2DRect reflectionMap;'#13#10 +
      '//#endif'#13#10 +
      ''#13#10 +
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
      ''#13#10 +
      'varying vec3 eyeVector;'#13#10 +
      'varying float alphaDepth;'#13#10 +
      'varying float fogFragCoord;'#13#10 +
      ''#13#10 +
      'void main()'#13#10 +
      '{'#13#10 +
      '    vec3 t0 = texture2D(waveMap, gl_TexCoord[1].xz).xyz;'#13#10 +
      '    vec3 t1 = texture2D(waveMap, gl_TexCoord[2].xz).xyz;'#13#10 +
      '    vec3 t = normalize(t0+t1-vec3(1.0, 1.0, 0.0));'#13#10 +
      ''#13#10 +
      '   float fDist = distFactor/length(eyeVector);'#13#10 +
      ''#13#10 +
      '    float facing = 1.0+eyeVector.y*fDist*(0.1-t.y*bumpFactor);'#13#10 +
      '    float fresnel = clamp(fresnelBias+pow(facing, fresnelPower), 0.0, 1.0);'#13#10 +
      ''#13#10 +
      '    vec2 waveJitter = t.xy*fDist;'#13#10 +
      '    waveJitter.y = abs(waveJitter.y);'#13#10 +
      ''#13#10 +
      '//#ifndef __GLSL_CG_DATA_TYPES'#13#10 +
      '    vec3 reflecUV = gl_TexCoord[0].xyw;'#13#10 +
      '    reflecUV.xy -= waveJitter*reflecUV.z;'#13#10 +
      '    vec4 reflecColor = texture2DProj(reflectionMap, reflecUV);'#13#10 +
      '//#else'#13#10 +
      '//    vec3 reflecUV = gl_TexCoord[0].xyw;'#13#10 +
      '//    reflecUV.xy -= waveJitter*250.0*reflecUV.z;'#13#10 +
      '//    vec4 reflecColor = texture2DRectProj(reflectionMap, reflecUV);'#13#10 +
      '//#endif'#13#10 +
      ''#13#10 +
      '    reflecColor.rgb *= (reflecColor.r +'#13#10 +
      '                        reflecColor.g +'#13#10 +
      '                        reflecColor.b)*hdrMultiplier;'#13#10 +
      ''#13#10 +
      '    vec4 waterColor = mix(shallowColor, deepColor, facing)*waterAmount;'#13#10 +
      '    reflecColor = mix(waterColor, reflecColor, fresnel)*reflectionAmount;'#13#10 +
      ''#13#10 +
      '    gl_FragColor = waterColor+reflecColor;'#13#10 +
      '    gl_FragColor.a = alphaDepth;'#13#10 +
      ''#13#10 +
      '    float fog = 1.0;'#13#10 +
      '    if (fogEnabled == 1)'#13#10 +
      '    fog = clamp((gl_Fog.end-fogFragCoord)*gl_Fog.scale, 0.0, 1.0);'#13#10 +
      '    else'#13#10 +
      '    if (fogEnabled == 2)'#13#10 +
      '    fog = clamp(exp2(-gl_Fog.density*fogFragCoord*1.442695), 0.0, 1.0);'#13#10 +
      '    else'#13#10 +
      '    if (fogEnabled == 3)'#13#10 +
      '    fog = clamp(exp2(-pow(gl_Fog.density*fogFragCoord, 2.0)*1.442695), 0.0, 1.0);'#13#10 +
      ''#13#10 +
      '    gl_FragColor = vec4(mix( vec3(gl_Fog.color), vec3(gl_FragColor), fog), gl_FragColor.a);'#13#10 +
      '}';
  Result := FragmentProgramSource;
end;
{ @end $8551D8 }

function TXWaterShader.GetNormalMapLibMaterialName: AnsiString;
begin
  if Assigned(NormalMapMaterial) then Result := NormalMapMaterial.Name
  else Result := '';
end;

{ @routine $855A80 TXWaterShader_SetNormalMapLibMaterialName }
procedure TXWaterShader.SetNormalMapLibMaterialName(const Name: AnsiString);
begin
  if Assigned(Materials) then NormalMapMaterial := Materials.LibMaterialByName(Name)
  else NormalMapMaterial := nil;
end;
{ @end $855A80 }

function TXWaterShader.GetDiffuseMapLibMaterialName: AnsiString;
begin
  if Assigned(DiffuseMapMaterial) then Result := DiffuseMapMaterial.Name
  else Result := '';
end;

{ @routine $855AB0 TXWaterShader_SetDiffuseMapLibMaterialName }
procedure TXWaterShader.SetDiffuseMapLibMaterialName(const Name: AnsiString);
begin
  if Assigned(Materials) then DiffuseMapMaterial := Materials.LibMaterialByName(Name)
  else DiffuseMapMaterial := nil;
end;
{ @end $855AB0 }

function TXWaterShader.GetCustomLibMaterialName: AnsiString;
begin
  if Assigned(CustomMaterial) then Result := CustomMaterial.Name
  else Result := '';
end;

{ @routine $855AE0 TXWaterShader_SetCustomLibMaterialName }
procedure TXWaterShader.SetCustomLibMaterialName(const Name: AnsiString);
begin
  if Assigned(Materials) then CustomMaterial := Materials.LibMaterialByName(Name)
  else CustomMaterial := nil;
end;
{ @end $855AE0 }

{ @routine $855B10 TXWaterShader_SetMaterialLibrary }
procedure TXWaterShader.SetMaterialLibrary(Value: TOSWMaterialLibrary);
begin
  Materials := Value;
  NormalMapMaterial := nil;
  DiffuseMapMaterial := nil;
  CustomMaterial := nil;
end;
{ @end $855B10 }

{ @routine $855B30 TXWaterShader_Loaded }
procedure TXWaterShader.Loaded;
begin
  inherited Loaded;
end;
{ @end $855B30 }

procedure TXWaterShader.PushUniform;
begin
end;

procedure TXWaterShader.PopUniform;
begin
end;

function TXWaterShader.GetAttribLocation(const Name: AnsiString): Integer;
begin
  if Assigned(WaterProgram) and (WaterProgram.Handle <> 0) then
    Result := WaterProgram.GetAttribLocation(Name)
  else
    Result := -1;
end;

function TXWaterShader.GetUniformLocation(const Name: AnsiString): Integer;
begin
  if Assigned(WaterProgram) and (WaterProgram.Handle <> 0) then
    Result := WaterProgram.GetUniformLocation(Name)
  else
    Result := -1;
end;

{ @routine $855B38 TXWaterShader_CreateReflectionProgram }
procedure TXWaterShader.CreateReflectionProgram;
var
  Failed: Boolean;
begin
  if WaterProgram = nil then
  begin
    WaterProgram := TOSWProgramHandle.CreateAndAllocate(True);
    GenerateVPProgram;
    ParseVendorGLSLProgram(VertexProgramSource);
    GenerateFPProgram;
    ParseVendorGLSLProgram(FragmentProgramSource);
    Failed := False;
    try
      WaterProgram.AddShader(TOSWVertexShaderHandle, VertexProgramSource, False);
    except
      Failed := True;
      eLog('WaterShaderVP - ' + WaterProgram.InfoLog);
    end;
    try
      if not Failed then WaterProgram.AddShader(TOSWFragmentShaderHandle, FragmentProgramSource, False);
    except
      Failed := True;
      eLog('WaterShaderFP - ' + WaterProgram.InfoLog);
    end;
    if not WaterProgram.LinkProgram or not WaterProgram.ValidateProgram or Failed then
      ClearGLError;
  end;
end;
{ @end $855B38 }

{ @routine $855D10 TXWaterShader_DestroyReflectionProgram }
procedure TXWaterShader.DestroyReflectionProgram;
begin
  if Assigned(ShaderUniforms) then
    ShaderUniforms.InvalidateCache;
  if Assigned(WaterProgram) then
  begin
    try
      WaterProgram.Destroy;
    except
    end;
    WaterProgram := nil;
  end;
end;
{ @end $855D10 }

{ @routine $855D5C TXWaterShader_CreateFrameBufferObject }
procedure TXWaterShader.CreateFrameBufferObject;
begin
  if not Assigned(Framebuffer) then Framebuffer := TOSWFBOHandle.Create;
end;
{ @end $855D5C }

{ @routine $855D78 TXWaterShader_DestroyFrameBufferObject }
procedure TXWaterShader.DestroyFrameBufferObject;
begin
  if Framebuffer <> nil then
  begin
    Framebuffer.Destroy;
    Framebuffer := nil;
  end;
end;
{ @end $855D78 }

{ @routine $855D90 TXWaterShader_CreateMirrorTexture }
procedure TXWaterShader.CreateMirrorTexture;
begin
  if not Assigned(ReflectionTexture) then ReflectionTexture := TOSWTextureHandle.Create;
end;
{ @end $855D90 }

{ @routine $855DAC TXWaterShader_DestroyMirrorTexture }
procedure TXWaterShader.DestroyMirrorTexture;
begin
  if ReflectionTexture <> nil then ReflectionTexture.Destroy;
  ReflectionTexture := nil;
end;
{ @end $855DAC }

{ @routine $855DC4 TXWaterShader_DoAllocateMirrorTextureHandle }
procedure TXWaterShader.DoAllocateMirrorTextureHandle(var RCI: TRenderContextInfo);
begin
  if Assigned(ReflectionTexture) and (ReflectionTexture.Handle = 0) then
  begin
    ReflectionTexture.AllocateHandle;
    glBindTexture(GetGLMirrorTextureType, ReflectionTexture.Handle);
    glTexParameteri(GetGLMirrorTextureType, $2802, $812F);
    glTexParameteri(GetGLMirrorTextureType, $2803, $812F);
    glTexParameteri(GetGLMirrorTextureType, $2801, $2601);
    glTexParameteri(GetGLMirrorTextureType, $2800, $2601);
    glTexImage2D(GetGLMirrorTextureType, 0, $8058, ReflectionWidth, ReflectionHeight, 0, $1908, $1401, nil);
    if GetGLFBOSupport and Assigned(Framebuffer) then
    begin
      Framebuffer.DestroyHandle;
      Framebuffer.Initialize(GetGLMirrorTextureType, ReflectionTexture.Handle, ReflectionWidth,
        ReflectionHeight, Framebuffer.DepthBuffer, False);
    end;
  end;
end;
{ @end $855DC4 }

{ @routine $855EC4 TXWaterShader_DoDestroyMirrorTextureHandle }
procedure TXWaterShader.DoDestroyMirrorTextureHandle;
begin
  try
    if Assigned(ReflectionTexture) then ReflectionTexture.DestroyHandle;
  except
  end;
end;
{ @end $855EC4 }

procedure TXWaterShader.DoAllocateFrameBufferObjectHandle;
begin
  if Assigned(Framebuffer) and (Framebuffer.Handle = 0) and
    Assigned(ReflectionTexture) and (ReflectionTexture.Handle <> 0) then
    Framebuffer.Initialize(GetGLMirrorTextureType, ReflectionTexture.Handle,
      ReflectionWidth, ReflectionHeight, Framebuffer.DepthBuffer, False);
end;

{ @routine $855F00 TXWaterShader_DoDestroyFrameBufferObjectHandle }
procedure TXWaterShader.DoDestroyFrameBufferObjectHandle;
begin
  try
    if Assigned(Framebuffer) and (Framebuffer.Handle <> 0) then Framebuffer.DestroyHandle;
  except
  end;
end;
{ @end $855F00 }

{ @routine $855F44 TXWaterShader_DoDestroyHandles }
procedure TXWaterShader.DoDestroyHandles;
begin
  DestroyReflectionProgram;
  try
    if HeightMapTexture <> nil then
      HeightMapTexture.DestroyHandle;
  except
  end;
  try
    if NormalMapMaterial <> nil then
      NormalMapMaterial.Material.DestroyHandles;
  except
  end;
  DoDestroyMirrorTextureHandle;
  DoDestroyFrameBufferObjectHandle;
end;
{ @end $855F44 }

function TXWaterShader.GetGLMaxTextureUnits: Integer;
begin
  glGetIntegerv(GL_MAX_TEXTURE_UNITS_ARB, @Result);
end;

{ @routine $855FD8 TXWaterShader_GetGLMirrorTextureType }
function TXWaterShader.GetGLMirrorTextureType: Cardinal;
begin
  Result := $0DE1;
end;
{ @end $855FD8 }

{ @routine $855FE0 TXWaterShader_GetGLFBOSupport }
function TXWaterShader.GetGLFBOSupport: Boolean;
begin
  Result := GL_EXT_framebuffer_object;
end;
{ @end $855FE0 }

function TXWaterShader.GetGLTextureRectSupport: Boolean;
begin
  Result := GL_EXT_texture_rectangle;
end;

{ @routine $855FE8 TXWaterShader_GetGLSLSupport }
function TXWaterShader.GetGLSLSupport: Boolean;
begin
  Result := GL_ARB_shader_objects and GL_ARB_fragment_shader and GL_ARB_vertex_shader;
end;
{ @end $855FE8 }

{ @routine $85600C TXWaterShader_GetGLSLEnable }
function TXWaterShader.GetGLSLEnable: Boolean;
begin
  Result := GetGLSLSupport and UseProgram;
end;
{ @end $85600C }

{ @routine $856028 TXWaterShader_GetCurrentAlpha }
function TXWaterShader.GetCurrentAlpha(Depth: Single): Single;
begin
  if Depth > MaxDepth then Depth := MaxDepth
  else if Depth < MinDepth then Depth := MinDepth;
  if MaxDepth = MinDepth then
    Result := MaxAlpha
  else
    Result := OSWGeometry.Lerp(MinAlpha, MaxAlpha, (Depth - MinDepth) / (MaxDepth - MinDepth));
end;
{ @end $856028 }

{ @routine $856080 TXWaterShader_SetDefaultProgram }
procedure TXWaterShader.SetDefaultProgram;
begin
  UseProgram := True;
  ReflectionEnabled := True;
  MaxDepth := 1;
  MinDepth := 0;
  MaxAlpha := 1;
  MinAlpha := 0;
  DeepColor := VectorMake(0, 0, 0, 0.5);
  ShallowColor := VectorMake(0, 0, 0, 0.5);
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
  WaveDir0 := Vector2fMake(-1, 0);
  WaveDir1 := Vector2fMake(-0.7, 0.7);
  Speed := 1;
  Time := 0;
  PreviousTime := 0;
  UseReflection := False;
  ReflectionClipPlane[0] := 0;
  ReflectionClipPlane[1] := 0;
  ReflectionClipPlane[2] := 0;
  ReflectionClipPlane[3] := 1;
  NormalMapMaterial := nil;
  DiffuseMapMaterial := nil;
  ReflectionDistance := 50;
  CustomEnable := False;
  CustomUseUniforms := False;
  CustomShaderID := 0;
  CustomUniforms.Clear;
  CustomReflection := False;
  CustomReflectionUnit := 0;
  CustomMaterial := nil;
  CustomTexCoord := True;
  CustomTexCoordScale := 1;
  CustomTexReflectMatrix := False;
  CustomTexReflectMatrixUnit := 0;
  HMapWidth := 0;
  HMapHeight := 0;
  HMapTarget := $0DE1;
  HeightMapTexUnit := 2;
  HeightMapTexture := nil;
  HMapMin := 0;
  HMapMax := 0;
  ShadowMap := nil;
  ShaderUniforms.Default;
  MirrorTexUnit := 0;
  NormalTexUnit := 1;
  DiffuseTexUnit := 0;
  BlendingMode := bmTransparency;
  DiffuseTexScale0 := VectorMake(0.8, 0.8, 0.05, 0.05);
  DiffuseTexScale1 := VectorMake(1.6, 1.6, 0.15, 0.0165);
  TextureCombiners := 'Tex0:=Tex1*Tex0;'#13#10'Tex1:=Tex0+Col;';
end;
{ @end $856080 }

{ @routine $85637C TXWaterShader_Create }
constructor TXWaterShader.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FShaderStyle := ssReplace;
  ReflectionObjects := TPersistentObjectList.Create;
  CustomUniforms := TXDynamicUniforms.Create;
  ShaderUniforms := TXWaterUniforms.Create;
  LightShader := nil;
  SetDefaultProgram;
  CreateFrameBufferObject;
  CreateMirrorTexture;
  SetMirrorTextureSize(512, 512);
  ReflectionActive := False;
  VertexProgramSource := '';
  FragmentProgramSource := '';
  TextureCombiners := '';
end;
{ @end $85637C }

{ @routine $856444 TXWaterShader_Destroy }
destructor TXWaterShader.Destroy;
begin
  FreeAndNil(ShaderUniforms);
  FreeAndNil(CustomUniforms);
  FreeAndNil(ReflectionObjects);
  DestroyReflectionProgram;
  DestroyMirrorTexture;
  DestroyFrameBufferObject;
  inherited Destroy;
end;
{ @end $856444 }

{ @routine $8564A0 TXWaterShader_DoRenderMirrorTexture }
procedure TXWaterShader.DoRenderMirrorTexture(var RCI: TRenderContextInfo);
var
  TextureEnabled: Boolean;
begin
  TextureEnabled := False;
  if GL_ARB_multitexture and Assigned(glActiveTextureARB) then
  begin
    glActiveTextureARB(WaterTextureUnit3);
    TextureEnabled := glIsEnabled(WaterTexture2D);
    if TextureEnabled then glDisable(WaterTexture2D);
    glActiveTextureARB(WaterTextureUnit0);
  end;
  RenderMirrorTexture(RCI);
  if TextureEnabled and GL_ARB_multitexture and Assigned(glActiveTextureARB) then
  begin
    glActiveTextureARB(WaterTextureUnit3);
    glEnable(WaterTexture2D);
    glActiveTextureARB(WaterTextureUnit0);
  end;
  PreviousTime := Time;
end;
{ @end $8564A0 }

{ @routine $856530 TXWaterShader_DoApply }
procedure TXWaterShader.DoApply(var RCI: TRenderContextInfo; Sender: TObject);
var
  Shader: TXCustomShader;
  Matrix0, Matrix1: TMatrix;
begin
  if CustomEnable and GL_ARB_multitexture then
  begin
    SavedTextureEnabled := stTexture2D in RCI.States.EnabledStates;
    if GetGLSLEnable and Assigned(LightShader) and LightShader.IsExistShaderByID(CustomShaderID) then
    begin
      Shader := LightShader.GetShaderByID(CustomShaderID);
      LightShader.PrepareShaderByID(CustomShaderID);
      LightShader.DoApply(RCI, Self);
      if CustomUseUniforms then
      begin
        ShaderUniforms.Bind(RCI, Self);
        if Shader <> nil then
          if stagDynamicUniforms in RCI.States.ShaderOptions then
            Shader.ApplyDynamicUniforms(CustomUniforms);
      end;
    end;
    if CustomMaterial <> nil then
    begin
      RCI.CurrentLibMaterial := CustomMaterial;
      CustomMaterial.Apply(RCI);
      if stagMultiTextured in RCI.States.ShaderOptions then CustomMaterial.FShaderTextures.Apply(RCI);
    end;
    if CustomReflection and ReflectionEnabled and GetGLFBOSupport and
      (ReflectionTexture <> nil) and (ReflectionTexture.Handle <> 0) then
    begin
      glActiveTextureARB(WaterTextureUnit0 + CustomReflectionUnit);
      RCI.States.PerformEnable(RCI.States.GetTextureStateByEnum(GetGLMirrorTextureType));
      RCI.States.SetGLCurrentTexture(CustomReflectionUnit, GetGLMirrorTextureType, ReflectionTexture.Handle);
      glMatrixMode($1702);
      glPushMatrix;
      SetupReflectionMatrix(RCI);
      glMatrixMode($1700);
      glActiveTextureARB(WaterTextureUnit0);
    end;
    if CustomTexReflectMatrix then
    begin
      glActiveTextureARB(WaterTextureUnit0 + CustomTexReflectMatrixUnit);
      glMatrixMode($1702);
      glPushMatrix;
      SetupReflectionMatrix(RCI);
      glMatrixMode($1700);
      glActiveTextureARB(WaterTextureUnit0);
    end;
    if (HeightMapTexture <> nil) and (HeightMapTexture.Handle <> 0) then
    begin
      glActiveTextureARB(WaterTextureUnit0 + HeightMapTexUnit);
      RCI.States.PerformEnable(RCI.States.GetTextureStateByEnum(HMapTarget));
      RCI.States.SetGLCurrentTexture(HeightMapTexUnit, HMapTarget, HeightMapTexture.Handle);
      glActiveTextureARB(WaterTextureUnit0);
    end;
    if (ShadowMap <> nil) and ShadowMap.GetShadowed then
      if ShadowMap.GetDepthHandle <> 0 then
      begin
        glActiveTextureARB(WaterTextureUnit0 + ShadowMap.GetDepthUnit);
        RCI.States.PerformEnable(RCI.States.GetTextureStateByEnum(ShadowMap.GetDepthTarget));
        RCI.States.SetGLCurrentTexture(ShadowMap.GetDepthUnit, ShadowMap.GetDepthTarget,
          ShadowMap.GetDepthHandle);
        glActiveTextureARB(WaterTextureUnit0);
      end;
  end
  else if GetGLSLEnable and GL_ARB_multitexture then
  begin
    SavedTextureEnabled := stTexture2D in RCI.States.EnabledStates;
    if WaterProgram = nil then CreateReflectionProgram;
    if Assigned(WaterProgram) and (WaterProgram.Handle <> 0) then
    begin
      WaterProgram.UseProgramObject;
      ShaderUniforms.Bind(RCI, Self);
    end;
    if NormalMapMaterial <> nil then
    begin
      glActiveTextureARB(WaterTextureUnit0 + NormalTexUnit);
      RCI.States.PerformEnable(RCI.States.GetTextureStateByEnum(NormalMapMaterial.Material.GetTexture.Image.NativeTextureTarget));
      RCI.States.SetGLCurrentTexture(NormalTexUnit, NormalMapMaterial.Material.GetTexture.Image.NativeTextureTarget,
        NormalMapMaterial.Material.GetTexture.GetHandle);
      glActiveTextureARB(WaterTextureUnit0);
    end;
    if ReflectionEnabled and GetGLFBOSupport and
      (ReflectionTexture <> nil) and (ReflectionTexture.Handle <> 0) then
    begin
      glActiveTextureARB(WaterTextureUnit0 + MirrorTexUnit);
      RCI.States.PerformEnable(RCI.States.GetTextureStateByEnum(GetGLMirrorTextureType));
      RCI.States.SetGLCurrentTexture(MirrorTexUnit, GetGLMirrorTextureType, ReflectionTexture.Handle);
      glMatrixMode($1702);
      glPushMatrix;
      SetupReflectionMatrix(RCI);
      glMatrixMode($1700);
      glActiveTextureARB(WaterTextureUnit0);
    end;
    if (HeightMapTexture <> nil) and (HeightMapTexture.Handle <> 0) then
    begin
      glActiveTextureARB(WaterTextureUnit0 + HeightMapTexUnit);
      RCI.States.PerformEnable(RCI.States.GetTextureStateByEnum(HMapTarget));
      RCI.States.SetGLCurrentTexture(HeightMapTexUnit, HMapTarget, HeightMapTexture.Handle);
      glActiveTextureARB(WaterTextureUnit0);
    end;
    if (ShadowMap <> nil) and ShadowMap.GetShadowed and (ShadowMap.GetDepthHandle <> 0) then
    begin
      glActiveTextureARB(WaterTextureUnit0 + ShadowMap.GetDepthUnit);
      RCI.States.PerformEnable(RCI.States.GetTextureStateByEnum(ShadowMap.GetDepthTarget));
      RCI.States.SetGLCurrentTexture(ShadowMap.GetDepthUnit, ShadowMap.GetDepthTarget,
        ShadowMap.GetDepthHandle);
      glActiveTextureARB(WaterTextureUnit0);
    end;
    ApplyBlendingMode(RCI);
  end
  else if DiffuseMapMaterial <> nil then
  begin
    SavedTextureEnabled := stTexture2D in RCI.States.EnabledStates;
    SavedCullFaceEnabled := stCullFace in RCI.States.EnabledStates;
    SavedFrontColors.Emission := RCI.States.GetGLMaterialEmissionColor($404);
    SavedFrontColors.Ambient := RCI.States.GetGLMaterialAmbientColor($404);
    SavedFrontColors.Diffuse := RCI.States.GetGLMaterialDiffuseColor($404);
    SavedFrontColors.Specular := RCI.States.GetGLMaterialSpecularColor($404);
    SavedBackColors.Emission := RCI.States.GetGLMaterialEmissionColor($405);
    SavedBackColors.Ambient := RCI.States.GetGLMaterialAmbientColor($405);
    SavedBackColors.Diffuse := RCI.States.GetGLMaterialDiffuseColor($405);
    SavedBackColors.Specular := RCI.States.GetGLMaterialSpecularColor($405);
    SavedFrontShininess := RCI.States.GetGLMaterialShininess($404);
    SavedBackShininess := RCI.States.GetGLMaterialShininess($405);
    RCI.States.PerformEnable(stTexture2D);
    RCI.States.SetGLCurrentTexture(0, WaterTexture2D, DiffuseMapMaterial.Material.GetTexture.GetHandle);
    glMatrixMode($1702);
    glPushMatrix;
    Matrix0 := IdentityHmgMatrix;
    Matrix0[0][0] := DiffuseTexScale0[0];
    Matrix0[1][1] := DiffuseTexScale0[1];
    Matrix0[3][0] := Time * DiffuseTexScale0[2];
    Matrix0[3][1] := Time * DiffuseTexScale0[3];
    glLoadMatrixf(@Matrix0);
    glMatrixMode($1700);
    if GL_ARB_multitexture and Assigned(glActiveTextureARB) then
    begin
      glActiveTextureARB(WaterTextureUnit0 + 1);
      RCI.States.PerformEnable(stTexture2D);
      RCI.States.SetGLCurrentTexture(1, WaterTexture2D, DiffuseMapMaterial.Material.GetTexture.GetHandle);
      glMatrixMode($1702);
      glPushMatrix;
      Matrix1 := IdentityHmgMatrix;
      Matrix1[0][0] := DiffuseTexScale1[0];
      Matrix1[1][1] := DiffuseTexScale1[1];
      Matrix1[3][0] := Time * DiffuseTexScale1[2];
      Matrix1[3][1] := Time * DiffuseTexScale1[3];
      glLoadMatrixf(@Matrix1);
      glMatrixMode($1700);
      glActiveTextureARB(WaterTextureUnit0);
      SetupTextureCombiners(TextureCombiners);
    end;
    ApplyBlendingMode(RCI);
    RCI.States.Disable(stCullFace);
    RCI.States.SetGLMaterialColors(OSWTexture.clrBlack, DeepColor, ShallowColor,
      OSWTexture.clrBlack, 64);
  end;
end;
{ @end $856530 }

{ @routine $856E2C TXWaterShader_DoUnApply }
function TXWaterShader.DoUnApply(var RCI: TRenderContextInfo): Boolean;
begin
  Result := False;
  if CustomEnable and GL_ARB_multitexture then
  begin
    if (ShadowMap <> nil) and ShadowMap.GetShadowed and (ShadowMap.GetDepthHandle <> 0) then
    begin
      glActiveTextureARB(WaterTextureUnit0 + ShadowMap.GetDepthUnit);
      RCI.States.SetGLCurrentTexture(ShadowMap.GetDepthUnit, ShadowMap.GetDepthTarget, 0);
      RCI.States.PerformDisable(RCI.States.GetTextureStateByEnum(ShadowMap.GetDepthTarget));
      glActiveTextureARB(WaterTextureUnit0);
    end;
    if (HeightMapTexture <> nil) and (HeightMapTexture.Handle <> 0) then
    begin
      glActiveTextureARB(WaterTextureUnit0 + HeightMapTexUnit);
      RCI.States.SetGLCurrentTexture(HeightMapTexUnit, HMapTarget, 0);
      RCI.States.PerformDisable(RCI.States.GetTextureStateByEnum(HMapTarget));
      glActiveTextureARB(WaterTextureUnit0);
    end;
    if CustomTexReflectMatrix then
    begin
      glActiveTextureARB(WaterTextureUnit0 + CustomTexReflectMatrixUnit);
      glMatrixMode($1702);
      glPopMatrix;
      glMatrixMode($1700);
      glActiveTextureARB(WaterTextureUnit0);
    end;
    if CustomReflection and ReflectionEnabled and GetGLFBOSupport and
      (ReflectionTexture <> nil) and (ReflectionTexture.Handle <> 0) then
    begin
      glActiveTextureARB(WaterTextureUnit0 + CustomReflectionUnit);
      RCI.States.SetGLCurrentTexture(CustomReflectionUnit, GetGLMirrorTextureType, 0);
      RCI.States.PerformDisable(RCI.States.GetTextureStateByEnum(GetGLMirrorTextureType));
      glMatrixMode($1702);
      glPopMatrix;
      glMatrixMode($1700);
      glActiveTextureARB(WaterTextureUnit0);
    end;
    if CustomMaterial <> nil then
    begin
      if stagMultiTextured in RCI.States.ShaderOptions then CustomMaterial.FShaderTextures.UnApply(RCI);
      CustomMaterial.UnApply(RCI);
      RCI.CurrentLibMaterial := nil;
    end;
    if GetGLSLEnable and Assigned(LightShader) and LightShader.IsExistShaderByID(CustomShaderID) then
      LightShader.DoUnApply(RCI);
    if ReflectionActive and GetGLFBOSupport and (RCI.DrawState = dsPrinting) and
      (ReflectionTexture <> nil) and (ReflectionTexture.Handle <> 0) then
    begin
      DoDestroyMirrorTextureHandle;
      DoDestroyFrameBufferObjectHandle;
      ReflectionActive := False;
    end;
    RCI.States.PerformGLState(stTexture2D, SavedTextureEnabled);
  end
  else if GetGLSLEnable and GL_ARB_multitexture then
  begin
    UnApplyBlendingMode(RCI);
    if (ShadowMap <> nil) and ShadowMap.GetShadowed and (ShadowMap.GetDepthHandle <> 0) then
    begin
      glActiveTextureARB(WaterTextureUnit0 + ShadowMap.GetDepthUnit);
      RCI.States.SetGLCurrentTexture(ShadowMap.GetDepthUnit, ShadowMap.GetDepthTarget, 0);
      RCI.States.PerformDisable(RCI.States.GetTextureStateByEnum(ShadowMap.GetDepthTarget));
      glActiveTextureARB(WaterTextureUnit0);
    end;
    if (HeightMapTexture <> nil) and (HeightMapTexture.Handle <> 0) then
    begin
      glActiveTextureARB(WaterTextureUnit0 + HeightMapTexUnit);
      RCI.States.SetGLCurrentTexture(HeightMapTexUnit, HMapTarget, 0);
      RCI.States.PerformDisable(RCI.States.GetTextureStateByEnum(HMapTarget));
      glActiveTextureARB(WaterTextureUnit0);
    end;
    if ReflectionEnabled and GetGLFBOSupport and
      (ReflectionTexture <> nil) and (ReflectionTexture.Handle <> 0) then
    begin
      glActiveTextureARB(WaterTextureUnit0 + MirrorTexUnit);
      RCI.States.SetGLCurrentTexture(MirrorTexUnit, GetGLMirrorTextureType, 0);
      RCI.States.PerformDisable(RCI.States.GetTextureStateByEnum(GetGLMirrorTextureType));
      glMatrixMode($1702);
      glPopMatrix;
      glMatrixMode($1700);
      glActiveTextureARB(WaterTextureUnit0);
    end;
    if NormalMapMaterial <> nil then
    begin
      glActiveTextureARB(WaterTextureUnit0 + NormalTexUnit);
      RCI.States.SetGLCurrentTexture(NormalTexUnit, NormalMapMaterial.Material.GetTexture.Image.NativeTextureTarget, 0);
      RCI.States.PerformDisable(RCI.States.GetTextureStateByEnum(NormalMapMaterial.Material.GetTexture.Image.NativeTextureTarget));
      glActiveTextureARB(WaterTextureUnit0);
    end;
    if Assigned(WaterProgram) and (WaterProgram.Handle <> 0) then
      WaterProgram.EndUseProgramObject;
    if ReflectionActive and GetGLFBOSupport and (RCI.DrawState = dsPrinting) and
      (ReflectionTexture <> nil) and (ReflectionTexture.Handle <> 0) then
    begin
      DoDestroyMirrorTextureHandle;
      DoDestroyFrameBufferObjectHandle;
      ReflectionActive := False;
    end;
    RCI.States.PerformGLState(stTexture2D, SavedTextureEnabled);
  end
  else if DiffuseMapMaterial <> nil then
  begin
    RCI.States.SetGLMaterialColors($404, SavedFrontColors.Emission, SavedFrontColors.Ambient,
      SavedFrontColors.Diffuse, SavedFrontColors.Specular, SavedFrontShininess);
    RCI.States.SetGLMaterialColors($405, SavedBackColors.Emission, SavedBackColors.Ambient,
      SavedBackColors.Diffuse, SavedBackColors.Specular, SavedBackShininess);
    RCI.States.SetGLState(stCullFace, SavedCullFaceEnabled);
    UnApplyBlendingMode(RCI);
    if GL_ARB_multitexture and Assigned(glActiveTextureARB) then
    begin
      glActiveTextureARB(WaterTextureUnit0 + 1);
      RCI.States.SetGLCurrentTexture(1, WaterTexture2D, 0);
      RCI.States.PerformDisable(stTexture2D);
      glMatrixMode($1702);
      glPopMatrix;
      glMatrixMode($1700);
      glActiveTextureARB(WaterTextureUnit0);
    end;
    RCI.States.SetGLCurrentTexture(0, WaterTexture2D, 0);
    RCI.States.PerformDisable(stTexture2D);
    glMatrixMode($1702);
    glPopMatrix;
    glMatrixMode($1700);
    RCI.States.PerformGLState(stTexture2D, SavedTextureEnabled);
  end;
end;
{ @end $856E2C }

{ @routine $8574A4 TXWaterShader_SetMirrorTextureSize }
procedure TXWaterShader.SetMirrorTextureSize(Width, Height: Integer);
begin
  if ((Width <> ReflectionWidth) or (Height <> ReflectionHeight)) and
     (Width > 0) and ((Width and (Width - 1)) = 0) and
     (Height > 0) and ((Height and (Height - 1)) = 0) then
  begin
    ReflectionWidth := Width;
    ReflectionHeight := Height;
    DoDestroyFrameBufferObjectHandle;
    DoDestroyMirrorTextureHandle;
  end;
end;
{ @end $8574A4 }

{ @routine $85756C TXWaterShader_SetupReflectionMatrix }
procedure TXWaterShader.SetupReflectionMatrix(var RCI: TRenderContextInfo);
begin
  glLoadIdentity;
  glTranslatef(0.5, 0.5, 0);
  glScalef(0.5, 0.5, 0);
  if (RCI.Scene <> nil) and (TOSWScene(RCI.Scene).CurrentCamera <> nil) and (RCI.Buffer <> nil) then
  begin
    TOSWScene(RCI.Scene).CurrentCamera.ApplyPerspective(
      TOSWSceneBuffer(RCI.Buffer).Viewport, RCI.ViewportSize.cx, RCI.ViewportSize.cy, 96);
    TOSWScene(RCI.Scene).CurrentCamera.Apply;
  end;
  glScalef(1, -1, 1);
end;
{ @end $85756C }

{ @routine $8575D4 TXWaterShader_RenderMirrorTexture }
procedure TXWaterShader.RenderMirrorTexture(var RCI: TRenderContextInfo);
var
  PreviousFramebuffer: TOSWFBOHandle;
  SavedFrontFaceCCW: Boolean;
  ModelView: TMatrix;
  View: TRectangle;
  SavedScaleX, SavedScaleY, SavedNearPlane, SavedDepthOfView: Single;
  ClipPlaneEnabled: Boolean;
  SavedClipPlane: array[0..3] of Double;
begin
  if (not CustomEnable or CustomReflection) and ReflectionEnabled and
     GL_ARB_multitexture and GetGLFBOSupport and GetGLSLSupport and
     Assigned(ReflectionTexture) and Assigned(Framebuffer) and
     (RCI.ViewportSize.cx > 0) and (RCI.ViewportSize.cy > 0) and
     (RCI.Scene <> nil) and (TOSWScene(RCI.Scene).CurrentCamera <> nil) then
  begin
    SetMirrorTextureSize(ReflectionWidth, ReflectionHeight);
    if ReflectionTexture.Handle = 0 then
    begin
      DoDestroyMirrorTextureHandle;
      PreviousFramebuffer := RCI.States.BindedFBOHandle;
      if Assigned(PreviousFramebuffer) then RCI.States.UnbindFBOHandle(PreviousFramebuffer);
      DoAllocateMirrorTextureHandle(RCI);
      if Assigned(PreviousFramebuffer) then RCI.States.BindFBOHandle(PreviousFramebuffer);
    end;
    SavedFrontFaceCCW := RCI.States.GetGLFrontFaceCCW;
    glGetClipPlane(WaterClipPlane, @SavedClipPlane);
    ClipPlaneEnabled := stClipPlane0 in RCI.States.EnabledStates;
    glPushMatrix;
    ModelView := MakeReflectionMatrix(NullVector, YVector);
    View.Left := 0;
    View.Top := 0;
    View.Right := ReflectionWidth;
    View.Bottom := ReflectionHeight;
    SavedScaleX := TOSWScene(RCI.Scene).CurrentCamera.SceneScaleX;
    SavedScaleY := TOSWScene(RCI.Scene).CurrentCamera.SceneScaleY;
    TOSWScene(RCI.Scene).CurrentCamera.SetSceneScaleX(ReflectionWidth / RCI.ViewportSize.cx * SavedScaleX);
    TOSWScene(RCI.Scene).CurrentCamera.SetSceneScaleY(ReflectionHeight / RCI.ViewportSize.cy * SavedScaleY);
    SavedDepthOfView := TOSWScene(RCI.Scene).CurrentCamera.DepthOfView;
    SavedNearPlane := TOSWScene(RCI.Scene).CurrentCamera.NearPlane;
    TOSWScene(RCI.Scene).CurrentCamera.SetDepthOfView(ReflectionDistance);
    RCI.States.BindFBOHandle(Framebuffer);
    if UseReflection then
    begin
      glClear(WaterDepthBufferBit);
      RCI.States.SetGLFrontFaceCW;
      glClipPlane(WaterClipPlane, @ReflectionClipPlane);
      RCI.States.Enable(stClipPlane0);
    end;
    RCI.States.DrawState := 1;
    TOSWScene(RCI.Scene).CurrentCamera.DoBaseRender(View, 96, ReflectionObjects, RCI, True, ModelView, True);
    RCI.States.DrawState := 0;
    if UseReflection then
    begin
      if SavedFrontFaceCCW then RCI.States.SetGLFrontFaceCCW
      else RCI.States.SetGLFrontFaceCW;
      RCI.States.SetGLState(stClipPlane0, ClipPlaneEnabled);
      glClipPlane(WaterClipPlane, @SavedClipPlane);
    end;
    RCI.States.UnbindFBOHandle(Framebuffer);
    TOSWScene(RCI.Scene).CurrentCamera.NearPlane := SavedNearPlane;
    TOSWScene(RCI.Scene).CurrentCamera.SetDepthOfView(SavedDepthOfView);
    TOSWScene(RCI.Scene).CurrentCamera.SetSceneScaleX(SavedScaleX);
    TOSWScene(RCI.Scene).CurrentCamera.SetSceneScaleY(SavedScaleY);
    glPopMatrix;
  end;
end;
{ @end $8575D4 }

function TXWaterShader.ReflectionObjectsCount: Integer;
begin
  Result := ReflectionObjects.Count;
end;

{ @routine $857864 TXWaterShader_ReflectionObjectsAdd }
function TXWaterShader.ReflectionObjectsAdd(Value: TOSWBaseSceneObject): Integer;
begin
  Result := ReflectionObjects.Add(Value);
end;
{ @end $857864 }

function TXWaterShader.ReflectionObjectsIndexOf(Value: TOSWBaseSceneObject): Integer;
begin
  Result := ReflectionObjects.IndexOf(Value);
end;

procedure TXWaterShader.ReflectionObjectsDelete(Index: Integer);
begin
  ReflectionObjects.Delete(Index);
end;

procedure TXWaterShader.ReflectionObjectsRemove(Value: TOSWBaseSceneObject);
begin
  ReflectionObjects.Remove(Value);
end;

{ @routine $857870 TXWaterShader_ReflectionObjectsClear }
procedure TXWaterShader.ReflectionObjectsClear;
begin
  ReflectionObjects.Clear;
end;
{ @end $857870 }

function TXWaterShader.ReflectionObjectsGet(Index: Integer): TOSWBaseSceneObject;
begin
  Result := TOSWBaseSceneObject(ReflectionObjects.Get(Index));
end;

procedure TXWaterShader.ReflectionObjectsSet(Index: Integer; Value: TOSWBaseSceneObject);
begin
  ReflectionObjects.Put(Index, Value);
end;

{ @routine $85787C TXWaterShader_ApplyBlendingMode }
procedure TXWaterShader.ApplyBlendingMode(var RCI: TRenderContextInfo);
begin
  if not RCI.IgnoreBlendingRequests then
  begin
    SavedBlendEnabled := stBlend in RCI.States.EnabledStates;
    SavedAlphaTestEnabled := stAlphaTest in RCI.States.EnabledStates;
    SavedBlendSource := RCI.States.BlendSourceAlpha;
    SavedBlendDestination := RCI.States.BlendDestinationAlpha;
    SavedAlphaFunction := RCI.States.AlphaFunction;
    SavedAlphaReference := RCI.States.AlphaReference;
    case BlendingMode of
      bmOpaque:
        begin
          RCI.States.UnSetGLState(stBlend);
          RCI.States.UnSetGLState(stAlphaTest);
        end;
      bmTransparency:
        begin
          RCI.States.SetGLState(stBlend);
          RCI.States.SetBlendFunc(bfSrcAlpha, bfOneMinusSrcAlpha);
        end;
      bmAdditive:
        begin
          RCI.States.SetGLState(stBlend);
          RCI.States.SetBlendFunc(bfSrcAlpha, bfOne);
        end;
      bmAlphaTest50:
        begin
          RCI.States.UnSetGLState(stBlend);
          RCI.States.UnSetGLState(stAlphaTest);
          RCI.States.SetGLState(stAlphaTest);
          RCI.States.SetGLAlphaFunction(cfGEqual, 0.5);
        end;
      bmAlphaTest100:
        begin
          RCI.States.UnSetGLState(stBlend);
          RCI.States.UnSetGLState(stAlphaTest);
          RCI.States.SetGLState(stAlphaTest);
          RCI.States.SetGLAlphaFunction(cfGEqual, 1);
        end;
      bmModulate:
        begin
          RCI.States.SetGLState(stBlend);
          RCI.States.SetBlendFunc(bfDstColor, bfZero);
        end;
      else debug.Assert(False, '');
    end;
  end;
end;
{ @end $85787C }

{ @routine $8579EC TXWaterShader_UnApplyBlendingMode }
procedure TXWaterShader.UnApplyBlendingMode(var RCI: TRenderContextInfo);
begin
  if not RCI.IgnoreBlendingRequests then
  begin
    RCI.States.SetGLState(stBlend, SavedBlendEnabled);
    RCI.States.SetGLState(stAlphaTest, SavedAlphaTestEnabled);
    RCI.States.SetBlendFunc(SavedBlendSource, SavedBlendDestination);
    RCI.States.SetGLAlphaFunction(SavedAlphaFunction, SavedAlphaReference);
  end;
end;
{ @end $8579EC }

// @unit-initialization $857A90
// @unit-finalization $857A48
initialization
end.
