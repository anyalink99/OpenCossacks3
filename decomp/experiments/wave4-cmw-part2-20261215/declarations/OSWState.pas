unit OSWState;

interface

uses OSWBase;

type
  TOSWMaterialColors = record
    Emission: TVector;
    Ambient: TVector;
    Diffuse: TVector;
    Specular: TVector;
  end;

  TOSWState = (stAlphaTest, stAutoNormal, stBlend, stColorMaterial, stCullFace, stDepthTest,
    stDither, stFog, stLighting, stLineSmooth, stLineStipple, stIndexLogicOp, stColorLogicOp,
    stNormalize, stPointSmooth, stPolygonSmooth, stPolygonStipple, stScissorTest, stStencilTest,
    stTexture1D, stTexture2D, stTextureCubeMap, stTextureRect, stClipPlane0, stPolygonOffsetPoint,
    stPolygonOffsetLine, stPolygonOffsetFill, stDepthClamp);
  TOSWStates = set of TOSWState;

  TOSWSpecialTag = (stagTangentSpace, stagHardwareSkinned, stagMultiTextured,
    stagDynamicUniforms, stagTexBones);
  TOSWSpecialTags = set of TOSWSpecialTag;

  TOSWTexUnit = (tu0, tu1, tu2, tu3, tu4, tu5, tu6, tu7);
  TOSWTexUnits = set of TOSWTexUnit;

  TComparisonFunction = (cfNever, cfAlways, cfLess, cfLEqual, cfEqual, cfGreater, cfNotEqual,
    cfGEqual);
  TBlendFunction = (bfZero, bfOne, bfSrcColor, bfOneMinusSrcColor, bfDstColor, bfOneMinusDstColor,
    bfSrcAlpha, bfOneMinusSrcAlpha, bfDstAlpha, bfOneMinusDstAlpha, bfConstantColor,
    bfOneMinusConstantColor, bfConstantAlpha, bfOneMinusConstantAlpha, bfSrcAlphaSat);
  TDstBlendFunction = bfZero..bfOneMinusConstantAlpha;
  TCullFaceMode = (cmFront, cmBack, cmFrontAndBack);
  THintType = (hintDontCare, hintFastest, hintNicest);
  TLogicOp = (loClear, loAnd, loAndReverse, loCopy, loAndInverted, loNoOp,
    loXOr, loOr, loNor, loEquiv, loInvert, loOrReverse, loCopyInverted,
    loOrInverted, loNAnd, loSet);
  TStencilOp = (soKeep, soZero, soReplace, soIncr, soDecr, soInvert, soIncrWrap, soDecrWrap);

  TOSWStateCache = class(TObject)
  public
    FMaterialColors: array[0..1] of TOSWMaterialColors;
    FMaterialShininess: array[0..1] of Integer;
    EnabledStates: TOSWStates;
    FBoundTextures: array[0..7] of Integer;
    FrontPolygonMode: Cardinal;
    BackPolygonMode: Cardinal;
    FrontFaceCCW: Boolean;
    FTextureMatrixIdentity: Boolean;
    FTextureMappingMode: Integer;
    FramebufferDepth: Integer;
    FramebufferStack: array[1..8] of TOSWFBOHandle;
    ShaderDepth: Integer;
    ShaderStack: array[1..8] of TOSWUpdateAbleComponent;
    ShaderOptions: TOSWSpecialTags;
    ShaderTextureLevels: TOSWTexUnits;
    BoneMatricesLocation: Integer;
    DrawState: Integer;
    DepthWriteMask: Boolean;
    DepthFunc: TComparisonFunction;
    FDepthRange: array[0..1] of Double;
    AlphaFunction: TComparisonFunction;
    AlphaReference: Single;
    FBlendSource: TBlendFunction;
    BlendSourceAlpha: TBlendFunction;
    FBlendDestination: TDstBlendFunction;
    BlendDestinationAlpha: TDstBlendFunction;
    LineWidth: Single;
    LineStippleFactor: Integer;
    LineStipplePattern: Word;
    FCullFace: TCullFaceMode;
    PolygonFactor: Single;
    PolygonUnits: Single;
    FTextureCompressionHint: THintType;
    FPolygonSmoothHint: THintType;
    FFragmentShaderDerivitiveHint: THintType;
    FLineSmoothHint: THintType;
    FMultisampleFilterHint: THintType;
    ColorMaterialFace: Cardinal;
    ColorMaterialMode: Cardinal;
    ScissorBox: TVector4i;
    FPointSize: Single;
    FLogicOperation: TLogicOp;
    FStencilFunction: TComparisonFunction;
    FStencilValueMask: Cardinal;
    FStencilReference: Integer;
    FStencilFail: TStencilOp;
    FStencilDepthFail: TStencilOp;
    FStencilDepthPass: TStencilOp;
    FStencilClearValue: Cardinal;
    FColorClearValue: TVector;
    FDepthClearValue: Single;
  end;

implementation

end.
