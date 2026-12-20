unit XPHDR;
{$I oc3.inc}

{ The HDR / depth-of-field post-processing chain of the native unit XPHDR (RTTI unit name):
  TXPHDR (VMT 0x5D1534 area, InstanceSize 0x7C): owns the Gauss, filter and tone-map shaders, the scene/depth/blur
  textures and their frame buffers; TXPHDRItem (VMT 0x5D16D4, InstanceSize 0xD0): one HDR preset of the
  definition file; TXPHDRCollection: the presets of a map (current index saved in the map stream, XMap).
  Ported from the disassembly of decomp/game-g/cossacks.exe (carrier bodies of this repository's decomp/ recovery
  only as hints). Field order and offsets as in port/decl/XPHDR.pas; TXPHDRItem layout from 0x5D3DC8 / 0x5D570C. }

interface

uses
  Classes, OSWVectorTypes, OSWMisc, OSWPersistentClasses, OSWTexture, OSWContext, XPHDRGaussShader,
  XPHDRFilterShader, XPHDRToneMapShader;

type
  TXPHDR = class;
  TXPHDRItem = class;

  TXPHDRCollection = class(TObject)
  public
    FItems: TPersistentObjectList;               { 04 }
    FCurrentHDRIndex: Integer;                   { 08 }
    FHDR: TXPHDR;                                { 0C TXPHDR }
    FLightShader: TOSWShader;                    { 10 TXLightShader }
    FLightPatterns: TCollection;                 { 14 TXLightPatterns }
  public
    constructor Create;                                              { 0x5D5F58 }
    destructor Destroy; override;                                    { 0x5D5FA0 }
    procedure SetHDR(Value: TObject);                                { 0x5D5FD4 }
    procedure SetLightShader(Value: TObject);                        { 0x5D5FFC }
    function Sub_005D6020: TXPHDRItem;                               { add a new preset }
    procedure Sub_005D6044;                                          { clear the presets }
    procedure Sub_005D6050(Flag: Boolean; T: Single);                { apply the current preset (blending) }
    procedure Sub_005D60D4(FocalLength, FocalDNear, FocalDFar: Single); { set the focal values }
    function Sub_005D618C(Index: Integer): TXPHDRItem;               { preset by index (nil if out of range) }
    procedure SetCurrentHDRIndex(Value: Integer);                    { 0x5D61B0 }
    procedure Sub_005D61B0(Value: Integer); inline;
    procedure Sub_005D6200(const FileName: AnsiString);              { load the presets file }
    procedure Sub_005D62D0(Stream: TStream);                         { save the current index (4 bytes) }
    procedure Sub_005D62E8(Stream: TStream);                         { load the current index (4 bytes) }
    property CurrentHDRIndex: Integer read FCurrentHDRIndex write SetCurrentHDRIndex;
  end;

  TXPHDRItem = class(TObject)
  public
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
    FGammaTexture: TOSWLibMaterial;              { A0 }
    FSSAOEnable: Boolean;                        { A4 }
    FSSAODepthMul: Single;                       { A8 }
    FSSAODepthTolerance: Single;                 { AC }
    FSSAOCap: Single;                            { B0 }
    FSSAOMultiplier: Single;                     { B4 }
    FSSAORange: Single;                          { B8 }
    FSSAOToneHDRIntMul: Single;                  { BC }
    FSSAOColor: TAffineVector;                   { C0 }
    FFXAAEnable: Boolean;                        { CC }
  public
    constructor Create;                                              { 0x5D3DC8 }
    destructor Destroy; override;                                    { 0x5D3F90 }
    procedure Sub_005D3FB8(P: TXPHDR; Full: Boolean);                { apply to the HDR chain }
    procedure Sub_005D41A4(P: TXPHDR; Full: Boolean; T: Single);     { apply blended with the second HDR }
    procedure Sub_005D4604(P: TXPHDR; K2: TXPHDRItem; T1, T2, T3: Single; Full: Boolean); { blend two presets }
    procedure Sub_005D56E8(LightShader: TObject);                    { empty in the game }
    procedure Sub_005D56EC(const Value: AnsiString);                 { set the gamma texture name }
    procedure Sub_005D570C(Values: TObject);                         { load from a parser node }
  end;

  TXPHDR = class(TObject)
  public
    FGauss: TXPHDRGaussShader;                   { 04 }
    FFilter: TXPHDRFilterShader;                 { 08 }
    FToneMap: TXPHDRToneMapShader;               { 0C }
    FSceneTexture: TOSWTextureHandle;            { 10 }
    FDepthTexture: TOSWTextureHandle;            { 14 }
    FBlurTexture1: TOSWTextureHandle;            { 18 }
    FBlurTexture2: TOSWTextureHandle;            { 1C }
    FBlurTexture3: TOSWTextureHandle;            { 20 }
    FMultisampleFBO: TOSWFBOHandle;              { 24 }
    FMultisampleColorRB: TOSWRBOHandle;          { 28 }
    FMultisampleDepthRB: TOSWRBOHandle;          { 2C }
    FColorBuffer: TOSWFBOHandle;                 { 30 }
    FBlurFBO1: TOSWFBOHandle;                    { 34 }
    FBlurFBO2: TOSWFBOHandle;                    { 38 }
    FBlurFBO3: TOSWFBOHandle;                    { 3C }
    FEnabled: Boolean;                           { 40 }
    FRendering: Boolean;                         { 41 }
    FWidth: Integer;                             { 44 }
    FHeight: Integer;                            { 48 }
    FBlurWidth: Integer;                         { 4C }
    FBlurHeight: Integer;                        { 50 }
    FMultisampleDirty: Boolean;                  { 54 }
    FBlurDirty: Boolean;                         { 55 }
    FSceneDirty: Boolean;                        { 56 }
    FDepthDirty: Boolean;                        { 57 }
    FDepthAttached: Boolean;                     { 58 }
    Member0035: Integer;                         { 5C HDR passes }
    Member1034: Integer;                         { 60 blur passes }
    FTextureTarget: Cardinal;                    { 64 }
    Presets: TXPHDRCollection;                   { 68 }
    FMaterialLibrary: TOSWMaterialLibrary;       { 6C }
    FField0997: String;                          { 70 material library file name }
    FField0319: String;                          { 74 shader library file name }
    FMaxSamples: Integer;                        { 78 }
  public
    constructor Create;                                              { 0x5D181C }
    destructor Destroy; override;                                    { 0x5D19D4 }
    procedure Sub_005D1B2C;                                          { forget all GL handles }
    function Sub_005D1C08(var rci: TRenderContextInfo): Boolean;     { multisampling usable }
    procedure Sub_005D1C60(var rci: TRenderContextInfo);             { begin rendering into the HDR buffers }
    procedure Sub_005D1DF0(var rci: TRenderContextInfo);             { end rendering }
    procedure Sub_005D1EE8;                                          { mark all buffers dirty }
    procedure Sub_005D1FA4(var rci: TRenderContextInfo);             { blur / HDR passes }
    procedure Sub_005D2234(var rci: TRenderContextInfo);             { final tone-map quad }
    procedure Sub_005D27DC(var rci: TRenderContextInfo; Handle: Integer; Target: Cardinal; State: TOSWState;
      W, H: Integer; S: Single);                                     { draw a textured quad }
    procedure Sub_005D2984(W, H: Integer);                           { set the size }
    procedure Sub_005D29B0(W, H: Integer);                           { set the blur size }
    procedure Sub_005D29CC(var rci: TRenderContextInfo);             { build the multisample buffers }
    procedure Sub_005D2A94;
    procedure Sub_005D2AB4(var rci: TRenderContextInfo);
    procedure Sub_005D2AD4(var rci: TRenderContextInfo);             { build the scene texture }
    procedure Sub_005D2B9C(var rci: TRenderContextInfo);             { build the depth texture }
    procedure Sub_005D2C68(var rci: TRenderContextInfo);             { build the blur textures }
    procedure Sub_005D2EB0;
    procedure Sub_005D2ED0(var rci: TRenderContextInfo);
    procedure Sub_005D2EF4;
    procedure Sub_005D2F4C(var rci: TRenderContextInfo);
    procedure Sub_005D2F6C(var rci: TRenderContextInfo);
    procedure Sub_005D2F8C(var rci: TRenderContextInfo);
    procedure Sub_005D2FAC(var rci: TRenderContextInfo);             { attach the depth texture }
    procedure Sub_005D3018(var rci: TRenderContextInfo);             { detach the depth texture }
    function Sub_005D3094: Boolean;                                  { multisample frame buffers supported }
    function GetHDRSupport: Boolean;                                 { 0x5D30B8 }
    function GetDOFSupport: Boolean;                                 { 0x5D3104 }
    function GetEnabled: Boolean;                                    { 0x5D3124 }
    procedure SetDOFEnabled(Value: Boolean);                         { 0x5D3140 }
    function GetDOFEnabled: Boolean;                                 { 0x5D316C }
    function GetContrastEnabled: Boolean;                            { 0x5D3190 }
    procedure SetContrastEnabled(Value: Boolean);                    { 0x5D319C }
    function GetGammaEnabled: Boolean;                               { 0x5D31A8 }
    procedure SetGammaEnabled(Value: Boolean);                       { 0x5D31B4 }
    procedure SetSSAOEnabled(Value: Boolean);                        { 0x5D31C0 }
    function GetSSAOEnabled: Boolean;                                { 0x5D31EC }
    procedure SetFXAAEnabled(Value: Boolean);                        { 0x5D3210 }
    function GetFXAAEnabled: Boolean;                                { 0x5D323C }
    procedure Sub_005D3260(const FileName: AnsiString);              { load the shader library file }
    procedure Sub_005D3D80;                                          { free the shader programs }
    procedure Sub_005D319C(Value: Boolean); inline;
    procedure Sub_005D31B4(Value: Boolean); inline;
    property Enabled: Boolean read GetEnabled;
    property DOFEnabled: Boolean read GetDOFEnabled write SetDOFEnabled;
    property ContrastEnabled: Boolean read GetContrastEnabled write SetContrastEnabled;
    property GammaEnabled: Boolean read GetGammaEnabled write SetGammaEnabled;
    property SSAOEnabled: Boolean read GetSSAOEnabled write SetSSAOEnabled;
    property FXAAEnabled: Boolean read GetFXAAEnabled write SetFXAAEnabled;
  end;

