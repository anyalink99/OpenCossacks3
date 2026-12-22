unit XShadowMap;
{$I oc3.inc}

{ Shadow map of the terrain renderer: depth texture (and an optional colour texture / frame buffer object), the light
  projection fitted to the visible ground (perspective trapezoid warp) and the shadowed render passes of the horizon,
  terrain, group-data, highlight and space-partition objects.
  Ported from this repository's decomp/ recovery and the disassembly of the game binary (0x81B72C..0x81EC57). }

interface

uses Classes, OSWMisc, OSWVectorTypes, OSWGeometry, OSWScene, OSWTexture, OSWContext, XMath, XViewFrustum, XLightShader;

type
  TXShadowMap = class(TOSWBaseSceneObject)
  public
    FEnabled: Boolean; { A0 }
    FDepthTexture: TOSWTextureHandle; { A4 }
    FColorTexture: TOSWTextureHandle; { A8 }
    FUseColorTexture: Boolean; { AC }
    FFramebuffer: TOSWFBOHandle; { B0 }
    FViewportWidth: Integer; { B4 }
    FViewportHeight: Integer; { B8 }
    FField0773: Boolean; { BC  BlendingShadow }
    FRenderingShadow: Boolean; { BD  GL_ARB_shadow_ambient }
    FField0221: Boolean; { BE  GL_ARB_depth_texture }
    FField0772: Boolean; { BF  GL_ARB_shadow }
    FField0514: Boolean; { C0  GL_ARB_multitexture }
    FFramebufferSupported: Boolean; { C1  GL_EXT_framebuffer_object }
    FField0856: Integer; { C4  GL_MAX_TEXTURE_UNITS_ARB }
    FSupported: Boolean; { C8 }
    FPolygonOffsetScale: Single; { CC }
    FPolygonOffsetBias: Single; { D0 }
    FMinShadowedHeight: Single; { D4 }
    FAvShadowedHeight: Single; { D8 }
    FMaxShadowedHeight: Single; { DC }
    FBlendingDiffuse: TOSWColor; { E0 }
    FLightPosition: TOSWCoordinates; { E4 }
    FLightTarget: TOSWCoordinates; { E8 }
    FLightUp: TOSWCoordinates; { EC }
    FLightDepth: Single; { F0 }
    FProjection: TMatrix; { F4 }
    FModelView: TMatrix; { 134 }
    FFrustum: TXViewFrustum; { 174 }
    FSpaceMinHeight: Single; { 178 }
    FSpaceMaxHeight: Single; { 17C }
    FCriticalAltitude: Single; { 180 }
    FCorrectAltitude: Single; { 184 }
    FAddHeight: Single; { 188 }
    FReallocateDepthTextureHandleNeeded: Boolean; { 18C }
    FLightShader: TXLightShader; { 190 }
    FHorizonRender: TOSWBaseSceneObject; { 194 }
    FTerrain: TOSWBaseSceneObject; { 198 }
    FGroupDataViewer: TOSWBaseSceneObject; { 19C }
    FHighlightRender: TOSWBaseSceneObject; { 1A0 }
    FSpacePartition: TOSWBaseSceneObject; { 1A4 }
    FSpaceHeightScale: Single; { 1A8 }
    FTime: Single; { 1AC }
  private
    function LightShaderActive: Boolean; inline;
  public
    constructor Create(AOwner: TComponent); override;                                   { 0x81B72C }
    destructor Destroy; override;                                                       { 0x81B858 }
    procedure Sub_00890850(const ProgressTime: TProgressTimes); override;               { 0x81BE68 DoProgress }
    procedure Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override; { 0x81B97C DoRender }
    procedure Sub_004CBFB4(FirstChildIndex, LastChildIndex: Integer; var rci: TRenderContextInfo); override; { 0x81BE60 }
    procedure SetBlendingDiffuse(Value: TOSWColor);                                     { 0x81B8CC }
    function GetBlendingShadow: Boolean;                                                { 0x81B8DC }
    procedure SetLightPosition(Value: TOSWCoordinates);                                 { 0x81B8F0 }
    procedure SetLightTarget(Value: TOSWCoordinates);                                   { 0x81B8FC }
    procedure SetLightUp(Value: TOSWCoordinates);                                       { 0x81B908 }
    function GetFrustumMaxWidth: Integer;                                               { 0x81B914 }
    procedure SetFrustumMaxWidth(Value: Integer);                                       { 0x81B924 }
    function GetFrustumMaxHeight: Integer;                                              { 0x81B930 }
    procedure SetFrustumMaxHeight(Value: Integer);                                      { 0x81B940 }
    function GetFrustumZOffset: Single;                                                 { 0x81B94C }
    procedure SetFrustumZOffset(Value: Single);                                         { 0x81B964 }
    procedure Sub_0081BE78;                                                             { check the GL support }
    procedure Sub_0081BF4C;                                                             { defaults }
    function GetShadowed: Boolean;                                                      { 0x81C014 }
    function Sub_0081C030: Boolean;                                                     { supported (checked once) }
    procedure Sub_0081C04C;                                                             { allocate the textures }
    procedure Sub_0081C3AC;                                                             { release the textures }
    procedure SetDepthTextureWidth(Value: Integer);                                     { 0x81C438 }
    procedure SetDepthTextureHeight(Value: Integer);                                    { 0x81C4A8 }
    procedure Sub_0081C518(W, H: Integer);                                              { set the texture size }
    function Sub_0081C5D8(Value: Integer): Integer;                                     { power of two }
    procedure Sub_0081C638(const Src: TXQuadrangle; const M: TMatrix; var Dst: TXQuadrangle); { project a quadrangle }
    procedure Sub_0081C6C0(const PA, PB, PC, PD: TVector; var Res: TMatrix);            { trapezoid matrix }
    procedure Sub_0081D2FC(const V: TXQuadrangle; var Y, X: Single);                   { scale the ortho box }
    procedure Sub_0081D88C(var rci: TRenderContextInfo);                                { set up the light matrices }
    procedure Sub_0081E3FC(var rci: TRenderContextInfo);                                { restore the matrices }
    procedure Sub_0081E438(var rci: TRenderContextInfo);                                { render the depth pass }
    procedure Sub_0081E7EC(var rci: TRenderContextInfo);                                { bind the shadow texture }
    procedure Sub_0081E9CC(var rci: TRenderContextInfo);                                { unbind the shadow texture }
    function GetDepthUnit: Integer;                                                     { 0x81EA4C }
    function GetDepthHandle: Integer;                                                   { 0x81EA54 }
    function GetDepthTarget: Integer;                                                   { 0x81EA68 }
    function GetShadowMapResolution: Integer;                                           { 0x81EA70 }
    procedure SetShadowMapResolution(Value: Integer);                                   { 0x81EA78 }
    procedure Sub_0081EAA8(var rci: TRenderContextInfo; var A, B: Byte; var C: Integer; var D, E: Byte); { suspend }
    procedure Sub_0081EBA4(var rci: TRenderContextInfo; A, B: Byte; C: Integer; D, E: Byte); { resume }
  published
    property Shadowed: Boolean read GetShadowed write FEnabled;
    property DepthTexture: TOSWTextureHandle read FDepthTexture;
    property DepthUnit: Integer read GetDepthUnit;
    property DepthHandle: Integer read GetDepthHandle;
    property DepthTarget: Integer read GetDepthTarget;
    property DepthTextureWidth: Integer read FViewportWidth write SetDepthTextureWidth;
    property DepthTextureHeight: Integer read FViewportHeight write SetDepthTextureHeight;
    property BlendingShadow: Boolean read GetBlendingShadow write FField0773;
    property BlendingDiffuse: TOSWColor read FBlendingDiffuse write SetBlendingDiffuse;
    property ARBShadowAmbient: Boolean read FRenderingShadow;
    property EXTFrameBufferObject: Boolean read FFramebufferSupported;
    property PolygonOffsetScale: Single read FPolygonOffsetScale write FPolygonOffsetScale;
    property PolygonOffsetBias: Single read FPolygonOffsetBias write FPolygonOffsetBias;
    property MinShadowedHeight: Single read FMinShadowedHeight write FMinShadowedHeight;
    property AvShadowedHeight: Single read FAvShadowedHeight write FAvShadowedHeight;
    property MaxShadowedHeight: Single read FMaxShadowedHeight write FMaxShadowedHeight;
    property LightPosition: TOSWCoordinates read FLightPosition write SetLightPosition;
    property LightTarget: TOSWCoordinates read FLightTarget write SetLightTarget;
    property LightUp: TOSWCoordinates read FLightUp write SetLightUp;
    property LightDepth: Single read FLightDepth write FLightDepth;
    property FrustumMaxWidth: Integer read GetFrustumMaxWidth write SetFrustumMaxWidth;
    property FrustumMaxHeight: Integer read GetFrustumMaxHeight write SetFrustumMaxHeight;
    property FrustumZOffset: Single read GetFrustumZOffset write SetFrustumZOffset;
    property SpaceMinHeight: Single read FSpaceMinHeight write FSpaceMinHeight;
    property SpaceMaxHeight: Single read FSpaceMaxHeight write FSpaceMaxHeight;
    property CriticalAltitude: Single read FCriticalAltitude write FCriticalAltitude;
    property CorrectAltitude: Single read FCorrectAltitude write FCorrectAltitude;
    property AddHeight: Single read FAddHeight write FAddHeight;
    property ReallocateDepthTextureHandleNeeded: Boolean read FReallocateDepthTextureHandleNeeded write FReallocateDepthTextureHandleNeeded;
    property ShadowMapResolution: Integer read GetShadowMapResolution write SetShadowMapResolution;
    property LightShader: TXLightShader read FLightShader;
    property Frustum: TXViewFrustum read FFrustum;
    property HorizonRender: TOSWBaseSceneObject read FHorizonRender write FHorizonRender;
    property Terrain: TOSWBaseSceneObject read FTerrain write FTerrain;
    property GroupDataViewer: TOSWBaseSceneObject read FGroupDataViewer write FGroupDataViewer;
    property HighlightRender: TOSWBaseSceneObject read FHighlightRender write FHighlightRender;
    property SpacePartition: TOSWBaseSceneObject read FSpacePartition write FSpacePartition;
    property SpaceHeightScale: Single read FSpaceHeightScale write FSpaceHeightScale;
  end;

implementation

uses OSWOpenGL, OSWState, XTerrain, XHeightField;

const
  GL_TEXTURE0 = $84C0;
  GL_TEXTURE3 = $84C3;
  GL_TEX2D = $0DE1;

{ the condition the original tests before every light-shader step: LightShader.Enabled and GLSL support }
function TXShadowMap.LightShaderActive: Boolean;
begin
  Result := FLightShader.FEnabled and FLightShader.GetGLSLSupport;
end;

{ 0x81B72C }
constructor TXShadowMap.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  PByte(@FObjectStyle)^ := $09;                                   { [osDirectDraw, osNoVisibilityCulling] }
  FLightPosition := TOSWCoordinates.Create(nil, NullHmgPoint, TOSWCoordinatesStyle(0));
  FLightTarget := TOSWCoordinates.Create(nil, NullHmgPoint, TOSWCoordinatesStyle(0));
  FLightUp := TOSWCoordinates.Create(nil, YHmgVector, TOSWCoordinatesStyle(1));
  FBlendingDiffuse := TOSWColor.Create(nil);
  FBlendingDiffuse.Sub_004E9A58(clrDimGray);
  FFrustum := TXViewFrustum.Create;
  FMinShadowedHeight := 0;
  FAvShadowedHeight := 0;
  FMaxShadowedHeight := 0;
  PCardinal(@FCriticalAltitude)^ := $3D8F5C29;                     { 0.07 }
  PCardinal(@FCorrectAltitude)^ := $3D8F5C29;                      { 0.07 }
  FAddHeight := 3;
  FLightShader := TXLightShader.Create(Self);
  FTerrain := nil;
  Sub_0081BF4C;
end;

{ 0x81B858 }
destructor TXShadowMap.Destroy;
begin
  Sub_0081C3AC;
  FBlendingDiffuse.Free;
  FLightPosition.Free;
  FLightTarget.Free;
  FLightUp.Free;
  FFrustum.Destroy;
  FLightShader.Destroy;
  inherited Destroy;
end;

{ 0x81B8CC }
procedure TXShadowMap.SetBlendingDiffuse(Value: TOSWColor);
begin
  FBlendingDiffuse.Sub_004E9A90(Value.FColor);
end;

{ 0x81B8DC }
function TXShadowMap.GetBlendingShadow: Boolean;
begin
  if FRenderingShadow then
    Result := FField0773
  else
    Result := False;
end;

{ 0x81B8F0 }
procedure TXShadowMap.SetLightPosition(Value: TOSWCoordinates);
begin
  FLightPosition.Assign(Value);
end;

{ 0x81B8FC }
procedure TXShadowMap.SetLightTarget(Value: TOSWCoordinates);
begin
  FLightTarget.Assign(Value);
end;

{ 0x81B908 }
procedure TXShadowMap.SetLightUp(Value: TOSWCoordinates);
begin
  FLightUp.Assign(Value);
end;

{ 0x81B914 }
function TXShadowMap.GetFrustumMaxWidth: Integer;
begin
  Result := FFrustum.FViewportWidth;
end;

{ 0x81B924 }
procedure TXShadowMap.SetFrustumMaxWidth(Value: Integer);
begin
  FFrustum.Sub_0082ABC8(Value);
end;

{ 0x81B930 }
function TXShadowMap.GetFrustumMaxHeight: Integer;
begin
  Result := FFrustum.FViewportHeight;
end;

{ 0x81B940 }
procedure TXShadowMap.SetFrustumMaxHeight(Value: Integer);
begin
  FFrustum.Sub_0082ABD4(Value);
end;

{ 0x81B94C }
function TXShadowMap.GetFrustumZOffset: Single;
begin
  Result := FFrustum.FField0780;
end;

{ 0x81B964 }
procedure TXShadowMap.SetFrustumZOffset(Value: Single);
begin
  FFrustum.FField0780 := Value;
end;

{ 0x81B97C DoRender }
procedure TXShadowMap.Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean);
var
  Env: TXCustomShaderEnv;
