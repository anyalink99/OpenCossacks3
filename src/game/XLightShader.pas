unit XLightShader;

interface

uses OSWVectorTypes, SysUtils, OSWOpenGL, OSWContext, OSWVectorLists, OSWScene, OSWState, OSWXOpenGL, OSWTexture, OSWSerializer, Classes, OSWGeometry, OSWPersistentClasses;

type
  TXShaderType = (stNone, stSM20, stSM30); // @size $01

  TXShaderTarget = (stHF, stDef, stNon, stGrass, stDecal, stDecalCubeMap, stCustom); // @size $01
  TXShaderUniformType = (sut1i, sut1f, sut2f, sut3f, sut4f, sutMat4f); // @size $01
  TXShaderRegister = (srShadowColor, srEyePos, srCameraMVM, srFogMode, srShadowed, srVertexColor, srTexShadow, srNewTime, srTexGen, srShadowSize, srPostProc); // @size $01
  TXShaderRegisters = set of TXShaderRegister; // @size $02
  TXCustomShader = class;

  TXCustomShaderEnv = class(TObject) // @size $94
  public
    ShadowColor: TVector; // @offset $04
    EyePos: TVector; // @offset $14
    CameraMVM: TMatrix; // @offset $24
    FogEnabled: Boolean; // @offset $64
    FogMode: TFogMode; // @offset $65
    Shadowed: Boolean; // @offset $66
    VertexColor: Integer; // @offset $68
    TexShadow: Integer; // @offset $6C
    NewTime: Single; // @offset $70
    TexGen: Integer; // @offset $74
    ShadowSize: Integer; // @offset $78
    PostProc: array[0..5] of Single; // @offset $7C
  end;

  TXDynamicUniform = class(TObject) // @size $48
  public
    UniformIndex: Integer; // @offset $04
    Components: TMatrix; // @offset $08
    procedure Set1i(Value: Integer); // @unbound
    procedure Set16f(const Value: TMatrix); // @unbound
    function Get1i: Integer; // @unbound
    function Get16f: TMatrix; // @unbound
    procedure Set1f(Value: Single); // @addr $858DB0
    procedure Set3f(const Value: TAffineVector); // @addr $858DC0
    procedure Set4f(const Value: TVector4f); // @addr $858DD4
    function Get1f: Single; // @addr $858DE4
    function Get3f: TAffineVector; // @addr $858DF0 @ida "void __usercall $name(TXDynamicUniform *Self@<eax>, TAffineVector *Result@<edx>);"
    function Get4f: TVector4f; // @addr $858E04 @ida "void __usercall $name(TXDynamicUniform *Self@<eax>, TVector4f *Result@<edx>);"
    constructor Create; // @addr $858AF0
    procedure Assign(Source: TXDynamicUniform); // @addr $858B2C
    procedure SaveToBinStream(Stream: TStream); // @addr $858B44
    procedure LoadFromBinStream(Stream: TStream); // @addr $858B74
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $858BA4
    procedure SaveToStruct(Node: TOSWParserStruct); // @addr $858CC4
    procedure Random; // @addr $858D84
  end;

  TXDynamicUniforms = class(TObject) // @size $0C
  public
    procedure Delete(Index: Integer); // @unbound
    procedure SaveToStruct(Node: TOSWParserStruct); // @addr $859088
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $859044
    constructor Create; // @addr $858E14
    procedure SaveToBinStream(Stream: TStream); // @addr $858FB0
  public
    FItems: TPersistentObjectList; // @offset $04
    SourceObject: TOSWBaseSceneObject; // @offset $08
    function Get(Index: Integer): TXDynamicUniform; // @addr $8590E0
    function Count: Integer; // @addr $859110
    procedure Assign(Source: TXDynamicUniforms); // @addr $858E88
    procedure Clear; // @addr $8590D4
    procedure AssignWithCompare(Source: TXDynamicUniforms); // @addr $858ECC
    procedure LoadFromBinStream(Stream: TStream); // @addr $859004
    destructor Destroy; override; // @addr $858E54
    function Add: TXDynamicUniform; // @addr $8590EC
    function IsSame(Source: TXDynamicUniforms): Boolean; // @addr $858F40
    function IndexOf(UniformIndex: Integer): Integer; // @addr $859118
    function UniformOf(UniformIndex: Integer): TXDynamicUniform; // @addr $859148
  end;

  TXShaderUniform = class(TObject) // @size $5C
  public
    Owner: TXCustomShader; // @offset $04
    UniformType: TXShaderUniformType; // @offset $08
    Name: AnsiString; // @offset $0C
    Value: TMatrix; // @offset $10
    IsStatic: Boolean; // @offset $50
    RandomValue: Boolean; // @offset $51
    Location: Integer; // @offset $54
    AbsMatrix: Boolean; // @offset $58
    BindOnStart: Boolean; // @offset $59
    BoneMatrices: Boolean; // @offset $5A
    {$IFDEF FPC}
    FCachedValid: Boolean;
    FCachedInt: Integer;
    FCachedVec: TVector;
    {$ENDIF}
    procedure Assign(Source: TXShaderUniform); // @unbound
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
    function GetLocation: Integer; // @addr $859170
    procedure SetName(const AName: AnsiString); // @addr $8591A8
    constructor Create(AOwner: TXCustomShader); // @addr $8591D0
    destructor Destroy; override; // @addr $85923C
    procedure Apply(var RCI: TRenderContextInfo); overload; // @addr $859264 @identity Bind
    procedure Apply(Item: TXDynamicUniform); overload; // @addr $8593C8 @identity BindDynamic
    procedure ApplyDynamic(var RCI: TRenderContextInfo); // @addr $8594F0
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $859640
  end;

  TXCustomShader = class(TObject) // @size $60
  public
    FProgramHandle: TOSWProgramHandle; // @offset $04
    VertexSource: AnsiString; // @offset $08
    FragmentSource: AnsiString; // @offset $0C
    EnvFlags: TXShaderRegisters; // @offset $10
    Uniforms: TPersistentObjectList; // @offset $14
    FUsedTexLevels: TIntegerList; // @offset $18
    Changed: Boolean; // @offset $1C
    Initialized: Boolean; // @offset $1D
    VertexFileName: AnsiString; // @offset $20
    FragmentFileName: AnsiString; // @offset $24
    FTangentSpace: Boolean; // @offset $28
    SupportsSkinning: Boolean; // @offset $29
    MaxBones: Integer; // @offset $2C
    procedure RecompileRequest; // @unbound
    procedure DeleteUniform(Index: Integer); // @unbound
    function GetUniformByName(const Name: AnsiString): TXShaderUniform; // @unbound
    procedure DeleteUsedTexLevel(Level: Integer); // @unbound
    procedure Recompile; // @unbound
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
    constructor Create; // @addr $859958
    destructor Destroy; override; // @addr $859A3C
    procedure SetVertexProgram(const Value: AnsiString); // @addr $859A80
    procedure SetFragmentProgram(const Value: AnsiString); // @addr $859A98
    procedure DestroyProgram; // @addr $859CA0
    procedure Clear; // @addr $859D2C
    function AddUniform: TXShaderUniform; // @addr $859DE4
    function GetUniformIndexByName(const Name: AnsiString): Integer; // @addr $859E08
    function GetUniformByIndex(Index: Integer): TXShaderUniform; // @addr $859E50
    function GetUniformsCount: Integer; // @addr $859E74
    procedure AddUsedTexLevel(Level: Integer); // @addr $859E7C
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $85A2A0
  public
    FDecal: Boolean; // @offset $30
    Active: Boolean; // @offset $31
    ShadowColorLocation: Integer; // @offset $34
    EyePosLocation: Integer; // @offset $38
    CameraMVMLocation: Integer; // @offset $3C
    FogModeLocation: Integer; // @offset $40
    ShadowedLocation: Integer; // @offset $44
    TexShadowLocation: Integer; // @offset $48
    VertexColorLocation: Integer; // @offset $4C
    NewTimeLocation: Integer; // @offset $50
    TexGenLocation: Integer; // @offset $54
    ShadowSizeLocation: Integer; // @offset $58
    PostProcLocation: Integer; // @offset $5C
    procedure CreateProgram; // @addr $859AB0
    procedure Compile; // @addr $85A144
    procedure ApplyUniforms(var RCI: TRenderContextInfo; Env: TXCustomShaderEnv); // @addr $859EB4
    procedure Apply(var RCI: TRenderContextInfo; Env: TXCustomShaderEnv); // @addr $85A160
    procedure UnApply(var RCI: TRenderContextInfo); // @addr $85A228
    procedure ApplyDynamicUniforms(Values: TXDynamicUniforms); overload; // @addr $85A694
    procedure ApplyDynamicUniforms(var RCI: TRenderContextInfo; Obj: TOSWBaseSceneObject); overload; // @addr $85A714 @identity BindObjectUniforms
    {$IFDEF FPC}{$IFNDEF LINUX}
  public
    FInstancedProgram: Cardinal;
    FInstancedAttempted: Boolean;
    FInstancedContext: PtrUInt;
    FInstViewLoc: Integer;
    FInstProjLoc: Integer;
    FInstEnvLocs: array[TXShaderRegister] of Integer;
    FInstUniformLocs: array of Integer;
    FInstCustColorUniformIdx: Integer;
    FInstCustColorLoc: Integer;
    FInstHasUnsupportedDynamic: Boolean;
    FInstSkinnedProgram: Cardinal;
    FInstSkinnedAttempted: Boolean;
    FInstSkinnedContext: PtrUInt;
    FInstSkinnedViewLoc: Integer;
    FInstSkinnedProjLoc: Integer;
    FInstSkinnedBoneTexLoc: Integer;
    FInstSkinnedBoneTexInvSizeLoc: Integer;
    FInstSkinnedFastFragLoc: Integer;
    FInstSkinnedEnvLocs: array[TXShaderRegister] of Integer;
    FInstSkinnedUniformLocs: array of Integer;
    FInstSkinnedCustColorUniformIdx: Integer;
    FInstSkinnedCustColorLoc: Integer;
    procedure DestroyInstancedProgram;
    function GetOrCreateInstancedProgram(out ViewLoc, ProjLoc: Integer): Cardinal;
    procedure UploadInstancedUniforms(var RCI: TRenderContextInfo; Env: TXCustomShaderEnv);
    function GetOrCreateInstancedSkinnedProgram(out ViewLoc, ProjLoc,
      BoneTexLoc, BoneTexInvSizeLoc: Integer): Cardinal;
    procedure UploadInstancedSkinnedUniforms(var RCI: TRenderContextInfo; Env: TXCustomShaderEnv);
    {$ENDIF}{$ENDIF}
  published
    property ProgramHandle: TOSWProgramHandle read FProgramHandle;
    property UniformsCount: Integer read GetUniformsCount;
    property VertexProgram: AnsiString read VertexSource write SetVertexProgram;
    property FragmentProgram: AnsiString read FragmentSource write SetFragmentProgram;
    property UsedTexLevels: TIntegerList read FUsedTexLevels;
    property ShaderRegisters: TXShaderRegisters read EnvFlags write EnvFlags;
    property VertexProgramFileName: AnsiString read VertexFileName write VertexFileName;
    property FragmentProgramFileName: AnsiString read FragmentFileName write FragmentFileName;
    property TangentSpace: Boolean read FTangentSpace write FTangentSpace;
    property BoneMatrices: Boolean read SupportsSkinning write SupportsSkinning;
    property BoneMatricesCount: Integer read MaxBones write MaxBones;
    property Decal: Boolean read FDecal write FDecal;
    property Applied: Boolean read Active;
    property ULShadowColor: Integer read ShadowColorLocation;
    property ULEyePos: Integer read EyePosLocation;
    property ULCameraMVM: Integer read CameraMVMLocation;
    property ULFogMode: Integer read FogModeLocation;
    property ULShadowed: Integer read ShadowedLocation;
    property ULTexShadow: Integer read TexShadowLocation;
    property ULVertexColor: Integer read VertexColorLocation;
    property ULNewTime: Integer read NewTimeLocation;
    property ULTexGen: Integer read TexGenLocation;
    property ULShadowSize: Integer read ShadowSizeLocation;
    property ULPostProc: Integer read PostProcLocation;
  end;

  TXCustomShaderLibrary = class(TObject) // @size $8
  public
    Items: TPersistentObjectList; // @offset $04
    procedure Delete(Index: Integer); // @unbound
    procedure Recompile; // @unbound
    procedure RecompileRequest; // @unbound
    function Add: TXCustomShader; // @unbound
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
    constructor Create; // @addr $85A798
    destructor Destroy; override; // @addr $85A7D4
    procedure Clear; // @addr $85A858
    function GetCustomShader(Index: Integer): TXCustomShader; {$IFDEF FPC}inline;{$ENDIF} // @addr $85A834
    function Count: Integer; {$IFDEF FPC}inline;{$ENDIF} // @addr $85A864
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $85A86C
    procedure Compile; // @addr $85A808
  end;

  TXLightShader = class(TOSWShader) // @size $C4
  public
    HeightFieldSM20: TXCustomShader; // @offset $48
    DefaultSM20: TXCustomShader; // @offset $4C
    NoneSM20: TXCustomShader; // @offset $50
    GrassSM20: TXCustomShader; // @offset $54
    DecalSM20: TXCustomShader; // @offset $58
    DecalCubeMapSM20: TXCustomShader; // @offset $5C
    CustomSM20: TXCustomShaderLibrary; // @offset $60
    HeightFieldSM30: TXCustomShader; // @offset $64
    DefaultSM30: TXCustomShader; // @offset $68
    NoneSM30: TXCustomShader; // @offset $6C
    GrassSM30: TXCustomShader; // @offset $70
    DecalSM30: TXCustomShader; // @offset $74
    DecalCubeMapSM30: TXCustomShader; // @offset $78
    CustomSM30: TXCustomShaderLibrary; // @offset $7C
    FShaderType: TXShaderType; // @offset $80
    function GetCurrentCustomShaderLib: TXCustomShaderLibrary; // @unbound
    procedure Recompile; // @unbound
    procedure RecompileRequest; // @unbound
    function IsValidShaderByID(ID: Integer): Boolean; // @unbound
    procedure ApplyShader(var RCI: TRenderContextInfo; Shader: TXCustomShader); // @unbound
    procedure UnApplyShader(var RCI: TRenderContextInfo; Shader: TXCustomShader); // @unbound
    procedure SaveToFile(const Path: AnsiString); // @unbound
    procedure SaveToStream(Stream: TStream); // @unbound
    function GetAppliedShader: TXCustomShader; {$IFDEF FPC}inline;{$ENDIF} // @addr $85ABF8
  public
    FShaderTarget: TXShaderTarget; // @offset $81
    FShaderID: Integer; // @offset $84
    FFileName: AnsiString; // @offset $88
    Prepared: Boolean; // @offset $8C
    ActiveShader: TXCustomShader; // @offset $90
    ActiveTarget: TXShaderTarget; // @offset $94
    ActiveID: Integer; // @offset $98
    StackSize: Integer; // @offset $9C
    IDStack: array[1..8] of Integer; // @offset $A0
    Environment: TXCustomShaderEnv; // @offset $C0
    function GetGLSLSupport: Boolean; {$IFDEF FPC}inline;{$ENDIF} // @addr $85AAE4
    procedure SetShaderTarget(Value: TXShaderTarget); // @addr $85AB7C
    procedure SetShaderLevel(Value: TXShaderType); // @addr $85AB08
    function GetShaderByID(ID: Integer; ShaderType: TXShaderType): TXCustomShader; overload; // @addr $85B214 @identity GetCustomShader
    function GetCurrentShader: TXCustomShader; // @addr $85AC30
    function GetShaderByID(ID: Integer): TXCustomShader; overload; // @addr $85AF74 @identity FindShader
    function GetCustomShaderLibByLevel(ShaderType: TXShaderType): TXCustomShaderLibrary; // @addr $85AF28
    function IsExistShaderByID(ID: Integer): Boolean; // @addr $85AF44
    procedure PrepareShaderByID(ID: Integer); // @addr $85B184
    constructor Create(AOwner: TComponent); override; // @addr $85A8CC @slot $2C
    destructor Destroy; override; // @addr $85AA44
    procedure Compile; // @addr $85AD44
    procedure DoApply(var RCI: TRenderContextInfo; Sender: TObject); override; // @addr $85AE2C @slot $3C
    function DoUnApply(var RCI: TRenderContextInfo): Boolean; override; // @addr $85AF08 @slot $40
    function IsEqual(Shader: TOSWShader): Boolean; override; // @addr $85ADC0 @slot $48
    procedure PushUniform; override; // @addr $85ADE4 @slot $4C
    procedure PopUniform; override; // @addr $85AE08 @slot $50
    procedure SetGLState(State: TOSWState); override; // @addr $85B648 @slot $54
    procedure UnSetGLState(State: TOSWState); override; // @addr $85B748 @slot $58
    procedure MappingModeChanged(Value: Integer); override; // @addr $85B844 @slot $5C
    function GetAttribLocation(const Name: AnsiString): Integer; override; // @addr $85B88C @slot $60
    function GetUniformLocation(const Name: AnsiString): Integer; override; // @addr $85B8AC @slot $64
    procedure LoadFromFile(const Path: AnsiString); // @addr $85B2F0
    procedure LoadFromStream(Stream: TStream); // @addr $85B350
    procedure SetPostProcess(Mode, DepthOfField, Contrast, Gamma, SSAO, FXAA: Boolean); // @addr $85B8CC
  published
    property ShaderLevel: TXShaderType read FShaderType write SetShaderLevel;
    property ShaderTarget: TXShaderTarget read FShaderTarget write SetShaderTarget;
    property ShaderID: Integer read FShaderID write FShaderID;
    property CurrentShader: TXCustomShader read GetCurrentShader;
    property AppliedShader: TXCustomShader read GetAppliedShader;
    property DirectShaderApplied: TXCustomShader read ActiveShader;
    property GLSLSupport: Boolean read GetGLSLSupport;
    property HFCustomShader20: TXCustomShader read HeightFieldSM20;
    property DefCustomShader20: TXCustomShader read DefaultSM20;
    property NoneCustomShader20: TXCustomShader read NoneSM20;
    property GrassCustomShader20: TXCustomShader read GrassSM20;
    property DecalCustomShader20: TXCustomShader read DecalSM20;
    property DecalCubeMapCustomShader20: TXCustomShader read DecalCubeMapSM20;
    property CustomShaderLib20: TXCustomShaderLibrary read CustomSM20;
    property HFCustomShader30: TXCustomShader read HeightFieldSM30;
    property DefCustomShader30: TXCustomShader read DefaultSM30;
    property NoneCustomShader30: TXCustomShader read NoneSM30;
    property GrassCustomShader30: TXCustomShader read GrassSM30;
    property DecalCustomShader30: TXCustomShader read DecalSM30;
    property DecalCubeMapCustomShader30: TXCustomShader read DecalCubeMapSM30;
    property CustomShaderLib30: TXCustomShaderLibrary read CustomSM30;
    property Condition: TXCustomShaderEnv read Environment;
    property FileName: AnsiString read FFileName;
  end;

var
  cTXShaderRegisterValue: array[TXShaderRegister] of AnsiString = ('shadowColor', 'eyePos', 'cameraMVM', 'fogMode', 'shadowed', 'vertexColor', 'texShadow', 'newTime', 'texGen', 'shadowSize', 'postProc'); // @addr $8FAC28
const
  cTXShaderRegisterName: array[TXShaderRegister] of AnsiString = ('srShadowColor', 'srEyePos', 'srCameraMVM', 'srFogMode', 'srShadowed', 'srVertexColor', 'srTexShadow', 'srNewTime', 'srTexGen', 'srShadowSize', 'srPostProc'); // @addr $8FAC54
  cTXShaderType: array[TXShaderType] of AnsiString = ('stNone', 'stSM20', 'stSM30'); // @addr $8FAC80
  cTXShaderUniformType: array[TXShaderUniformType] of AnsiString = ('sut1i', 'sut1f', 'sut2f', 'sut3f', 'sut4f', 'sutMat4f'); // @addr $8FAC8C