implementation

uses
  OSWOpenGL, OSWState, OSWScene, OSWGeometry, OSWSerializer, XLightPatterns;

type
  TBlitFramebuffer = procedure(srcX0, srcY0, srcX1, srcY1, dstX0, dstY0, dstX1, dstY1: GLint; mask: GLbitfield;
    filter: GLenum); stdcall;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TXPHDR }

{ 0x5D181C }
constructor TXPHDR.Create;
begin
  inherited Create;
  FGauss := TXPHDRGaussShader.Create(nil);
  FFilter := TXPHDRFilterShader.Create(nil);
  FToneMap := TXPHDRToneMapShader.Create(nil);
  FSceneTexture := TOSWTextureHandle.Create;
  FDepthTexture := TOSWTextureHandle.Create;
  FBlurTexture1 := TOSWTextureHandle.Create;
  FBlurTexture2 := TOSWTextureHandle.Create;
  FBlurTexture3 := TOSWTextureHandle.Create;
  FMultisampleFBO := TOSWFBOHandle.Create;
  FMultisampleColorRB := TOSWRBOHandle.Create;
  FMultisampleDepthRB := TOSWRBOHandle.Create;
  FColorBuffer := TOSWFBOHandle.Create;
  FBlurFBO1 := TOSWFBOHandle.Create;
  FBlurFBO2 := TOSWFBOHandle.Create;
  FBlurFBO3 := TOSWFBOHandle.Create;
  FEnabled := False;
  FWidth := 800;
  FHeight := 600;
  FBlurWidth := FWidth div 4;
  FBlurHeight := FHeight div 4;
  Sub_005D2984(FWidth, FHeight);
  Sub_005D29B0(FBlurWidth, FBlurHeight);
  FMultisampleDirty := True;
  FSceneDirty := True;
  FBlurDirty := True;
  FDepthDirty := True;
  FDepthAttached := False;
  Member0035 := 5;
  Member1034 := 5;
  FTextureTarget := $DE1;
  Presets := nil;
  FMaterialLibrary := TOSWMaterialLibrary.Create(nil);
  FField0997 := '';
  FField0319 := '';
  FMaxSamples := -1;
end;

{ 0x5D19D4 }
destructor TXPHDR.Destroy;
begin
  FGauss.Free;
  FFilter.Free;
  FToneMap.Free;
  if Ord(GetGLVendor) <> 1 then
  begin
    Sub_005D2EB0;
    Sub_005D2EF4;
  end
  else
  begin
    { ATI: the colour frame buffers forget their handles instead of deleting them }
    if FSceneTexture.Handle > 0 then
    begin
      FSceneTexture.Sub_004C0710;
      FColorBuffer.Sub_004C14D8;
      ClearGLError;
    end;
    if FBlurTexture1.Handle > 0 then
    begin
      FBlurTexture1.Sub_004C0710;
      FBlurFBO1.Sub_004C14D8;
      ClearGLError;
    end;
    if FBlurTexture2.Handle > 0 then
    begin
      FBlurTexture2.Sub_004C0710;
      FBlurFBO2.Sub_004C14D8;
      ClearGLError;
    end;
    if FBlurTexture3.Handle > 0 then
    begin
      FBlurTexture3.Sub_004C0710;
      FBlurFBO3.Sub_004C14D8;
      ClearGLError;
    end;
  end;
  FSceneTexture.Free;
  FDepthTexture.Free;
  FBlurTexture1.Free;
  FBlurTexture2.Free;
  FBlurTexture3.Free;
  FMultisampleFBO.Sub_004C1B84;
  FMultisampleColorRB.Destroy;
  FMultisampleDepthRB.Destroy;
  FColorBuffer.Sub_004C1B84;
  FBlurFBO1.Sub_004C1B84;
  FBlurFBO2.Sub_004C1B84;
  FBlurFBO3.Sub_004C1B84;
  FColorBuffer.Free;
  FBlurFBO1.Free;
  FBlurFBO2.Free;
  FBlurFBO3.Free;
  FMultisampleFBO.Free;
  FMaterialLibrary.Destroy;
  inherited Destroy;
end;

{ 0x5D1B2C }
procedure TXPHDR.Sub_005D1B2C;
begin
  try
    FSceneTexture.Sub_004C0710;
    FDepthTexture.Sub_004C0710;
    FBlurTexture1.Sub_004C0710;
    FBlurTexture2.Sub_004C0710;
    FBlurTexture3.Sub_004C0710;
    FMultisampleFBO.Sub_004C0710;
    FMultisampleColorRB.Sub_004C0710;
    FMultisampleDepthRB.Sub_004C0710;
    FColorBuffer.Sub_004C0710;
    FBlurFBO1.Sub_004C0710;
    FBlurFBO2.Sub_004C0710;
    FBlurFBO3.Sub_004C0710;
  except
  end;
  FMultisampleDirty := True;
  FSceneDirty := True;
  FBlurDirty := True;
  FDepthDirty := True;
  FDepthAttached := False;
end;

{ 0x5D1C08 }
function TXPHDR.Sub_005D1C08(var rci: TRenderContextInfo): Boolean;
begin
  if FMaxSamples = -1 then
    glGetIntegerv($8D57, @FMaxSamples);              { GL_MAX_SAMPLES_EXT }
  Result := (FMaxSamples >= 2) and Sub_005D3094 and
    (Byte(TOSWSceneBuffer(rci.buffer).FAntiAliasing) > 1) and (Ord(GetGLVendor) <> 1) and
    (G00902DDC <= $20012);
end;

{ 0x5D1C60 }
procedure TXPHDR.Sub_005D1C60(var rci: TRenderContextInfo);
var
  Bufs: array[0..1] of Cardinal;
  R: TRectangle;
begin
  if not GetEnabled then
    Exit;
  FRendering := True;
  Sub_005D2984(rci.viewPortSize.cx, rci.viewPortSize.cy);
  if TOSWSceneBuffer(rci.buffer).FAntiAliasing <> FMultisampleColorRB.AntiAliasing then
  begin
    FMultisampleDirty := True;
    FMultisampleColorRB.Sub_004C111C(TOSWSceneBuffer(rci.buffer).FAntiAliasing);
  end;
  if FSceneDirty then
  begin
    Sub_005D2ED0(rci);
    Sub_005D2F4C(rci);
  end;
  rci.GLStates.Sub_0088F2D0(FColorBuffer);
  if GetDOFEnabled then
  begin
    if FDepthDirty then
      Sub_005D2F6C(rci)
    else if FDepthTexture.Handle = 0 then
      Sub_005D2B9C(rci);
    if not FDepthAttached then
      Sub_005D2FAC(rci);
    Bufs[0] := $8CE0;                                 { GL_COLOR_ATTACHMENT0 }
    Bufs[1] := $8D00;                                 { GL_DEPTH_ATTACHMENT }
    glDrawBuffersARB(2, @Bufs[0]);
  end
  else if FDepthAttached then
    Sub_005D3018(rci);
  if Sub_005D1C08(rci) then
  begin
    rci.GLStates.Sub_0088F318(FColorBuffer);
    if FMultisampleDirty then
      Sub_005D2AB4(rci);
    rci.GLStates.Sub_0088F2D0(FMultisampleFBO);
  end;
  glClear($100);                                      { GL_DEPTH_BUFFER_BIT }
  if (rci.viewPortSize.cx <> FWidth) or (rci.viewPortSize.cy <> FHeight) then
  begin
    R.Left := 0;
    R.Top := 0;
    R.Width := FWidth;
    R.Height := FHeight;
    glViewport(0, 0, R.Width, R.Height);
    glMatrixMode($1701);                              { GL_PROJECTION }
    glPushMatrix;
    glLoadIdentity;
    TOSWScene(rci.scene).FCurrentGLCamera.Sub_004CD334(R, FWidth, FHeight, $60,
      TOSWScene(rci.scene).FCurrentGLCamera.FDepthOfView);
    glMatrixMode($1700);                              { GL_MODELVIEW }
  end;
end;

{ 0x5D1DF0 }
procedure TXPHDR.Sub_005D1DF0(var rci: TRenderContextInfo);
begin
  if not FRendering then
    Exit;
  FRendering := False;
  if (rci.viewPortSize.cx <> FWidth) or (rci.viewPortSize.cy <> FHeight) then
  begin
    glViewport(0, 0, rci.viewPortSize.cx, rci.viewPortSize.cy);
    glMatrixMode($1701);
    glPopMatrix;
    glMatrixMode($1700);
  end;
  if Sub_005D1C08(rci) then
  begin
    glBindFramebufferEXT($8D40, 0);                   { GL_FRAMEBUFFER_EXT }
    glBindFramebufferEXT($8CA8, FMultisampleFBO.Handle); { GL_READ_FRAMEBUFFER_EXT }
    glBindFramebufferEXT($8CA9, FColorBuffer.Handle);    { GL_DRAW_FRAMEBUFFER_EXT }
    TBlitFramebuffer(glBlitFramebufferEXT)(0, 0, FWidth, FHeight, 0, 0, FWidth, FHeight, $4100, $2601);
    glBindFramebufferEXT($8CA8, 0);
    glBindFramebufferEXT($8CA9, 0);
    rci.GLStates.Sub_0088F318(FMultisampleFBO);
  end
  else
    rci.GLStates.Sub_0088F318(FColorBuffer);
