unit OSWState;

interface
uses OSWContext, OSWGeometry, OSWVectorTypes, OSWMisc;
type
  TOSWStateType = (sttCurrent, sttPoint, sttLine, sttPolygon, sttPolygonStipple, sttPixelMode,
    sttLighting, sttFog, sttDepthBuffer, sttAccumBuffer, sttStencilBuffer, sttViewport,
    sttTransform, sttEnable, sttColorBuffer, sttHint, sttEval, sttList, sttTexture, sttScissor,
    sttMultisample); // @size $01
  TOSWStateTypes = set of TOSWStateType; // @size $04
  TOSWMeshPrimitive = (mpNOPRIMITIVE, mpTRIANGLES, mpTRIANGLE_STRIP, mpTRIANGLE_FAN, mpPOINTS,
    mpLINES, mpLINE_LOOP, mpLINE_STRIP, mpLINES_ADJACENCY, mpLINE_STRIP_ADJACENCY,
    mpTRIANGLES_ADJACENCY, mpTRIANGLE_STRIP_ADJACENCY, mpPATCHES); // @size $01
  TOSWMeshPrimitives = set of TOSWMeshPrimitive; // @size $02
  TOSWTexUnit = (tu0, tu1, tu2, tu3, tu4, tu5, tu6, tu7); // @size $01
  TOSWTexUnits = set of TOSWTexUnit; // @size $01
  TOSWSpecialTag = (stagTangentSpace, stagHardwareSkinned, stagMultiTextured,
    stagDynamicUniforms, stagTexBones); // @size $01
  TOSWSpecialTags = set of TOSWSpecialTag; // @size $01
  TOSWState = (stAlphaTest, stAutoNormal, stBlend, stColorMaterial, stCullFace, stDepthTest,
    stDither, stFog, stLighting, stLineSmooth, stLineStipple, stIndexLogicOp, stColorLogicOp,
    stNormalize, stPointSmooth, stPolygonSmooth, stPolygonStipple, stScissorTest, stStencilTest,
    stTexture1D, stTexture2D, stTextureCubeMap, stTextureRect, stClipPlane0, stPolygonOffsetPoint,
    stPolygonOffsetLine, stPolygonOffsetFill, stDepthClamp); // @size $01
  TOSWStates = set of TOSWState; // @size $04
  TComparisonFunction = (cfNever, cfAlways, cfLess, cfLEqual, cfEqual, cfGreater, cfNotEqual,
    cfGEqual); // @size $01
  TBlendFunction = (bfZero, bfOne, bfSrcColor, bfOneMinusSrcColor, bfDstColor, bfOneMinusDstColor,
    bfSrcAlpha, bfOneMinusSrcAlpha, bfDstAlpha, bfOneMinusDstAlpha, bfConstantColor,
    bfOneMinusConstantColor, bfConstantAlpha, bfOneMinusConstantAlpha, bfSrcAlphaSat); // @size $01
  TDstBlendFunction = bfZero..bfOneMinusConstantAlpha; // @size $01
  TBlendEquation = (beAdd, beSubtract, beReverseSubtract, beMin, beMax); // @size $01
  TStencilOp = (soKeep, soZero, soReplace, soIncr, soDecr, soInvert, soIncrWrap, soDecrWrap); // @size $01
  TLogicOp = (loClear, loAnd, loAndReverse, loCopy, loAndInverted, loNoOp,
    loXOr, loOr, loNor, loEquiv, loInvert, loOrReverse, loCopyInverted,
    loOrInverted, loNAnd, loSet); // @size $01
  TQueryType = (qrySamplesPassed, qryPrimitivesGenerated, qryTransformFeedbackPrimitivesWritten,
    qryTimeElapsed, qryAnySamplesPassed); // @size $01
  TFaceWinding = (fwCounterClockWise, fwClockWise); // @size $01
  TPolygonMode = (pmFill, pmLines, pmPoints); // @size $01
  TCullFaceMode = (cmFront, cmBack, cmFrontAndBack); // @size $01
  TColorComponent = (ccRed, ccGreen, ccBlue, ccAlpha); // @size $01
  TColorMask = set of TColorComponent; // @size $01
  THintType = (hintDontCare, hintFastest, hintNicest); // @size $01

  TLightSourceState = packed record // @size $700
    Position: array[0..15] of TVector; // @offset $00
    Ambient: array[0..15] of TVector; // @offset $100
    Diffuse: array[0..15] of TVector; // @offset $200
    Specular: array[0..15] of TVector; // @offset $300
    SpotDirection: array[0..15] of TVector; // @offset $400
    SpotCosCutoffExponent: array[0..15] of TVector; // @offset $500
    Attenuation: array[0..15] of TVector; // @offset $600
  end;

  TShaderLightSourceState = packed record // @size $380
    Position: array[0..7] of TVector; // @offset $00
    Ambient: array[0..7] of TVector; // @offset $80
    Diffuse: array[0..7] of TVector; // @offset $100
    Specular: array[0..7] of TVector; // @offset $180
    SpotDirection: array[0..7] of TVector; // @offset $200
    SpotCosCutoffExponent: array[0..7] of TVector; // @offset $280
    Attenuation: array[0..7] of TVector; // @offset $300
  end;

  TOnLightsChanged = procedure(Sender: TObject);
  TOSWBufferBindingTarget = (bbtUniform, bbtTransformFeedBack); // @size $01
  TUBOStates = record // @size $0C
    FUniformBufferBinding: Cardinal; // @offset $00
    FOffset: Integer; // @offset $04
    FSize: Integer; // @offset $08
  end;
  TOSWMaterialLevel = (mlAuto, mlFixedFunction, mlMultitexturing, mlSM3, mlSM4, mlSM5); // @size $01

  TOSWStateCache = class;
  TOSWMaterialColors = record // @size $40
    Emission: TVector; // @offset $00
    Ambient: TVector; // @offset $10
    Diffuse: TVector; // @offset $20
    Specular: TVector; // @offset $30
  end;

  TOSWStateCache = class(TObject) // @size $194
  public
    FMaterialColors: array[0..1] of TOSWMaterialColors; // @offset $04
    FMaterialShininess: array[0..1] of Integer; // @offset $84
    EnabledStates: TOSWStates; // @offset $8C
    FBoundTextures: array[0..7] of Integer; // @offset $90
    FrontPolygonMode: Cardinal; // @offset $B0
    BackPolygonMode: Cardinal; // @offset $B4
    FrontFaceCCW: Boolean; // @offset $B8
    FTextureMatrixIdentity: Boolean; // @offset $B9
    FTextureMappingMode: Integer; // @offset $BC
    FramebufferDepth: Integer; // @offset $C0
    FramebufferStack: array[1..8] of TOSWFBOHandle; // @offset $C4
    ShaderDepth: Integer; // @offset $E4
    ShaderStack: array[1..8] of TOSWUpdateAbleComponent; // @offset $E8
    ShaderOptions: TOSWSpecialTags; // @offset $108
    ShaderTextureLevels: TOSWTexUnits; // @offset $109
    BoneMatricesLocation: Integer; // @offset $10C
    DrawState: Integer; // @offset $110
    DepthWriteMask: Boolean; // @offset $114
    DepthFunc: TComparisonFunction; // @offset $115
    FDepthRange: array[0..1] of Double; // @offset $118
    AlphaFunction: TComparisonFunction; // @offset $128
    AlphaReference: Single; // @offset $12C
    FBlendSource: TBlendFunction; // @offset $130
    BlendSourceAlpha: TBlendFunction; // @offset $131
    FBlendDestination: TDstBlendFunction; // @offset $132
    BlendDestinationAlpha: TDstBlendFunction; // @offset $133
    LineWidth: Single; // @offset $134
    LineStippleFactor: Integer; // @offset $138
    LineStipplePattern: Word; // @offset $13C
    FCullFace: TCullFaceMode; // @offset $13E
    PolygonFactor: Single; // @offset $140
    PolygonUnits: Single; // @offset $144
    FTextureCompressionHint: THintType; // @offset $148
    FPolygonSmoothHint: THintType; // @offset $149
    FFragmentShaderDerivitiveHint: THintType; // @offset $14A
    FLineSmoothHint: THintType; // @offset $14B
    FMultisampleFilterHint: THintType; // @offset $14C
    ColorMaterialFace: Cardinal; // @offset $150
    ColorMaterialMode: Cardinal; // @offset $154
    ScissorBox: TVector4i; // @offset $158
    FPointSize: Single; // @offset $168
    FLogicOperation: TLogicOp; // @offset $16C
    FStencilFunction: TComparisonFunction; // @offset $16D
    FStencilValueMask: Cardinal; // @offset $170
    FStencilReference: Integer; // @offset $174
    FStencilFail: TStencilOp; // @offset $178
    FStencilDepthFail: TStencilOp; // @offset $179
    FStencilDepthPass: TStencilOp; // @offset $17A
    FStencilClearValue: Cardinal; // @offset $17C
    FColorClearValue: TVector; // @offset $180
    FDepthClearValue: Single; // @offset $190
    {$IFDEF FPC}
    FMaterialSynced: Boolean;
    FPolygonModeSynced: Boolean;
    FFrontFaceSynced: Boolean;
    {$ENDIF}

    constructor Create; virtual; // @addr $88ED9C @slot $00
    destructor Destroy; override; // @addr $88EF58
    procedure PushAttrib(Mask: Cardinal); // @addr $88EF80
    procedure PopAttrib; // @addr $88EF88
    procedure Enable(State: TOSWState); // @addr $88EF90
    procedure Disable(State: TOSWState); // @addr $88EFE8
    procedure PerformEnable(State: TOSWState); // @addr $88F040
    procedure PerformDisable(State: TOSWState); // @addr $88F088
    procedure PerformGLState(State: TOSWState; Enabled: Boolean); // @addr $88F0D0
    procedure SetGLState(State: TOSWState; Enabled: Boolean); overload; // @addr $88F0E0 @identity SetGLStateEnabled
    procedure SetGLState(State: TOSWState); overload; // @addr $88F0F0
    procedure UnSetGLState(State: TOSWState); // @addr $88F148
    function AppliedShader: TOSWUpdateAbleComponent; {$IFDEF FPC}inline;{$ENDIF} // @addr $88F1A0
    procedure ApplyShader(Shader: TOSWUpdateAbleComponent; RCI: Pointer; Sender: TObject); // @addr $88F1B8
    function UnApplyShader(Shader: TOSWUpdateAbleComponent; RCI: Pointer): Boolean; // @addr $88F244
    function BindedFBOHandle: TOSWFBOHandle; {$IFDEF FPC}inline;{$ENDIF} // @addr $88F2B8
    procedure BindFBOHandle(Buffer: TOSWFBOHandle); // @addr $88F2D0
    procedure UnbindFBOHandle(Buffer: TOSWFBOHandle); // @addr $88F318
    procedure SetGLPolygonMode(Face, Mode: Cardinal); // @addr $88F35C
    procedure ResetGLPolygonMode; // @addr $88F3C4
    procedure SetGLMaterialColors(Face: Cardinal; const Emission, Ambient, Diffuse, Specular: TVector; Shininess: Integer); overload; // @addr $88F3E8
    procedure SetGLMaterialColors(const Emission, Ambient, Diffuse, Specular: TVector; Shininess: Integer); overload; // @addr $88F4EC @identity SetBothMaterialColors
    procedure SetGLMaterialEmissionColor(Face: Cardinal; const Color: TVector); // @addr $88F5C0
    procedure SetGLMaterialAmbientColor(Face: Cardinal; const Color: TVector); // @addr $88F608
    procedure SetGLMaterialDiffuseColor(Face: Cardinal; const Color: TVector); // @addr $88F650
    procedure SetGLMaterialSpecularColor(Face: Cardinal; const Color: TVector); // @addr $88F698
    procedure SetGLMaterialAlphaChannel(Face: Cardinal; Alpha: Single); // @addr $88F6E0
    procedure SetGLMaterialShininess(Face: Cardinal; Shininess: Integer); // @addr $88F720
    function GetGLMaterialEmissionColor(Face: Cardinal): TVector; // @addr $88F750 @ida "void __usercall $name(TOSWStateCache *Self@<eax>, unsigned int Face@<edx>, TVector *Result@<ecx>);"
    function GetGLMaterialAmbientColor(Face: Cardinal): TVector; // @addr $88F764 @ida "void __usercall $name(TOSWStateCache *Self@<eax>, unsigned int Face@<edx>, TVector *Result@<ecx>);"
    function GetGLMaterialDiffuseColor(Face: Cardinal): TVector; // @addr $88F778 @ida "void __usercall $name(TOSWStateCache *Self@<eax>, unsigned int Face@<edx>, TVector *Result@<ecx>);"
    function GetGLMaterialSpecularColor(Face: Cardinal): TVector; // @addr $88F78C @ida "void __usercall $name(TOSWStateCache *Self@<eax>, unsigned int Face@<edx>, TVector *Result@<ecx>);"
    function GetGLMaterialAlphaChannel(Face: Cardinal): Single; {$IFDEF FPC}inline;{$ENDIF} // @addr $88F7A0
    function GetGLMaterialShininess(Face: Cardinal): Integer; {$IFDEF FPC}inline;{$ENDIF} // @addr $88F7B4
    procedure ResetGLMaterialColors; // @addr $88F7BC
    procedure SetGLCurrentTexture(UnitIndex, Target, Texture: Integer); // @addr $88F8A8
    procedure ResetGLCurrentTexture; // @addr $88F8DC
    procedure SetGLTextureMatrix(const Matrix: TMatrix); // @addr $88F8F0
    procedure ResetGLTextureMatrix; // @addr $88F940
    procedure InvertGLFrontFace; // @addr $88F970
    procedure ResetGLFrontFace; // @addr $88F99C
    procedure SetGLFrontFaceCW; // @addr $88F9B4
    procedure SetGLFrontFaceCCW; // @addr $88F9D4
    function GetGLFrontFaceCCW: Boolean; {$IFDEF FPC}inline;{$ENDIF} // @addr $88F9F4
    procedure ResetAll; // @addr $88F9FC
    {$IFDEF FPC}
    procedure ResetAllTracked;
    {$ENDIF}
    procedure ResetStates; // @addr $88FA20
    procedure SetSpecialTag(Option: TOSWSpecialTag); {$IFDEF FPC}inline;{$ENDIF} // @addr $88FA48
    procedure UnsetSpecialTag(Option: TOSWSpecialTag); {$IFDEF FPC}inline;{$ENDIF} // @addr $88FA74
    procedure SetTexUnit(Level: TOSWTexUnit); {$IFDEF FPC}inline;{$ENDIF} // @addr $88FAA0
    procedure SetTextureMappingMode(const Value: Integer); // @addr $88FACC
    procedure SetDepthWriteMask(Value: Boolean); // @addr $88FAF8
    procedure SetDepthRange(ZNear, ZFar: Double); // @unbound
    procedure SetDepthFunc(Value: TComparisonFunction); // @addr $88FB14
    procedure SetGLAlphaFunction(Func: TComparisonFunction; Reference: Single); // @addr $88FB34
    procedure SetBlendFunc(Source: TBlendFunction; Destination: TDstBlendFunction); // @addr $88FB78
    procedure SetLineWidth(Value: Single); // @addr $88FBC0
    procedure SetLineStippleFactor(Value: Integer); // @addr $88FBE8
    procedure SetLineStipplePattern(Value: Word); // @addr $88FC08
    procedure SetCullFaceMode(Value: TCullFaceMode); // @addr $88FC28
    procedure SetPolygonOffset(Factor, Units: Single); // @addr $88FC48
    procedure SetScissorBox(const Box: TVector4i); // @addr $88FCB0
    procedure SetGLColorMaterial(Face, Mode: Cardinal); // @addr $88FC8C
    procedure SetPointSize(Value: Single); // @addr $88FCEC
    procedure SetLogicOpMode(Value: TLogicOp); // @addr $88FD14
    function GetTextureStateByEnum(Target: Cardinal): TOSWState; // @addr $88FD34
    procedure MultGLTextureMatrix(const Matrix: TMatrix); // @addr $88F918
    procedure Assign(Source: TOSWStateCache); // @unbound
    procedure RestoreGLPolygonMode(Face: Cardinal); // @unbound
    procedure GetGLMaterialColors(Face: Cardinal; var Emission, Ambient, Diffuse, Specular: TVector; var Shininess: Integer); // @unbound
    function GetGLCurrentTexture(UnitIndex: Integer): Integer; {$IFDEF FPC}inline;{$ENDIF} // @unbound
    procedure UnsetTexUnit(Level: TOSWTexUnit); {$IFDEF FPC}inline;{$ENDIF} // @unbound
    function GetDepthRangeNear: Double; // @unbound
    procedure SetDepthRangeNear(Value: Double); // @unbound
    function GetDepthRangeFar: Double; // @unbound
    procedure SetDepthRangeFar(Value: Double); // @unbound
    procedure SetBlendFuncSeparate(Source: TBlendFunction; Destination: TDstBlendFunction; SourceAlpha: TBlendFunction; DestinationAlpha: TDstBlendFunction); // @unbound
    procedure SetPolygonOffsetFactor(Value: Single); // @unbound
    procedure SetPolygonOffsetUnits(Value: Single); // @unbound
    procedure SetTextureCompressionHint(Value: THintType); // @unbound
    procedure SetPolygonSmoothHint(Value: THintType); // @unbound
    procedure SetFragmentShaderDerivitiveHint(Value: THintType); // @unbound
    procedure SetLineSmoothHint(Value: THintType); // @unbound
    procedure SetMultisampleFilterHint(Value: THintType); // @unbound
    procedure ResetGLColorMaterial; // @unbound
    procedure SetStencilFunc(Func: TComparisonFunction; Ref: Integer; Mask: Cardinal); // @unbound
    procedure SetStencilOp(Fail, DepthFail, DepthPass: TStencilOp); // @unbound
    procedure SetStencilClearValue(Value: Cardinal); // @unbound
    procedure SetColorClearValue(const Value: TVector); // @unbound
    procedure SetDepthClearValue(Value: Single); // @unbound
    property TextureMappingMode: Integer read FTextureMappingMode write SetTextureMappingMode;
  end;
  TOSWStateNotifyEvent = procedure(const rci: Pointer) of object;
  TOSWStateNotify = record // @size $10
    OnEnable: TOSWStateNotifyEvent; // @offset $00
    OnDisable: TOSWStateNotifyEvent; // @offset $08
  end;