function ShaderTargetToShaderID(Target: TXShaderTarget): Integer; // @unbound
function ShaderIDToShaderTarget(ID: Integer): TXShaderTarget; // @unbound
function ShaderUniformTypeToString(Value: TXShaderUniformType): AnsiString; // @unbound
function ShaderTypeToString(Value: TXShaderType): AnsiString; // @addr $858A24

function StringToShaderUniformType(Value: AnsiString): TXShaderUniformType; // @addr $858A98

function StringToShaderType(Value: AnsiString): TXShaderType; // @addr $858A40

{$IFDEF FPC}{$IFNDEF LINUX}
function GenerateInstancedVertexSource(const OrigVS: AnsiString): AnsiString;
function GenerateInstancedSkinnedVertexSource(const OrigVS: AnsiString): AnsiString;
function GenerateInstancedSkinnedFragmentSource(const OrigFS: AnsiString): AnsiString;
{$ENDIF}{$ENDIF}

implementation

uses XMisc, OSWUtils, debug, OSWApplicationFileIO{$IFDEF FPC}{$IFNDEF LINUX}, XGPUInstancer{$ENDIF}{$ENDIF};

type
  TPostProcMode = 0..127; // @size $01

function ShaderTargetToShaderID(Target: TXShaderTarget): Integer;
begin
  Result := 0;
  case Target of
    stHF: Result := -3;
    stDef: Result := -1;
    stNon: Result := -7;
    stGrass: Result := -4;
    stDecal: Result := -5;
    stDecalCubeMap: Result := -6;
  end;
end;

function ShaderIDToShaderTarget(ID: Integer): TXShaderTarget;
begin
  Result := stCustom;
  case ID of
    -3: Result := stHF;
    -1: Result := stDef;
    -7: Result := stNon;
    -4: Result := stGrass;
    -5: Result := stDecal;
    -6: Result := stDecalCubeMap;
  end;
end;

{ @routine $858A24 ShaderTypeToString }
function ShaderTypeToString(Value: TXShaderType): AnsiString;
begin
  Result := cTXShaderType[Value];
end;
{ @end $858A24 }

{ @routine $858A40 StringToShaderType }
function StringToShaderType(Value: AnsiString): TXShaderType;
begin
  Result := TXShaderType(GetEnumByName(cTXShaderType, Value, 0));
end;
{ @end $858A40 }

function ShaderUniformTypeToString(Value: TXShaderUniformType): AnsiString;
begin
  Result := cTXShaderUniformType[Value];
end;

{ @routine $858A98 StringToShaderUniformType }
function StringToShaderUniformType(Value: AnsiString): TXShaderUniformType;
begin
  Result := TXShaderUniformType(GetEnumByName(cTXShaderUniformType, Value, 0));
end;
{ @end $858A98 }

{ @routine $858AF0 TXDynamicUniform_Create }
constructor TXDynamicUniform.Create;
begin
  UniformIndex := 0;
  Components := EmptyHmgMatrix;
end;
{ @end $858AF0 }

{ @routine $858B2C TXDynamicUniform_Assign }
procedure TXDynamicUniform.Assign(Source: TXDynamicUniform);
begin
  UniformIndex := Source.UniformIndex;
  Components := Source.Components;
end;
{ @end $858B2C }

{ @routine $858B44 TXDynamicUniform_SaveToBinStream }
procedure TXDynamicUniform.SaveToBinStream(Stream: TStream);
begin
  if Assigned(Stream) then
  begin
    Stream.Write(UniformIndex, SizeOf(UniformIndex));
    Stream.Write(Components, SizeOf(Components));
  end;
end;
{ @end $858B44 }

{ @routine $858B74 TXDynamicUniform_LoadFromBinStream }
procedure TXDynamicUniform.LoadFromBinStream(Stream: TStream);
begin
  if Assigned(Stream) then
  begin
    Stream.Read(UniformIndex, SizeOf(UniformIndex));
    Stream.Read(Components, SizeOf(Components));
  end;
end;
{ @end $858B74 }

{ @routine $858BA4 TXDynamicUniform_LoadFromStruct }
procedure TXDynamicUniform.LoadFromStruct(Node: TOSWParserStruct);
begin
  if Assigned(Node) then
  begin
    UniformIndex := Node.ReadAsInteger('UIndex', 0);
    Components[0] := Node.ReadAsVector('UValue.0', NullHmgVector, 4);
    Components[1] := Node.ReadAsVector('UValue.1', NullHmgVector, 4);
    Components[2] := Node.ReadAsVector('UValue.2', NullHmgVector, 4);
    Components[3] := Node.ReadAsVector('UValue.3', NullHmgVector, 4);
  end;
end;
{ @end $858BA4 }

{ @routine $858CC4 TXDynamicUniform_SaveToStruct }
procedure TXDynamicUniform.SaveToStruct(Node: TOSWParserStruct);
begin
  if Assigned(Node) then
  begin
    Node.WriteAsInteger('UIndex', UniformIndex);
    Node.WriteAsVector('UValue.0', Components[0], 4);
    Node.WriteAsVector('UValue.1', Components[1], 4);
    Node.WriteAsVector('UValue.2', Components[2], 4);
    Node.WriteAsVector('UValue.3', Components[3], 4);
  end;
end;
{ @end $858CC4 }

{ @routine $858D84 TXDynamicUniform_Random }
procedure TXDynamicUniform.Random;
var I, J: Integer;
begin
  for I := 0 to 3 do
    for J := 0 to 3 do Components[I,J] := System.Random;
end;
{ @end $858D84 }

procedure TXDynamicUniform.Set1i(Value: Integer);
begin
  Components[0,0] := Value;
end;

{ @routine $858DB0 TXDynamicUniform_Set1f }
procedure TXDynamicUniform.Set1f(Value: Single);
begin
  Components[0,0] := Value;
end;
{ @end $858DB0 }

{ @routine $858DC0 TXDynamicUniform_Set3f }
procedure TXDynamicUniform.Set3f(const Value: TAffineVector);
begin
  PAffineVector(@Components)^ := Value;
end;
{ @end $858DC0 }

{ @routine $858DD4 TXDynamicUniform_Set4f }
procedure TXDynamicUniform.Set4f(const Value: TVector4f);
begin
  Components[0] := Value;
end;
{ @end $858DD4 }

procedure TXDynamicUniform.Set16f(const Value: TMatrix);
begin
  Components := Value;
end;

function TXDynamicUniform.Get1i: Integer;
begin
  Result := OSWGeometry.Round(Components[0,0]);
end;

{ @routine $858DE4 TXDynamicUniform_Get1f }
function TXDynamicUniform.Get1f: Single;
begin
  Result := Components[0,0];
end;
{ @end $858DE4 }

{ @routine $858DF0 TXDynamicUniform_Get3f }
function TXDynamicUniform.Get3f: TAffineVector;
begin
  Result := PAffineVector(@Components)^;
end;
{ @end $858DF0 }

{ @routine $858E04 TXDynamicUniform_Get4f }
function TXDynamicUniform.Get4f: TVector4f;
begin
  Result := Components[0];
end;
{ @end $858E04 }

function TXDynamicUniform.Get16f: TMatrix;
begin
  Result := Components;
end;

{ @routine $858E14 TXDynamicUniforms_Create }
constructor TXDynamicUniforms.Create;
begin
  FItems := TPersistentObjectList.Create;
  SourceObject := nil;
end;
{ @end $858E14 }

{ @routine $858E54 TXDynamicUniforms_Destroy }
destructor TXDynamicUniforms.Destroy;
begin
  Clear;
  FItems.Free;
  inherited Destroy;
end;
{ @end $858E54 }

{ @routine $858E88 TXDynamicUniforms_Assign }
procedure TXDynamicUniforms.Assign(Source: TXDynamicUniforms);
var I: Integer;
begin
  if Assigned(Source) then
  begin
    Clear;
    for I := 0 to Source.Count - 1 do Add.Assign(Source.Get(I));
  end;
end;
{ @end $858E88 }

{ @routine $858ECC TXDynamicUniforms_AssignWithCompare }
procedure TXDynamicUniforms.AssignWithCompare(Source: TXDynamicUniforms);
var I: Integer;
begin
  if Assigned(Source) then
    for I := 0 to Source.Count - 1 do
      if (I < Count) and (Get(I).UniformIndex = Source.Get(I).UniformIndex) then
        Get(I).Components := Source.Get(I).Components;
end;
{ @end $858ECC }

{ @routine $858F40 TXDynamicUniforms_IsSame }
function TXDynamicUniforms.IsSame(Source: TXDynamicUniforms): Boolean;
var I: Integer;
begin
  Result := Assigned(Source) and (Source.Count = Count);
  if Result then
    for I := 0 to Count - 1 do
      if Get(I).UniformIndex <> Source.Get(I).UniformIndex then
      begin
        Result := False;
        Break;
      end;
end;
{ @end $858F40 }

{ @routine $858FB0 TXDynamicUniforms_SaveToBinStream }
procedure TXDynamicUniforms.SaveToBinStream(Stream: TStream);
var I, Count: Integer;
begin
  if Assigned(Stream) then
  begin
    Count := FItems.Count;
    Stream.Write(Count, SizeOf(Count));
    for I := 0 to Count - 1 do Get(I).SaveToBinStream(Stream);
  end;
end;
{ @end $858FB0 }

{ @routine $859004 TXDynamicUniforms_LoadFromBinStream }
procedure TXDynamicUniforms.LoadFromBinStream(Stream: TStream);
var I, Count: Integer;
begin
  Clear;
  if Assigned(Stream) then
  begin
    Stream.Read(Count, SizeOf(Count));
    for I := 0 to Count - 1 do Add.LoadFromBinStream(Stream);
  end;
end;
{ @end $859004 }

{ @routine $859044 TXDynamicUniforms_LoadFromStruct }
procedure TXDynamicUniforms.LoadFromStruct(Node: TOSWParserStruct);
var I: Integer;
begin
  Clear;
  if Assigned(Node) then
    for I := 0 to Node.GetCount - 1 do Add.LoadFromStruct(Node.GetChildByIndex(I));
end;
{ @end $859044 }

{ @routine $859088 TXDynamicUniforms_SaveToStruct }
procedure TXDynamicUniforms.SaveToStruct(Node: TOSWParserStruct);
var I: Integer;
begin
  if Assigned(Node) then
    for I := 0 to FItems.Count - 1 do Get(I).SaveToStruct(Node.AddChild('*'));
end;
{ @end $859088 }

{ @routine $8590D4 TXDynamicUniforms_Clear }
procedure TXDynamicUniforms.Clear;
begin
  FItems.Clean;
end;
{ @end $8590D4 }

{ @routine $8590E0 TXDynamicUniforms_Get }
function TXDynamicUniforms.Get(Index: Integer): TXDynamicUniform;
begin
  Result := TXDynamicUniform(FItems.List^[Index]);
end;
{ @end $8590E0 }

{ @routine $8590EC TXDynamicUniforms_Add }
function TXDynamicUniforms.Add: TXDynamicUniform;
begin
  Result := TXDynamicUniform.Create;
  FItems.Add(Result);
end;
{ @end $8590EC }

{ @routine $859110 TXDynamicUniforms_Count }
function TXDynamicUniforms.Count: Integer;
begin
  Result := FItems.Count;
end;
{ @end $859110 }

procedure TXDynamicUniforms.Delete(Index: Integer);
begin
  FItems.DeleteAndFree(Index);
end;

{ @routine $859118 TXDynamicUniforms_IndexOf }
function TXDynamicUniforms.IndexOf(UniformIndex: Integer): Integer;
var I: Integer;
begin
  Result := -1;
  for I := 0 to FItems.Count - 1 do
    if TXDynamicUniform(FItems.List^[I]).UniformIndex = UniformIndex then
    begin
      Result := I;
      Break;
    end;
end;
{ @end $859118 }

{ @routine $859148 TXDynamicUniforms_UniformOf }
function TXDynamicUniforms.UniformOf(UniformIndex: Integer): TXDynamicUniform;
var I: Integer;
begin
  I := IndexOf(UniformIndex);
  if (I >= 0) and (I < FItems.Count) then Result := TXDynamicUniform(FItems.List^[I])
  else Result := nil;
end;
{ @end $859148 }

{ @routine $859170 TXShaderUniform_GetLocation }
function TXShaderUniform.GetLocation: Integer;
begin
  if (Name <> '') and (Location < 0) then
  begin
    Location := Owner.ProgramHandle.GetUniformLocation(Name);
    if Location < 0 then Name := '';
  end;
  Result := Location;
end;
{ @end $859170 }

{ @routine $8591A8 TXShaderUniform_SetName }
procedure TXShaderUniform.SetName(const AName: AnsiString);
begin
  if AName <> Name then
  begin
    Name := AName;
    Location := -1;
    {$IFDEF FPC}
    FCachedValid := False;
    {$ENDIF}
  end;
end;
{ @end $8591A8 }

{ @routine $8591D0 TXShaderUniform_Create }
constructor TXShaderUniform.Create(AOwner: TXCustomShader);
begin
  Owner := AOwner;
  UniformType := sut4f;
  Name := '';
  Value := EmptyHmgMatrix;
  IsStatic := True;
  RandomValue := False;
  BindOnStart := True;
  Location := -1;
  BoneMatrices := False;
  AbsMatrix := False;
  {$IFDEF FPC}
  FCachedValid := False;
  FCachedInt := 0;
  {$ENDIF}
end;
{ @end $8591D0 }

{ @routine $85923C TXShaderUniform_Destroy }
destructor TXShaderUniform.Destroy;
begin
  inherited Destroy;
end;
{ @end $85923C }

{ @routine $859264 TXShaderUniform_Bind }
procedure TXShaderUniform.Apply(var RCI: TRenderContextInfo); // @identity Bind
{$IFDEF FPC}
var
  Loc, IntVal: Integer;
{$ENDIF}
begin
  if Assigned(Owner) then
  begin
    {$IFDEF FPC}
    if BindOnStart then
    begin
      Loc := Location;
      if (Loc < 0) and (Name <> '') then
        Loc := GetLocation;
      if Loc >= 0 then
        case UniformType of
          sut1i:
            begin
              IntVal := OSWGeometry.Round(Value[0, 0]);
              glUniform1iARB(Loc, IntVal);
              FCachedInt := IntVal;
              FCachedValid := True;
            end;
          sut1f:
            begin
              glUniform1fARB(Loc, Value[0, 0]);
              FCachedVec[0] := Value[0, 0];
              FCachedValid := True;
            end;
          sut2f:
            begin
              glUniform2fARB(Loc, Value[0, 0], Value[0, 1]);
              FCachedVec[0] := Value[0, 0];
              FCachedVec[1] := Value[0, 1];
              FCachedValid := True;
            end;
          sut3f:
            begin
              glUniform3fARB(Loc, Value[0, 0], Value[0, 1], Value[0, 2]);
              FCachedVec[0] := Value[0, 0];
              FCachedVec[1] := Value[0, 1];
              FCachedVec[2] := Value[0, 2];
              FCachedValid := True;
            end;
          sut4f:
            begin
              glUniform4fARB(Loc, Value[0, 0], Value[0, 1], Value[0, 2], Value[0, 3]);
              FCachedVec := Value[0];
              FCachedValid := True;
            end;
          sutMat4f:
            begin
              glUniformMatrix4fvARB(Loc, 1, False, @Value);
              FCachedValid := False;
            end;
        end
      else
        FCachedValid := False;
    end
    else
      FCachedValid := False;
    {$ELSE}
    if BindOnStart then
      case UniformType of
        sut1i: if GetLocation >= 0 then Owner.ProgramHandle.SetUniformL1i(Location, OSWGeometry.Round(Value[0,0]));
        sut1f: if GetLocation >= 0 then Owner.ProgramHandle.SetUniformL1f(Location, Value[0,0]);
        sut2f: if GetLocation >= 0 then Owner.ProgramHandle.SetUniformL2f(Location, Vector2fMake(Value[0,0], Value[0,1]));
        sut3f: if GetLocation >= 0 then Owner.ProgramHandle.SetUniformL3f(Location, AffineVectorMake(Value[0,0], Value[0,1], Value[0,2]));
        sut4f: if GetLocation >= 0 then Owner.ProgramHandle.SetUniformL4f(Location, Value[0]);
        sutMat4f: if GetLocation >= 0 then Owner.ProgramHandle.SetUniformMatrixL4f(Location, Value);
      end;
    {$ENDIF}
    if BoneMatrices then RCI.States.BoneMatricesLocation := GetLocation;
    if not IsStatic then RCI.States.SetSpecialTag(stagDynamicUniforms);
  end;
end;
{ @end $859264 }

{ @routine $8593C8 TXShaderUniform_BindDynamic }
procedure TXShaderUniform.Apply(Item: TXDynamicUniform); // @identity BindDynamic
{$IFDEF FPC}
var
  Loc, IntVal: Integer;
  V0, V1, V2, V3: Single;
{$ENDIF}
begin
  {$IFDEF FPC}
  Loc := Location;
  if Loc < 0 then
  begin
    if Name = '' then Exit;
    Loc := GetLocation;
    if Loc < 0 then Exit;
  end;
  case UniformType of
    sut1i:
      begin
        IntVal := OSWGeometry.Round(Item.Components[0, 0]);
        if (not FCachedValid) or (FCachedInt <> IntVal) then
        begin
          glUniform1iARB(Loc, IntVal);
          FCachedInt := IntVal;
          FCachedValid := True;
        end;
      end;
    sut1f:
      begin
        V0 := Item.Components[0, 0];
        if (not FCachedValid) or (FCachedVec[0] <> V0) then
        begin
          glUniform1fARB(Loc, V0);
          FCachedVec[0] := V0;
          FCachedValid := True;
        end;
      end;
    sut2f:
      begin
        V0 := Item.Components[0, 0];
        V1 := Item.Components[0, 1];
        if (not FCachedValid) or (FCachedVec[0] <> V0) or (FCachedVec[1] <> V1) then
        begin
          glUniform2fARB(Loc, V0, V1);
          FCachedVec[0] := V0;
          FCachedVec[1] := V1;
          FCachedValid := True;
        end;
      end;
    sut3f:
      begin
        V0 := Item.Components[0, 0];
        V1 := Item.Components[0, 1];
        V2 := Item.Components[0, 2];
        if (not FCachedValid) or (FCachedVec[0] <> V0) or (FCachedVec[1] <> V1) or (FCachedVec[2] <> V2) then
        begin
          glUniform3fARB(Loc, V0, V1, V2);
          FCachedVec[0] := V0;
          FCachedVec[1] := V1;
          FCachedVec[2] := V2;
          FCachedValid := True;
        end;
      end;
    sut4f:
      begin
        V0 := Item.Components[0, 0];
        V1 := Item.Components[0, 1];
        V2 := Item.Components[0, 2];
        V3 := Item.Components[0, 3];
        if (not FCachedValid) or (FCachedVec[0] <> V0) or (FCachedVec[1] <> V1) or
           (FCachedVec[2] <> V2) or (FCachedVec[3] <> V3) then
        begin
          glUniform4fARB(Loc, V0, V1, V2, V3);
          FCachedVec[0] := V0;
          FCachedVec[1] := V1;
          FCachedVec[2] := V2;
          FCachedVec[3] := V3;
          FCachedValid := True;
        end;
      end;
    sutMat4f:
      begin
        glUniformMatrix4fvARB(Loc, 1, False, @Item.Components);
        FCachedValid := False;
      end;
  end;
  {$ELSE}
  case UniformType of
    sut1i: if GetLocation >= 0 then Owner.ProgramHandle.SetUniformL1i(Location, OSWGeometry.Round(Item.Components[0,0]));
    sut1f: if GetLocation >= 0 then Owner.ProgramHandle.SetUniformL1f(Location, Item.Components[0,0]);
    sut2f: if GetLocation >= 0 then Owner.ProgramHandle.SetUniformL2f(Location, Vector2fMake(Item.Components[0,0], Item.Components[0,1]));
    sut3f: if GetLocation >= 0 then Owner.ProgramHandle.SetUniformL3f(Location, AffineVectorMake(Item.Components[0,0], Item.Components[0,1], Item.Components[0,2]));
    sut4f: if GetLocation >= 0 then Owner.ProgramHandle.SetUniformL4f(Location, Item.Components[0]);
    sutMat4f: if GetLocation >= 0 then Owner.ProgramHandle.SetUniformMatrixL4f(Location, Item.Components);
  end;
  {$ENDIF}
