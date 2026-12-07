unit OSWState;

{ XDecal revision companion: the OSW fork of GLScene's GLState. Unit evidence: IDR names the code segment _Unit104;
  the segment's TypeInfo record TPolygonMode (0x88ED00, right before the VMT) names OSWState as its EnumUnitName
  (owner decision Q-META12-1); the PACKAGEINFO unit list names OSWState.

  TOSWStateCache (VMT 0x88ED88, parent TObject, InstanceSize 0x194, no TypeInfo) with its complete field layout. The
  first fields are GLScene's TGLStateCache (names of GLScene 2004 GLState.pas); the OSW fork adds the others. Every
  offset is written by the native constructor 0x88ED9C (Create, virtual slot 0) or read/written by the routines of
  the segment 0x88ED9C..0x88FD58, with the widths given:
    04 the front/back material colours (two times four TVector; lea +14/+24/+34/+44/+54/+64/+74), 84/88 the two
    shininess dwords, 8C the state set (dword bt/bts/btr), 90 the eight texture handles (indexed dwords, reset to -1
    by 0x88F8DC, compared by 0x88F8A8), B0/B4 the polygon modes of the front and back faces (dwords compared with
    the requested mode by 0x88F35C, default GL_FILL by 0x88F3C4), B8 GLScene's FFrontFaceCCW (Create := True; toggled
    by InvertGLFrontFace 0x88F970, set by ResetGLFrontFace 0x88F99C), B9 GLScene's FTextureMatrixIsIdenty (byte),
    BC and C0 dwords, C4 eight dwords (cleared with the shaders by Create's loop), E4 the shader level (dword), E8 the
    eight shaders (the level's shader receives the state calls, round 228 ForceUnSetGLState 0x88F088), 108/109 two
    1-byte sets of 0..7 (Create copies the code constant 0x88EF54; bt/bts/btr after a range check of the element),
    10C a dword (Create := -1), 110 a dword (the render context users compare it with 1 through GLStates, e.g. 0x8139E6
    (XHeightField), 0x581207, 0x826790, and 0x8577A5/0x8577D8 write it), 114/115 two bytes (Create := 1 and 2), 118/120 two Doubles (Create := 0.0 and 1.0,
    written as dword pairs), 128 a byte compared with the alpha function and 12C the Single reference value
    (0x88FB34), 130..133 four Booleans (1, 1, 0, 0), 134 a Single (1.0), 138 a dword (1), 13C a Word ($FFFF), 13E a
    byte (1), 140/144 dwords, 148..14C five bytes, 150/154 two GL enums (GL_FRONT_AND_BACK, GL_AMBIENT_AND_DIFFUSE),
    158 a TVector (compared with VectorEquals 0x4A3878 and copied by 0x88FCB0), 168 a Single (1.0), 16C/16D bytes
    (3, 1), 170 a dword (-1), 174 a dword, 178..17A bytes, 17C a dword, 180 a TVector (copied from a typed constant
    through the cell 0x8FBD00), 190 a Single (1.0).
  Field types follow the access widths; names other than GLScene's are descriptive (they do not reach the image).
  The shaders are OSWTexture's TOSWShader (parent TOSWUpdateAbleComponent), declared with that nearest declarable
  ancestor (owner decision B2): OSWTexture uses this unit. TGLState has the 28 elements of the native state-to-enum
  table (0x8FB0DC, the GL enables GL_ALPHA_TEST .. GL_DEPTH_CLAMP_NV), so TGLStates is a 4-byte set.

  Methods: InvertGLFrontFace 0x88F970 and ResetGLFrontFace 0x88F99C (GLScene names) as placeholders bound to the
  native bodies (owner decision V1); the other methods are outside this description. }

interface

uses OSWVectorTypes, OSWMisc;

type
  TGLState = (stAlphaTest, stAutoNormal, stBlend, stColorMaterial, stCullFace, stDepthTest, stDither, stFog,
    stLighting, stLineSmooth, stLineStipple, stIndexLogicOp, stColorLogicOp, stNormalize, stPointSmooth,
    stPolygonSmooth, stPolygonStipple, stScissorTest, stStencilTest, stTexture1D, stTexture2D, stTextureCubeMap,
    stTextureRect, stClipPlane0, stPolygonOffsetPoint, stPolygonOffsetLine, stPolygonOffsetFill, stDepthClamp);
  TGLStates = set of TGLState;

  TOSWStateCache = class(TObject)
  private
    FFrontBackColors: array[0..1, 0..3] of TVector;     { 04 }
    FFrontBackShininess: array[0..1] of Integer;        { 84 }
    FStates: TGLStates;                                 { 8C }
    FTextureHandle: array[0..7] of Integer;             { 90 }
    FLastFrontMode, FLastBackMode: Cardinal;            { B0, B4 }
    FFrontFaceCCW: Boolean;                             { B8 }
    FTextureMatrixIsIdenty: Boolean;                    { B9 }
    FValueBC: Integer;                                  { BC }
    FValueC0: Integer;                                  { C0 }
    FValuesC4: array[0..7] of Integer;                  { C4 }
    FShaderLevel: Integer;                              { E4 }
    FShaders: array[0..7] of TOSWUpdateAbleComponent;   { E8 }
    FSet108: set of 0..7;                               { 108 }
    FSet109: set of 0..7;                               { 109 }
    FValue10C: Integer;                                 { 10C }
    FValue110: Integer;                                 { 110 }
    FByte114: Byte;                                     { 114 }
    FByte115: Byte;                                     { 115 }
    FDepthNear: Double;                                 { 118 }
    FDepthFar: Double;                                  { 120 }
    FAlphaFunction: Byte;                               { 128 }
    FAlphaReference: Single;                            { 12C }
    FFlag130, FFlag131, FFlag132, FFlag133: Boolean;    { 130..133 }
    FSingle134: Single;                                 { 134 }
    FValue138: Integer;                                 { 138 }
    FWord13C: Word;                                     { 13C }
    FFlag13E: Boolean;                                  { 13E }
    FValue140: Integer;                                 { 140 }
    FValue144: Integer;                                 { 144 }
    FFlag148, FFlag149, FFlag14A, FFlag14B, FFlag14C: Boolean;   { 148..14C }
    FColorMaterialFace: Cardinal;                       { 150 }
    FColorMaterialMode: Cardinal;                       { 154 }
    FVector158: TVector;                                { 158 }
    FSingle168: Single;                                 { 168 }
    FByte16C: Byte;                                     { 16C }
    FByte16D: Byte;                                     { 16D }
    FValue170: Integer;                                 { 170 }
    FValue174: Integer;                                 { 174 }
    FFlag178, FFlag179, FFlag17A: Boolean;              { 178..17A }
    FValue17C: Integer;                                 { 17C }
    FVector180: TVector;                                { 180 }
    FSingle190: Single;                                 { 190 }
  public
    procedure dep_0088F970;   { InvertGLFrontFace }
    procedure dep_0088F99C;   { ResetGLFrontFace }
  end;

implementation

procedure TOSWStateCache.dep_0088F970; begin end;
procedure TOSWStateCache.dep_0088F99C; begin end;

end.