var
  vStateToIgnore: array[TOSWState] of Boolean; // @unbound
  vStateToNotify: array[TOSWState] of TOSWStateNotify; // @unbound
  vBindTextureCount: Integer = 0; // @addr $8FB0D8

const
  cOSWStateTypeToGLEnum: array[TOSWStateType] of Cardinal =
    ($0001, $0002, $0004, $0008, $0010, $0020, $0040, $0080,
     $0100, $0200, $0400, $0800, $1000, $2000, $4000, $8000,
     $10000, $20000, $40000, $80000, $20000000);
  cOSWStateToGLEnum: array[TOSWState] of Cardinal = ($BC0, $D80, $BE2, $B57, $B44, $B71, $BD0, $B60, $B50, $B20, $B24, $BF1, $BF2, $BA1, $B10, $B41, $B42, $C11, $B90, $DE0, $DE1, $8513, $84F5, $3000, $2A01, $2A02, $8037, $864F); // @addr $8FB0DC @indirect $8FC9F4
  cOSWQueryTypeToGLEnum: array[TQueryType] of Cardinal =
    ($8914, $8C87, $8C88, $88BF, $8C2F);
  cOSWStencilOpToGLEnum: array[TStencilOp] of Cardinal = ($1E00, 0, $1E01, $1E02, $1E03, $150A, $8507, $8508);
  cOSWLogicOpToGLEnum: array[TLogicOp] of Cardinal =
    ($1500, $1501, $1502, $1503, $1504, $1505, $1506, $1507,
     $1508, $1509, $150A, $150B, $150C, $150D, $150E, $150F); // @addr $8FB14C
  cOSWComparisonFunctionToGLEnum: array[TComparisonFunction] of Cardinal =
    ($0200, $0207, $0201, $0203, $0202, $0204, $0205, $0206); // @addr $8FB18C
  cOSWBlendFunctionToGLEnum: array[TBlendFunction] of Cardinal =
    (0, 1, $0300, $0301, $0306, $0307, $0302, $0303, $0304, $0305,
     $8001, $8002, $8003, $8004, $0308); // @addr $8FB1AC
  cOSWBlendEquationToGLEnum: array[TBlendEquation] of Cardinal =
    ($8006, $800A, $800B, $8007, $8008);
  cOSWFaceWindingToGLEnum: array[TFaceWinding] of Cardinal =
    ($0901, $0900);
  cOSWPolygonModeToGLEnum: array[TPolygonMode] of Cardinal =
    ($1B02, $1B01, $1B00);
  cOSWCullFaceModeToGLEnum: array[TCullFaceMode] of Cardinal = ($0404, $0405, $0408); // @addr $8FB1E8
  cOSWHintToGLEnum: array[THintType] of Cardinal = ($1100, $1101, $1102);
  cOSWBufferBindingTarget: array[TOSWBufferBindingTarget] of Cardinal =
    ($8A11, $8C8E);

