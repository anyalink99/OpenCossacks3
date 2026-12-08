unit XLightShader;

{ Classes of the native unit XLightShader (IDR method prefix XLightShader; detached class TypeInfo records) declared
  by the class witness routes. }

interface

uses OSWVectorTypes, OSWPersistentClasses, OSWVectorLists, OSWContext;

type
  { Eighth route (class-metadata-witness-8): own fields evidenced by the installed constructor of each class, which
    creates the persistent object list it stores. Methods are outside this description. }
  TXCustomShaderLibrary = class(TObject)
  private
    FItems: TPersistentObjectList;
  end;

  { Sixty-first route (class-metadata-witness-61, ANON17): the shader register set of the detached class TypeInfo
    0x857E8C (published ShaderRegisters; enumeration TypeInfo 0x857B48 / set TypeInfo 0x857BF8, unit XLightShader). }
  TXShaderRegister = (srShadowColor, srEyePos, srCameraMVM, srFogMode, srShadowed, srVertexColor, srTexShadow,
    srNewTime, srTexGen, srShadowSize, srPostProc);
  TXShaderRegisters = set of TXShaderRegister;

  { Sixty-first route: the shader classes of the unit. Names come from the published properties of TXCustomShader's
    detached class TypeInfo and the XML attributes of the load routines; other names are descriptive (identifier not
    evidenced; role from code). declarations.json cites the native accesses. Methods are outside this description. }
  TXCustomShader = class;

  TXDynamicUniform = class(TObject)
  private
    FIndex: Integer;                             { 04 }
    FValue: TMatrix;                             { 08 }
  end;

  TXDynamicUniforms = class(TObject)
  private
    FItems: TPersistentObjectList;               { 04 }
    FData: Pointer;                              { 08 identifier not evidenced; role from code }
  end;

  TXShaderUniform = class(TObject)
  private
    FShader: TXCustomShader;                     { 04 identifier not evidenced; role from code }
    FUniformType: Byte;                          { 08 type from access width; no stronger evidence }
    FName: String;                               { 0C }
    FValue: TMatrix;                             { 10 }
    FStatic: Boolean;                            { 50 }
    FRandom: Boolean;                            { 51 }
    FLocation: Integer;                          { 54 identifier not evidenced; role from code }
    FAbsMatrix: Boolean;                         { 58 }
    FBindOnStart: Boolean;                       { 59 }
    FBoneMatrices: Boolean;                      { 5A }
  end;

  TXCustomShader = class(TObject)
  private
    FProgramHandle: TOSWContextHandle;           { 04 TOSWProgramHandle in the game (B2) }
    FVertexProgram: String;                      { 08 }
    FFragmentProgram: String;                    { 0C }
    FShaderRegisters: TXShaderRegisters;         { 10 }
    FUniforms: TPersistentObjectList;            { 14 identifier not evidenced; role from code }
    FUsedTexLevels: TIntegerList;                { 18 }
    FChanged: Boolean;                           { 1C identifier not evidenced; role from code }
    FReady: Boolean;                             { 1D identifier not evidenced; role from code }
    FVertexProgramFileName: String;              { 20 }
    FFragmentProgramFileName: String;            { 24 }
    FTangentSpace: Boolean;                      { 28 }
    FBoneMatrices: Boolean;                      { 29 }
    FBoneMatricesCount: Integer;                 { 2C }
    FDecal: Boolean;                             { 30 }
    FApplied: Boolean;                           { 31 }
    FULShadowColor: Integer;                     { 34 }
    FULEyePos: Integer;                          { 38 }
    FULCameraMVM: Integer;                       { 3C }
    FULFogMode: Integer;                         { 40 }
    FULShadowed: Integer;                        { 44 }
    FULTexShadow: Integer;                       { 48 }
    FULVertexColor: Integer;                     { 4C }
    FULNewTime: Integer;                         { 50 }
    FULTexGen: Integer;                          { 54 }
    FULShadowSize: Integer;                      { 58 }
    FULPostProc: Integer;                        { 5C }
  end;

  { The shader environment of the light shader (TXLightShader.Condition): the values of the shader registers; names
    after the GLSL uniforms they feed (identifier not evidenced; role from code). }
  TXCustomShaderEnv = class(TObject)
  private
    FShadowColor: TVector;                       { 04 }
    FEyePos: TVector;                            { 14 }
    FCameraMVM: TMatrix;                         { 24 }
    FFogEnabled: Boolean;                        { 64 identifier not evidenced; role from code }
    FFogMode: Byte;                              { 65 type from access width; no stronger evidence }
    FShadowed: Boolean;                          { 66 }
    FVertexColor: Integer;                       { 68 }
    FTexShadow: Integer;                         { 6C }
    FNewTime: Single;                            { 70 }
    FTexGen: Integer;                            { 74 }
    FShadowSize: Integer;                        { 78 }
    FPostProc: array[0..5] of Single;            { 7C }
  end;

implementation

end.