begin
  if (GetShadowed and ARenderSelf) and (FRenderingShadow or LightShaderActive) then
  begin
    if LightShaderActive then
    begin
      Env := FLightShader.FCondition;
      PSingle(@Env.F70)^ := FTime;
      Env.FFlag66 := True;
      Env.F78 := FViewportWidth;
      Env.FColor := FBlendingDiffuse.FColor;
    end;
    Sub_0081E438(rci);
    rci.GLStates.Sub_0088F7BC;
    FHorizonRender.Sub_004CBF58(rci, True, True);
    Sub_0081E7EC(rci);
    if LightShaderActive then
    begin
      FLightShader.SetShaderTarget(Byte(0));
      rci.GLStates.Sub_0088F1B8(FLightShader, rci, Self);
    end;
    FTerrain.Sub_004CBF58(rci, True, True);
    if LightShaderActive then
      rci.GLStates.Sub_0088F244(FLightShader, rci);
    glActiveTextureARB(GL_TEXTURE3);
    glDisable(GL_TEX2D);
    glActiveTextureARB(GL_TEXTURE0);
    FGroupDataViewer.Sub_004CBF58(rci, True, False);
    FHighlightRender.Sub_004CBF58(rci, True, False);
    glActiveTextureARB(GL_TEXTURE3);
    glEnable(GL_TEX2D);
    glActiveTextureARB(GL_TEXTURE0);
    if LightShaderActive then
    begin
      FLightShader.SetShaderTarget(Byte(1));
      rci.GLStates.Sub_0088F1B8(FLightShader, rci, Self);
    end;
    FSpacePartition.Sub_004CBF58(rci, True, True);
    if LightShaderActive then
      rci.GLStates.Sub_0088F244(FLightShader, rci);
    if TXTerrain(FTerrain).FCC.Sub_00818708 then
    begin
      if LightShaderActive then
      begin
        if TXTerrain(FTerrain).FCC.Flag181 then
          FLightShader.SetShaderTarget(Byte(3))
        else
          FLightShader.SetShaderTarget(Byte(2));
        rci.GLStates.Sub_0088F1B8(FLightShader, rci, Self);
      end;
      TXTerrain(FTerrain).Sub_00811468(rci);
      if LightShaderActive then
        rci.GLStates.Sub_0088F244(FLightShader, rci);
    end;
    Sub_0081E9CC(rci);
  end
  else
  begin
    if LightShaderActive then
    begin
      Env := FLightShader.FCondition;
      PSingle(@Env.F70)^ := FTime;
      Env.FFlag66 := False;
      Env.F78 := FViewportWidth;
      Env.FColor := FBlendingDiffuse.FColor;
    end;
    rci.GLStates.Sub_0088F7BC;
    FHorizonRender.Sub_004CBF58(rci, True, True);
    if LightShaderActive then
    begin
      FLightShader.SetShaderTarget(Byte(0));
      rci.GLStates.Sub_0088F1B8(FLightShader, rci, Self);
    end;
    FTerrain.Sub_004CBF58(rci, True, True);
    if LightShaderActive then
      rci.GLStates.Sub_0088F244(FLightShader, rci);
    FGroupDataViewer.Sub_004CBF58(rci, True, False);
    FHighlightRender.Sub_004CBF58(rci, True, False);
    if LightShaderActive then
    begin
      FLightShader.SetShaderTarget(Byte(1));
      rci.GLStates.Sub_0088F1B8(FLightShader, rci, Self);
    end;
    FSpacePartition.Sub_004CBF58(rci, True, True);
    if LightShaderActive then
      rci.GLStates.Sub_0088F244(FLightShader, rci);
    if TXTerrain(FTerrain).FCC.Sub_00818708 then
    begin
      if LightShaderActive then
      begin
        if TXTerrain(FTerrain).FCC.Flag181 then
          FLightShader.SetShaderTarget(Byte(3))
        else
          FLightShader.SetShaderTarget(Byte(2));
        rci.GLStates.Sub_0088F1B8(FLightShader, rci, Self);
      end;
      TXTerrain(FTerrain).Sub_00811468(rci);
      if LightShaderActive then
        rci.GLStates.Sub_0088F244(FLightShader, rci);
    end;
  end;