implementation

uses OSWOpenGL, OSWXOpenGL, OSWTexture;

{$IFDEF FPC}
function Vec4Equal(const A, B: TVector): Boolean; inline;
begin
  Result := (A[0] = B[0]) and (A[1] = B[1]) and (A[2] = B[2]) and (A[3] = B[3]);
end;
{$ENDIF}

{ @routine $88ED9C TOSWStateCache_Create }
constructor TOSWStateCache.Create;
var
  I: Integer;
begin
  inherited Create;
  ShaderTextureLevels := [];
  ShaderOptions := [];
  ShaderDepth := 0;
  FrontFaceCCW := True;
  FramebufferDepth := 0;
  FTextureMappingMode := 0;
  BoneMatricesLocation := -1;
  FTextureMatrixIdentity := False;
  for I := 0 to 7 do
  begin
    ShaderStack[I + 1] := nil;
    FramebufferStack[I + 1] := nil;
  end;
  DepthWriteMask := True;
  DepthFunc := cfLess;
  FDepthRange[0] := 0;
  FDepthRange[1] := 1;
  AlphaFunction := cfAlways;
  FBlendSource := bfOne;
  BlendSourceAlpha := bfOne;
  FBlendDestination := bfZero;
  BlendDestinationAlpha := bfZero;
  LineWidth := 1;
  LineStippleFactor := 1;
  LineStipplePattern := $FFFF;
  FCullFace := cmBack;
  PolygonFactor := 0;
  PolygonUnits := 0;
  FTextureCompressionHint := hintDontCare;
  FPolygonSmoothHint := hintDontCare;
  FFragmentShaderDerivitiveHint := hintDontCare;
  FLineSmoothHint := hintDontCare;
  FMultisampleFilterHint := hintDontCare;
  ColorMaterialFace := $408;
  ColorMaterialMode := $1602;
  FPointSize := 1;
  FLogicOperation := loCopy;
  FStencilFunction := cfAlways;
  FStencilValueMask := $FFFFFFFF;
  FStencilReference := 0;
  FStencilFail := soKeep;
  FStencilDepthFail := soKeep;
  FStencilDepthPass := soKeep;
  FStencilClearValue := 0;
  FColorClearValue := NullHmgVector;
  FDepthClearValue := 1;
  {$IFDEF FPC}
  FMaterialSynced := False;
  FPolygonModeSynced := False;
  FFrontFaceSynced := False;
  {$ENDIF}
end;
{ @end $88ED9C }

{ @routine $88EF58 TOSWStateCache_Destroy }
destructor TOSWStateCache.Destroy;
begin
  inherited Destroy;
end;
{ @end $88EF58 }

procedure TOSWStateCache.Assign(Source: TOSWStateCache);
begin
  if Source = nil then Exit;
  EnabledStates := Source.EnabledStates;
  FMaterialColors := Source.FMaterialColors;
  FMaterialShininess := Source.FMaterialShininess;
  FBoundTextures := Source.FBoundTextures;
  FrontPolygonMode := Source.FrontPolygonMode;
  BackPolygonMode := Source.BackPolygonMode;
  FrontFaceCCW := Source.FrontFaceCCW;
  FTextureMatrixIdentity := Source.FTextureMatrixIdentity;
  FramebufferDepth := Source.FramebufferDepth;
  ShaderDepth := Source.ShaderDepth;
  FramebufferStack := Source.FramebufferStack;
  ShaderStack := Source.ShaderStack;
  ShaderOptions := Source.ShaderOptions;
  ShaderTextureLevels := Source.ShaderTextureLevels;
  BoneMatricesLocation := Source.BoneMatricesLocation;
  FTextureMappingMode := Source.FTextureMappingMode;
  DepthWriteMask := Source.DepthWriteMask;
  DepthFunc := Source.DepthFunc;
  FDepthRange := Source.FDepthRange;
  AlphaFunction := Source.AlphaFunction;
  FBlendSource := Source.FBlendSource;
  BlendSourceAlpha := Source.BlendSourceAlpha;
  FBlendDestination := Source.FBlendDestination;
  BlendDestinationAlpha := Source.BlendDestinationAlpha;
  LineWidth := Source.LineWidth;
  LineStippleFactor := Source.LineStippleFactor;
  LineStipplePattern := Source.LineStipplePattern;
  FCullFace := Source.FCullFace;
  PolygonFactor := Source.PolygonFactor;
  PolygonUnits := Source.PolygonUnits;
  FTextureCompressionHint := Source.FTextureCompressionHint;
  FPolygonSmoothHint := Source.FPolygonSmoothHint;
  FFragmentShaderDerivitiveHint := Source.FFragmentShaderDerivitiveHint;
  FLineSmoothHint := Source.FLineSmoothHint;
  FMultisampleFilterHint := Source.FMultisampleFilterHint;
  ColorMaterialFace := Source.ColorMaterialFace;
  ColorMaterialMode := Source.ColorMaterialMode;
  ScissorBox := Source.ScissorBox;
  FPointSize := Source.FPointSize;
  FLogicOperation := Source.FLogicOperation;
  FStencilFunction := Source.FStencilFunction;
  FStencilValueMask := Source.FStencilValueMask;
  FStencilReference := Source.FStencilReference;
  FStencilFail := Source.FStencilFail;
  FStencilDepthFail := Source.FStencilDepthFail;
  FStencilDepthPass := Source.FStencilDepthPass;
  FStencilClearValue := Source.FStencilClearValue;
  FColorClearValue := Source.FColorClearValue;
  FDepthClearValue := Source.FDepthClearValue;
  {$IFDEF FPC}
  FMaterialSynced := Source.FMaterialSynced;
  FPolygonModeSynced := Source.FPolygonModeSynced;
  FFrontFaceSynced := Source.FFrontFaceSynced;
  {$ENDIF}
