unit OSWState;
{$I oc3.inc}

{ The OpenGL state cache of the renderer (native unit OSWState, class TOSWStateCache, VMT 0x88ED88; reached as
  TRenderContextInfo.GLStates). Ported from this repository's decomp/ recovery and the disassembly of
  decomp/game-g/cossacks.exe; method meanings from the names of the Linux build of the game.

  TOSWStateCache layout (32-bit): 04 material colours [front, back] x [emission, ambient, diffuse, specular],
  84 shininess [front, back], 8C enabled states (32-bit set), 90 bound texture per unit [0..7], B0/B4 polygon mode
  front/back, B8 front face counter-clockwise, B9 texture matrix is identity, BC texture mapping mode, C0 FBO level,
  C4 FBO stack [1..8], E4 shader level, E8 shader stack [1..8], 108 special tags, 109 texture units, 10C/110/16D..17C
  values not used by this unit, 114 depth write mask, 115 depth function, 118/120 depth range near/far (Double),
  128/12C alpha function/reference, 130..133 blend src/src alpha/dst/dst alpha, 134 line width, 138/13C line stipple
  factor/pattern, 13E cull face mode, 140/144 polygon offset factor/units, 150/154 colour material face/mode,
  158 scissor box, 168 point size, 16C logic op, 180 colour clear value, 190 depth clear value.

  Routines without a native name in the game image are Sub_<VA8>; the comment gives the Linux name. The state
  setters also accept a Byte (overloads) for callers that pass the ordinal. }

interface

uses
  Classes, OSWVectorTypes, OSWMisc;