end;

{ 0x5D1EE8 }
procedure TXPHDR.Sub_005D1EE8;
begin
  FBlurDirty := True;
  FSceneDirty := True;
  FDepthDirty := True;
  FMultisampleDirty := True;
end;

{ 0x5D1FA4 }
procedure TXPHDR.Sub_005D1FA4(var rci: TRenderContextInfo);
var
  SaveFog, SaveBlend, SaveDepth: Boolean;
  TexState: TOSWState;
  Color: TVector;
  I: Integer;

  { 0x5D1EFC (nested): one pass from Texture into FBO with an optional shader }
  procedure Pass(Shader: TOSWShader; Texture: TOSWTextureHandle; FBO: TOSWFBOHandle);
  begin
    if Shader <> nil then
      rci.GLStates.Sub_0088F1B8(Shader, rci, Self);
    rci.GLStates.Sub_0088F2D0(FBO);
    Sub_005D27DC(rci, Texture.Handle, FTextureTarget, TexState, FBlurWidth, FBlurHeight, 0);
    rci.GLStates.Sub_0088F318(FBO);
    if Shader <> nil then
      rci.GLStates.Sub_0088F244(Shader, rci);
  end;

begin
  if not GetEnabled then
    Exit;
  Sub_005D29B0(rci.viewPortSize.cx div 4, rci.viewPortSize.cy div 4);
  if FBlurDirty then
    Sub_005D2F8C(rci);
  glMatrixMode($1700);
  glPushMatrix;
  glLoadIdentity;
  glScalef(2 / FBlurWidth, 2 / FBlurHeight, 1);
  glMatrixMode($1701);
  glPushMatrix;
  glLoadIdentity;
  glViewport(0, 0, FBlurWidth, FBlurHeight);
  SaveFog := stFog in rci.GLStates.States;
  SaveBlend := stBlend in rci.GLStates.States;
  SaveDepth := stDepthTest in rci.GLStates.States;
  TexState := rci.GLStates.Sub_0088FD34(FTextureTarget);
  glGetFloatv($B00, @Color);                          { GL_CURRENT_COLOR }
  rci.GLStates.Sub_0088EFE8(stFog);
  rci.GLStates.Sub_0088EFE8(stBlend);
  rci.GLStates.Sub_0088EFE8(stDepthTest);
  glColor4f(1, 1, 1, 1);
  Pass(FFilter, FSceneTexture, FBlurFBO3);
  Pass(nil, FSceneTexture, FBlurFBO2);
  rci.GLStates.Sub_0088F1B8(FGauss, rci, Self);
  for I := 0 to Member1034 - 1 do
  begin
    Pass(nil, FBlurTexture3, FBlurFBO1);
    Pass(nil, FBlurTexture1, FBlurFBO3);
  end;
  for I := 0 to Member0035 - 1 do
  begin
    Pass(nil, FBlurTexture2, FBlurFBO1);
    Pass(nil, FBlurTexture1, FBlurFBO2);
  end;
  rci.GLStates.Sub_0088F244(FGauss, rci);
  glColor4fv(@Color);
  rci.GLStates.Sub_0088F0E0(stDepthTest, SaveDepth);
  rci.GLStates.Sub_0088F0E0(stBlend, SaveBlend);
  rci.GLStates.Sub_0088F0E0(stFog, SaveFog);
  glViewport(0, 0, rci.viewPortSize.cx, rci.viewPortSize.cy);
  glMatrixMode($1701);
  glPopMatrix;
  glMatrixMode($1700);
  glPopMatrix;
end;

{ 0x5D2234 }
procedure TXPHDR.Sub_005D2234(var rci: TRenderContextInfo);
var
  SaveDepth, SaveFog, SaveBlend, SaveTex: Boolean;
  TexState: TOSWState;
  Tex: TOSWTexture;
begin
  if not GetEnabled then
    Exit;
  glMatrixMode($1700);
  glPushMatrix;
  glLoadIdentity;
  glScalef(2 / rci.viewPortSize.cx, 2 / rci.viewPortSize.cy, 1);
  glMatrixMode($1701);
  glPushMatrix;
  glLoadIdentity;
  SaveDepth := stDepthTest in rci.GLStates.States;
  SaveFog := stFog in rci.GLStates.States;
  SaveBlend := stBlend in rci.GLStates.States;
  TexState := rci.GLStates.Sub_0088FD34(FTextureTarget);
  SaveTex := TexState in rci.GLStates.States;
  rci.GLStates.Sub_0088EFE8(stDepthTest);
  rci.GLStates.Sub_0088EFE8(stFog);
  rci.GLStates.Sub_0088EF90(stBlend);
  rci.GLStates.Sub_0088EF90(TexState);
  glActiveTextureARB($84C0);
  rci.GLStates.Sub_0088F8A8(0, FTextureTarget, FSceneTexture.Handle);
  rci.GLStates.Sub_0088EF90(TexState);
  glActiveTextureARB($84C1);
  rci.GLStates.Sub_0088F8A8(1, FTextureTarget, FBlurTexture2.Handle);
  glEnable(FTextureTarget);
  glActiveTextureARB($84C2);
  rci.GLStates.Sub_0088F8A8(2, FTextureTarget, FBlurTexture3.Handle);
  glEnable(FTextureTarget);
  if GetDOFEnabled then
  begin
    glActiveTextureARB($84C3);
    rci.GLStates.Sub_0088F8A8(3, FTextureTarget, FDepthTexture.Handle);
    glEnable(FTextureTarget);
  end;
  if GetGammaEnabled and (FToneMap.FGammaTexture <> nil) then
  begin
    if not FToneMap.FGammaTexture.FMaterial.GetTexture.Sub_004ED140 then
      FToneMap.FGammaTexture.FMaterial.GetTexture.Sub_004ED14C;
    glActiveTextureARB($84C4);
    rci.GLStates.Sub_0088F8A8(4, FTextureTarget,
      FToneMap.FGammaTexture.FMaterial.GetTexture.FTextureHandle.Handle);
    glEnable(FTextureTarget);
  end;
  rci.GLStates.Sub_0088F1B8(FToneMap, rci, Self);
  glBegin(7);                                         { GL_QUADS }
  glMultiTexCoord2fARB($84C0, 1, 0);
  glMultiTexCoord2fARB($84C1, 1, 0);
  glMultiTexCoord2fARB($84C2, 1, 0);
  if GetDOFEnabled then
    glMultiTexCoord2fARB($84C3, 1, 0);
  glVertex2f(FWidth * 0.5, (-FHeight) * 0.5);
  glMultiTexCoord2fARB($84C0, 1, 1);
  glMultiTexCoord2fARB($84C1, 1, 1);
  glMultiTexCoord2fARB($84C2, 1, 1);
  if GetDOFEnabled then
    glMultiTexCoord2fARB($84C3, 1, 1);
  glVertex2f(FWidth * 0.5, FHeight * 0.5);
  glMultiTexCoord2fARB($84C0, 0, 1);
  glMultiTexCoord2fARB($84C1, 0, 1);
  glMultiTexCoord2fARB($84C2, 0, 1);
  if GetDOFEnabled then
    glMultiTexCoord2fARB($84C3, 0, 1);
  glVertex2f((-FWidth) * 0.5, FHeight * 0.5);
  glMultiTexCoord2fARB($84C0, 0, 0);
  glMultiTexCoord2fARB($84C1, 0, 0);
  glMultiTexCoord2fARB($84C2, 0, 0);
  if GetDOFEnabled then
    glMultiTexCoord2fARB($84C3, 0, 0);
  glVertex2f((-FWidth) * 0.5, (-FHeight) * 0.5);
  glEnd;
  rci.GLStates.Sub_0088F244(FToneMap, rci);
  if GetGammaEnabled and (FToneMap.FGammaTexture <> nil) then
  begin
    glActiveTextureARB($84C4);
    rci.GLStates.Sub_0088F8A8(4, FTextureTarget, 0);
    glDisable(FTextureTarget);
  end;
  if GetDOFEnabled then
  begin
    glActiveTextureARB($84C3);
    rci.GLStates.Sub_0088F8A8(3, FTextureTarget, 0);
    glDisable(FTextureTarget);
  end;
  glActiveTextureARB($84C2);
  rci.GLStates.Sub_0088F8A8(2, FTextureTarget, 0);
  glDisable(FTextureTarget);
  glActiveTextureARB($84C1);
  rci.GLStates.Sub_0088F8A8(1, FTextureTarget, 0);
  glDisable(FTextureTarget);
  glActiveTextureARB($84C0);
  rci.GLStates.Sub_0088F8A8(0, FTextureTarget, 0);
  rci.GLStates.Sub_0088EFE8(TexState);
  rci.GLStates.Sub_0088F0E0(TexState, SaveTex);
  rci.GLStates.Sub_0088F0E0(stBlend, SaveBlend);
  rci.GLStates.Sub_0088F0E0(stFog, SaveFog);
  rci.GLStates.Sub_0088F0E0(stDepthTest, SaveDepth);
  glMatrixMode($1701);
  glPopMatrix;
  glMatrixMode($1700);
  glPopMatrix;
end;

{ 0x5D27DC }
procedure TXPHDR.Sub_005D27DC(var rci: TRenderContextInfo; Handle: Integer; Target: Cardinal; State: TOSWState;
  W, H: Integer; S: Single);