end;

{ @routine $88EF80 TOSWStateCache_PushAttrib }
procedure TOSWStateCache.PushAttrib(Mask: Cardinal);
begin
  glPushAttrib(Mask);
end;
{ @end $88EF80 }

{ @routine $88EF88 TOSWStateCache_PopAttrib }
procedure TOSWStateCache.PopAttrib;
begin
  glPopAttrib;
end;
{ @end $88EF88 }

{ @routine $88EF90 TOSWStateCache_Enable }
procedure TOSWStateCache.Enable(State: TOSWState);
begin
  if not (State in EnabledStates) then
  begin
    Include(EnabledStates, State);
    if ShaderDepth > 0 then TOSWShader(ShaderStack[ShaderDepth]).SetGLState(State)
    else glEnable(cOSWStateToGLEnum[State]);
  end;
end;
{ @end $88EF90 }

{ @routine $88EFE8 TOSWStateCache_Disable }
procedure TOSWStateCache.Disable(State: TOSWState);
begin
  if (State in EnabledStates) then
  begin
    Exclude(EnabledStates, State);
    if ShaderDepth > 0 then TOSWShader(ShaderStack[ShaderDepth]).UnSetGLState(State)
    else glDisable(cOSWStateToGLEnum[State]);
  end;
end;
{ @end $88EFE8 }

{ @routine $88F040 TOSWStateCache_PerformEnable }
procedure TOSWStateCache.PerformEnable(State: TOSWState);
begin
  Include(EnabledStates, State);
  if ShaderDepth > 0 then TOSWShader(ShaderStack[ShaderDepth]).SetGLState(State)
  else glEnable(cOSWStateToGLEnum[State]);
end;
{ @end $88F040 }

{ @routine $88F088 TOSWStateCache_PerformDisable }
procedure TOSWStateCache.PerformDisable(State: TOSWState);
begin
  Exclude(EnabledStates, State);
  if ShaderDepth > 0 then TOSWShader(ShaderStack[ShaderDepth]).UnSetGLState(State)
  else glDisable(cOSWStateToGLEnum[State]);
end;
{ @end $88F088 }

{ @routine $88F0D0 TOSWStateCache_PerformGLState }
procedure TOSWStateCache.PerformGLState(State: TOSWState; Enabled: Boolean);
begin
  if Enabled then PerformEnable(State)
  else PerformDisable(State);
end;
{ @end $88F0D0 }

{ @routine $88F0E0 TOSWStateCache_SetGLStateEnabled }
procedure TOSWStateCache.SetGLState(State: TOSWState; Enabled: Boolean); // @identity SetGLStateEnabled
begin
  if Enabled then SetGLState(State)
  else UnSetGLState(State);
end;
{ @end $88F0E0 }

{ @routine $88F0F0 TOSWStateCache_SetGLState }
procedure TOSWStateCache.SetGLState(State: TOSWState);
begin
  if not (State in EnabledStates) then
  begin
    Include(EnabledStates, State);
    if ShaderDepth > 0 then TOSWShader(ShaderStack[ShaderDepth]).SetGLState(State)
    else glEnable(cOSWStateToGLEnum[State]);
  end;
end;
{ @end $88F0F0 }

{ @routine $88F148 TOSWStateCache_UnSetGLState }
procedure TOSWStateCache.UnSetGLState(State: TOSWState);
begin
  if (State in EnabledStates) then
  begin
    Exclude(EnabledStates, State);
    if ShaderDepth > 0 then TOSWShader(ShaderStack[ShaderDepth]).UnSetGLState(State)
    else glDisable(cOSWStateToGLEnum[State]);
  end;
end;
{ @end $88F148 }

{ @routine $88F1A0 TOSWStateCache_AppliedShader }
function TOSWStateCache.AppliedShader: TOSWUpdateAbleComponent;
begin
  if ShaderDepth > 0 then Result := ShaderStack[ShaderDepth]
  else Result := nil;
end;
{ @end $88F1A0 }

{ @routine $88F1B8 TOSWStateCache_ApplyShader }
procedure TOSWStateCache.ApplyShader(Shader: TOSWUpdateAbleComponent; RCI: Pointer; Sender: TObject);
begin
  if not TOSWShader(Shader).IsEqual(TOSWShader(AppliedShader)) then
  begin
    if (AppliedShader <> nil) and TOSWShader(ShaderStack[ShaderDepth]).ShaderActive then
    begin
      TOSWShader(ShaderStack[ShaderDepth]).PushUniform;
      TOSWShader(ShaderStack[ShaderDepth]).UnApply(TRenderContextInfo(RCI^));
    end;
    Inc(ShaderDepth);
    ShaderStack[ShaderDepth] := Shader;
    TOSWShader(Shader).Apply(TRenderContextInfo(RCI^), Sender);
  end;
end;
{ @end $88F1B8 }

{ @routine $88F244 TOSWStateCache_UnApplyShader }
function TOSWStateCache.UnApplyShader(Shader: TOSWUpdateAbleComponent; RCI: Pointer): Boolean;
begin
  if TOSWShader(Shader).IsEqual(TOSWShader(AppliedShader)) then
  begin
    if TOSWShader(ShaderStack[ShaderDepth]).ShaderActive then
      TOSWShader(ShaderStack[ShaderDepth]).UnApply(TRenderContextInfo(RCI^));
    Dec(ShaderDepth);
  end;
  if ShaderDepth > 0 then
  begin
    TOSWShader(ShaderStack[ShaderDepth]).PopUniform;
    TOSWShader(ShaderStack[ShaderDepth]).Apply(TRenderContextInfo(RCI^), Self);
  end;
end;
{ @end $88F244 }

{ @routine $88F2B8 TOSWStateCache_BindedFBOHandle }
function TOSWStateCache.BindedFBOHandle: TOSWFBOHandle;
begin
  if FramebufferDepth > 0 then Result := FramebufferStack[FramebufferDepth]
  else Result := nil;
end;
{ @end $88F2B8 }

{ @routine $88F2D0 TOSWStateCache_BindFBOHandle }
procedure TOSWStateCache.BindFBOHandle(Buffer: TOSWFBOHandle);
begin
  if Buffer <> BindedFBOHandle then
  begin
    if BindedFBOHandle <> nil then BindedFBOHandle.Unbind;
    FramebufferDepth := FramebufferDepth + 1;
    FramebufferStack[FramebufferDepth] := Buffer;
    Buffer.Bind;
  end;
end;
{ @end $88F2D0 }

{ @routine $88F318 TOSWStateCache_UnbindFBOHandle }
procedure TOSWStateCache.UnbindFBOHandle(Buffer: TOSWFBOHandle);
begin
  if Buffer = BindedFBOHandle then
  begin
    FramebufferStack[FramebufferDepth].Unbind;
    Dec(FramebufferDepth);
  end;
  if FramebufferDepth > 0 then FramebufferStack[FramebufferDepth].Bind;
end;
{ @end $88F318 }

{ @routine $88F35C TOSWStateCache_SetGLPolygonMode }
procedure TOSWStateCache.SetGLPolygonMode(Face, Mode: Cardinal);
begin
  case Face of
    $0404:
      if {$IFDEF FPC}(not FPolygonModeSynced) or {$ENDIF}(Mode <> FrontPolygonMode) then
      begin
        FrontPolygonMode := Mode;
        glPolygonMode(Face, Mode);
      end;
    $0405:
      if {$IFDEF FPC}(not FPolygonModeSynced) or {$ENDIF}(Mode <> BackPolygonMode) then
      begin
        BackPolygonMode := Mode;
        glPolygonMode(Face, Mode);
      end;
    $0408:
      if {$IFDEF FPC}(not FPolygonModeSynced) or {$ENDIF}(Mode <> FrontPolygonMode) or (Mode <> BackPolygonMode) then
      begin
        FrontPolygonMode := Mode;
        BackPolygonMode := Mode;
        glPolygonMode(Face, Mode);
        {$IFDEF FPC}
        FPolygonModeSynced := True;
        {$ENDIF}
      end;
  end;
end;
{ @end $88F35C }

procedure TOSWStateCache.RestoreGLPolygonMode(Face: Cardinal);
begin
  case Face of
    $0404: glPolygonMode(Face, FrontPolygonMode);
    $0405: glPolygonMode(Face, BackPolygonMode);
    $0408:
      begin
        BackPolygonMode := FrontPolygonMode;
        glPolygonMode(Face, FrontPolygonMode);
        {$IFDEF FPC}
        FPolygonModeSynced := True;
        {$ENDIF}
      end;
  end;
end;