type
  TPolygonMode = (pmFill, pmLines, pmPoints);

  TOSWState = (stAlphaTest, stAutoNormal, stBlend, stColorMaterial, stCullFace, stDepthTest, stDither, stFog,
    stLighting, stLineSmooth, stLineStipple, stIndexLogicOp, stColorLogicOp, stNormalize, stPointSmooth,
    stPolygonSmooth, stPolygonStipple, stScissorTest, stStencilTest, stTexture1D, stTexture2D, stTextureCubeMap,
    stTextureRect, stClipPlane0, stPolygonOffsetPoint, stPolygonOffsetLine, stPolygonOffsetFill, stDepthClamp);
  TOSWStates = set of TOSWState;
  TGLState = TOSWState;
  TGLStates = TOSWStates;

  TComparisonFunction = (cfNever, cfAlways, cfLess, cfLEqual, cfEqual, cfGreater, cfNotEqual, cfGEqual);
  TBlendFunction = (bfZero, bfOne, bfSrcColor, bfOneMinusSrcColor, bfDstColor, bfOneMinusDstColor, bfSrcAlpha,
    bfOneMinusSrcAlpha, bfDstAlpha, bfOneMinusDstAlpha, bfConstantColor, bfOneMinusConstantColor,
    bfConstantAlpha, bfOneMinusConstantAlpha, bfSrcAlphaSat);
  TCullFaceMode = (cmFront, cmBack, cmFrontAndBack);
  TLogicOp = (loClear, loAnd, loAndReverse, loCopy, loAndInverted, loNoOp, loXOr, loOr, loNor, loEquiv,
    loInvert, loOrReverse, loCopyInverted, loOrInverted, loNAnd, loSet);
  TOSWSpecialTag = 0..7;
  TOSWSpecialTags = set of TOSWSpecialTag;
  TOSWTexUnit = 0..7;
  TOSWTexUnits = set of TOSWTexUnit;
  TOSWScissorBox = array[0..3] of LongInt;

  TOSWStateCache = class(TObject)
  private
    FFrontBackColors: array[0..1, 0..3] of TVector;      { 04 }
    FFrontBackShininess: array[0..1] of LongInt;         { 84 }
    FStates: TOSWStates;                                 { 8C }
    FTextureHandle: array[0..7] of LongInt;              { 90 }
    FPolygonMode: LongWord;                              { B0 front }
    FPolygonBackMode: LongWord;                          { B4 }
    FFrontFaceCCW: Boolean;                              { B8 }
    FTextureMatrixIsIdentity: Boolean;                   { B9 }
    FTextureMappingMode: LongInt;                        { BC }
    FFBOLevel: LongInt;                                  { C0 }
    FFBOs: array[1..8] of TObject;                       { C4 TOSWFBOHandle }
    FShaderLevel: LongInt;                               { E4 }
    FShaders: array[1..8] of TOSWUpdateAbleComponent;    { E8 TOSWShader }
    FSpecialTags: TOSWSpecialTags;                       { 108 }
  public { t7: written by XLightShader (0x85A1E0, 0x85A228) }
    FTexUnits: TOSWTexUnits;                             { 109 }
    F10C: LongInt;                                       { 10C }
  public { s4d: written by XWaterShader (0x8577A5) }
    F110: LongInt;                                       { 110 }
  private
    FDepthWriteMask: Boolean;                            { 114 }
    FDepthFunc: TComparisonFunction;                     { 115 }
    FDepthRangeNear: Double;                             { 118 }
    FDepthRangeFar: Double;                              { 120 }
    FAlphaFunc: TComparisonFunction;                     { 128 }
    FAlphaRef: Single;                                   { 12C }
    FBlendSrcRGB: TBlendFunction;                        { 130 }
    FBlendSrcAlpha: TBlendFunction;                      { 131 }
    FBlendDstRGB: TBlendFunction;                        { 132 }
    FBlendDstAlpha: TBlendFunction;                      { 133 }
    FLineWidth: Single;                                  { 134 }
    FLineStippleFactor: LongInt;                         { 138 }
    FLineStipplePattern: Word;                           { 13C }
    FCullFaceMode: TCullFaceMode;                        { 13E }
    FPolygonOffsetFactor: Single;                        { 140 }
    FPolygonOffsetUnits: Single;                         { 144 }
    F148, F149, F14A, F14B, F14C: Boolean;               { 148..14C }
    FColorMaterialFace: LongWord;                        { 150 }
    FColorMaterialMode: LongWord;                        { 154 }
    FScissorBox: TOSWScissorBox;                         { 158 }
    FPointSize: Single;                                  { 168 }
    FLogicOpMode: TLogicOp;                              { 16C }
    F16D: Boolean;                                       { 16D }
    F170: LongInt;                                       { 170 }
    F174: LongInt;                                       { 174 }
    F178, F179, F17A: Boolean;                           { 178..17A }
    F17C: LongInt;                                       { 17C }
    FColorClearValue: TVector;                           { 180 }
    FDepthClearValue: Single;                            { 190 }
  public
    constructor Create;
    destructor Destroy; override;
    procedure Sub_0088EF80(Mask: LongWord);                                          { PushAttrib }
    procedure Sub_0088EF88;                                                          { PopAttrib }
    procedure Sub_0088EF90(State: TOSWState); overload;                              { Enable }
    procedure Sub_0088EF90(State: Byte); overload;
    procedure Sub_0088EFE8(State: TOSWState); overload;                              { Disable }
    procedure Sub_0088EFE8(State: Byte); overload;
    procedure Sub_0088F040(State: TOSWState); overload;                              { PerformEnable }
    procedure Sub_0088F040(State: Byte); overload;
    procedure Sub_0088F088(State: TOSWState); overload;                              { PerformDisable }
    procedure Sub_0088F088(State: Byte); overload;
    procedure Sub_0088F0D0(State: TOSWState; Value: Boolean); overload;              { PerformGLState }
    procedure Sub_0088F0D0(State: Byte; Value: Boolean); overload;
    procedure Sub_0088F0E0(State: TOSWState; Value: Boolean); overload;              { SetGLState(State, Value) }
    procedure Sub_0088F0E0(State: Byte; Value: Boolean); overload;
    procedure Sub_0088F0F0(State: TOSWState); overload;                              { SetGLState }
    procedure Sub_0088F0F0(State: Byte); overload;
    procedure Sub_0088F148(State: TOSWState); overload;                              { UnSetGLState }
    procedure Sub_0088F148(State: Byte); overload;
    function Sub_0088F1A0: TOSWUpdateAbleComponent;                                  { AppliedShader }
    procedure Sub_0088F1B8(Shader: TOSWUpdateAbleComponent; var rci; Sender: TObject); { ApplyShader }
    function Sub_0088F244(Shader: TOSWUpdateAbleComponent; var rci): Boolean;          { UnApplyShader }
    function Sub_0088F2B8: TObject;                                                  { BindedFBOHandle }
    procedure Sub_0088F2D0(FBO: TObject);                                            { BindFBOHandle }
    procedure Sub_0088F318(FBO: TObject);                                            { UnBindFBOHandle }
    procedure Sub_0088F35C(Face, Mode: LongWord);                                    { SetGLPolygonMode }
    procedure Sub_0088F3C4;                                                          { ResetGLPolygonMode }
    procedure Sub_0088F3E8(Face: LongWord; const Emission, Ambient, Diffuse, Specular: TVector;
      Shininess: LongInt);                                                           { SetGLMaterialColors }
    procedure Sub_0088F4EC(const Emission, Ambient, Diffuse, Specular: TVector;
      Shininess: LongInt);                                                           { SetGLMaterialColors (both faces) }
    procedure Sub_0088F5C0(Face: LongWord; const Value: TVector);                    { SetGLMaterialEmissionColor }
    procedure Sub_0088F608(Face: LongWord; const Value: TVector);                    { SetGLMaterialAmbientColor }
    procedure Sub_0088F650(Face: LongWord; const Value: TVector);                    { SetGLMaterialDiffuseColor }
    procedure Sub_0088F698(Face: LongWord; const Value: TVector);                    { SetGLMaterialSpecularColor }
    procedure Sub_0088F6E0(Face: LongWord; Alpha: Single);                           { SetGLMaterialAlphaChannel }
    procedure Sub_0088F720(Face: LongWord; Value: LongInt);                          { SetGLMaterialShininess }
    function Sub_0088F750(Face: LongWord): TVector;                                  { GetGLMaterialEmissionColor }
    function Sub_0088F764(Face: LongWord): TVector;                                  { GetGLMaterialAmbientColor }
    function Sub_0088F778(Face: LongWord): TVector;                                  { GetGLMaterialDiffuseColor }
    function Sub_0088F78C(Face: LongWord): TVector;                                  { GetGLMaterialSpecularColor }
    function Sub_0088F7A0(Face: LongWord): Single;                                   { GetGLMaterialAlphaChannel }
    function Sub_0088F7B4(Face: LongWord): LongInt;                                  { GetGLMaterialShininess }
    procedure Sub_0088F7BC;                                                          { ResetGLMaterialColors }
    procedure Sub_0088F8A8(TextureUnit, Target, Handle: LongInt);                    { SetGLCurrentTexture }
    procedure Sub_0088F8DC;                                                          { ResetGLCurrentTexture }
    procedure Sub_0088F8F0(const Matrix: TMatrix);                                   { SetGLTextureMatrix }
    procedure Sub_0088F918(const Matrix: TMatrix);                                   { second texture matrix setter }
    procedure Sub_0088F940;                                                          { ResetGLTextureMatrix }
    procedure Sub_0088F970;                                                          { InvertGLFrontFace }
    procedure Sub_0088F99C;                                                          { ResetGLFrontFace }
    procedure Sub_0088F9B4;                                                          { SetGLFrontFaceCW }
    procedure Sub_0088F9D4;                                                          { SetGLFrontFaceCCW }
    function Sub_0088F9F4: Boolean;                                                  { GetGLFrontFaceCCW }
    procedure Sub_0088F9FC;                                                          { ResetStates }
    procedure Sub_0088FA20;                                                          { ResetAll }
    procedure Sub_0088FA48(Tag: TOSWSpecialTag);                                     { SetSpecialTag }
    procedure Sub_0088FA74(Tag: TOSWSpecialTag);                                     { UnSetSpecialTag }
    procedure Sub_0088FAA0(TexUnit: TOSWTexUnit);                                    { SetTexUnit }
    procedure Sub_0088FACC(Value: LongInt);                                          { SetTextureMappingMode }
    procedure Sub_0088FAF8(Value: Boolean);                                          { SetDepthWriteMask }
    procedure Sub_0088FB14(Value: TComparisonFunction); overload;                    { SetDepthFunc }
    procedure Sub_0088FB14(Value: Byte); overload;
    procedure Sub_0088FB34(Func: TComparisonFunction; Ref: Single); overload;        { SetGLAlphaFunction }
    procedure Sub_0088FB34(Func: Byte; Ref: Single); overload;
    procedure Sub_0088FB78(Src, Dst: TBlendFunction); overload;                      { SetBlendFunc }
    procedure Sub_0088FB78(Src, Dst: Byte); overload;
    procedure Sub_0088FBC0(Value: Single);                                           { SetLineWidth }
    procedure Sub_0088FBE8(Value: LongInt);                                          { SetLineStippleFactor }
    procedure Sub_0088FC08(Value: Word);                                             { SetLineStipplePattern }
    procedure Sub_0088FC28(Value: TCullFaceMode); overload;                          { SetCullFaceMode }
    procedure Sub_0088FC28(Value: Byte); overload;
    procedure Sub_0088FC48(Factor, Units: Single);                                   { SetPolygonOffset }
    procedure Sub_0088FC8C(Face, Mode: LongWord);                                    { SetGLColorMaterial }
    procedure Sub_0088FCB0(const Value: TOSWScissorBox);                             { SetScissorBox }
    procedure Sub_0088FCEC(Value: Single);                                           { SetPointSize }
    procedure Sub_0088FD14(Value: TLogicOp); overload;                               { SetLogicOpMode }
    procedure Sub_0088FD14(Value: Byte); overload;
    function Sub_0088FD34(Target: LongWord): TOSWState;                              { GetTextureStateByEnum }
    function Sub_StateEnabled(State: TOSWState): Boolean;                            { State in States }
    property States: TOSWStates read FStates;
    property TexUnits: TOSWTexUnits read FTexUnits;                 { 109 }
    property PolygonMode: LongWord read FPolygonMode;
    property PolygonBackMode: LongWord read FPolygonBackMode;
    property FrontFaceCCW: Boolean read FFrontFaceCCW;
    property TextureMappingMode: LongInt read FTextureMappingMode write Sub_0088FACC;
    property Prop110: LongInt read F110;
    property SpecialTags: TOSWSpecialTags read FSpecialTags;              { 108 }
    property DepthWriteMask: Boolean read FDepthWriteMask write Sub_0088FAF8;
    property DepthFunc: TComparisonFunction read FDepthFunc;
    property AlphaFunc: TComparisonFunction read FAlphaFunc;
    property AlphaRef: Single read FAlphaRef;
    property BlendSrcRGB: TBlendFunction read FBlendSrcRGB;
    property BlendSrc: TBlendFunction read FBlendSrcAlpha;
    property BlendSrcAlpha: TBlendFunction read FBlendSrcAlpha;
    property BlendDstRGB: TBlendFunction read FBlendDstRGB;
    property BlendDst: TBlendFunction read FBlendDstAlpha;
    property BlendDstAlpha: TBlendFunction read FBlendDstAlpha;
    property LineWidth: Single read FLineWidth write Sub_0088FBC0;
    property LineStippleFactor: LongInt read FLineStippleFactor;
    property LineStipplePattern: Word read FLineStipplePattern;
    property CullFaceMode: TCullFaceMode read FCullFaceMode;
    property PolygonOffsetFactor: Single read FPolygonOffsetFactor;
    property PolygonOffsetUnits: Single read FPolygonOffsetUnits;
    property ColorMaterialFace: LongWord read FColorMaterialFace;
    property ColorMaterialMode: LongWord read FColorMaterialMode;
    property PointSize: Single read FPointSize write Sub_0088FCEC;
    property LogicOpMode: TLogicOp read FLogicOpMode;
  end;

