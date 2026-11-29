unit GB004C94A8_P9;

{ OSWScene port of GLScene's AxesBuildList: draws the three stippled axes and
  restores the cached OpenGL states it changed (the port saves and restores them
  through the state cache instead of glPushAttrib/glPopAttrib). }

interface

type
  TVector = array[0..3] of Single;
  TGLSize = record
    cx: Longint;
    cy: Longint;
  end;

  TGLState = (stAlphaTest, stAutoNormal, stBlend, stColorMaterial, stCullFace,
    stDepthTest, stDither, stFog, stLighting, stLineSmooth, stLineStipple,
    stLogicOp, stNormalize, stPointSmooth, stPolygonSmooth, stPolygonStipple,
    stScissorTest, stStencilTest, stTexture1D, stTexture2D, stTextureCubeMap,
    stTextureRect);
  TGLStates = set of TGLState;

  TBlendFunction = (bfZero, bfOne, bfSrcColor, bfOneMinusSrcColor, bfDstColor,
    bfOneMinusDstColor, bfSrcAlpha, bfOneMinusSrcAlpha, bfDstAlpha,
    bfOneMinusDstAlpha, bfConstantColor, bfOneMinusConstantColor,
    bfConstantAlpha, bfOneMinusConstantAlpha, bfSrcAlphaSat);

  { _Unit104 state cache (GLScene TGLStateCache port); only the members used here }
  TGLStateCache = class(TObject)
  private
    FUnknown04: array[$04..$8B] of Byte;
    FStates: TGLStates;
    FUnknown90: array[$90..$130] of Byte;
    FBlendSrc: TBlendFunction;
    FUnknown132: Byte;
    FBlendDst: TBlendFunction;
    FLineWidth: Single;
    FLineStippleFactor: Integer;
    FLineStipplePattern: Word;
  public
    procedure dep_0088F0E0(const aState: TGLState; Value: Boolean);  { SetGLState }
    procedure dep_0088F0F0(const aState: TGLState);  { Enable }
    procedure dep_0088F148(const aState: TGLState);  { Disable }
    procedure dep_0088FB78(const Src, Dst: TBlendFunction);  { SetBlendFunc }
    procedure dep_0088FBC0(const Value: Single);
    procedure dep_0088FBE8(const Value: Integer);
    procedure dep_0088FC08(const Value: Word);
    property States: TGLStates read FStates;
    property BlendSrc: TBlendFunction read FBlendSrc;
    property BlendDst: TBlendFunction read FBlendDst;
    property LineWidth: Single read FLineWidth write dep_0088FBC0;
    property LineStippleFactor: Integer read FLineStippleFactor write dep_0088FBE8;
    property LineStipplePattern: Word read FLineStipplePattern write dep_0088FC08;
  end;

  TRenderContextInfo = record
    scene: TObject;
    buffer: TObject;
    cameraPosition: TVector;
    cameraDirection, cameraUp: TVector;
    modelViewMatrix: Pointer;
    viewPortSize: TGLSize;
    renderDPI: Integer;
    materialLibrary: TObject;
    lightmapLibrary: TObject;
    fogDisabledCounter: Integer;
    lightingDisabledCounter: Integer;
    drawState: Byte;
    objectsSorting: Byte;
    visibilityCulling: Byte;
    Unknown5C: array[$5C..$63] of Byte;
    GLStates: TGLStateCache;
    Unknown68: array[$68..$FF] of Byte;  { rcci, sceneAmbientColor }
    bufferFaceCull: Boolean;
    proxySubObject: Boolean;
    ignoreMaterials: Boolean;
    ignoreBlendingRequests: Boolean;
  end;

const
  GL_LINES = $0001;

{ opengl32 import thunks (_Unit97) }
procedure dep_004AFC6C(mode: Cardinal); stdcall;  { glBegin }
procedure dep_004AFC8C(red, green, blue: Single); stdcall;  { glColor3f }
procedure dep_004AFE94(x, y, z: Single); stdcall;  { glVertex3f }
procedure dep_004AFCD4; stdcall;  { glEnd }

procedure sub_004C94A8(var rci: TRenderContextInfo; Pattern: Word; AxisLen: Single);