end;

{ 0x81BE60: the children are not rendered }
procedure TXShadowMap.Sub_004CBFB4(FirstChildIndex, LastChildIndex: Integer; var rci: TRenderContextInfo);
begin
end;

{ 0x81BE68 DoProgress }
procedure TXShadowMap.Sub_00890850(const ProgressTime: TProgressTimes);
begin
  FTime := ProgressTime.newTime;
  inherited Sub_00890850(ProgressTime);
end;

{ 0x81BE78 }
procedure TXShadowMap.Sub_0081BE78;
begin
  FSupported := True;
  FField0221 := GL_ARB_depth_texture;
  FField0772 := GL_ARB_shadow;
  FRenderingShadow := GL_ARB_shadow_ambient;
  FField0514 := GL_ARB_multitexture;
  FFramebufferSupported := GL_EXT_framebuffer_object;
  if not FField0514 then
    FSupported := False;
  if not Assigned(glActiveTextureARB) then
    FSupported := False;
  if not FField0221 then
    FSupported := False;
  if not FField0772 then
    FSupported := False;
  glGetIntegerv($84E2, @FField0856);                               { GL_MAX_TEXTURE_UNITS_ARB }
  if FField0856 < 2 then
    FSupported := False;
  if FSupported and FFramebufferSupported and (Ord(Sub_004B004C) = 1) then
    FUseColorTexture := True;
end;

{ 0x81BF4C }
procedure TXShadowMap.Sub_0081BF4C;
begin
  FEnabled := False;
  FViewportWidth := 1024;
  FViewportHeight := 1024;
  FSupported := False;
  FField0773 := False;
  FRenderingShadow := False;
  FField0221 := False;
  FField0772 := False;
  FField0514 := False;
  FFramebufferSupported := False;
  FDepthTexture := nil;
  FFramebuffer := nil;
  FPolygonOffsetScale := 10;
  FPolygonOffsetBias := 2;
  FLightDepth := 100;
  SetFrustumMaxWidth(10);
  SetFrustumMaxHeight(10);
  SetFrustumZOffset(0);
  FReallocateDepthTextureHandleNeeded := True;
  FSpaceHeightScale := 1;
  FTime := 0;
  FColorTexture := nil;
  FUseColorTexture := False;
end;

{ 0x81C014 }
function TXShadowMap.GetShadowed: Boolean;
begin
  if Sub_0081C030 then
    Result := FEnabled
  else
    Result := False;
end;

{ 0x81C030 }
function TXShadowMap.Sub_0081C030: Boolean;
begin
  if not FSupported then
    Sub_0081BE78;
  Result := FSupported;
end;

{ 0x81C04C }
procedure TXShadowMap.Sub_0081C04C;
var
  Border: TVector;