const
  { 0x8FB0DC }
  cOSWStateToGLEnum: array[TOSWState] of LongWord = ($0BC0, $0D80, $0BE2, $0B57, $0B44, $0B71, $0BD0, $0B60,
    $0B50, $0B20, $0B24, $0BF1, $0BF2, $0BA1, $0B10, $0B41, $0B42, $0C11, $0B90, $0DE0, $0DE1, $8513, $84F5,
    $3000, $2A01, $2A02, $8037, $864F);
  { 0x8FB14C }
  cOSWLogicOpToGLEnum: array[TLogicOp] of LongWord = ($1500, $1501, $1502, $1503, $1504, $1505, $1506, $1507,
    $1508, $1509, $150A, $150B, $150C, $150D, $150E, $150F);
  { 0x8FB18C }
  cOSWComparisonFunctionToGLEnum: array[TComparisonFunction] of LongWord = ($0200, $0207, $0201, $0203, $0202,
    $0204, $0205, $0206);
  { 0x8FB1AC }
  cOSWBlendFunctionToGLEnum: array[TBlendFunction] of LongWord = (0, 1, $0300, $0301, $0306, $0307, $0302, $0303,
    $0304, $0305, $8001, $8002, $8003, $8004, $0308);
  { 0x8FB1E8 }
  cOSWCullFaceModeToGLEnum: array[TCullFaceMode] of LongWord = ($0404, $0405, $0408);
  { 0x8FB224: the texture targets of stTexture1D..stTextureRect }
  cOSWTextureTargetToGLEnum: array[0..3] of LongWord = ($0DE0, $0DE1, $8513, $84F5);

