unit XLightShader;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWVectorTypes, OSWContext, OSWPersistentClasses, OSWVectorLists, OSWSerializer, OSWState, OSWTexture,
  OSWScene;

type
  TXCustomShaderEnv = class;
  TXDynamicUniform = class;
  TXDynamicUniforms = class;
  TXShaderUniform = class;
  TXCustomShader = class;
  TXCustomShaderLibrary = class;
  TXLightShader = class;
  TXShaderType = (stNone, stSM20, stSM30);
  TXShaderTarget = (stHF, stDef, stNon, stGrass, stDecal, stDecalCubeMap, stCustom);
  TXShaderRegister = (srShadowColor, srEyePos, srCameraMVM, srFogMode, srShadowed, srVertexColor, srTexShadow, srNewTime,
    srTexGen, srShadowSize, srPostProc);
  TXShaderRegisters = set of TXShaderRegister;
  TXShaderUniformType = (sut1i, sut1f, sut2f, sut3f, sut4f, sutMat4f);

  { InstanceSize 148 }
  TXCustomShaderEnv = class(TObject)
  public
    Color: TVector; // +4
    Unknown14: array[0..20] of Integer; // +14
    F68: Integer; // +68
    F6C: Integer; // +6C
    F70: Single; // +70
    F74: Integer; // +74
    F78: Integer; // +78
    F7C: array[0..5] of Single; // +7C
  end;

  { InstanceSize 72 }
  TXDynamicUniform = class(TObject)
  public
    FIndex: Integer; // +4
    Value: TMatrix; // +8
    constructor Create; // @009D5DC0
    procedure Assign(Source: TXDynamicUniform); // @009D5DFC
    procedure SaveToBinStream(Stream: TStream); // @009D5E14
    procedure LoadFromBinStream(Stream: TStream); // @009D5E44
    procedure LoadFromStruct(Node: TOSWParserStruct); // @009D5E74
    procedure SaveToStruct(Node: TOSWParserStruct); // @009D5F94
    procedure Random; // @009D6054
    procedure Set1f(Value: Single); // @009D6080
    procedure Set3f(const Value: TAffineVector); // @009D6090
    procedure Set4f(const Value: TVector); // @009D60A4
    function Get1i: Integer; // @009D60B4
    function Get3f: TAffineVector; // @009D60C0
    function Get16f: TMatrix; // @009D60D4
    property Index: Integer read FIndex write FIndex; // ?
  end;

  { InstanceSize 12 }
  TXDynamicUniforms = class(TObject)
  public
    FItems: TPersistentObjectList; // +4
    FOwner: TObject; // +8
    destructor Destroy; override; // @009D6124
    constructor Create; // @009D60E4
    procedure Assign(Source: TXDynamicUniforms); // @009D6158
    procedure AssignWithCompare(Source: TXDynamicUniforms); // @009D619C
    function IsSame(Other: TXDynamicUniforms): Boolean; // @009D6210
    procedure SaveToBinStream(Stream: TStream); // @009D6280
    procedure LoadFromBinStream(Stream: TStream); // @009D62D4
    procedure LoadFromStruct(Node: TOSWParserStruct); // @009D6314
    procedure SaveToStruct(Node: TOSWParserStruct); // @009D6358
    procedure Clear; // @009D63A4
    function Get(P0: Integer): TXDynamicUniform; // @009D63B0
    function Add: TXDynamicUniform; // @009D63BC
    function Count: Integer; // @009D63E0
    function IndexOf(AIndex: Integer): Integer; // @009D63E8
    function UniformOf(AIndex: Integer): TXDynamicUniform; // @009D6418
    property Items: TPersistentObjectList read FItems write FItems; // ?
    property Owner: TObject read FOwner write FOwner; // ?
  end;

  { InstanceSize 92 }
  TXShaderUniform = class(TObject)
  public
    FShader: TXCustomShader; // +4
    FUniformType: TXShaderUniformType; // +8
    FName: string; // +C
    Value: array[0..3] of TVector; // +10
    FStatic: Boolean; // +50
    FRandom: Boolean; // +51
    FLocation: Integer; // +54
    FAbsMatrix: Boolean; // +58
    FBindOnStart: Boolean; // +59
    FBoneMatrices: Boolean; // +5A
    destructor Destroy; override; // @009D650C
    function GetLocation: Integer; // @009D6440
    procedure SetName(const Value: string); // @009D6478
    constructor Create(P0: TXCustomShader); // @009D64A0
    procedure Apply(var rci: TRenderContextInfo); overload; // @009D6534
    procedure Apply(ADynamicUniform: TXDynamicUniform); overload; // @009D6698
    procedure ApplyDynamic(var rci: TRenderContextInfo); // @009D67C0
    procedure LoadFromStruct(Node: TOSWParserStruct); // @009D6910
    procedure SaveToStruct(AParserStruct: TOSWParserStruct); // @009D6C28
    property Location: Integer read GetLocation; // ?
    property Name: string read FName write SetName;
    property Shader: TXCustomShader read FShader write FShader; // ?
    property UniformType: TXShaderUniformType read FUniformType write FUniformType; // ?
  end;

  { InstanceSize 96 }
  TXCustomShader = class(TObject)
  public
    FProgram: TOSWProgramHandle; // +4
    FVertexProgram: string; // +8
    FFragmentProgram: string; // +C
    FRegisters: TXShaderRegisters; // +10
    FUniforms: TPersistentObjectList; // +14
    FUsedTexLevels: TIntegerList; // +18
    FCompileRequest: Boolean; // +1C
    F1D: Boolean; // +1D
    FVertexFile: string; // +20
    FFragmentFile: string; // +24
    FTangentSpace: Boolean; // +28
    FBoneMatrices: Boolean; // +29
    FBoneMatricesCount: Integer; // +2C
    FDecal: Boolean; // +30
    F31: Boolean; // +31
    Locations: array[0..10] of Integer; // +34
    destructor Destroy; override; // @009D6F6C
    constructor Create; // @009D6E88
    procedure SetVertexProgram(const Value: string); // @009D6FB0
    procedure SetFragmentProgram(const Value: string); // @009D6FC8
    procedure CreateProgram; // @009D6FE0
    procedure DestroyProgram; // @009D71D0
    procedure Clear; // @009D725C
    function AddUniform: TXShaderUniform; // @009D7314
    function GetUniformIndexByName(const Name: string): Integer; // @009D7338
    function GetUniformByIndex(Index: Integer): TXShaderUniform; // @009D7380
    function GetUniformsCount: Integer; // @009D73A4
    procedure DeleteUsedTexLevel(Level: Integer); // @009D73AC
    procedure ApplyUniforms(var rci: TRenderContextInfo; Env: TXCustomShaderEnv); // @009D73E4
    procedure Compile; // @009D7674
    procedure ReCompileRequest; // @009D7690
    procedure Apply(var rci: TRenderContextInfo; Env: TXCustomShaderEnv); // @009D7698
    procedure UnApply(var rci: TRenderContextInfo); // @009D7760
    procedure LoadFromStruct(AParserStruct: TOSWParserStruct); // @009D77D8
    procedure SaveToStruct(AParserStruct: TOSWParserStruct); // @009D7BCC
    procedure ApplyDynamicUniforms(Uniforms: TXDynamicUniforms); overload; // @009D7E7C
    procedure ApplyDynamicUniforms(var rci: TRenderContextInfo; Obj: TOSWBaseSceneObject); overload; // @009D7EFC
    property UniformIndexByName[const Name: string]: Integer read GetUniformIndexByName; // ?
    property UniformByIndex[Index: Integer]: TXShaderUniform read GetUniformByIndex; // ?
    property UniformsCount: Integer read GetUniformsCount; // ?
    property Registers: TXShaderRegisters read FRegisters write FRegisters; // ?
    property FragmentFile: string read FFragmentFile write FFragmentFile; // ?
    property FragmentProgram: string read FFragmentProgram write SetFragmentProgram;
    property UsedTexLevels: TIntegerList read FUsedTexLevels write FUsedTexLevels; // ?
    property Uniforms: TPersistentObjectList read FUniforms write FUniforms; // ?
    property VertexFile: string read FVertexFile write FVertexFile; // ?
    property VertexProgram: string read FVertexProgram write SetVertexProgram;
  end;

  { InstanceSize 8 }
  TXCustomShaderLibrary = class(TObject)
  public
    FItems: TPersistentObjectList; // +4
    destructor Destroy; overload; override; // @009D7FBC
    procedure ReCompile; // @009D7FF0
    procedure ReCompileRequest; // @009D801C
    function GetCustomShader(Index: Integer): TXCustomShader; // @009D8048
    procedure Clear; // @009D806C
    function Add: TXCustomShader; // @009D8078
    procedure Delete(Index: Integer); // @009D809C
    function Count: Integer; // @009D80CC
    procedure LoadFromStruct(Node: TOSWParserStruct); // @009D80D4
    procedure SaveToStruct(AParserStruct: TOSWParserStruct); // @009D8134
    property CustomShader[Index: Integer]: TXCustomShader read GetCustomShader; // ?
    property Items: TPersistentObjectList read FItems write FItems; // ?
  end;

  { InstanceSize 196 }
  TXLightShader = class(TOSWShader)
  public
    FHFCustomShader20: TXCustomShader; // +48
    FDefCustomShader20: TXCustomShader; // +4C
    FNoneCustomShader20: TXCustomShader; // +50
    FGrassCustomShader20: TXCustomShader; // +54
    FDecalCustomShader20: TXCustomShader; // +58
    FDecalCubeMapCustomShader20: TXCustomShader; // +5C
    FCustomShaderLib20: TXCustomShaderLibrary; // +60
    FHFCustomShader30: TXCustomShader; // +64
    FDefCustomShader30: TXCustomShader; // +68
    FNoneCustomShader30: TXCustomShader; // +6C
    FGrassCustomShader30: TXCustomShader; // +70
    FDecalCustomShader30: TXCustomShader; // +74
    FDecalCubeMapCustomShader30: TXCustomShader; // +78
    FCustomShaderLib30: TXCustomShaderLibrary; // +7C
    FShaderLevel: TXShaderType; // +80
    FShaderTarget: TXShaderTarget; // +81
    FShaderID: Integer; // +84
    FFileName: string; // +88
    FCompiled: Boolean; // +8C
    FDirectShaderApplied: TXCustomShader; // +90
    F94: TXShaderTarget; // +94
    FUnknown98: Integer; // +98
    F9C: Integer; // +9C
    UnknownA0: array[0..7] of Integer; // +A0
    FCondition: TXCustomShaderEnv; // +C0
    constructor Create(AOwner: TComponent); override; // @009D8184
    procedure DoApply(const AValue: TRenderContextInfo; AObject: TObject); override; // @009D8760
    function DoUnApply(const AValue: TRenderContextInfo): Boolean; override; // @009D883C
    function IsEqual(Shader: TOSWShader): Boolean; override; // @009D86F4
    procedure PushUniform; override; // @009D8718
    procedure PopUniform; override; // @009D873C
    procedure SetGLState(aState: TOSWState); override; // @009D925C
    procedure UnSetGLState(aState: TOSWState); override; // @009D935C
    procedure MappingModeChanged(Value: Integer); override; // @009D9458
    function GetAttribLocation(const S: string): Integer; override; // @009D94A0
    function GetUniformLocation(const S: string): Integer; override; // @009D94C0
    destructor Destroy; override; // @009D82FC
    function GetGLSLSupport: Boolean; // @009D839C
    procedure SetShaderLevel(Value: TXShaderType); // @009D83C0
    procedure SetShaderTarget(Value: TXShaderTarget); // @009D8434
    function GetAppliedShader: TXCustomShader; // @009D84B0
    function GetCurrentShader: TXCustomShader; // @009D84E8
    procedure Compile; // @009D85FC
    procedure ReCompileRequest; // @009D8678
    function GetCustomShaderLibByLevel(P0: TXShaderType): TXCustomShaderLibrary; // @009D885C
    function IsExistShaderByID(Index: Integer): Boolean; // @009D8878
    function GetShaderByID(Index: Integer): TXCustomShader; overload; // @009D88A8
    procedure PrepareShaderByID(Index: Integer); // @009D8AB8
    function GetShaderByID(Index: Integer; Level: TXShaderType): TXCustomShader; overload; // @009D8B48
    procedure LoadFromFile(const FileName: string); // @009D8C24
    procedure LoadFromStream(Stream: TStream); // @009D8C84
    procedure SaveToFile(const S: string); // @009D8F7C
    procedure SaveToStream(Stream: TStream); // @009D8FCC
    procedure SetPostProcess(Value, Value2, Value3, Value4, Value5, Value6: Boolean); // @009D94E0
    property ShaderLevel: TXShaderType read FShaderLevel write SetShaderLevel;
    property ShaderTarget: TXShaderTarget read FShaderTarget write SetShaderTarget;
    property ShaderID: Integer read FShaderID write FShaderID;
    property CurrentShader: TXCustomShader read GetCurrentShader;
    property AppliedShader: TXCustomShader read GetAppliedShader;
    property DirectShaderApplied: TXCustomShader read FDirectShaderApplied;
    property GLSLSupport: Boolean read GetGLSLSupport;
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
    property FileName: string read FFileName;
    property AttribLocation[const S: string]: Integer read GetAttribLocation; // ?
    property UniformLocation[const S: string]: Integer read GetUniformLocation; // ?
    property CustomShaderLibByLevel[P0: TXShaderType]: TXCustomShaderLibrary read GetCustomShaderLibByLevel; // ?
    property F80: TXShaderType read FShaderLevel write FShaderLevel;
    property F90: TXCustomShader read FDirectShaderApplied write FDirectShaderApplied;
    property Unknown98: Integer read FUnknown98 write FUnknown98; // ?
  end;

