unit XPHDR;

interface

uses XLightShader, Classes, OSWGeometry, OSWSerializer, OSWTexture, OSWContext, OSWState, OSWPersistentClasses, XLightPatterns, XPHDRGaussShader, XPHDRFilterShader, XPHDRToneMapShader;

type
  TXPHDR = class;
  TXPHDRItem = class;
  TXPHDRCollection = class;

  TXPHDR = class(TObject) // @size $7C
  public
    FGauss: TXPHDRGaussShader; // @offset $04
    FFilter: TXPHDRFilterShader; // @offset $08
    FToneMap: TXPHDRToneMapShader; // @offset $0C
    FColorTexture: TOSWTextureHandle; // @offset $10
    FDepthTexture: TOSWTextureHandle; // @offset $14
    FScratchTexture: TOSWTextureHandle; // @offset $18
    FBlurTexture: TOSWTextureHandle; // @offset $1C
    FHDRTexture: TOSWTextureHandle; // @offset $20
    FMultisampleBuffer: TOSWFBOHandle; // @offset $24
    FMultisampleColor: TOSWRBOHandle; // @offset $28
    FMultisampleDepth: TOSWRBOHandle; // @offset $2C
    FColorBuffer: TOSWFBOHandle; // @offset $30
    FScratchBuffer: TOSWFBOHandle; // @offset $34
    FBlurBuffer: TOSWFBOHandle; // @offset $38
    FHDRBuffer: TOSWFBOHandle; // @offset $3C
    FEnabled: Boolean; // @offset $40
    FRendering: Boolean; // @offset $41
    FWidth: Integer; // @offset $44
    FHeight: Integer; // @offset $48
    FBlurWidth: Integer; // @offset $4C
    FBlurHeight: Integer; // @offset $50
    FMultisampleSizeDirty: Boolean; // @offset $54
    FBlurSizeDirty: Boolean; // @offset $55
    FColorSizeDirty: Boolean; // @offset $56
    FDepthSizeDirty: Boolean; // @offset $57
    FDepthAttached: Boolean; // @offset $58
    BlurPasses: Integer; // @offset $5C
    HDRPasses: Integer; // @offset $60
    FTextureTarget: Cardinal; // @offset $64
    Presets: TXPHDRCollection; // @offset $68
    FMaterialLibrary: TOSWMaterialLibrary; // @offset $6C
    FVertexFileName: AnsiString; // @offset $70
    FFragmentFileName: AnsiString; // @offset $74
    FMaxSamples: Integer; // @offset $78
    constructor Create; // @addr $5D181C
    destructor Destroy; override; // @addr $5D19D4
    procedure DestroyHandles; // @addr $5D1B2C
    function IsFSAAAvailable(var RCI: TRenderContextInfo): Boolean; // @addr $5D1C08
    procedure DoApply(var RCI: TRenderContextInfo; Sender: TObject); // @addr $5D1C60
    procedure DoUnApply(var RCI: TRenderContextInfo); // @addr $5D1DF0
    procedure DoHDRImage(var RCI: TRenderContextInfo); // @addr $5D1FA4
    procedure DoRenderFinalImage(var RCI: TRenderContextInfo); // @unbound
    procedure DoRenderFinalImageDepth(var RCI: TRenderContextInfo); // @unbound
    procedure DoRenderMultiTextureQuad(var RCI: TRenderContextInfo; Texture0, Texture1, Target: Cardinal;
      TextureState: TOSWState; Width, Height: Integer; Margin: Single); // @unbound
    procedure ReloadShaderLib; // @unbound

    procedure DoRenderFinalImageAdditive(var RCI: TRenderContextInfo); // @addr $5D2234
    procedure DoRenderTextureQuad(var RCI: TRenderContextInfo; Texture, Target: Cardinal; TextureState: TOSWState; Width, Height: Integer; Margin: Single); // @addr $5D27DC
    procedure DestroyFSAAHandles; // @addr $5D2A94
    procedure ReallocateFSAAHandles(var RCI: TRenderContextInfo); // @addr $5D2AB4
    procedure SetDOFEnabled(Enabled: Boolean); // @addr $5D3140
    procedure SetSSAOEnabled(Enabled: Boolean); // @addr $5D31C0
    procedure SetFXAAEnabled(Enabled: Boolean); // @addr $5D3210
    procedure SetBaseTextureSize(Width, Height: Integer); // @addr $5D2984
    procedure SetBlurTextureSize(Width, Height: Integer); // @addr $5D29B0
    procedure AllocateFSAAHandles(var RCI: TRenderContextInfo); // @addr $5D29CC
    procedure AllocateBaseTextureHandles(var RCI: TRenderContextInfo); // @addr $5D2AD4
    procedure AllocateBlurTextureHandles(var RCI: TRenderContextInfo); // @addr $5D2C68
    procedure AllocateDepthTextureHandles(var RCI: TRenderContextInfo); // @addr $5D2B9C
    procedure DestroyBaseTextureHandles; // @addr $5D2EB0
    procedure DestroyDepthTextureHandles(var RCI: TRenderContextInfo); // @addr $5D2ED0
    procedure DestroyBlurTextureHandles; // @addr $5D2EF4
    procedure DOFAttach(var RCI: TRenderContextInfo); // @addr $5D2FAC
    procedure DOFUnattach(var RCI: TRenderContextInfo); // @addr $5D3018
    procedure ReallocateBaseTextureHandles(var RCI: TRenderContextInfo); // @addr $5D2F4C
    procedure ReallocateDepthTextureHandles(var RCI: TRenderContextInfo); // @addr $5D2F6C
    procedure ReallocateBlurTextureHandles(var RCI: TRenderContextInfo); // @addr $5D2F8C
    function GetFSAASupport: Boolean; // @addr $5D3094
    function GetHDRSupport: Boolean; // @addr $5D30B8
    function GetDOFSupport: Boolean; // @addr $5D3104
    function GetEnabled: Boolean; // @addr $5D3124
    function GetDOFEnabled: Boolean; // @addr $5D316C
    function GetSSAOEnabled: Boolean; // @addr $5D31EC
    function GetFXAAEnabled: Boolean; // @addr $5D323C
    function GetContrastEnabled: Boolean; // @addr $5D3190
    procedure SetContrastEnabled(Value: Boolean); // @addr $5D319C
    function GetGammaEnabled: Boolean; // @addr $5D31A8
    procedure SetGammaEnabled(Value: Boolean); // @addr $5D31B4
    procedure LoadShaderLibFromFile(const FileName: AnsiString); // @addr $5D3260
    procedure DestroyShaderLib; // @addr $5D3D80
    procedure ReallocationNeeded; // @addr $5D1EE8
  published
    property HDRSupport: Boolean read GetHDRSupport;
    property DOFSupport: Boolean read GetDOFSupport;
    property Enabled: Boolean read GetEnabled write FEnabled;
    property Applyed: Boolean read FRendering;
    property DOFEnabled: Boolean read GetDOFEnabled write SetDOFEnabled;
    property ContrastEnabled: Boolean read GetContrastEnabled write SetContrastEnabled;
    property GammaEnabled: Boolean read GetGammaEnabled write SetGammaEnabled;
    property SSAOEnabled: Boolean read GetSSAOEnabled write SetSSAOEnabled;
    property FXAAEnabled: Boolean read GetFXAAEnabled write SetFXAAEnabled;
    property GaussShader: TXPHDRGaussShader read FGauss;
    property FilterShader: TXPHDRFilterShader read FFilter;
    property ToneMapShader: TXPHDRToneMapShader read FToneMap;
    property NumPassesBlur: Integer read BlurPasses write BlurPasses;
    property NumPassesHDRBlur: Integer read HDRPasses write HDRPasses;
    property TexTarget: Cardinal read FTextureTarget;
    property FSAAReallocationNeeded: Boolean read FMultisampleSizeDirty;
    property BlurTextureReallocationNeeded: Boolean read FBlurSizeDirty;
    property BaseTextureReallocationNeeded: Boolean read FColorSizeDirty;
    property DepthTextureReallocationNeeded: Boolean read FDepthSizeDirty;
    property PHDRCollection: TXPHDRCollection read Presets write Presets;
    property MaterialLibrary: TOSWMaterialLibrary read FMaterialLibrary;
    property MaterialLibraryFileName: AnsiString read FVertexFileName write FVertexFileName;
    property ShaderLibFileName: AnsiString read FFragmentFileName write FFragmentFileName;
  end;

  TXPHDRItem = class(TObject) // @size $D0
  public
    Name: AnsiString; // @offset $04
    Enabled: Boolean; // @offset $08
    BlurOffset: Single; // @offset $0C
    BlurNumPasses: Integer; // @offset $10
    HDRNumPasses: Integer; // @offset $14
    ContrastBright: Single; // @offset $18
    ContrastSaturate: Single; // @offset $1C
    ContrastContrast: Single; // @offset $20
    ContrastAvgLumR: Single; // @offset $24
    ContrastAvgLumG: Single; // @offset $28
    ContrastAvgLumB: Single; // @offset $2C
    ContrastAfterBlur: Single; // @offset $30
    ContrastVignetteInner: Single; // @offset $34
    ContrastVignetteOuter: Single; // @offset $38
    ContrastVignetteAdjust: Single; // @offset $3C
    TMBlurOpacity: Single; // @offset $40
    TMHDRIntensity: Single; // @offset $44
    TMMulColor: TVector; // @offset $48
    TMBrightMax: Single; // @offset $58
    DOFEnable: Boolean; // @offset $5C
    FocalLength: Single; // @offset $60
    FocalDNear: Single; // @offset $64
    FocalDFar: Single; // @offset $68
    HDRFilterColor: TVector; // @offset $6C
    HDRFilterStart: Single; // @offset $7C
    HDRFilterEnd: Single; // @offset $80
    HDRSmoothStart: Single; // @offset $84
    HDRSmoothEnd: Single; // @offset $88
    ContrastEnabled: Boolean; // @offset $8C
    TwoSideHDREnabled: Boolean; // @offset $8D
    SecondHDRIndex: Integer; // @offset $90
    GammaEnabled: Boolean; // @offset $94
    GammaFade: Single; // @offset $98
    GammaTexName: AnsiString; // @offset $9C
    GammaMaterial: TOSWLibMaterial; // @offset $A0
    SSAOEnable: Boolean; // @offset $A4
    SSAODepthMul: Single; // @offset $A8
    SSAODepthTolerance: Single; // @offset $AC
    SSAOCap: Single; // @offset $B0
    SSAOMultiplier: Single; // @offset $B4
    SSAORange: Single; // @offset $B8
    SSAOToneHDRIntMul: Single; // @offset $BC
    SSAOColor: TAffineVector; // @offset $C0
    FXAAEnable: Boolean; // @offset $CC
    procedure ToParserStruct(Node: TOSWParserStruct); // @unbound

    procedure FromParserStruct(Node: TOSWParserStruct); // @addr $5D570C
    constructor Create; // @addr $5D3DC8
    destructor Destroy; override; // @addr $5D3F90
    procedure SetGammaTexName(const Value: AnsiString); // @addr $5D56EC
    procedure SetupLightSettings(Preview: TXLightShader); // @addr $5D56E8
    procedure SetupHDRSettings(HDR: TXPHDR; IncludeDepth: Boolean); overload; // @addr $5D3FB8 @identity ApplyTo
    procedure SetupHDRSettings(HDR: TXPHDR; Factor: Single; IncludeDepth: Boolean); overload; // @addr $5D41A4 @identity ApplyBlend
    procedure SetupHDRSettings(HDR: TXPHDR; FromFactor: Single; Other: TXPHDRItem; ToFactor, Transition: Single; IncludeDepth: Boolean); overload; // @addr $5D4604
  end;

  TXPHDRCollection = class(TObject) // @size $18
  public
    Items: TPersistentObjectList; // @offset $04
    CurrentIndex: Integer; // @offset $08
    FHDR: TXPHDR; // @offset $0C
    FLightShader: TXLightShader; // @offset $10
    FLightPatterns: TXLightPatterns; // @offset $14
    constructor Create; // @addr $5D5F58
    destructor Destroy; override; // @addr $5D5FA0
    procedure Clear; // @addr $5D6044
    function Add: TXPHDRItem; // @addr $5D6020
    function Count: Integer; // @unbound
    procedure Delete(Index: Integer); // @unbound
    function Get(const Name: AnsiString): TXPHDRItem; overload; // @unbound
    function GetIndexed(Index: Integer): TXPHDRItem; // @unbound
    function IndexOf(const Name: AnsiString): Integer; overload; // @unbound
    function IndexOf(Item: TXPHDRItem): Integer; overload; // @unbound
    function Insert(Index: Integer): TXPHDRItem; // @unbound
    function Remove(Item: TXPHDRItem): Integer; // @unbound
    procedure ResetShaders; // @unbound
    procedure SaveToFile(const FileName: AnsiString); // @unbound

    function Get(Index: Integer): TXPHDRItem; overload; // @addr $5D618C
    procedure SetCurrentHDRIndex(Index: Integer); // @addr $5D61B0
    procedure LoadFromFile(const FileName: AnsiString); // @addr $5D6200
    procedure SetHDR(Value: TXPHDR); // @addr $5D5FD4
    procedure SetLightShader(Value: TXLightShader); // @addr $5D5FFC
    procedure SaveToBinStream(Stream: TStream); // @addr $5D62D0
    procedure LoadFromBinStream(Stream: TStream); // @addr $5D62E8
    procedure UpdateShaders(Factor: Single; IncludeDepth: Boolean); // @addr $5D6050
    procedure UpdateDepthOfField(AFocalLength, AFocalDNear, AFocalDFar: Single); // @addr $5D60D4
  published
    property CurrentHDRIndex: Integer read CurrentIndex write SetCurrentHDRIndex;
    property HDR: TXPHDR read FHDR write SetHDR;
    property LightShader: TXLightShader read FLightShader write SetLightShader;
    property LightPatterns: TXLightPatterns read FLightPatterns write FLightPatterns;
  end;

implementation

uses SysUtils, OSWVectorTypes, OSWXOpenGL, OSWOpenGL, OSWScene;

const
  GLTexture2DTarget = $0DE1;
  GLTextureMinFilter = $2801;
  GLTextureMagFilter = $2800;
  GLTextureWrapS = $2802;
  GLTextureWrapT = $2803;
  GLTextureDepthMode = $884B;
  GLNearestFilter = $2600;
  GLLinearFilter = $2601;
  GLClampToEdge = $812F;
  GLRGBA8Format = $8058;
  GLDepth24Format = $81A6;
  GLRGBAFormat = $1908;
  GLDepthFormat = $1902;
  GLUnsignedByteType = $1401;
  GLFloatType = $1406;
  GLLuminanceFormat = $1909;
  GLColorAttachment = $8CE0;
  GLDepthAttachment = $8D00;
  GLFramebuffer = $8D40;
  GLReadFramebuffer = $8CA8;
  GLDrawFramebuffer = $8CA9;
  GLDepthBufferBit = $0100;
  GLColorBufferBit = $4000;
  GLModelView = $1700;
  GLProjection = $1701;
  GLCurrentColor = $0B00;
  GLQuads = 7;
  GLTextureUnit0 = $84C0;