var
  { 0x8FB0D8: counts the texture binds that changed the bound texture }
  vBindTextureCount: LongInt = 0;

implementation

uses
  SysUtils, OSWOpenGL, OSWGeometry, OSWContext, OSWTexture, OC3Diag;

var
  StackOverflowLogged, TextureUnitLogged: Boolean;

{ PORT: the native stacks of shaders and FBOs hold 8 and are not checked: a ninth push writes over the fields
  behind them. The port does not push it (the pop of that one then finds another on top and leaves the stack
  as it is) and says so once in the session log. }
procedure LogStackFull(const What: string);
begin
  if StackOverflowLogged then Exit;
  StackOverflowLogged := True;
  DiagSessionWrite('graphics: the ' + What + ' stack of the GL state cache is full (8): a ninth was not pushed');
end;

type
  PAff = ^TAffineVector;
  PVec = ^TVector;

const
  { 0x8FB1F4 / 0x8FB204 / 0x8FB214 }
  clrBlack: TVector = (0, 0, 0, 1);
  clrGray20: TVector = (0.2, 0.2, 0.2, 1);
  clrGray80: TVector = (0.8, 0.8, 0.8, 1);
  { 0x8F4B04 of OSWGeometry: the zero vector }
  cNullVector: TVector = (0, 0, 0, 0);

{ ---- construction ------------------------------------------------------------------------------------------- }

constructor TOSWStateCache.Create;
var
  I: Integer;
begin
  inherited Create;
  FTexUnits := [];
  FSpecialTags := [];
  FShaderLevel := 0;
  FFrontFaceCCW := True;
  FFBOLevel := 0;
  FTextureMappingMode := 0;
  F10C := -1;
  FTextureMatrixIsIdentity := False;
  for I := 0 to 7 do
  begin
    FShaders[I + 1] := nil;
    FFBOs[I + 1] := nil;
  end;
  FDepthWriteMask := True;
  FDepthFunc := cfLess;
  FDepthRangeNear := 0;
  FDepthRangeFar := 1;
  FAlphaFunc := cfAlways;
  FBlendSrcRGB := bfOne;
  FBlendSrcAlpha := bfOne;
  FBlendDstRGB := bfZero;
  FBlendDstAlpha := bfZero;
  FLineWidth := 1;
  FLineStippleFactor := 1;
  FLineStipplePattern := $FFFF;
  FCullFaceMode := cmBack;
  FPolygonOffsetFactor := 0;
  FPolygonOffsetUnits := 0;
  F148 := False;
  F149 := False;
  F14A := False;
  F14B := False;
  F14C := False;
  FColorMaterialFace := $408;
  FColorMaterialMode := $1602;
  FPointSize := 1;
  FLogicOpMode := loCopy;
  F16D := True;
  F170 := -1;
  F174 := 0;
  F178 := False;
  F179 := False;
  F17A := False;
  F17C := 0;
  FColorClearValue := cNullVector;
  FDepthClearValue := 1;
end;

destructor TOSWStateCache.Destroy;
begin
  inherited Destroy;
end;

procedure TOSWStateCache.Sub_0088EF80(Mask: LongWord);
begin
  glPushAttrib(Mask);
end;

procedure TOSWStateCache.Sub_0088EF88;
begin
  glPopAttrib;
end;

{ ---- states ------------------------------------------------------------------------------------------------- }

function TOSWStateCache.Sub_StateEnabled(State: TOSWState): Boolean;
begin
  Result := State in FStates;
end;

procedure TOSWStateCache.Sub_0088EF90(State: TOSWState);
begin
  if not (State in FStates) then
  begin
    Include(FStates, State);
    if FShaderLevel > 0 then
      TOSWShader(FShaders[FShaderLevel]).SetGLState(State)
    else
      glEnable(cOSWStateToGLEnum[State]);
  end;
end;

procedure TOSWStateCache.Sub_0088EF90(State: Byte);
begin
  Sub_0088EF90(TOSWState(State));
end;

procedure TOSWStateCache.Sub_0088EFE8(State: TOSWState);
begin
  if State in FStates then
  begin
    Exclude(FStates, State);
    if FShaderLevel > 0 then
      TOSWShader(FShaders[FShaderLevel]).UnSetGLState(State)
    else
      glDisable(cOSWStateToGLEnum[State]);
  end;
end;

procedure TOSWStateCache.Sub_0088EFE8(State: Byte);
begin
  Sub_0088EFE8(TOSWState(State));
end;

procedure TOSWStateCache.Sub_0088F040(State: TOSWState);
begin
  Include(FStates, State);
  if FShaderLevel > 0 then
    TOSWShader(FShaders[FShaderLevel]).SetGLState(State)
  else
    glEnable(cOSWStateToGLEnum[State]);
end;

procedure TOSWStateCache.Sub_0088F040(State: Byte);
begin
  Sub_0088F040(TOSWState(State));
end;

procedure TOSWStateCache.Sub_0088F088(State: TOSWState);
begin
  Exclude(FStates, State);
  if FShaderLevel > 0 then
    TOSWShader(FShaders[FShaderLevel]).UnSetGLState(State)
  else
    glDisable(cOSWStateToGLEnum[State]);
end;