begin
  rci.GLStates.Sub_0088F8A8(0, Target, Handle);
  rci.GLStates.Sub_0088EF90(State);
  glBegin(7);
  glTexCoord2f(1, 0);
  glVertex2f((1 + S) * (W * 0.5), (1 + S) * ((-H) * 0.5));
  glTexCoord2f(1, 1);
  glVertex2f((1 + S) * (W * 0.5), (1 + S) * (H * 0.5));
  glTexCoord2f(0, 1);
  glVertex2f((1 + S) * ((-W) * 0.5), (1 + S) * (H * 0.5));
  glTexCoord2f(0, 0);
  glVertex2f((1 + S) * ((-W) * 0.5), (1 + S) * ((-H) * 0.5));
  glEnd;
  rci.GLStates.Sub_0088F8A8(0, Target, 0);
  rci.GLStates.Sub_0088EFE8(State);
end;

{ 0x5D2984 }
procedure TXPHDR.Sub_005D2984(W, H: Integer);
begin
  if FWidth <> W then
  begin
    FWidth := W;
    FMultisampleDirty := True;
    FSceneDirty := True;
    FDepthDirty := True;
  end;
  if FHeight <> H then
  begin
    FHeight := H;
    FMultisampleDirty := True;
    FSceneDirty := True;
    FDepthDirty := True;
  end;
end;

{ 0x5D29B0 }
procedure TXPHDR.Sub_005D29B0(W, H: Integer);
begin
  if W <> FBlurWidth then
  begin
    FBlurWidth := W;
    FBlurDirty := True;
  end;
  if H <> FBlurHeight then
  begin
    FBlurHeight := H;
    FBlurDirty := True;
  end;
end;

{ 0x5D29CC }
procedure TXPHDR.Sub_005D29CC(var rci: TRenderContextInfo);
begin
  FMultisampleColorRB.Sub_004C110C(FHeight);
  FMultisampleColorRB.Sub_004C10FC(FWidth);
  FMultisampleColorRB.Sub_004C10EC($8058);           { GL_RGBA8 }
  FMultisampleColorRB.Sub_004C111C(TOSWSceneBuffer(rci.buffer).FAntiAliasing);
  FMultisampleDepthRB.Sub_004C110C(FHeight);
  FMultisampleDepthRB.Sub_004C10FC(FWidth);
  FMultisampleDepthRB.Sub_004C10EC($81A6);           { GL_DEPTH_COMPONENT24 }
  FMultisampleDepthRB.Sub_004C111C(TOSWSceneBuffer(rci.buffer).FAntiAliasing);
  FMultisampleFBO.Sub_004C0710;
  if FMultisampleFBO.Handle = 0 then
    FMultisampleFBO.Sub_004C06C0;
  rci.GLStates.Sub_0088F2D0(FMultisampleFBO);
  FMultisampleFBO.Sub_004C17D8($8CE0, FMultisampleColorRB);
  FMultisampleFBO.Sub_004C17D8($8D00, FMultisampleDepthRB);
  rci.GLStates.Sub_0088F318(FMultisampleFBO);
  FMultisampleFBO.Sub_004C15BC;
end;

{ 0x5D2A94 }
procedure TXPHDR.Sub_005D2A94;
begin
  FMultisampleColorRB.Sub_004C0710;
  FMultisampleDepthRB.Sub_004C0710;
  FMultisampleFBO.Sub_004C0710;
end;

{ 0x5D2AB4 }
procedure TXPHDR.Sub_005D2AB4(var rci: TRenderContextInfo);
begin
  Sub_005D2A94;
  Sub_005D29CC(rci);
  FMultisampleDirty := False;
end;

{ 0x5D2AD4 }
procedure TXPHDR.Sub_005D2AD4(var rci: TRenderContextInfo);
begin
  if FSceneTexture.Handle = 0 then
  begin
    FSceneTexture.Sub_004C06C0;
    rci.GLStates.Sub_0088F8A8(0, FTextureTarget, FSceneTexture.Handle);
    glTexParameteri(FTextureTarget, $2801, $2601);
    glTexParameteri(FTextureTarget, $2800, $2601);
    glTexParameteri(FTextureTarget, $2802, $812F);
    glTexParameteri(FTextureTarget, $2803, $812F);
    glTexImage2D(FTextureTarget, 0, $8058, FWidth, FHeight, 0, $1908, $1406, nil);
    FColorBuffer.Sub_004C0710;
    FColorBuffer.Sub_004C18C0(FTextureTarget, FSceneTexture.Handle, FWidth, FHeight, FColorBuffer.DepthBuffer,
      False);
  end;
end;

{ 0x5D2B9C }
procedure TXPHDR.Sub_005D2B9C(var rci: TRenderContextInfo);
begin
  if (FDepthTexture.Handle = 0) and GetDOFEnabled then
  begin
    FDepthTexture.Sub_004C06C0;
    rci.GLStates.Sub_0088F8A8(0, FTextureTarget, FDepthTexture.Handle);
    glTexParameteri(FTextureTarget, $2801, $2601);
    glTexParameteri(FTextureTarget, $2800, $2601);
    glTexParameteri(FTextureTarget, $2802, $812F);
    glTexParameteri(FTextureTarget, $2803, $812F);
    glTexParameteri(FTextureTarget, $884B, $1909);   { GL_DEPTH_TEXTURE_MODE = GL_LUMINANCE }
    glTexImage2D(FTextureTarget, 0, $81A6, FWidth, FHeight, 0, $1902, $1406, nil);
    FDepthAttached := False;
  end;
end;

{ 0x5D2C68 }
procedure TXPHDR.Sub_005D2C68(var rci: TRenderContextInfo);

  procedure Build(Tex: TOSWTextureHandle; FBO: TOSWFBOHandle);
  begin
    Tex.Sub_004C06C0;
    rci.GLStates.Sub_0088F8A8(0, FTextureTarget, Tex.Handle);
    glTexParameteri(FTextureTarget, $2801, $2601);
    glTexParameteri(FTextureTarget, $2800, $2601);
    glTexParameteri(FTextureTarget, $2802, $812F);
    glTexParameteri(FTextureTarget, $2803, $812F);
    glTexImage2D(FTextureTarget, 0, $8058, FBlurWidth, FBlurHeight, 0, $1908, $1406, nil);
    FBO.Sub_004C0710;
    FBO.Sub_004C18C0(FTextureTarget, Tex.Handle, FBlurWidth, FBlurHeight, FBO.DepthBuffer, False);
  end;

begin
  if FBlurTexture1.Handle = 0 then
    Build(FBlurTexture1, FBlurFBO1);
  if FBlurTexture2.Handle = 0 then
    Build(FBlurTexture2, FBlurFBO2);
  if FBlurTexture3.Handle = 0 then
    Build(FBlurTexture3, FBlurFBO3);
end;

{ 0x5D2EB0 }
procedure TXPHDR.Sub_005D2EB0;
begin
  if FSceneTexture.Handle <= 0 then
    Exit;
  FSceneTexture.Sub_004C0710;
  FColorBuffer.Sub_004C0710;
  ClearGLError;
end;

{ 0x5D2ED0 }
procedure TXPHDR.Sub_005D2ED0(var rci: TRenderContextInfo);
begin
  if FDepthTexture.Handle <= 0 then
    Exit;
  Sub_005D3018(rci);
  FDepthTexture.Sub_004C0710;
  ClearGLError;
end;

{ 0x5D2EF4 }
procedure TXPHDR.Sub_005D2EF4;
begin
  if FBlurTexture1.Handle > 0 then
  begin
    FBlurTexture1.Sub_004C0710;
    FBlurFBO1.Sub_004C0710;
    ClearGLError;
  end;
  if FBlurTexture2.Handle > 0 then
  begin
    FBlurTexture2.Sub_004C0710;
    FBlurFBO2.Sub_004C0710;
    ClearGLError;
  end;
  if FBlurTexture3.Handle <= 0 then
    Exit;
  FBlurTexture3.Sub_004C0710;
  FBlurFBO3.Sub_004C0710;
  ClearGLError;
end;

{ 0x5D2F4C }
procedure TXPHDR.Sub_005D2F4C(var rci: TRenderContextInfo);
begin
  Sub_005D2EB0;
  Sub_005D2AD4(rci);
  FSceneDirty := False;
end;

{ 0x5D2F6C }
procedure TXPHDR.Sub_005D2F6C(var rci: TRenderContextInfo);
begin
  Sub_005D2ED0(rci);
  Sub_005D2B9C(rci);
  FDepthDirty := False;
end;

{ 0x5D2F8C }
procedure TXPHDR.Sub_005D2F8C(var rci: TRenderContextInfo);
begin
  Sub_005D2EF4;
  Sub_005D2C68(rci);
  FBlurDirty := False;
end;

{ 0x5D2FAC }
procedure TXPHDR.Sub_005D2FAC(var rci: TRenderContextInfo);
var
  WasBound: Boolean;
begin
  if GetDOFEnabled and (FColorBuffer.Handle <> 0) and not FDepthAttached then
  begin
    WasBound := FColorBuffer.Bound;
    if not WasBound then
      rci.GLStates.Sub_0088F2D0(FColorBuffer);
    FColorBuffer.Sub_004C187C($8D00, FTextureTarget, FDepthTexture.Handle, 0);
    if not WasBound then
      rci.GLStates.Sub_0088F318(FColorBuffer);
    FDepthAttached := True;
  end;
end;

{ 0x5D3018 }
procedure TXPHDR.Sub_005D3018(var rci: TRenderContextInfo);
var
  WasBound: Boolean;
begin
  if FDepthAttached and (FColorBuffer.Handle <> 0) then
  begin
    WasBound := FColorBuffer.Bound;
    if not WasBound then
      rci.GLStates.Sub_0088F2D0(FColorBuffer);
    FColorBuffer.Sub_004C187C($8D00, FTextureTarget, 0, 0);
    FColorBuffer.Sub_004C15BC;
    if FColorBuffer.DepthBuffer <> nil then
      FColorBuffer.Sub_004C17D8($8D00, FColorBuffer.DepthBuffer);
    if not WasBound then
      rci.GLStates.Sub_0088F318(FColorBuffer);
    FDepthAttached := False;
  end;