{ @routine $88F3C4 TOSWStateCache_ResetGLPolygonMode }
procedure TOSWStateCache.ResetGLPolygonMode;
begin
  {$IFDEF FPC}
  if (not FPolygonModeSynced) or (FrontPolygonMode <> $1B02) or (BackPolygonMode <> $1B02) then
  begin
    FrontPolygonMode := $1B02;
    BackPolygonMode := $1B02;
    glPolygonMode($0408, $1B02);
    FPolygonModeSynced := True;
  end;
  {$ELSE}
  FrontPolygonMode := $1B02;
  BackPolygonMode := FrontPolygonMode;
  glPolygonMode($0408, FrontPolygonMode);
  {$ENDIF}
end;
{ @end $88F3C4 }

{ @routine $88F3E8 TOSWStateCache_SetGLMaterialColors }
procedure TOSWStateCache.SetGLMaterialColors(Face: Cardinal; const Emission, Ambient, Diffuse, Specular: TVector; Shininess: Integer);
var
  Side: Integer;
begin
  Side := Face - $0404;
  {$IFDEF FPC}
  if (not FMaterialSynced) or (Shininess <> FMaterialShininess[Side]) then
  begin
    glMateriali(Face, $1601, Shininess);
    FMaterialShininess[Side] := Shininess;
  end;
  if (not FMaterialSynced) or (not AffineVectorEquals(FMaterialColors[Side].Emission, Emission)) then
  begin
    glMaterialfv(Face, $1600, @Emission);
    FMaterialColors[Side].Emission := Emission;
  end;
  if (not FMaterialSynced) or (not AffineVectorEquals(FMaterialColors[Side].Ambient, Ambient)) then
  begin
    glMaterialfv(Face, $1200, @Ambient);
    FMaterialColors[Side].Ambient := Ambient;
  end;
  if (not FMaterialSynced) or (not Vec4Equal(FMaterialColors[Side].Diffuse, Diffuse)) then
  begin
    glMaterialfv(Face, $1201, @Diffuse);
    FMaterialColors[Side].Diffuse := Diffuse;
  end;
  if (not FMaterialSynced) or (not AffineVectorEquals(FMaterialColors[Side].Specular, Specular)) then
  begin
    glMaterialfv(Face, $1202, @Specular);
    FMaterialColors[Side].Specular := Specular;
  end;
  {$ELSE}
  if Shininess <> FMaterialShininess[Side] then
  begin
    glMateriali(Face, $1601, Shininess);
    FMaterialShininess[Side] := Shininess;
  end;
  if not AffineVectorEquals(FMaterialColors[Side].Emission, Emission) then
  begin
    glMaterialfv(Face, $1600, @Emission);
    SetVector(FMaterialColors[Side].Emission, Emission);
  end;
  if not AffineVectorEquals(FMaterialColors[Side].Ambient, Ambient) then
  begin
    glMaterialfv(Face, $1200, @Ambient);
    SetVector(FMaterialColors[Side].Ambient, Ambient);
  end;
  if not VectorEquals(FMaterialColors[Side].Diffuse, Diffuse) then
  begin
    glMaterialfv(Face, $1201, @Diffuse);
    SetVector(FMaterialColors[Side].Diffuse, Diffuse);
  end;
  if not AffineVectorEquals(FMaterialColors[Side].Specular, Specular) then
  begin
    glMaterialfv(Face, $1202, @Specular);
    SetVector(FMaterialColors[Side].Specular, Specular);
  end;
  {$ENDIF}
end;
{ @end $88F3E8 }

{ @routine $88F4EC TOSWStateCache_SetBothMaterialColors }
procedure TOSWStateCache.SetGLMaterialColors(const Emission, Ambient, Diffuse, Specular: TVector; Shininess: Integer); // @identity SetBothMaterialColors
begin
  {$IFDEF FPC}
  if (not FMaterialSynced) or (Shininess <> FMaterialShininess[0]) or (Shininess <> FMaterialShininess[1]) then
  begin
    glMateriali($0408, $1601, Shininess);
    FMaterialShininess[0] := Shininess;
    FMaterialShininess[1] := Shininess;
  end;
  if (not FMaterialSynced) or (not Vec4Equal(FMaterialColors[0].Emission, Emission)) or
     (not Vec4Equal(FMaterialColors[1].Emission, Emission)) then
  begin
    glMaterialfv($0408, $1600, @Emission);
    FMaterialColors[0].Emission := Emission;
    FMaterialColors[1].Emission := Emission;
  end;
  if (not FMaterialSynced) or (not Vec4Equal(FMaterialColors[0].Ambient, Ambient)) or
     (not Vec4Equal(FMaterialColors[1].Ambient, Ambient)) then
  begin
    glMaterialfv($0408, $1200, @Ambient);
    FMaterialColors[0].Ambient := Ambient;
    FMaterialColors[1].Ambient := Ambient;
  end;
  if (not FMaterialSynced) or (not Vec4Equal(FMaterialColors[0].Diffuse, Diffuse)) or
     (not Vec4Equal(FMaterialColors[1].Diffuse, Diffuse)) then
  begin
    glMaterialfv($0408, $1201, @Diffuse);
    FMaterialColors[0].Diffuse := Diffuse;
    FMaterialColors[1].Diffuse := Diffuse;
  end;
  if (not FMaterialSynced) or (not Vec4Equal(FMaterialColors[0].Specular, Specular)) or
     (not Vec4Equal(FMaterialColors[1].Specular, Specular)) then
  begin
    glMaterialfv($0408, $1202, @Specular);
    FMaterialColors[0].Specular := Specular;
    FMaterialColors[1].Specular := Specular;
  end;
  FMaterialSynced := True;
  {$ELSE}
  glMateriali($0408, $1601, Shininess);
  FMaterialShininess[0] := Shininess;
  FMaterialShininess[1] := Shininess;
  glMaterialfv($0408, $1600, @Emission);
  SetVector(FMaterialColors[0].Emission, Emission);
  SetVector(FMaterialColors[1].Emission, Emission);
  glMaterialfv($0408, $1200, @Ambient);
  SetVector(FMaterialColors[0].Ambient, Ambient);
  SetVector(FMaterialColors[1].Ambient, Ambient);
  glMaterialfv($0408, $1201, @Diffuse);
  SetVector(FMaterialColors[0].Diffuse, Diffuse);
  SetVector(FMaterialColors[1].Diffuse, Diffuse);
  glMaterialfv($0408, $1202, @Specular);
  SetVector(FMaterialColors[0].Specular, Specular);
  SetVector(FMaterialColors[1].Specular, Specular);
  {$ENDIF}
end;
{ @end $88F4EC }

{ @routine $88F5C0 TOSWStateCache_SetGLMaterialEmissionColor }
procedure TOSWStateCache.SetGLMaterialEmissionColor(Face: Cardinal; const Color: TVector);
var
  Side: Integer;
begin
  Side := Face - $0404;
  if {$IFDEF FPC}(not FMaterialSynced) or {$ENDIF}(not AffineVectorEquals(FMaterialColors[Side].Emission, Color)) then
  begin
    glMaterialfv(Face, $1600, @Color);
    {$IFDEF FPC}
    FMaterialColors[Side].Emission := Color;
    {$ELSE}
    SetVector(FMaterialColors[Side].Emission, Color);
    {$ENDIF}
  end;
end;
{ @end $88F5C0 }

{ @routine $88F608 TOSWStateCache_SetGLMaterialAmbientColor }
procedure TOSWStateCache.SetGLMaterialAmbientColor(Face: Cardinal; const Color: TVector);
var
  Side: Integer;
begin
  Side := Face - $0404;
  if {$IFDEF FPC}(not FMaterialSynced) or {$ENDIF}(not AffineVectorEquals(FMaterialColors[Side].Ambient, Color)) then
  begin
    glMaterialfv(Face, $1200, @Color);
    {$IFDEF FPC}
    FMaterialColors[Side].Ambient := Color;
    {$ELSE}
    SetVector(FMaterialColors[Side].Ambient, Color);
    {$ENDIF}
  end;
end;
{ @end $88F608 }

{ @routine $88F650 TOSWStateCache_SetGLMaterialDiffuseColor }
procedure TOSWStateCache.SetGLMaterialDiffuseColor(Face: Cardinal; const Color: TVector);
var
  Side: Integer;
begin
  Side := Face - $0404;
  if {$IFDEF FPC}(not FMaterialSynced) or (not Vec4Equal(FMaterialColors[Side].Diffuse, Color)){$ELSE}not VectorEquals(FMaterialColors[Side].Diffuse, Color){$ENDIF} then
  begin
    glMaterialfv(Face, $1201, @Color);
    {$IFDEF FPC}
    FMaterialColors[Side].Diffuse := Color;
    {$ELSE}
    SetVector(FMaterialColors[Side].Diffuse, Color);
    {$ENDIF}
  end;
end;
{ @end $88F650 }

{ @routine $88F698 TOSWStateCache_SetGLMaterialSpecularColor }
procedure TOSWStateCache.SetGLMaterialSpecularColor(Face: Cardinal; const Color: TVector);
var
  Side: Integer;