const
  cTXShaderRegisterValue: array[TXShaderRegister] of string = (
    'shadowColor', 'eyePos', 'cameraMVM', 'fogMode', 'shadowed', 'vertexColor', 'texShadow', 'newTime', 'texGen',
    'shadowSize', 'postProc');
  cTXShaderRegisterName: array[TXShaderRegister] of string = (
    'srShadowColor', 'srEyePos', 'srCameraMVM', 'srFogMode', 'srShadowed', 'srVertexColor', 'srTexShadow',
    'srNewTime', 'srTexGen', 'srShadowSize', 'srPostProc');
  ctXShaderType: array[TXShaderType] of string = (
    'stNone', 'stSM20', 'stSM30');
  ctXShaderUniformType: array[TXShaderUniformType] of string = (
    'sut1i', 'sut1f', 'sut2f', 'sut3f', 'sut4f', 'sutMat4f');

function ShaderTypeToString(AShaderType: TXShaderType): string; // @009D5CD8
function StringToShaderType(S: string): TXShaderType; // @009D5CF4
function ShaderUniformTypeToString(AShaderUniformType: TXShaderUniformType): string; // @009D5D4C
function StringToShaderUniformType(S: string): TXShaderUniformType; // @009D5D68

implementation

uses
  OSWGeometry, OSWApplicationFileIO, OSWUtils;