procedure TOSWStateCache.Sub_0088F088(State: Byte);
begin
  Sub_0088F088(TOSWState(State));
end;

procedure TOSWStateCache.Sub_0088F0D0(State: TOSWState; Value: Boolean);
begin
  if Value then
    Sub_0088F040(State)
  else
    Sub_0088F088(State);
end;

procedure TOSWStateCache.Sub_0088F0D0(State: Byte; Value: Boolean);
begin
  Sub_0088F0D0(TOSWState(State), Value);
end;

procedure TOSWStateCache.Sub_0088F0E0(State: TOSWState; Value: Boolean);
begin
  if Value then
    Sub_0088F0F0(State)
  else
    Sub_0088F148(State);
end;

procedure TOSWStateCache.Sub_0088F0E0(State: Byte; Value: Boolean);
begin
  Sub_0088F0E0(TOSWState(State), Value);
end;

{ 0x88F0F0 / 0x88F148: the same code as 0x88EF90 / 0x88EFE8 }
procedure TOSWStateCache.Sub_0088F0F0(State: TOSWState);
begin
  if not (State in FStates) then
  begin
    Include(FStates, State);
    if FShaderLevel > 0 then
      TOSWShader(FShaders[FShaderLevel]).SetGLState(State)
    else
      glEnable(cOSWStateToGLEnum[State]);
  end;
end;

procedure TOSWStateCache.Sub_0088F0F0(State: Byte);
begin
  Sub_0088F0F0(TOSWState(State));
end;

procedure TOSWStateCache.Sub_0088F148(State: TOSWState);
begin
  if State in FStates then
  begin
    Exclude(FStates, State);
    if FShaderLevel > 0 then
      TOSWShader(FShaders[FShaderLevel]).UnSetGLState(State)
    else
      glDisable(cOSWStateToGLEnum[State]);
  end;
end;

procedure TOSWStateCache.Sub_0088F148(State: Byte);
begin
  Sub_0088F148(TOSWState(State));
end;

{ ---- shaders and frame buffers ------------------------------------------------------------------------------ }

function TOSWStateCache.Sub_0088F1A0: TOSWUpdateAbleComponent;
begin
  if FShaderLevel > 0 then
    Result := FShaders[FShaderLevel]
  else
    Result := nil;
end;

procedure TOSWStateCache.Sub_0088F1B8(Shader: TOSWUpdateAbleComponent; var rci; Sender: TObject);
begin
  if TOSWShader(Shader).IsEqual(TOSWShader(Sub_0088F1A0)) then
    Exit;
  if (Sub_0088F1A0 <> nil) and TOSWShader(FShaders[FShaderLevel]).ShaderActive then
  begin
    TOSWShader(FShaders[FShaderLevel]).PushUniform;
    TOSWShader(FShaders[FShaderLevel]).Sub_004EB794(TRenderContextInfo(rci));
  end;
  if FShaderLevel >= High(FShaders) then
  begin
    LogStackFull('shader');
    TOSWShader(Shader).Sub_004EB760(TRenderContextInfo(rci), Sender);
    Exit;
  end;
  Inc(FShaderLevel);
  FShaders[FShaderLevel] := Shader;
  TOSWShader(Shader).Sub_004EB760(TRenderContextInfo(rci), Sender);
end;

function TOSWStateCache.Sub_0088F244(Shader: TOSWUpdateAbleComponent; var rci): Boolean;
begin
  if TOSWShader(Shader).IsEqual(TOSWShader(Sub_0088F1A0)) then
  begin
    if TOSWShader(FShaders[FShaderLevel]).ShaderActive then
      TOSWShader(FShaders[FShaderLevel]).Sub_004EB794(TRenderContextInfo(rci));
    Dec(FShaderLevel);
  end;
  if FShaderLevel > 0 then
  begin
    TOSWShader(FShaders[FShaderLevel]).PopUniform;
    TOSWShader(FShaders[FShaderLevel]).Sub_004EB760(TRenderContextInfo(rci), Self);
  end;
  // PORT: the original returns the caller's EBX (the result register is never set); no caller uses it
  Result := False;
end;

function TOSWStateCache.Sub_0088F2B8: TObject;
begin
  if FFBOLevel > 0 then
    Result := FFBOs[FFBOLevel]
  else
    Result := nil;
end;

procedure TOSWStateCache.Sub_0088F2D0(FBO: TObject);
begin
  if FBO <> Sub_0088F2B8 then
  begin
    if Sub_0088F2B8 <> nil then
      TOSWFBOHandle(Sub_0088F2B8).Sub_004C1580;
    if FFBOLevel >= High(FFBOs) then
    begin
      LogStackFull('FBO');
      TOSWFBOHandle(FBO).Sub_004C1564;
      Exit;
    end;
    Inc(FFBOLevel);
    FFBOs[FFBOLevel] := FBO;
    TOSWFBOHandle(FBO).Sub_004C1564;
  end;
end;

procedure TOSWStateCache.Sub_0088F318(FBO: TObject);
begin
  if FBO = Sub_0088F2B8 then
  begin
    TOSWFBOHandle(FFBOs[FFBOLevel]).Sub_004C1580;
    Dec(FFBOLevel);
  end;
  if FFBOLevel > 0 then
    TOSWFBOHandle(FFBOs[FFBOLevel]).Sub_004C1564;
end;

{ ---- polygon mode and materials ----------------------------------------------------------------------------- }

procedure TOSWStateCache.Sub_0088F35C(Face, Mode: LongWord);
begin
  case Face of
    $404:
      if Mode <> FPolygonMode then
      begin
        FPolygonMode := Mode;
        glPolygonMode(Face, Mode);
      end;
    $405:
      if Mode <> FPolygonBackMode then
      begin
        FPolygonBackMode := Mode;
        glPolygonMode(Face, Mode);
      end;
    $408:
      if (Mode <> FPolygonMode) or (Mode <> FPolygonBackMode) then
      begin
        FPolygonMode := Mode;
        FPolygonBackMode := Mode;
        glPolygonMode(Face, Mode);
      end;
  end;