begin
  Side := Face - $0404;
  if {$IFDEF FPC}(not FMaterialSynced) or {$ENDIF}(not AffineVectorEquals(FMaterialColors[Side].Specular, Color)) then
  begin
    glMaterialfv(Face, $1202, @Color);
    {$IFDEF FPC}
    FMaterialColors[Side].Specular := Color;
    {$ELSE}
    SetVector(FMaterialColors[Side].Specular, Color);
    {$ENDIF}
  end;
end;
{ @end $88F698 }

{ @routine $88F6E0 TOSWStateCache_SetGLMaterialAlphaChannel }
procedure TOSWStateCache.SetGLMaterialAlphaChannel(Face: Cardinal; Alpha: Single);
var
  Side: Integer;
begin
  Side := Face - $0404;
  if {$IFDEF FPC}(not FMaterialSynced) or {$ENDIF}(FMaterialColors[Side].Diffuse[3] <> Alpha) then
  begin
    FMaterialColors[Side].Diffuse[3] := Alpha;
    glMaterialfv(Face, $1201, @FMaterialColors[Side].Diffuse);
  end;
end;
{ @end $88F6E0 }

{ @routine $88F720 TOSWStateCache_SetGLMaterialShininess }
procedure TOSWStateCache.SetGLMaterialShininess(Face: Cardinal; Shininess: Integer);
var
  Side: Integer;
begin
  Side := Face - $0404;
  if {$IFDEF FPC}(not FMaterialSynced) or {$ENDIF}(Shininess <> FMaterialShininess[Side]) then
  begin
    glMateriali(Face, $1601, Shininess);
    FMaterialShininess[Side] := Shininess;
  end;
end;
{ @end $88F720 }

procedure TOSWStateCache.GetGLMaterialColors(Face: Cardinal; var Emission, Ambient, Diffuse, Specular: TVector; var Shininess: Integer);
var
  Side: Integer;
begin
  Side := Face - $0404;
  Shininess := FMaterialShininess[Side];
  SetVector(Emission, FMaterialColors[Side].Emission);
  SetVector(Ambient, FMaterialColors[Side].Ambient);
  SetVector(Diffuse, FMaterialColors[Side].Diffuse);
  SetVector(Specular, FMaterialColors[Side].Specular);
end;

{ @routine $88F750 TOSWStateCache_GetGLMaterialEmissionColor }
function TOSWStateCache.GetGLMaterialEmissionColor(Face: Cardinal): TVector;
begin
  SetVector(Result, FMaterialColors[Face - $0404].Emission);
end;
{ @end $88F750 }

{ @routine $88F764 TOSWStateCache_GetGLMaterialAmbientColor }
function TOSWStateCache.GetGLMaterialAmbientColor(Face: Cardinal): TVector;
begin
  SetVector(Result, FMaterialColors[Face - $0404].Ambient);
end;
{ @end $88F764 }

{ @routine $88F778 TOSWStateCache_GetGLMaterialDiffuseColor }
function TOSWStateCache.GetGLMaterialDiffuseColor(Face: Cardinal): TVector;
begin
  SetVector(Result, FMaterialColors[Face - $0404].Diffuse);
end;
{ @end $88F778 }

{ @routine $88F78C TOSWStateCache_GetGLMaterialSpecularColor }
function TOSWStateCache.GetGLMaterialSpecularColor(Face: Cardinal): TVector;
begin
  SetVector(Result, FMaterialColors[Face - $0404].Specular);
end;
{ @end $88F78C }

{ @routine $88F7A0 TOSWStateCache_GetGLMaterialAlphaChannel }
function TOSWStateCache.GetGLMaterialAlphaChannel(Face: Cardinal): Single;
begin
  Result := FMaterialColors[Face - $0404].Diffuse[3];
end;
{ @end $88F7A0 }

{ @routine $88F7B4 TOSWStateCache_GetGLMaterialShininess }
function TOSWStateCache.GetGLMaterialShininess(Face: Cardinal): Integer;
begin
  Result := FMaterialShininess[Face - $0404];
end;
{ @end $88F7B4 }

{ @routine $88F7BC TOSWStateCache_ResetGLMaterialColors }
procedure TOSWStateCache.ResetGLMaterialColors;
const
  clrBlack: TVector = (0, 0, 0, 1); // @addr $8FB1F4
  clrGray20: TVector = (0.2, 0.2, 0.2, 1); // @addr $8FB204
  clrGray80: TVector = (0.8, 0.8, 0.8, 1); // @addr $8FB214
begin
  {$IFDEF FPC}
  if not FMaterialSynced then
  begin
    glMaterialfv($0408, $1200, @clrGray20);
    glMaterialfv($0408, $1201, @clrGray80);
    glMaterialfv($0408, $1202, @clrBlack);
    glMaterialfv($0408, $1600, @clrBlack);
    glMateriali($0408, $1601, 0);
    FMaterialColors[0].Emission := clrBlack;
    FMaterialColors[1].Emission := clrBlack;
    FMaterialColors[0].Ambient := clrGray20;
    FMaterialColors[1].Ambient := clrGray20;
    FMaterialColors[0].Diffuse := clrGray80;
    FMaterialColors[1].Diffuse := clrGray80;
    FMaterialColors[0].Specular := clrBlack;
    FMaterialColors[1].Specular := clrBlack;
    FMaterialShininess[0] := 0;
    FMaterialShininess[1] := 0;
    FMaterialSynced := True;
  end
  else
  begin
    if (not Vec4Equal(FMaterialColors[0].Ambient, clrGray20)) or
       (not Vec4Equal(FMaterialColors[1].Ambient, clrGray20)) then
    begin
      glMaterialfv($0408, $1200, @clrGray20);
      FMaterialColors[0].Ambient := clrGray20;
      FMaterialColors[1].Ambient := clrGray20;
    end;
    if (not Vec4Equal(FMaterialColors[0].Diffuse, clrGray80)) or
       (not Vec4Equal(FMaterialColors[1].Diffuse, clrGray80)) then
    begin
      glMaterialfv($0408, $1201, @clrGray80);
      FMaterialColors[0].Diffuse := clrGray80;
      FMaterialColors[1].Diffuse := clrGray80;
    end;
    if (not Vec4Equal(FMaterialColors[0].Specular, clrBlack)) or
       (not Vec4Equal(FMaterialColors[1].Specular, clrBlack)) then
    begin
      glMaterialfv($0408, $1202, @clrBlack);
      FMaterialColors[0].Specular := clrBlack;
      FMaterialColors[1].Specular := clrBlack;
    end;
    if (not Vec4Equal(FMaterialColors[0].Emission, clrBlack)) or
       (not Vec4Equal(FMaterialColors[1].Emission, clrBlack)) then
    begin
      glMaterialfv($0408, $1600, @clrBlack);
      FMaterialColors[0].Emission := clrBlack;
      FMaterialColors[1].Emission := clrBlack;
    end;
    if (FMaterialShininess[0] <> 0) or (FMaterialShininess[1] <> 0) then
    begin
      glMateriali($0408, $1601, 0);
      FMaterialShininess[0] := 0;
      FMaterialShininess[1] := 0;
    end;
  end;
  glColor4fv(@clrWhite);
  {$ELSE}
  glMaterialfv($0408, $1200, @clrGray20);
  glMaterialfv($0408, $1201, @clrGray80);
  glMaterialfv($0408, $1202, @clrBlack);
  glMaterialfv($0408, $1600, @clrBlack);
  glMateriali($0408, $1601, 0);
  glColor4fv(@clrWhite);
  SetVector(FMaterialColors[0].Emission, clrBlack);
  SetVector(FMaterialColors[1].Emission, clrBlack);
  SetVector(FMaterialColors[0].Ambient, clrGray20);
  SetVector(FMaterialColors[1].Ambient, clrGray20);
  SetVector(FMaterialColors[0].Diffuse, clrGray80);
  SetVector(FMaterialColors[1].Diffuse, clrGray80);
  SetVector(FMaterialColors[0].Specular, clrBlack);
  SetVector(FMaterialColors[1].Specular, clrBlack);
  FMaterialShininess[0] := 0;
  FMaterialShininess[1] := 0;
  {$ENDIF}
end;
{ @end $88F7BC }

{ @routine $88F8A8 TOSWStateCache_SetGLCurrentTexture }
procedure TOSWStateCache.SetGLCurrentTexture(UnitIndex, Target, Texture: Integer);
begin
  if Texture <> FBoundTextures[UnitIndex] then
  begin
    glBindTexture(Target, Texture);
    FBoundTextures[UnitIndex] := Texture;
    Inc(vBindTextureCount);
  end;
end;
{ @end $88F8A8 }

function TOSWStateCache.GetGLCurrentTexture(UnitIndex: Integer): Integer;
begin
  Result := FBoundTextures[UnitIndex];
end;