{ @routine $5D181C TXPHDR_Create }
constructor TXPHDR.Create;
begin
  FGauss := TXPHDRGaussShader.Create(nil);
  FFilter := TXPHDRFilterShader.Create(nil);
  FToneMap := TXPHDRToneMapShader.Create(nil);
  FColorTexture := TOSWTextureHandle.Create;
  FDepthTexture := TOSWTextureHandle.Create;
  FScratchTexture := TOSWTextureHandle.Create;
  FBlurTexture := TOSWTextureHandle.Create;
  FHDRTexture := TOSWTextureHandle.Create;
  FMultisampleBuffer := TOSWFBOHandle.Create;
  FMultisampleColor := TOSWRBOHandle.Create;
  FMultisampleDepth := TOSWRBOHandle.Create;
  FColorBuffer := TOSWFBOHandle.Create;
  FScratchBuffer := TOSWFBOHandle.Create;
  FBlurBuffer := TOSWFBOHandle.Create;
  FHDRBuffer := TOSWFBOHandle.Create;
  FEnabled := False;
  FWidth := 800;
  FHeight := 600;
  FBlurWidth := FWidth div 4;
  FBlurHeight := FHeight div 4;
  SetBaseTextureSize(FWidth, FHeight);
  SetBlurTextureSize(FBlurWidth, FBlurHeight);
  FMultisampleSizeDirty := True;
  FColorSizeDirty := True;
  FBlurSizeDirty := True;
  FDepthSizeDirty := True;
  FDepthAttached := False;
  BlurPasses := 5;
  HDRPasses := 5;
  FTextureTarget := GLTexture2DTarget;
  Presets := nil;
  FMaterialLibrary := TOSWMaterialLibrary.Create(nil);
  FVertexFileName := '';
  FFragmentFileName := '';
  FMaxSamples := -1;
end;
{ @end $5D181C }

{ @routine $5D19D4 TXPHDR_Destroy }
destructor TXPHDR.Destroy;
begin
  FGauss.Free;
  FFilter.Free;
  FToneMap.Free;
{$IFNDEF EDITOR}
  if GLVendor <> dglATI then
  begin
{$ENDIF}
    DestroyBaseTextureHandles;
    DestroyBlurTextureHandles;
{$IFNDEF EDITOR}
  end
  else
  begin
    if FColorTexture.Handle <> 0 then
    begin
      FColorTexture.DestroyHandle;
      FColorBuffer.DirectDestroyHandle;
      ClearGLError;
    end;
    if FDepthTexture.Handle <> 0 then
    begin
      FDepthTexture.DestroyHandle;
      ClearGLError;
    end;
    if FScratchTexture.Handle <> 0 then
    begin
      FScratchTexture.DestroyHandle;
      FScratchBuffer.DirectDestroyHandle;
      ClearGLError;
    end;
    if FBlurTexture.Handle <> 0 then
    begin
      FBlurTexture.DestroyHandle;
      FBlurBuffer.DirectDestroyHandle;
      ClearGLError;
    end;
    if FHDRTexture.Handle <> 0 then
    begin
      FHDRTexture.DestroyHandle;
      FHDRBuffer.DirectDestroyHandle;
      ClearGLError;
    end;
  end;
{$ENDIF}
  FColorTexture.Free;
  FDepthTexture.Free;
  FScratchTexture.Free;
  FBlurTexture.Free;
  FHDRTexture.Free;
  FMultisampleBuffer.DestroyDepthBuffer;
  FMultisampleColor.Destroy;
  FMultisampleDepth.Destroy;
  FColorBuffer.DestroyDepthBuffer;
  FScratchBuffer.DestroyDepthBuffer;
  FBlurBuffer.DestroyDepthBuffer;
  FHDRBuffer.DestroyDepthBuffer;
  FColorBuffer.Free;
  FScratchBuffer.Free;
  FBlurBuffer.Free;
  FHDRBuffer.Free;
  FMultisampleBuffer.Free;
  MaterialLibrary.Destroy;
  inherited Destroy;
end;
{ @end $5D19D4 }

{ @routine $5D1B2C TXPHDR_DestroyHandles }
procedure TXPHDR.DestroyHandles;
begin
  try
    FColorTexture.DestroyHandle;
    FDepthTexture.DestroyHandle;
    FScratchTexture.DestroyHandle;
    FBlurTexture.DestroyHandle;
    FHDRTexture.DestroyHandle;
    FMultisampleBuffer.DestroyHandle;
    FMultisampleColor.DestroyHandle;
    FMultisampleDepth.DestroyHandle;
    FColorBuffer.DestroyHandle;
    FScratchBuffer.DestroyHandle;
    FBlurBuffer.DestroyHandle;
    FHDRBuffer.DestroyHandle;
  except
  end;
  FMultisampleSizeDirty := True;
  FColorSizeDirty := True;
  FBlurSizeDirty := True;
  FDepthSizeDirty := True;
  FDepthAttached := False;
end;
{ @end $5D1B2C }

{ @routine $5D1C08 TXPHDR_IsFSAAAvailable }
function TXPHDR.IsFSAAAvailable(var RCI: TRenderContextInfo): Boolean;
begin
  if (not GetFSAASupport) or (RCI.Buffer = nil) then
  begin
    Result := False;
    Exit;
  end;
  if FMaxSamples = -1 then
    glGetIntegerv($8D57, @FMaxSamples);
  Result := (FMaxSamples >= 2) and
    (TOSWSceneBuffer(RCI.Buffer).AntiAliasing > aaNone);
end;
{ @end $5D1C08 }

{ @routine $5D1C60 TXPHDR_DoApply }
procedure TXPHDR.DoApply(var RCI: TRenderContextInfo; Sender: TObject);
var
  Bounds: TRectangle;
  Attachments: array[0..1] of Cardinal;
begin
  if GetEnabled and (RCI.ViewportSize.cx > 0) and (RCI.ViewportSize.cy > 0) then
  begin
    FRendering := True;
    SetBaseTextureSize(RCI.ViewportSize.cx, RCI.ViewportSize.cy);
    if (RCI.Buffer <> nil) and
       (TOSWSceneBuffer(RCI.Buffer).AntiAliasing <> FMultisampleColor.FAntiAliasing) then
    begin
      FMultisampleSizeDirty := True;
      FMultisampleColor.SetAntiAliasing(TOSWSceneBuffer(RCI.Buffer).AntiAliasing);
    end;
    if FColorSizeDirty then
    begin
      DestroyDepthTextureHandles(RCI);
      ReallocateBaseTextureHandles(RCI);
    end;
    RCI.States.BindFBOHandle(FColorBuffer);
    if GetDOFEnabled then
    begin
      if FDepthSizeDirty then
        ReallocateDepthTextureHandles(RCI)
      else if FDepthTexture.Handle = 0 then
        AllocateDepthTextureHandles(RCI);
      if not FDepthAttached then
        DOFAttach(RCI);
      if Assigned(glDrawBuffersARB) then
      begin
        Attachments[0] := GLColorAttachment;
        glDrawBuffersARB(1, @Attachments);
      end;
    end
    else if FDepthAttached then
      DOFUnattach(RCI);
    if IsFSAAAvailable(RCI) then
    begin
      RCI.States.UnbindFBOHandle(FColorBuffer);
      if FMultisampleSizeDirty then
        ReallocateFSAAHandles(RCI);
      RCI.States.BindFBOHandle(FMultisampleBuffer);
    end;
    glClear(GLDepthBufferBit);
    if ((RCI.ViewportSize.cx <> FWidth) or (RCI.ViewportSize.cy <> FHeight)) and
       (RCI.Scene <> nil) and (TOSWScene(RCI.Scene).CurrentCamera <> nil) then
    begin
      Bounds.Left := 0;
      Bounds.Top := 0;
      Bounds.Right := FWidth;
      Bounds.Bottom := FHeight;
      glViewport(0, 0, Bounds.Right, Bounds.Bottom);
      glMatrixMode(GLProjection);
      glPushMatrix;
      glLoadIdentity;
      TOSWScene(RCI.Scene).CurrentCamera.ApplyProjection(Bounds, FWidth, FHeight,
        96, TOSWScene(RCI.Scene).CurrentCamera.DepthOfView);
      glMatrixMode(GLModelView);
    end;
  end;
end;
{ @end $5D1C60 }

{ @routine $5D1DF0 TXPHDR_DoUnApply }
procedure TXPHDR.DoUnApply(var RCI: TRenderContextInfo);
begin
  if FRendering then
  begin
    FRendering := False;
    if (RCI.ViewportSize.cx <> FWidth) or (RCI.ViewportSize.cy <> FHeight) then
    begin
      glViewport(0, 0, RCI.ViewportSize.cx, RCI.ViewportSize.cy);
      glMatrixMode(GLProjection);
      glPopMatrix;
      glMatrixMode(GLModelView);
    end;
    if IsFSAAAvailable(RCI) then
    begin
      glBindFramebufferEXT(GLFramebuffer, 0);
      glBindFramebufferEXT(GLReadFramebuffer, FMultisampleBuffer.Handle);
      glBindFramebufferEXT(GLDrawFramebuffer, FColorBuffer.Handle);
      glBlitFramebufferEXT(0, 0, FWidth, FHeight, 0, 0, FWidth, FHeight,
        GLColorBufferBit or GLDepthBufferBit, GLNearestFilter);
      glBindFramebufferEXT(GLReadFramebuffer, 0);
      glBindFramebufferEXT(GLDrawFramebuffer, 0);
      RCI.States.UnbindFBOHandle(FMultisampleBuffer);
    end
    else
      RCI.States.UnbindFBOHandle(FColorBuffer);
  end;
end;
{ @end $5D1DF0 }

{ @routine $5D1EE8 TXPHDR_ReallocationNeeded }
procedure TXPHDR.ReallocationNeeded;
begin
  FBlurSizeDirty := True;
  FColorSizeDirty := True;
  FDepthSizeDirty := True;
  FMultisampleSizeDirty := True;
end;
{ @end $5D1EE8 }

{ @routine $5D1FA4 TXPHDR_DoHDRImage }
procedure TXPHDR.DoHDRImage(var RCI: TRenderContextInfo);
var
  TextureState: TOSWState;
  LightingEnabled, BlendEnabled, DepthEnabled: Boolean;
  Color: TVector4f;
  Pass, BlurW, BlurH: Integer;

  // @nested $5D1EFC RenderPas
  procedure RenderPas(Shader: TOSWShader; Texture: TOSWTextureHandle; Buffer: TOSWFBOHandle); // @addr $5D1EFC
  begin
    if Shader <> nil then
      RCI.States.ApplyShader(Shader, @RCI, Self);
    RCI.States.BindFBOHandle(Buffer);
    DoRenderTextureQuad(RCI, Texture.Handle, FTextureTarget, TextureState, FBlurWidth, FBlurHeight, 0);
    RCI.States.UnbindFBOHandle(Buffer);
    if Shader <> nil then
      RCI.States.UnApplyShader(Shader, @RCI);
  end;

  procedure RenderMultiPas(Shader: TOSWShader; Texture0, Texture1: TOSWTextureHandle; Buffer: TOSWFBOHandle);
  begin
    if Shader <> nil then
      RCI.States.ApplyShader(Shader, @RCI, Self);
    RCI.States.BindFBOHandle(Buffer);
    DoRenderMultiTextureQuad(RCI, Texture0.Handle, Texture1.Handle, FTextureTarget, TextureState, FBlurWidth, FBlurHeight, 0);
    RCI.States.UnbindFBOHandle(Buffer);
    if Shader <> nil then
      RCI.States.UnApplyShader(Shader, @RCI);
  end;

begin
  if GetEnabled and (RCI.ViewportSize.cx > 0) and (RCI.ViewportSize.cy > 0) then
  begin
    BlurW := RCI.ViewportSize.cx div 4;
    if BlurW < 1 then BlurW := 1;
    BlurH := RCI.ViewportSize.cy div 4;
    if BlurH < 1 then BlurH := 1;
    SetBlurTextureSize(BlurW, BlurH);
    if FBlurSizeDirty then
      ReallocateBlurTextureHandles(RCI);
    glMatrixMode(GLModelView);
    glPushMatrix;
    glLoadIdentity;
    glScalef(2 / FBlurWidth, 2 / FBlurHeight, 1);
    glMatrixMode(GLProjection);
    glPushMatrix;
    glLoadIdentity;
    glViewport(0, 0, FBlurWidth, FBlurHeight);
    LightingEnabled := stLighting in RCI.States.EnabledStates;
    BlendEnabled := stBlend in RCI.States.EnabledStates;
    DepthEnabled := stDepthTest in RCI.States.EnabledStates;
    TextureState := RCI.States.GetTextureStateByEnum(FTextureTarget);
    glGetFloatv(GLCurrentColor, @Color);
    RCI.States.Disable(stLighting);
    RCI.States.Disable(stBlend);
    RCI.States.Disable(stDepthTest);
    glColor4f(1, 1, 1, 1);
    RenderPas(FFilter, FColorTexture, FHDRBuffer);
    RenderPas(nil, FColorTexture, FBlurBuffer);
    RCI.States.ApplyShader(FGauss, @RCI, Self);
    for Pass := 0 to HDRPasses - 1 do
    begin
      RenderPas(nil, FHDRTexture, FScratchBuffer);
      RenderPas(nil, FScratchTexture, FHDRBuffer);
    end;
    for Pass := 0 to BlurPasses - 1 do
    begin
      RenderPas(nil, FBlurTexture, FScratchBuffer);
      RenderPas(nil, FScratchTexture, FBlurBuffer);
    end;
    RCI.States.UnApplyShader(FGauss, @RCI);
    glColor4fv(@Color);
    RCI.States.SetGLState(stDepthTest, DepthEnabled);
    RCI.States.SetGLState(stBlend, BlendEnabled);
    RCI.States.SetGLState(stLighting, LightingEnabled);
    glViewport(0, 0, RCI.ViewportSize.cx, RCI.ViewportSize.cy);
    glMatrixMode(GLProjection);
    glPopMatrix;
    glMatrixMode(GLModelView);
    glPopMatrix;
  end;
end;
{ @end $5D1FA4 }

procedure TXPHDR.DoRenderFinalImage(var RCI: TRenderContextInfo);
var
  DepthEnabled, LightingEnabled, BlendEnabled, TextureEnabled, AlphaEnabled: Boolean;
  TextureState: TOSWState;