end;

{ 0x5D3094 }
function TXPHDR.Sub_005D3094: Boolean;
begin
  Result := GL_EXT_framebuffer_object and GL_EXT_framebuffer_multisample and GL_EXT_framebuffer_blit;
end;

{ 0x5D30B8 }
function TXPHDR.GetHDRSupport: Boolean;
begin
  Result := GL_EXT_framebuffer_object and GL_ARB_shader_objects and GL_ARB_fragment_shader and
    GL_ARB_vertex_shader and (GL_EXT_texture_rectangle or GL_ARB_texture_non_power_of_two) and
    GL_ARB_texture_float;
end;

{ 0x5D3104 }
function TXPHDR.GetDOFSupport: Boolean;
begin
  Result := GetHDRSupport and GL_ARB_draw_buffers;
end;

{ 0x5D3124 }
function TXPHDR.GetEnabled: Boolean;
begin
  Result := FEnabled and GetHDRSupport;
end;

{ 0x5D3140 }
procedure TXPHDR.SetDOFEnabled(Value: Boolean);
begin
  if GetDOFSupport then
    FToneMap.Sub_005D0670(Value)
  else
    FToneMap.Sub_005D0670(False);
end;

{ 0x5D316C }
function TXPHDR.GetDOFEnabled: Boolean;
begin
  Result := FToneMap.Sub_005D0650 and GetDOFSupport;
end;

{ 0x5D3190 }
function TXPHDR.GetContrastEnabled: Boolean;
begin
  Result := FToneMap.Sub_005D0684;
end;

{ 0x5D319C }
procedure TXPHDR.SetContrastEnabled(Value: Boolean);
begin
  FToneMap.Sub_005D06A4(Value);
end;

procedure TXPHDR.Sub_005D319C(Value: Boolean);
begin
  SetContrastEnabled(Value);
end;

{ 0x5D31A8 }
function TXPHDR.GetGammaEnabled: Boolean;
begin
  Result := FToneMap.Sub_005D06C0;
end;

{ 0x5D31B4 }
procedure TXPHDR.SetGammaEnabled(Value: Boolean);
begin
  FToneMap.Sub_005D06E0(Value);
end;

procedure TXPHDR.Sub_005D31B4(Value: Boolean);
begin
  SetGammaEnabled(Value);
end;

{ 0x5D31C0 }
procedure TXPHDR.SetSSAOEnabled(Value: Boolean);
begin
  if GetDOFSupport then
    FToneMap.Sub_005D071C(Value)
  else
    FToneMap.Sub_005D071C(False);
end;

{ 0x5D31EC }
function TXPHDR.GetSSAOEnabled: Boolean;
begin
  Result := GetDOFEnabled and FToneMap.Sub_005D06FC;
end;

{ 0x5D3210 }
procedure TXPHDR.SetFXAAEnabled(Value: Boolean);
begin
  if GetDOFSupport then
    FToneMap.Sub_005D0758(Value)
  else
    FToneMap.Sub_005D0758(False);
end;

{ 0x5D323C }
function TXPHDR.GetFXAAEnabled: Boolean;
begin
  Result := GetDOFEnabled and FToneMap.Sub_005D0738;
end;

{ 0x5D3260: keys of the shader library file; tone-map files [0..19] vertex, [20..39] fragment programs }
procedure TXPHDR.Sub_005D3260(const FileName: AnsiString);
const
  ToneKeys: array[0..ToneProgramCount - 1] of String = ('Tone', 'ToneCont', 'ToneGamma', 'ToneContGamma',
    'ToneDOF', 'ToneDOFCont', 'ToneDOFGamma', 'ToneDOFContGamma', 'ToneDOFSSAO', 'ToneDOFContSSAO',
    'ToneDOFGammaSSAO', 'ToneDOFContGammaSSAO', 'ToneDOFFXAA', 'ToneDOFContFXAA', 'ToneDOFGammaFXAA',
    'ToneDOFContGammaFXAA', 'ToneDOFSSAOFXAA', 'ToneDOFContSSAOFXAA', 'ToneDOFGammaSSAOFXAA',
    'ToneDOFContGammaSSAOFXAA');
var
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
  K: Integer;
begin
  Parser := TOSWParserEx.Create;
  try
    Parser.Sub_008990CC(FileName);
    if Parser.Sub_0089909C > 0 then
    begin
      Node := Parser.Sub_008990A4(0);
      FFilter.FFileFP := Node.Sub_00896BAC('FilterFP', '');
      FFilter.FFileVP := Node.Sub_00896BAC('FilterVP', '');
      FGauss.FFileFP := Node.Sub_00896BAC('GaussFP', '');
      FGauss.FFileVP := Node.Sub_00896BAC('GaussVP', '');
      { the game reads FP then VP of each program, in the order of ToneKeys }
      for K := 0 to ToneProgramCount - 1 do
      begin
        FToneMap.FFiles[ToneProgramCount + K] := Node.Sub_00896BAC(ToneKeys[K] + 'FP', '');
        FToneMap.FFiles[K] := Node.Sub_00896BAC(ToneKeys[K] + 'VP', '');
      end;
      FFilter.Sub_005BD7EC;
      FGauss.Sub_005BCF60;
      FToneMap.Sub_005D0D1C;
    end;
    Parser.Free;
  finally
  end;
end;

{ 0x5D3D80 }
procedure TXPHDR.Sub_005D3D80;
begin
  try
    FFilter.Sub_005BD688;
    FGauss.Sub_005BC81C;
    FToneMap.Sub_005D00CC;
  except
  end;
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TXPHDRItem }

{ 0x5D3DC8 }
constructor TXPHDRItem.Create;
begin
  inherited Create;
  FName := 'PHDRDefName';
  FEnabled := True;
  FBlurOffset := 0.00390625;
  FBlurNumPasses := 5;
  FHDRNumPasses := 5;
  FContrastBright := 1;
  FContrastSaturate := 1;
  FContrastContrast := 1;
  FContrastAvgLumR := 0.5;
  FContrastAvgLumG := 0.5;
  FContrastAvgLumB := 0.5;
  FContrastAfterBlur := 0;
  FContrastVignetteInner := 2;
  FContrastVignetteOuter := 2;
  FContrastVignetteAdjust := 1;
  FContrastEnabled := False;
  FTMBlurOpacity := 0.4;
  FTMHDRIntencity := 0.7;
  FTMMulColor := XYZWHmgVector;
  FTMBrightMax := 0.7;
  FHDRFilterColor := Sub_004A21E8(0.125, 0, 1, 1);
  FHDRFilterStart := 0;
  FHDRFilterEnd := 1;
  FHDRSmoothStart := 0.5;
  FHDRSmoothEnd := 1;
  FTwoSideHDREnabled := False;
  FSecondHDRIndex := -1;
  FGammaEnabled := False;
  FGammaFade := 1;
  FGammaTexName := '';
  FGammaTexture := nil;
  FSSAOEnable := False;
  FSSAODepthMul := 0.25;
  FSSAODepthTolerance := 0;
  FSSAOCap := 1;
  FSSAOMultiplier := 500;
  FSSAORange := 20;
  FSSAOToneHDRIntMul := 1.2;
  FSSAOColor := G008F7920;
  FFXAAEnable := False;
end;

{ 0x5D3F90 }
destructor TXPHDRItem.Destroy;
begin
  inherited Destroy;
end;

{ 0x5D3FB8 }
procedure TXPHDRItem.Sub_005D3FB8(P: TXPHDR; Full: Boolean);
var
  T: TXPHDRToneMapShader;
begin
  if P = nil then
    Exit;
  P.FEnabled := FEnabled;
  T := P.FToneMap;
  T.FBlurOpacity := FTMBlurOpacity;
  T.FHDRIntencity := FTMHDRIntencity;
  T.FMulColor := FTMMulColor;
  T.FBrightMax := FTMBrightMax;
  if Full then
  begin
    T.FFocalLength := FFocalLength;
    T.FFocalDNear := FFocalDNear;
    T.FFocalDFar := FFocalDFar;
    T.FSSAODepthMul := FSSAODepthMul;
    T.FSSAODepthTolerance := FSSAODepthTolerance;
    T.FSSAOCap := FSSAOCap;
    T.FSSAOMultiplier := FSSAOMultiplier;
    T.FSSAORange := FSSAORange;
    T.FSSAOToneHDRIntMul := FSSAOToneHDRIntMul;
    T.FSSAOColor := FSSAOColor;
  end;
  T := P.FToneMap;
  T.FBright := FContrastBright;
  T.FSaturate := FContrastSaturate;
  T.FContrast := FContrastContrast;
  T.FAvgLumR := FContrastAvgLumR;
  T.FAvgLumG := FContrastAvgLumG;
  T.FAvgLumB := FContrastAvgLumB;
  T.FAfterBlur := FContrastAfterBlur;
  T.FVignetteInner := FContrastVignetteInner;
  T.FVignetteOuter := FContrastVignetteOuter;
  T.FVignetteAdjust := FContrastVignetteAdjust;
  P.SetContrastEnabled(FContrastEnabled);
  P.FGauss.FBlurOffset := FBlurOffset;
  P.Member0035 := FBlurNumPasses;
  P.Member1034 := FHDRNumPasses;
  P.FFilter.FilterColor := FHDRFilterColor;
  P.FFilter.FilterStart := FHDRFilterStart;
  P.FFilter.FilterEnd := FHDRFilterEnd;
  P.FFilter.SmoothStart := FHDRSmoothStart;
  P.FFilter.SmoothEnd := FHDRSmoothEnd;
  P.SetGammaEnabled(FGammaEnabled);
  P.FToneMap.FGammaFade := FGammaFade;
  if (FGammaTexName <> '') and (FGammaTexture = nil) then
  begin
    FGammaTexture := P.FMaterialLibrary.Sub_004F20B4(FGammaTexName);
    if FGammaTexture = nil then
      FGammaTexName := '';
  end;
  P.FToneMap.FGammaTexture := FGammaTexture;