function ShaderTypeToString(AShaderType: TXShaderType): string; {@009D5CD8}
begin
end;

function StringToShaderType(S: string): TXShaderType; {@009D5CF4}
begin
end;

function ShaderUniformTypeToString(AShaderUniformType: TXShaderUniformType): string;
begin
  Result := ctXShaderUniformType[AShaderUniformType];
end;

function StringToShaderUniformType(S: string): TXShaderUniformType; {@009D5D68}
begin
end;

constructor TXDynamicUniform.Create; {@009D5DC0}
begin
end;

procedure TXDynamicUniform.Assign(Source: TXDynamicUniform); {@009D5DFC}
begin
end;

procedure TXDynamicUniform.SaveToBinStream(Stream: TStream); {@009D5E14}
begin
end;

procedure TXDynamicUniform.LoadFromBinStream(Stream: TStream); {@009D5E44}
begin
end;

procedure TXDynamicUniform.LoadFromStruct(Node: TOSWParserStruct); {@009D5E74}
begin
end;

procedure TXDynamicUniform.SaveToStruct(Node: TOSWParserStruct); {@009D5F94}
begin
end;

procedure TXDynamicUniform.Random; {@009D6054}
begin
end;

procedure TXDynamicUniform.Set1f(Value: Single); {@009D6080}
begin
end;