begin
  if GetEnabled and (RCI.ViewportSize.cx > 0) and (RCI.ViewportSize.cy > 0) then
  begin
    glMatrixMode(GLModelView);
    glPushMatrix;
    glLoadIdentity;
    glScalef(2 / RCI.ViewportSize.cx, 2 / RCI.ViewportSize.cy, 1);
    glMatrixMode(GLProjection);
    glPushMatrix;
    glLoadIdentity;
    DepthEnabled := stDepthTest in RCI.States.EnabledStates;
    LightingEnabled := stLighting in RCI.States.EnabledStates;
    BlendEnabled := stBlend in RCI.States.EnabledStates;
    TextureState := RCI.States.GetTextureStateByEnum(FTextureTarget);
    TextureEnabled := TextureState in RCI.States.EnabledStates;
    AlphaEnabled := stAlphaTest in RCI.States.EnabledStates;
    RCI.States.Disable(stDepthTest);
    RCI.States.Disable(stLighting);
    RCI.States.Disable(stBlend);
    RCI.States.Disable(TextureState);
    RCI.States.Disable(stAlphaTest);
    DoRenderTextureQuad(RCI, FBlurTexture.Handle, FTextureTarget, TextureState, FWidth, FHeight, 0);
    RCI.States.SetGLState(stAlphaTest, AlphaEnabled);
    RCI.States.SetGLState(TextureState, TextureEnabled);
    RCI.States.SetGLState(stBlend, BlendEnabled);
    RCI.States.SetGLState(stLighting, LightingEnabled);
    RCI.States.SetGLState(stDepthTest, DepthEnabled);
    glMatrixMode(GLProjection);
    glPopMatrix;
    glMatrixMode(GLModelView);
    glPopMatrix;
  end;
end;

{ @routine $5D2234 TXPHDR_DoRenderFinalImageAdditive }
procedure TXPHDR.DoRenderFinalImageAdditive(var RCI: TRenderContextInfo);
var
  DepthEnabled, LightingEnabled, BlendEnabled, TextureEnabled: Boolean;
  TextureState: TOSWState;
begin
  if GetEnabled and (RCI.ViewportSize.cx > 0) and (RCI.ViewportSize.cy > 0) then
  begin
    glMatrixMode(GLModelView);
    glPushMatrix;
    glLoadIdentity;
    glScalef(2 / RCI.ViewportSize.cx, 2 / RCI.ViewportSize.cy, 1);
    glMatrixMode(GLProjection);
    glPushMatrix;
    glLoadIdentity;
    DepthEnabled := stDepthTest in RCI.States.EnabledStates;
    LightingEnabled := stLighting in RCI.States.EnabledStates;
    BlendEnabled := stBlend in RCI.States.EnabledStates;
    TextureState := RCI.States.GetTextureStateByEnum(FTextureTarget);
    TextureEnabled := TextureState in RCI.States.EnabledStates;
    RCI.States.Disable(stDepthTest);
    RCI.States.Disable(stLighting);
    RCI.States.Enable(stBlend);
    RCI.States.Enable(TextureState);
    glActiveTextureARB(GLTextureUnit0);
    RCI.States.SetGLCurrentTexture(0, FTextureTarget, FColorTexture.Handle);
    RCI.States.Enable(TextureState);
    glActiveTextureARB(GLTextureUnit0 + 1);
    RCI.States.SetGLCurrentTexture(1, FTextureTarget, FBlurTexture.Handle);
    glEnable(FTextureTarget);
    glActiveTextureARB(GLTextureUnit0 + 2);
    RCI.States.SetGLCurrentTexture(2, FTextureTarget, FHDRTexture.Handle);
    glEnable(FTextureTarget);
    if GetDOFEnabled then
    begin
      glActiveTextureARB(GLTextureUnit0 + 3);
      RCI.States.SetGLCurrentTexture(3, FTextureTarget, FDepthTexture.Handle);
      glEnable(FTextureTarget);
    end;
    if GammaEnabled and Assigned(FToneMap.FGammaTexture) then
    begin
      if not FToneMap.FGammaTexture.Material.GetTexture.IsHandleAllocated then
        FToneMap.FGammaTexture.Material.GetTexture.GetHandle;
      glActiveTextureARB(GLTextureUnit0 + 4);
      RCI.States.SetGLCurrentTexture(4, FTextureTarget,
        FToneMap.FGammaTexture.Material.GetTexture.TextureHandle.Handle);
      glEnable(FTextureTarget);
    end;
    RCI.States.ApplyShader(FToneMap, @RCI, Self);
    glBegin(GLQuads);
    glMultiTexCoord2fARB(GLTextureUnit0, 1, 0);
    glMultiTexCoord2fARB(GLTextureUnit0 + 1, 1, 0);
    glMultiTexCoord2fARB(GLTextureUnit0 + 2, 1, 0);
    if GetDOFEnabled then
      glMultiTexCoord2fARB(GLTextureUnit0 + 3, 1, 0);
    glVertex2f(FWidth * 0.5, -FHeight * 0.5);
    glMultiTexCoord2fARB(GLTextureUnit0, 1, 1);
    glMultiTexCoord2fARB(GLTextureUnit0 + 1, 1, 1);
    glMultiTexCoord2fARB(GLTextureUnit0 + 2, 1, 1);
    if GetDOFEnabled then
      glMultiTexCoord2fARB(GLTextureUnit0 + 3, 1, 1);
    glVertex2f(FWidth * 0.5, FHeight * 0.5);
    glMultiTexCoord2fARB(GLTextureUnit0, 0, 1);
    glMultiTexCoord2fARB(GLTextureUnit0 + 1, 0, 1);
    glMultiTexCoord2fARB(GLTextureUnit0 + 2, 0, 1);
    if GetDOFEnabled then
      glMultiTexCoord2fARB(GLTextureUnit0 + 3, 0, 1);
    glVertex2f(-FWidth * 0.5, FHeight * 0.5);
    glMultiTexCoord2fARB(GLTextureUnit0, 0, 0);
    glMultiTexCoord2fARB(GLTextureUnit0 + 1, 0, 0);
    glMultiTexCoord2fARB(GLTextureUnit0 + 2, 0, 0);
    if GetDOFEnabled then
      glMultiTexCoord2fARB(GLTextureUnit0 + 3, 0, 0);
    glVertex2f(-FWidth * 0.5, -FHeight * 0.5);
    glEnd;
    RCI.States.UnApplyShader(FToneMap, @RCI);
    if GammaEnabled and Assigned(FToneMap.FGammaTexture) then
    begin
      glActiveTextureARB(GLTextureUnit0 + 4);
      RCI.States.SetGLCurrentTexture(4, FTextureTarget, 0);
      glDisable(FTextureTarget);
    end;
    if GetDOFEnabled then
    begin
      glActiveTextureARB(GLTextureUnit0 + 3);
      RCI.States.SetGLCurrentTexture(3, FTextureTarget, 0);
      glDisable(FTextureTarget);
    end;
    glActiveTextureARB(GLTextureUnit0 + 2);
    RCI.States.SetGLCurrentTexture(2, FTextureTarget, 0);
    glDisable(FTextureTarget);
    glActiveTextureARB(GLTextureUnit0 + 1);
    RCI.States.SetGLCurrentTexture(1, FTextureTarget, 0);
    glDisable(FTextureTarget);
    glActiveTextureARB(GLTextureUnit0);
    RCI.States.SetGLCurrentTexture(0, FTextureTarget, 0);
    RCI.States.Disable(TextureState);
    RCI.States.SetGLState(TextureState, TextureEnabled);
    RCI.States.SetGLState(stBlend, BlendEnabled);
    RCI.States.SetGLState(stLighting, LightingEnabled);
    RCI.States.SetGLState(stDepthTest, DepthEnabled);
    glMatrixMode(GLProjection);
    glPopMatrix;
    glMatrixMode(GLModelView);
    glPopMatrix;
  end;
end;
{ @end $5D2234 }

procedure TXPHDR.DoRenderFinalImageDepth(var RCI: TRenderContextInfo);
var
  DepthEnabled, LightingEnabled, BlendEnabled, TextureEnabled: Boolean;
  TextureState: TOSWState;
begin
  if GetEnabled and (RCI.ViewportSize.cx > 0) and (RCI.ViewportSize.cy > 0) then
  begin
    glMatrixMode(GLModelView);
    glPushMatrix;
    glLoadIdentity;
    glScalef(2 / RCI.ViewportSize.cx, 2 / RCI.ViewportSize.cy, 1);
    glMatrixMode(GLProjection);
    glPushMatrix;
    glLoadIdentity;
    DepthEnabled := stDepthTest in RCI.States.EnabledStates;
    LightingEnabled := stLighting in RCI.States.EnabledStates;
    BlendEnabled := stBlend in RCI.States.EnabledStates;
    TextureState := RCI.States.GetTextureStateByEnum(FTextureTarget);
    TextureEnabled := TextureState in RCI.States.EnabledStates;
    RCI.States.Disable(stDepthTest);
    RCI.States.Disable(stLighting);
    RCI.States.Enable(stBlend);
    RCI.States.Enable(TextureState);
    glActiveTextureARB(GLTextureUnit0);
    RCI.States.SetGLCurrentTexture(0, FTextureTarget, FColorTexture.Handle);
    RCI.States.Enable(TextureState);
    glActiveTextureARB(GLTextureUnit0 + 1);
    RCI.States.SetGLCurrentTexture(1, FTextureTarget, FBlurTexture.Handle);
    glEnable(FTextureTarget);
    glActiveTextureARB(GLTextureUnit0 + 2);
    RCI.States.SetGLCurrentTexture(2, FTextureTarget, FHDRTexture.Handle);
    glEnable(FTextureTarget);
    glActiveTextureARB(GLTextureUnit0 + 3);
    RCI.States.SetGLCurrentTexture(3, FTextureTarget, FDepthTexture.Handle);
    glEnable(FTextureTarget);
    RCI.States.ApplyShader(FToneMap, @RCI, Self);
    glBegin(GLQuads);
    glMultiTexCoord2fARB(GLTextureUnit0, 1, 0);
    glMultiTexCoord2fARB(GLTextureUnit0 + 1, 1, 0);
    glMultiTexCoord2fARB(GLTextureUnit0 + 2, 1, 0);
    glMultiTexCoord2fARB(GLTextureUnit0 + 3, 1, 0);
    glVertex2f(FWidth * 0.5, -FHeight * 0.5);
    glMultiTexCoord2fARB(GLTextureUnit0, 1, 1);
    glMultiTexCoord2fARB(GLTextureUnit0 + 1, 1, 1);
    glMultiTexCoord2fARB(GLTextureUnit0 + 2, 1, 1);
    glMultiTexCoord2fARB(GLTextureUnit0 + 3, 1, 1);
    glVertex2f(FWidth * 0.5, FHeight * 0.5);
    glMultiTexCoord2fARB(GLTextureUnit0, 0, 1);
    glMultiTexCoord2fARB(GLTextureUnit0 + 1, 0, 1);
    glMultiTexCoord2fARB(GLTextureUnit0 + 2, 0, 1);
    glMultiTexCoord2fARB(GLTextureUnit0 + 3, 0, 1);
    glVertex2f(-FWidth * 0.5, FHeight * 0.5);
    glMultiTexCoord2fARB(GLTextureUnit0, 0, 0);
    glMultiTexCoord2fARB(GLTextureUnit0 + 1, 0, 0);
    glMultiTexCoord2fARB(GLTextureUnit0 + 2, 0, 0);
    glMultiTexCoord2fARB(GLTextureUnit0 + 3, 0, 0);
    glVertex2f(-FWidth * 0.5, -FHeight * 0.5);
    glEnd;
    RCI.States.UnApplyShader(FToneMap, @RCI);
    glActiveTextureARB(GLTextureUnit0 + 3);
    RCI.States.SetGLCurrentTexture(3, FTextureTarget, 0);
    glDisable(FTextureTarget);
    glActiveTextureARB(GLTextureUnit0 + 2);
    RCI.States.SetGLCurrentTexture(2, FTextureTarget, 0);
    glDisable(FTextureTarget);
    glActiveTextureARB(GLTextureUnit0 + 1);
    RCI.States.SetGLCurrentTexture(1, FTextureTarget, 0);
    glDisable(FTextureTarget);
    glActiveTextureARB(GLTextureUnit0);
    RCI.States.SetGLCurrentTexture(0, FTextureTarget, 0);
    RCI.States.Disable(TextureState);
    RCI.States.SetGLState(TextureState, TextureEnabled);
    RCI.States.SetGLState(stBlend, BlendEnabled);
    RCI.States.SetGLState(stLighting, LightingEnabled);
    RCI.States.SetGLState(stDepthTest, DepthEnabled);
    glMatrixMode(GLProjection);
    glPopMatrix;
    glMatrixMode(GLModelView);
    glPopMatrix;
  end;
end;

{ @routine $5D27DC TXPHDR_DoRenderTextureQuad }
procedure TXPHDR.DoRenderTextureQuad(var RCI: TRenderContextInfo; Texture, Target: Cardinal; TextureState: TOSWState; Width, Height: Integer; Margin: Single);
begin
  RCI.States.SetGLCurrentTexture(0, Target, Texture);
  RCI.States.Enable(TextureState);
  glBegin(GLQuads);
  glTexCoord2f(1, 0);
  glVertex2f(Width * 0.5 * (1 + Margin), -Height * 0.5 * (1 + Margin));
  glTexCoord2f(1, 1);
  glVertex2f(Width * 0.5 * (1 + Margin), Height * 0.5 * (1 + Margin));
  glTexCoord2f(0, 1);
  glVertex2f(-Width * 0.5 * (1 + Margin), Height * 0.5 * (1 + Margin));
  glTexCoord2f(0, 0);
  glVertex2f(-Width * 0.5 * (1 + Margin), -Height * 0.5 * (1 + Margin));
  glEnd;
  RCI.States.SetGLCurrentTexture(0, Target, 0);
  RCI.States.Disable(TextureState);
end;
{ @end $5D27DC }

procedure TXPHDR.DoRenderMultiTextureQuad(var RCI: TRenderContextInfo; Texture0, Texture1, Target: Cardinal; TextureState: TOSWState; Width, Height: Integer; Margin: Single);
begin
  glActiveTextureARB(GLTextureUnit0);
  RCI.States.SetGLCurrentTexture(0, Target, Texture0);
  RCI.States.Enable(TextureState);
  glActiveTextureARB(GLTextureUnit0 + 1);
  RCI.States.SetGLCurrentTexture(1, Target, Texture1);
  glEnable(Target);
  glBegin(GLQuads);
  glMultiTexCoord2fARB(GLTextureUnit0, 1, 0);
  glMultiTexCoord2fARB(GLTextureUnit0 + 1, 1, 0);
  glVertex2f(Width * 0.5 * (1 + Margin), -Height * 0.5 * (1 + Margin));
  glMultiTexCoord2fARB(GLTextureUnit0, 1, 1);
  glMultiTexCoord2fARB(GLTextureUnit0 + 1, 1, 1);
  glVertex2f(Width * 0.5 * (1 + Margin), Height * 0.5 * (1 + Margin));
  glMultiTexCoord2fARB(GLTextureUnit0, 0, 1);
  glMultiTexCoord2fARB(GLTextureUnit0 + 1, 0, 1);
  glVertex2f(-Width * 0.5 * (1 + Margin), Height * 0.5 * (1 + Margin));
  glMultiTexCoord2fARB(GLTextureUnit0, 0, 0);
  glMultiTexCoord2fARB(GLTextureUnit0 + 1, 0, 0);
  glVertex2f(-Width * 0.5 * (1 + Margin), -Height * 0.5 * (1 + Margin));
  glEnd;
  glActiveTextureARB(GLTextureUnit0 + 1);
  RCI.States.SetGLCurrentTexture(1, Target, 0);
  glDisable(Target);
  glActiveTextureARB(GLTextureUnit0);
  RCI.States.SetGLCurrentTexture(0, Target, 0);
  RCI.States.Disable(TextureState);