end;

procedure TOSWStateCache.Sub_0088F3C4;
begin
  FPolygonMode := $1B02;
  FPolygonBackMode := $1B02;
  glPolygonMode($408, FPolygonMode);
end;

procedure TOSWStateCache.Sub_0088F3E8(Face: LongWord; const Emission, Ambient, Diffuse, Specular: TVector;
  Shininess: LongInt);
var
  I: Integer;
begin
  I := Face - $404;
  if Shininess <> FFrontBackShininess[I] then
  begin
    glMateriali(Face, $1601, Shininess);
    FFrontBackShininess[I] := Shininess;
  end;
  { emission, ambient and specular compare 3 components, diffuse 4 (as in the game) }
  if not Sub_004A389C(PAff(@FFrontBackColors[I, 0])^, PAff(@Emission)^) then
  begin
    glMaterialfv(Face, $1600, @Emission);
    Sub_004A229C(FFrontBackColors[I, 0], Emission);
  end;
  if not Sub_004A389C(PAff(@FFrontBackColors[I, 1])^, PAff(@Ambient)^) then
  begin
    glMaterialfv(Face, $1200, @Ambient);
    Sub_004A229C(FFrontBackColors[I, 1], Ambient);
  end;
  if not Sub_004A3830(FFrontBackColors[I, 2], Diffuse) then
  begin
    glMaterialfv(Face, $1201, @Diffuse);
    Sub_004A229C(FFrontBackColors[I, 2], Diffuse);
  end;
  if not Sub_004A389C(PAff(@FFrontBackColors[I, 3])^, PAff(@Specular)^) then
  begin
    glMaterialfv(Face, $1202, @Specular);
    Sub_004A229C(FFrontBackColors[I, 3], Specular);
  end;
end;

procedure TOSWStateCache.Sub_0088F4EC(const Emission, Ambient, Diffuse, Specular: TVector; Shininess: LongInt);
begin
  glMateriali($408, $1601, Shininess);
  FFrontBackShininess[0] := Shininess;
  FFrontBackShininess[1] := Shininess;
  glMaterialfv($408, $1600, @Emission);
  Sub_004A229C(FFrontBackColors[0, 0], Emission);
  Sub_004A229C(FFrontBackColors[1, 0], Emission);
  glMaterialfv($408, $1200, @Ambient);
  Sub_004A229C(FFrontBackColors[0, 1], Ambient);
  Sub_004A229C(FFrontBackColors[1, 1], Ambient);
  glMaterialfv($408, $1201, @Diffuse);
  Sub_004A229C(FFrontBackColors[0, 2], Diffuse);
  Sub_004A229C(FFrontBackColors[1, 2], Diffuse);
  glMaterialfv($408, $1202, @Specular);
  Sub_004A229C(FFrontBackColors[0, 3], Specular);
  Sub_004A229C(FFrontBackColors[1, 3], Specular);
end;

procedure TOSWStateCache.Sub_0088F5C0(Face: LongWord; const Value: TVector);
var
  I: Integer;
begin
  I := Face - $404;
  if not Sub_004A389C(PAff(@FFrontBackColors[I, 0])^, PAff(@Value)^) then
  begin
    glMaterialfv(Face, $1600, @Value);
    Sub_004A229C(FFrontBackColors[I, 0], Value);
  end;
end;

procedure TOSWStateCache.Sub_0088F608(Face: LongWord; const Value: TVector);
var
  I: Integer;
begin
  I := Face - $404;
  if not Sub_004A389C(PAff(@FFrontBackColors[I, 1])^, PAff(@Value)^) then
  begin
    glMaterialfv(Face, $1200, @Value);
    Sub_004A229C(FFrontBackColors[I, 1], Value);
  end;
end;

procedure TOSWStateCache.Sub_0088F650(Face: LongWord; const Value: TVector);
var
  I: Integer;
begin
  I := Face - $404;
  if not Sub_004A3830(FFrontBackColors[I, 2], Value) then
  begin
    glMaterialfv(Face, $1201, @Value);
    Sub_004A229C(FFrontBackColors[I, 2], Value);
  end;
end;

procedure TOSWStateCache.Sub_0088F698(Face: LongWord; const Value: TVector);
var
  I: Integer;
begin
  I := Face - $404;
  if not Sub_004A389C(PAff(@FFrontBackColors[I, 3])^, PAff(@Value)^) then
  begin
    glMaterialfv(Face, $1202, @Value);
    Sub_004A229C(FFrontBackColors[I, 3], Value);
  end;
end;

procedure TOSWStateCache.Sub_0088F6E0(Face: LongWord; Alpha: Single);
var
  I: Integer;
begin
  I := Face - $404;
  if FFrontBackColors[I, 2][3] <> Alpha then
  begin
    FFrontBackColors[I, 2][3] := Alpha;
    glMaterialfv(Face, $1201, @FFrontBackColors[I, 2]);
  end;
end;

procedure TOSWStateCache.Sub_0088F720(Face: LongWord; Value: LongInt);
var
  I: Integer;
begin
  I := Face - $404;
  if Value <> FFrontBackShininess[I] then
  begin
    glMateriali(Face, $1601, Value);
    FFrontBackShininess[I] := Value;
  end;
end;

function TOSWStateCache.Sub_0088F750(Face: LongWord): TVector;
begin
  Sub_004A229C(Result, FFrontBackColors[Face - $404, 0]);
end;