procedure TXDynamicUniform.Set3f(const Value: TAffineVector); {@009D6090}
begin
end;

procedure TXDynamicUniform.Set4f(const Value: TVector); {@009D60A4}
begin
end;

function TXDynamicUniform.Get1i: Integer; {@009D60B4}
begin
end;

function TXDynamicUniform.Get3f: TAffineVector; {@009D60C0}
begin
end;

function TXDynamicUniform.Get16f: TMatrix; {@009D60D4}
begin
end;

constructor TXDynamicUniforms.Create; {@009D60E4}
begin
end;

destructor TXDynamicUniforms.Destroy; {@009D6124}
begin
end;

procedure TXDynamicUniforms.Assign(Source: TXDynamicUniforms); {@009D6158}
begin
end;

procedure TXDynamicUniforms.AssignWithCompare(Source: TXDynamicUniforms); {@009D619C}
begin
end;

function TXDynamicUniforms.IsSame(Other: TXDynamicUniforms): Boolean; {@009D6210}
begin
end;

procedure TXDynamicUniforms.SaveToBinStream(Stream: TStream); {@009D6280}
begin
end;

procedure TXDynamicUniforms.LoadFromBinStream(Stream: TStream); {@009D62D4}
begin
end;

procedure TXDynamicUniforms.LoadFromStruct(Node: TOSWParserStruct); {@009D6314}
begin
end;