end;

{ @routine $5D2984 TXPHDR_SetBaseTextureSize }
procedure TXPHDR.SetBaseTextureSize(Width, Height: Integer);
begin
  if (Width <= 0) or (Height <= 0) then Exit;
  if Width <> FWidth then
  begin
    FWidth := Width;
    FMultisampleSizeDirty := True;
    FColorSizeDirty := True;
    FDepthSizeDirty := True;
  end;
  if Height <> FHeight then
  begin
    FHeight := Height;
    FMultisampleSizeDirty := True;
    FColorSizeDirty := True;
    FDepthSizeDirty := True;
  end;
end;
{ @end $5D2984 }

{ @routine $5D29B0 TXPHDR_SetBlurTextureSize }
procedure TXPHDR.SetBlurTextureSize(Width, Height: Integer);
begin
  if (Width <= 0) or (Height <= 0) then Exit;
  if Width <> FBlurWidth then
  begin
    FBlurWidth := Width;
    FBlurSizeDirty := True;
  end;
  if Height <> FBlurHeight then
  begin
    FBlurHeight := Height;
    FBlurSizeDirty := True;
  end;
end;
{ @end $5D29B0 }

{ @routine $5D29CC TXPHDR_AllocateFSAAHandles }
procedure TXPHDR.AllocateFSAAHandles(var RCI: TRenderContextInfo);
begin
  if RCI.Buffer = nil then Exit;
  FMultisampleColor.SetHeight(FHeight);
  FMultisampleColor.SetWidth(FWidth);
  FMultisampleColor.SetInternalFormat(GLRGBA8Format);
  FMultisampleColor.SetAntiAliasing(TOSWSceneBuffer(RCI.Buffer).AntiAliasing);
  FMultisampleDepth.SetHeight(FHeight);
  FMultisampleDepth.SetWidth(FWidth);
  FMultisampleDepth.SetInternalFormat(GLDepth24Format);
  FMultisampleDepth.SetAntiAliasing(TOSWSceneBuffer(RCI.Buffer).AntiAliasing);
  FMultisampleBuffer.DestroyHandle;
  if FMultisampleBuffer.Handle = 0 then
    FMultisampleBuffer.AllocateHandle;
  RCI.States.BindFBOHandle(FMultisampleBuffer);
  FMultisampleBuffer.AttachRenderBuffer(GLColorAttachment, FMultisampleColor);
  FMultisampleBuffer.AttachRenderBuffer(GLDepthAttachment, FMultisampleDepth);
  FMultisampleBuffer.CheckFramebufferStatus;
  RCI.States.UnbindFBOHandle(FMultisampleBuffer);
end;
{ @end $5D29CC }

{ @routine $5D2A94 TXPHDR_DestroyFSAAHandles }
procedure TXPHDR.DestroyFSAAHandles;
begin
  FMultisampleColor.DestroyHandle;
  FMultisampleDepth.DestroyHandle;
  FMultisampleBuffer.DestroyHandle;
end;
{ @end $5D2A94 }

{ @routine $5D2AB4 TXPHDR_ReallocateFSAAHandles }
procedure TXPHDR.ReallocateFSAAHandles(var RCI: TRenderContextInfo);
begin
  DestroyFSAAHandles;
  AllocateFSAAHandles(RCI);
  FMultisampleSizeDirty := False;
end;
{ @end $5D2AB4 }

{ @routine $5D2AD4 TXPHDR_AllocateBaseTextureHandles }
procedure TXPHDR.AllocateBaseTextureHandles(var RCI: TRenderContextInfo);
begin
  if FColorTexture.Handle = 0 then
  begin
    FColorTexture.AllocateHandle;
    RCI.States.SetGLCurrentTexture(0, FTextureTarget, FColorTexture.Handle);
    glTexParameteri(FTextureTarget, GLTextureMinFilter, GLLinearFilter);
    glTexParameteri(FTextureTarget, GLTextureMagFilter, GLLinearFilter);
    glTexParameteri(FTextureTarget, GLTextureWrapS, GLClampToEdge);
    glTexParameteri(FTextureTarget, GLTextureWrapT, GLClampToEdge);
    glTexImage2D(FTextureTarget, 0, GLRGBA8Format, FWidth, FHeight, 0,
      GLRGBAFormat, GLUnsignedByteType, nil);
    FColorBuffer.DestroyHandle;
    FColorBuffer.Initialize(FTextureTarget, FColorTexture.Handle, FWidth, FHeight,
      FColorBuffer.DepthBuffer, False);
  end;
end;
{ @end $5D2AD4 }

{ @routine $5D2B9C TXPHDR_AllocateDepthTextureHandles }
procedure TXPHDR.AllocateDepthTextureHandles(var RCI: TRenderContextInfo);
begin
  if (FDepthTexture.Handle = 0) and GetDOFEnabled then
  begin
    FDepthTexture.AllocateHandle;
    RCI.States.SetGLCurrentTexture(0, FTextureTarget, FDepthTexture.Handle);
    glTexParameteri(FTextureTarget, GLTextureMinFilter, GLLinearFilter);
    glTexParameteri(FTextureTarget, GLTextureMagFilter, GLLinearFilter);
    glTexParameteri(FTextureTarget, GLTextureWrapS, GLClampToEdge);
    glTexParameteri(FTextureTarget, GLTextureWrapT, GLClampToEdge);
    glTexParameteri(FTextureTarget, GLTextureDepthMode, GLLuminanceFormat);
    glTexImage2D(FTextureTarget, 0, GLDepth24Format, FWidth, FHeight, 0,
      GLDepthFormat, GLFloatType, nil);
    FDepthAttached := False;
  end;
end;
{ @end $5D2B9C }

{ @routine $5D2C68 TXPHDR_AllocateBlurTextureHandles }
procedure TXPHDR.AllocateBlurTextureHandles(var RCI: TRenderContextInfo);
begin
  if FScratchTexture.Handle = 0 then
  begin
    FScratchTexture.AllocateHandle;
    RCI.States.SetGLCurrentTexture(0, FTextureTarget, FScratchTexture.Handle);
    glTexParameteri(FTextureTarget, GLTextureMinFilter, GLLinearFilter);
    glTexParameteri(FTextureTarget, GLTextureMagFilter, GLLinearFilter);
    glTexParameteri(FTextureTarget, GLTextureWrapS, GLClampToEdge);
    glTexParameteri(FTextureTarget, GLTextureWrapT, GLClampToEdge);
    glTexImage2D(FTextureTarget, 0, GLRGBA8Format, FBlurWidth, FBlurHeight, 0,
      GLRGBAFormat, GLUnsignedByteType, nil);
    FScratchBuffer.DestroyHandle;
    FScratchBuffer.Initialize(FTextureTarget, FScratchTexture.Handle, FBlurWidth, FBlurHeight,
      FScratchBuffer.DepthBuffer, False);
  end;
  if FBlurTexture.Handle = 0 then
  begin
    FBlurTexture.AllocateHandle;
    RCI.States.SetGLCurrentTexture(0, FTextureTarget, FBlurTexture.Handle);
    glTexParameteri(FTextureTarget, GLTextureMinFilter, GLLinearFilter);
    glTexParameteri(FTextureTarget, GLTextureMagFilter, GLLinearFilter);
    glTexParameteri(FTextureTarget, GLTextureWrapS, GLClampToEdge);
    glTexParameteri(FTextureTarget, GLTextureWrapT, GLClampToEdge);
    glTexImage2D(FTextureTarget, 0, GLRGBA8Format, FBlurWidth, FBlurHeight, 0,
      GLRGBAFormat, GLUnsignedByteType, nil);
    FBlurBuffer.DestroyHandle;
    FBlurBuffer.Initialize(FTextureTarget, FBlurTexture.Handle, FBlurWidth, FBlurHeight,
      FBlurBuffer.DepthBuffer, False);
  end;
  if FHDRTexture.Handle = 0 then
  begin
    FHDRTexture.AllocateHandle;
    RCI.States.SetGLCurrentTexture(0, FTextureTarget, FHDRTexture.Handle);
    glTexParameteri(FTextureTarget, GLTextureMinFilter, GLLinearFilter);
    glTexParameteri(FTextureTarget, GLTextureMagFilter, GLLinearFilter);
    glTexParameteri(FTextureTarget, GLTextureWrapS, GLClampToEdge);
    glTexParameteri(FTextureTarget, GLTextureWrapT, GLClampToEdge);
    glTexImage2D(FTextureTarget, 0, GLRGBA8Format, FBlurWidth, FBlurHeight, 0,
      GLRGBAFormat, GLUnsignedByteType, nil);
    FHDRBuffer.DestroyHandle;
    FHDRBuffer.Initialize(FTextureTarget, FHDRTexture.Handle, FBlurWidth, FBlurHeight,
      FHDRBuffer.DepthBuffer, False);
  end;
end;
{ @end $5D2C68 }

{ @routine $5D2EB0 TXPHDR_DestroyBaseTextureHandles }
procedure TXPHDR.DestroyBaseTextureHandles;
begin
  if FColorTexture.Handle <> 0 then
  begin
    FColorTexture.DestroyHandle;
    FColorBuffer.DestroyHandle;
    ClearGLError;
  end;
end;
{ @end $5D2EB0 }

{ @routine $5D2ED0 TXPHDR_DestroyDepthTextureHandles }
procedure TXPHDR.DestroyDepthTextureHandles(var RCI: TRenderContextInfo);
begin
  if FDepthTexture.Handle <> 0 then
  begin
    DOFUnattach(RCI);
    FDepthTexture.DestroyHandle;
    ClearGLError;
  end;
end;
{ @end $5D2ED0 }

{ @routine $5D2EF4 TXPHDR_DestroyBlurTextureHandles }
procedure TXPHDR.DestroyBlurTextureHandles;
begin
  if FScratchTexture.Handle <> 0 then
  begin
    FScratchTexture.DestroyHandle;
    FScratchBuffer.DestroyHandle;
    ClearGLError;
  end;
  if FBlurTexture.Handle <> 0 then
  begin
    FBlurTexture.DestroyHandle;
    FBlurBuffer.DestroyHandle;
    ClearGLError;
  end;
  if FHDRTexture.Handle <> 0 then
  begin
    FHDRTexture.DestroyHandle;
    FHDRBuffer.DestroyHandle;
    ClearGLError;
  end;
end;
{ @end $5D2EF4 }

{ @routine $5D2F4C TXPHDR_ReallocateBaseTextureHandles }
procedure TXPHDR.ReallocateBaseTextureHandles(var RCI: TRenderContextInfo);
begin
  DestroyBaseTextureHandles;
  AllocateBaseTextureHandles(RCI);
  FColorSizeDirty := False;
end;
{ @end $5D2F4C }

{ @routine $5D2F6C TXPHDR_ReallocateDepthTextureHandles }
procedure TXPHDR.ReallocateDepthTextureHandles(var RCI: TRenderContextInfo);
begin
  DestroyDepthTextureHandles(RCI);
  AllocateDepthTextureHandles(RCI);
  FDepthSizeDirty := False;
end;
{ @end $5D2F6C }

{ @routine $5D2F8C TXPHDR_ReallocateBlurTextureHandles }
procedure TXPHDR.ReallocateBlurTextureHandles(var RCI: TRenderContextInfo);
begin
  DestroyBlurTextureHandles;
  AllocateBlurTextureHandles(RCI);
  FBlurSizeDirty := False;
end;
{ @end $5D2F8C }

{ @routine $5D2FAC TXPHDR_DOFAttach }
procedure TXPHDR.DOFAttach(var RCI: TRenderContextInfo);
var
  Bound: Boolean;
begin
  if GetDOFEnabled and (FColorBuffer.Handle <> 0) and not FDepthAttached then
  begin
    Bound := FColorBuffer.FBound;
    if not Bound then
      RCI.States.BindFBOHandle(FColorBuffer);
    FColorBuffer.AttachTexture2D(GLDepthAttachment, FTextureTarget, FDepthTexture.Handle, 0);
    if not Bound then
      RCI.States.UnbindFBOHandle(FColorBuffer);
    FDepthAttached := True;
  end;
end;
{ @end $5D2FAC }

{ @routine $5D3018 TXPHDR_DOFUnattach }
procedure TXPHDR.DOFUnattach(var RCI: TRenderContextInfo);
var
  Bound: Boolean;
begin
  if FDepthAttached and (FColorBuffer.Handle <> 0) then
  begin
    Bound := FColorBuffer.FBound;
    if not Bound then
      RCI.States.BindFBOHandle(FColorBuffer);
    FColorBuffer.AttachTexture2D(GLDepthAttachment, FTextureTarget, 0, 0);
    FColorBuffer.CheckFramebufferStatus;
    if FColorBuffer.DepthBuffer <> nil then
      FColorBuffer.AttachRenderBuffer(GLDepthAttachment, FColorBuffer.DepthBuffer);
    if not Bound then
      RCI.States.UnbindFBOHandle(FColorBuffer);
    FDepthAttached := False;
  end;
end;
{ @end $5D3018 }

{ @routine $5D3094 TXPHDR_GetFSAASupport }
function TXPHDR.GetFSAASupport: Boolean;
begin
  Result := GL_EXT_framebuffer_object and GL_EXT_framebuffer_multisample and GL_EXT_framebuffer_blit and
    Assigned(glBindFramebufferEXT) and Assigned(glBlitFramebufferEXT);
end;
{ @end $5D3094 }

{ @routine $5D30B8 TXPHDR_GetHDRSupport }
function TXPHDR.GetHDRSupport: Boolean;
begin
  Result := GL_EXT_framebuffer_object and GL_ARB_shader_objects and GL_ARB_fragment_shader and
    GL_ARB_vertex_shader and GL_ARB_multitexture and Assigned(glActiveTextureARB) and
    Assigned(glMultiTexCoord2fARB) and (GL_EXT_texture_rectangle or GL_ARB_texture_non_power_of_two) and
    GL_ARB_texture_float;
end;
{ @end $5D30B8 }

{ @routine $5D3104 TXPHDR_GetDOFSupport }
function TXPHDR.GetDOFSupport: Boolean;
begin
  Result := GetHDRSupport and GL_ARB_draw_buffers;
end;
{ @end $5D3104 }

{ @routine $5D3124 TXPHDR_GetEnabled }
function TXPHDR.GetEnabled: Boolean;
begin
  Result := FEnabled and GetHDRSupport;
end;
{ @end $5D3124 }

{ @routine $5D3140 TXPHDR_SetDOFEnabled }
procedure TXPHDR.SetDOFEnabled(Enabled: Boolean);
begin
  if GetDOFSupport then
    FToneMap.SetDOFEnable(Enabled)
  else
    FToneMap.SetDOFEnable(False);
end;
{ @end $5D3140 }

{ @routine $5D316C TXPHDR_GetDOFEnabled }
function TXPHDR.GetDOFEnabled: Boolean;
begin
  Result := FToneMap.GetDOFEnable and GetDOFSupport;
end;
{ @end $5D316C }