end;

{ 0x5D41A4 }
procedure TXPHDRItem.Sub_005D41A4(P: TXPHDR; Full: Boolean; T: Single);
var
  O: TXPHDRItem;
  S: TXPHDRToneMapShader;
begin
  if P = nil then
    Exit;
  if FTwoSideHDREnabled then
    O := P.Presets.Sub_005D618C(FSecondHDRIndex)
  else
    O := nil;
  if (O = nil) or (O = Self) then
    Exit;
  P.FEnabled := FEnabled;
  S := P.FToneMap;
  S.FBlurOpacity := Sub_004A2B6C(O.FTMBlurOpacity, FTMBlurOpacity, T);
  S.FHDRIntencity := Sub_004A2B6C(O.FTMHDRIntencity, FTMHDRIntencity, T);
  S.FMulColor := Sub_004A2DB0(O.FTMMulColor, FTMMulColor, T);
  S.FBrightMax := Sub_004A2B6C(O.FTMBrightMax, FTMBrightMax, T);
  if Full then
  begin
    S.FFocalLength := Sub_004A2B6C(O.FFocalLength, FFocalLength, T);
    S.FFocalDNear := Sub_004A2B6C(O.FFocalDNear, FFocalDNear, T);
    S.FFocalDFar := Sub_004A2B6C(O.FFocalDFar, FFocalDFar, T);
    S.FSSAODepthMul := Sub_004A2B6C(O.FSSAODepthMul, FSSAODepthMul, T);
    S.FSSAODepthTolerance := Sub_004A2B6C(O.FSSAODepthTolerance, FSSAODepthTolerance, T);
    S.FSSAOCap := Sub_004A2B6C(O.FSSAOCap, FSSAOCap, T);
    S.FSSAOMultiplier := Sub_004A2B6C(O.FSSAOMultiplier, FSSAOMultiplier, T);
    S.FSSAORange := Sub_004A2B6C(O.FSSAORange, FSSAORange, T);
    S.FSSAOToneHDRIntMul := Sub_004A2B6C(O.FSSAOToneHDRIntMul, FSSAOToneHDRIntMul, T);
    S.FSSAOColor := Sub_004A2C00(O.FSSAOColor, FSSAOColor, T);
  end;
  S.FBright := Sub_004A2B6C(O.FContrastBright, FContrastBright, T);
  S.FSaturate := Sub_004A2B6C(O.FContrastSaturate, FContrastSaturate, T);
  S.FContrast := Sub_004A2B6C(O.FContrastContrast, FContrastContrast, T);
  S.FAvgLumR := Sub_004A2B6C(O.FContrastAvgLumR, FContrastAvgLumR, T);
  S.FAvgLumG := Sub_004A2B6C(O.FContrastAvgLumG, FContrastAvgLumG, T);
  S.FAvgLumB := Sub_004A2B6C(O.FContrastAvgLumB, FContrastAvgLumB, T);
  S.FAfterBlur := Sub_004A2B6C(O.FContrastAfterBlur, FContrastAfterBlur, T);
  S.FVignetteInner := Sub_004A2B6C(O.FContrastVignetteInner, FContrastVignetteInner, T);
  S.FVignetteOuter := Sub_004A2B6C(O.FContrastVignetteOuter, FContrastVignetteOuter, T);
  S.FVignetteAdjust := Sub_004A2B6C(O.FContrastVignetteAdjust, FContrastVignetteAdjust, T);
  P.SetContrastEnabled(FContrastEnabled);
  P.FGauss.FBlurOffset := Sub_004A2B6C(O.FBlurOffset, FBlurOffset, T);
  P.Member0035 := Sub_004A6A5C(Sub_004A2B6C(O.FBlurNumPasses, FBlurNumPasses, T));
  P.Member1034 := Sub_004A6A5C(Sub_004A2B6C(O.FHDRNumPasses, FHDRNumPasses, T));
  P.FFilter.FilterColor := Sub_004A2DB0(O.FHDRFilterColor, FHDRFilterColor, T);
  P.FFilter.FilterStart := Sub_004A2B6C(O.FHDRFilterStart, FHDRFilterStart, T);
  P.FFilter.FilterEnd := Sub_004A2B6C(O.FHDRFilterEnd, FHDRFilterEnd, T);
  P.FFilter.SmoothStart := Sub_004A2B6C(O.FHDRSmoothStart, FHDRSmoothStart, T);
  P.FFilter.SmoothEnd := Sub_004A2B6C(O.FHDRSmoothEnd, FHDRSmoothEnd, T);
  P.SetGammaEnabled(FGammaEnabled);
  P.FToneMap.FGammaFade := Sub_004A2B6C(O.FGammaFade, FGammaFade, T);
  if (FGammaTexName <> '') and (FGammaTexture = nil) then
  begin
    FGammaTexture := P.FMaterialLibrary.Sub_004F20B4(FGammaTexName);
    if FGammaTexture = nil then
      FGammaTexName := '';
  end;
  P.FToneMap.FGammaTexture := FGammaTexture;
end;

{ 0x5D4604 }
procedure TXPHDRItem.Sub_005D4604(P: TXPHDR; K2: TXPHDRItem; T1, T2, T3: Single; Full: Boolean);
type
  TBlendValues = record
    Enabled: Byte;
    TMBlurOpacity, TMHDRIntencity: Single;
    TMMulColor: TVector;
    TMBrightMax, FocalLength, FocalDNear, FocalDFar: Single;
    SSAODepthMul, SSAODepthTolerance, SSAOCap, SSAOMultiplier, SSAORange, SSAOToneHDRIntMul: Single;
    SSAOColor: TAffineVector;
    Bright, Saturate, Contrast, AvgLumR, AvgLumG, AvgLumB, AfterBlur: Single;
    VignetteInner, VignetteOuter, VignetteAdjust: Single;
    ContrastEnabled: Byte;
    BlurOffset: Single;
    BlurNumPasses, HDRNumPasses: Integer;
    FilterColor: TVector;
    FilterStart, FilterEnd, SmoothStart, SmoothEnd: Single;
    GammaEnabled: Byte;
    GammaFade: Single;
  end;