procedure TXDynamicUniforms.SaveToStruct(Node: TOSWParserStruct); {@009D6358}
begin
end;

procedure TXDynamicUniforms.Clear; {@009D63A4}
begin
end;

function TXDynamicUniforms.Get(P0: Integer): TXDynamicUniform; {@009D63B0}
begin
end;

function TXDynamicUniforms.Add: TXDynamicUniform; {@009D63BC}
begin
end;

function TXDynamicUniforms.Count: Integer; {@009D63E0}
begin
end;

function TXDynamicUniforms.IndexOf(AIndex: Integer): Integer; {@009D63E8}
begin
end;

function TXDynamicUniforms.UniformOf(AIndex: Integer): TXDynamicUniform; {@009D6418}
begin
end;

function TXShaderUniform.GetLocation: Integer; {@009D6440}
begin
end;

procedure TXShaderUniform.SetName(const Value: string); {@009D6478}
begin
end;

constructor TXShaderUniform.Create(P0: TXCustomShader); {@009D64A0}
begin
end;

destructor TXShaderUniform.Destroy; {@009D650C}
begin
end;

procedure TXShaderUniform.Apply(var rci: TRenderContextInfo); {@009D6534}
begin
end;

procedure TXShaderUniform.Apply(ADynamicUniform: TXDynamicUniform); {@009D6698}
begin
end;

procedure TXShaderUniform.ApplyDynamic(var rci: TRenderContextInfo); {@009D67C0}
begin
end;

procedure TXShaderUniform.LoadFromStruct(Node: TOSWParserStruct); {@009D6910}
begin
end;

procedure TXShaderUniform.SaveToStruct(AParserStruct: TOSWParserStruct);
begin
  if AParserStruct <> nil then
  begin
    AParserStruct.WriteAsString('name', FName);
    AParserStruct.WriteAsString('type', ShaderUniformTypeToString(FUniformType));
    AParserStruct.WriteAsBoolean('static', FStatic);
    AParserStruct.WriteAsBoolean('random', FRandom);
    AParserStruct.WriteAsBoolean('bindOnStart', FBindOnStart);
    AParserStruct.WriteAsBoolean('boneMatrices', FBoneMatrices);
    AParserStruct.WriteAsBoolean('absMatrix', FAbsMatrix);
    case FUniformType of
      sut1i:
        AParserStruct.WriteAsInteger('value', Round(Value[0][0]));
      sut1f:
        AParserStruct.WriteAsSingle('value', Value[0][0]);
      sut2f:
        AParserStruct.WriteAsVector('value', Value[0]);
      sut3f:
        AParserStruct.WriteAsVector('value', Value[0]);
      sut4f:
        AParserStruct.WriteAsVector('value', Value[0]);
      sutMat4f:
        begin
          AParserStruct.WriteAsVector('value.0', Value[0]);
          AParserStruct.WriteAsVector('value.1', Value[1]);
          AParserStruct.WriteAsVector('value.2', Value[2]);
          AParserStruct.WriteAsVector('value.3', Value[3]);
        end;
    end;
  end;
