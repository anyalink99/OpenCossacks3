unit OSWState;

interface

uses OSWBase;

type
  TDeclType1224 = record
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
    FField0466: array[0..1] of TDeclType1224;
    FField0470: array[0..1] of Integer;
    Member0085: TOSWStates;
    FField0143: array[0..7] of Integer;
    Member0709: Cardinal;
    Member0022: Cardinal;
    Member0708: Boolean;
    FField0855: Boolean;
    FField0854: Integer;
    Member0671: Integer;
    Member0672: array[1..8] of TOSWFBOHandle;
    Member1173: Integer;
    Member1181: array[1..8] of TOSWUpdateAbleComponent;
    Member1179: TOSWSpecialTags;
    Member1183: TOSWTexUnits;
    Member0039: Integer;
    DrawState: Integer;
    Member0071: Boolean;
    Member0070: TComparisonFunction;
    FField0219: array[0..1] of Double;
    AlphaFunction: TComparisonFunction;
    Member0008: Single;
    FBlendSource: TBlendFunction;
    Member0029: TBlendFunction;
    FField0126: TDstBlendFunction;
    Member0024: TDstBlendFunction;
    LineWidth: Single;
    LineStippleFactor: Integer;
    LineStipplePattern: Word;
    FCullFace: TCullFaceMode;
    Member1107: Single;
    Member1108: Single;
    FField0853: THintType;
    FField0608: THintType;
    FField0320: THintType;
    FField0427: THintType;
    FField0512: THintType;
    ColorMaterialFace: Cardinal;
    Member0055: Cardinal;
    Member1158: TVector4i;
    FPointSize: Single;
    FField0434: TLogicOp;
    FStencilFunction: TComparisonFunction;
    FField0815: Cardinal;
    FField0814: Integer;
    FField0813: TStencilOp;
    FField0811: TStencilOp;
    FField0812: TStencilOp;
    FField0810: Cardinal;
    FField0172: TVector;
    FField0218: Single;
  end;

implementation

end.