begin
  if FSupported then
  begin
    if FDepthTexture = nil then
      FDepthTexture := TOSWTextureHandle.Create;
    glActiveTextureARB(GL_TEXTURE3);
    if FDepthTexture.Handle <> 0 then
      FDepthTexture.Sub_004C0710;
    FDepthTexture.Sub_004C06C0;
    glBindTexture(GL_TEX2D, FDepthTexture.Handle);
    glTexImage2D(GL_TEX2D, 0, $1902, FViewportWidth, FViewportHeight, 0, $1902, $1401, nil); { GL_DEPTH_COMPONENT }
    glTexParameteri(GL_TEX2D, $2800, $2601);                       { MAG_FILTER, LINEAR }
    glTexParameteri(GL_TEX2D, $2801, $2601);                       { MIN_FILTER, LINEAR }
    glTexParameteri(GL_TEX2D, $2802, $812D);                       { WRAP_S, CLAMP_TO_BORDER }
    glTexParameteri(GL_TEX2D, $2803, $812D);                       { WRAP_T, CLAMP_TO_BORDER }
    Sub_004A225C(Border, 1, 1, 1, 0);
    glTexParameterfv(GL_TEX2D, $1004, @Border);                    { BORDER_COLOR }
    glTexEnvi($2300, $2200, $2100);                                { TEXTURE_ENV_MODE, MODULATE }
    glTexParameteri(GL_TEX2D, $884B, $1909);                       { DEPTH_TEXTURE_MODE, LUMINANCE }
    glTexParameteri(GL_TEX2D, $884C, $884E);                       { COMPARE_MODE, COMPARE_R_TO_TEXTURE }
    glTexParameteri(GL_TEX2D, $884D, $0203);                       { COMPARE_FUNC, LEQUAL }
    if FRenderingShadow then
      glTexParameterf(GL_TEX2D, $80BF,                             { TEXTURE_COMPARE_FAIL_VALUE_ARB }
        (FBlendingDiffuse.FColor[0] + FBlendingDiffuse.FColor[1] + FBlendingDiffuse.FColor[2]) / 3);
    glEnable($0C60);
    glEnable($0C61);
    glEnable($0C62);
    glEnable($0C63);
    glTexGeni($2000, $2500, $2400);
    glTexGeni($2001, $2500, $2400);
    glTexGeni($2002, $2500, $2400);
    glTexGeni($2003, $2500, $2400);
    glMatrixMode($1702);
    glLoadIdentity;
    glMatrixMode($1700);
    glDisable(GL_TEX2D);
    glDisable($0C60);
    glDisable($0C61);
    glDisable($0C62);
    glDisable($0C63);
    if FUseColorTexture then
    begin
      if FColorTexture = nil then
        FColorTexture := TOSWTextureHandle.Create;
      if FColorTexture.Handle <> 0 then
        FColorTexture.Sub_004C0710;
      FColorTexture.Sub_004C06C0;
      glBindTexture(GL_TEX2D, FColorTexture.Handle);
      glTexParameteri(GL_TEX2D, $2800, $2601);
      glTexParameteri(GL_TEX2D, $2801, $2601);
      glTexParameteri(GL_TEX2D, $2802, $812D);
      glTexParameteri(GL_TEX2D, $2803, $812D);
      glTexParameteri(GL_TEX2D, $8191, 0);                         { GENERATE_MIPMAP }
      glTexImage2D(GL_TEX2D, 0, $1907, FViewportWidth, FViewportHeight, 0, $1907, $1401, nil); { GL_RGB }
    end;
    glActiveTextureARB(GL_TEXTURE0);
    FReallocateDepthTextureHandleNeeded := False;
  end;
end;

{ 0x81C3AC }
procedure TXShadowMap.Sub_0081C3AC;
begin
  if FDepthTexture <> nil then
  begin
    if FDepthTexture.Handle <> 0 then
      FDepthTexture.Sub_004C0710;
    FDepthTexture.Destroy;
    FDepthTexture := nil;
  end;
  if FColorTexture <> nil then
  begin
    if FColorTexture.Handle <> 0 then
      FColorTexture.Sub_004C0710;
    FColorTexture.Destroy;
    FColorTexture := nil;
  end;
  if FFramebuffer <> nil then
  begin
    if FFramebuffer.Handle <> 0 then
      FFramebuffer.Sub_004C0710;
    FFramebuffer.Destroy;
    FFramebuffer := nil;
  end;
  FReallocateDepthTextureHandleNeeded := True;
end;

{ 0x81C438 }
procedure TXShadowMap.SetDepthTextureWidth(Value: Integer);
begin
  if Value <> FViewportWidth then
    if Sub_004A69D8(Ln(Value) / Ln(2.0)) = 0 then
    begin
      FViewportWidth := Value;
      FReallocateDepthTextureHandleNeeded := True;
    end;
end;

{ 0x81C4A8 }
procedure TXShadowMap.SetDepthTextureHeight(Value: Integer);
begin
  if Value <> FViewportHeight then
    if Sub_004A69D8(Ln(Value) / Ln(2.0)) = 0 then
    begin
      FViewportHeight := Value;
      FReallocateDepthTextureHandleNeeded := True;
    end;
end;

{ 0x81C518 }
procedure TXShadowMap.Sub_0081C518(W, H: Integer);
begin
  if (W <> FViewportWidth) or (H <> FViewportHeight) then
    if Sub_004A69D8(Ln(W) / Ln(2.0)) = 0 then
      if Sub_004A69D8(Ln(H) / Ln(2.0)) = 0 then
      begin
        FViewportWidth := W;
        FViewportHeight := H;
        FReallocateDepthTextureHandleNeeded := True;
      end;
end;

{ 0x81C5D8 }
function TXShadowMap.Sub_0081C5D8(Value: Integer): Integer;
var
  E: Single;
begin
  E := Ln(Value) / Ln(2.0);
  Result := Sub_004A6A5C(Sub_004A648C(2, Sub_004A698C(E)));
end;

{ 0x81C638 }
procedure TXShadowMap.Sub_0081C638(const Src: TXQuadrangle; const M: TMatrix; var Dst: TXQuadrangle);
var
  V: array[0..3] of TVector;
  I: Integer;
begin
  for I := 0 to 3 do
  begin
    Sub_004A227C(V[I], Src[I], 0);
    V[I][3] := 1;
    V[I] := Sub_004A4814(V[I], M);
    Sub_004A35F4(V[I], 1 / V[I][3]);
    Sub_004A21A0(Dst[I], V[I]);
  end;
end;

{ 0x81C6C0: matrix that maps the trapezoid PA..PD (light space) onto the unit square }
procedure TXShadowMap.Sub_0081C6C0(const PA, PB, PC, PD: TVector; var Res: TMatrix);
var
  V18, V28, V38, V48, V58, V68, V78, T: TVector;
  MB8, MF8, M138, M178, M1B8, M1F8, M238, M278: TMatrix;
  I: Integer;