end;
{ @end $8593C8 }

{ @routine $8594F0 TXShaderUniform_ApplyDynamic }
procedure TXShaderUniform.ApplyDynamic(var RCI: TRenderContextInfo);
{$IFDEF FPC}
var
  Loc, IntVal: Integer;
  V0, V1, V2, V3: Single;
{$ENDIF}
begin
  {$IFDEF FPC}
  Loc := Location;
  if (Loc < 0) and (Name <> '') then
    Loc := GetLocation;
  if Loc >= 0 then
    case UniformType of
      sut1i:
        begin
          IntVal := OSWGeometry.Round(Value[0, 0]);
          if (not FCachedValid) or (FCachedInt <> IntVal) then
          begin
            glUniform1iARB(Loc, IntVal);
            FCachedInt := IntVal;
            FCachedValid := True;
          end;
        end;
      sut1f:
        begin
          V0 := Value[0, 0];
          if (not FCachedValid) or (FCachedVec[0] <> V0) then
          begin
            glUniform1fARB(Loc, V0);
            FCachedVec[0] := V0;
            FCachedValid := True;
          end;
        end;
      sut2f:
        begin
          V0 := Value[0, 0];
          V1 := Value[0, 1];
          if (not FCachedValid) or (FCachedVec[0] <> V0) or (FCachedVec[1] <> V1) then
          begin
            glUniform2fARB(Loc, V0, V1);
            FCachedVec[0] := V0;
            FCachedVec[1] := V1;
            FCachedValid := True;
          end;
        end;
      sut3f:
        begin
          V0 := Value[0, 0];
          V1 := Value[0, 1];
          V2 := Value[0, 2];
          if (not FCachedValid) or (FCachedVec[0] <> V0) or (FCachedVec[1] <> V1) or (FCachedVec[2] <> V2) then
          begin
            glUniform3fARB(Loc, V0, V1, V2);
            FCachedVec[0] := V0;
            FCachedVec[1] := V1;
            FCachedVec[2] := V2;
            FCachedValid := True;
          end;
        end;
      sut4f:
        begin
          V0 := Value[0, 0];
          V1 := Value[0, 1];
          V2 := Value[0, 2];
          V3 := Value[0, 3];
          if (not FCachedValid) or (FCachedVec[0] <> V0) or (FCachedVec[1] <> V1) or
             (FCachedVec[2] <> V2) or (FCachedVec[3] <> V3) then
          begin
            glUniform4fARB(Loc, V0, V1, V2, V3);
            FCachedVec[0] := V0;
            FCachedVec[1] := V1;
            FCachedVec[2] := V2;
            FCachedVec[3] := V3;
            FCachedValid := True;
          end;
        end;
      sutMat4f:
        begin
          glUniformMatrix4fvARB(Loc, 1, False, @Value);
          FCachedValid := False;
        end;
    end;
  {$ELSE}
  case UniformType of
    sut1i: if GetLocation >= 0 then Owner.ProgramHandle.SetUniformL1i(Location, OSWGeometry.Round(Value[0,0]));
    sut1f: if GetLocation >= 0 then Owner.ProgramHandle.SetUniformL1f(Location, Value[0,0]);
    sut2f: if GetLocation >= 0 then Owner.ProgramHandle.SetUniformL2f(Location, Vector2fMake(Value[0,0], Value[0,1]));
    sut3f: if GetLocation >= 0 then Owner.ProgramHandle.SetUniformL3f(Location, AffineVectorMake(Value[0,0], Value[0,1], Value[0,2]));
    sut4f: if GetLocation >= 0 then Owner.ProgramHandle.SetUniformL4f(Location, Value[0]);
    sutMat4f: if GetLocation >= 0 then Owner.ProgramHandle.SetUniformMatrixL4f(Location, Value);
  end;
  {$ENDIF}
  if BoneMatrices then RCI.States.BoneMatricesLocation := GetLocation;
  if not IsStatic then RCI.States.SetSpecialTag(stagDynamicUniforms);
end;
{ @end $8594F0 }

procedure TXShaderUniform.Assign(Source: TXShaderUniform);
begin
  if Assigned(Source) then
  begin
    UniformType := Source.UniformType;
    Name := Source.Name;
    Value := Source.Value;
    IsStatic := Source.IsStatic;
    RandomValue := Source.RandomValue;
    BindOnStart := Source.BindOnStart;
    BoneMatrices := Source.BoneMatrices;
    AbsMatrix := Source.AbsMatrix;
    Location := -1;
    {$IFDEF FPC}
    FCachedValid := False;
    {$ENDIF}
  end;
end;

{ @routine $859640 TXShaderUniform_LoadFromStruct }
procedure TXShaderUniform.LoadFromStruct(Node: TOSWParserStruct);
begin
  if Assigned(Node) then
  begin
    SetName(Node.ReadAsString('name', ''));
    UniformType := StringToShaderUniformType(Node.ReadAsString('type', ''));
    IsStatic := Node.ReadAsBoolean('static', True);
    RandomValue := Node.ReadAsBoolean('random', False);
    BindOnStart := Node.ReadAsBoolean('bindOnStart', True);
    BoneMatrices := Node.ReadAsBoolean('boneMatrices', False);
    AbsMatrix := Node.ReadAsBoolean('absMatrix', False);
    case UniformType of
      sut1i: Value[0,0] := Node.ReadAsInteger('value', 0);
      sut1f: Value[0,0] := Node.ReadAsSingle('value', 0);
      sut2f: Value[0] := Node.ReadAsVector('value', NullHmgVector, 4);
    sut3f: Value[0] := Node.ReadAsVector('value', NullHmgVector, 4);
    sut4f: Value[0] := Node.ReadAsVector('value', NullHmgVector, 4);
      sutMat4f:
        begin
          Value[0] := Node.ReadAsVector('value.0', NullHmgVector, 4);
          Value[1] := Node.ReadAsVector('value.1', NullHmgVector, 4);
          Value[2] := Node.ReadAsVector('value.2', NullHmgVector, 4);
          Value[3] := Node.ReadAsVector('value.3', NullHmgVector, 4);
        end;
    end;
  end;
end;
{ @end $859640 }

procedure TXShaderUniform.SaveToStruct(Node: TOSWParserStruct);
begin
  if Assigned(Node) then
  begin
    Node.WriteAsString('name', Name);
    Node.WriteAsString('type', ShaderUniformTypeToString(UniformType));
    Node.WriteAsBoolean('static', IsStatic);
    Node.WriteAsBoolean('random', RandomValue);
    Node.WriteAsBoolean('bindOnStart', BindOnStart);
    Node.WriteAsBoolean('boneMatrices', BoneMatrices);
    Node.WriteAsBoolean('absMatrix', AbsMatrix);
    case UniformType of
      sut1i: Node.WriteAsInteger('value', OSWGeometry.Round(Value[0,0]));
      sut1f: Node.WriteAsSingle('value', Value[0,0]);
      sut2f: Node.WriteAsVector('value', Value[0], 4);
      sut3f: Node.WriteAsVector('value', Value[0], 4);
      sut4f: Node.WriteAsVector('value', Value[0], 4);
      sutMat4f: begin
        Node.WriteAsVector('value.0', Value[0], 4);
        Node.WriteAsVector('value.1', Value[1], 4);
        Node.WriteAsVector('value.2', Value[2], 4);
        Node.WriteAsVector('value.3', Value[3], 4);
      end;
    end;
  end;
end;

{ @routine $859958 TXCustomShader_Create }
constructor TXCustomShader.Create;
{$IFDEF FPC}{$IFNDEF LINUX}
var
  Reg: TXShaderRegister;
{$ENDIF}{$ENDIF}
begin
  FProgramHandle := TOSWProgramHandle.Create;
  VertexSource := '';
  FragmentSource := '';
  EnvFlags := [];
  Uniforms := TPersistentObjectList.Create;
  FUsedTexLevels := TIntegerList.Create;
  Changed := False;
  Initialized := False;
  Active := False;
  TangentSpace := False;
  SupportsSkinning := False;
  MaxBones := 0;
  Decal := False;
  ShadowColorLocation := {$IFDEF FPC}-2{$ELSE}-1{$ENDIF};
  EyePosLocation := {$IFDEF FPC}-2{$ELSE}-1{$ENDIF};
  CameraMVMLocation := {$IFDEF FPC}-2{$ELSE}-1{$ENDIF};
  FogModeLocation := {$IFDEF FPC}-2{$ELSE}-1{$ENDIF};
  ShadowedLocation := {$IFDEF FPC}-2{$ELSE}-1{$ENDIF};
  TexShadowLocation := {$IFDEF FPC}-2{$ELSE}-1{$ENDIF};
  VertexColorLocation := {$IFDEF FPC}-2{$ELSE}-1{$ENDIF};
  NewTimeLocation := {$IFDEF FPC}-2{$ELSE}-1{$ENDIF};
  TexGenLocation := {$IFDEF FPC}-2{$ELSE}-1{$ENDIF};
  ShadowSizeLocation := {$IFDEF FPC}-2{$ELSE}-1{$ENDIF};
  PostProcLocation := {$IFDEF FPC}-2{$ELSE}-1{$ENDIF};
  {$IFDEF FPC}{$IFNDEF LINUX}
  FInstancedProgram := 0;
  FInstancedAttempted := False;
  FInstancedContext := 0;
  FInstViewLoc := -1;
  FInstProjLoc := -1;
  for Reg := Low(TXShaderRegister) to High(TXShaderRegister) do
    FInstEnvLocs[Reg] := -1;
  FInstUniformLocs := nil;
  FInstCustColorUniformIdx := -1;
  FInstCustColorLoc := -1;
  FInstHasUnsupportedDynamic := False;
  FInstSkinnedProgram := 0;
  FInstSkinnedAttempted := False;
  FInstSkinnedContext := 0;
  FInstSkinnedViewLoc := -1;
  FInstSkinnedProjLoc := -1;
  FInstSkinnedBoneTexLoc := -1;
  FInstSkinnedBoneTexInvSizeLoc := -1;
  FInstSkinnedFastFragLoc := -1;
  for Reg := Low(TXShaderRegister) to High(TXShaderRegister) do
    FInstSkinnedEnvLocs[Reg] := -1;
  FInstSkinnedUniformLocs := nil;
  FInstSkinnedCustColorUniformIdx := -1;
  FInstSkinnedCustColorLoc := -1;
  {$ENDIF}{$ENDIF}
end;
{ @end $859958 }

{ @routine $859A3C TXCustomShader_Destroy }
destructor TXCustomShader.Destroy;
begin
  {$IFDEF FPC}{$IFNDEF LINUX}
  DestroyInstancedProgram;
  {$ENDIF}{$ENDIF}
  ProgramHandle.Free;
  Clear;
  Uniforms.Free;
  UsedTexLevels.Free;
  inherited Destroy;
end;
{ @end $859A3C }

{ @routine $859A80 TXCustomShader_SetVertexProgram }
procedure TXCustomShader.SetVertexProgram(const Value: AnsiString);
begin
  VertexSource := Value;
  Changed := True;
end;
{ @end $859A80 }

{ @routine $859A98 TXCustomShader_SetFragmentProgram }
procedure TXCustomShader.SetFragmentProgram(const Value: AnsiString);
begin
  FragmentSource := Value;
  Changed := True;
end;
{ @end $859A98 }

{ @routine $859AB0 TXCustomShader_CreateProgram }
procedure TXCustomShader.CreateProgram;
var Failed: Boolean; MaxComponents: Integer;
begin
  if not Initialized then
  begin
    Failed := False;
    Changed := False;
    ProgramHandle.AllocateHandle;
    ParseVendorGLSLProgram(VertexSource);
    ParseVendorGLSLProgram(FragmentSource);
    try
      ProgramHandle.AddShader(TOSWVertexShaderHandle, VertexSource, False);
    except
      Failed := True;
      eLog(VertexFileName + ' - ' + ProgramHandle.InfoLog);
    end;
    try
      if not Failed then ProgramHandle.AddShader(TOSWFragmentShaderHandle, FragmentSource, False);
    except
      Failed := True;
      eLog(FragmentFileName + ' - ' + ProgramHandle.InfoLog);
    end;
    if not ProgramHandle.LinkProgram or Failed then
    begin
      if vIgnoreOpenGLErrors then Initialized := True else Initialized := False;
      ClearGLError;
    end
    else Initialized := True;
    if not Initialized then ProgramHandle.DestroyHandle;
    glGetIntegerv($8B4A, @MaxComponents);
    if MaxBones > MaxComponents div 16 + 8 then MaxBones := MaxComponents div 16;
  end;
end;
{ @end $859AB0 }

{ @routine $859CA0 TXCustomShader_DestroyProgram }
procedure TXCustomShader.DestroyProgram;
var I: Integer;
begin
  {$IFDEF FPC}{$IFNDEF LINUX}
  DestroyInstancedProgram;
  {$ENDIF}{$ENDIF}
  Initialized := False;
  Active := False;
  ProgramHandle.DestroyHandle;
  for I := 0 to Uniforms.Count - 1 do
  begin
    TXShaderUniform(Uniforms.List^[I]).Location := -1;
    {$IFDEF FPC}
    TXShaderUniform(Uniforms.List^[I]).FCachedValid := False;
    {$ENDIF}
  end;
  ShadowColorLocation := {$IFDEF FPC}-2{$ELSE}-1{$ENDIF};
  EyePosLocation := {$IFDEF FPC}-2{$ELSE}-1{$ENDIF};
  CameraMVMLocation := {$IFDEF FPC}-2{$ELSE}-1{$ENDIF};
  FogModeLocation := {$IFDEF FPC}-2{$ELSE}-1{$ENDIF};
  ShadowedLocation := {$IFDEF FPC}-2{$ELSE}-1{$ENDIF};
  TexShadowLocation := {$IFDEF FPC}-2{$ELSE}-1{$ENDIF};
  VertexColorLocation := {$IFDEF FPC}-2{$ELSE}-1{$ENDIF};
  NewTimeLocation := {$IFDEF FPC}-2{$ELSE}-1{$ENDIF};
  TexGenLocation := {$IFDEF FPC}-2{$ELSE}-1{$ENDIF};
  ShadowSizeLocation := {$IFDEF FPC}-2{$ELSE}-1{$ENDIF};
  PostProcLocation := {$IFDEF FPC}-2{$ELSE}-1{$ENDIF};
end;
{ @end $859CA0 }

{ @routine $859D2C TXCustomShader_Clear }
procedure TXCustomShader.Clear;
var I: Integer;
begin
  {$IFDEF FPC}{$IFNDEF LINUX}
  DestroyInstancedProgram;
  {$ENDIF}{$ENDIF}
  VertexSource := '';
  FragmentSource := '';
  EnvFlags := [];
  for I := 0 to Uniforms.Count - 1 do TObject(Uniforms[I]).Free;
  Uniforms.Clear;
  Changed := True;
  Active := False;
  TangentSpace := False;
  SupportsSkinning := False;
  MaxBones := 0;
  Decal := False;
  ShadowColorLocation := {$IFDEF FPC}-2{$ELSE}-1{$ENDIF};
  EyePosLocation := {$IFDEF FPC}-2{$ELSE}-1{$ENDIF};
  CameraMVMLocation := {$IFDEF FPC}-2{$ELSE}-1{$ENDIF};
  FogModeLocation := {$IFDEF FPC}-2{$ELSE}-1{$ENDIF};
  ShadowedLocation := {$IFDEF FPC}-2{$ELSE}-1{$ENDIF};
  TexShadowLocation := {$IFDEF FPC}-2{$ELSE}-1{$ENDIF};
  VertexColorLocation := {$IFDEF FPC}-2{$ELSE}-1{$ENDIF};
  NewTimeLocation := {$IFDEF FPC}-2{$ELSE}-1{$ENDIF};
  TexGenLocation := {$IFDEF FPC}-2{$ELSE}-1{$ENDIF};
  ShadowSizeLocation := {$IFDEF FPC}-2{$ELSE}-1{$ENDIF};
  PostProcLocation := {$IFDEF FPC}-2{$ELSE}-1{$ENDIF};
end;
{ @end $859D2C }

procedure TXCustomShader.DeleteUniform(Index: Integer);
begin
  if (Index >= 0) and (Index < Uniforms.Count) then
  begin
    Uniforms[Index].Free;
    Uniforms.Delete(Index);
  end;
end;

{ @routine $859DE4 TXCustomShader_AddUniform }
function TXCustomShader.AddUniform: TXShaderUniform;
begin
  Result := TXShaderUniform.Create(Self);
  Uniforms.Add(Result);
end;
{ @end $859DE4 }

function TXCustomShader.GetUniformByName(const Name: AnsiString): TXShaderUniform;
var I: Integer;
begin
  Result := nil;
  for I := 0 to Uniforms.Count - 1 do
    if SameText(TXShaderUniform(Uniforms[I]).Name, Name) then
    begin
      Result := TXShaderUniform(Uniforms[I]);
      Break;
    end;
end;

{ @routine $859E08 TXCustomShader_GetUniformIndexByName }
function TXCustomShader.GetUniformIndexByName(const Name: AnsiString): Integer;
var I: Integer;
begin
  Result := -1;
  for I := 0 to Uniforms.Count - 1 do
    if SameText(TXShaderUniform(Uniforms[I]).Name, Name) then
    begin
      Result := I;
      Break;
    end;
end;
{ @end $859E08 }

{ @routine $859E50 TXCustomShader_GetUniformByIndex }
function TXCustomShader.GetUniformByIndex(Index: Integer): TXShaderUniform;
begin
  if (Index >= 0) and (Index < Uniforms.Count) then Result := TXShaderUniform(Uniforms[Index])
  else Result := nil;
end;
{ @end $859E50 }

{ @routine $859E74 TXCustomShader_GetUniformsCount }
function TXCustomShader.GetUniformsCount: Integer;
begin
  Result := Uniforms.Count;
end;
{ @end $859E74 }

{ @routine $859E7C TXCustomShader_AddUsedTexLevel }
procedure TXCustomShader.AddUsedTexLevel(Level: Integer);
var I: Integer;
begin
  for I := 0 to UsedTexLevels.Count - 1 do
    if Level = UsedTexLevels.Get(I) then Exit;
  UsedTexLevels.Push(Level);
end;
{ @end $859E7C }

procedure TXCustomShader.DeleteUsedTexLevel(Level: Integer);
var I: Integer;
begin
  for I := UsedTexLevels.Count - 1 downto 0 do
    if UsedTexLevels[I] = Level then UsedTexLevels.Delete(I);
end;