{ @routine $5D3190 TXPHDR_GetContrastEnabled }
function TXPHDR.GetContrastEnabled: Boolean;
begin
  Result := FToneMap.GetContrEnable;
end;
{ @end $5D3190 }

{ @routine $5D319C TXPHDR_SetContrastEnabled }
procedure TXPHDR.SetContrastEnabled(Value: Boolean);
begin
  FToneMap.SetContEnable(Value);
end;
{ @end $5D319C }

{ @routine $5D31A8 TXPHDR_GetGammaEnabled }
function TXPHDR.GetGammaEnabled: Boolean;
begin
  Result := FToneMap.GetGammaEnable;
end;
{ @end $5D31A8 }

{ @routine $5D31B4 TXPHDR_SetGammaEnabled }
procedure TXPHDR.SetGammaEnabled(Value: Boolean);
begin
  FToneMap.SetGammaEnable(Value);
end;
{ @end $5D31B4 }

{ @routine $5D31C0 TXPHDR_SetSSAOEnabled }
procedure TXPHDR.SetSSAOEnabled(Enabled: Boolean);
begin
  if GetDOFSupport then
    FToneMap.SetSSAOEnable(Enabled)
  else
    FToneMap.SetSSAOEnable(False);
end;
{ @end $5D31C0 }

{ @routine $5D31EC TXPHDR_GetSSAOEnabled }
function TXPHDR.GetSSAOEnabled: Boolean;
begin
  Result := GetDOFEnabled and FToneMap.GetSSAOEnable;
end;
{ @end $5D31EC }

{ @routine $5D3210 TXPHDR_SetFXAAEnabled }
procedure TXPHDR.SetFXAAEnabled(Enabled: Boolean);
begin
  if GetDOFSupport then
    FToneMap.SetFXAAEnable(Enabled)
  else
    FToneMap.SetFXAAEnable(False);
end;
{ @end $5D3210 }

{ @routine $5D323C TXPHDR_GetFXAAEnabled }
function TXPHDR.GetFXAAEnabled: Boolean;
begin
  Result := GetDOFEnabled and FToneMap.GetFXAAEnable;
end;
{ @end $5D323C }

{ @routine $5D3260 TXPHDR_LoadShaderLibFromFile }
procedure TXPHDR.LoadShaderLibFromFile(const FileName: AnsiString);
var
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
begin
  Parser := TOSWParserEx.Create;
  try
    Parser.LoadFromFile(FileName);
    if Parser.GetCount > 0 then
    begin
      Node := Parser.GetSection(0);
      FFilter.FFragmentFile := Node.ReadAsString('FilterFP', '');
      FFilter.FVertexFile := Node.ReadAsString('FilterVP', '');
      FGauss.FFragmentFile := Node.ReadAsString('GaussFP', '');
      FGauss.FVertexFile := Node.ReadAsString('GaussVP', '');
      FToneMap.FToneFragmentFile := Node.ReadAsString('ToneFP', '');
      FToneMap.FToneVertexFile := Node.ReadAsString('ToneVP', '');
      FToneMap.FToneContFragmentFile := Node.ReadAsString('ToneContFP', '');
      FToneMap.FToneContVertexFile := Node.ReadAsString('ToneContVP', '');
      FToneMap.FToneGammaFragmentFile := Node.ReadAsString('ToneGammaFP', '');
      FToneMap.FToneGammaVertexFile := Node.ReadAsString('ToneGammaVP', '');
      FToneMap.FToneContGammaFragmentFile := Node.ReadAsString('ToneContGammaFP', '');
      FToneMap.FToneContGammaVertexFile := Node.ReadAsString('ToneContGammaVP', '');
      FToneMap.FToneDOFFragmentFile := Node.ReadAsString('ToneDOFFP', '');
      FToneMap.FToneDOFVertexFile := Node.ReadAsString('ToneDOFVP', '');
      FToneMap.FToneDOFContFragmentFile := Node.ReadAsString('ToneDOFContFP', '');
      FToneMap.FToneDOFContVertexFile := Node.ReadAsString('ToneDOFContVP', '');
      FToneMap.FToneDOFGammaFragmentFile := Node.ReadAsString('ToneDOFGammaFP', '');
      FToneMap.FToneDOFGammaVertexFile := Node.ReadAsString('ToneDOFGammaVP', '');
      FToneMap.FToneDOFContGammaFragmentFile := Node.ReadAsString('ToneDOFContGammaFP', '');
      FToneMap.FToneDOFContGammaVertexFile := Node.ReadAsString('ToneDOFContGammaVP', '');
      FToneMap.FToneDOFSSAOFragmentFile := Node.ReadAsString('ToneDOFSSAOFP', '');
      FToneMap.FToneDOFSSAOVertexFile := Node.ReadAsString('ToneDOFSSAOVP', '');
      FToneMap.FToneDOFContSSAOFragmentFile := Node.ReadAsString('ToneDOFContSSAOFP', '');
      FToneMap.FToneDOFContSSAOVertexFile := Node.ReadAsString('ToneDOFContSSAOVP', '');
      FToneMap.FToneDOFGammaSSAOFragmentFile := Node.ReadAsString('ToneDOFGammaSSAOFP', '');
      FToneMap.FToneDOFGammaSSAOVertexFile := Node.ReadAsString('ToneDOFGammaSSAOVP', '');
      FToneMap.FToneDOFContGammaSSAOFragmentFile := Node.ReadAsString('ToneDOFContGammaSSAOFP', '');
      FToneMap.FToneDOFContGammaSSAOVertexFile := Node.ReadAsString('ToneDOFContGammaSSAOVP', '');
      FToneMap.FToneDOFFXAAFragmentFile := Node.ReadAsString('ToneDOFFXAAFP', '');
      FToneMap.FToneDOFFXAAVertexFile := Node.ReadAsString('ToneDOFFXAAVP', '');
      FToneMap.FToneDOFContFXAAFragmentFile := Node.ReadAsString('ToneDOFContFXAAFP', '');
      FToneMap.FToneDOFContFXAAVertexFile := Node.ReadAsString('ToneDOFContFXAAVP', '');
      FToneMap.FToneDOFGammaFXAAFragmentFile := Node.ReadAsString('ToneDOFGammaFXAAFP', '');
      FToneMap.FToneDOFGammaFXAAVertexFile := Node.ReadAsString('ToneDOFGammaFXAAVP', '');
      FToneMap.FToneDOFContGammaFXAAFragmentFile := Node.ReadAsString('ToneDOFContGammaFXAAFP', '');
      FToneMap.FToneDOFContGammaFXAAVertexFile := Node.ReadAsString('ToneDOFContGammaFXAAVP', '');
      FToneMap.FToneDOFSSAOFXAAFragmentFile := Node.ReadAsString('ToneDOFSSAOFXAAFP', '');
      FToneMap.FToneDOFSSAOFXAAVertexFile := Node.ReadAsString('ToneDOFSSAOFXAAVP', '');
      FToneMap.FToneDOFContSSAOFXAAFragmentFile := Node.ReadAsString('ToneDOFContSSAOFXAAFP', '');
      FToneMap.FToneDOFContSSAOFXAAVertexFile := Node.ReadAsString('ToneDOFContSSAOFXAAVP', '');
      FToneMap.FToneDOFGammaSSAOFXAAFragmentFile := Node.ReadAsString('ToneDOFGammaSSAOFXAAFP', '');
      FToneMap.FToneDOFGammaSSAOFXAAVertexFile := Node.ReadAsString('ToneDOFGammaSSAOFXAAVP', '');
      FToneMap.FToneDOFContGammaSSAOFXAAFragmentFile := Node.ReadAsString('ToneDOFContGammaSSAOFXAAFP', '');
      FToneMap.FToneDOFContGammaSSAOFXAAVertexFile := Node.ReadAsString('ToneDOFContGammaSSAOFXAAVP', '');
      FFilter.LoadProgramsFromFiles;
      FGauss.LoadProgramsFromFiles;
      FToneMap.LoadProgramsFromFiles;
    end;
  finally
    Parser.Free;
  end;
end;
{ @end $5D3260 }

procedure TXPHDR.ReloadShaderLib;
begin
  FFilter.LoadProgramsFromFiles;
  FGauss.LoadProgramsFromFiles;
  FToneMap.LoadProgramsFromFiles;
  FFilter.DestroyProgram;
  FGauss.DestroyProgram;
  FToneMap.DestroyPrograms;
end;

{ @routine $5D3D80 TXPHDR_DestroyShaderLib }
procedure TXPHDR.DestroyShaderLib;
begin
  try
    FFilter.DestroyProgram;
    FGauss.DestroyProgram;
    FToneMap.DestroyPrograms;
  except
  end;
end;
{ @end $5D3D80 }

{ @routine $5D3DC8 TXPHDRItem_Create }
constructor TXPHDRItem.Create;
begin
  Name := 'PHDRDefName';
  Enabled := True;
  BlurOffset := 1 / 256;
  BlurNumPasses := 5;
  HDRNumPasses := 5;
  ContrastBright := 1;
  ContrastSaturate := 1;
  ContrastContrast := 1;
  ContrastAvgLumR := 0.5;
  ContrastAvgLumG := 0.5;
  ContrastAvgLumB := 0.5;
  ContrastAfterBlur := 0;
  ContrastVignetteInner := 2;
  ContrastVignetteOuter := 2;
  ContrastVignetteAdjust := 1;
  ContrastEnabled := False;
  TMBlurOpacity := 0.4;
  TMHDRIntensity := 0.7;
  TMMulColor := XYZWHmgVector;
  TMBrightMax := 0.7;
  HDRFilterColor := VectorMake(0.125, 0, 1, 1);
  HDRFilterStart := 0;
  HDRFilterEnd := 1;
  HDRSmoothStart := 0.5;
  HDRSmoothEnd := 1;
  TwoSideHDREnabled := False;
  SecondHDRIndex := -1;
  GammaEnabled := False;
  GammaFade := 1;
  GammaTexName := '';
  GammaMaterial := nil;
  SSAOEnable := False;
  SSAODepthMul := 0.25;
  SSAODepthTolerance := 0;
  SSAOCap := 1;
  SSAOMultiplier := 500;
  SSAORange := 20;
  SSAOToneHDRIntMul := 1.2;
  SSAOColor := cDefSSAOColor;
  FXAAEnable := False;
end;
{ @end $5D3DC8 }

{ @routine $5D3F90 TXPHDRItem_Destroy }
destructor TXPHDRItem.Destroy;
begin
  inherited Destroy;
end;
{ @end $5D3F90 }

{ @routine $5D3FB8 TXPHDRItem_ApplyTo }
procedure TXPHDRItem.SetupHDRSettings(HDR: TXPHDR; IncludeDepth: Boolean); // @identity ApplyTo
begin
  if Assigned(HDR) then
  begin
    HDR.Enabled := Enabled;
    HDR.FToneMap.FBlurOpacity := TMBlurOpacity;
    HDR.FToneMap.FHDRIntensity := TMHDRIntensity;
    HDR.FToneMap.FMulColor := TMMulColor;
    HDR.FToneMap.FBrightMax := TMBrightMax;
    if IncludeDepth then
    begin
      HDR.FToneMap.FFocalLength := FocalLength;
      HDR.FToneMap.FFocalDNear := FocalDNear;
      HDR.FToneMap.FFocalDFar := FocalDFar;
      HDR.FToneMap.FSSAODepthMul := SSAODepthMul;
      HDR.FToneMap.FSSAODepthTolerance := SSAODepthTolerance;
      HDR.FToneMap.FSSAOCap := SSAOCap;
      HDR.FToneMap.FSSAOMultiplier := SSAOMultiplier;
      HDR.FToneMap.FSSAORange := SSAORange;
      HDR.FToneMap.FSSAOToneHDRIntMul := SSAOToneHDRIntMul;
      HDR.FToneMap.FSSAOColor := SSAOColor;
    end;
    HDR.FToneMap.FBright := ContrastBright;
    HDR.FToneMap.FSaturate := ContrastSaturate;
    HDR.FToneMap.FContrast := ContrastContrast;
    HDR.FToneMap.FAvgLumR := ContrastAvgLumR;
    HDR.FToneMap.FAvgLumG := ContrastAvgLumG;
    HDR.FToneMap.FAvgLumB := ContrastAvgLumB;
    HDR.FToneMap.FAfterBlur := ContrastAfterBlur;
    HDR.FToneMap.FVignetteInner := ContrastVignetteInner;
    HDR.FToneMap.FVignetteOuter := ContrastVignetteOuter;
    HDR.FToneMap.FVignetteAdjust := ContrastVignetteAdjust;
    HDR.SetContrastEnabled(ContrastEnabled);
    HDR.FGauss.FOffset := BlurOffset;
    HDR.BlurPasses := BlurNumPasses;
    HDR.HDRPasses := HDRNumPasses;
    HDR.FFilter.FFilterColor := HDRFilterColor;
    HDR.FFilter.FFilterStart := HDRFilterStart;
    HDR.FFilter.FFilterEnd := HDRFilterEnd;
    HDR.FFilter.FSmoothStart := HDRSmoothStart;
    HDR.FFilter.FSmoothEnd := HDRSmoothEnd;
    HDR.SetGammaEnabled(GammaEnabled);
    HDR.FToneMap.FGammaFade := GammaFade;
    if (GammaTexName <> '') and not Assigned(GammaMaterial) and Assigned(HDR.MaterialLibrary) then
    begin
      GammaMaterial := HDR.MaterialLibrary.LibMaterialByName(GammaTexName);
      if not Assigned(GammaMaterial) then GammaTexName := '';
    end;
    HDR.FToneMap.FGammaTexture := GammaMaterial;
  end;
end;
{ @end $5D3FB8 }

{ @routine $5D41A4 TXPHDRItem_ApplyBlend }
procedure TXPHDRItem.SetupHDRSettings(HDR: TXPHDR; Factor: Single; IncludeDepth: Boolean); // @identity ApplyBlend
var
  Base: TXPHDRItem;