begin
  V18 := Sub_004A2888(PC, PD, 0.5, 0.5);
  Sub_004A225C(M1B8[0], 1, 0, 0, 0);
  Sub_004A225C(M1B8[1], 0, 1, 0, 0);
  Sub_004A225C(M1B8[2], 0, 0, 1, 0);
  Sub_004A225C(M1B8[3], -V18[0], -V18[1], 0, 1);
  V48 := Sub_004A4814(PA, M1B8);
  V58 := Sub_004A4814(PB, M1B8);
  V68 := Sub_004A4814(PC, M1B8);
  V78 := Sub_004A4814(PD, M1B8);
  V18 := Sub_004A257C(V68, V78);
  T := Sub_004A257C(V68, V78);
  Sub_004A35F4(V18, 1 / Sub_004A3224(T));
  Sub_004A225C(M1F8[0], V18[0], V18[1], 0, 0);
  Sub_004A225C(M1F8[1], V18[1], -V18[0], 0, 0);
  Sub_004A225C(M1F8[2], 0, 0, 1, 0);
  Sub_004A225C(M1F8[3], 0, 0, 0, 1);
  V48 := Sub_004A4814(V48, M1F8);
  V58 := Sub_004A4814(V58, M1F8);
  V68 := Sub_004A4814(V68, M1F8);
  V78 := Sub_004A4814(V78, M1F8);
  if Sub_0050E24C(V38[0], V38[1], V48[0], V48[1], V78[0], V78[1], V58[0], V58[1], V68[0], V68[1]) then
  begin
    V38[3] := 1;
    V18 := V38;
    Sub_004A225C(M238[0], 1, 0, 0, 0);
    Sub_004A225C(M238[1], 0, 1, 0, 0);
    Sub_004A225C(M238[2], 0, 0, 1, 0);
    Sub_004A225C(M238[3], -V18[0], -V18[1], 0, 1);
    V48 := Sub_004A4814(V48, M238);
    V58 := Sub_004A4814(V58, M238);
    V68 := Sub_004A4814(V68, M238);
    V78 := Sub_004A4814(V78, M238);
    V38 := Sub_004A238C(V68, V78);
    V18 := Sub_004A36CC(V38, 0.5);
    Sub_004A225C(M278[0], 1, 0, 0, 0);
    Sub_004A225C(M278[1], -V18[0] / V18[1], 1, 0, 0);
    Sub_004A225C(M278[2], 0, 0, 1, 0);
    Sub_004A225C(M278[3], 0, 0, 0, 1);
    V48 := Sub_004A4814(V48, M278);
    V58 := Sub_004A4814(V58, M278);
    V68 := Sub_004A4814(V68, M278);
    V78 := Sub_004A4814(V78, M278);
    V18 := V68;
    Sub_004A225C(MB8[0], 1 / V18[0], 0, 0, 0);
    Sub_004A225C(MB8[1], 0, 1 / V18[1], 0, 0);
    Sub_004A225C(MB8[2], 0, 0, 1, 0);
    Sub_004A225C(MB8[3], 0, 0, 0, 1);
    V48 := Sub_004A4814(V48, MB8);
    V58 := Sub_004A4814(V58, MB8);
    V68 := Sub_004A4814(V68, MB8);
    V78 := Sub_004A4814(V78, MB8);
    Sub_004A225C(MF8[0], 1, 0, 0, 0);
    Sub_004A225C(MF8[1], 0, 1, 0, 1);
    Sub_004A225C(MF8[2], 0, 0, 1, 0);
    Sub_004A225C(MF8[3], 0, 1, 0, 0);
    V48 := Sub_004A4814(V48, MF8);
    V58 := Sub_004A4814(V58, MF8);
    V68 := Sub_004A4814(V68, MF8);
    V78 := Sub_004A4814(V78, MF8);
    V28 := V68;
    V18 := V48;
    Sub_004A225C(M138[0], 1, 0, 0, 0);
    Sub_004A225C(M138[1], 0, 1, 0, 0);
    Sub_004A225C(M138[2], 0, 0, 1, 0);
    Sub_004A225C(M138[3], 0, -(V18[1] / V18[3] + V28[1] / V28[3]) / 2, 0, 1);
    V48 := Sub_004A4814(V48, M138);
    V58 := Sub_004A4814(V58, M138);
    V68 := Sub_004A4814(V68, M138);
    V78 := Sub_004A4814(V78, M138);
    for I := 0 to 3 do
      V48[I] := V48[I] / V48[3];
    for I := 0 to 3 do
      V58[I] := V58[I] / V58[3];
    for I := 0 to 3 do
      V68[I] := V68[I] / V68[3];
    for I := 0 to 3 do
      V78[I] := V78[I] / V78[3];
    V18 := V48;
    Sub_004A225C(M178[0], 1, 0, 0, 0);
    Sub_004A225C(M178[1], 0, -V18[3] / V18[1], 0, 0);
    Sub_004A225C(M178[2], 0, 0, 1, 0);
    Sub_004A225C(M178[3], 0, 0, 0, 1);
    V48 := Sub_004A4814(V48, M178);
    V58 := Sub_004A4814(V58, M178);
    V68 := Sub_004A4814(V68, M178);
    V78 := Sub_004A4814(V78, M178);
    Res := Sub_004A405C(M1B8, M1F8);
    Res := Sub_004A405C(Res, M238);
    Res := Sub_004A405C(Res, M278);
    Res := Sub_004A405C(Res, MB8);
    Res := Sub_004A405C(Res, MF8);
    Res := Sub_004A405C(Res, M138);
    Res := Sub_004A405C(Res, M178);
  end
  else
  begin
    V18[0] := (V48[0] + V58[0]) / 2;
    V18[1] := (V58[1] + V68[1]) / 2;
    Sub_004A225C(M238[0], 1, 0, 0, 0);
    Sub_004A225C(M238[1], 0, 1, 0, 0);
    Sub_004A225C(M238[2], 0, 0, 1, 0);
    Sub_004A225C(M238[3], -V18[0], -V18[1], 0, 1);
    V48 := Sub_004A4814(V48, M238);
    V58 := Sub_004A4814(V58, M238);
    V68 := Sub_004A4814(V68, M238);
    V78 := Sub_004A4814(V78, M238);
    V18[0] := 1 / Abs(V48[0]);
    V18[1] := 1 / Abs(V48[1]);
    Sub_004A225C(M278[0], V18[0], 0, 0, 0);
    Sub_004A225C(M278[1], 0, V18[1], 0, 0);
    Sub_004A225C(M278[2], 0, 0, 1, 0);
    Sub_004A225C(M278[3], 0, 0, 0, 1);
    V48 := Sub_004A4814(V48, M278);
    V58 := Sub_004A4814(V58, M278);
    V68 := Sub_004A4814(V68, M278);
    V78 := Sub_004A4814(V78, M278);
    Res := Sub_004A405C(M1B8, M1F8);
    Res := Sub_004A405C(Res, M238);
    Res := Sub_004A405C(Res, M278);
  end;
end;

{ 0x81D2FC: scales the half extents (Y: x extent, X: z extent) by the largest |x| / |z| of the quadrangle }
procedure TXShadowMap.Sub_0081D2FC(const V: TXQuadrangle; var Y, X: Single);
var
  MaxX, MinX, MaxZ, MinZ, SX, SZ: Single;
  I: Integer;