{ @routine $88F8DC TOSWStateCache_ResetGLCurrentTexture }
procedure TOSWStateCache.ResetGLCurrentTexture;
var
  UnitIndex: Integer;
begin
  for UnitIndex := Low(FBoundTextures) to High(FBoundTextures) do
    FBoundTextures[UnitIndex] := High(Cardinal);
end;
{ @end $88F8DC }

{ @routine $88F8F0 TOSWStateCache_SetGLTextureMatrix }
procedure TOSWStateCache.SetGLTextureMatrix(const Matrix: TMatrix);
begin
  FTextureMatrixIdentity := False;
  glMatrixMode($1702);
  glLoadMatrixf(@Matrix);
  glMatrixMode($1700);
end;
{ @end $88F8F0 }

{ @routine $88F918 TOSWStateCache_MultGLTextureMatrix }
procedure TOSWStateCache.MultGLTextureMatrix(const Matrix: TMatrix);
begin
  FTextureMatrixIdentity := False;
  glMatrixMode($1702);
  glLoadMatrixf(@Matrix);
  glMatrixMode($1700);
end;
{ @end $88F918 }

{ @routine $88F940 TOSWStateCache_ResetGLTextureMatrix }
procedure TOSWStateCache.ResetGLTextureMatrix;
begin
  if not FTextureMatrixIdentity then
  begin
    glMatrixMode($1702);
    glLoadIdentity;
    glMatrixMode($1700);
    FTextureMatrixIdentity := True;
  end;
end;
{ @end $88F940 }

{ @routine $88F970 TOSWStateCache_InvertGLFrontFace }
procedure TOSWStateCache.InvertGLFrontFace;
begin
  FrontFaceCCW := not FrontFaceCCW;
  if FrontFaceCCW then glFrontFace($0901)
  else glFrontFace($0900);
  {$IFDEF FPC}
  FFrontFaceSynced := True;
  {$ENDIF}
end;
{ @end $88F970 }

{ @routine $88F99C TOSWStateCache_ResetGLFrontFace }
procedure TOSWStateCache.ResetGLFrontFace;
begin
  {$IFDEF FPC}
  if (not FFrontFaceSynced) or (not FrontFaceCCW) then
  begin
    glFrontFace($901);
    FrontFaceCCW := True;
    FFrontFaceSynced := True;
  end;
  {$ELSE}
  glFrontFace($901);
  FrontFaceCCW := True;
  {$ENDIF}
end;
{ @end $88F99C }

{ @routine $88F9B4 TOSWStateCache_SetGLFrontFaceCW }
procedure TOSWStateCache.SetGLFrontFaceCW;
begin
  if {$IFDEF FPC}(not FFrontFaceSynced) or {$ENDIF}FrontFaceCCW then
  begin
    glFrontFace($900);
    FrontFaceCCW := False;
    {$IFDEF FPC}
    FFrontFaceSynced := True;
    {$ENDIF}
  end;
end;
{ @end $88F9B4 }

{ @routine $88F9D4 TOSWStateCache_SetGLFrontFaceCCW }
procedure TOSWStateCache.SetGLFrontFaceCCW;
begin
  if {$IFDEF FPC}(not FFrontFaceSynced) or {$ENDIF}(not FrontFaceCCW) then
  begin
    glFrontFace($901);
    FrontFaceCCW := True;
    {$IFDEF FPC}
    FFrontFaceSynced := True;
    {$ENDIF}
  end;
end;
{ @end $88F9D4 }

{ @routine $88F9F4 TOSWStateCache_GetGLFrontFaceCCW }
function TOSWStateCache.GetGLFrontFaceCCW: Boolean;
begin
  Result := FrontFaceCCW;
end;
{ @end $88F9F4 }

{ @routine $88F9FC TOSWStateCache_ResetAll }
procedure TOSWStateCache.ResetAll;
begin
  {$IFDEF FPC}
  FPolygonModeSynced := False;
  FMaterialSynced := False;
  {$ENDIF}
  ResetGLPolygonMode;
  ResetGLMaterialColors;
  ResetGLCurrentTexture;
  ResetGLFrontFace;
end;
{ @end $88F9FC }

{$IFDEF FPC}
procedure TOSWStateCache.ResetAllTracked;
begin
  ResetGLPolygonMode;
  ResetGLMaterialColors;
  ResetGLCurrentTexture;
  ResetGLFrontFace;
end;
{$ENDIF}

{ @routine $88FA20 TOSWStateCache_ResetStates }
procedure TOSWStateCache.ResetStates;
begin
  {$IFDEF FPC}
  FPolygonModeSynced := False;
  FMaterialSynced := False;
  FFrontFaceSynced := False;
  {$ENDIF}
  ResetGLPolygonMode;
  ResetGLMaterialColors;
  ResetGLCurrentTexture;
  ResetGLTextureMatrix;
  ResetGLFrontFace;
end;
{ @end $88FA20 }

{ @routine $88FA48 TOSWStateCache_SetSpecialTag }
procedure TOSWStateCache.SetSpecialTag(Option: TOSWSpecialTag);
begin
  if not (Option in ShaderOptions) then
    Include(ShaderOptions, Option);
end;
{ @end $88FA48 }

{ @routine $88FA74 TOSWStateCache_UnsetSpecialTag }
procedure TOSWStateCache.UnsetSpecialTag(Option: TOSWSpecialTag);
begin
  if (Option in ShaderOptions) then
    Exclude(ShaderOptions, Option);
end;
{ @end $88FA74 }

{ @routine $88FAA0 TOSWStateCache_SetTexUnit }
procedure TOSWStateCache.SetTexUnit(Level: TOSWTexUnit);
begin
  if not (Level in ShaderTextureLevels) then
    Include(ShaderTextureLevels, Level);
end;
{ @end $88FAA0 }

procedure TOSWStateCache.UnsetTexUnit(Level: TOSWTexUnit);
begin
  if Level in ShaderTextureLevels then Exclude(ShaderTextureLevels, Level);
end;

{ @routine $88FACC TOSWStateCache_SetTextureMappingMode }
procedure TOSWStateCache.SetTextureMappingMode(const Value: Integer);
begin
  if FTextureMappingMode <> Value then
  begin
    FTextureMappingMode := Value;
    if ShaderDepth > 0 then TOSWShader(ShaderStack[ShaderDepth]).MappingModeChanged(FTextureMappingMode);
  end;
end;
{ @end $88FACC }

{ @routine $88FAF8 TOSWStateCache_SetDepthWriteMask }
procedure TOSWStateCache.SetDepthWriteMask(Value: Boolean);
begin
  if Value <> DepthWriteMask then
  begin
    DepthWriteMask := Value;
    glDepthMask(Value);
  end;
end;
{ @end $88FAF8 }

{ @routine $88FB14 TOSWStateCache_SetDepthFunc }
procedure TOSWStateCache.SetDepthFunc(Value: TComparisonFunction);
begin
  if Value <> DepthFunc then
  begin
    DepthFunc := Value;
    glDepthFunc(cOSWComparisonFunctionToGLEnum[Value]);
  end;
end;
{ @end $88FB14 }

procedure TOSWStateCache.SetDepthRange(ZNear, ZFar: Double);
begin
  if (FDepthRange[0] <> ZNear) or (FDepthRange[1] <> ZFar) then
  begin
    FDepthRange[0] := ZNear;
    FDepthRange[1] := ZFar;
    glDepthRange(ZNear, ZFar);
  end;
end;

function TOSWStateCache.GetDepthRangeFar: Double;
begin
  Result := FDepthRange[1];
end;

procedure TOSWStateCache.SetDepthRangeFar(Value: Double);
begin
  if FDepthRange[1] <> Value then
  begin
    FDepthRange[1] := Value;
    glDepthRange(FDepthRange[0], Value);
  end;
end;

function TOSWStateCache.GetDepthRangeNear: Double;
begin
  Result := FDepthRange[0];
end;

procedure TOSWStateCache.SetDepthRangeNear(Value: Double);
begin
  if FDepthRange[0] <> Value then
  begin
    FDepthRange[0] := Value;
    glDepthRange(Value, FDepthRange[1]);
  end;
end;

{ @routine $88FB34 TOSWStateCache_SetGLAlphaFunction }
procedure TOSWStateCache.SetGLAlphaFunction(Func: TComparisonFunction; Reference: Single);
begin
  if (Func <> AlphaFunction) or (AlphaReference <> Reference) then
  begin
    AlphaFunction := Func;
    AlphaReference := Reference;
    glAlphaFunc(cOSWComparisonFunctionToGLEnum[Func], Reference);
  end;
end;
{ @end $88FB34 }

{ @routine $88FB78 TOSWStateCache_SetBlendFunc }
procedure TOSWStateCache.SetBlendFunc(Source: TBlendFunction; Destination: TDstBlendFunction);
begin
  if (Source <> FBlendSource) or (Destination <> FBlendDestination) then
  begin
    FBlendSource := Source;
    FBlendDestination := Destination;
    BlendSourceAlpha := Source;
    BlendDestinationAlpha := Destination;
    glBlendFunc(cOSWBlendFunctionToGLEnum[Source], cOSWBlendFunctionToGLEnum[Destination]);
  end;