begin
  if Assigned(HDR) then
  begin
    if TwoSideHDREnabled and Assigned(HDR.Presets) then Base := HDR.Presets.Get(SecondHDRIndex) else Base := nil;
    if Assigned(Base) and (Base <> Self) then
    begin
      HDR.Enabled := Enabled;
      HDR.FToneMap.FBlurOpacity := OSWGeometry.Lerp(Base.TMBlurOpacity, TMBlurOpacity, Factor);
      HDR.FToneMap.FHDRIntensity := OSWGeometry.Lerp(Base.TMHDRIntensity, TMHDRIntensity, Factor);
      HDR.FToneMap.FMulColor := VectorLerp(Base.TMMulColor, TMMulColor, Factor);
      HDR.FToneMap.FBrightMax := OSWGeometry.Lerp(Base.TMBrightMax, TMBrightMax, Factor);
      if IncludeDepth then
      begin
        HDR.FToneMap.FFocalLength := OSWGeometry.Lerp(Base.FocalLength, FocalLength, Factor);
        HDR.FToneMap.FFocalDNear := OSWGeometry.Lerp(Base.FocalDNear, FocalDNear, Factor);
        HDR.FToneMap.FFocalDFar := OSWGeometry.Lerp(Base.FocalDFar, FocalDFar, Factor);
        HDR.FToneMap.FSSAODepthMul := OSWGeometry.Lerp(Base.SSAODepthMul, SSAODepthMul, Factor);
        HDR.FToneMap.FSSAODepthTolerance := OSWGeometry.Lerp(Base.SSAODepthTolerance, SSAODepthTolerance, Factor);
        HDR.FToneMap.FSSAOCap := OSWGeometry.Lerp(Base.SSAOCap, SSAOCap, Factor);
        HDR.FToneMap.FSSAOMultiplier := OSWGeometry.Lerp(Base.SSAOMultiplier, SSAOMultiplier, Factor);
        HDR.FToneMap.FSSAORange := OSWGeometry.Lerp(Base.SSAORange, SSAORange, Factor);
        HDR.FToneMap.FSSAOToneHDRIntMul := OSWGeometry.Lerp(Base.SSAOToneHDRIntMul, SSAOToneHDRIntMul, Factor);
        HDR.FToneMap.FSSAOColor := VectorLerp(Base.SSAOColor, SSAOColor, Factor);
      end;
      HDR.FToneMap.FBright := OSWGeometry.Lerp(Base.ContrastBright, ContrastBright, Factor);
      HDR.FToneMap.FSaturate := OSWGeometry.Lerp(Base.ContrastSaturate, ContrastSaturate, Factor);
      HDR.FToneMap.FContrast := OSWGeometry.Lerp(Base.ContrastContrast, ContrastContrast, Factor);
      HDR.FToneMap.FAvgLumR := OSWGeometry.Lerp(Base.ContrastAvgLumR, ContrastAvgLumR, Factor);
      HDR.FToneMap.FAvgLumG := OSWGeometry.Lerp(Base.ContrastAvgLumG, ContrastAvgLumG, Factor);
      HDR.FToneMap.FAvgLumB := OSWGeometry.Lerp(Base.ContrastAvgLumB, ContrastAvgLumB, Factor);
      HDR.FToneMap.FAfterBlur := OSWGeometry.Lerp(Base.ContrastAfterBlur, ContrastAfterBlur, Factor);
      HDR.FToneMap.FVignetteInner := OSWGeometry.Lerp(Base.ContrastVignetteInner, ContrastVignetteInner, Factor);
      HDR.FToneMap.FVignetteOuter := OSWGeometry.Lerp(Base.ContrastVignetteOuter, ContrastVignetteOuter, Factor);
      HDR.FToneMap.FVignetteAdjust := OSWGeometry.Lerp(Base.ContrastVignetteAdjust, ContrastVignetteAdjust, Factor);
      HDR.SetContrastEnabled(ContrastEnabled);
      HDR.FGauss.FOffset := OSWGeometry.Lerp(Base.BlurOffset, BlurOffset, Factor);
      HDR.BlurPasses := OSWGeometry.Round(OSWGeometry.Lerp(Base.BlurNumPasses, BlurNumPasses, Factor));
      HDR.HDRPasses := OSWGeometry.Round(OSWGeometry.Lerp(Base.HDRNumPasses, HDRNumPasses, Factor));
      HDR.FFilter.FFilterColor := VectorLerp(Base.HDRFilterColor, HDRFilterColor, Factor);
      HDR.FFilter.FFilterStart := OSWGeometry.Lerp(Base.HDRFilterStart, HDRFilterStart, Factor);
      HDR.FFilter.FFilterEnd := OSWGeometry.Lerp(Base.HDRFilterEnd, HDRFilterEnd, Factor);
      HDR.FFilter.FSmoothStart := OSWGeometry.Lerp(Base.HDRSmoothStart, HDRSmoothStart, Factor);
      HDR.FFilter.FSmoothEnd := OSWGeometry.Lerp(Base.HDRSmoothEnd, HDRSmoothEnd, Factor);
      HDR.SetGammaEnabled(GammaEnabled);
      HDR.FToneMap.FGammaFade := OSWGeometry.Lerp(Base.GammaFade, GammaFade, Factor);
      if (GammaTexName <> '') and not Assigned(GammaMaterial) and Assigned(HDR.MaterialLibrary) then
      begin
        GammaMaterial := HDR.MaterialLibrary.LibMaterialByName(GammaTexName);
        if not Assigned(GammaMaterial) then GammaTexName := '';
      end;
      HDR.FToneMap.FGammaTexture := GammaMaterial;
    end;
  end;
end;
{ @end $5D41A4 }

{ @routine $5D4604 TXPHDRItem_SetupHDRSettings }
procedure TXPHDRItem.SetupHDRSettings(HDR: TXPHDR; FromFactor: Single; Other: TXPHDRItem; ToFactor, Transition: Single; IncludeDepth: Boolean);
var
  Base: TXPHDRItem;
  FromEnabled: Boolean;
  FromTMBlurOpacity: Single;
  FromTMHDRIntensity: Single;
  FromTMBrightMax: Single;
  FromFocalLength: Single;
  FromFocalDNear: Single;
  FromFocalDFar: Single;
  FromSSAODepthMul: Single;
  FromSSAODepthTolerance: Single;
  FromSSAOCap: Single;
  FromSSAOMultiplier: Single;
  FromSSAORange: Single;
  FromSSAOToneHDRIntMul: Single;
  FromSSAOColor: TAffineVector;
  FromTMMulColor: TVector;
  FromContrastBright: Single;
  FromContrastSaturate: Single;
  FromContrastContrast: Single;
  FromContrastAvgLumR: Single;
  FromContrastAvgLumG: Single;
  FromContrastAvgLumB: Single;
  FromContrastAfterBlur: Single;
  FromContrastVignetteInner: Single;
  FromContrastVignetteOuter: Single;
  FromContrastVignetteAdjust: Single;
  FromContrastEnabled: Boolean;
  FromBlurOffset: Single;
  FromBlurNumPasses: Integer;
  FromHDRNumPasses: Integer;
  FromHDRFilterColor: TVector;
  FromHDRFilterStart: Single;
  FromHDRFilterEnd: Single;
  FromHDRSmoothStart: Single;
  FromHDRSmoothEnd: Single;
  FromGammaEnabled: Boolean;
  FromGammaFade: Single;
  FromGammaMaterial: TOSWLibMaterial;
  ToEnabled: Boolean;
  ToTMBlurOpacity: Single;
  ToTMHDRIntensity: Single;
  ToTMBrightMax: Single;
  ToFocalLength: Single;
  ToFocalDNear: Single;
  ToFocalDFar: Single;
  ToSSAODepthMul: Single;
  ToSSAODepthTolerance: Single;
  ToSSAOCap: Single;
  ToSSAOMultiplier: Single;
  ToSSAORange: Single;
  ToSSAOToneHDRIntMul: Single;
  ToSSAOColor: TAffineVector;
  ToTMMulColor: TVector;
  ToContrastBright: Single;
  ToContrastSaturate: Single;
  ToContrastContrast: Single;
  ToContrastAvgLumR: Single;
  ToContrastAvgLumG: Single;
  ToContrastAvgLumB: Single;
  ToContrastAfterBlur: Single;
  ToContrastVignetteInner: Single;
  ToContrastVignetteOuter: Single;
  ToContrastVignetteAdjust: Single;
  ToContrastEnabled: Boolean;
  ToBlurOffset: Single;
  ToBlurNumPasses: Integer;
  ToHDRNumPasses: Integer;
  ToHDRFilterColor: TVector;
  ToHDRFilterStart: Single;
  ToHDRFilterEnd: Single;
  ToHDRSmoothStart: Single;
  ToHDRSmoothEnd: Single;
  ToGammaEnabled: Boolean;
  ToGammaFade: Single;
  ToGammaMaterial: TOSWLibMaterial;