begin
  PCardinal(@MaxX)^ := $FF7FC99E;                                  { -3.4E38 }
  PCardinal(@MinX)^ := $7F7FC99E;                                  { 3.4E38 }
  PCardinal(@MaxZ)^ := $FF7FC99E;
  PCardinal(@MinZ)^ := $7F7FC99E;
  for I := 0 to 3 do
  begin
    MaxX := Sub_004A6BEC(MaxX, V[I][0]);
    MaxZ := Sub_004A6BEC(MaxZ, V[I][2]);
    MinX := Sub_004A6B7C(MinX, V[I][0]);
    MinZ := Sub_004A6B7C(MinZ, V[I][2]);
  end;
  MaxX := Sub_004A6C14(Abs(MaxX), Abs(MinX));
  MaxZ := Sub_004A6C14(Abs(MaxZ), Abs(MinZ));
  SX := MaxX;
  SZ := MaxZ;
  if SZ > cXMathEpsilon then
    X := X * SZ;
  if SX > cXMathEpsilon then
    Y := Y * SX;
end;

{ 0x81D88C (nested 0x81D3FC) }
procedure TXShadowMap.Sub_0081D88C(var rci: TRenderContextInfo);
var
  A30, A60, A90, AC0, AF0, A120, A158, A18C, A214, A244, A274, L2A4: TXQuadrangle;
  L124, L128, L190, L194, L198, L19C, L1A0, L1A4, L1A8, L1AC, L1B0, L1B4, L3BC: Single;
  L1C0, L1CC, L1D8, L1E4, T1, T2: TAffineVector;
  A2E4: array[0..3] of TVector;
  M324: TMatrix;
  L334, L344, L354, V364: TVector;
  I: Integer;

  { 0x81D3FC: the shadowed ground quadrangle in light space }
  function Sub_0081D3FC: TXQuadrangle;
  var
    U1, U2: TAffineVector;
    Tmp: TXQuadrangle;
  begin
    U1 := Sub_004A2504(A120[0], A120[1]);
    U2 := Sub_004A2504(AF0[0], AF0[1]);
    L124 := Sub_004A3528(U2, U1);
    U1 := Sub_004A2504(AF0[2], AF0[3]);
    U2 := Sub_004A2504(AF0[0], AF0[1]);
    L128 := Sub_004A3528(U2, U1);
    if (Abs(L124) > 0.9999) and (Abs(L128) > 0.99999) then
    begin
      if Sub_004A31FC(A158[0]) > cXMathEpsilon then
      begin
        Sub_0081C638(A158, FModelView, Tmp);
        A30 := Tmp;
        Sub_0081C638(A30, FProjection, Tmp);
        A30 := Tmp;
      end;
      if Sub_004A31FC(A18C[0]) > cXMathEpsilon then
      begin
        Sub_0081C638(A18C, FModelView, Tmp);
        A60 := Tmp;
        Sub_0081C638(A60, FProjection, Tmp);
        A60 := Tmp;
      end;
      if Sub_004A31FC(A120[0]) > cXMathEpsilon then
      begin
        Sub_0081C638(A120, FModelView, Tmp);
        A90 := Tmp;
        Sub_0081C638(A90, FProjection, Tmp);
        A90 := Tmp;
      end;
      if Sub_004A31FC(AF0[0]) > cXMathEpsilon then
      begin
        Sub_0081C638(AF0, FModelView, Tmp);
        AC0 := Tmp;
        Sub_0081C638(AC0, FProjection, Tmp);
        AC0 := Tmp;
      end;
    end;
    Sub_0050FED0(A30);
    Sub_0050FED0(A60);
    Sub_0050FED0(A90);
    Sub_0050FED0(AC0);
    Sub_0050EA00(A30[0], A30[1], A30[2], A30[3]);
    Sub_0050F0BC(A60, A30);
    Sub_0050F524(A60, A30);
    Sub_0050F0BC(A90, A30);
    Sub_0050F524(A90, A30);
    Sub_0050F0BC(AC0, A30);
    Sub_0050F524(AC0, A30);
    if Sub_004A31FC(A60[0]) > cXMathEpsilon then
      Sub_00829FC0(A30, A60, Result)
    else
      Result := A30;
    if (L190 - L194) * (L198 - L194) < 0 then
    begin
      Sub_00829FC0(Result, A90, Tmp);
      Result := Tmp;
    end;
    if (L190 - L19C) * (L198 - L19C) < 0 then
    begin
      Sub_00829FC0(Result, AC0, Tmp);
      Result := Tmp;
    end;
  end;