end;
{ @end $88FB78 }

procedure TOSWStateCache.SetBlendFuncSeparate(Source: TBlendFunction; Destination: TDstBlendFunction; SourceAlpha: TBlendFunction; DestinationAlpha: TDstBlendFunction);
begin
  if (Source <> FBlendSource) or (Destination <> FBlendDestination) or
     (SourceAlpha <> BlendSourceAlpha) or (DestinationAlpha <> BlendDestinationAlpha) then
    if GL_EXT_blend_func_separate then
    begin
      FBlendSource := Source;
      FBlendDestination := Destination;
      BlendSourceAlpha := SourceAlpha;
      BlendDestinationAlpha := DestinationAlpha;
      glBlendFuncSeparateEXT(cOSWBlendFunctionToGLEnum[Source], cOSWBlendFunctionToGLEnum[Destination],
        cOSWBlendFunctionToGLEnum[SourceAlpha], cOSWBlendFunctionToGLEnum[DestinationAlpha]);
    end;
end;

{ @routine $88FBC0 TOSWStateCache_SetLineWidth }
procedure TOSWStateCache.SetLineWidth(Value: Single);
begin
  if Value <> LineWidth then
  begin
    LineWidth := Value;
    glLineWidth(Value);
  end;
end;
{ @end $88FBC0 }

{ @routine $88FBE8 TOSWStateCache_SetLineStippleFactor }
procedure TOSWStateCache.SetLineStippleFactor(Value: Integer);
begin
  if LineStippleFactor <> Value then
  begin
    LineStippleFactor := Value;
    glLineStipple(Value, LineStipplePattern);
  end;
end;
{ @end $88FBE8 }

{ @routine $88FC08 TOSWStateCache_SetLineStipplePattern }
procedure TOSWStateCache.SetLineStipplePattern(Value: Word);
begin
  if LineStipplePattern <> Value then
  begin
    LineStipplePattern := Value;
    glLineStipple(LineStippleFactor, Value);
  end;
end;
{ @end $88FC08 }

{ @routine $88FC28 TOSWStateCache_SetCullFaceMode }
procedure TOSWStateCache.SetCullFaceMode(Value: TCullFaceMode);
begin
  if Value <> FCullFace then
  begin
    FCullFace := Value;
    glCullFace(cOSWCullFaceModeToGLEnum[Value]);
  end;
end;
{ @end $88FC28 }

procedure TOSWStateCache.SetPolygonOffsetFactor(Value: Single);
begin
  if PolygonFactor <> Value then
  begin
    PolygonFactor := Value;
    glPolygonOffset(Value, PolygonUnits);
  end;
end;

procedure TOSWStateCache.SetPolygonOffsetUnits(Value: Single);
begin
  if PolygonUnits <> Value then
  begin
    PolygonUnits := Value;
    glPolygonOffset(PolygonFactor, Value);
  end;
end;

{ @routine $88FC48 TOSWStateCache_SetPolygonOffset }
procedure TOSWStateCache.SetPolygonOffset(Factor, Units: Single);
begin
  if (Factor <> PolygonFactor) or (Units <> PolygonUnits) then
  begin
    PolygonFactor := Factor;
    PolygonUnits := Units;
    glPolygonOffset(Factor, Units);
  end;
end;
{ @end $88FC48 }

procedure TOSWStateCache.SetLineSmoothHint(Value: THintType);
begin
  if (FLineSmoothHint <> Value) then
  begin
    FLineSmoothHint := Value;
    glHint($C52, cOSWHintToGLEnum[Value]);
  end;
end;

procedure TOSWStateCache.SetPolygonSmoothHint(Value: THintType);
begin
  if (FPolygonSmoothHint <> Value) then
  begin
    FPolygonSmoothHint := Value;
    glHint($C53, cOSWHintToGLEnum[Value]);
  end;
end;

procedure TOSWStateCache.SetTextureCompressionHint(Value: THintType);
begin
  if (FTextureCompressionHint <> Value) then
  begin
    FTextureCompressionHint := Value;
    glHint($84EF, cOSWHintToGLEnum[Value]);
  end;
end;

procedure TOSWStateCache.SetFragmentShaderDerivitiveHint(Value: THintType);
begin
  if (FFragmentShaderDerivitiveHint <> Value) then
  begin
    FFragmentShaderDerivitiveHint := Value;
    glHint($8B8B, cOSWHintToGLEnum[Value]);
  end;
end;

procedure TOSWStateCache.SetMultisampleFilterHint(Value: THintType);
begin
  if GL_NV_multisample_filter_hint and (FMultisampleFilterHint <> Value) then
  begin
    FMultisampleFilterHint := Value;
    glHint($8534, cOSWHintToGLEnum[Value]);
  end;
end;

{ @routine $88FC8C TOSWStateCache_SetGLColorMaterial }
procedure TOSWStateCache.SetGLColorMaterial(Face, Mode: Cardinal);
begin
  if (Face <> ColorMaterialFace) or (Mode <> ColorMaterialMode) then
  begin
    ColorMaterialFace := Face;
    ColorMaterialMode := Mode;
    glColorMaterial(Face, Mode);
  end;
end;
{ @end $88FC8C }

procedure TOSWStateCache.ResetGLColorMaterial;
begin
  ColorMaterialFace := $0408;
  ColorMaterialMode := $1602;
  glColorMaterial(ColorMaterialFace, ColorMaterialMode);
end;

{ @routine $88FCB0 TOSWStateCache_SetScissorBox }
procedure TOSWStateCache.SetScissorBox(const Box: TVector4i);
begin
  if not VectorEquals(ScissorBox, Box) then
  begin
    ScissorBox := Box;
    glScissor(Box[0], Box[1], Box[2], Box[3]);
  end;
end;
{ @end $88FCB0 }

{ @routine $88FCEC TOSWStateCache_SetPointSize }
procedure TOSWStateCache.SetPointSize(Value: Single);
begin
  if Value <> FPointSize then
  begin
    FPointSize := Value;
    glPointSize(Value);
  end;
end;
{ @end $88FCEC }

{ @routine $88FD14 TOSWStateCache_SetLogicOpMode }
procedure TOSWStateCache.SetLogicOpMode(Value: TLogicOp);
begin
  if Value <> FLogicOperation then
  begin
    FLogicOperation := Value;
    glLogicOp(cOSWLogicOpToGLEnum[Value]);
  end;
end;
{ @end $88FD14 }

procedure TOSWStateCache.SetStencilFunc(Func: TComparisonFunction; Ref: Integer; Mask: Cardinal);
begin
  if (FStencilFunction <> Func) or (FStencilReference <> Ref) or (FStencilValueMask <> Mask) then
  begin
    FStencilFunction := Func;
    FStencilReference := Ref;
    FStencilValueMask := Mask;
    glStencilFunc(cOSWComparisonFunctionToGLEnum[Func], Ref, Mask);
  end;
end;

procedure TOSWStateCache.SetStencilOp(Fail, DepthFail, DepthPass: TStencilOp);
begin
  if (FStencilFail <> Fail) or (FStencilDepthFail <> DepthFail) or (FStencilDepthPass <> DepthPass) then
  begin
    FStencilFail := Fail;
    FStencilDepthFail := DepthFail;
    FStencilDepthPass := DepthPass;
    glStencilOp(cOSWStencilOpToGLEnum[Fail], cOSWStencilOpToGLEnum[DepthFail], cOSWStencilOpToGLEnum[DepthPass]);
  end;
end;

procedure TOSWStateCache.SetStencilClearValue(Value: Cardinal);
begin
  if FStencilClearValue <> Value then
  begin
    FStencilClearValue := Value;
    glClearStencil(Value);
  end;
end;

procedure TOSWStateCache.SetColorClearValue(const Value: TVector);
begin
  if not VectorEquals(Value, FColorClearValue) then
  begin
    FColorClearValue := Value;
    glClearColor(Value[0], Value[1], Value[2], Value[3]);
  end;
end;

procedure TOSWStateCache.SetDepthClearValue(Value: Single);
begin
  if FDepthClearValue <> Value then
  begin
    FDepthClearValue := Value;
    glClearDepth(Value);
  end;
end;

{ @routine $88FD34 TOSWStateCache_GetTextureStateByEnum }
function TOSWStateCache.GetTextureStateByEnum(Target: Cardinal): TOSWState;
const
  TextureTargets: array[stTexture1D..stTextureRect] of Cardinal = ($0DE0, $0DE1, $8513, $84F5); // @addr $8FB224
var
  State: TOSWState;
begin
  Result := stTexture2D;
  for State := Low(TextureTargets) to High(TextureTargets) do
    if Target = TextureTargets[State] then
    begin
      Result := State;
      Break;
    end;
end;
{ @end $88FD34 }

// @unit-initialization $88FD88
// @unit-finalization $88FD58
initialization
finalization
end.