var
  V1, V2: TBlendValues;
  M1, M2: TOSWLibMaterial;
  S: TXPHDRToneMapShader;

  { the values of one item, blended with its second HDR when that is enabled; returns the gamma material }
  function Collect(It: TXPHDRItem; T: Single; var V: TBlendValues): TOSWLibMaterial;
  var
    O: TXPHDRItem;
  begin
    if It.FTwoSideHDREnabled then
      O := P.Presets.Sub_005D618C(It.FSecondHDRIndex)
    else
      O := nil;
    if (O <> nil) and (O <> It) then
    begin
      V.Enabled := Byte(It.FEnabled);
      V.TMBlurOpacity := Sub_004A2B6C(O.FTMBlurOpacity, It.FTMBlurOpacity, T);
      V.TMHDRIntencity := Sub_004A2B6C(O.FTMHDRIntencity, It.FTMHDRIntencity, T);
      V.TMMulColor := Sub_004A2DB0(O.FTMMulColor, It.FTMMulColor, T);
      V.TMBrightMax := Sub_004A2B6C(O.FTMBrightMax, It.FTMBrightMax, T);
      V.FocalLength := Sub_004A2B6C(O.FFocalLength, It.FFocalLength, T);
      V.FocalDNear := Sub_004A2B6C(O.FFocalDNear, It.FFocalDNear, T);
      V.FocalDFar := Sub_004A2B6C(O.FFocalDFar, It.FFocalDFar, T);
      V.SSAODepthMul := Sub_004A2B6C(O.FSSAODepthMul, It.FSSAODepthMul, T);
      V.SSAODepthTolerance := Sub_004A2B6C(O.FSSAODepthTolerance, It.FSSAODepthTolerance, T);
      V.SSAOCap := Sub_004A2B6C(O.FSSAOCap, It.FSSAOCap, T);
      V.SSAOMultiplier := Sub_004A2B6C(O.FSSAOMultiplier, It.FSSAOMultiplier, T);
      V.SSAORange := Sub_004A2B6C(O.FSSAORange, It.FSSAORange, T);
      V.SSAOToneHDRIntMul := Sub_004A2B6C(O.FSSAOToneHDRIntMul, It.FSSAOToneHDRIntMul, T);
      V.SSAOColor := Sub_004A2C00(O.FSSAOColor, It.FSSAOColor, T);
      V.Bright := Sub_004A2B6C(O.FContrastBright, It.FContrastBright, T);
      V.Saturate := Sub_004A2B6C(O.FContrastSaturate, It.FContrastSaturate, T);
      V.Contrast := Sub_004A2B6C(O.FContrastContrast, It.FContrastContrast, T);
      V.AvgLumR := Sub_004A2B6C(O.FContrastAvgLumR, It.FContrastAvgLumR, T);
      V.AvgLumG := Sub_004A2B6C(O.FContrastAvgLumG, It.FContrastAvgLumG, T);
      V.AvgLumB := Sub_004A2B6C(O.FContrastAvgLumB, It.FContrastAvgLumB, T);
      V.AfterBlur := Sub_004A2B6C(O.FContrastAfterBlur, It.FContrastAfterBlur, T);
      V.VignetteInner := Sub_004A2B6C(O.FContrastVignetteInner, It.FContrastVignetteInner, T);
      V.VignetteOuter := Sub_004A2B6C(O.FContrastVignetteOuter, It.FContrastVignetteOuter, T);
      V.VignetteAdjust := Sub_004A2B6C(O.FContrastVignetteAdjust, It.FContrastVignetteAdjust, T);
      V.ContrastEnabled := Byte(It.FContrastEnabled);
      V.BlurOffset := Sub_004A2B6C(O.FBlurOffset, It.FBlurOffset, T);
      V.BlurNumPasses := Sub_004A6A5C(Sub_004A2B6C(O.FBlurNumPasses, It.FBlurNumPasses, T));
      V.HDRNumPasses := Sub_004A6A5C(Sub_004A2B6C(O.FHDRNumPasses, It.FHDRNumPasses, T));
      V.FilterColor := Sub_004A2DB0(O.FHDRFilterColor, It.FHDRFilterColor, T);
      V.FilterStart := Sub_004A2B6C(O.FHDRFilterStart, It.FHDRFilterStart, T);
      V.FilterEnd := Sub_004A2B6C(O.FHDRFilterEnd, It.FHDRFilterEnd, T);
      V.SmoothStart := Sub_004A2B6C(O.FHDRSmoothStart, It.FHDRSmoothStart, T);
      V.SmoothEnd := Sub_004A2B6C(O.FHDRSmoothEnd, It.FHDRSmoothEnd, T);
      V.GammaEnabled := Byte(It.FGammaEnabled);
      V.GammaFade := Sub_004A2B6C(O.FGammaFade, It.FGammaFade, T);
    end
    else
    begin
      V.Enabled := Byte(It.FEnabled);
      V.TMBlurOpacity := It.FTMBlurOpacity;
      V.TMHDRIntencity := It.FTMHDRIntencity;
      V.TMMulColor := It.FTMMulColor;
      V.TMBrightMax := It.FTMBrightMax;
      V.FocalLength := It.FFocalLength;
      V.FocalDNear := It.FFocalDNear;
      V.FocalDFar := It.FFocalDFar;
      V.SSAODepthMul := It.FSSAODepthMul;
      V.SSAODepthTolerance := It.FSSAODepthTolerance;
      V.SSAOCap := It.FSSAOCap;
      V.SSAOMultiplier := It.FSSAOMultiplier;
      V.SSAORange := It.FSSAORange;
      V.SSAOToneHDRIntMul := It.FSSAOToneHDRIntMul;
      V.SSAOColor := It.FSSAOColor;
      V.Bright := It.FContrastBright;
      V.Saturate := It.FContrastSaturate;
      V.Contrast := It.FContrastContrast;
      V.AvgLumR := It.FContrastAvgLumR;
      V.AvgLumG := It.FContrastAvgLumG;
      V.AvgLumB := It.FContrastAvgLumB;
      V.AfterBlur := It.FContrastAfterBlur;
      V.VignetteInner := It.FContrastVignetteInner;
      V.VignetteOuter := It.FContrastVignetteOuter;
      V.VignetteAdjust := It.FContrastVignetteAdjust;
      V.ContrastEnabled := Byte(It.FContrastEnabled);
      V.BlurOffset := It.FBlurOffset;
      V.BlurNumPasses := It.FBlurNumPasses;
      V.HDRNumPasses := It.FHDRNumPasses;
      V.FilterColor := It.FHDRFilterColor;
      V.FilterStart := It.FHDRFilterStart;
      V.FilterEnd := It.FHDRFilterEnd;
      V.SmoothStart := It.FHDRSmoothStart;
      V.SmoothEnd := It.FHDRSmoothEnd;
      V.GammaEnabled := Byte(It.FGammaEnabled);
      V.GammaFade := It.FGammaFade;
    end;
    if (It.FGammaTexName <> '') and (It.FGammaTexture = nil) then
    begin
      It.FGammaTexture := P.FMaterialLibrary.Sub_004F20B4(It.FGammaTexName);
      if It.FGammaTexture = nil then
        It.FGammaTexName := '';
    end;
    Result := It.FGammaTexture;
  end;

begin
  if P = nil then
    Exit;
  if K2 = nil then
  begin
    Sub_005D41A4(P, Full, T1);
    Exit;
  end;
  M1 := Collect(Self, T1, V1);
  M2 := Collect(K2, T2, V2);
  P.FEnabled := Sub_004A6A5C(Sub_004A2B6C(V1.Enabled, V2.Enabled, T3)) = 1;
  S := P.FToneMap;
  S.FBlurOpacity := Sub_004A2B6C(V1.TMBlurOpacity, V2.TMBlurOpacity, T3);
  S.FHDRIntencity := Sub_004A2B6C(V1.TMHDRIntencity, V2.TMHDRIntencity, T3);
  S.FMulColor := Sub_004A2DB0(V1.TMMulColor, V2.TMMulColor, T3);
  S.FBrightMax := Sub_004A2B6C(V1.TMBrightMax, V2.TMBrightMax, T3);
  if Full then
  begin
    S.FFocalLength := Sub_004A2B6C(V1.FocalLength, V2.FocalLength, T3);
    S.FFocalDNear := Sub_004A2B6C(V1.FocalDNear, V2.FocalDNear, T3);
    S.FFocalDFar := Sub_004A2B6C(V1.FocalDFar, V2.FocalDFar, T3);
    S.FSSAODepthMul := Sub_004A2B6C(V1.SSAODepthMul, V2.SSAODepthMul, T3);
    S.FSSAODepthTolerance := Sub_004A2B6C(V1.SSAODepthTolerance, V2.SSAODepthTolerance, T3);
    S.FSSAOCap := Sub_004A2B6C(V1.SSAOCap, V2.SSAOCap, T3);
    S.FSSAOMultiplier := Sub_004A2B6C(V1.SSAOMultiplier, V2.SSAOMultiplier, T3);
    S.FSSAORange := Sub_004A2B6C(V1.SSAORange, V2.SSAORange, T3);
    S.FSSAOToneHDRIntMul := Sub_004A2B6C(V1.SSAOToneHDRIntMul, V2.SSAOToneHDRIntMul, T3);
    S.FSSAOColor := Sub_004A2C00(V1.SSAOColor, V2.SSAOColor, T3);
  end;
  S.FBright := Sub_004A2B6C(V1.Bright, V2.Bright, T3);
  S.FSaturate := Sub_004A2B6C(V1.Saturate, V2.Saturate, T3);
  S.FContrast := Sub_004A2B6C(V1.Contrast, V2.Contrast, T3);
  S.FAvgLumR := Sub_004A2B6C(V1.AvgLumR, V2.AvgLumR, T3);
  S.FAvgLumG := Sub_004A2B6C(V1.AvgLumG, V2.AvgLumG, T3);
  S.FAvgLumB := Sub_004A2B6C(V1.AvgLumB, V2.AvgLumB, T3);
  S.FAfterBlur := Sub_004A2B6C(V1.AfterBlur, V2.AfterBlur, T3);
  S.FVignetteInner := Sub_004A2B6C(V1.VignetteInner, V2.VignetteInner, T3);
  S.FVignetteOuter := Sub_004A2B6C(V1.VignetteOuter, V2.VignetteOuter, T3);
  S.FVignetteAdjust := Sub_004A2B6C(V1.VignetteAdjust, V2.VignetteAdjust, T3);
  P.SetContrastEnabled(Sub_004A6A5C(Sub_004A2B6C(V1.ContrastEnabled, V2.ContrastEnabled, T3)) = 1);
  P.FGauss.FBlurOffset := Sub_004A2B6C(V1.BlurOffset, V2.BlurOffset, T3);
  P.Member0035 := Sub_004A6A5C(Sub_004A2B6C(V1.BlurNumPasses, V2.BlurNumPasses, T3));
  P.Member1034 := Sub_004A6A5C(Sub_004A2B6C(V1.HDRNumPasses, V2.HDRNumPasses, T3));
  P.FFilter.FilterColor := Sub_004A2DB0(V1.FilterColor, V2.FilterColor, T3);
  P.FFilter.FilterStart := Sub_004A2B6C(V1.FilterStart, V2.FilterStart, T3);
  P.FFilter.FilterEnd := Sub_004A2B6C(V1.FilterEnd, V2.FilterEnd, T3);
  P.FFilter.SmoothStart := Sub_004A2B6C(V1.SmoothStart, V2.SmoothStart, T3);
  P.FFilter.SmoothEnd := Sub_004A2B6C(V1.SmoothEnd, V2.SmoothEnd, T3);
  P.SetGammaEnabled(Sub_004A6A5C(Sub_004A2B6C(V1.GammaEnabled, V2.GammaEnabled, T3)) = 1);
  if T3 < 0.5 then
  begin
    P.FToneMap.FGammaFade := Sub_004A2B6C(V1.GammaFade, 0, T3 * 2);
    P.FToneMap.FGammaTexture := M1;
  end
  else
  begin
    P.FToneMap.FGammaFade := Sub_004A2B6C(0, V2.GammaFade, (T3 - 0.5) * 2);
    P.FToneMap.FGammaTexture := M2;
  end;
end;

{ 0x5D56E8 }
procedure TXPHDRItem.Sub_005D56E8(LightShader: TObject);
begin
end;

{ 0x5D56EC }
procedure TXPHDRItem.Sub_005D56EC(const Value: AnsiString);
begin
  FGammaTexName := Value;
  FGammaTexture := nil;
end;

{ 0x5D570C }
procedure TXPHDRItem.Sub_005D570C(Values: TObject);
var
  N: TOSWParserStruct;