begin
  { PORT: A90/AC0 are not initialised by the original (stack contents); zeroed here }
  FillChar(A90, SizeOf(A90), 0);
  FillChar(AC0, SizeOf(AC0), 0);
  for I := 0 to 3 do
  begin
    A30[I] := NullVector;
    A60[I] := NullVector;
  end;
  FFrustum.Sub_0082AC38(FProjection, FModelView);
  Move(FFrustum.FField0183[0], A244, SizeOf(A244));
  Move(FFrustum.FField0183[4], A274, SizeOf(A274));
  M324 := IdentityHmgMatrix;
  L198 := FSpaceMinHeight;
  FFrustum.FField0780 := L198;
  FFrustum.Sub_0082B4F4(A158);
  for I := 0 to 3 do
    if Sub_004A31FC(A158[I]) > cXMathEpsilon then
      A158[I][1] := L198;
  L194 := FFrustum.Sub_0082B850 - 0.1;
  FFrustum.FField0780 := L194;
  FFrustum.Sub_0082B4F4(A120);
  for I := 0 to 3 do
    if Sub_004A31FC(A120[I]) > cXMathEpsilon then
      A120[I][1] := L194;
  L190 := (FSpaceMaxHeight - FSpaceMinHeight) * FSpaceHeightScale + FSpaceMinHeight + FAddHeight;
  FFrustum.FField0780 := L190;
  FFrustum.Sub_0082B4F4(A18C);
  for I := 0 to 3 do
    if Sub_004A31FC(A18C[I]) > cXMathEpsilon then
      A18C[I][1] := L190;
  V364 := FScene.FCurrentGLCamera.Sub_004CD2F4;
  if V364[1] < 0 then
    L19C := A244[0][1] - cXMathEpsilon
  else
    L19C := A244[1][1] - cXMathEpsilon;
  FFrustum.FField0780 := L19C;
  FFrustum.Sub_0082B4F4(AF0);
  for I := 0 to 3 do
    if Sub_004A31FC(AF0[I]) > cXMathEpsilon then
      AF0[I][1] := L19C;
  Sub_0050EA00(A158[0], A158[1], A158[2], A158[3]);
  Sub_0050F0BC(A18C, A158);
  Sub_0050F524(A18C, A158);
  Sub_0050F0BC(A120, A158);
  Sub_0050F524(A120, A158);
  Sub_0050F0BC(AF0, A158);
  Sub_0050F524(AF0, A158);

  glViewport(0, 0, FViewportWidth, FViewportHeight);
  glMatrixMode($1701);
  glPushMatrix;
  glLoadIdentity;
  glMatrixMode($1700);
  glPushMatrix;
  glLoadIdentity;
  V364 := Sub_004A257C(FLightPosition.FCoords, FLightTarget.FCoords);
  Sub_004A21A0(L1C0, V364);
  Sub_00828914(L1C0, A244, A274, FLightDepth, L1CC, L1D8, L1E4, L1A0, L1A4);
  glMatrixMode($1701);
  glLoadIdentity;
  glOrtho(-L1A0, L1A0, -L1A4, L1A4, 0, FLightDepth);
  glGetFloatv($0BA7, @FProjection);
  glMatrixMode($1700);
  glLoadIdentity;
  gluLookAt(L1CC[0], L1CC[1], L1CC[2], L1D8[0], L1D8[1], L1D8[2], L1E4[0], L1E4[1], L1E4[2]);
  glGetFloatv($0BA6, @FModelView);
  L2A4 := Sub_0081D3FC;
  Sub_0081D2FC(L2A4, L1A0, L1A4);
  glMatrixMode($1701);
  glLoadIdentity;
  glOrtho(-L1A0, L1A0, -L1A4, L1A4, 0, FLightDepth);
  glGetFloatv($0BA7, @FProjection);
  glMatrixMode($1700);
  glLoadIdentity;
  gluLookAt(L1CC[0], L1CC[1], L1CC[2], L1D8[0], L1D8[1], L1D8[2], L1E4[0], L1E4[1], L1E4[2]);
  glGetFloatv($0BA6, @FModelView);
  L2A4 := Sub_0081D3FC;
  Sub_0050EA00(L2A4[0], L2A4[1], L2A4[2], L2A4[3]);
  Sub_0050FED0(L2A4);
  T1 := Sub_004A368C(Sub_004A2504(L2A4[2], L2A4[3]), 1000);
  T2 := Sub_004A368C(Sub_004A2504(L2A4[0], L2A4[1]), 1000);
  L124 := Sub_004A3528(T2, T1);
  A214 := L2A4;
  for I := 0 to 3 do
  begin
    Sub_004A227C(A2E4[I], A214[I], 0);
    PCardinal(@A2E4[I][2])^ := $BECCCCCD;                          { -0.4 }
    A2E4[I][3] := 1;
  end;
  L1B0 := Sub_004A3224(Sub_004A257C(A2E4[0], A2E4[1]));
  L1B4 := Sub_004A3224(Sub_004A257C(A2E4[2], A2E4[3]));
  T1 := Sub_004A2504(A214[2], A214[3]);
  L1A8 := Sub_004A59E8(A214[0], A214[2], T1);
  if L1A8 / (L1B0 / L1B4) < FCriticalAltitude then
  begin
    L1AC := FCriticalAltitude * L1B0 / L1A8;
    Sub_004A229C(L334, Sub_004A2888(A2E4[2], A2E4[3], 0.5, 0.5));
    Sub_004A229C(L344, Sub_004A257C(A2E4[2], L334));
    Sub_004A229C(L354, Sub_004A257C(A2E4[3], L334));
    Sub_004A3418(L344);
    Sub_004A35F4(L344, L1AC / 2);
    Sub_004A3418(L354);
    Sub_004A35F4(L354, L1AC / 2);
    Sub_004A229C(A2E4[2], Sub_004A238C(L334, L344));
    Sub_004A229C(A2E4[3], Sub_004A238C(L334, L354));
  end;
  T1 := Sub_004A2504(A214[2], A214[3]);
  T2 := Sub_004A2504(A214[0], A214[1]);
  L124 := Sub_004A3528(T2, T1);
  { the original also computes |len(A214[0]-A214[3]) - len(A214[2]-A214[1])| and discards it }
  if Sub_004A31FC(A214[0]) > cXMathEpsilon then
  begin
    L3BC := Sub_004A31FC(Sub_004A2504(A214[0], A214[1]));
    if L3BC - Sub_004A31FC(Sub_004A2504(A214[2], A214[3])) > -1E-5 then
      Sub_0081C6C0(A2E4[0], A2E4[1], A2E4[2], A2E4[3], M324);
  end;
  glMatrixMode($1701);
  glLoadIdentity;
  glMultMatrixf(@M324);
  glOrtho(-L1A0, L1A0, -L1A4, L1A4, 0, FLightDepth);
  glGetFloatv($0BA7, @FProjection);
  glMatrixMode($1700);
end;

{ 0x81E3FC }
procedure TXShadowMap.Sub_0081E3FC(var rci: TRenderContextInfo);
begin
  glViewport(0, 0, rci.viewPortSize.cx, rci.viewPortSize.cy);
  glMatrixMode($1700);
  glPopMatrix;
  glMatrixMode($1701);
  glPopMatrix;
  glMatrixMode($1700);
end;

{ 0x81E438 }
procedure TXShadowMap.Sub_0081E438(var rci: TRenderContextInfo);
var
  Buffers: array[0..1] of Cardinal;
  OldIgnore, S4, S8, S26: Boolean;
  OldFactor, OldUnits: Single;
  W, H: Integer;
begin
  glGetFloatv($0BA7, @FProjection);
  glGetFloatv($0BA6, @FModelView);
  if FFramebufferSupported then
  begin
    Sub_0081C518(FViewportWidth, FViewportHeight);
    if FReallocateDepthTextureHandleNeeded or (FDepthTexture = nil) or (FDepthTexture.Handle = 0) or
      (FFramebuffer = nil) or (FFramebuffer.Handle = 0) then
    begin
      Sub_0081C3AC;
      Sub_0081C04C;
    end;
    if FFramebuffer = nil then
      FFramebuffer := TOSWFBOHandle.Create;
    if FUseColorTexture then
    begin
      if FFramebuffer.Handle = 0 then
        FFramebuffer.Sub_004C1A40(GL_TEX2D, FDepthTexture.Handle, FColorTexture.Handle, FViewportWidth,
          FViewportHeight, FFramebuffer.DepthBuffer);
      rci.GLStates.Sub_0088F2D0(FFramebuffer);
      Buffers[0] := $8CE0;                                         { COLOR_ATTACHMENT0 }
      Buffers[1] := $8D00;                                         { DEPTH_ATTACHMENT }
      FFramebuffer.Sub_004C15A4(2, @Buffers[0]);
    end
    else
    begin
      if FFramebuffer.Handle = 0 then
        FFramebuffer.Sub_004C18C0(GL_TEX2D, FDepthTexture.Handle, FViewportWidth, FViewportHeight,
          FFramebuffer.DepthBuffer, True);
      rci.GLStates.Sub_0088F2D0(FFramebuffer);
    end;
  end
  else
  begin
    H := Sub_0081C5D8(rci.viewPortSize.cy);
    W := Sub_0081C5D8(rci.viewPortSize.cx);
    Sub_0081C518(W, H);
    if FReallocateDepthTextureHandleNeeded or (FDepthTexture = nil) or (FDepthTexture.Handle = 0) then
    begin
      Sub_0081C3AC;
      Sub_0081C04C;
    end;
  end;
  Sub_0081D88C(rci);
  S4 := TOSWState(4) in rci.GLStates.States;
  S8 := TOSWState(8) in rci.GLStates.States;
  OldFactor := rci.GLStates.PolygonOffsetFactor;
  OldUnits := rci.GLStates.PolygonOffsetUnits;
  S26 := TOSWState(26) in rci.GLStates.States;
  rci.GLStates.Sub_0088EFE8(Byte(4));
  rci.GLStates.Sub_0088EFE8(Byte(8));
  rci.GLStates.Sub_0088FC48(FPolygonOffsetScale, FPolygonOffsetBias);
  rci.GLStates.Sub_0088EF90(Byte($1A));
  glColorMask(False, False, False, False);
  if FFramebufferSupported then
    glClear($100);
  OldIgnore := rci.ignoreMaterials;
  rci.ignoreMaterials := True;
  FSpacePartition.Sub_004CBF58(rci, True, True);
  if LightShaderActive then
  begin
    FLightShader.SetShaderTarget(Byte(2));
    rci.GLStates.Sub_0088F1B8(FLightShader, rci, Self);
  end;
  FTerrain.Sub_004CBF58(rci, True, True);
  if LightShaderActive then
    rci.GLStates.Sub_0088F244(FLightShader, rci);
  rci.ignoreMaterials := OldIgnore;
  if not FFramebufferSupported then
  begin
    glActiveTextureARB(GL_TEXTURE3);
    glBindTexture(GL_TEX2D, FDepthTexture.Handle);
    glCopyTexSubImage2D(GL_TEX2D, 0, 0, 0, 0, 0, FViewportWidth, FViewportHeight);
  end;
  glColorMask(True, True, True, True);
  rci.GLStates.Sub_0088F0E0(Byte($1A), S26);
  rci.GLStates.Sub_0088FC48(OldFactor, OldUnits);
  rci.GLStates.Sub_0088F0E0(Byte(8), S8);
  rci.GLStates.Sub_0088F0E0(Byte(4), S4);
  Sub_0081E3FC(rci);
  if FFramebufferSupported then
    rci.GLStates.Sub_0088F318(FFramebuffer)
  else
    glClear($100);