function TOSWStateCache.Sub_0088F764(Face: LongWord): TVector;
begin
  Sub_004A229C(Result, FFrontBackColors[Face - $404, 1]);
end;

function TOSWStateCache.Sub_0088F778(Face: LongWord): TVector;
begin
  Sub_004A229C(Result, FFrontBackColors[Face - $404, 2]);
end;

function TOSWStateCache.Sub_0088F78C(Face: LongWord): TVector;
begin
  Sub_004A229C(Result, FFrontBackColors[Face - $404, 3]);
end;

function TOSWStateCache.Sub_0088F7A0(Face: LongWord): Single;
begin
  Result := FFrontBackColors[Face - $404, 2][3];
end;

function TOSWStateCache.Sub_0088F7B4(Face: LongWord): LongInt;
begin
  Result := FFrontBackShininess[Face - $404];
end;

procedure TOSWStateCache.Sub_0088F7BC;
begin
  glMaterialfv($408, $1200, @clrGray20);
  glMaterialfv($408, $1201, @clrGray80);
  glMaterialfv($408, $1202, @clrBlack);
  glMaterialfv($408, $1600, @clrBlack);
  glMateriali($408, $1601, 0);
  glColor4fv(@clrWhite);                         { OSWTexture 0x8F590C }
  Sub_004A229C(FFrontBackColors[0, 0], clrBlack);
  Sub_004A229C(FFrontBackColors[1, 0], clrBlack);
  Sub_004A229C(FFrontBackColors[0, 1], clrGray20);
  Sub_004A229C(FFrontBackColors[1, 1], clrGray20);
  Sub_004A229C(FFrontBackColors[0, 2], clrGray80);
  Sub_004A229C(FFrontBackColors[1, 2], clrGray80);
  Sub_004A229C(FFrontBackColors[0, 3], clrBlack);
  Sub_004A229C(FFrontBackColors[1, 3], clrBlack);
  FFrontBackShininess[0] := 0;
  FFrontBackShininess[1] := 0;
end;

{ ---- textures, matrices, front face ------------------------------------------------------------------------- }

procedure TOSWStateCache.Sub_0088F8A8(TextureUnit, Target, Handle: LongInt);
begin
  { PORT: the native cache has 8 texture units and does not check the index (another index reads and writes the
    fields around it): the port binds without the cache and says so once }
  if (TextureUnit < Low(FTextureHandle)) or (TextureUnit > High(FTextureHandle)) then
  begin
    glBindTexture(Target, Handle);
    Inc(vBindTextureCount);
    if not TextureUnitLogged then
    begin
      TextureUnitLogged := True;
      DiagSessionWrite('graphics: texture unit ' + IntToStr(TextureUnit) + ' is outside the 8 of the GL state cache');
    end;
    Exit;
  end;
  if Handle <> FTextureHandle[TextureUnit] then
  begin
    glBindTexture(Target, Handle);
    FTextureHandle[TextureUnit] := Handle;
    Inc(vBindTextureCount);
  end;
end;

procedure TOSWStateCache.Sub_0088F8DC;
var
  I: Integer;
begin
  for I := 0 to 7 do
    FTextureHandle[I] := -1;
end;

procedure TOSWStateCache.Sub_0088F8F0(const Matrix: TMatrix);
begin
  FTextureMatrixIsIdentity := False;
  glMatrixMode($1702);
  glLoadMatrixf(@Matrix);
  glMatrixMode($1700);
end;

{ 0x88F918: the same code as 0x88F8F0 (loads, does not multiply) }
procedure TOSWStateCache.Sub_0088F918(const Matrix: TMatrix);
begin
  FTextureMatrixIsIdentity := False;
  glMatrixMode($1702);
  glLoadMatrixf(@Matrix);
  glMatrixMode($1700);
end;

procedure TOSWStateCache.Sub_0088F940;
begin
  if not FTextureMatrixIsIdentity then
  begin
    glMatrixMode($1702);
    glLoadIdentity;
    glMatrixMode($1700);
    FTextureMatrixIsIdentity := True;
  end;
end;

procedure TOSWStateCache.Sub_0088F970;
begin
  FFrontFaceCCW := not FFrontFaceCCW;
  if FFrontFaceCCW then
    glFrontFace($901)
  else
    glFrontFace($900);
end;

procedure TOSWStateCache.Sub_0088F99C;
begin
  glFrontFace($901);
  FFrontFaceCCW := True;
end;

procedure TOSWStateCache.Sub_0088F9B4;
begin
  if FFrontFaceCCW then
  begin
    glFrontFace($900);
    FFrontFaceCCW := False;
  end;
end;

procedure TOSWStateCache.Sub_0088F9D4;
begin
  if not FFrontFaceCCW then
  begin
    glFrontFace($901);
    FFrontFaceCCW := True;
  end;
end;

function TOSWStateCache.Sub_0088F9F4: Boolean;
begin
  Result := FFrontFaceCCW;
end;

procedure TOSWStateCache.Sub_0088F9FC;
begin
  Sub_0088F3C4;
  Sub_0088F7BC;
  Sub_0088F8DC;
  Sub_0088F99C;
end;

procedure TOSWStateCache.Sub_0088FA20;
begin
  Sub_0088F3C4;
  Sub_0088F7BC;
  Sub_0088F8DC;
  Sub_0088F940;
  Sub_0088F99C;
end;

procedure TOSWStateCache.Sub_0088FA48(Tag: TOSWSpecialTag);
begin
  if not (Tag in FSpecialTags) then
    Include(FSpecialTags, Tag);
end;

procedure TOSWStateCache.Sub_0088FA74(Tag: TOSWSpecialTag);
begin
  if Tag in FSpecialTags then
    Exclude(FSpecialTags, Tag);
end;