{ @routine $859EB4 TXCustomShader_ApplyUniforms }
procedure TXCustomShader.ApplyUniforms(var RCI: TRenderContextInfo; Env: TXCustomShaderEnv);
var I: Integer;
begin
  if srShadowColor in EnvFlags then
  begin
    if ShadowColorLocation = {$IFDEF FPC}-2{$ELSE}-1{$ENDIF} then ShadowColorLocation := ProgramHandle.GetUniformLocation(cTXShaderRegisterValue[srShadowColor]);
    if ShadowColorLocation >= 0 then ProgramHandle.SetUniformL4f(ShadowColorLocation, Env.ShadowColor);
  end;
  if srEyePos in EnvFlags then
  begin
    if EyePosLocation = {$IFDEF FPC}-2{$ELSE}-1{$ENDIF} then EyePosLocation := ProgramHandle.GetUniformLocation(cTXShaderRegisterValue[srEyePos]);
    if EyePosLocation >= 0 then ProgramHandle.SetUniformL4f(EyePosLocation, Env.EyePos);
  end;
  if srCameraMVM in EnvFlags then
  begin
    if CameraMVMLocation = {$IFDEF FPC}-2{$ELSE}-1{$ENDIF} then CameraMVMLocation := ProgramHandle.GetUniformLocation(cTXShaderRegisterValue[srCameraMVM]);
    if CameraMVMLocation >= 0 then ProgramHandle.SetUniformMatrixL4f(CameraMVMLocation, Env.CameraMVM);
  end;
  if srFogMode in EnvFlags then
  begin
    if FogModeLocation = {$IFDEF FPC}-2{$ELSE}-1{$ENDIF} then FogModeLocation := ProgramHandle.GetUniformLocation(cTXShaderRegisterValue[srFogMode]);
    if FogModeLocation >= 0 then if Env.FogEnabled and (stFog in RCI.States.EnabledStates) then ProgramHandle.SetUniformL1i(FogModeLocation, Ord(Env.FogMode) + 1)
        else ProgramHandle.SetUniformL1i(FogModeLocation, 0);
  end;
  if srShadowed in EnvFlags then
  begin
    if ShadowedLocation = {$IFDEF FPC}-2{$ELSE}-1{$ENDIF} then ShadowedLocation := ProgramHandle.GetUniformLocation(cTXShaderRegisterValue[srShadowed]);
    if ShadowedLocation >= 0 then if Env.Shadowed then ProgramHandle.SetUniformL1i(ShadowedLocation, 1) else ProgramHandle.SetUniformL1i(ShadowedLocation, 0);
  end;
  if srTexShadow in EnvFlags then
  begin
    if TexShadowLocation = {$IFDEF FPC}-2{$ELSE}-1{$ENDIF} then TexShadowLocation := ProgramHandle.GetUniformLocation(cTXShaderRegisterValue[srTexShadow]);
    if TexShadowLocation >= 0 then ProgramHandle.SetUniformL1i(TexShadowLocation, Env.TexShadow);
  end;
  if srVertexColor in EnvFlags then
  begin
    if VertexColorLocation = {$IFDEF FPC}-2{$ELSE}-1{$ENDIF} then VertexColorLocation := ProgramHandle.GetUniformLocation(cTXShaderRegisterValue[srVertexColor]);
    if VertexColorLocation >= 0 then ProgramHandle.SetUniformL1i(VertexColorLocation, Env.VertexColor);
  end;
  if srNewTime in EnvFlags then
  begin
    if NewTimeLocation = {$IFDEF FPC}-2{$ELSE}-1{$ENDIF} then NewTimeLocation := ProgramHandle.GetUniformLocation(cTXShaderRegisterValue[srNewTime]);
    if NewTimeLocation >= 0 then ProgramHandle.SetUniformL1f(NewTimeLocation, Env.NewTime);
  end;
  if srTexGen in EnvFlags then
  begin
    if TexGenLocation = {$IFDEF FPC}-2{$ELSE}-1{$ENDIF} then TexGenLocation := ProgramHandle.GetUniformLocation(cTXShaderRegisterValue[srTexGen]);
    if TexGenLocation >= 0 then ProgramHandle.SetUniformL1i(TexGenLocation, Env.TexGen);
  end;
  if srShadowSize in EnvFlags then
  begin
    if ShadowSizeLocation = {$IFDEF FPC}-2{$ELSE}-1{$ENDIF} then ShadowSizeLocation := ProgramHandle.GetUniformLocation(cTXShaderRegisterValue[srShadowSize]);
    if ShadowSizeLocation >= 0 then ProgramHandle.SetUniformL1i(ShadowSizeLocation, Env.ShadowSize);
  end;
  if srPostProc in EnvFlags then
  begin
    if PostProcLocation = {$IFDEF FPC}-2{$ELSE}-1{$ENDIF} then PostProcLocation := ProgramHandle.GetUniformLocation(cTXShaderRegisterValue[srPostProc]);
    if PostProcLocation >= 0 then ProgramHandle.SetUniformL1fv(PostProcLocation, 6, @Env.PostProc);
  end;
  for I := 0 to Uniforms.Count - 1 do TXShaderUniform(Uniforms.List^[I]).Apply(RCI);
end;
{ @end $859EB4 }

{ @routine $85A144 TXCustomShader_Compile }
procedure TXCustomShader.Compile;
begin
  if Changed then
  begin
    DestroyProgram;
    CreateProgram;
  end;
end;
{ @end $85A144 }

procedure TXCustomShader.Recompile;
begin
  DestroyProgram;
  CreateProgram;
end;

procedure TXCustomShader.RecompileRequest;
begin
  Changed := True;
end;

{ @routine $85A160 TXCustomShader_Apply }
procedure TXCustomShader.Apply(var RCI: TRenderContextInfo; Env: TXCustomShaderEnv);
var I: Integer;
begin
  if Changed or (ProgramHandle.Handle = 0) then
  begin
    DestroyProgram;
    CreateProgram;
  end;
  if Initialized then
  begin
    ProgramHandle.UseProgramObject;
    ApplyUniforms(RCI, Env);
    if TangentSpace then RCI.States.SetSpecialTag(stagTangentSpace);
    if SupportsSkinning then RCI.States.SetSpecialTag(stagHardwareSkinned);
    if UsedTexLevels.Count > 0 then
    begin
      RCI.States.SetSpecialTag(stagMultiTextured);
      RCI.States.ShaderTextureLevels := [];
      for I := 0 to MinInteger(UsedTexLevels.Count, 8) - 1 do RCI.States.SetTexUnit(TOSWTexUnit(UsedTexLevels.Get(I)));
    end;
    Active := True;
  end;
end;
{ @end $85A160 }

{ @routine $85A228 TXCustomShader_UnApply }
procedure TXCustomShader.UnApply(var RCI: TRenderContextInfo);
begin
  if Initialized then ProgramHandle.EndUseProgramObject;
  if TangentSpace then RCI.States.UnsetSpecialTag(stagTangentSpace);
  if SupportsSkinning then RCI.States.UnsetSpecialTag(stagHardwareSkinned);
  if UsedTexLevels.Count > 0 then
  begin
    RCI.States.UnsetSpecialTag(stagMultiTextured);
    RCI.States.ShaderTextureLevels := [];
  end;
  RCI.States.UnsetSpecialTag(stagDynamicUniforms);
  RCI.States.BoneMatricesLocation := -1;
  Active := False;
end;
{ @end $85A228 }

{ @routine $85A2A0 TXCustomShader_LoadFromStruct }
procedure TXCustomShader.LoadFromStruct(Node: TOSWParserStruct);
var I: Integer; Child: TOSWParserStruct;
begin
  if Assigned(Node) then
  begin
    Clear;
    VertexFileName := Node.ReadAsString('vertex', '');
    FragmentFileName := Node.ReadAsString('fragment', '');
    TangentSpace := Node.ReadAsBoolean('tangentSpace', False);
    SupportsSkinning := Node.ReadAsBoolean('boneMatrices', False);
    MaxBones := Node.ReadAsInteger('boneMatricesCount', 0);
    if FileStreamExists(VertexFileName) then VertexSource := LoadStringFromFile(VertexFileName);
    if FileStreamExists(FragmentFileName) then FragmentSource := LoadStringFromFile(FragmentFileName);
    if Node.ReadAsBoolean(cTXShaderRegisterValue[srShadowColor], False) then EnvFlags := EnvFlags + [srShadowColor];
    if Node.ReadAsBoolean(cTXShaderRegisterValue[srEyePos], False) then EnvFlags := EnvFlags + [srEyePos];
    if Node.ReadAsBoolean(cTXShaderRegisterValue[srCameraMVM], False) then EnvFlags := EnvFlags + [srCameraMVM];
    if Node.ReadAsBoolean(cTXShaderRegisterValue[srFogMode], False) then EnvFlags := EnvFlags + [srFogMode];
    if Node.ReadAsBoolean(cTXShaderRegisterValue[srShadowed], False) then EnvFlags := EnvFlags + [srShadowed];
    if Node.ReadAsBoolean(cTXShaderRegisterValue[srVertexColor], False) then EnvFlags := EnvFlags + [srVertexColor];
    if Node.ReadAsBoolean(cTXShaderRegisterValue[srTexShadow], False) then EnvFlags := EnvFlags + [srTexShadow];
    if Node.ReadAsBoolean(cTXShaderRegisterValue[srNewTime], False) then EnvFlags := EnvFlags + [srNewTime];
    if Node.ReadAsBoolean(cTXShaderRegisterValue[srTexGen], False) then EnvFlags := EnvFlags + [srTexGen];
    if Node.ReadAsBoolean(cTXShaderRegisterValue[srShadowSize], False) then EnvFlags := EnvFlags + [srShadowSize];
    if Node.ReadAsBoolean(cTXShaderRegisterValue[srPostProc], False) then EnvFlags := EnvFlags + [srPostProc];
    Decal := Node.ReadAsBoolean('decal', False);
    Child := Node.GetChild('usedtexlevels');
    if Assigned(Child) then
      for I := 0 to Child.GetCount - 1 do AddUsedTexLevel(Child.GetChildByIndex(I).GetAsInteger);
    Child := Node.GetChild('uniforms');
    if Assigned(Child) then
      for I := 0 to Child.GetCount - 1 do AddUniform.LoadFromStruct(Child.GetChildByIndex(I));
  end;
end;
{ @end $85A2A0 }

procedure TXCustomShader.SaveToStruct(Node: TOSWParserStruct);
var I: Integer; Child: TOSWParserStruct;
begin
  if Assigned(Node) then
  begin
    if VertexFileName <> '' then SaveStringToFile(VertexFileName, VertexSource);
    if FragmentFileName <> '' then SaveStringToFile(FragmentFileName, FragmentSource);
    Node.WriteAsString('vertex', VertexFileName);
    Node.WriteAsString('fragment', FragmentFileName);
    Node.WriteAsBoolean('tangentSpace', TangentSpace);
    Node.WriteAsBoolean('boneMatrices', SupportsSkinning);
    Node.WriteAsInteger('boneMatricesCount', MaxBones);
    if srShadowColor in EnvFlags then Node.WriteAsBoolean(cTXShaderRegisterValue[srShadowColor], True);
    if srEyePos in EnvFlags then Node.WriteAsBoolean(cTXShaderRegisterValue[srEyePos], True);
    if srCameraMVM in EnvFlags then Node.WriteAsBoolean(cTXShaderRegisterValue[srCameraMVM], True);
    if srFogMode in EnvFlags then Node.WriteAsBoolean(cTXShaderRegisterValue[srFogMode], True);
    if srShadowed in EnvFlags then Node.WriteAsBoolean(cTXShaderRegisterValue[srShadowed], True);
    if srVertexColor in EnvFlags then Node.WriteAsBoolean(cTXShaderRegisterValue[srVertexColor], True);
    if srTexShadow in EnvFlags then Node.WriteAsBoolean(cTXShaderRegisterValue[srTexShadow], True);
    if srNewTime in EnvFlags then Node.WriteAsBoolean(cTXShaderRegisterValue[srNewTime], True);
    if srTexGen in EnvFlags then Node.WriteAsBoolean(cTXShaderRegisterValue[srTexGen], True);
    if srShadowSize in EnvFlags then Node.WriteAsBoolean(cTXShaderRegisterValue[srShadowSize], True);
    if srPostProc in EnvFlags then Node.WriteAsBoolean(cTXShaderRegisterValue[srPostProc], True);
    Node.WriteAsBoolean('decal', Decal);
    Child := Node.AddChild('usedtexlevels');
    for I := 0 to UsedTexLevels.Count - 1 do Child.WriteAsInteger('*', UsedTexLevels[I]);
    Child := Node.AddChild('uniforms');
    for I := 0 to GetUniformsCount - 1 do GetUniformByIndex(I).SaveToStruct(Child.AddChild('*'));
  end;
end;

{ @routine $85A694 TXCustomShader_ApplyDynamicUniforms }
procedure TXCustomShader.ApplyDynamicUniforms(Values: TXDynamicUniforms);
var
  I: Integer;
  Item: TXDynamicUniform;
  Uniform: TXShaderUniform;
{$IFDEF FPC}
  Cnt, Loc, IntVal: Integer;
  ItemsList, UniformsList: PPointerObjectList;
  V0, V1, V2, V3: Single;
{$ENDIF}
begin
  {$IFDEF FPC}
  Cnt := Values.FItems.Count;
  if Cnt = 0 then Exit;
  ItemsList := Values.FItems.List;
  UniformsList := Uniforms.List;
  for I := 0 to Cnt - 1 do
  begin
    Item := TXDynamicUniform(ItemsList^[I]);
    Uniform := TXShaderUniform(UniformsList^[Item.UniformIndex]);
    if not Uniform.IsStatic then
    begin
      if Uniform.AbsMatrix then Item.Components := Values.SourceObject.AbsoluteMatrixAsAddress^;
      Loc := Uniform.Location;
      if Loc < 0 then
      begin
        if Uniform.Name = '' then Continue;
        Loc := Uniform.GetLocation;
        if Loc < 0 then Continue;
      end;
      case Uniform.UniformType of
        sut1i:
          begin
            IntVal := OSWGeometry.Round(Item.Components[0, 0]);
            if (not Uniform.FCachedValid) or (Uniform.FCachedInt <> IntVal) then
            begin
              glUniform1iARB(Loc, IntVal);
              Uniform.FCachedInt := IntVal;
              Uniform.FCachedValid := True;
            end;
          end;
        sut1f:
          begin
            V0 := Item.Components[0, 0];
            if (not Uniform.FCachedValid) or (Uniform.FCachedVec[0] <> V0) then
            begin
              glUniform1fARB(Loc, V0);
              Uniform.FCachedVec[0] := V0;
              Uniform.FCachedValid := True;
            end;
          end;
        sut2f:
          begin
            V0 := Item.Components[0, 0];
            V1 := Item.Components[0, 1];
            if (not Uniform.FCachedValid) or (Uniform.FCachedVec[0] <> V0) or (Uniform.FCachedVec[1] <> V1) then
            begin
              glUniform2fARB(Loc, V0, V1);
              Uniform.FCachedVec[0] := V0;
              Uniform.FCachedVec[1] := V1;
              Uniform.FCachedValid := True;
            end;
          end;
        sut3f:
          begin
            V0 := Item.Components[0, 0];
            V1 := Item.Components[0, 1];
            V2 := Item.Components[0, 2];
            if (not Uniform.FCachedValid) or (Uniform.FCachedVec[0] <> V0) or
               (Uniform.FCachedVec[1] <> V1) or (Uniform.FCachedVec[2] <> V2) then
            begin
              glUniform3fARB(Loc, V0, V1, V2);
              Uniform.FCachedVec[0] := V0;
              Uniform.FCachedVec[1] := V1;
              Uniform.FCachedVec[2] := V2;
              Uniform.FCachedValid := True;
            end;
          end;
        sut4f:
          begin
            V0 := Item.Components[0, 0];
            V1 := Item.Components[0, 1];
            V2 := Item.Components[0, 2];
            V3 := Item.Components[0, 3];
            if (not Uniform.FCachedValid) or (Uniform.FCachedVec[0] <> V0) or
               (Uniform.FCachedVec[1] <> V1) or (Uniform.FCachedVec[2] <> V2) or
               (Uniform.FCachedVec[3] <> V3) then
            begin
              glUniform4fARB(Loc, V0, V1, V2, V3);
              Uniform.FCachedVec[0] := V0;
              Uniform.FCachedVec[1] := V1;
              Uniform.FCachedVec[2] := V2;
              Uniform.FCachedVec[3] := V3;
              Uniform.FCachedValid := True;
            end;
          end;
        sutMat4f:
          begin
            glUniformMatrix4fvARB(Loc, 1, False, @Item.Components);
            Uniform.FCachedValid := False;
          end;
      end;
    end;
  end;
  {$ELSE}
  for I := 0 to Values.FItems.Count - 1 do
  begin
    Item := TXDynamicUniform(Values.FItems.List^[I]);
    Uniform := TXShaderUniform(Uniforms.List^[Item.UniformIndex]);
    if not Uniform.IsStatic then
    begin
      if Uniform.AbsMatrix then Item.Components := Values.SourceObject.AbsoluteMatrix;
      Uniform.Apply(Item);
    end;
  end;
  {$ENDIF}
end;
{ @end $85A694 }

{ @routine $85A714 TXCustomShader_BindObjectUniforms }
procedure TXCustomShader.ApplyDynamicUniforms(var RCI: TRenderContextInfo; Obj: TOSWBaseSceneObject); // @identity BindObjectUniforms
var
  I: Integer;
  {$IFDEF FPC}
  Uniform: TXShaderUniform;
  UniformsList: PPointerObjectList;
  {$ENDIF}
begin
  {$IFDEF FPC}
  UniformsList := Uniforms.List;
  for I := 0 to Uniforms.Count - 1 do
  begin
    Uniform := TXShaderUniform(UniformsList^[I]);
    if not Uniform.IsStatic then
    begin
      if Uniform.AbsMatrix then Uniform.Value := Obj.AbsoluteMatrixAsAddress^;
      Uniform.ApplyDynamic(RCI);
    end;
  end;
  {$ELSE}
  for I := 0 to Uniforms.Count - 1 do
    if not TXShaderUniform(Uniforms[I]).IsStatic then
    begin
      if TXShaderUniform(Uniforms[I]).AbsMatrix then TXShaderUniform(Uniforms[I]).Value := Obj.AbsoluteMatrix;
      TXShaderUniform(Uniforms[I]).ApplyDynamic(RCI);
    end;
  {$ENDIF}
end;
{ @end $85A714 }

{$IFDEF FPC}{$IFNDEF LINUX}
function IsGLSLIdentStart(Ch: AnsiChar): Boolean; inline;
begin
  Result := ((Ch >= 'A') and (Ch <= 'Z')) or
            ((Ch >= 'a') and (Ch <= 'z')) or
            (Ch = '_');
end;

function IsGLSLIdentChar(Ch: AnsiChar): Boolean; inline;
begin
  Result := ((Ch >= 'A') and (Ch <= 'Z')) or
            ((Ch >= 'a') and (Ch <= 'z')) or
            ((Ch >= '0') and (Ch <= '9')) or
            (Ch = '_');
end;

function StartsWithToken(const S: AnsiString; StartIdx: Integer; const Prefix: AnsiString): Boolean;
var
  I, PLen, SLen: Integer;
begin
  Result := False;
  PLen := Length(Prefix);
  SLen := Length(S);
  if (StartIdx < 1) or (StartIdx + PLen - 1 > SLen) then Exit;
  for I := 1 to PLen do
    if S[StartIdx + I - 1] <> Prefix[I] then Exit;
  if StartIdx + PLen <= SLen then
  begin
    if IsGLSLIdentChar(S[StartIdx + PLen]) then Exit;
  end;
  Result := True;
end;

function GenerateInstancedVertexSource(const OrigVS: AnsiString): AnsiString;
const
  cInstHeader =
    #10 +
    'attribute vec4 aInstCol0;' + #10 +
    'attribute vec4 aInstCol1;' + #10 +
    'attribute vec4 aInstCol2;' + #10 +
    'attribute vec4 aInstCol3;' + #10 +
    'uniform mat4 uInstViewMatrix;' + #10 +
    'uniform mat4 uInstProjMatrix;' + #10 +
    'mat4 _instMV()' + #10 +
    '{' + #10 +
    '  return uInstViewMatrix * mat4(aInstCol0, aInstCol1, aInstCol2, aInstCol3);' + #10 +
    '}' + #10 +
    'mat3 _instNormalMat()' + #10 +
    '{' + #10 +
    '  mat4 mv = _instMV();' + #10 +
    '  vec3 c0 = mv[0].xyz;' + #10 +
    '  vec3 c1 = mv[1].xyz;' + #10 +
    '  vec3 c2 = mv[2].xyz;' + #10 +
    '  vec3 r0 = cross(c1, c2);' + #10 +
    '  vec3 r1 = cross(c2, c0);' + #10 +
    '  vec3 r2 = cross(c0, c1);' + #10 +
    '  float det = dot(c0, r0);' + #10 +
    '  float invDet = (abs(det) > 0.0000001) ? (1.0 / det) : 1.0;' + #10 +
    '  return mat3(r0 * invDet, r1 * invDet, r2 * invDet);' + #10 +
    '}' + #10;