end;

constructor TXCustomShader.Create; {@009D6E88}
begin
end;

destructor TXCustomShader.Destroy; {@009D6F6C}
begin
end;

procedure TXCustomShader.SetVertexProgram(const Value: string); {@009D6FB0}
begin
end;

procedure TXCustomShader.SetFragmentProgram(const Value: string); {@009D6FC8}
begin
end;

procedure TXCustomShader.CreateProgram; {@009D6FE0}
begin
end;

procedure TXCustomShader.DestroyProgram; {@009D71D0}
begin
end;

procedure TXCustomShader.Clear; {@009D725C}
begin
end;

function TXCustomShader.AddUniform: TXShaderUniform; {@009D7314}
begin
end;

function TXCustomShader.GetUniformIndexByName(const Name: string): Integer; {@009D7338}
begin
end;

function TXCustomShader.GetUniformByIndex(Index: Integer): TXShaderUniform; {@009D7380}
begin
end;

function TXCustomShader.GetUniformsCount: Integer; {@009D73A4}
begin
end;

procedure TXCustomShader.DeleteUsedTexLevel(Level: Integer); {@009D73AC}
begin
end;

procedure TXCustomShader.ApplyUniforms(var rci: TRenderContextInfo; Env: TXCustomShaderEnv); {@009D73E4}
begin
end;

procedure TXCustomShader.Compile; {@009D7674}
begin
end;

procedure TXCustomShader.ReCompileRequest;
begin
  FCompileRequest := True;
end;

procedure TXCustomShader.Apply(var rci: TRenderContextInfo; Env: TXCustomShaderEnv); {@009D7698}
begin
end;

procedure TXCustomShader.UnApply(var rci: TRenderContextInfo); {@009D7760}
begin
end;

procedure TXCustomShader.LoadFromStruct(AParserStruct: TOSWParserStruct); {@009D77D8}
begin
end;

procedure TXCustomShader.SaveToStruct(AParserStruct: TOSWParserStruct);
var
  Node: TOSWParserStruct;
  I: Integer;
begin
  if AParserStruct <> nil then
  begin
    if FVertexFile <> '' then
      SaveStringToFile(FVertexFile, FVertexProgram);
    if FFragmentFile <> '' then
      SaveStringToFile(FFragmentFile, FFragmentProgram);
    AParserStruct.WriteAsString('vertex', FVertexFile);
    AParserStruct.WriteAsString('fragment', FFragmentFile);
    AParserStruct.WriteAsBoolean('tangentSpace', FTangentSpace);
    AParserStruct.WriteAsBoolean('boneMatrices', FBoneMatrices);
    AParserStruct.WriteAsInteger('boneMatricesCount', FBoneMatricesCount);
    if srShadowColor in FRegisters then
      AParserStruct.WriteAsBoolean(cTXShaderRegisterValue[srShadowColor], True);
    if srEyePos in FRegisters then
      AParserStruct.WriteAsBoolean(cTXShaderRegisterValue[srEyePos], True);
    if srCameraMVM in FRegisters then
      AParserStruct.WriteAsBoolean(cTXShaderRegisterValue[srCameraMVM], True);
    if srFogMode in FRegisters then
      AParserStruct.WriteAsBoolean(cTXShaderRegisterValue[srFogMode], True);
    if srShadowed in FRegisters then
      AParserStruct.WriteAsBoolean(cTXShaderRegisterValue[srShadowed], True);
    if srVertexColor in FRegisters then
      AParserStruct.WriteAsBoolean(cTXShaderRegisterValue[srVertexColor], True);
    if srTexShadow in FRegisters then
      AParserStruct.WriteAsBoolean(cTXShaderRegisterValue[srTexShadow], True);
    if srNewTime in FRegisters then
      AParserStruct.WriteAsBoolean(cTXShaderRegisterValue[srNewTime], True);
    if srTexGen in FRegisters then
      AParserStruct.WriteAsBoolean(cTXShaderRegisterValue[srTexGen], True);
    if srShadowSize in FRegisters then
      AParserStruct.WriteAsBoolean(cTXShaderRegisterValue[srShadowSize], True);
    if srPostProc in FRegisters then
      AParserStruct.WriteAsBoolean(cTXShaderRegisterValue[srPostProc], True);
    AParserStruct.WriteAsBoolean('decal', FDecal);
    Node := AParserStruct.AddChild('usedtexlevels');
    for I := 0 to FUsedTexLevels.Count - 1 do
      Node.WriteAsInteger('*', FUsedTexLevels.Get(I));
    Node := AParserStruct.AddChild('uniforms');
    for I := 0 to UniformsCount - 1 do
      UniformByIndex[I].SaveToStruct(Node.AddChild('*'));
  end;
