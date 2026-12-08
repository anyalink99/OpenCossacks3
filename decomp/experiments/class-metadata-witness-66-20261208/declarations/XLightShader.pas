unit XLightShader;

{ Classes of the native unit XLightShader (IDR method prefix XLightShader; detached class TypeInfo records) declared
  by the class witness routes. }

interface

uses OSWVectorTypes, OSWPersistentClasses, OSWVectorLists, OSWContext, OSWTexture;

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

  { Sixty-second route (class-metadata-witness-62, ANON17): the light shader. Published properties of the RTTI record
    (enumerations TypeInfo 0x857A9C / 0x857AE0 of unit XLightShader); FLoaded, FAppliedShaderTarget, FAppliedShaderID
    and the shader stack are descriptive (identifier not evidenced; role from code): the push routine 0x85ADE4 stores
    FAppliedShaderID at FShaderStack[FShaderStackCount] after the increment (up to 8), the pop routine 0x85AE08 reads
    it before the decrement, both as [Self + count * 4 + $9C]. declarations.json cites the native accesses. }
  TXShaderType = (stNone, stSM20, stSM30);
  TXShaderTarget = (stHF, stDef, stNon, stGrass, stDecal, stDecalCubeMap, stCustom);

  TXLightShader = class(TOSWShader)
  private
    FHFCustomShader20: TXCustomShader;             { 48 }
    FDefCustomShader20: TXCustomShader;            { 4C }
    FNoneCustomShader20: TXCustomShader;           { 50 }
    FGrassCustomShader20: TXCustomShader;          { 54 }
    FDecalCustomShader20: TXCustomShader;          { 58 }
    FDecalCubeMapCustomShader20: TXCustomShader;   { 5C }
    FCustomShaderLib20: TXCustomShaderLibrary;   { 60 }
    FHFCustomShader30: TXCustomShader;             { 64 }
    FDefCustomShader30: TXCustomShader;            { 68 }
    FNoneCustomShader30: TXCustomShader;           { 6C }
    FGrassCustomShader30: TXCustomShader;          { 70 }
    FDecalCustomShader30: TXCustomShader;          { 74 }
    FDecalCubeMapCustomShader30: TXCustomShader;   { 78 }
    FCustomShaderLib30: TXCustomShaderLibrary;   { 7C }
    FShaderLevel: TXShaderType;                  { 80 }
    FShaderTarget: TXShaderTarget;               { 81 }
    FShaderID: Integer;                          { 84 }
    FFileName: String;                           { 88 }
    FLoaded: Boolean;                            { 8C identifier not evidenced; role from code }
    FDirectShaderApplied: TXCustomShader;        { 90 }
    FAppliedShaderTarget: TXShaderTarget;        { 94 identifier not evidenced; role from code }
    FAppliedShaderID: Integer;                   { 98 identifier not evidenced; role from code }
    FShaderStackCount: Integer;                  { 9C identifier not evidenced; role from code }
    FShaderStack: array[1..8] of Integer;        { A0 identifier not evidenced; role from code }
    FCondition: TXCustomShaderEnv;               { C0 }
    procedure dep_0085AB08(Value: TXShaderType);
    procedure dep_0085AB7C(Value: TXShaderTarget);
    function dep_0085AC30: TXCustomShader;
    function dep_0085ABF8: TXCustomShader;
    function dep_0085AAE4: Boolean;
  published
    property ShaderLevel: TXShaderType read FShaderLevel write dep_0085AB08 nodefault;
    property ShaderTarget: TXShaderTarget read FShaderTarget write dep_0085AB7C nodefault;
    property ShaderID: Integer read FShaderID write FShaderID nodefault;
    property CurrentShader: TXCustomShader read dep_0085AC30;
    property AppliedShader: TXCustomShader read dep_0085ABF8;
    property DirectShaderApplied: TXCustomShader read FDirectShaderApplied;
    property GLSLSupport: Boolean read dep_0085AAE4;
    property HFCustomShader20: TXCustomShader read FHFCustomShader20;
    property DefCustomShader20: TXCustomShader read FDefCustomShader20;
    property NoneCustomShader20: TXCustomShader read FNoneCustomShader20;
    property GrassCustomShader20: TXCustomShader read FGrassCustomShader20;
    property DecalCustomShader20: TXCustomShader read FDecalCustomShader20;
    property DecalCubeMapCustomShader20: TXCustomShader read FDecalCubeMapCustomShader20;
    property CustomShaderLib20: TXCustomShaderLibrary read FCustomShaderLib20;
    property HFCustomShader30: TXCustomShader read FHFCustomShader30;
    property DefCustomShader30: TXCustomShader read FDefCustomShader30;
    property NoneCustomShader30: TXCustomShader read FNoneCustomShader30;
    property GrassCustomShader30: TXCustomShader read FGrassCustomShader30;
    property DecalCustomShader30: TXCustomShader read FDecalCustomShader30;
    property DecalCubeMapCustomShader30: TXCustomShader read FDecalCubeMapCustomShader30;
    property CustomShaderLib30: TXCustomShaderLibrary read FCustomShaderLib30;
    property Condition: TXCustomShaderEnv read FCondition;
    property FileName: String read FFileName;
  end;

implementation

procedure TXLightShader.dep_0085AB08(Value: TXShaderType); begin end;
procedure TXLightShader.dep_0085AB7C(Value: TXShaderTarget); begin end;
function TXLightShader.dep_0085AC30: TXCustomShader; begin Result := nil; end;
function TXLightShader.dep_0085ABF8: TXCustomShader; begin Result := nil; end;
function TXLightShader.dep_0085AAE4: Boolean; begin Result := False; end;

end.