var
  Len, P, LineStart, LineEnd, TokStart, HeaderEnd, Look, IdentStart, IdentEnd: Integer;
  OutBuf: AnsiString;
  OutLen, OutCap: Integer;
  Ident: AnsiString;
  AnyReplaced, Unsupported: Boolean;

  procedure AppendRange(FromIdx, ToIdx: Integer);
  var
    AddLen, NeedLen: Integer;
  begin
    AddLen := ToIdx - FromIdx + 1;
    if AddLen <= 0 then Exit;
    NeedLen := OutLen + AddLen;
    if NeedLen > OutCap then
    begin
      while OutCap < NeedLen do
        OutCap := OutCap shl 1;
      SetLength(OutBuf, OutCap);
    end;
    Move(OrigVS[FromIdx], OutBuf[OutLen + 1], AddLen);
    OutLen := NeedLen;
  end;

  procedure AppendStr(const S: AnsiString);
  var
    AddLen, NeedLen: Integer;
  begin
    AddLen := Length(S);
    if AddLen <= 0 then Exit;
    NeedLen := OutLen + AddLen;
    if NeedLen > OutCap then
    begin
      while OutCap < NeedLen do
        OutCap := OutCap shl 1;
      SetLength(OutBuf, OutCap);
    end;
    Move(S[1], OutBuf[OutLen + 1], AddLen);
    OutLen := NeedLen;
  end;