end;

procedure TXCustomShader.ApplyDynamicUniforms(Uniforms: TXDynamicUniforms); {@009D7E7C}
begin
end;

procedure TXCustomShader.ApplyDynamicUniforms(var rci: TRenderContextInfo; Obj: TOSWBaseSceneObject); {@009D7EFC}
begin
end;

destructor TXCustomShaderLibrary.Destroy; {@009D7FBC}
begin
end;

procedure TXCustomShaderLibrary.ReCompile; {@009D7FF0}
begin
end;

procedure TXCustomShaderLibrary.ReCompileRequest;
var
  I: Integer;
begin
  for I := 0 to FItems.Count - 1 do
    TXCustomShader(FItems.Get(I)).ReCompileRequest;
end;

function TXCustomShaderLibrary.GetCustomShader(Index: Integer): TXCustomShader; {@009D8048}
begin
end;

procedure TXCustomShaderLibrary.Clear;
begin
  FItems.Clean;
end;

function TXCustomShaderLibrary.Add: TXCustomShader;
begin
  Result := TXCustomShader.Create;
  FItems.Add(Result);
end;

procedure TXCustomShaderLibrary.Delete(Index: Integer);
begin
  if (Index >= 0) and (Index < FItems.Count) then
  begin
    FItems.Get(Index).Free;
    FItems.Delete(Index);
  end;
end;

function TXCustomShaderLibrary.Count: Integer; {@009D80CC}
begin
end;

procedure TXCustomShaderLibrary.LoadFromStruct(Node: TOSWParserStruct); {@009D80D4}
begin
end;

procedure TXCustomShaderLibrary.SaveToStruct(AParserStruct: TOSWParserStruct);
var
  I: Integer;
begin
  if AParserStruct <> nil then
    for I := 0 to Count - 1 do
      CustomShader[I].SaveToStruct(AParserStruct.AddChild('*'));
end;

constructor TXLightShader.Create(AOwner: TComponent); {@009D8184}
begin
end;

destructor TXLightShader.Destroy; {@009D82FC}
begin
end;

function TXLightShader.GetGLSLSupport: Boolean; {@009D839C}
begin
end;

procedure TXLightShader.SetShaderLevel(Value: TXShaderType); {@009D83C0}
begin
end;

procedure TXLightShader.SetShaderTarget(Value: TXShaderTarget); {@009D8434}
begin
end;

function TXLightShader.GetAppliedShader: TXCustomShader; {@009D84B0}
begin
end;

function TXLightShader.GetCurrentShader: TXCustomShader; {@009D84E8}
begin
end;

procedure TXLightShader.Compile; {@009D85FC}
begin
end;

procedure TXLightShader.ReCompileRequest;
begin
  FHFCustomShader20.ReCompileRequest;
  FDefCustomShader20.ReCompileRequest;
  FNoneCustomShader20.ReCompileRequest;
  FGrassCustomShader20.ReCompileRequest;
  FDecalCustomShader20.ReCompileRequest;
  FDecalCubeMapCustomShader20.ReCompileRequest;
  FCustomShaderLib20.ReCompileRequest;
  FHFCustomShader30.ReCompileRequest;
  FDefCustomShader30.ReCompileRequest;
  FNoneCustomShader30.ReCompileRequest;
  FGrassCustomShader30.ReCompileRequest;
  FDecalCustomShader30.ReCompileRequest;
  FDecalCubeMapCustomShader30.ReCompileRequest;
  FCustomShaderLib30.ReCompileRequest;
  FCompiled := False;