procedure TOSWStateCache.Sub_0088FAA0(TexUnit: TOSWTexUnit);
begin
  if not (TexUnit in FTexUnits) then
    Include(FTexUnits, TexUnit);
end;

procedure TOSWStateCache.Sub_0088FACC(Value: LongInt);
begin
  if Value <> FTextureMappingMode then
  begin
    FTextureMappingMode := Value;
    if FShaderLevel > 0 then
      TOSWShader(FShaders[FShaderLevel]).MappingModeChanged(Value);
  end;
end;

{ ---- simple cached values ----------------------------------------------------------------------------------- }

procedure TOSWStateCache.Sub_0088FAF8(Value: Boolean);
begin
  if Value <> FDepthWriteMask then
  begin
    FDepthWriteMask := Value;
    { the game passes -1 for True }
    if Value then
      glDepthMask(GLboolean($FF))
    else
      glDepthMask(GLboolean(0));
  end;
end;

procedure TOSWStateCache.Sub_0088FB14(Value: TComparisonFunction);
begin
  if Value <> FDepthFunc then
  begin
    FDepthFunc := Value;
    glDepthFunc(cOSWComparisonFunctionToGLEnum[Value]);
  end;
end;

procedure TOSWStateCache.Sub_0088FB14(Value: Byte);
begin
  Sub_0088FB14(TComparisonFunction(Value));
end;

procedure TOSWStateCache.Sub_0088FB34(Func: TComparisonFunction; Ref: Single);
begin
  if (Func <> FAlphaFunc) or (FAlphaRef <> Ref) then
  begin
    FAlphaFunc := Func;
    FAlphaRef := Ref;
    glAlphaFunc(cOSWComparisonFunctionToGLEnum[Func], Ref);
  end;
end;

procedure TOSWStateCache.Sub_0088FB34(Func: Byte; Ref: Single);
begin
  Sub_0088FB34(TComparisonFunction(Func), Ref);
end;

procedure TOSWStateCache.Sub_0088FB78(Src, Dst: TBlendFunction);
begin
  if (Src <> FBlendSrcRGB) or (Dst <> FBlendDstRGB) then
  begin
    FBlendSrcRGB := Src;
    FBlendDstRGB := Dst;
    FBlendSrcAlpha := Src;
    FBlendDstAlpha := Dst;
    glBlendFunc(cOSWBlendFunctionToGLEnum[Src], cOSWBlendFunctionToGLEnum[Dst]);
  end;
end;

procedure TOSWStateCache.Sub_0088FB78(Src, Dst: Byte);
begin
  Sub_0088FB78(TBlendFunction(Src), TBlendFunction(Dst));
end;

procedure TOSWStateCache.Sub_0088FBC0(Value: Single);
begin
  if Value <> FLineWidth then
  begin
    FLineWidth := Value;
    glLineWidth(Value);
  end;
end;

procedure TOSWStateCache.Sub_0088FBE8(Value: LongInt);
begin
  if Value <> FLineStippleFactor then
  begin
    FLineStippleFactor := Value;
    glLineStipple(Value, FLineStipplePattern);
  end;
end;

procedure TOSWStateCache.Sub_0088FC08(Value: Word);
begin
  if Value <> FLineStipplePattern then
  begin
    FLineStipplePattern := Value;
    glLineStipple(FLineStippleFactor, Value);
  end;
end;

procedure TOSWStateCache.Sub_0088FC28(Value: TCullFaceMode);
begin
  if Value <> FCullFaceMode then
  begin
    FCullFaceMode := Value;
    glCullFace(cOSWCullFaceModeToGLEnum[Value]);
  end;
end;

procedure TOSWStateCache.Sub_0088FC28(Value: Byte);
begin
  Sub_0088FC28(TCullFaceMode(Value));
end;

procedure TOSWStateCache.Sub_0088FC48(Factor, Units: Single);
begin
  if (Factor <> FPolygonOffsetFactor) or (Units <> FPolygonOffsetUnits) then
  begin
    FPolygonOffsetFactor := Factor;
    FPolygonOffsetUnits := Units;
    glPolygonOffset(Factor, Units);
  end;
end;

procedure TOSWStateCache.Sub_0088FC8C(Face, Mode: LongWord);
begin
  if (Face <> FColorMaterialFace) or (Mode <> FColorMaterialMode) then
  begin
    FColorMaterialFace := Face;
    FColorMaterialMode := Mode;
    glColorMaterial(Face, Mode);
  end;
end;

procedure TOSWStateCache.Sub_0088FCB0(const Value: TOSWScissorBox);
begin
  if not Sub_004A3878(PVec(@FScissorBox)^, PVec(@Value)^) then
  begin
    FScissorBox := Value;
    glScissor(Value[0], Value[1], Value[2], Value[3]);
  end;
end;

procedure TOSWStateCache.Sub_0088FCEC(Value: Single);
begin
  if Value <> FPointSize then
  begin
    FPointSize := Value;
    glPointSize(Value);
  end;
end;

procedure TOSWStateCache.Sub_0088FD14(Value: TLogicOp);
begin
  if Value <> FLogicOpMode then
  begin
    FLogicOpMode := Value;
    glLogicOp(cOSWLogicOpToGLEnum[Value]);
  end;
end;

procedure TOSWStateCache.Sub_0088FD14(Value: Byte);
begin
  Sub_0088FD14(TLogicOp(Value));
end;

function TOSWStateCache.Sub_0088FD34(Target: LongWord): TOSWState;
var
  I: TOSWState;
begin
  Result := stTexture2D;
  for I := stTexture1D to stTextureRect do
    if Target = cOSWTextureTargetToGLEnum[Ord(I) - Ord(stTexture1D)] then
    begin
      Result := I;
      Break;
    end;
end;

end.