end;

{ 0x81E7EC }
procedure TXShadowMap.Sub_0081E7EC(var rci: TRenderContextInfo);
begin
  glActiveTextureARB(GL_TEXTURE3);
  glEnable(GL_TEX2D);
  rci.GLStates.Sub_0088F8A8(3, GL_TEX2D, FDepthTexture.Handle);
  glTexGenfv($2000, $2502, @XHmgVector);                           { EYE_PLANE }
  glTexGenfv($2001, $2502, @YHmgVector);
  glTexGenfv($2002, $2502, @ZHmgVector);
  glTexGenfv($2003, $2502, @WHmgVector);
  glTexGeni($2000, $2500, $2400);                                  { EYE_LINEAR }
  glTexGeni($2001, $2500, $2400);
  glTexGeni($2002, $2500, $2400);
  glTexGeni($2003, $2500, $2400);
  glEnable($0C60);
  glEnable($0C61);
  glEnable($0C62);
  glEnable($0C63);
  glMatrixMode($1702);
  glPushMatrix;
  glLoadIdentity;
  glTranslatef(0.5, 0.5, 0.5);
  glScalef(0.5, 0.5, 0.5);
  glMultMatrixf(@FProjection);
  glMultMatrixf(@FModelView);
  glMatrixMode($1700);
  if GetBlendingShadow and FRenderingShadow then
    glTexParameterf(GL_TEX2D, $80BF,
      (FBlendingDiffuse.FColor[0] + FBlendingDiffuse.FColor[1] + FBlendingDiffuse.FColor[2]) / 3)
  else if (not GetBlendingShadow) and FRenderingShadow then
    glTexParameterf(GL_TEX2D, $80BF, 0);
  glActiveTextureARB(GL_TEXTURE0);
end;

{ 0x81E9CC }
procedure TXShadowMap.Sub_0081E9CC(var rci: TRenderContextInfo);
begin
  glActiveTextureARB(GL_TEXTURE3);
  glDisable(GL_TEX2D);
  glDisable($0C60);
  glDisable($0C61);
  glDisable($0C62);
  glDisable($0C63);
  rci.GLStates.Sub_0088F8A8(3, GL_TEX2D, 0);
  glMatrixMode($1702);
  glPopMatrix;
  glMatrixMode($1700);
  glActiveTextureARB(GL_TEXTURE0);
end;

{ 0x81EA4C }
function TXShadowMap.GetDepthUnit: Integer;
begin
  Result := 3;
end;

{ 0x81EA54 }
function TXShadowMap.GetDepthHandle: Integer;
begin
  if FDepthTexture <> nil then
    Result := FDepthTexture.Handle
  else
    Result := 0;
end;

{ 0x81EA68 }
function TXShadowMap.GetDepthTarget: Integer;
begin
  Result := GL_TEX2D;
end;

{ 0x81EA70 }
function TXShadowMap.GetShadowMapResolution: Integer;
begin
  Result := FViewportWidth;
end;

{ 0x81EA78 }
procedure TXShadowMap.SetShadowMapResolution(Value: Integer);
begin
  if Value < 128 then
    Value := 128;
  Value := Sub_0081C5D8(Value);
  FViewportWidth := Value;
  FViewportHeight := Value;
  FReallocateDepthTextureHandleNeeded := True;
end;

{ 0x81EAA8: suspends the light shader / shadow texture around a foreign pass (state restored by Sub_0081EBA4) }
procedure TXShadowMap.Sub_0081EAA8(var rci: TRenderContextInfo; var A, B: Byte; var C: Integer; var D, E: Byte);
begin
  A := 0;
  B := 0;
  if (TObject(rci.GLStates.Sub_0088F1A0) = FLightShader) and (FLightShader.GetAppliedShader <> nil) then
  begin
    C := FLightShader.FShaderID;
    D := Byte(FLightShader.FShaderLevel);
    E := Byte(FLightShader.FShaderTarget);
    rci.GLStates.Sub_0088F244(FLightShader, rci);
    A := 1;
    if FLightShader.FCondition.FFlag66 then
    begin
      glActiveTextureARB(GL_TEXTURE3);
      glDisable(GL_TEX2D);
      glActiveTextureARB(GL_TEXTURE0);
      B := 1;
    end;
  end
  else if GetShadowed and FRenderingShadow then
  begin
    glActiveTextureARB(GL_TEXTURE3);
    glDisable(GL_TEX2D);
    glActiveTextureARB(GL_TEXTURE0);
    B := 1;
  end;
end;

{ 0x81EBA4 }
procedure TXShadowMap.Sub_0081EBA4(var rci: TRenderContextInfo; A, B: Byte; C: Integer; D, E: Byte);
begin
  if A <> 0 then
  begin
    FLightShader.FShaderID := C;
    FLightShader.SetShaderLevel(TXShaderType(D));
    FLightShader.SetShaderTarget(E);
    rci.GLStates.Sub_0088F1B8(FLightShader, rci, FLightShader.Owner);
  end;
  if B <> 0 then
  begin
    glActiveTextureARB(GL_TEXTURE3);
    glEnable(GL_TEX2D);
    glActiveTextureARB(GL_TEXTURE0);
  end;
end;

end.