end;

function TXLightShader.IsEqual(Shader: TOSWShader): Boolean; {@009D86F4}
begin
end;

procedure TXLightShader.PushUniform; {@009D8718}
begin
end;

procedure TXLightShader.PopUniform; {@009D873C}
begin
end;

procedure TXLightShader.DoApply(const AValue: TRenderContextInfo; AObject: TObject); {@009D8760}
begin
end;

function TXLightShader.DoUnApply(const AValue: TRenderContextInfo): Boolean; {@009D883C}
begin
end;

function TXLightShader.GetCustomShaderLibByLevel(P0: TXShaderType): TXCustomShaderLibrary; {@009D885C}
begin
end;

function TXLightShader.IsExistShaderByID(Index: Integer): Boolean; {@009D8878}
begin
end;

function TXLightShader.GetShaderByID(Index: Integer): TXCustomShader; {@009D88A8}
begin
end;

procedure TXLightShader.PrepareShaderByID(Index: Integer); {@009D8AB8}
begin
end;

function TXLightShader.GetShaderByID(Index: Integer; Level: TXShaderType): TXCustomShader; {@009D8B48}
begin
end;

procedure TXLightShader.LoadFromFile(const FileName: string); {@009D8C24}
begin
end;

procedure TXLightShader.LoadFromStream(Stream: TStream); {@009D8C84}
begin
end;

procedure TXLightShader.SaveToFile(const S: string);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(S, fmCreate);
  try
    SaveToStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXLightShader.SaveToStream(Stream: TStream);
var
  I: TXShaderRegister;
  Parser: TOSWParserEx;
  Section, Node: TOSWParserStruct;
begin
  Parser := TOSWParserEx.Create;
  Section := Parser.AddSection(nil, '', '', '');
  Node := Section.AddChild('Register');
  for I := Low(TXShaderRegister) to High(TXShaderRegister) do
    Node.WriteAsString(cTXShaderRegisterName[I], cTXShaderRegisterValue[I]);
  Node := Section.AddChild('ShadersSM20');
  FHFCustomShader20.SaveToStruct(Node.AddChild('HeightField'));
  FDefCustomShader20.SaveToStruct(Node.AddChild('Default'));
  FNoneCustomShader20.SaveToStruct(Node.AddChild('None'));
  FGrassCustomShader20.SaveToStruct(Node.AddChild('Grass'));
  FDecalCustomShader20.SaveToStruct(Node.AddChild('Decal'));
  FDecalCubeMapCustomShader20.SaveToStruct(Node.AddChild('DecalCubeMap'));
  FCustomShaderLib20.SaveToStruct(Node.AddChild('Custom'));
  Node := Section.AddChild('ShadersSM30');
  FHFCustomShader30.SaveToStruct(Node.AddChild('HeightField'));
  FDefCustomShader30.SaveToStruct(Node.AddChild('Default'));
  FNoneCustomShader30.SaveToStruct(Node.AddChild('None'));
  FGrassCustomShader30.SaveToStruct(Node.AddChild('Grass'));
  FDecalCustomShader30.SaveToStruct(Node.AddChild('Decal'));
  FDecalCubeMapCustomShader30.SaveToStruct(Node.AddChild('DecalCubeMap'));
  FCustomShaderLib30.SaveToStruct(Node.AddChild('Custom'));
  Parser.SaveToStream(Stream);
  Parser.Free;
end;

procedure TXLightShader.SetGLState(aState: TOSWState); {@009D925C}
begin
end;

procedure TXLightShader.UnSetGLState(aState: TOSWState); {@009D935C}
begin
end;

procedure TXLightShader.MappingModeChanged(Value: Integer); {@009D9458}
begin
end;

function TXLightShader.GetAttribLocation(const S: string): Integer; {@009D94A0}
begin
end;

function TXLightShader.GetUniformLocation(const S: string): Integer; {@009D94C0}
begin
end;

procedure TXLightShader.SetPostProcess(Value, Value2, Value3, Value4, Value5, Value6: Boolean); {@009D94E0}
begin
end;

end.