begin
  if Assigned(HDR) then
  begin
    if not Assigned(Other) then
      SetupHDRSettings(HDR, FromFactor, IncludeDepth)
    else
    begin
      FromGammaMaterial := nil;
      ToGammaMaterial := nil;
      if TwoSideHDREnabled and Assigned(HDR.Presets) then Base := HDR.Presets.Get(SecondHDRIndex) else Base := nil;
      if Assigned(Base) and (Base <> Self) then
      begin
        FromEnabled := Enabled;
        FromTMBlurOpacity := OSWGeometry.Lerp(Base.TMBlurOpacity, TMBlurOpacity, FromFactor);
        FromTMHDRIntensity := OSWGeometry.Lerp(Base.TMHDRIntensity, TMHDRIntensity, FromFactor);
        FromTMMulColor := VectorLerp(Base.TMMulColor, TMMulColor, FromFactor);
        FromTMBrightMax := OSWGeometry.Lerp(Base.TMBrightMax, TMBrightMax, FromFactor);
        FromFocalLength := OSWGeometry.Lerp(Base.FocalLength, FocalLength, FromFactor);
        FromFocalDNear := OSWGeometry.Lerp(Base.FocalDNear, FocalDNear, FromFactor);
        FromFocalDFar := OSWGeometry.Lerp(Base.FocalDFar, FocalDFar, FromFactor);
        FromSSAODepthMul := OSWGeometry.Lerp(Base.SSAODepthMul, SSAODepthMul, FromFactor);
        FromSSAODepthTolerance := OSWGeometry.Lerp(Base.SSAODepthTolerance, SSAODepthTolerance, FromFactor);
        FromSSAOCap := OSWGeometry.Lerp(Base.SSAOCap, SSAOCap, FromFactor);
        FromSSAOMultiplier := OSWGeometry.Lerp(Base.SSAOMultiplier, SSAOMultiplier, FromFactor);
        FromSSAORange := OSWGeometry.Lerp(Base.SSAORange, SSAORange, FromFactor);
        FromSSAOToneHDRIntMul := OSWGeometry.Lerp(Base.SSAOToneHDRIntMul, SSAOToneHDRIntMul, FromFactor);
        FromSSAOColor := VectorLerp(Base.SSAOColor, SSAOColor, FromFactor);
        FromContrastBright := OSWGeometry.Lerp(Base.ContrastBright, ContrastBright, FromFactor);
        FromContrastSaturate := OSWGeometry.Lerp(Base.ContrastSaturate, ContrastSaturate, FromFactor);
        FromContrastContrast := OSWGeometry.Lerp(Base.ContrastContrast, ContrastContrast, FromFactor);
        FromContrastAvgLumR := OSWGeometry.Lerp(Base.ContrastAvgLumR, ContrastAvgLumR, FromFactor);
        FromContrastAvgLumG := OSWGeometry.Lerp(Base.ContrastAvgLumG, ContrastAvgLumG, FromFactor);
        FromContrastAvgLumB := OSWGeometry.Lerp(Base.ContrastAvgLumB, ContrastAvgLumB, FromFactor);
        FromContrastAfterBlur := OSWGeometry.Lerp(Base.ContrastAfterBlur, ContrastAfterBlur, FromFactor);
        FromContrastVignetteInner := OSWGeometry.Lerp(Base.ContrastVignetteInner, ContrastVignetteInner, FromFactor);
        FromContrastVignetteOuter := OSWGeometry.Lerp(Base.ContrastVignetteOuter, ContrastVignetteOuter, FromFactor);
        FromContrastVignetteAdjust := OSWGeometry.Lerp(Base.ContrastVignetteAdjust, ContrastVignetteAdjust, FromFactor);
        FromContrastEnabled := ContrastEnabled;
        FromBlurOffset := OSWGeometry.Lerp(Base.BlurOffset, BlurOffset, FromFactor);
        FromBlurNumPasses := OSWGeometry.Round(OSWGeometry.Lerp(Base.BlurNumPasses, BlurNumPasses, FromFactor));
        FromHDRNumPasses := OSWGeometry.Round(OSWGeometry.Lerp(Base.HDRNumPasses, HDRNumPasses, FromFactor));
        FromHDRFilterColor := VectorLerp(Base.HDRFilterColor, HDRFilterColor, FromFactor);
        FromHDRFilterStart := OSWGeometry.Lerp(Base.HDRFilterStart, HDRFilterStart, FromFactor);
        FromHDRFilterEnd := OSWGeometry.Lerp(Base.HDRFilterEnd, HDRFilterEnd, FromFactor);
        FromHDRSmoothStart := OSWGeometry.Lerp(Base.HDRSmoothStart, HDRSmoothStart, FromFactor);
        FromHDRSmoothEnd := OSWGeometry.Lerp(Base.HDRSmoothEnd, HDRSmoothEnd, FromFactor);
        FromGammaEnabled := GammaEnabled;
        FromGammaFade := OSWGeometry.Lerp(Base.GammaFade, GammaFade, FromFactor);
        if (GammaTexName <> '') and not Assigned(GammaMaterial) and Assigned(HDR.MaterialLibrary) then
        begin
          GammaMaterial := HDR.MaterialLibrary.LibMaterialByName(GammaTexName);
          if not Assigned(GammaMaterial) then GammaTexName := '';
        end;
        FromGammaMaterial := GammaMaterial;
      end
      else
      begin
        FromEnabled := Enabled;
        FromTMBlurOpacity := TMBlurOpacity;
        FromTMHDRIntensity := TMHDRIntensity;
        FromTMMulColor := TMMulColor;
        FromTMBrightMax := TMBrightMax;
        FromFocalLength := FocalLength;
        FromFocalDNear := FocalDNear;
        FromFocalDFar := FocalDFar;
        FromSSAODepthMul := SSAODepthMul;
        FromSSAODepthTolerance := SSAODepthTolerance;
        FromSSAOCap := SSAOCap;
        FromSSAOMultiplier := SSAOMultiplier;
        FromSSAORange := SSAORange;
        FromSSAOToneHDRIntMul := SSAOToneHDRIntMul;
        FromSSAOColor := SSAOColor;
        FromContrastBright := ContrastBright;
        FromContrastSaturate := ContrastSaturate;
        FromContrastContrast := ContrastContrast;
        FromContrastAvgLumR := ContrastAvgLumR;
        FromContrastAvgLumG := ContrastAvgLumG;
        FromContrastAvgLumB := ContrastAvgLumB;
        FromContrastAfterBlur := ContrastAfterBlur;
        FromContrastVignetteInner := ContrastVignetteInner;
        FromContrastVignetteOuter := ContrastVignetteOuter;
        FromContrastVignetteAdjust := ContrastVignetteAdjust;
        FromContrastEnabled := ContrastEnabled;
        FromBlurOffset := BlurOffset;
        FromBlurNumPasses := BlurNumPasses;
        FromHDRNumPasses := HDRNumPasses;
        FromHDRFilterColor := HDRFilterColor;
        FromHDRFilterStart := HDRFilterStart;
        FromHDRFilterEnd := HDRFilterEnd;
        FromHDRSmoothStart := HDRSmoothStart;
        FromHDRSmoothEnd := HDRSmoothEnd;
        FromGammaEnabled := GammaEnabled;
        FromGammaFade := GammaFade;
        if (GammaTexName <> '') and not Assigned(GammaMaterial) and Assigned(HDR.MaterialLibrary) then
        begin
          GammaMaterial := HDR.MaterialLibrary.LibMaterialByName(GammaTexName);
          if not Assigned(GammaMaterial) then GammaTexName := '';
        end;
        FromGammaMaterial := GammaMaterial;
      end;
      if Other.TwoSideHDREnabled and Assigned(HDR.Presets) then Base := HDR.Presets.Get(Other.SecondHDRIndex) else Base := nil;
      if Assigned(Base) and (Base <> Other) then
      begin
        ToEnabled := Other.Enabled;
        ToTMBlurOpacity := OSWGeometry.Lerp(Base.TMBlurOpacity, Other.TMBlurOpacity, ToFactor);
        ToTMHDRIntensity := OSWGeometry.Lerp(Base.TMHDRIntensity, Other.TMHDRIntensity, ToFactor);
        ToTMMulColor := VectorLerp(Base.TMMulColor, Other.TMMulColor, ToFactor);
        ToTMBrightMax := OSWGeometry.Lerp(Base.TMBrightMax, Other.TMBrightMax, ToFactor);
        ToFocalLength := OSWGeometry.Lerp(Base.FocalLength, Other.FocalLength, ToFactor);
        ToFocalDNear := OSWGeometry.Lerp(Base.FocalDNear, Other.FocalDNear, ToFactor);
        ToFocalDFar := OSWGeometry.Lerp(Base.FocalDFar, Other.FocalDFar, ToFactor);
        ToSSAODepthMul := OSWGeometry.Lerp(Base.SSAODepthMul, Other.SSAODepthMul, ToFactor);
        ToSSAODepthTolerance := OSWGeometry.Lerp(Base.SSAODepthTolerance, Other.SSAODepthTolerance, ToFactor);
        ToSSAOCap := OSWGeometry.Lerp(Base.SSAOCap, Other.SSAOCap, ToFactor);
        ToSSAOMultiplier := OSWGeometry.Lerp(Base.SSAOMultiplier, Other.SSAOMultiplier, ToFactor);
        ToSSAORange := OSWGeometry.Lerp(Base.SSAORange, Other.SSAORange, ToFactor);
        ToSSAOToneHDRIntMul := OSWGeometry.Lerp(Base.SSAOToneHDRIntMul, Other.SSAOToneHDRIntMul, ToFactor);
        ToSSAOColor := VectorLerp(Base.SSAOColor, Other.SSAOColor, ToFactor);
        ToContrastBright := OSWGeometry.Lerp(Base.ContrastBright, Other.ContrastBright, ToFactor);
        ToContrastSaturate := OSWGeometry.Lerp(Base.ContrastSaturate, Other.ContrastSaturate, ToFactor);
        ToContrastContrast := OSWGeometry.Lerp(Base.ContrastContrast, Other.ContrastContrast, ToFactor);
        ToContrastAvgLumR := OSWGeometry.Lerp(Base.ContrastAvgLumR, Other.ContrastAvgLumR, ToFactor);
        ToContrastAvgLumG := OSWGeometry.Lerp(Base.ContrastAvgLumG, Other.ContrastAvgLumG, ToFactor);
        ToContrastAvgLumB := OSWGeometry.Lerp(Base.ContrastAvgLumB, Other.ContrastAvgLumB, ToFactor);
        ToContrastAfterBlur := OSWGeometry.Lerp(Base.ContrastAfterBlur, Other.ContrastAfterBlur, ToFactor);
        ToContrastVignetteInner := OSWGeometry.Lerp(Base.ContrastVignetteInner, Other.ContrastVignetteInner, ToFactor);
        ToContrastVignetteOuter := OSWGeometry.Lerp(Base.ContrastVignetteOuter, Other.ContrastVignetteOuter, ToFactor);
        ToContrastVignetteAdjust := OSWGeometry.Lerp(Base.ContrastVignetteAdjust, Other.ContrastVignetteAdjust, ToFactor);
        ToContrastEnabled := Other.ContrastEnabled;
        ToBlurOffset := OSWGeometry.Lerp(Base.BlurOffset, Other.BlurOffset, ToFactor);
        ToBlurNumPasses := OSWGeometry.Round(OSWGeometry.Lerp(Base.BlurNumPasses, Other.BlurNumPasses, ToFactor));
        ToHDRNumPasses := OSWGeometry.Round(OSWGeometry.Lerp(Base.HDRNumPasses, Other.HDRNumPasses, ToFactor));
        ToHDRFilterColor := VectorLerp(Base.HDRFilterColor, Other.HDRFilterColor, ToFactor);
        ToHDRFilterStart := OSWGeometry.Lerp(Base.HDRFilterStart, Other.HDRFilterStart, ToFactor);
        ToHDRFilterEnd := OSWGeometry.Lerp(Base.HDRFilterEnd, Other.HDRFilterEnd, ToFactor);
        ToHDRSmoothStart := OSWGeometry.Lerp(Base.HDRSmoothStart, Other.HDRSmoothStart, ToFactor);
        ToHDRSmoothEnd := OSWGeometry.Lerp(Base.HDRSmoothEnd, Other.HDRSmoothEnd, ToFactor);
        ToGammaEnabled := Other.GammaEnabled;
        ToGammaFade := OSWGeometry.Lerp(Base.GammaFade, Other.GammaFade, ToFactor);
        if (Other.GammaTexName <> '') and not Assigned(Other.GammaMaterial) and Assigned(HDR.MaterialLibrary) then
        begin
          Other.GammaMaterial := HDR.MaterialLibrary.LibMaterialByName(Other.GammaTexName);
          if not Assigned(Other.GammaMaterial) then Other.GammaTexName := '';
        end;
        ToGammaMaterial := Other.GammaMaterial;
      end
      else
      begin
        ToEnabled := Other.Enabled;
        ToTMBlurOpacity := Other.TMBlurOpacity;
        ToTMHDRIntensity := Other.TMHDRIntensity;
        ToTMMulColor := Other.TMMulColor;
        ToTMBrightMax := Other.TMBrightMax;
        ToFocalLength := Other.FocalLength;
        ToFocalDNear := Other.FocalDNear;
        ToFocalDFar := Other.FocalDFar;
        ToSSAODepthMul := Other.SSAODepthMul;
        ToSSAODepthTolerance := Other.SSAODepthTolerance;
        ToSSAOCap := Other.SSAOCap;
        ToSSAOMultiplier := Other.SSAOMultiplier;
        ToSSAORange := Other.SSAORange;
        ToSSAOToneHDRIntMul := Other.SSAOToneHDRIntMul;
        ToSSAOColor := Other.SSAOColor;
        ToContrastBright := Other.ContrastBright;
        ToContrastSaturate := Other.ContrastSaturate;
        ToContrastContrast := Other.ContrastContrast;
        ToContrastAvgLumR := Other.ContrastAvgLumR;
        ToContrastAvgLumG := Other.ContrastAvgLumG;
        ToContrastAvgLumB := Other.ContrastAvgLumB;
        ToContrastAfterBlur := Other.ContrastAfterBlur;
        ToContrastVignetteInner := Other.ContrastVignetteInner;
        ToContrastVignetteOuter := Other.ContrastVignetteOuter;
        ToContrastVignetteAdjust := Other.ContrastVignetteAdjust;
        ToContrastEnabled := Other.ContrastEnabled;
        ToBlurOffset := Other.BlurOffset;
        ToBlurNumPasses := Other.BlurNumPasses;
        ToHDRNumPasses := Other.HDRNumPasses;
        ToHDRFilterColor := Other.HDRFilterColor;
        ToHDRFilterStart := Other.HDRFilterStart;
        ToHDRFilterEnd := Other.HDRFilterEnd;
        ToHDRSmoothStart := Other.HDRSmoothStart;
        ToHDRSmoothEnd := Other.HDRSmoothEnd;
        ToGammaEnabled := Other.GammaEnabled;
        ToGammaFade := Other.GammaFade;
        if (Other.GammaTexName <> '') and not Assigned(Other.GammaMaterial) and Assigned(HDR.MaterialLibrary) then
        begin
          Other.GammaMaterial := HDR.MaterialLibrary.LibMaterialByName(Other.GammaTexName);
          if not Assigned(Other.GammaMaterial) then Other.GammaTexName := '';
        end;
        ToGammaMaterial := Other.GammaMaterial;
      end;
      HDR.Enabled := OSWGeometry.Round(OSWGeometry.Lerp(Byte(FromEnabled), Byte(ToEnabled), Transition)) = 1;
      HDR.FToneMap.FBlurOpacity := OSWGeometry.Lerp(FromTMBlurOpacity, ToTMBlurOpacity, Transition);
      HDR.FToneMap.FHDRIntensity := OSWGeometry.Lerp(FromTMHDRIntensity, ToTMHDRIntensity, Transition);
      HDR.FToneMap.FMulColor := VectorLerp(FromTMMulColor, ToTMMulColor, Transition);
      HDR.FToneMap.FBrightMax := OSWGeometry.Lerp(FromTMBrightMax, ToTMBrightMax, Transition);
      if IncludeDepth then
      begin
        HDR.FToneMap.FFocalLength := OSWGeometry.Lerp(FromFocalLength, ToFocalLength, Transition);
        HDR.FToneMap.FFocalDNear := OSWGeometry.Lerp(FromFocalDNear, ToFocalDNear, Transition);
        HDR.FToneMap.FFocalDFar := OSWGeometry.Lerp(FromFocalDFar, ToFocalDFar, Transition);
        HDR.FToneMap.FSSAODepthMul := OSWGeometry.Lerp(FromSSAODepthMul, ToSSAODepthMul, Transition);
        HDR.FToneMap.FSSAODepthTolerance := OSWGeometry.Lerp(FromSSAODepthTolerance, ToSSAODepthTolerance, Transition);
        HDR.FToneMap.FSSAOCap := OSWGeometry.Lerp(FromSSAOCap, ToSSAOCap, Transition);
        HDR.FToneMap.FSSAOMultiplier := OSWGeometry.Lerp(FromSSAOMultiplier, ToSSAOMultiplier, Transition);
        HDR.FToneMap.FSSAORange := OSWGeometry.Lerp(FromSSAORange, ToSSAORange, Transition);
        HDR.FToneMap.FSSAOToneHDRIntMul := OSWGeometry.Lerp(FromSSAOToneHDRIntMul, ToSSAOToneHDRIntMul, Transition);
        HDR.FToneMap.FSSAOColor := VectorLerp(FromSSAOColor, ToSSAOColor, Transition);
      end;
      HDR.FToneMap.FBright := OSWGeometry.Lerp(FromContrastBright, ToContrastBright, Transition);
      HDR.FToneMap.FSaturate := OSWGeometry.Lerp(FromContrastSaturate, ToContrastSaturate, Transition);
      HDR.FToneMap.FContrast := OSWGeometry.Lerp(FromContrastContrast, ToContrastContrast, Transition);
      HDR.FToneMap.FAvgLumR := OSWGeometry.Lerp(FromContrastAvgLumR, ToContrastAvgLumR, Transition);
      HDR.FToneMap.FAvgLumG := OSWGeometry.Lerp(FromContrastAvgLumG, ToContrastAvgLumG, Transition);
      HDR.FToneMap.FAvgLumB := OSWGeometry.Lerp(FromContrastAvgLumB, ToContrastAvgLumB, Transition);
      HDR.FToneMap.FAfterBlur := OSWGeometry.Lerp(FromContrastAfterBlur, ToContrastAfterBlur, Transition);
      HDR.FToneMap.FVignetteInner := OSWGeometry.Lerp(FromContrastVignetteInner, ToContrastVignetteInner, Transition);
      HDR.FToneMap.FVignetteOuter := OSWGeometry.Lerp(FromContrastVignetteOuter, ToContrastVignetteOuter, Transition);
      HDR.FToneMap.FVignetteAdjust := OSWGeometry.Lerp(FromContrastVignetteAdjust, ToContrastVignetteAdjust, Transition);
      HDR.SetContrastEnabled(OSWGeometry.Round(OSWGeometry.Lerp(Byte(FromContrastEnabled), Byte(ToContrastEnabled), Transition)) = 1);
      HDR.FGauss.FOffset := OSWGeometry.Lerp(FromBlurOffset, ToBlurOffset, Transition);
      HDR.BlurPasses := OSWGeometry.Round(OSWGeometry.Lerp(FromBlurNumPasses, ToBlurNumPasses, Transition));
      HDR.HDRPasses := OSWGeometry.Round(OSWGeometry.Lerp(FromHDRNumPasses, ToHDRNumPasses, Transition));
      HDR.FFilter.FFilterColor := VectorLerp(FromHDRFilterColor, ToHDRFilterColor, Transition);
      HDR.FFilter.FFilterStart := OSWGeometry.Lerp(FromHDRFilterStart, ToHDRFilterStart, Transition);
      HDR.FFilter.FFilterEnd := OSWGeometry.Lerp(FromHDRFilterEnd, ToHDRFilterEnd, Transition);
      HDR.FFilter.FSmoothStart := OSWGeometry.Lerp(FromHDRSmoothStart, ToHDRSmoothStart, Transition);
      HDR.FFilter.FSmoothEnd := OSWGeometry.Lerp(FromHDRSmoothEnd, ToHDRSmoothEnd, Transition);
      HDR.SetGammaEnabled(OSWGeometry.Round(OSWGeometry.Lerp(Byte(FromGammaEnabled), Byte(ToGammaEnabled), Transition)) = 1);
      if Transition < 0.5 then
      begin
        HDR.FToneMap.FGammaFade := OSWGeometry.Lerp(FromGammaFade, 0, Transition * 2);
        HDR.FToneMap.FGammaTexture := FromGammaMaterial;
      end
      else
      begin
        HDR.FToneMap.FGammaFade := OSWGeometry.Lerp(0, ToGammaFade, (Transition - 0.5) * 2);
        HDR.FToneMap.FGammaTexture := ToGammaMaterial;
      end;
    end;
  end;
end;
{ @end $5D4604 }

{ @routine $5D56E8 TXPHDRItem_SetupLightSettings }
procedure TXPHDRItem.SetupLightSettings(Preview: TXLightShader);
begin

end;
{ @end $5D56E8 }

{ @routine $5D56EC TXPHDRItem_SetGammaTexName }
procedure TXPHDRItem.SetGammaTexName(const Value: AnsiString);
begin
  GammaTexName := Value;
  GammaMaterial := nil;
end;
{ @end $5D56EC }