begin
  N := TOSWParserStruct(Values);
  if N = nil then
    Exit;
  FName := N.Sub_00896BAC('Name', 'HDRDefName');
  FEnabled := N.Sub_008967B4('Enabled', True);
  FBlurOffset := N.Sub_00896B1C('BlurOffset', 0.00390625);
  FBlurNumPasses := N.Sub_00896A8C('BlurNumPasses', 5);
  FHDRNumPasses := N.Sub_00896A8C('HDRNumPasses', 5);
  FContrastBright := N.Sub_00896B1C('ContrastBright', 1);
  FContrastSaturate := N.Sub_00896B1C('ContrastSaturate', 1);
  FContrastContrast := N.Sub_00896B1C('ContrastContrast', 1);
  FContrastAvgLumR := N.Sub_00896B1C('ContrastAvgLumR', 0.5);
  FContrastAvgLumG := N.Sub_00896B1C('ContrastAvgLumG', 0.5);
  FContrastAvgLumB := N.Sub_00896B1C('ContrastAvgLumB', 0.5);
  FContrastAfterBlur := N.Sub_00896B1C('ContrastAfterBlur', 0);
  FContrastVignetteInner := N.Sub_00896B1C('ContrastVignetteInner', 2);
  FContrastVignetteOuter := N.Sub_00896B1C('ContrastVignetteOuter', 2);
  FContrastVignetteAdjust := N.Sub_00896B1C('ContrastVignetteAdjust', 1);
  FTMBlurOpacity := N.Sub_00896B1C('TMBlurOpacity', 0.4);
  FTMHDRIntencity := N.Sub_00896B1C('TMHDRIntencity', 0.7);
  FTMMulColor := N.Sub_00896CD4('TMMulColor', PVector(@XYZWHmgVector), 4);
  FTMBrightMax := N.Sub_00896B1C('TMBrightMax', 0.7);
  FDOFEnable := N.Sub_008967B4('DOFEnable', False);
  FFocalLength := N.Sub_00896B1C('FocalLength', 128);
  FFocalDNear := N.Sub_00896B1C('FocalDNear', 256);
  FFocalDFar := N.Sub_00896B1C('FocalDFar', 256);
  FSSAOEnable := N.Sub_008967B4('SSAOEnable', False);
  FSSAODepthMul := N.Sub_00896B1C('SSAODepthMul', 0.25);
  FSSAODepthTolerance := N.Sub_00896B1C('SSAODepthTolerance', 0);
  FSSAOCap := N.Sub_00896B1C('SSAOCap', 1);
  FSSAOMultiplier := N.Sub_00896B1C('SSAOMultiplier', 500);
  FSSAORange := N.Sub_00896B1C('SSAORange', 20);
  FSSAOToneHDRIntMul := N.Sub_00896B1C('SSAOToneHDRIntMul', 1.2);
  FSSAOColor := N.Sub_008974F4('SSAOColor', G008F7920, 3);
  FFXAAEnable := N.Sub_008967B4('FXAAEnable', False);
  FHDRFilterColor := N.Sub_00896CD4('HDRFilterColor', Sub_004A21E8(0.125, 0, 1, 1), 4);
  FHDRFilterStart := N.Sub_00896B1C('HDRFilterStart', 0);
  FHDRFilterEnd := N.Sub_00896B1C('HDRFilterEnd', 1);
  FHDRSmoothStart := N.Sub_00896B1C('HDRSmoothStart', 0.5);
  FHDRSmoothEnd := N.Sub_00896B1C('HDRSmoothEnd', 1);
  FContrastEnabled := N.Sub_008967B4('ContrastEnabled', False);
  FTwoSideHDREnabled := N.Sub_008967B4('TwoSideHDREnabled', False);
  FSecondHDRIndex := N.Sub_00896A8C('SecondHDRIndex', -1);
  FGammaEnabled := N.Sub_008967B4('GammaEnabled', False);
  FGammaFade := N.Sub_00896B1C('GammaFade', 1);
  Sub_005D56EC(N.Sub_00896BAC('GammaTexName', ''));
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TXPHDRCollection }

{ 0x5D5F58 }
constructor TXPHDRCollection.Create;
begin
  inherited Create;
  FItems := TPersistentObjectList.Create;
  FCurrentHDRIndex := -1;
  FLightPatterns := nil;
end;

{ 0x5D5FA0 }
destructor TXPHDRCollection.Destroy;
begin
  Sub_005D6044;
  FItems.Free;
  inherited Destroy;
end;

{ 0x5D5FD4 }
procedure TXPHDRCollection.SetHDR(Value: TObject);
var
  R: TXPHDRItem;
begin
  FHDR := TXPHDR(Value);
  R := Sub_005D618C(FCurrentHDRIndex);
  if (R <> nil) and (FHDR <> nil) then
    R.Sub_005D3FB8(FHDR, True);
end;

{ 0x5D5FFC }
procedure TXPHDRCollection.SetLightShader(Value: TObject);
var
  R: TXPHDRItem;
begin
  FLightShader := TOSWShader(Value);
  R := Sub_005D618C(FCurrentHDRIndex);
  if (R <> nil) and (FLightShader <> nil) then
    R.Sub_005D56E8(FLightShader);
end;

{ 0x5D6020 }
function TXPHDRCollection.Sub_005D6020: TXPHDRItem;
begin
  Result := TXPHDRItem.Create;
  FItems.Sub_0089DD90(Result);
end;

{ 0x5D6044 }
procedure TXPHDRCollection.Sub_005D6044;
begin
  FItems.Clean;
end;

{ 0x5D6050 }
procedure TXPHDRCollection.Sub_005D6050(Flag: Boolean; T: Single);
var
  O, R: TXPHDRItem;
  LP: TXLightPatterns;
begin
  O := Sub_005D618C(FCurrentHDRIndex);
  if (O <> nil) and (FHDR <> nil) then
  begin
    LP := TXLightPatterns(FLightPatterns);
    if (LP <> nil) and (LP.BlendToPattern <> nil) then
      R := Sub_005D618C(TXLightPatterns(FLightPatterns).BlendToPattern.HDRIndex)
    else
      R := nil;
    if R <> nil then
      O.Sub_005D4604(FHDR, R, T, T, TXLightPatterns(FLightPatterns).BlendToPatternLerp, Flag)
    else
      O.Sub_005D41A4(FHDR, Flag, T);
  end;
end;

{ 0x5D60D4 }
procedure TXPHDRCollection.Sub_005D60D4(FocalLength, FocalDNear, FocalDFar: Single);
var
  R: TXPHDRItem;
  LP: TXLightPatterns;
begin
  if FHDR = nil then
    Exit;
  FHDR.FToneMap.FFocalLength := FocalLength;
  FHDR.FToneMap.FFocalDNear := FocalDNear;
  FHDR.FToneMap.FFocalDFar := FocalDFar;
  R := Sub_005D618C(FCurrentHDRIndex);
  if R <> nil then
  begin
    R.FFocalLength := FocalLength;
    R.FFocalDNear := FocalDNear;
    R.FFocalDFar := FocalDFar;
    R := Sub_005D618C(R.FSecondHDRIndex);
    if R <> nil then
    begin
      R.FFocalLength := FocalLength;
      R.FFocalDNear := FocalDNear;
      R.FFocalDFar := FocalDFar;
    end;
  end;
  LP := TXLightPatterns(FLightPatterns);
  if (LP <> nil) and (LP.BlendToPattern <> nil) then
    R := Sub_005D618C(TXLightPatterns(FLightPatterns).BlendToPattern.HDRIndex)
  else
    R := nil;
  if R <> nil then
  begin
    R.FFocalLength := FocalLength;
    R.FFocalDNear := FocalDNear;
    R.FFocalDFar := FocalDFar;
  end;
end;

{ 0x5D618C }
function TXPHDRCollection.Sub_005D618C(Index: Integer): TXPHDRItem;
begin
  if (Index >= 0) and (Index < FItems.Count) then
    Result := TXPHDRItem(FItems.Sub_0089DF30(Index))
  else
    Result := nil;
end;

{ 0x5D61B0 }
procedure TXPHDRCollection.SetCurrentHDRIndex(Value: Integer);
var
  R: TXPHDRItem;
begin
  R := Sub_005D618C(Value);
  if R <> nil then
  begin
    if FLightShader <> nil then
      R.Sub_005D56E8(FLightShader);
    if FHDR <> nil then
      R.Sub_005D3FB8(FHDR, True);
    FCurrentHDRIndex := Value;
  end
  else
  begin
    FHDR.FEnabled := False;
    FCurrentHDRIndex := -1;
  end;
end;

procedure TXPHDRCollection.Sub_005D61B0(Value: Integer);
begin
  SetCurrentHDRIndex(Value);
end;

{ 0x5D6200 }
procedure TXPHDRCollection.Sub_005D6200(const FileName: AnsiString);
var
  Parser: TOSWParserEx;
  N: TOSWParserStruct;
  I: Integer;
begin
  Parser := TOSWParserEx.Create;
  Parser.Sub_008990CC(FileName);
  if Parser.Sub_0089909C > 0 then
  begin
    N := Parser.Sub_008990A4(0).Sub_008959F8('Items');
    if N <> nil then
      for I := 0 to N.Sub_008959B0 - 1 do
        Sub_005D6020.Sub_005D570C(N.Sub_00895D5C(I));
    SetCurrentHDRIndex(Parser.Sub_008990A4(0).Sub_00896A8C('CurrentHDRIndex', 0));
  end;
  Parser.Free;
end;

{ 0x5D62D0 }
procedure TXPHDRCollection.Sub_005D62D0(Stream: TStream);
begin
  if Stream <> nil then
    Stream.Write(FCurrentHDRIndex, 4);
end;

{ 0x5D62E8 }
procedure TXPHDRCollection.Sub_005D62E8(Stream: TStream);
var
  V: LongInt;
begin
  if Stream <> nil then
  begin
    Stream.Read(V, 4);
    SetCurrentHDRIndex(V);
  end;
end;

initialization
  { 0x5D633C: unit init counter only }

finalization
  { 0x5D630C: nothing }

end.