begin
  Result := '';
  Len := Length(OrigVS);
  if Len = 0 then Exit;

  { 1. Scan past leading #version, #extension, precision, whitespace, and comments }
  HeaderEnd := 0;
  P := 1;
  while P <= Len do
  begin
    LineStart := P;
    LineEnd := P;
    while (LineEnd <= Len) and (OrigVS[LineEnd] <> #10) do
      Inc(LineEnd);
    if LineEnd <= Len then Inc(LineEnd); { include LF }

    TokStart := LineStart;
    while (TokStart < LineEnd) and (OrigVS[TokStart] in [' ', #9, #13, #10]) do
      Inc(TokStart);

    if TokStart >= LineEnd then
    begin
      { Blank line }
      HeaderEnd := LineEnd - 1;
      P := LineEnd;
    end
    else if (TokStart + 1 < LineEnd) and (OrigVS[TokStart] = '/') and (OrigVS[TokStart + 1] = '/') then
    begin
      { Single-line comment }
      HeaderEnd := LineEnd - 1;
      P := LineEnd;
    end
    else if (TokStart + 1 <= Len) and (OrigVS[TokStart] = '/') and (OrigVS[TokStart + 1] = '*') then
    begin
      { Block comment }
      P := TokStart + 2;
      while (P + 1 <= Len) and not ((OrigVS[P] = '*') and (OrigVS[P + 1] = '/')) do
        Inc(P);
      if P + 1 <= Len then Inc(P, 2) else P := Len + 1;
      while (P <= Len) and (OrigVS[P] in [' ', #9, #13, #10]) do
        Inc(P);
      HeaderEnd := P - 1;
    end
    else if StartsWithToken(OrigVS, TokStart, '#version') or
            StartsWithToken(OrigVS, TokStart, '#extension') or
            StartsWithToken(OrigVS, TokStart, 'precision') then
    begin
      HeaderEnd := LineEnd - 1;
      P := LineEnd;
    end
    else
      Break;
  end;

  { 2. Single-pass token transform of shader body, preserving comments verbatim }
  OutCap := Len + Length(cInstHeader) + 512;
  if OutCap < 1024 then OutCap := 1024;
  SetLength(OutBuf, OutCap);
  OutLen := 0;

  if HeaderEnd > 0 then
    AppendRange(1, HeaderEnd);
  AppendStr(cInstHeader);

  AnyReplaced := False;
  Unsupported := False;
  P := HeaderEnd + 1;
  while P <= Len do
  begin
    { Skip // single-line comments verbatim }
    if (P + 1 <= Len) and (OrigVS[P] = '/') and (OrigVS[P + 1] = '/') then
    begin
      TokStart := P;
      while (P <= Len) and (OrigVS[P] <> #10) do
        Inc(P);
      if P <= Len then Inc(P);
      AppendRange(TokStart, P - 1);
      Continue;
    end;

    { Skip /* ... */ block comments verbatim }
    if (P + 1 <= Len) and (OrigVS[P] = '/') and (OrigVS[P + 1] = '*') then
    begin
      TokStart := P;
      Inc(P, 2);
      while (P + 1 <= Len) and not ((OrigVS[P] = '*') and (OrigVS[P + 1] = '/')) do
        Inc(P);
      if P + 1 <= Len then Inc(P, 2) else P := Len + 1;
      AppendRange(TokStart, P - 1);
      Continue;
    end;

    if IsGLSLIdentStart(OrigVS[P]) then
    begin
      IdentStart := P;
      Inc(P);
      while (P <= Len) and IsGLSLIdentChar(OrigVS[P]) do
        Inc(P);
      IdentEnd := P - 1;
      Ident := Copy(OrigVS, IdentStart, IdentEnd - IdentStart + 1);

      if Ident = 'gl_ModelViewProjectionMatrix' then
      begin
        AppendStr('(uInstProjMatrix * _instMV())');
        AnyReplaced := True;
      end
      else if Ident = 'gl_ModelViewMatrix' then
      begin
        AppendStr('_instMV()');
        AnyReplaced := True;
      end
      else if Ident = 'gl_NormalMatrix' then
      begin
        AppendStr('_instNormalMat()');
        AnyReplaced := True;
      end
      else if Ident = 'gl_ProjectionMatrix' then
      begin
        AppendStr('uInstProjMatrix');
        AnyReplaced := True;
      end
      else if Ident = 'ftransform' then
      begin
        Look := P;
        while (Look <= Len) and (OrigVS[Look] in [' ', #9, #13, #10]) do
          Inc(Look);
        if (Look <= Len) and (OrigVS[Look] = '(') then
        begin
          Inc(Look);
          while (Look <= Len) and (OrigVS[Look] in [' ', #9, #13, #10]) do
            Inc(Look);
          if (Look <= Len) and (OrigVS[Look] = ')') then
          begin
            P := Look + 1;
            AppendStr('(uInstProjMatrix * (_instMV() * gl_Vertex))');
            AnyReplaced := True;
            Continue;
          end;
        end;
        AppendRange(IdentStart, IdentEnd);
      end
      else if (Pos('gl_ModelViewMatrix', Ident) = 1) or
              (Pos('gl_ModelViewProjectionMatrix', Ident) = 1) or
              (Pos('gl_NormalMatrix', Ident) = 1) then
      begin
        { Unsupported inverse/transpose built-in matrix variant -> safe fallback }
        Unsupported := True;
        Break;
      end
      else
        AppendRange(IdentStart, IdentEnd);
    end
    else
    begin
      TokStart := P;
      Inc(P);
      while (P <= Len) and (not IsGLSLIdentStart(OrigVS[P])) and (OrigVS[P] <> '/') do
        Inc(P);
      AppendRange(TokStart, P - 1);
    end;
  end;

  if Unsupported or (not AnyReplaced) then
    Exit;

  SetLength(OutBuf, OutLen);
  Result := OutBuf;
end;

function GenerateInstancedSkinnedVertexSource(const OrigVS: AnsiString): AnsiString;
const
  cInstSkinnedHeader =
    #10 +
    'attribute vec4 aInstCol0;' + #10 +
    'attribute vec4 aInstCol1;' + #10 +
    'attribute vec4 aInstCol2;' + #10 +
    'attribute vec4 aInstCol3;' + #10 +
    'uniform mat4 uInstViewMatrix;' + #10 +
    'uniform mat4 uInstProjMatrix;' + #10 +
    'uniform sampler2D uBonePoseTex;' + #10 +
    'uniform vec2 uBonePoseTexInvSize;' + #10 +
    'int _cbIdx;' + #10 +
    'mat4 _cbMat;' + #10 +
    'mat4 _instModel()' + #10 +
    '{' + #10 +
    '  return mat4(' + #10 +
    '    vec4(aInstCol0.xyz, 0.0),' + #10 +
    '    vec4(aInstCol1.xyz, 0.0),' + #10 +
    '    vec4(aInstCol2.xyz, 0.0),' + #10 +
    '    vec4(aInstCol3.xyz, 1.0)' + #10 +
    '  );' + #10 +
    '}' + #10 +
    'mat4 _instMV()' + #10 +
    '{' + #10 +
    '  return uInstViewMatrix * _instModel();' + #10 +
    '}' + #10 +
    'mat3 _instNormalMat()' + #10 +
    '{' + #10 +
    '  mat4 mv = _instMV();' + #10 +
    '  vec3 c0 = mv[0].xyz;' + #10 +
    '  vec3 c1 = mv[1].xyz;' + #10 +
    '  vec3 c2 = mv[2].xyz;' + #10 +
    '  vec3 r0 = cross(c1, c2);' + #10 +
    '  vec3 r1 = cross(c2, c0);' + #10 +
    '  vec3 r2 = cross(c0, c1);' + #10 +
    '  float det = dot(c0, r0);' + #10 +
    '  float invDet = (abs(det) > 0.0000001) ? (1.0 / det) : 1.0;' + #10 +
    '  return mat3(r0 * invDet, r1 * invDet, r2 * invDet);' + #10 +
    '}' + #10 +
    'mat4 _fetchBoneMat(int boneIdx)' + #10 +
    '{' + #10 +
    '  if (boneIdx == _cbIdx) return _cbMat;' + #10 +
    '  float uBase = float(boneIdx) * 3.0 + 0.5;' + #10 +
    '  float v = (aInstCol0.w + 0.5) * uBonePoseTexInvSize.y;' + #10 +
    '  vec4 r0 = texture2DLod(uBonePoseTex, vec2((uBase + 0.0) * uBonePoseTexInvSize.x, v), 0.0);' + #10 +
    '  vec4 r1 = texture2DLod(uBonePoseTex, vec2((uBase + 1.0) * uBonePoseTexInvSize.x, v), 0.0);' + #10 +
    '  vec4 r2 = texture2DLod(uBonePoseTex, vec2((uBase + 2.0) * uBonePoseTexInvSize.x, v), 0.0);' + #10 +
    '  _cbIdx = boneIdx;' + #10 +
    '  _cbMat = mat4(' + #10 +
    '    vec4(r0.x, r1.x, r2.x, 0.0),' + #10 +
    '    vec4(r0.y, r1.y, r2.y, 0.0),' + #10 +
    '    vec4(r0.z, r1.z, r2.z, 0.0),' + #10 +
    '    vec4(r0.w, r1.w, r2.w, 1.0)' + #10 +
    '  );' + #10 +
    '  return _cbMat;' + #10 +
    '}' + #10;
var
  Len, P, LineStart, LineEnd, TokStart, HeaderEnd, Look, IdentStart, IdentEnd: Integer;
  ExprStart, ExprEnd, Depth: Integer;
  OutBuf: AnsiString;
  OutLen, OutCap: Integer;
  Ident: AnsiString;
  AnyMatrixReplaced, AnyBoneReplaced, MainPatched, Unsupported: Boolean;

  procedure AppendRange(FromIdx, ToIdx: Integer);
  var
    AddLen, NeedLen: Integer;
  begin
    AddLen := ToIdx - FromIdx + 1;
    if AddLen <= 0 then Exit;
    NeedLen := OutLen + AddLen;
    if NeedLen > OutCap then
    begin
      while OutCap < NeedLen do
        OutCap := OutCap shl 1;
      SetLength(OutBuf, OutCap);
    end;
    Move(OrigVS[FromIdx], OutBuf[OutLen + 1], AddLen);
    OutLen := NeedLen;
  end;

  procedure AppendStr(const S: AnsiString);
  var
    AddLen, NeedLen: Integer;
  begin
    AddLen := Length(S);
    if AddLen <= 0 then Exit;
    NeedLen := OutLen + AddLen;
    if NeedLen > OutCap then
    begin
      while OutCap < NeedLen do
        OutCap := OutCap shl 1;
      SetLength(OutBuf, OutCap);
    end;
    Move(S[1], OutBuf[OutLen + 1], AddLen);
    OutLen := NeedLen;
  end;

begin
  Result := '';
  Len := Length(OrigVS);
  if Len = 0 then Exit;

  { 1. Scan past leading #version, #extension, precision, whitespace, and comments }
  HeaderEnd := 0;
  P := 1;
  while P <= Len do
  begin
    LineStart := P;
    LineEnd := P;
    while (LineEnd <= Len) and (OrigVS[LineEnd] <> #10) do
      Inc(LineEnd);
    if LineEnd <= Len then Inc(LineEnd);

    TokStart := LineStart;
    while (TokStart < LineEnd) and (OrigVS[TokStart] in [' ', #9, #13, #10]) do
      Inc(TokStart);

    if TokStart >= LineEnd then
    begin
      HeaderEnd := LineEnd - 1;
      P := LineEnd;
    end
    else if (TokStart + 1 < LineEnd) and (OrigVS[TokStart] = '/') and (OrigVS[TokStart + 1] = '/') then
    begin
      HeaderEnd := LineEnd - 1;
      P := LineEnd;
    end
    else if (TokStart + 1 <= Len) and (OrigVS[TokStart] = '/') and (OrigVS[TokStart + 1] = '*') then
    begin
      P := TokStart + 2;
      while (P + 1 <= Len) and not ((OrigVS[P] = '*') and (OrigVS[P + 1] = '/')) do
        Inc(P);
      if P + 1 <= Len then Inc(P, 2) else P := Len + 1;
      while (P <= Len) and (OrigVS[P] in [' ', #9, #13, #10]) do
        Inc(P);
      HeaderEnd := P - 1;
    end
    else if StartsWithToken(OrigVS, TokStart, '#version') or
            StartsWithToken(OrigVS, TokStart, '#extension') or
            StartsWithToken(OrigVS, TokStart, 'precision') then
    begin
      HeaderEnd := LineEnd - 1;
      P := LineEnd;
    end
    else
      Break;
  end;

  { 2. Single-pass token transform replacing uniform boneMatrices[] and built-in matrices }
  OutCap := Len + Length(cInstSkinnedHeader) + 512;
  if OutCap < 1024 then OutCap := 1024;
  SetLength(OutBuf, OutCap);
  OutLen := 0;

  if HeaderEnd > 0 then
    AppendRange(1, HeaderEnd);
  AppendStr(cInstSkinnedHeader);

  AnyMatrixReplaced := False;
  AnyBoneReplaced := False;
  MainPatched := False;
  Unsupported := False;
  P := HeaderEnd + 1;
  while P <= Len do
  begin
    if (P + 1 <= Len) and (OrigVS[P] = '/') and (OrigVS[P + 1] = '/') then
    begin
      TokStart := P;
      while (P <= Len) and (OrigVS[P] <> #10) do
        Inc(P);
      if P <= Len then Inc(P);
      AppendRange(TokStart, P - 1);
      Continue;
    end;

    if (P + 1 <= Len) and (OrigVS[P] = '/') and (OrigVS[P + 1] = '*') then
    begin
      TokStart := P;
      Inc(P, 2);
      while (P + 1 <= Len) and not ((OrigVS[P] = '*') and (OrigVS[P + 1] = '/')) do
        Inc(P);
      if P + 1 <= Len then Inc(P, 2) else P := Len + 1;
      AppendRange(TokStart, P - 1);
      Continue;
    end;

    if IsGLSLIdentStart(OrigVS[P]) then
    begin
      IdentStart := P;
      Inc(P);
      while (P <= Len) and IsGLSLIdentChar(OrigVS[P]) do
        Inc(P);
      IdentEnd := P - 1;
      Ident := Copy(OrigVS, IdentStart, IdentEnd - IdentStart + 1);

      if Ident = 'uniform' then
      begin
        { Strip "uniform mat4 boneMatrices[...];" declaration cleanly }
        Look := P;
        while (Look <= Len) and (OrigVS[Look] in [' ', #9, #13, #10]) do
          Inc(Look);
        if StartsWithToken(OrigVS, Look, 'mat4') then
        begin
          Inc(Look, 4);
          while (Look <= Len) and (OrigVS[Look] in [' ', #9, #13, #10]) do
            Inc(Look);
          if StartsWithToken(OrigVS, Look, 'boneMatrices') then
          begin
            Inc(Look, 12);
            while (Look <= Len) and (OrigVS[Look] <> ';') do
              Inc(Look);
            if Look <= Len then Inc(Look);
            P := Look;
            Continue;
          end;
        end;
        AppendRange(IdentStart, IdentEnd);
      end
      else if Ident = 'boneMatrices' then
      begin
        Look := P;
        while (Look <= Len) and (OrigVS[Look] in [' ', #9, #13, #10]) do
          Inc(Look);
        if (Look <= Len) and (OrigVS[Look] = '[') then
        begin
          Inc(Look);
          ExprStart := Look;
          Depth := 1;
          while (Look <= Len) and (Depth > 0) do
          begin
            if OrigVS[Look] = '[' then Inc(Depth)
            else if OrigVS[Look] = ']' then Dec(Depth);
            if Depth > 0 then Inc(Look);
          end;
          if Depth = 0 then
          begin
            ExprEnd := Look - 1;
            AppendStr('_fetchBoneMat(');
            AppendRange(ExprStart, ExprEnd);
            AppendStr(')');
            P := Look + 1;
            AnyBoneReplaced := True;
            Continue;
          end;
        end;
        Unsupported := True;
        Break;
      end
      else if Ident = 'gl_ModelViewProjectionMatrix' then
      begin
        AppendStr('(uInstProjMatrix * _instMV())');
        AnyMatrixReplaced := True;
      end
      else if Ident = 'gl_ModelViewMatrix' then
      begin
        AppendStr('_instMV()');
        AnyMatrixReplaced := True;
      end
      else if Ident = 'gl_NormalMatrix' then
      begin
        AppendStr('_instNormalMat()');
        AnyMatrixReplaced := True;
      end
      else if Ident = 'gl_ProjectionMatrix' then
      begin
        AppendStr('uInstProjMatrix');
        AnyMatrixReplaced := True;
      end
      else if Ident = 'ftransform' then
      begin
        Look := P;
        while (Look <= Len) and (OrigVS[Look] in [' ', #9, #13, #10]) do
          Inc(Look);
        if (Look <= Len) and (OrigVS[Look] = '(') then
        begin
          Inc(Look);
          while (Look <= Len) and (OrigVS[Look] in [' ', #9, #13, #10]) do
            Inc(Look);
          if (Look <= Len) and (OrigVS[Look] = ')') then
          begin
            P := Look + 1;
            AppendStr('(uInstProjMatrix * (_instMV() * gl_Vertex))');
            AnyMatrixReplaced := True;
            Continue;
          end;
        end;
        AppendRange(IdentStart, IdentEnd);
      end
      else if (Ident = 'main') and (not MainPatched) then
      begin
        Look := P;
        while (Look <= Len) and (OrigVS[Look] in [' ', #9, #13, #10]) do
          Inc(Look);
        if (Look <= Len) and (OrigVS[Look] = '(') then
        begin
          Inc(Look);
          while (Look <= Len) and (OrigVS[Look] in [' ', #9, #13, #10]) do
            Inc(Look);
          if StartsWithToken(OrigVS, Look, 'void') then
          begin
            Inc(Look, 4);
            while (Look <= Len) and (OrigVS[Look] in [' ', #9, #13, #10]) do
              Inc(Look);
          end;
          if (Look <= Len) and (OrigVS[Look] = ')') then
          begin
            Inc(Look);
            while (Look <= Len) and (OrigVS[Look] in [' ', #9, #13, #10]) do
              Inc(Look);
            if (Look <= Len) and (OrigVS[Look] = '{') then
            begin
              AppendRange(IdentStart, Look);
              AppendStr(' _cbIdx = -1;');
              P := Look + 1;
              MainPatched := True;
              Continue;
            end;
          end;
        end;
        AppendRange(IdentStart, IdentEnd);
      end
      else if (Pos('gl_ModelViewMatrix', Ident) = 1) or
              (Pos('gl_ModelViewProjectionMatrix', Ident) = 1) or
              (Pos('gl_NormalMatrix', Ident) = 1) then
      begin
        Unsupported := True;
        Break;
      end
      else
        AppendRange(IdentStart, IdentEnd);
    end
    else
    begin
      TokStart := P;
      Inc(P);
      while (P <= Len) and (not IsGLSLIdentStart(OrigVS[P])) and (OrigVS[P] <> '/') do
        Inc(P);
      AppendRange(TokStart, P - 1);
    end;
  end;

  if Unsupported or (not AnyMatrixReplaced) or (not AnyBoneReplaced) or (not MainPatched) then
    Exit;

  SetLength(OutBuf, OutLen);
  Result := OutBuf;
end;

function GenerateInstancedSkinnedFragmentSource(const OrigFS: AnsiString): AnsiString;
const
  cFastFragUniform = #10 + 'uniform int uInstFastFrag;' + #10;
  cFastShadowPrefix =
    '{ if(uInstFastFrag!=0){ float sh=shadow2DProj(texShadow, gl_TexCoord[3]).r<0.999?0.0:1.0;' +
    ' color.xyz*=(sh+shadowColor.xyz*(1.0-sh)).xyz; } else {';
  cFastShadowSuffix = '} }';
var
  Len, P, LineStart, LineEnd, TokStart, HeaderEnd, Look, IdentStart, IdentEnd: Integer;
  SemiPos, BlockStart, BlockEnd, Depth, ScanPos, ShadowCalls: Integer;
  OutBuf, BlockStr, ExprStr: AnsiString;
  OutLen, OutCap: Integer;
  Ident: AnsiString;
  AnyModified: Boolean;

  procedure AppendRange(FromIdx, ToIdx: Integer);
  var
    AddLen, NeedLen: Integer;
  begin
    AddLen := ToIdx - FromIdx + 1;
    if AddLen <= 0 then Exit;
    NeedLen := OutLen + AddLen;
    if NeedLen > OutCap then
    begin
      while OutCap < NeedLen do
        OutCap := OutCap shl 1;
      SetLength(OutBuf, OutCap);
    end;
    Move(OrigFS[FromIdx], OutBuf[OutLen + 1], AddLen);
    OutLen := NeedLen;
  end;

  procedure AppendStr(const S: AnsiString);
  var
    AddLen, NeedLen: Integer;
  begin
    AddLen := Length(S);
    if AddLen <= 0 then Exit;
    NeedLen := OutLen + AddLen;
    if NeedLen > OutCap then
    begin
      while OutCap < NeedLen do
        OutCap := OutCap shl 1;
      SetLength(OutBuf, OutCap);
    end;
    Move(S[1], OutBuf[OutLen + 1], AddLen);
    OutLen := NeedLen;
  end;

begin
  Result := OrigFS;
  Len := Length(OrigFS);
  if Len = 0 then Exit;

  { 1. Scan past leading #version, #extension, precision, whitespace, and comments }
  HeaderEnd := 0;
  P := 1;
  while P <= Len do
  begin
    LineStart := P;
    LineEnd := P;
    while (LineEnd <= Len) and (OrigFS[LineEnd] <> #10) do
      Inc(LineEnd);
    if LineEnd <= Len then Inc(LineEnd);

    TokStart := LineStart;
    while (TokStart < LineEnd) and (OrigFS[TokStart] in [' ', #9, #13, #10]) do
      Inc(TokStart);

    if TokStart >= LineEnd then
    begin
      HeaderEnd := LineEnd - 1;
      P := LineEnd;
    end
    else if (TokStart + 1 < LineEnd) and (OrigFS[TokStart] = '/') and (OrigFS[TokStart + 1] = '/') then
    begin
      HeaderEnd := LineEnd - 1;
      P := LineEnd;
    end
    else if (TokStart + 1 <= Len) and (OrigFS[TokStart] = '/') and (OrigFS[TokStart + 1] = '*') then
    begin
      P := TokStart + 2;
      while (P + 1 <= Len) and not ((OrigFS[P] = '*') and (OrigFS[P + 1] = '/')) do
        Inc(P);
      if P + 1 <= Len then Inc(P, 2) else P := Len + 1;
      while (P <= Len) and (OrigFS[P] in [' ', #9, #13, #10]) do
        Inc(P);
      HeaderEnd := P - 1;
    end
    else if StartsWithToken(OrigFS, TokStart, '#version') or
            StartsWithToken(OrigFS, TokStart, '#extension') or
            StartsWithToken(OrigFS, TokStart, 'precision') then
    begin
      HeaderEnd := LineEnd - 1;
      P := LineEnd;
    end
    else
      Break;
  end;

  { 2. Single-pass token transform adding fast far-LOD paths guarded by uInstFastFrag }
  OutCap := Len + 512;
  if OutCap < 1024 then OutCap := 1024;
  SetLength(OutBuf, OutCap);
  OutLen := 0;

  if HeaderEnd > 0 then
    AppendRange(1, HeaderEnd);
  AppendStr(cFastFragUniform);

  AnyModified := False;
  P := HeaderEnd + 1;
  while P <= Len do
  begin
    if (P + 1 <= Len) and (OrigFS[P] = '/') and (OrigFS[P + 1] = '/') then
    begin
      TokStart := P;
      while (P <= Len) and (OrigFS[P] <> #10) do
        Inc(P);
      if P <= Len then Inc(P);
      AppendRange(TokStart, P - 1);
      Continue;
    end;

    if (P + 1 <= Len) and (OrigFS[P] = '/') and (OrigFS[P + 1] = '*') then
    begin
      TokStart := P;
      Inc(P, 2);
      while (P + 1 <= Len) and not ((OrigFS[P] = '*') and (OrigFS[P + 1] = '/')) do
        Inc(P);
      if P + 1 <= Len then Inc(P, 2) else P := Len + 1;
      AppendRange(TokStart, P - 1);
      Continue;
    end;

    if IsGLSLIdentStart(OrigFS[P]) then
    begin
      IdentStart := P;
      Inc(P);
      while (P <= Len) and IsGLSLIdentChar(OrigFS[P]) do
        Inc(P);
      IdentEnd := P - 1;
      Ident := Copy(OrigFS, IdentStart, IdentEnd - IdentStart + 1);

      if Ident = 'edgescale' then
      begin
        { Skip expensive pow/log2 rim-light bias() when uInstFastFrag != 0 }
        Look := P;
        while (Look <= Len) and (OrigFS[Look] in [' ', #9, #13, #10]) do
          Inc(Look);
        if (Look <= Len) and (OrigFS[Look] = '=') and
           ((Look + 1 > Len) or (OrigFS[Look + 1] <> '=')) then
        begin
          Inc(Look);
          while (Look <= Len) and (OrigFS[Look] in [' ', #9, #13, #10]) do
            Inc(Look);
          if StartsWithToken(OrigFS, Look, 'max') then
          begin
            SemiPos := Look;
            while (SemiPos <= Len) and not (OrigFS[SemiPos] in [';', '{', '}']) do
              Inc(SemiPos);
            if (SemiPos <= Len) and (OrigFS[SemiPos] = ';') then
            begin
              ExprStr := Copy(OrigFS, Look, SemiPos - Look);
              if Pos('bias(', ExprStr) > 0 then
              begin
                AppendRange(IdentStart, Look - 1);
                AppendStr('((uInstFastFrag!=0)?0.0:');
                AppendRange(Look, SemiPos - 1);
                AppendStr(')');
                P := SemiPos;
                AnyModified := True;
                Continue;
              end;
            end;
          end;
        end;
        AppendRange(IdentStart, IdentEnd);
      end
      else if Ident = 'if' then
      begin
        { Collapse multi-tap PCF shadow2DProj inside if(shadowed==1) to 1-tap when uInstFastFrag != 0 }
        Look := P;
        while (Look <= Len) and (OrigFS[Look] in [' ', #9, #13, #10]) do
          Inc(Look);
        if (Look <= Len) and (OrigFS[Look] = '(') then
        begin
          Inc(Look);
          while (Look <= Len) and (OrigFS[Look] in [' ', #9, #13, #10]) do
            Inc(Look);
          if StartsWithToken(OrigFS, Look, 'shadowed') then
          begin
            Inc(Look, 8);
            while (Look <= Len) and (OrigFS[Look] in [' ', #9, #13, #10]) do
              Inc(Look);
            if (Look + 1 <= Len) and (OrigFS[Look] = '=') and (OrigFS[Look + 1] = '=') then
            begin
              Inc(Look, 2);
              while (Look <= Len) and (OrigFS[Look] in [' ', #9, #13, #10]) do
                Inc(Look);
              if (Look <= Len) and (OrigFS[Look] = '1') and
                 ((Look + 1 > Len) or (not IsGLSLIdentChar(OrigFS[Look + 1]))) then
              begin
                Inc(Look);
                while (Look <= Len) and (OrigFS[Look] in [' ', #9, #13, #10]) do
                  Inc(Look);
                if (Look <= Len) and (OrigFS[Look] = ')') then
                begin
                  Inc(Look);
                  while (Look <= Len) and (OrigFS[Look] in [' ', #9, #13, #10]) do
                    Inc(Look);
                  if (Look <= Len) and (OrigFS[Look] = '{') then
                  begin
                    BlockStart := Look;
                    ScanPos := Look + 1;
                    Depth := 1;
                    while (ScanPos <= Len) and (Depth > 0) do
                    begin
                      if (ScanPos + 1 <= Len) and (OrigFS[ScanPos] = '/') and (OrigFS[ScanPos + 1] = '/') then
                      begin
                        while (ScanPos <= Len) and (OrigFS[ScanPos] <> #10) do
                          Inc(ScanPos);
                      end
                      else if (ScanPos + 1 <= Len) and (OrigFS[ScanPos] = '/') and (OrigFS[ScanPos + 1] = '*') then
                      begin
                        Inc(ScanPos, 2);
                        while (ScanPos + 1 <= Len) and not ((OrigFS[ScanPos] = '*') and (OrigFS[ScanPos + 1] = '/')) do
                          Inc(ScanPos);
                        if ScanPos + 1 <= Len then Inc(ScanPos, 2) else ScanPos := Len + 1;
                      end
                      else
                      begin
                        if OrigFS[ScanPos] = '{' then Inc(Depth)
                        else if OrigFS[ScanPos] = '}' then Dec(Depth);
                        if Depth > 0 then Inc(ScanPos);
                      end;
                    end;
                    if Depth = 0 then
                    begin
                      BlockEnd := ScanPos;
                      BlockStr := Copy(OrigFS, BlockStart + 1, BlockEnd - BlockStart - 1);
                      ShadowCalls := 0;
                      ScanPos := 1;
                      while ScanPos <= Length(BlockStr) do
                      begin
                        if StartsWithToken(BlockStr, ScanPos, 'shadow2DProj') then
                        begin
                          Inc(ShadowCalls);
                          Inc(ScanPos, 12);
                        end
                        else
                          Inc(ScanPos);
                      end;
                      if (ShadowCalls >= 2) and
                         (Pos('texShadow', BlockStr) > 0) and
                         (Pos('gl_TexCoord[3]', BlockStr) > 0) and
                         (Pos('shadowColor', BlockStr) > 0) and
                         (Pos('color.xyz', BlockStr) > 0) then
                      begin
                        AppendRange(IdentStart, BlockStart - 1);
                        AppendStr(cFastShadowPrefix);
                        AppendRange(BlockStart + 1, BlockEnd - 1);
                        AppendStr(cFastShadowSuffix);
                        P := BlockEnd + 1;
                        AnyModified := True;
                        Continue;
                      end;
                    end;
                  end;
                end;
              end;
            end;
          end;
        end;
        AppendRange(IdentStart, IdentEnd);
      end
      else
        AppendRange(IdentStart, IdentEnd);
    end
    else
    begin
      TokStart := P;
      Inc(P);
      while (P <= Len) and (not IsGLSLIdentStart(OrigFS[P])) and (OrigFS[P] <> '/') do
        Inc(P);
      AppendRange(TokStart, P - 1);
    end;
  end;

  if not AnyModified then
  begin
    Result := OrigFS;
    Exit;
  end;

  SetLength(OutBuf, OutLen);
  Result := OutBuf;
end;

procedure TXCustomShader.DestroyInstancedProgram;
var
  Reg: TXShaderRegister;
begin
  if FInstancedProgram <> 0 then
  begin
    if (FInstancedContext <> 0) and (GpuInstancerCurrentContextId = FInstancedContext) then
      GpuInstancerDeleteProgram(FInstancedProgram);
    FInstancedProgram := 0;
  end;
  FInstancedAttempted := False;
  FInstancedContext := 0;
  FInstViewLoc := -1;
  FInstProjLoc := -1;
  for Reg := Low(TXShaderRegister) to High(TXShaderRegister) do
    FInstEnvLocs[Reg] := -1;
  FInstUniformLocs := nil;
  FInstCustColorUniformIdx := -1;
  FInstCustColorLoc := -1;
  FInstHasUnsupportedDynamic := False;

  if FInstSkinnedProgram <> 0 then
  begin
    if (FInstSkinnedContext <> 0) and (GpuInstancerCurrentContextId = FInstSkinnedContext) then
      GpuInstancerDeleteProgram(FInstSkinnedProgram);
    FInstSkinnedProgram := 0;
  end;
  FInstSkinnedAttempted := False;
  FInstSkinnedContext := 0;
  FInstSkinnedViewLoc := -1;
  FInstSkinnedProjLoc := -1;
  FInstSkinnedBoneTexLoc := -1;
  FInstSkinnedBoneTexInvSizeLoc := -1;
  FInstSkinnedFastFragLoc := -1;
  for Reg := Low(TXShaderRegister) to High(TXShaderRegister) do
    FInstSkinnedEnvLocs[Reg] := -1;
  FInstSkinnedUniformLocs := nil;
  FInstSkinnedCustColorUniformIdx := -1;
  FInstSkinnedCustColorLoc := -1;
end;

function TXCustomShader.GetOrCreateInstancedProgram(out ViewLoc, ProjLoc: Integer): Cardinal;
var
  CurCtx: PtrUInt;
  I: Integer;
  U: TXShaderUniform;
  Reg: TXShaderRegister;
  InstVS: AnsiString;
  Prog: Cardinal;
begin
  Result := 0;
  ViewLoc := -1;
  ProjLoc := -1;

  if (not Initialized) or Changed or SupportsSkinning or FTangentSpace or FDecal then
    Exit;
  if (VertexSource = '') or (FragmentSource = '') then
    Exit;

  CurCtx := GpuInstancerCurrentContextId;
  if CurCtx = 0 then
    Exit;

  if (FInstancedProgram <> 0) and (FInstancedContext <> CurCtx) then
  begin
    { GL context was recreated: drop stale handle without calling GL on dead handle }
    FInstancedProgram := 0;
    FInstancedAttempted := False;
    FInstancedContext := 0;
  end;

  if FInstancedAttempted then
  begin
    Result := FInstancedProgram;
    ViewLoc := FInstViewLoc;
    ProjLoc := FInstProjLoc;
    Exit;
  end;

  FInstancedAttempted := True;
  FInstancedContext := CurCtx;
  FInstCustColorUniformIdx := -1;
  FInstCustColorLoc := -1;
  FInstHasUnsupportedDynamic := False;

  { Inspect declared uniforms: allow all static uniforms + at most one dynamic vec4
    (e.g. building team color custColor). Reject absMatrix/boneMatrices/multi-dynamic
    so those shaders fall back transparently to normal rendering. }
  for I := 0 to Uniforms.Count - 1 do
  begin
    U := TXShaderUniform(Uniforms.List^[I]);
    if U.AbsMatrix or U.BoneMatrices then
    begin
      FInstHasUnsupportedDynamic := True;
      Exit;
    end;
    if not U.IsStatic then
    begin
      if (U.UniformType = sut4f) and (FInstCustColorUniformIdx < 0) then
        FInstCustColorUniformIdx := I
      else
      begin
        FInstHasUnsupportedDynamic := True;
        Exit;
      end;
    end;
  end;

  InstVS := GenerateInstancedVertexSource(VertexSource);
  if InstVS = '' then
    Exit;

  Prog := GpuInstancerBuildCustomProgram(InstVS, FragmentSource, FInstViewLoc, FInstProjLoc);
  if Prog = 0 then
    Exit;

  for Reg := Low(TXShaderRegister) to High(TXShaderRegister) do
  begin
    if Reg in EnvFlags then
      FInstEnvLocs[Reg] := GpuInstancerGetUniformLocation(Prog, PAnsiChar(cTXShaderRegisterValue[Reg]))
    else
      FInstEnvLocs[Reg] := -1;
  end;

  SetLength(FInstUniformLocs, Uniforms.Count);
  for I := 0 to Uniforms.Count - 1 do
  begin
    U := TXShaderUniform(Uniforms.List^[I]);
    if U.Name <> '' then
      FInstUniformLocs[I] := GpuInstancerGetUniformLocation(Prog, PAnsiChar(U.Name))
    else
      FInstUniformLocs[I] := -1;
  end;

  if (FInstCustColorUniformIdx >= 0) and (FInstCustColorUniformIdx < Length(FInstUniformLocs)) then
    FInstCustColorLoc := FInstUniformLocs[FInstCustColorUniformIdx];

  FInstancedProgram := Prog;
  Result := Prog;
  ViewLoc := FInstViewLoc;
  ProjLoc := FInstProjLoc;
end;

procedure TXCustomShader.UploadInstancedUniforms(var RCI: TRenderContextInfo; Env: TXCustomShaderEnv);
var
  PrevProg, I, Loc: Integer;
  U: TXShaderUniform;
begin
  if (FInstancedProgram = 0) or (Env = nil) then Exit;

  PrevProg := 0;
  glGetIntegerv($8B8D, @PrevProg);
  if Assigned(glUseProgram) then
    glUseProgram(FInstancedProgram)
  else
    glUseProgramObjectARB(FInstancedProgram);
  try
    Loc := FInstEnvLocs[srShadowColor];
    if Loc >= 0 then
      glUniform4fARB(Loc, Env.ShadowColor[0], Env.ShadowColor[1], Env.ShadowColor[2], Env.ShadowColor[3]);
    Loc := FInstEnvLocs[srEyePos];
    if Loc >= 0 then
      glUniform4fARB(Loc, Env.EyePos[0], Env.EyePos[1], Env.EyePos[2], Env.EyePos[3]);
    Loc := FInstEnvLocs[srCameraMVM];
    if Loc >= 0 then
      glUniformMatrix4fvARB(Loc, 1, False, @Env.CameraMVM);
    Loc := FInstEnvLocs[srFogMode];
    if Loc >= 0 then
    begin
      if Env.FogEnabled and (stFog in RCI.States.EnabledStates) then
        glUniform1iARB(Loc, Ord(Env.FogMode) + 1)
      else
        glUniform1iARB(Loc, 0);
    end;
    Loc := FInstEnvLocs[srShadowed];
    if Loc >= 0 then
    begin
      if Env.Shadowed then glUniform1iARB(Loc, 1)
      else glUniform1iARB(Loc, 0);
    end;
    Loc := FInstEnvLocs[srTexShadow];
    if Loc >= 0 then
      glUniform1iARB(Loc, Env.TexShadow);
    Loc := FInstEnvLocs[srVertexColor];
    if Loc >= 0 then
      glUniform1iARB(Loc, Env.VertexColor);
    Loc := FInstEnvLocs[srNewTime];
    if Loc >= 0 then
      glUniform1fARB(Loc, Env.NewTime);
    Loc := FInstEnvLocs[srTexGen];
    if Loc >= 0 then
      glUniform1iARB(Loc, Env.TexGen);
    Loc := FInstEnvLocs[srShadowSize];
    if Loc >= 0 then
      glUniform1iARB(Loc, Env.ShadowSize);
    Loc := FInstEnvLocs[srPostProc];
    if Loc >= 0 then
      glUniform1fvARB(Loc, 6, @Env.PostProc);

    for I := 0 to Uniforms.Count - 1 do
    begin
      if I >= Length(FInstUniformLocs) then Break;
      Loc := FInstUniformLocs[I];
      if Loc < 0 then Continue;
      U := TXShaderUniform(Uniforms.List^[I]);
      if not U.BindOnStart then Continue;
      case U.UniformType of
        sut1i: glUniform1iARB(Loc, OSWGeometry.Round(U.Value[0, 0]));
        sut1f: glUniform1fARB(Loc, U.Value[0, 0]);
        sut2f: glUniform2fARB(Loc, U.Value[0, 0], U.Value[0, 1]);
        sut3f: glUniform3fARB(Loc, U.Value[0, 0], U.Value[0, 1], U.Value[0, 2]);
        sut4f: glUniform4fARB(Loc, U.Value[0, 0], U.Value[0, 1], U.Value[0, 2], U.Value[0, 3]);
        sutMat4f: glUniformMatrix4fvARB(Loc, 1, False, @U.Value);
      end;
    end;
  finally
    if Assigned(glUseProgram) then
      glUseProgram(Cardinal(PrevProg))
    else
      glUseProgramObjectARB(Cardinal(PrevProg));
  end;
end;

function TXCustomShader.GetOrCreateInstancedSkinnedProgram(out ViewLoc, ProjLoc,
  BoneTexLoc, BoneTexInvSizeLoc: Integer): Cardinal;
var
  CurCtx: PtrUInt;
  I: Integer;
  U: TXShaderUniform;
  Reg: TXShaderRegister;
  InstVS, InstFS: AnsiString;
  Prog: Cardinal;
begin
  Result := 0;
  ViewLoc := -1;
  ProjLoc := -1;
  BoneTexLoc := -1;
  BoneTexInvSizeLoc := -1;

  if (not Initialized) or Changed or (not SupportsSkinning) or FTangentSpace or FDecal then
    Exit;
  if (VertexSource = '') or (FragmentSource = '') then
    Exit;
  if not GpuInstancerHasSkinnedInstancing then
    Exit;

  CurCtx := GpuInstancerCurrentContextId;
  if CurCtx = 0 then
    Exit;

  if (FInstSkinnedProgram <> 0) and (FInstSkinnedContext <> CurCtx) then
  begin
    FInstSkinnedProgram := 0;
    FInstSkinnedAttempted := False;
    FInstSkinnedContext := 0;
  end;

  if FInstSkinnedAttempted then
  begin
    Result := FInstSkinnedProgram;
    ViewLoc := FInstSkinnedViewLoc;
    ProjLoc := FInstSkinnedProjLoc;
    BoneTexLoc := FInstSkinnedBoneTexLoc;
    BoneTexInvSizeLoc := FInstSkinnedBoneTexInvSizeLoc;
    Exit;
  end;

  FInstSkinnedAttempted := True;
  FInstSkinnedContext := CurCtx;
  FInstSkinnedCustColorUniformIdx := -1;
  FInstSkinnedCustColorLoc := -1;

  for I := 0 to Uniforms.Count - 1 do
  begin
    U := TXShaderUniform(Uniforms.List^[I]);
    if U.AbsMatrix then
      Exit;
    if U.BoneMatrices then
      Continue;
    if not U.IsStatic then
    begin
      if (U.UniformType = sut4f) and (FInstSkinnedCustColorUniformIdx < 0) then
        FInstSkinnedCustColorUniformIdx := I
      else
        Exit;
    end;
  end;

  InstVS := GenerateInstancedSkinnedVertexSource(VertexSource);
  if InstVS = '' then
    Exit;

  InstFS := GenerateInstancedSkinnedFragmentSource(FragmentSource);
  Prog := GpuInstancerBuildCustomProgram(InstVS, InstFS,
    FInstSkinnedViewLoc, FInstSkinnedProjLoc);
  if (Prog = 0) and (InstFS <> FragmentSource) then
    Prog := GpuInstancerBuildCustomProgram(InstVS, FragmentSource,
      FInstSkinnedViewLoc, FInstSkinnedProjLoc);
  if Prog = 0 then
    Exit;

  FInstSkinnedBoneTexLoc := GpuInstancerGetUniformLocation(Prog, 'uBonePoseTex');
  FInstSkinnedBoneTexInvSizeLoc := GpuInstancerGetUniformLocation(Prog, 'uBonePoseTexInvSize');
  FInstSkinnedFastFragLoc := GpuInstancerGetUniformLocation(Prog, 'uInstFastFrag');
  if (FInstSkinnedBoneTexLoc < 0) or (FInstSkinnedBoneTexInvSizeLoc < 0) then
  begin
    GpuInstancerDeleteProgram(Prog);
    FInstSkinnedViewLoc := -1;
    FInstSkinnedProjLoc := -1;
    FInstSkinnedBoneTexLoc := -1;
    FInstSkinnedBoneTexInvSizeLoc := -1;
    FInstSkinnedFastFragLoc := -1;
    Exit;
  end;

  for Reg := Low(TXShaderRegister) to High(TXShaderRegister) do
  begin
    if Reg in EnvFlags then
      FInstSkinnedEnvLocs[Reg] := GpuInstancerGetUniformLocation(Prog, PAnsiChar(cTXShaderRegisterValue[Reg]))
    else
      FInstSkinnedEnvLocs[Reg] := -1;
  end;

  SetLength(FInstSkinnedUniformLocs, Uniforms.Count);
  for I := 0 to Uniforms.Count - 1 do
  begin
    U := TXShaderUniform(Uniforms.List^[I]);
    if (U.Name <> '') and (not U.BoneMatrices) then
      FInstSkinnedUniformLocs[I] := GpuInstancerGetUniformLocation(Prog, PAnsiChar(U.Name))
    else
      FInstSkinnedUniformLocs[I] := -1;
  end;

  if (FInstSkinnedCustColorUniformIdx >= 0) and
     (FInstSkinnedCustColorUniformIdx < Length(FInstSkinnedUniformLocs)) then
    FInstSkinnedCustColorLoc := FInstSkinnedUniformLocs[FInstSkinnedCustColorUniformIdx];

  FInstSkinnedProgram := Prog;
  Result := Prog;
  ViewLoc := FInstSkinnedViewLoc;
  ProjLoc := FInstSkinnedProjLoc;
  BoneTexLoc := FInstSkinnedBoneTexLoc;
  BoneTexInvSizeLoc := FInstSkinnedBoneTexInvSizeLoc;
end;

procedure TXCustomShader.UploadInstancedSkinnedUniforms(var RCI: TRenderContextInfo; Env: TXCustomShaderEnv);
var
  PrevProg, I, Loc: Integer;
  U: TXShaderUniform;
begin
  if (FInstSkinnedProgram = 0) or (Env = nil) then Exit;

  PrevProg := 0;
  glGetIntegerv($8B8D, @PrevProg);
  if Assigned(glUseProgram) then
    glUseProgram(FInstSkinnedProgram)
  else
    glUseProgramObjectARB(FInstSkinnedProgram);
  try
    Loc := FInstSkinnedEnvLocs[srShadowColor];
    if Loc >= 0 then
      glUniform4fARB(Loc, Env.ShadowColor[0], Env.ShadowColor[1], Env.ShadowColor[2], Env.ShadowColor[3]);
    Loc := FInstSkinnedEnvLocs[srEyePos];
    if Loc >= 0 then
      glUniform4fARB(Loc, Env.EyePos[0], Env.EyePos[1], Env.EyePos[2], Env.EyePos[3]);
    Loc := FInstSkinnedEnvLocs[srCameraMVM];
    if Loc >= 0 then
      glUniformMatrix4fvARB(Loc, 1, False, @Env.CameraMVM);
    Loc := FInstSkinnedEnvLocs[srFogMode];
    if Loc >= 0 then
    begin
      if Env.FogEnabled and (stFog in RCI.States.EnabledStates) then
        glUniform1iARB(Loc, Ord(Env.FogMode) + 1)
      else
        glUniform1iARB(Loc, 0);
    end;
    Loc := FInstSkinnedEnvLocs[srShadowed];
    if Loc >= 0 then
    begin
      if Env.Shadowed then glUniform1iARB(Loc, 1)
      else glUniform1iARB(Loc, 0);
    end;
    Loc := FInstSkinnedEnvLocs[srTexShadow];
    if Loc >= 0 then
      glUniform1iARB(Loc, Env.TexShadow);
    Loc := FInstSkinnedEnvLocs[srVertexColor];
    if Loc >= 0 then
      glUniform1iARB(Loc, Env.VertexColor);
    Loc := FInstSkinnedEnvLocs[srNewTime];
    if Loc >= 0 then
      glUniform1fARB(Loc, Env.NewTime);
    Loc := FInstSkinnedEnvLocs[srTexGen];
    if Loc >= 0 then
      glUniform1iARB(Loc, Env.TexGen);
    Loc := FInstSkinnedEnvLocs[srShadowSize];
    if Loc >= 0 then
      glUniform1iARB(Loc, Env.ShadowSize);
    Loc := FInstSkinnedEnvLocs[srPostProc];
    if Loc >= 0 then
      glUniform1fvARB(Loc, 6, @Env.PostProc);
    if FInstSkinnedFastFragLoc >= 0 then
      glUniform1iARB(FInstSkinnedFastFragLoc, 0);

    for I := 0 to Uniforms.Count - 1 do
    begin
      if I >= Length(FInstSkinnedUniformLocs) then Break;
      Loc := FInstSkinnedUniformLocs[I];
      if Loc < 0 then Continue;
      U := TXShaderUniform(Uniforms.List^[I]);
      if (not U.BindOnStart) or U.BoneMatrices then Continue;
      case U.UniformType of
        sut1i: glUniform1iARB(Loc, OSWGeometry.Round(U.Value[0, 0]));
        sut1f: glUniform1fARB(Loc, U.Value[0, 0]);
        sut2f: glUniform2fARB(Loc, U.Value[0, 0], U.Value[0, 1]);
        sut3f: glUniform3fARB(Loc, U.Value[0, 0], U.Value[0, 1], U.Value[0, 2]);
        sut4f: glUniform4fARB(Loc, U.Value[0, 0], U.Value[0, 1], U.Value[0, 2], U.Value[0, 3]);
        sutMat4f: glUniformMatrix4fvARB(Loc, 1, False, @U.Value);
      end;
    end;
  finally
    if Assigned(glUseProgram) then
      glUseProgram(Cardinal(PrevProg))
    else
      glUseProgramObjectARB(Cardinal(PrevProg));
  end;
end;
{$ENDIF}{$ENDIF}

{ @routine $85A798 TXCustomShaderLibrary_Create }
constructor TXCustomShaderLibrary.Create;
begin
  Items := TPersistentObjectList.Create;
end;
{ @end $85A798 }

{ @routine $85A7D4 TXCustomShaderLibrary_Destroy }
destructor TXCustomShaderLibrary.Destroy;
begin
  Clear;
  Items.Free;
  inherited Destroy;
end;
{ @end $85A7D4 }

{ @routine $85A808 TXCustomShaderLibrary_Compile }
procedure TXCustomShaderLibrary.Compile;
var I: Integer;
begin
  for I := 0 to Items.Count - 1 do TXCustomShader(Items[I]).Compile;
end;
{ @end $85A808 }

procedure TXCustomShaderLibrary.Recompile;
var I: Integer;
begin
  for I := 0 to Items.Count - 1 do TXCustomShader(Items[I]).Recompile;
end;

procedure TXCustomShaderLibrary.RecompileRequest;
var I: Integer;
begin
  for I := 0 to Items.Count - 1 do TXCustomShader(Items[I]).RecompileRequest;
end;

{ @routine $85A834 TXCustomShaderLibrary_GetCustomShader }
function TXCustomShaderLibrary.GetCustomShader(Index: Integer): TXCustomShader;
begin
  if (Index >= 0) and (Index < Items.Count) then Result := TXCustomShader({$IFDEF FPC}Items.List^[Index]{$ELSE}Items[Index]{$ENDIF})
  else Result := nil;
end;
{ @end $85A834 }

{ @routine $85A858 TXCustomShaderLibrary_Clear }
procedure TXCustomShaderLibrary.Clear;
begin
  Items.Clean;
end;
{ @end $85A858 }

function TXCustomShaderLibrary.Add: TXCustomShader;
begin
  Result := TXCustomShader.Create;
  Items.Add(Result);
end;

procedure TXCustomShaderLibrary.Delete(Index: Integer);
begin
  if (Index >= 0) and (Index < Items.Count) then
  begin
    Items[Index].Free;
    Items.Delete(Index);
  end;
end;

{ @routine $85A864 TXCustomShaderLibrary_Count }
function TXCustomShaderLibrary.Count: Integer;
begin
  Result := Items.Count;
end;
{ @end $85A864 }

{ @routine $85A86C TXCustomShaderLibrary_LoadFromStruct }
procedure TXCustomShaderLibrary.LoadFromStruct(Node: TOSWParserStruct);
var I: Integer; Shader: TXCustomShader;
begin
  if Assigned(Node) then
  begin
    Clear;
    for I := 0 to Node.GetCount - 1 do
    begin
      Shader := TXCustomShader.Create;
      Shader.LoadFromStruct(Node.GetChildByIndex(I));
      Items.Add(Shader);
    end;
  end;
end;
{ @end $85A86C }

procedure TXCustomShaderLibrary.SaveToStruct(Node: TOSWParserStruct);
var I: Integer;
begin
  if Assigned(Node) then
    for I := 0 to Count - 1 do GetCustomShader(I).SaveToStruct(Node.AddChild('*'));
end;

{ @routine $85A8CC TXLightShader_Create }
constructor TXLightShader.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Environment := TXCustomShaderEnv.Create;
  Environment.NewTime := 0;
  Environment.Shadowed := True;
  Environment.ShadowSize := 1024;
  Environment.ShadowColor := clrWhite;
  HeightFieldSM20 := TXCustomShader.Create;
  DefaultSM20 := TXCustomShader.Create;
  NoneSM20 := TXCustomShader.Create;
  GrassSM20 := TXCustomShader.Create;
  DecalSM20 := TXCustomShader.Create;
  DecalCubeMapSM20 := TXCustomShader.Create;
  CustomSM20 := TXCustomShaderLibrary.Create;
  HeightFieldSM30 := TXCustomShader.Create;
  DefaultSM30 := TXCustomShader.Create;
  NoneSM30 := TXCustomShader.Create;
  GrassSM30 := TXCustomShader.Create;
  DecalSM30 := TXCustomShader.Create;
  DecalCubeMapSM30 := TXCustomShader.Create;
  CustomSM30 := TXCustomShaderLibrary.Create;
  SetShaderLevel(stNone);
  FShaderTarget := stDef;
  ShaderID := 0;
  FFileName := '';
  Prepared := False;
  StackSize := 0;
end;
{ @end $85A8CC }

{ @routine $85AA44 TXLightShader_Destroy }
destructor TXLightShader.Destroy;
begin
  HeightFieldSM20.Free;
  DefaultSM20.Free;
  NoneSM20.Free;
  GrassSM20.Free;
  DecalSM20.Free;
  DecalCubeMapSM20.Free;
  CustomSM20.Free;
  HeightFieldSM30.Free;
  DefaultSM30.Free;
  NoneSM30.Free;
  GrassSM30.Free;
  DecalSM30.Free;
  DecalCubeMapSM30.Free;
  CustomSM30.Free;
  Environment.Free;
  inherited Destroy;
end;
{ @end $85AA44 }

{ @routine $85AAE4 TXLightShader_GetGLSLSupport }
function TXLightShader.GetGLSLSupport: Boolean;
begin
  Result := GL_ARB_shader_objects and GL_ARB_fragment_shader and GL_ARB_vertex_shader;
end;
{ @end $85AAE4 }

{ @routine $85AB08 TXLightShader_SetShaderLevel }
procedure TXLightShader.SetShaderLevel(Value: TXShaderType);
begin
  if GetAppliedShader <> nil then
  begin
    if GetAppliedShader.Initialized then GetAppliedShader.ProgramHandle.EndUseProgramObject;
    GetAppliedShader.Active := False;
  end;
  FShaderType := Value;
  if (FShaderType = stNone) and Enabled then SetEnabled(False)
  else if (FShaderType <> stNone) and not Enabled then SetEnabled(True);
end;
{ @end $85AB08 }

{ @routine $85AB7C TXLightShader_SetShaderTarget }
procedure TXLightShader.SetShaderTarget(Value: TXShaderTarget);
begin
  FShaderTarget := Value;
  if ShaderTarget <> stCustom then
    case ShaderTarget of
      stHF: ShaderID := -3;
      stDef: ShaderID := -1;
      stNon: ShaderID := -7;
      stGrass: ShaderID := -4;
      stDecal: ShaderID := -5;
      stDecalCubeMap: ShaderID := -6;
    end;
end;
{ @end $85AB7C }

{ @routine $85ABF8 TXLightShader_GetAppliedShader }
function TXLightShader.GetAppliedShader: TXCustomShader;
begin
  if GetGLSLSupport and Enabled and Assigned(ActiveShader) and ActiveShader.Active then Result := ActiveShader
  else Result := nil;
end;
{ @end $85ABF8 }

{ @routine $85AC30 TXLightShader_GetCurrentShader }
function TXLightShader.GetCurrentShader: TXCustomShader;
begin
  {$IFDEF FPC}
  case FShaderType of
    stSM20:
      case FShaderTarget of
        stHF: Result := HeightFieldSM20;
        stDef: Result := DefaultSM20;
        stNon: Result := NoneSM20;
        stGrass: Result := GrassSM20;
        stDecal: Result := DecalSM20;
        stDecalCubeMap: Result := DecalCubeMapSM20;
        stCustom: Result := CustomSM20.GetCustomShader(FShaderID);
      else
        Result := nil;
      end;
    stSM30:
      case FShaderTarget of
        stHF: Result := HeightFieldSM30;
        stDef: Result := DefaultSM30;
        stNon: Result := NoneSM30;
        stGrass: Result := GrassSM30;
        stDecal: Result := DecalSM30;
        stDecalCubeMap: Result := DecalCubeMapSM30;
        stCustom: Result := CustomSM30.GetCustomShader(FShaderID);
      else
        Result := nil;
      end;
  else
    Result := nil;
  end;
  {$ELSE}
  if FShaderType = stSM20 then
  begin
    if ShaderTarget = stHF then Result := HeightFieldSM20
    else if ShaderTarget = stDef then Result := DefaultSM20
    else if ShaderTarget = stNon then Result := NoneSM20
    else if ShaderTarget = stGrass then Result := GrassSM20
    else if ShaderTarget = stDecal then Result := DecalSM20
    else if ShaderTarget = stDecalCubeMap then Result := DecalCubeMapSM20
    else if ShaderTarget = stCustom then
      if (ShaderID >= 0) and (ShaderID < CustomSM20.Count) then Result := CustomSM20.GetCustomShader(ShaderID)
      else Result := nil;
  end
  else if FShaderType = stSM30 then
  begin
    if ShaderTarget = stHF then Result := HeightFieldSM30
    else if ShaderTarget = stDef then Result := DefaultSM30
    else if ShaderTarget = stNon then Result := NoneSM30
    else if ShaderTarget = stGrass then Result := GrassSM30
    else if ShaderTarget = stDecal then Result := DecalSM30
    else if ShaderTarget = stDecalCubeMap then Result := DecalCubeMapSM30
    else if ShaderTarget = stCustom then
      if (ShaderID >= 0) and (ShaderID < CustomSM30.Count) then Result := CustomSM30.GetCustomShader(ShaderID)
      else Result := nil;
  end
  else Result := nil;
  {$ENDIF}
end;
{ @end $85AC30 }

{ @routine $85AD44 TXLightShader_Compile }
procedure TXLightShader.Compile;
begin
  HeightFieldSM20.Compile;
  DefaultSM20.Compile;
  NoneSM20.Compile;
  GrassSM20.Compile;
  DecalSM20.Compile;
  DecalCubeMapSM20.Compile;
  CustomSM20.Compile;
  HeightFieldSM30.Compile;
  DefaultSM30.Compile;
  NoneSM30.Compile;
  GrassSM30.Compile;
  DecalSM30.Compile;
  DecalCubeMapSM30.Compile;
  CustomSM30.Compile;
  Prepared := True;
end;
{ @end $85AD44 }

procedure TXLightShader.Recompile;
begin
  HeightFieldSM20.Recompile;
  DefaultSM20.Recompile;
  NoneSM20.Recompile;
  GrassSM20.Recompile;
  DecalSM20.Recompile;
  DecalCubeMapSM20.Recompile;
  CustomSM20.Recompile;
  HeightFieldSM30.Recompile;
  DefaultSM30.Recompile;
  NoneSM30.Recompile;
  GrassSM30.Recompile;
  DecalSM30.Recompile;
  DecalCubeMapSM30.Recompile;
  CustomSM30.Recompile;
  Prepared := True;
end;

procedure TXLightShader.RecompileRequest;
begin
  HeightFieldSM20.RecompileRequest;
  DefaultSM20.RecompileRequest;
  NoneSM20.RecompileRequest;
  GrassSM20.RecompileRequest;
  DecalSM20.RecompileRequest;
  DecalCubeMapSM20.RecompileRequest;
  CustomSM20.RecompileRequest;
  HeightFieldSM30.RecompileRequest;
  DefaultSM30.RecompileRequest;
  NoneSM30.RecompileRequest;
  GrassSM30.RecompileRequest;
  DecalSM30.RecompileRequest;
  DecalCubeMapSM30.RecompileRequest;
  CustomSM30.RecompileRequest;
  Prepared := False;
end;

{ @routine $85ADC0 TXLightShader_IsEqual }
function TXLightShader.IsEqual(Shader: TOSWShader): Boolean;
begin
  Result := (Shader = Self) and (GetCurrentShader = ActiveShader);
end;
{ @end $85ADC0 }

{ @routine $85ADE4 TXLightShader_PushUniform }
procedure TXLightShader.PushUniform;
begin
  if StackSize < 8 then
  begin
    StackSize := StackSize + 1;
    IDStack[StackSize] := ActiveID;
  end;
end;
{ @end $85ADE4 }

{ @routine $85AE08 TXLightShader_PopUniform }
procedure TXLightShader.PopUniform;
begin
  if StackSize > 0 then
  begin
    PrepareShaderByID(IDStack[StackSize]);
    Dec(StackSize);
  end;
end;
{ @end $85AE08 }

{ @routine $85AE2C TXLightShader_DoApply }
procedure TXLightShader.DoApply(var RCI: TRenderContextInfo; Sender: TObject);
var M: TMatrix; Shader: TXCustomShader;
begin
  if not Prepared then Compile;
  M := RCI.ViewMatrix^;
  AdjointMatrix(M);
  Environment.EyePos := NullHmgVector;
  Environment.CameraMVM := M;
  Environment.FogEnabled := stFog in RCI.States.EnabledStates;
  if Assigned(RCI.Buffer) then Environment.FogMode := TOSWSceneBuffer(RCI.Buffer).FogEnvironment.FogMode;
  Environment.VertexColor := 0;
  Environment.TexShadow := 3;
  Environment.TexGen := RCI.States.TextureMappingMode;
  Shader := GetCurrentShader;
  if Assigned(Shader) then
  begin
    Shader.Apply(RCI, Environment);
    ActiveShader := Shader;
    ActiveTarget := ShaderTarget;
    ActiveID := ShaderID;
  end;
end;
{ @end $85AE2C }

{ @routine $85AF08 TXLightShader_DoUnApply }
function TXLightShader.DoUnApply(var RCI: TRenderContextInfo): Boolean;
var Shader: TXCustomShader;
begin
  Shader := ActiveShader;
  if Assigned(Shader) then Shader.UnApply(RCI);
  ActiveShader := nil;
  Result := False;
end;
{ @end $85AF08 }

procedure TXLightShader.ApplyShader(var RCI: TRenderContextInfo; Shader: TXCustomShader);
var M: TMatrix;
begin
  M := RCI.ViewMatrix^;
  AdjointMatrix(M);
  Environment.EyePos := NullHmgVector;
  Environment.CameraMVM := M;
  Environment.FogEnabled := stFog in RCI.States.EnabledStates;
  if Assigned(RCI.Buffer) then Environment.FogMode := TOSWSceneBuffer(RCI.Buffer).FogEnvironment.FogMode;
  Environment.VertexColor := 0;
  Environment.TexShadow := 3;
  Environment.TexGen := RCI.States.TextureMappingMode;
  Shader.Apply(RCI, Environment);
  ActiveShader := Shader;
end;

procedure TXLightShader.UnApplyShader(var RCI: TRenderContextInfo; Shader: TXCustomShader);
begin
  Shader.UnApply(RCI);
  ActiveShader := nil;
end;

function TXLightShader.GetCurrentCustomShaderLib: TXCustomShaderLibrary;
begin
  Result := GetCustomShaderLibByLevel(FShaderType);
end;

{ @routine $85AF28 TXLightShader_GetCustomShaderLibByLevel }
function TXLightShader.GetCustomShaderLibByLevel(ShaderType: TXShaderType): TXCustomShaderLibrary;
begin
  if FShaderType = stSM20 then Result := CustomSM20
  else if FShaderType = stSM30 then Result := CustomSM30
  else Result := nil;
end;
{ @end $85AF28 }

{ @routine $85AF44 TXLightShader_IsExistShaderByID }
function TXLightShader.IsExistShaderByID(ID: Integer): Boolean;
begin
  Result := ((ID >= 0) and (ID < GetCustomShaderLibByLevel(stSM30).Count)) or ((ID >= -7) and (ID < 0));
end;
{ @end $85AF44 }

function TXLightShader.IsValidShaderByID(ID: Integer): Boolean;
begin
  if FShaderType = stNone then Result := False
  else Result := ((ID >= 0) and (ID < GetCurrentCustomShaderLib.Count)) or ((ID >= -7) and (ID < 0));
end;

{ @routine $85AF74 TXLightShader_FindShader }
function TXLightShader.GetShaderByID(ID: Integer): TXCustomShader; // @identity FindShader
begin
  if FShaderType = stSM20 then
  begin
    if (ID >= 0) and (ID < CustomSM20.Count) then Result := CustomSM20.GetCustomShader(ID)
    else if ID = -1 then Result := DefaultSM20
    else if ID = -7 then Result := NoneSM20
    else if ID = -3 then Result := HeightFieldSM20
    else if ID = -4 then Result := GrassSM20
    else if ID = -5 then Result := DecalSM20
    else if ID = -6 then Result := DecalCubeMapSM20
    else Result := nil;
  end
  else if FShaderType = stSM30 then
  begin
    if (ID >= 0) and (ID < CustomSM30.Count) then Result := CustomSM30.GetCustomShader(ID)
    else if ID = -1 then Result := DefaultSM30
    else if ID = -7 then Result := NoneSM30
    else if ID = -3 then Result := HeightFieldSM30
    else if ID = -4 then Result := GrassSM30
    else if ID = -5 then Result := DecalSM30
    else if ID = -6 then Result := DecalCubeMapSM30
    else Result := nil;
  end
  else Result := nil;
end;
{ @end $85AF74 }

{ @routine $85B184 TXLightShader_PrepareShaderByID }
procedure TXLightShader.PrepareShaderByID(ID: Integer);

  // @nested $85B054 PrepareDef
  procedure PrepareDef; // @addr $85B054 @ida "void __cdecl $name(void *Frame);"
  begin
    if ID = -1 then
    begin
      FShaderTarget := stDef;
      ShaderID := ID;
    end
    else if ID = -7 then
    begin
      FShaderTarget := stNon;
      ShaderID := ID;
    end
    else if ID = -3 then
    begin
      FShaderTarget := stHF;
      ShaderID := ID;
    end
    else if ID = -4 then
    begin
      FShaderTarget := stGrass;
      ShaderID := ID;
    end
    else if ID = -5 then
    begin
      FShaderTarget := stDecal;
      ShaderID := ID;
    end
    else if ID = -6 then
    begin
      FShaderTarget := stDecalCubeMap;
      ShaderID := ID;
    end
    else if ID = -2 then
    begin
      FShaderType := stNone;
      ShaderID := ID;
    end;
  end;

begin
  if FShaderType = stSM20 then
  begin
    if (ID >= 0) and (ID < CustomSM20.Count) then
    begin
      FShaderTarget := stCustom;
      ShaderID := ID;
    end
    else PrepareDef;
  end
  else if FShaderType = stSM30 then
  begin
    if (ID >= 0) and (ID < CustomSM30.Count) then
    begin
      FShaderTarget := stCustom;
      ShaderID := ID;
    end
    else PrepareDef;
  end;
end;
{ @end $85B184 }

{ @routine $85B214 TXLightShader_GetCustomShader }
function TXLightShader.GetShaderByID(ID: Integer; ShaderType: TXShaderType): TXCustomShader; // @identity GetCustomShader
begin
  if ShaderType = stSM20 then
  begin
    if (ID >= 0) and (ID < CustomSM20.Count) then Result := CustomSM20.GetCustomShader(ID)
    else if ID = -1 then Result := DefaultSM20
    else if ID = -7 then Result := NoneSM20
    else if ID = -3 then Result := HeightFieldSM20
    else if ID = -4 then Result := GrassSM20
    else if ID = -5 then Result := DecalSM20
    else if ID = -6 then Result := DecalCubeMapSM20
    else Result := nil;
  end
  else if ShaderType = stSM30 then
  begin
    if (ID >= 0) and (ID < CustomSM30.Count) then Result := CustomSM30.GetCustomShader(ID)
    else if ID = -1 then Result := DefaultSM30
    else if ID = -7 then Result := NoneSM30
    else if ID = -3 then Result := HeightFieldSM30
    else if ID = -4 then Result := GrassSM30
    else if ID = -5 then Result := DecalSM30
    else if ID = -6 then Result := DecalCubeMapSM30
    else Result := nil;
  end
  else Result := nil;
end;
{ @end $85B214 }

{ @routine $85B2F0 TXLightShader_LoadFromFile }
procedure TXLightShader.LoadFromFile(const Path: AnsiString);
var Stream: TStream;
begin
  Stream := CreateFileStream(Path, fmOpenRead, False);
  try
    FFileName := Path;
    LoadFromStream(Stream);
  finally
    Stream.Free;
  end;
end;
{ @end $85B2F0 }

{ @routine $85B350 TXLightShader_LoadFromStream }
procedure TXLightShader.LoadFromStream(Stream: TStream);
var Flag: TXShaderRegister; Parser: TOSWParserEx; Child: TOSWParserStruct;
begin
  Parser := TOSWParserEx.Create;
  Parser.LoadFromStream(Stream);
  if Parser.GetCount > 0 then
  begin
    Child := Parser.GetSection(0).GetChild('Register');
    if Assigned(Child) then
      for Flag := Low(TXShaderRegister) to High(TXShaderRegister) do
        cTXShaderRegisterValue[Flag] := Child.ReadAsString(cTXShaderRegisterName[Flag], cTXShaderRegisterValue[Flag]);
    Child := Parser.GetSection(0).GetChild('ShadersSM20');
    if Assigned(Child) then
    begin
      HeightFieldSM20.LoadFromStruct(Child.GetChild('HeightField'));
      DefaultSM20.LoadFromStruct(Child.GetChild('Default'));
      NoneSM20.LoadFromStruct(Child.GetChild('None'));
      GrassSM20.LoadFromStruct(Child.GetChild('Grass'));
      DecalSM20.LoadFromStruct(Child.GetChild('Decal'));
      DecalCubeMapSM20.LoadFromStruct(Child.GetChild('DecalCubeMap'));
      CustomSM20.LoadFromStruct(Child.GetChild('Custom'));
    end;
    Child := Parser.GetSection(0).GetChild('ShadersSM30');
    if Assigned(Child) then
    begin
      HeightFieldSM30.LoadFromStruct(Child.GetChild('HeightField'));
      DefaultSM30.LoadFromStruct(Child.GetChild('Default'));
      NoneSM30.LoadFromStruct(Child.GetChild('None'));
      GrassSM30.LoadFromStruct(Child.GetChild('Grass'));
      DecalSM30.LoadFromStruct(Child.GetChild('Decal'));
      DecalCubeMapSM30.LoadFromStruct(Child.GetChild('DecalCubeMap'));
      CustomSM30.LoadFromStruct(Child.GetChild('Custom'));
    end;
  end;
  Parser.Free;
  Prepared := False;
end;
{ @end $85B350 }

procedure TXLightShader.SaveToFile(const Path: AnsiString);
var Stream: TStream;
begin
  Stream := CreateFileStream(Path, fmCreate, False);
  try
    SaveToStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXLightShader.SaveToStream(Stream: TStream);
var
  Flag: TXShaderRegister;
  Parser: TOSWParserEx;
  Root, Child: TOSWParserStruct;
begin
  Parser := TOSWParserEx.Create;
  Root := Parser.AddSection(nil, '', '', '');
  Child := Root.AddChild('Register');
  for Flag := Low(TXShaderRegister) to High(TXShaderRegister) do
    Child.WriteAsString(cTXShaderRegisterName[Flag], cTXShaderRegisterValue[Flag]);
  Child := Root.AddChild('ShadersSM20');
  HeightFieldSM20.SaveToStruct(Child.AddChild('HeightField'));
  DefaultSM20.SaveToStruct(Child.AddChild('Default'));
  NoneSM20.SaveToStruct(Child.AddChild('None'));
  GrassSM20.SaveToStruct(Child.AddChild('Grass'));
  DecalSM20.SaveToStruct(Child.AddChild('Decal'));
  DecalCubeMapSM20.SaveToStruct(Child.AddChild('DecalCubeMap'));
  CustomSM20.SaveToStruct(Child.AddChild('Custom'));
  Child := Root.AddChild('ShadersSM30');
  HeightFieldSM30.SaveToStruct(Child.AddChild('HeightField'));
  DefaultSM30.SaveToStruct(Child.AddChild('Default'));
  NoneSM30.SaveToStruct(Child.AddChild('None'));
  GrassSM30.SaveToStruct(Child.AddChild('Grass'));
  DecalSM30.SaveToStruct(Child.AddChild('Decal'));
  DecalCubeMapSM30.SaveToStruct(Child.AddChild('DecalCubeMap'));
  CustomSM30.SaveToStruct(Child.AddChild('Custom'));
  Parser.SaveToStream(Stream);
  Parser.Free;
end;

{ @routine $85B648 TXLightShader_SetGLState }
procedure TXLightShader.SetGLState(State: TOSWState);
var Shader: TXCustomShader;
begin
  if State = stColorMaterial then
  begin
    Shader := GetAppliedShader;
    if Assigned(Shader) and Shader.Active and (srVertexColor in Shader.EnvFlags) then
    begin
      if Shader.VertexColorLocation = {$IFDEF FPC}-2{$ELSE}-1{$ENDIF} then Shader.VertexColorLocation := Shader.ProgramHandle.GetUniformLocation(cTXShaderRegisterValue[srVertexColor]);
      if Shader.VertexColorLocation >= 0 then Shader.ProgramHandle.SetUniformL1i(Shader.VertexColorLocation, 1);
    end
    else glEnable(cOSWStateToGLEnum[State]);
  end
  else if State = stFog then
  begin
    Shader := GetAppliedShader;
    if Assigned(Shader) and Shader.Active and (srFogMode in Shader.EnvFlags) and Environment.FogEnabled then
    begin
      if Shader.FogModeLocation = {$IFDEF FPC}-2{$ELSE}-1{$ENDIF} then Shader.FogModeLocation := Shader.ProgramHandle.GetUniformLocation(cTXShaderRegisterValue[srFogMode]);
      if Shader.FogModeLocation >= 0 then Shader.ProgramHandle.SetUniformL1i(Shader.FogModeLocation, Ord(Environment.FogMode) + 1);
    end;
    glEnable(cOSWStateToGLEnum[State]);
  end
  else glEnable(cOSWStateToGLEnum[State]);
end;
{ @end $85B648 }

{ @routine $85B748 TXLightShader_UnSetGLState }
procedure TXLightShader.UnSetGLState(State: TOSWState);
var Shader: TXCustomShader;
begin
  if State = stColorMaterial then
  begin
    Shader := GetAppliedShader;
    if Assigned(Shader) and Shader.Active and (srVertexColor in Shader.EnvFlags) then
    begin
      if Shader.VertexColorLocation = {$IFDEF FPC}-2{$ELSE}-1{$ENDIF} then Shader.VertexColorLocation := Shader.ProgramHandle.GetUniformLocation(cTXShaderRegisterValue[srVertexColor]);
      if Shader.VertexColorLocation >= 0 then Shader.ProgramHandle.SetUniformL1i(Shader.VertexColorLocation, 0);
    end
    else glDisable(cOSWStateToGLEnum[State]);
  end
  else if State = stFog then
  begin
    Shader := GetAppliedShader;
    if Assigned(Shader) and Shader.Active and (srFogMode in Shader.EnvFlags) and Environment.FogEnabled then
    begin
      if Shader.FogModeLocation = {$IFDEF FPC}-2{$ELSE}-1{$ENDIF} then Shader.FogModeLocation := Shader.ProgramHandle.GetUniformLocation(cTXShaderRegisterValue[srFogMode]);
      if Shader.FogModeLocation >= 0 then Shader.ProgramHandle.SetUniformL1i(Shader.FogModeLocation, Ord(Environment.FogMode) + 1);
    end;
    glDisable(cOSWStateToGLEnum[State]);
  end
  else glDisable(cOSWStateToGLEnum[State]);
end;
{ @end $85B748 }

{ @routine $85B844 TXLightShader_MappingModeChanged }
procedure TXLightShader.MappingModeChanged(Value: Integer);
var Shader: TXCustomShader;
begin
  Shader := GetAppliedShader;
  if Assigned(Shader) and Shader.Active and (srTexGen in Shader.EnvFlags) then
  begin
    if Shader.TexGenLocation = {$IFDEF FPC}-2{$ELSE}-1{$ENDIF} then Shader.TexGenLocation := Shader.ProgramHandle.GetUniformLocation(cTXShaderRegisterValue[srTexGen]);
    if Shader.TexGenLocation >= 0 then Shader.ProgramHandle.SetUniformL1i(Shader.TexGenLocation, Value);
  end;
end;
{ @end $85B844 }

{ @routine $85B88C TXLightShader_GetAttribLocation }
function TXLightShader.GetAttribLocation(const Name: AnsiString): Integer;
var Shader: TXCustomShader;
begin
  Shader := GetAppliedShader;
  if Assigned(Shader) then Result := Shader.ProgramHandle.GetAttribLocation(Name)
  else Result := -1;
end;
{ @end $85B88C }

{ @routine $85B8AC TXLightShader_GetUniformLocation }
function TXLightShader.GetUniformLocation(const Name: AnsiString): Integer;
var Shader: TXCustomShader;
begin
  Shader := GetAppliedShader;
  if Assigned(Shader) then Result := Shader.ProgramHandle.GetUniformLocation(Name)
  else Result := -1;
end;
{ @end $85B8AC }

{ @routine $85B8CC TXLightShader_SetPostProcess }
procedure TXLightShader.SetPostProcess(Mode, DepthOfField, Contrast, Gamma, SSAO, FXAA: Boolean);
begin
  if not Mode then
  begin
    Environment.PostProc[0] := 0;
    Environment.PostProc[1] := 0;
    Environment.PostProc[2] := 0;
    Environment.PostProc[3] := 0;
    Environment.PostProc[4] := 0;
    Environment.PostProc[5] := 0;
  end
  else if not DepthOfField then
  begin
    Environment.PostProc[0] := TPostProcMode(Mode);
    Environment.PostProc[1] := Byte(DepthOfField);
    Environment.PostProc[2] := Byte(Contrast);
    Environment.PostProc[3] := Byte(Gamma);
    Environment.PostProc[4] := 0;
    Environment.PostProc[5] := 0;
  end
  else
  begin
    Environment.PostProc[0] := TPostProcMode(Mode);
    Environment.PostProc[1] := Byte(DepthOfField);
    Environment.PostProc[2] := Byte(Contrast);
    Environment.PostProc[3] := Byte(Gamma);
    Environment.PostProc[4] := Byte(SSAO);
    Environment.PostProc[5] := Byte(FXAA);
  end;
end;
{ @end $85B8CC }

// @unit-initialization $85BA64
// @unit-finalization $85B9E0
initialization
end.