{ @routine $5D570C TXPHDRItem_FromParserStruct }
procedure TXPHDRItem.FromParserStruct(Node: TOSWParserStruct);
begin
  if Assigned(Node) then
  begin
    Name := Node.ReadAsString('Name', 'HDRDefName');
    Enabled := Node.ReadAsBoolean('Enabled', True);
    BlurOffset := Node.ReadAsSingle('BlurOffset', 1 / 256);
    BlurNumPasses := Node.ReadAsInteger('BlurNumPasses', 5);
    HDRNumPasses := Node.ReadAsInteger('HDRNumPasses', 5);
    ContrastBright := Node.ReadAsSingle('ContrastBright', 1);
    ContrastSaturate := Node.ReadAsSingle('ContrastSaturate', 1);
    ContrastContrast := Node.ReadAsSingle('ContrastContrast', 1);
    ContrastAvgLumR := Node.ReadAsSingle('ContrastAvgLumR', 0.5);
    ContrastAvgLumG := Node.ReadAsSingle('ContrastAvgLumG', 0.5);
    ContrastAvgLumB := Node.ReadAsSingle('ContrastAvgLumB', 0.5);
    ContrastAfterBlur := Node.ReadAsSingle('ContrastAfterBlur', 0);
    ContrastVignetteInner := Node.ReadAsSingle('ContrastVignetteInner', 2);
    ContrastVignetteOuter := Node.ReadAsSingle('ContrastVignetteOuter', 2);
    ContrastVignetteAdjust := Node.ReadAsSingle('ContrastVignetteAdjust', 1);
    TMBlurOpacity := Node.ReadAsSingle('TMBlurOpacity', 0.4);
    TMHDRIntensity := Node.ReadAsSingle('TMHDRIntencity', 0.7);
    TMMulColor := Node.ReadAsVector('TMMulColor', XYZWHmgVector, 4);
    TMBrightMax := Node.ReadAsSingle('TMBrightMax', 0.7);
    DOFEnable := Node.ReadAsBoolean('DOFEnable', False);
    FocalLength := Node.ReadAsSingle('FocalLength', 128);
    FocalDNear := Node.ReadAsSingle('FocalDNear', 256);
    FocalDFar := Node.ReadAsSingle('FocalDFar', 256);
    SSAOEnable := Node.ReadAsBoolean('SSAOEnable', False);
    SSAODepthMul := Node.ReadAsSingle('SSAODepthMul', 0.25);
    SSAODepthTolerance := Node.ReadAsSingle('SSAODepthTolerance', 0);
    SSAOCap := Node.ReadAsSingle('SSAOCap', 1);
    SSAOMultiplier := Node.ReadAsSingle('SSAOMultiplier', 500);
    SSAORange := Node.ReadAsSingle('SSAORange', 20);
    SSAOToneHDRIntMul := Node.ReadAsSingle('SSAOToneHDRIntMul', 1.2);
    SSAOColor := Node.ReadAsAffineVector('SSAOColor', cDefSSAOColor, 3);
    FXAAEnable := Node.ReadAsBoolean('FXAAEnable', False);
    HDRFilterColor := Node.ReadAsVector('HDRFilterColor', VectorMake(0.125, 0, 1, 1), 4);
    HDRFilterStart := Node.ReadAsSingle('HDRFilterStart', 0);
    HDRFilterEnd := Node.ReadAsSingle('HDRFilterEnd', 1);
    HDRSmoothStart := Node.ReadAsSingle('HDRSmoothStart', 0.5);
    HDRSmoothEnd := Node.ReadAsSingle('HDRSmoothEnd', 1);
    ContrastEnabled := Node.ReadAsBoolean('ContrastEnabled', False);
    TwoSideHDREnabled := Node.ReadAsBoolean('TwoSideHDREnabled', False);
    SecondHDRIndex := Node.ReadAsInteger('SecondHDRIndex', -1);
    GammaEnabled := Node.ReadAsBoolean('GammaEnabled', False);
    GammaFade := Node.ReadAsSingle('GammaFade', 1);
    SetGammaTexName(Node.ReadAsString('GammaTexName', ''));
  end;
end;
{ @end $5D570C }

procedure TXPHDRItem.ToParserStruct(Node: TOSWParserStruct);
begin
  if Assigned(Node) then
  begin
    Node.WriteAsString('Name', Name);
    Node.WriteAsBoolean('Enabled', Enabled);
    Node.WriteAsSingle('BlurOffset', BlurOffset);
    Node.WriteAsInteger('BlurNumPasses', BlurNumPasses);
    Node.WriteAsInteger('HDRNumPasses', HDRNumPasses);
    Node.WriteAsSingle('ContrastBright', ContrastBright);
    Node.WriteAsSingle('ContrastSaturate', ContrastSaturate);
    Node.WriteAsSingle('ContrastContrast', ContrastContrast);
    Node.WriteAsSingle('ContrastAvgLumR', ContrastAvgLumR);
    Node.WriteAsSingle('ContrastAvgLumG', ContrastAvgLumG);
    Node.WriteAsSingle('ContrastAvgLumB', ContrastAvgLumB);
    Node.WriteAsSingle('ContrastAfterBlur', ContrastAfterBlur);
    Node.WriteAsSingle('ContrastVignetteInner', ContrastVignetteInner);
    Node.WriteAsSingle('ContrastVignetteOuter', ContrastVignetteOuter);
    Node.WriteAsSingle('ContrastVignetteAdjust', ContrastVignetteAdjust);
    Node.WriteAsSingle('TMBlurOpacity', TMBlurOpacity);
    Node.WriteAsSingle('TMHDRIntencity', TMHDRIntensity);
    Node.WriteAsVector('TMMulColor', TMMulColor, 4);
    Node.WriteAsSingle('TMBrightMax', TMBrightMax);
    Node.WriteAsBoolean('DOFEnable', DOFEnable);
    Node.WriteAsSingle('FocalLength', FocalLength);
    Node.WriteAsSingle('FocalDNear', FocalDNear);
    Node.WriteAsSingle('FocalDFar', FocalDFar);
    Node.WriteAsBoolean('SSAOEnable', SSAOEnable);
    Node.WriteAsSingle('SSAODepthMul', SSAODepthMul);
    Node.WriteAsSingle('SSAODepthTolerance', SSAODepthTolerance);
    Node.WriteAsSingle('SSAOCap', SSAOCap);
    Node.WriteAsSingle('SSAOMultiplier', SSAOMultiplier);
    Node.WriteAsSingle('SSAORange', SSAORange);
    Node.WriteAsSingle('SSAOToneHDRIntMul', SSAOToneHDRIntMul);
    Node.WriteAsAffineVector('SSAOColor', SSAOColor, 3);
    Node.WriteAsBoolean('FXAAEnable', FXAAEnable);
    Node.WriteAsVector('HDRFilterColor', HDRFilterColor, 4);
    Node.WriteAsSingle('HDRFilterStart', HDRFilterStart);
    Node.WriteAsSingle('HDRFilterEnd', HDRFilterEnd);
    Node.WriteAsSingle('HDRSmoothStart', HDRSmoothStart);
    Node.WriteAsSingle('HDRSmoothEnd', HDRSmoothEnd);
    Node.WriteAsBoolean('ContrastEnabled', ContrastEnabled);
    Node.WriteAsBoolean('TwoSideHDREnabled', TwoSideHDREnabled);
    Node.WriteAsInteger('SecondHDRIndex', SecondHDRIndex);
    Node.WriteAsBoolean('GammaEnabled', GammaEnabled);
    Node.WriteAsSingle('GammaFade', GammaFade);
    Node.WriteAsString('GammaTexName', GammaTexName);
  end;
end;

{ @routine $5D5F58 TXPHDRCollection_Create }
constructor TXPHDRCollection.Create;
begin
  Items := TPersistentObjectList.Create;
  CurrentIndex := -1;
  LightPatterns := nil;
end;
{ @end $5D5F58 }

{ @routine $5D5FA0 TXPHDRCollection_Destroy }
destructor TXPHDRCollection.Destroy;
begin
  Clear;
  Items.Free;
  inherited Destroy;
end;
{ @end $5D5FA0 }

{ @routine $5D5FD4 TXPHDRCollection_SetHDR }
procedure TXPHDRCollection.SetHDR(Value: TXPHDR);
var
  Item: TXPHDRItem;
begin
  FHDR := Value;
  Item := Get(CurrentIndex);
  if Assigned(Item) and Assigned(HDR) then Item.SetupHDRSettings(HDR, True);
end;
{ @end $5D5FD4 }

{ @routine $5D5FFC TXPHDRCollection_SetLightShader }
procedure TXPHDRCollection.SetLightShader(Value: TXLightShader);
var
  Item: TXPHDRItem;
begin
  FLightShader := Value;
  Item := Get(CurrentIndex);
  if Assigned(Item) then
  begin
    if Assigned(LightShader) then Item.SetupLightSettings(LightShader);
  end;
end;
{ @end $5D5FFC }

{ @routine $5D6020 TXPHDRCollection_Add }
function TXPHDRCollection.Add: TXPHDRItem;
begin
  Result := TXPHDRItem.Create;
  Items.Add(Result);
end;
{ @end $5D6020 }

{ @routine $5D6044 TXPHDRCollection_Clear }
procedure TXPHDRCollection.Clear;
begin
  Items.Clean;
end;
{ @end $5D6044 }

function TXPHDRCollection.Count: Integer;
begin
  Result := Items.Count;
end;

procedure TXPHDRCollection.Delete(Index: Integer);
begin
  if Assigned(Get(Index)) then
  begin
    Get(Index).Free;
    Items.Delete(Index);
    if CurrentIndex = Index then
    begin
      CurrentIndex := -1;
      ResetShaders;
    end;
  end;
end;

function TXPHDRCollection.Get(const Name: AnsiString): TXPHDRItem;
begin
  Result := Get(IndexOf(Name));
end;

procedure TXPHDRCollection.ResetShaders;
begin
  SetCurrentHDRIndex(CurrentIndex);
end;

{ @routine $5D6050 TXPHDRCollection_UpdateShaders }
procedure TXPHDRCollection.UpdateShaders(Factor: Single; IncludeDepth: Boolean);
var
  Item, Other: TXPHDRItem;
begin
  Item := Get(CurrentIndex);
  if Assigned(Item) and Assigned(HDR) then
  begin
    if Assigned(LightPatterns) and (LightPatterns.GetBlendToPattern <> nil) then
      Other := Get(LightPatterns.GetBlendToPattern.HDRIndex)
    else Other := nil;
    if Assigned(Other) then Item.SetupHDRSettings(HDR, Factor, Other, Factor, LightPatterns.BlendFactor, IncludeDepth)
    else Item.SetupHDRSettings(HDR, Factor, IncludeDepth);
  end;
end;
{ @end $5D6050 }

{ @routine $5D60D4 TXPHDRCollection_UpdateDepthOfField }
procedure TXPHDRCollection.UpdateDepthOfField(AFocalLength, AFocalDNear, AFocalDFar: Single);
var
  Item, Secondary, Other: TXPHDRItem;
begin
  if Assigned(HDR) then
  begin
    HDR.FToneMap.FFocalLength := AFocalLength;
    HDR.FToneMap.FFocalDNear := AFocalDNear;
    HDR.FToneMap.FFocalDFar := AFocalDFar;
    Item := Get(CurrentIndex);
    if Assigned(Item) then
    begin
      Item.FocalLength := AFocalLength;
      Item.FocalDNear := AFocalDNear;
      Item.FocalDFar := AFocalDFar;
      Secondary := Get(Item.SecondHDRIndex);
      if Assigned(Secondary) then
      begin
        Secondary.FocalLength := AFocalLength;
        Secondary.FocalDNear := AFocalDNear;
        Secondary.FocalDFar := AFocalDFar;
      end;
    end;
    if Assigned(LightPatterns) and (LightPatterns.GetBlendToPattern <> nil) then
      Other := Get(LightPatterns.GetBlendToPattern.HDRIndex)
    else Other := nil;
    if Assigned(Other) then
    begin
      Other.FocalLength := AFocalLength;
      Other.FocalDNear := AFocalDNear;
      Other.FocalDFar := AFocalDFar;
    end;
  end;
end;
{ @end $5D60D4 }

{ @routine $5D618C TXPHDRCollection_Get }
function TXPHDRCollection.Get(Index: Integer): TXPHDRItem;
begin
  if (Index >= 0) and (Index < Items.Count) then Result := TXPHDRItem(Items[Index])
  else Result := nil;
end;
{ @end $5D618C }

function TXPHDRCollection.GetIndexed(Index: Integer): TXPHDRItem;
begin
  Result := Get(Index);
end;

function TXPHDRCollection.IndexOf(Item: TXPHDRItem): Integer;
begin
  Result := Items.IndexOf(Item);
end;

function TXPHDRCollection.IndexOf(const Name: AnsiString): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to Count - 1 do
    if SameText(Name, TXPHDRItem(Items.Get(I)).Name) then
    begin
      Result := I;
      Break;
    end;
end;

function TXPHDRCollection.Insert(Index: Integer): TXPHDRItem;
begin
  Result := TXPHDRItem.Create;
  Items.Insert(Index, Result);
end;

function TXPHDRCollection.Remove(Item: TXPHDRItem): Integer;
begin
  Result := Items.RemoveAndFree(Item);
end;

{ @routine $5D61B0 TXPHDRCollection_SetCurrentHDRIndex }
procedure TXPHDRCollection.SetCurrentHDRIndex(Index: Integer);
var
  Item: TXPHDRItem;
begin
  Item := Get(Index);
  if Assigned(Item) then
  begin
    if Assigned(LightShader) then Item.SetupLightSettings(LightShader);
    if Assigned(HDR) then Item.SetupHDRSettings(HDR, True);
    CurrentIndex := Index;
  end
  else
  begin
    if Assigned(HDR) then HDR.Enabled := False;
    CurrentIndex := -1;
  end;
end;
{ @end $5D61B0 }

{ @routine $5D6200 TXPHDRCollection_LoadFromFile }
procedure TXPHDRCollection.LoadFromFile(const FileName: AnsiString);
var
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
  I: Integer;
begin
  Parser := TOSWParserEx.Create;
  try
    Parser.LoadFromFile(FileName);
    if Parser.GetCount > 0 then
    begin
      Node := Parser.GetSection(0);
      Node := Node.GetChild('Items');
      if Assigned(Node) then
        for I := 0 to Node.GetCount - 1 do
          Add.FromParserStruct(Node.GetChildByIndex(I));
      SetCurrentHDRIndex(Parser.GetSection(0).ReadAsInteger('CurrentHDRIndex', 0));
    end;
  finally
    Parser.Free;
  end;
end;
{ @end $5D6200 }

procedure TXPHDRCollection.SaveToFile(const FileName: AnsiString);
var
  Parser: TOSWParserEx;
  Section: TOSWParserStruct;
  I: Integer;
begin
  Parser := TOSWParserEx.Create;
  try
    Section := Parser.AddSection(nil, '', '', '');
    Section.WriteAsInteger('CurrentHDRIndex', CurrentIndex);
    Section := Section.AddChild('Items');
    for I := 0 to Count - 1 do
      GetIndexed(I).ToParserStruct(Section.AddChild('*'));
    Parser.SaveToFile(FileName);
  finally
    Parser.Free;
  end;
end;

{ @routine $5D62D0 TXPHDRCollection_SaveToBinStream }
procedure TXPHDRCollection.SaveToBinStream(Stream: TStream);
begin
  if Assigned(Stream) then Stream.Write(CurrentIndex, SizeOf(CurrentIndex));
end;
{ @end $5D62D0 }

{ @routine $5D62E8 TXPHDRCollection_LoadFromBinStream }
procedure TXPHDRCollection.LoadFromBinStream(Stream: TStream);
var
  Index: Integer;
begin
  if Assigned(Stream) then
  begin
    Stream.Read(Index, SizeOf(Index));
    SetCurrentHDRIndex(Index);
  end;
end;
{ @end $5D62E8 }

// @unit-initialization $5D633C
// @unit-finalization $5D630C
initialization
finalization
end.