implementation

procedure TGLStateCache.dep_0088F0E0(const aState: TGLState; Value: Boolean);
begin
end;

procedure TGLStateCache.dep_0088F0F0(const aState: TGLState);
begin
end;

procedure TGLStateCache.dep_0088F148(const aState: TGLState);
begin
end;

procedure TGLStateCache.dep_0088FB78(const Src, Dst: TBlendFunction);
begin
end;

procedure TGLStateCache.dep_0088FBC0(const Value: Single);
begin
end;

procedure TGLStateCache.dep_0088FBE8(const Value: Integer);
begin
end;

procedure TGLStateCache.dep_0088FC08(const Value: Word);
begin
end;

procedure dep_004AFC6C(mode: Cardinal); stdcall;
begin
end;

procedure dep_004AFC8C(red, green, blue: Single); stdcall;
begin
end;

procedure dep_004AFE94(x, y, z: Single); stdcall;
begin
end;

procedure dep_004AFCD4; stdcall;
begin
end;

procedure sub_004C94A8(var rci: TRenderContextInfo; Pattern: Word; AxisLen: Single);
var
  OldLineWidth: Single;
  OldStippleFactor: Integer;
  OldStipplePattern: Word;
  OldBlendSrc, OldBlendDst: TBlendFunction;
  OldLighting, OldLineStipple, OldBlend: Boolean;
begin
  OldLighting := stLighting in rci.GLStates.States;
  OldLineStipple := stLineStipple in rci.GLStates.States;
  OldBlend := stBlend in rci.GLStates.States;
  rci.GLStates.dep_0088F148(stLighting);
  rci.GLStates.dep_0088F0F0(stLineStipple);
  if not rci.ignoreBlendingRequests then
  begin
    rci.GLStates.dep_0088F0F0(stBlend);
    OldBlendSrc := rci.GLStates.BlendSrc;
    OldBlendDst := rci.GLStates.BlendDst;
    rci.GLStates.dep_0088FB78(bfSrcAlpha, bfOneMinusSrcAlpha);
  end;
  OldLineWidth := rci.GLStates.LineWidth;
  OldStippleFactor := rci.GLStates.LineStippleFactor;
  OldStipplePattern := rci.GLStates.LineStipplePattern;
  rci.GLStates.LineWidth := 1;
  rci.GLStates.LineStippleFactor := 1;
  rci.GLStates.LineStipplePattern := Pattern;
  dep_004AFC6C(GL_LINES);
    dep_004AFC8C(0.5, 0.0, 0.0); dep_004AFE94(0, 0, 0); dep_004AFE94(-AxisLen, 0, 0);
    dep_004AFC8C(1.0, 0.0, 0.0); dep_004AFE94(0, 0, 0); dep_004AFE94(AxisLen, 0, 0);
    dep_004AFC8C(0.0, 0.5, 0.0); dep_004AFE94(0, 0, 0); dep_004AFE94(0, -AxisLen, 0);
    dep_004AFC8C(0.0, 1.0, 0.0); dep_004AFE94(0, 0, 0); dep_004AFE94(0, AxisLen, 0);
    dep_004AFC8C(0.0, 0.0, 0.5); dep_004AFE94(0, 0, 0); dep_004AFE94(0, 0, -AxisLen);
    dep_004AFC8C(0.0, 0.0, 1.0); dep_004AFE94(0, 0, 0); dep_004AFE94(0, 0, AxisLen);
  dep_004AFCD4;
  rci.GLStates.LineStipplePattern := OldStipplePattern;
  rci.GLStates.LineStippleFactor := OldStippleFactor;
  rci.GLStates.LineWidth := OldLineWidth;
  if not rci.ignoreBlendingRequests then
  begin
    rci.GLStates.dep_0088F0E0(stBlend, OldBlend);
    rci.GLStates.dep_0088FB78(OldBlendSrc, OldBlendDst);
  end;
  rci.GLStates.dep_0088F0E0(stLineStipple, OldLineStipple);
  rci.GLStates.dep_0088F0E0(stLighting, OldLighting);
  // clear fpu exception flag (sometime raised by the call to glEnd)
  asm fclex end;
end;

end.
