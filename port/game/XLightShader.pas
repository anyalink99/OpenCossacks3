unit XLightShader;
{$I oc3.inc}
{ GLSL light shaders of the native unit XLightShader (0x858A24..0x85BA6C), translated from this repository's
  decomp/ recovery and the game binary: uniform classes (TXDynamicUniform 0x857CEC, TXDynamicUniforms 0x857D4C,
  TXShaderUniform 0x857DDC), TXCustomShader program build/apply, the shader library and TXLightShader.
  Classes (VMT, size): TXCustomShaderEnv 0x857C5C 0x94, TXCustomShader 0x857E4C 0x60,
  TXCustomShaderLibrary 0x8582B0 0x08, TXLightShader 0x858348 0xC4 (parent OSWTexture.TOSWShader).
  Layout from the constructors and the published RTTI of the game binary; field comments give native offsets.
  The FUnknown14 block of TXCustomShaderEnv stays an Integer array (other units index it); the typed fields
  inside it are reached through the properties F14/F24/F64/F65. Nothing of these classes is streamed raw. }

interface

uses
  Classes, SysUtils, OSWMisc, OSWVectorTypes, OSWGeometry, OSWPersistentClasses, OSWVectorLists, OSWContext,
  OSWSerializer, OSWTexture, OSWState;

type
  TXShaderType = (stNone, stSM20, stSM30);
  TXShaderTarget = (stHF, stDef, stNon, stGrass, stDecal, stDecalCubeMap, stCustom);
  TXShaderUniformType = (sut1i, sut1f, sut2f, sut3f, sut4f, sutMat4f);

  TXCustomShader = class;
  TXShaderUniform = class;

  { dynamic uniform (native size 0x48): streamed by Sub_00858B44 / Sub_00858B74 as UIndex (4 bytes) + value (64 bytes) }
  TXDynamicUniform = class(TObject)
  public
    FIndex: Integer;                             { 04 UIndex }
    FValue: TMatrix;                             { 08 UValue.0..3 }
    constructor Create;                                                        { 0x858AF0 }
    procedure Sub_00858B2C(Source: TXDynamicUniform);                          { Assign }
    procedure Sub_00858B44(Stream: TStream);                                   { SaveToStream }
    procedure Sub_00858B74(Stream: TStream);                                   { LoadFromStream }
    procedure Sub_00858BA4(Node: TOSWParserStruct);                            { LoadFromNode }
    procedure Sub_00858CC4(Node: TOSWParserStruct);                            { SaveToNode }
    procedure Sub_00858D84;                                                    { randomize the value }
    procedure Sub_00858DB0(Value: Single);                                     { SetValue1f }
    procedure Sub_00858DC0(const Value: TAffineVector);                        { SetValue3f }
    procedure Sub_00858DD4(const Value: TVector);                              { SetValue4f }
    function Sub_00858DE4: Single;                                             { GetValue1f }
    function Sub_00858DF0: TAffineVector;                                      { GetValue3f }
    function Sub_00858E04: TVector;                                            { GetValue4f }
  end;

  { list of dynamic uniforms (native size 0x0C) }
  TXDynamicUniforms = class(TObject)
  public
    FItems: TPersistentObjectList;               { 04 }
    FOwner: TObject;                             { 08 owner game object (f3: set by XGameObject 0x7CE845) }
    constructor Create;                                                        { 0x858E14 }
    destructor Destroy; override;                                              { 0x858E54 }
    procedure Sub_00858E88(Source: TXDynamicUniforms);                         { Assign }
    procedure Sub_00858ECC(Source: TXDynamicUniforms);                         { copy values of matching indices }
    function Sub_00858F40(Other: TXDynamicUniforms): Boolean;                  { same index layout }
    procedure Sub_00858FB0(Stream: TStream);                                   { SaveToStream }
    procedure Sub_00859004(Stream: TStream);                                   { LoadFromStream }
    procedure Sub_00859044(Node: TOSWParserStruct);                            { LoadFromNode }
    procedure Sub_00859088(Node: TOSWParserStruct);                            { SaveToNode }
    procedure Sub_008590D4;                                                    { Clean }
    function Sub_008590E0(I: Integer): TXDynamicUniform;                       { Items }
    function Sub_008590EC: TXDynamicUniform;                                   { Add }
    function Sub_00859110: Integer;                                            { Count }
    function Sub_00859118(AIndex: Integer): Integer;                           { IndexOf UIndex }
    function Sub_00859148(AIndex: Integer): TXDynamicUniform;                  { Find by UIndex }
  end;

  TXCustomShaderEnv = class(TObject)
  public
    FColor: TVector;                             { 04 }
    FUnknown14: array[0..20] of Integer;         { 14..67 placeholder; F66 is a Boolean inside it (see FFlag66) }
    F68: Integer;                                { 68 vertexColor uniform value }
    F6C: Integer;                                { 6C texShadow uniform value }
    F70: Single;                                 { 70 newTime }
    F74: Integer;                                { 74 texGen (texture mapping mode) }
    F78: Integer;                                { 78 shadowSize }
    F7C: array[0..5] of Single;                  { 7C..93 postProc }
    procedure SetFlag66(Value: Boolean);
    function GetFlag66: Boolean;
    function GetF14: PVector;
    function GetF24: PMatrix;
    function GetF64: Boolean;
    procedure SetF64(Value: Boolean);
    function GetF65: Byte;
    procedure SetF65(Value: Byte);
    property FFlag66: Boolean read GetFlag66 write SetFlag66;  { byte at native +66 shadowed }
    property F14: PVector read GetF14;                         { +14 shadow colour }
    property F24: PMatrix read GetF24;                         { +24 camera model-view matrix }
    property F64: Boolean read GetF64 write SetF64;            { +64 fog enabled }
    property F65: Byte read GetF65 write SetF65;               { +65 fog mode }
  end;

  TXCustomShader = class(TObject)
  public
    FProgram: TOSWProgramHandle;                 { 04 }
    FVertexProgram: AnsiString;                  { 08 }
    FFragmentProgram: AnsiString;                { 0C }
    FFlags: Word;                                { 10 set (2 bytes), cleared by Create }
    FUniforms: TPersistentObjectList;            { 14 }
    FIntegers: TIntegerList;                     { 18 }
    F1C: Boolean;                                { 1C }
    F1D: Boolean;                                { 1D program in use }
    FVertexFile: AnsiString;                     { 20 }
    FFragmentFile: AnsiString;                   { 24 }
    F28: Boolean;                                { 28 }
    F29: Boolean;                                { 29 }
    F2C: Integer;                                { 2C }
    F30: Boolean;                                { 30 }
    F31: Boolean;                                { 31 applied }
    FLocations: array[0..10] of Integer;         { 34..5C uniform locations, -1 = none }
    constructor Create;                                                        { 0x859958 }
    destructor Destroy; override;                                              { 0x859A3C }
    procedure Sub_00859A80(const Value: AnsiString);                           { SetVertexProgram }
    procedure Sub_00859A98(const Value: AnsiString);                           { SetFragmentProgram }
    procedure Sub_00859AB0;                                                    { build the program }
    procedure Sub_00859CA0;                                                    { destroy the program }
    procedure Sub_00859D2C;                                                    { clear }
    function Sub_00859DE4: TXShaderUniform;                                    { add a uniform }
    function Sub_00859E08(const Name: AnsiString): Integer;                    { uniform index by name }
    function Sub_00859E50(Index: Integer): TXShaderUniform;                    { uniform by index }
    function Sub_00859E74: Integer;                                            { GetUniformsCount }
    procedure Sub_00859E7C(Level: Integer);                                    { add a used texture level }
    procedure Sub_00859EB4(var rci: TRenderContextInfo; Env: TXCustomShaderEnv); { push the register uniforms }
    procedure Sub_0085A144;                                                    { rebuild when changed }
    procedure Sub_0085A160(var rci: TRenderContextInfo; Env: TXCustomShaderEnv); { apply }
    procedure Sub_0085A228(var rci: TRenderContextInfo);                       { unapply }
    procedure Sub_0085A2A0(Node: TOSWParserStruct);                            { load from node }
    procedure Sub_0085A694(Uniforms: TXDynamicUniforms);                       { s4d: push the dynamic uniform values }
    procedure Sub_0085A714(var rci: TRenderContextInfo; Obj: TObject);         { push the per-object uniforms }
  end;

  { shader uniform (native size 0x5C) }
  TXShaderUniform = class(TObject)
  public
    FShader: TXCustomShader;                     { 04 owner }
    FUniformType: TXShaderUniformType;           { 08 }
    FName: AnsiString;                           { 0C }
    FValue: TMatrix;                             { 10 }
    F50: Boolean;                                { 50 }
    F51: Boolean;                                { 51 }
    FLocation: Integer;                          { 54 -1 = not resolved }
    F58: Boolean;                                { 58 }
    F59: Boolean;                                { 59 }
    F5A: Boolean;                                { 5A }
    constructor Create(AShader: TXCustomShader);                               { 0x8591D0 }
    function Sub_00859170: Integer;                                            { GetLocation }
    procedure Sub_008591A8(const Value: AnsiString);                           { SetName }
    procedure Sub_00859264(var rci: TRenderContextInfo);                       { bind on start }
    procedure Sub_008593C8(U: TXDynamicUniform);                               { s4d: upload one value }
    procedure Sub_008594F0_Value;                                              { the value upload of 0x859264/0x8594F0 }
    procedure Sub_008594F0(var rci: TRenderContextInfo);                       { upload the own value }
    procedure Sub_00859640(Node: TOSWParserStruct);                            { load from node }
  end;

  TXCustomShaderLibrary = class(TObject)
  private
    FItems: TPersistentObjectList;               { 04 }
  public
    constructor Create;                                                        { 0x85A798 }
    destructor Destroy; override;                                              { 0x85A7D4 }
    function Sub_0085A834(I: Integer): TXCustomShader;                         { GetItem }
    procedure Sub_0085A808;                                                    { rebuild every shader }
    procedure Sub_0085A858;                                                    { Clean }
    function Sub_0085A864: Integer;                                            { Count }
    procedure Sub_0085A86C(Node: TOSWParserStruct);                            { load from node }
  end;

  TXLightShader = class(TOSWShader)
  public
    FHFCustomShader20: TXCustomShader;           { 48 }
    FDefCustomShader20: TXCustomShader;          { 4C }
    FNoneCustomShader20: TXCustomShader;         { 50 }
    FGrassCustomShader20: TXCustomShader;        { 54 }
    FDecalCustomShader20: TXCustomShader;        { 58 }
    FDecalCubeMapCustomShader20: TXCustomShader; { 5C }
    FCustomShaderLib20: TXCustomShaderLibrary;   { 60 }
    FHFCustomShader30: TXCustomShader;           { 64 }
    FDefCustomShader30: TXCustomShader;          { 68 }
    FNoneCustomShader30: TXCustomShader;         { 6C }
    FGrassCustomShader30: TXCustomShader;        { 70 }
    FDecalCustomShader30: TXCustomShader;        { 74 }
    FDecalCubeMapCustomShader30: TXCustomShader; { 78 }
    FCustomShaderLib30: TXCustomShaderLibrary;   { 7C }
    FShaderLevel: TXShaderType;                  { 80 }
    FShaderTarget: TXShaderTarget;               { 81 }
    FShaderID: Integer;                          { 84 }
    FFileName: AnsiString;                       { 88 }
    F8C: Boolean;                                { 8C }
    FDirectShaderApplied: TXCustomShader;        { 90 }
    F94: TXShaderTarget;                         { 94 applied shader target }
    FUnknown98: Integer;                         { 98 applied shader id }
    F9C: Integer;                                { 9C }
    FUnknownA0: array[0..7] of Integer;          { A0..BF }
    FCondition: TXCustomShaderEnv;               { C0 }
    constructor Create(AOwner: TComponent); override;                          { 0x85A8CC }
    destructor Destroy; override;                                              { 0x85AA44 }
    function GetGLSLSupport: Boolean;                                          { 0x85AAE4 }
    procedure SetShaderLevel(Value: TXShaderType);                             { 0x85AB08 }
    procedure Sub_0085AB7C(Value: TXShaderTarget);                             { 0x85AB7C SetShaderTarget (property writer) }
    procedure SetShaderTarget(Value: TXShaderTarget); overload; inline;
    procedure SetShaderTarget(Value: Byte); overload; inline;                  { callers pass the ordinal }
    function GetAppliedShader: TXCustomShader;                                 { 0x85ABF8 }
    function GetCurrentShader: TXCustomShader;                                 { 0x85AC30 }
    procedure DoApply(var rci: TRenderContextInfo; Sender: TObject); override; { 15: 0x85AE2C }
    function DoUnApply(var rci: TRenderContextInfo): Boolean; override;        { 16: 0x85AF08 }
    function IsEqual(Shader: TOSWShader): Boolean; override;                   { 18: 0x85ADC0 }
    procedure PushUniform; override;                                           { 19: 0x85ADE4 }
    procedure PopUniform; override;                                            { 20: 0x85AE08 }
    procedure SetGLState(State: TOSWState); override;                          { 21: 0x85B648 }
    procedure UnSetGLState(State: TOSWState); override;                        { 22: 0x85B748 }
    procedure MappingModeChanged(Mode: Integer); override;                     { 23: 0x85B844 }
    function Sub_VMT60(const Name: AnsiString): Integer; override;             { 24: 0x85B88C }
    function Sub_VMT64(const Name: AnsiString): Integer; override;             { 25: 0x85B8AC }
    function Sub_0085AF74(Index: Integer): TXCustomShader;                     { 0x85AF74 shader by script index }
    function Sub_0085AF28: TXCustomShaderLibrary;                              { s4d: library of the shader level }
    function Sub_0085AF44(Index: Integer): Boolean;                            { s4d: script index valid }
    procedure Sub_0085B184(Index: Integer);                                    { 0x85B184 select shader by script index }
    procedure Sub_0085AD44;                                                    { initialise every shader once }
    function Sub_0085B214(Index: Integer; Level: TXShaderType): TXCustomShader; { shader by index and level }
    procedure Sub_0085B2F0(const FileName: AnsiString);                        { load the shader file }
    procedure Sub_0085B350(Stream: TStream);                                   { load the shader description }
    procedure Sub_0085B8CC(A: Integer; B, C, D, E, F: Byte);                   { post-process values }
    { XDScriptGameObject reaches the dynamic uniform accessors through a TXLightShader cast }
    procedure Sub_00858DC0(const Value: TAffineVector);
    function Sub_00858DF0: TAffineVector;
    property F30: Boolean read FEnabled;            { TOSWShader.FEnabled, name used by callers }
    property F80: TXShaderType read FShaderLevel;
    property F90: TXCustomShader read FDirectShaderApplied;
  published
    property ShaderLevel: TXShaderType read FShaderLevel write SetShaderLevel;
    property ShaderTarget: TXShaderTarget read FShaderTarget write Sub_0085AB7C;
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
    property FileName: AnsiString read FFileName;
  end;

const
  { native constant tables 0x8FAC80 / 0x8FAC8C }
  cTXShaderTypeNames: array[0..2] of AnsiString = ('stNone', 'stSM20', 'stSM30');
  cTXShaderUniformTypeNames: array[0..5] of AnsiString = ('sut1i', 'sut1f', 'sut2f', 'sut3f', 'sut4f', 'sutMat4f');

function Sub_00858A24(V: TXShaderType): AnsiString;
function Sub_00858A40(S: AnsiString): TXShaderType;
function Sub_00858A98(S: AnsiString): Integer;

{ unit-level forms used by XDScriptGameObject / XDecal (Self passed explicitly) }
procedure Sub_00858DB0(U: Pointer; Value: Single);
procedure Sub_00858DD4(U: Pointer; const Value: TVector);
function Sub_00858DE4(U: Pointer): Single;
function Sub_00858E04(U: Pointer): TVector;
function Sub_008590E0(U: TObject; I: Integer): Pointer;
function Sub_00859110(U: TObject): Integer;
procedure Sub_0085A714(Shader: TXCustomShader; var rci: TRenderContextInfo; Obj: TObject);

var
  { 0x8FAC28: uniform names of the shader registers, overridable by the 'Register' node of the shader file }
  vXShaderRegisterNames: array[0..10] of AnsiString = ('shadowColor', 'eyePos', 'cameraMVM', 'fogMode', 'shadowed',
    'vertexColor', 'texShadow', 'newTime', 'texGen', 'shadowSize', 'postProc');

const
  { 0x8FAC54: keys of the 'Register' node }
  cXShaderRegisterKeys: array[0..10] of AnsiString = ('srShadowColor', 'srEyePos', 'srCameraMVM', 'srFogMode',
    'srShadowed', 'srVertexColor', 'srTexShadow', 'srNewTime', 'srTexGen', 'srShadowSize', 'srPostProc');

implementation

uses
  OSWOpenGL, OC3Random, OSWScene, OSWApplicationFileIO, OSWUtils, ValueReader, debug;

{ 0x858A24 }
function Sub_00858A24(V: TXShaderType): AnsiString;
begin
  Result := cTXShaderTypeNames[Ord(V)];
end;

{ 0x858A40 }
function Sub_00858A40(S: AnsiString): TXShaderType;
begin
  Result := TXShaderType(Sub_00895358(cTXShaderTypeNames, S, 0));
end;

{ 0x858A98 }
function Sub_00858A98(S: AnsiString): Integer;
begin
  Result := Sub_00895358(cTXShaderUniformTypeNames, S, 0);
end;

{ TXDynamicUniform }

{ 0x858AF0 }
constructor TXDynamicUniform.Create;
begin
  inherited Create;
  FIndex := 0;
  FValue := EmptyHmgMatrix;
end;

{ 0x858B2C }
procedure TXDynamicUniform.Sub_00858B2C(Source: TXDynamicUniform);
begin
  FIndex := Source.FIndex;
  FValue := Source.FValue;
end;

{ 0x858B44 }
procedure TXDynamicUniform.Sub_00858B44(Stream: TStream);
begin
  if Stream = nil then Exit;
  Stream.Write(FIndex, 4);
  Stream.Write(FValue, 64);
end;

{ 0x858B74 }
procedure TXDynamicUniform.Sub_00858B74(Stream: TStream);
begin
  if Stream = nil then Exit;
  Stream.Read(FIndex, 4);
  Stream.Read(FValue, 64);
end;

{ 0x858BA4 }
procedure TXDynamicUniform.Sub_00858BA4(Node: TOSWParserStruct);
begin
  if Node <> nil then
  begin
    FIndex := Node.Sub_00896A8C('UIndex', 0);
    FValue[0] := Node.Sub_00896CD4('UValue.0', @NullHmgVector, 4);
    FValue[1] := Node.Sub_00896CD4('UValue.1', @NullHmgVector, 4);
    FValue[2] := Node.Sub_00896CD4('UValue.2', @NullHmgVector, 4);
    FValue[3] := Node.Sub_00896CD4('UValue.3', @NullHmgVector, 4);
  end;
end;

{ 0x858CC4 }
procedure TXDynamicUniform.Sub_00858CC4(Node: TOSWParserStruct);
begin
  if Node = nil then Exit;
  Node.Sub_008970B0('UIndex', FIndex);
  Node.Sub_008972DC('UValue.0', FValue[0], 4);
  Node.Sub_008972DC('UValue.1', FValue[1], 4);
  Node.Sub_008972DC('UValue.2', FValue[2], 4);
  Node.Sub_008972DC('UValue.3', FValue[3], 4);
end;

{ 0x858D84: row-major, Random (Extended) stored as Single }
procedure TXDynamicUniform.Sub_00858D84;
var
  I, J: Integer;
begin
  for I := 0 to 3 do
    for J := 0 to 3 do
      FValue[I][J] := Random;
end;

{ TXDynamicUniforms }

{ 0x858E14 }
constructor TXDynamicUniforms.Create;
begin
  inherited Create;
  FItems := TPersistentObjectList.Create;
  FOwner := nil;
end;

{ 0x858E54 }
destructor TXDynamicUniforms.Destroy;
begin
  Sub_008590D4;
  FItems.Free;
  inherited Destroy;
end;

{ 0x858E88 }
procedure TXDynamicUniforms.Sub_00858E88(Source: TXDynamicUniforms);
var
  N, I: Integer;
begin
  if Source = nil then Exit;
  Sub_008590D4;
  N := Source.Sub_00859110;
  for I := 0 to N - 1 do
    Sub_008590EC.Sub_00858B2C(Source.Sub_008590E0(I));
end;

{ 0x858ECC }
procedure TXDynamicUniforms.Sub_00858ECC(Source: TXDynamicUniforms);
var
  I: Integer;
begin
  if Source <> nil then
    for I := 0 to Source.Sub_00859110 - 1 do
      if (I < Sub_00859110) and (Sub_008590E0(I).FIndex = Source.Sub_008590E0(I).FIndex) then
        Sub_008590E0(I).FValue := Source.Sub_008590E0(I).FValue;
end;

{ 0x858F40 }
function TXDynamicUniforms.Sub_00858F40(Other: TXDynamicUniforms): Boolean;
var
  I: Integer;
begin
  Result := (Other <> nil) and (Other.Sub_00859110 = Sub_00859110);
  if Result then
    for I := 0 to Sub_00859110 - 1 do
      if Sub_008590E0(I).FIndex <> Other.Sub_008590E0(I).FIndex then
      begin
        Result := False;
        Break;
      end;
end;

{ 0x858FB0 }
procedure TXDynamicUniforms.Sub_00858FB0(Stream: TStream);
var
  N, I: Integer;
begin
  if Stream = nil then Exit;
  N := FItems.Count;
  Stream.Write(N, 4);
  for I := 0 to N - 1 do
    Sub_008590E0(I).Sub_00858B44(Stream);
end;

{ 0x859004 }
procedure TXDynamicUniforms.Sub_00859004(Stream: TStream);
var
  N, I: Integer;
begin
  Sub_008590D4;
  if Stream <> nil then
  begin
    Stream.Read(N, 4);
    for I := 0 to N - 1 do
      Sub_008590EC.Sub_00858B74(Stream);
  end;
end;

{ 0x859044 }
procedure TXDynamicUniforms.Sub_00859044(Node: TOSWParserStruct);
var
  N, I: Integer;
begin
  Sub_008590D4;
  if Node = nil then Exit;
  N := Node.Sub_008959B0;
  for I := 0 to N - 1 do
    Sub_008590EC.Sub_00858BA4(Node.Sub_00895D5C(I));
end;

{ 0x859088 }
procedure TXDynamicUniforms.Sub_00859088(Node: TOSWParserStruct);
var
  I: Integer;
begin
  if Node = nil then Exit;
  for I := 0 to FItems.Count - 1 do
    Sub_008590E0(I).Sub_00858CC4(Node.Sub_00895430('*'));
end;

{ 0x8590D4: virtual slot $4C of the list = Clean }
procedure TXDynamicUniforms.Sub_008590D4;
begin
  FItems.Clean;
end;

{ 0x8590E0 }
function TXDynamicUniforms.Sub_008590E0(I: Integer): TXDynamicUniform;
begin
  Result := TXDynamicUniform(FItems.List^[I]);
end;

{ 0x8590EC }
function TXDynamicUniforms.Sub_008590EC: TXDynamicUniform;
begin
  Result := TXDynamicUniform.Create;
  FItems.Sub_0089DD90(Result);
end;

{ 0x859110 }
function TXDynamicUniforms.Sub_00859110: Integer;
begin
  Result := FItems.Count;
end;

{ 0x859118 }
function TXDynamicUniforms.Sub_00859118(AIndex: Integer): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to FItems.Count - 1 do
    if TXDynamicUniform(FItems.List^[I]).FIndex = AIndex then
    begin
      Result := I;
      Break;
    end;
end;

{ 0x859148 }
function TXDynamicUniforms.Sub_00859148(AIndex: Integer): TXDynamicUniform;
var
  I: Integer;
begin
  I := Sub_00859118(AIndex);
  if (I >= 0) and (I < FItems.Count) then
    Result := TXDynamicUniform(FItems.List^[I])
  else
    Result := nil;
end;

{ TXCustomShaderEnv }

procedure TXCustomShaderEnv.SetFlag66(Value: Boolean);
begin
  PByte(PAnsiChar(@FUnknown14[0]) + ($66 - $14))^ := Ord(Value);
end;

function TXCustomShaderEnv.GetFlag66: Boolean;
begin
  Result := PByte(PAnsiChar(@FUnknown14[0]) + ($66 - $14))^ <> 0;
end;

{ TXCustomShader }

{ 0x859958 }
constructor TXCustomShader.Create;
begin
  inherited Create;
  FProgram := TOSWProgramHandle.Create;
  FVertexProgram := '';
  FFragmentProgram := '';
  FFlags := 0;
  FUniforms := TPersistentObjectList.Create;
  FIntegers := TIntegerList.Create;
  F1C := False;
  F1D := False;
  F31 := False;
  F28 := False;
  F29 := False;
  F2C := 0;
  F30 := False;
  FLocations[0] := -1;
  FLocations[1] := -1;
  FLocations[2] := -1;
  FLocations[3] := -1;
  FLocations[4] := -1;
  FLocations[5] := -1;
  FLocations[6] := -1;
  FLocations[7] := -1;
  FLocations[8] := -1;
  FLocations[9] := -1;
  FLocations[10] := -1;
end;

{ TXShaderUniform }

{ 0x8591D0 (the destructor 0x85923C only calls the inherited one) }
constructor TXShaderUniform.Create(AShader: TXCustomShader);
begin
  inherited Create;
  FShader := AShader;
  FUniformType := sut4f;
  FName := '';
  FValue := EmptyHmgMatrix;
  F50 := True;
  F51 := False;
  F59 := True;
  FLocation := -1;
  F5A := False;
  F58 := False;
end;

{ 0x859170 }
function TXShaderUniform.Sub_00859170: Integer;
begin
  if (FName <> '') and (FLocation < 0) then
  begin
    FLocation := FShader.FProgram.Sub_004C0F3C(FName);
    if FLocation < 0 then
      FName := '';
  end;
  Result := FLocation;
end;

{ 0x8591A8 }
procedure TXShaderUniform.Sub_008591A8(const Value: AnsiString);
begin
  if Value <> FName then
  begin
    FName := Value;
    FLocation := -1;
  end;
end;

{ TXCustomShaderLibrary }

{ 0x85A798 }
constructor TXCustomShaderLibrary.Create;
begin
  inherited Create;
  FItems := TPersistentObjectList.Create;
end;

{ 0x85A7D4 }
destructor TXCustomShaderLibrary.Destroy;
begin
  Sub_0085A858;
  FItems.Free;
  inherited Destroy;
end;

{ 0x85A834 }
function TXCustomShaderLibrary.Sub_0085A834(I: Integer): TXCustomShader;
begin
  if (I >= 0) and (I < FItems.Count) then
    Result := TXCustomShader(FItems.Sub_0089DF30(I))
  else
    Result := nil;
end;

{ 0x85A858: virtual slot $4C of the list = Clean (0x89E1A0) }
procedure TXCustomShaderLibrary.Sub_0085A858;
begin
  FItems.Clean;
end;

{ 0x85A864 }
function TXCustomShaderLibrary.Sub_0085A864: Integer;
begin
  Result := FItems.Count;
end;

{ TXLightShader }

{ 0x85A8CC }
constructor TXLightShader.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FCondition := TXCustomShaderEnv.Create;
  FCondition.F70 := 0;
  FCondition.FFlag66 := True;
  FCondition.F78 := $400;
  FCondition.FColor := clrWhite;
  FHFCustomShader20 := TXCustomShader.Create;
  FDefCustomShader20 := TXCustomShader.Create;
  FNoneCustomShader20 := TXCustomShader.Create;
  FGrassCustomShader20 := TXCustomShader.Create;
  FDecalCustomShader20 := TXCustomShader.Create;
  FDecalCubeMapCustomShader20 := TXCustomShader.Create;
  FCustomShaderLib20 := TXCustomShaderLibrary.Create;
  FHFCustomShader30 := TXCustomShader.Create;
  FDefCustomShader30 := TXCustomShader.Create;
  FNoneCustomShader30 := TXCustomShader.Create;
  FGrassCustomShader30 := TXCustomShader.Create;
  FDecalCustomShader30 := TXCustomShader.Create;
  FDecalCubeMapCustomShader30 := TXCustomShader.Create;
  FCustomShaderLib30 := TXCustomShaderLibrary.Create;
  SetShaderLevel(stNone);
  FShaderTarget := stDef;
  FShaderID := 0;
  FFileName := '';
  F8C := False;
  F9C := 0;
end;

{ 0x85AA44 }
destructor TXLightShader.Destroy;
begin
  FHFCustomShader20.Free;
  FDefCustomShader20.Free;
  FNoneCustomShader20.Free;
  FGrassCustomShader20.Free;
  FDecalCustomShader20.Free;
  FDecalCubeMapCustomShader20.Free;
  FCustomShaderLib20.Free;
  FHFCustomShader30.Free;
  FDefCustomShader30.Free;
  FNoneCustomShader30.Free;
  FGrassCustomShader30.Free;
  FDecalCustomShader30.Free;
  FDecalCubeMapCustomShader30.Free;
  FCustomShaderLib30.Free;
  FCondition.Free;
  inherited Destroy;
end;

{ 0x85AAE4: native flags 0x901B49 / 0x901B27 / 0x901B6C }
{ 0x85AE2C (native VMT 0x858348 slot 15) }
procedure TXLightShader.DoApply(var rci: TRenderContextInfo; Sender: TObject);
var
  M: TMatrix;
  R: TXCustomShader;
begin
  if not F8C then
    Sub_0085AD44;
  M := rci.modelViewMatrix^;
  Sub_004A4C3C(M);
  FCondition.F14^ := NullHmgVector;
  FCondition.F24^ := M;
  FCondition.F64 := stFog in rci.GLStates.States;
  if rci.buffer <> nil then
    FCondition.F65 := Ord(TOSWSceneBuffer(rci.buffer).FogEnvironment.FogMode);
  FCondition.F68 := 0;
  FCondition.F6C := 3;
  FCondition.F74 := rci.GLStates.TextureMappingMode;
  R := GetCurrentShader;
  if R <> nil then
  begin
    R.Sub_0085A160(rci, FCondition);
    FDirectShaderApplied := R;
    F94 := FShaderTarget;
    FUnknown98 := FShaderID;
  end;
end;

{ 0x85AF08: Result is always False. }
function TXLightShader.DoUnApply(var rci: TRenderContextInfo): Boolean;
begin
  if FDirectShaderApplied <> nil then
    FDirectShaderApplied.Sub_0085A228(rci);
  FDirectShaderApplied := nil;
  Result := False;
end;

{ 0x85ADC0 }
function TXLightShader.IsEqual(Shader: TOSWShader): Boolean;
begin
  Result := (Shader = Self) and (GetCurrentShader = FDirectShaderApplied);
end;

{ 0x85ADE4: stack of up to 8 shader ids (+9C count, +A0.. items) }
procedure TXLightShader.PushUniform;
begin
  if F9C < 8 then
  begin
    Inc(F9C);
    FUnknownA0[F9C - 1] := FUnknown98;
  end;
end;

{ 0x85AE08 }
procedure TXLightShader.PopUniform;
begin
  if F9C > 0 then
  begin
    Sub_0085B184(FUnknownA0[F9C - 1]);
    Dec(F9C);
  end;
end;

{ 0x85B88C }
function TXLightShader.Sub_VMT60(const Name: AnsiString): Integer;
var
  S: TXCustomShader;
begin
  S := GetAppliedShader;
  if S <> nil then
    Result := S.FProgram.Sub_004C0F1C(Name)
  else
    Result := -1;
end;

{ 0x85B8AC }
function TXLightShader.Sub_VMT64(const Name: AnsiString): Integer;
var
  S: TXCustomShader;
begin
  S := GetAppliedShader;
  if S <> nil then
    Result := S.FProgram.Sub_004C0F3C(Name)
  else
    Result := -1;
end;

{ 0x85AF74: Index >= 0 is a library shader; the negative indices name the built-in shaders. }
function TXLightShader.Sub_0085AF74(Index: Integer): TXCustomShader;
begin
  if Ord(FShaderLevel) = 1 then
  begin
    if (Index >= 0) and (Index < FCustomShaderLib20.Sub_0085A864) then
      Result := FCustomShaderLib20.Sub_0085A834(Index)
    else if Index = -1 then Result := FDefCustomShader20
    else if Index = -7 then Result := FNoneCustomShader20
    else if Index = -3 then Result := FHFCustomShader20
    else if Index = -4 then Result := FGrassCustomShader20
    else if Index = -5 then Result := FDecalCustomShader20
    else if Index = -6 then Result := FDecalCubeMapCustomShader20
    else Result := nil;
  end
  else if Ord(FShaderLevel) = 2 then
  begin
    if (Index >= 0) and (Index < FCustomShaderLib30.Sub_0085A864) then
      Result := FCustomShaderLib30.Sub_0085A834(Index)
    else if Index = -1 then Result := FDefCustomShader30
    else if Index = -7 then Result := FNoneCustomShader30
    else if Index = -3 then Result := FHFCustomShader30
    else if Index = -4 then Result := FGrassCustomShader30
    else if Index = -5 then Result := FDecalCustomShader30
    else if Index = -6 then Result := FDecalCubeMapCustomShader30
    else Result := nil;
  end
  else
    Result := nil;
end;

{ 0x85B184 (nested 0x85B054 for the negative indices): fields are written directly, no setter; -2 clears the
  shader level byte (+80), as in the game. }
procedure TXLightShader.Sub_0085B184(Index: Integer);

  procedure Builtin;                                                         { 0x85B054 }
  begin
    case Index of
      -1: begin FShaderTarget := TXShaderTarget(1); FShaderID := Index; end;
      -7: begin FShaderTarget := TXShaderTarget(2); FShaderID := Index; end;
      -3: begin FShaderTarget := TXShaderTarget(0); FShaderID := Index; end;
      -4: begin FShaderTarget := TXShaderTarget(3); FShaderID := Index; end;
      -5: begin FShaderTarget := TXShaderTarget(4); FShaderID := Index; end;
      -6: begin FShaderTarget := TXShaderTarget(5); FShaderID := Index; end;
      -2: begin FShaderLevel := TXShaderType(0); FShaderID := Index; end;
    end;
  end;

var
  Lib: TXCustomShaderLibrary;
begin
  if Ord(FShaderLevel) = 1 then Lib := FCustomShaderLib20
  else if Ord(FShaderLevel) = 2 then Lib := FCustomShaderLib30
  else Exit;
  if (Index >= 0) and (Lib.Sub_0085A864 > Index) then
  begin
    FShaderTarget := TXShaderTarget(6);
    FShaderID := Index;
  end
  else
    Builtin;
end;

function TXLightShader.GetGLSLSupport: Boolean;
begin
  if (not GL_ARB_shader_objects) or (not GL_ARB_fragment_shader) or (not GL_ARB_vertex_shader) then
  begin
    Result := False;
    Exit;
  end;
  Result := True;
end;

{ 0x85AB08 }
procedure TXLightShader.SetShaderLevel(Value: TXShaderType);
begin
  if GetAppliedShader <> nil then
  begin
    if GetAppliedShader.F1D then
      GetAppliedShader.FProgram.Sub_004C0F6C;
    GetAppliedShader.F31 := False;
  end;
  FShaderLevel := Value;
  if (FShaderLevel = stNone) and FEnabled then
    dep_004EB804(False)
  else if (FShaderLevel <> stNone) and not FEnabled then
    dep_004EB804(True);
end;

{ 0x85AB7C }
procedure TXLightShader.Sub_0085AB7C(Value: TXShaderTarget);
begin
  FShaderTarget := Value;
  if FShaderTarget <> stCustom then
    case FShaderTarget of
      stHF: FShaderID := -3;
      stDef: FShaderID := -1;
      stNon: FShaderID := -7;
      stGrass: FShaderID := -4;
      stDecal: FShaderID := -5;
      stDecalCubeMap: FShaderID := -6;
    end;
end;

procedure TXLightShader.SetShaderTarget(Value: TXShaderTarget);
begin
  Sub_0085AB7C(Value);
end;

procedure TXLightShader.SetShaderTarget(Value: Byte);
begin
  Sub_0085AB7C(TXShaderTarget(Value));
end;

{ 0x85ABF8 }
function TXLightShader.GetAppliedShader: TXCustomShader;
begin
  if GetGLSLSupport and FEnabled and (FDirectShaderApplied <> nil) and FDirectShaderApplied.F31 then
  begin
    Result := FDirectShaderApplied;
    Exit;
  end;
  Result := nil;
end;

{ 0x85AC30 }
function TXLightShader.GetCurrentShader: TXCustomShader;
begin
  Result := nil;
  if FShaderLevel = stSM20 then
  begin
    case FShaderTarget of
      stHF: Result := FHFCustomShader20;
      stDef: Result := FDefCustomShader20;
      stNon: Result := FNoneCustomShader20;
      stGrass: Result := FGrassCustomShader20;
      stDecal: Result := FDecalCustomShader20;
      stDecalCubeMap: Result := FDecalCubeMapCustomShader20;
      stCustom:
        if (FShaderID >= 0) and (FShaderID < FCustomShaderLib20.Sub_0085A864) then
          Result := FCustomShaderLib20.Sub_0085A834(FShaderID)
        else
          Result := nil;
    end;
  end
  else if FShaderLevel = stSM30 then
  begin
    case FShaderTarget of
      stHF: Result := FHFCustomShader30;
      stDef: Result := FDefCustomShader30;
      stNon: Result := FNoneCustomShader30;
      stGrass: Result := FGrassCustomShader30;
      stDecal: Result := FDecalCustomShader30;
      stDecalCubeMap: Result := FDecalCubeMapCustomShader30;
      stCustom:
        if (FShaderID >= 0) and (FShaderID < FCustomShaderLib30.Sub_0085A864) then
          Result := FCustomShaderLib30.Sub_0085A834(FShaderID)
        else
          Result := nil;
    end;
  end;
end;

{ s4d: routines added for XWaterShader (from the game binary). }

{ 0x8593C8: upload the value of a dynamic uniform by its type }
procedure TXShaderUniform.Sub_008593C8(U: TXDynamicUniform);
var
  T: TTexPoint;
  V2: TOSWUniformVector2;
begin
  case Ord(FUniformType) of
    0: if Sub_00859170 >= 0 then
         FShader.FProgram.Sub_004C1094(FLocation, Sub_004A6A5C(U.FValue[0][0]));
    1: if Sub_00859170 >= 0 then
         FShader.FProgram.Sub_004C1080(FLocation, U.FValue[0][0]);
    2: if Sub_00859170 >= 0 then
       begin
         T := Sub_004A211C(U.FValue[0][0], U.FValue[0][1]);
         V2[0] := T.S;
         V2[1] := T.T;
         FShader.FProgram.Sub_004C10A0(FLocation, V2);
       end;
    3: if Sub_00859170 >= 0 then
         FShader.FProgram.Sub_004C10B0(FLocation, Sub_004A2144(U.FValue[0][0], U.FValue[0][1], U.FValue[0][2]));
    4: if Sub_00859170 >= 0 then
         FShader.FProgram.Sub_004C10C4(FLocation, U.FValue[0]);
    5: if Sub_00859170 >= 0 then
         FShader.FProgram.Sub_004C10DC(FLocation, U.FValue);
  end;
end;

{ 0x85A694: for every dynamic uniform the shader uniform with its index takes the value; uniforms flagged +58 take
  the absolute matrix of the object in Uniforms +8 first. }
procedure TXCustomShader.Sub_0085A694(Uniforms: TXDynamicUniforms);
var
  I, N: Integer;
  U: TXDynamicUniform;
  SU: TXShaderUniform;
begin
  N := Uniforms.FItems.FCount;
  for I := 0 to N - 1 do
  begin
    U := TXDynamicUniform(Uniforms.FItems.FList^[I]);
    SU := TXShaderUniform(FUniforms.FList^[U.FIndex]);
    if not SU.F50 then
    begin
      if SU.F58 then
        U.FValue := TOSWBaseSceneObject(Uniforms.FOwner).Sub_004CA134;
      SU.Sub_008593C8(U);
    end;
  end;
end;

{ 0x85AF28 }
function TXLightShader.Sub_0085AF28: TXCustomShaderLibrary;
begin
  if Ord(FShaderLevel) = 1 then
    Result := FCustomShaderLib20
  else if Ord(FShaderLevel) = 2 then
    Result := FCustomShaderLib30
  else
    Result := nil;
end;

{ 0x85AF44: library index in range, or one of the built-in indices -7..-1 }
function TXLightShader.Sub_0085AF44(Index: Integer): Boolean;
begin
  if (Index >= 0) and (Index < Sub_0085AF28.Sub_0085A864) then
    Result := True
  else if Index < -7 then
    Result := False
  else
    Result := Index < 0;
end;


{ t7: the rest of the unit, translated from the decomp/ recovery and checked against the game binary. }

{ TXDynamicUniform accessors 0x858DB0..0x858E04 (value row 0 at +8) }

procedure TXDynamicUniform.Sub_00858DB0(Value: Single);
begin
  FValue[0][0] := Value;
end;

procedure TXDynamicUniform.Sub_00858DC0(const Value: TAffineVector);
begin
  FValue[0][0] := Value[0];
  FValue[0][1] := Value[1];
  FValue[0][2] := Value[2];
end;

procedure TXDynamicUniform.Sub_00858DD4(const Value: TVector);
begin
  FValue[0] := Value;
end;

function TXDynamicUniform.Sub_00858DE4: Single;
begin
  Result := FValue[0][0];
end;

function TXDynamicUniform.Sub_00858DF0: TAffineVector;
begin
  Result[0] := FValue[0][0];
  Result[1] := FValue[0][1];
  Result[2] := FValue[0][2];
end;

function TXDynamicUniform.Sub_00858E04: TVector;
begin
  Result := FValue[0];
end;

procedure Sub_00858DB0(U: Pointer; Value: Single);
begin
  TXDynamicUniform(U).Sub_00858DB0(Value);
end;

procedure Sub_00858DD4(U: Pointer; const Value: TVector);
begin
  TXDynamicUniform(U).Sub_00858DD4(Value);
end;

function Sub_00858DE4(U: Pointer): Single;
begin
  Result := TXDynamicUniform(U).Sub_00858DE4;
end;

function Sub_00858E04(U: Pointer): TVector;
begin
  Result := TXDynamicUniform(U).Sub_00858E04;
end;

function Sub_008590E0(U: TObject; I: Integer): Pointer;
begin
  Result := TXDynamicUniforms(U).Sub_008590E0(I);
end;

function Sub_00859110(U: TObject): Integer;
begin
  Result := TXDynamicUniforms(U).Sub_00859110;
end;

procedure Sub_0085A714(Shader: TXCustomShader; var rci: TRenderContextInfo; Obj: TObject);
begin
  Shader.Sub_0085A714(rci, Obj);
end;

{ the caller holds a TXDynamicUniform typed as TXLightShader: Self is the dynamic uniform }
procedure TXLightShader.Sub_00858DC0(const Value: TAffineVector);
begin
  TXDynamicUniform(Pointer(Self)).Sub_00858DC0(Value);
end;

function TXLightShader.Sub_00858DF0: TAffineVector;
begin
  Result := TXDynamicUniform(Pointer(Self)).Sub_00858DF0;
end;

{ TXCustomShaderEnv typed views of the FUnknown14 block }

function TXCustomShaderEnv.GetF14: PVector;
begin
  Result := PVector(@FUnknown14[0]);
end;

function TXCustomShaderEnv.GetF24: PMatrix;
begin
  Result := PMatrix(@FUnknown14[4]);
end;

function TXCustomShaderEnv.GetF64: Boolean;
begin
  Result := PByte(PAnsiChar(@FUnknown14[0]) + ($64 - $14))^ <> 0;
end;

procedure TXCustomShaderEnv.SetF64(Value: Boolean);
begin
  PByte(PAnsiChar(@FUnknown14[0]) + ($64 - $14))^ := Ord(Value);
end;

function TXCustomShaderEnv.GetF65: Byte;
begin
  Result := PByte(PAnsiChar(@FUnknown14[0]) + ($65 - $14))^;
end;

procedure TXCustomShaderEnv.SetF65(Value: Byte);
begin
  PByte(PAnsiChar(@FUnknown14[0]) + ($65 - $14))^ := Value;
end;

{ TXShaderUniform }

{ 0x859264: uploads the own value when bindOnStart (+59) is set }
procedure TXShaderUniform.Sub_00859264(var rci: TRenderContextInfo);
begin
  if FShader = nil then Exit;
  if F59 then
    Sub_008594F0_Value;
  if F5A then
    rci.GLStates.F10C := Sub_00859170;
  if not F50 then
    rci.GLStates.Sub_0088FA48(3);
end;

{ the value upload shared by 0x859264 and 0x8594F0 }
procedure TXShaderUniform.Sub_008594F0_Value;
var
  T: TTexPoint;
  V2: TOSWUniformVector2;
begin
  case Ord(FUniformType) of
    0: if Sub_00859170 >= 0 then
         FShader.FProgram.Sub_004C1094(FLocation, Sub_004A6A5C(FValue[0][0]));
    1: if Sub_00859170 >= 0 then
         FShader.FProgram.Sub_004C1080(FLocation, FValue[0][0]);
    2: if Sub_00859170 >= 0 then
       begin
         T := Sub_004A211C(FValue[0][0], FValue[0][1]);
         V2[0] := T.S;
         V2[1] := T.T;
         FShader.FProgram.Sub_004C10A0(FLocation, V2);
       end;
    3: if Sub_00859170 >= 0 then
         FShader.FProgram.Sub_004C10B0(FLocation, Sub_004A2144(FValue[0][0], FValue[0][1], FValue[0][2]));
    4: if Sub_00859170 >= 0 then
         FShader.FProgram.Sub_004C10C4(FLocation, FValue[0]);
    5: if Sub_00859170 >= 0 then
         FShader.FProgram.Sub_004C10DC(FLocation, FValue);
  end;
end;

{ 0x8594F0 }
procedure TXShaderUniform.Sub_008594F0(var rci: TRenderContextInfo);
begin
  Sub_008594F0_Value;
  if F5A then
    rci.GLStates.F10C := Sub_00859170;
  if not F50 then
    rci.GLStates.Sub_0088FA48(3);
end;

{ 0x859640 }
procedure TXShaderUniform.Sub_00859640(Node: TOSWParserStruct);
begin
  if Node = nil then Exit;
  Sub_008591A8(Node.Sub_00896BAC('name', ''));
  FUniformType := TXShaderUniformType(Sub_00858A98(Node.Sub_00896BAC('type', '')));
  F50 := Node.Sub_008967B4('static', True);
  F51 := Node.Sub_008967B4('random', False);
  F59 := Node.Sub_008967B4('bindOnStart', True);
  F5A := Node.Sub_008967B4('boneMatrices', False);
  F58 := Node.Sub_008967B4('absMatrix', False);
  case Ord(FUniformType) of
    0: FValue[0][0] := Node.Sub_00896A8C('value', 0);
    1: FValue[0][0] := Node.Sub_00896B1C('value', 0);
    2, 3, 4: FValue[0] := Node.Sub_00896CD4('value', @NullHmgVector, 4);
    5:
      begin
        FValue[0] := Node.Sub_00896CD4('value.0', @NullHmgVector, 4);
        FValue[1] := Node.Sub_00896CD4('value.1', @NullHmgVector, 4);
        FValue[2] := Node.Sub_00896CD4('value.2', @NullHmgVector, 4);
        FValue[3] := Node.Sub_00896CD4('value.3', @NullHmgVector, 4);
      end;
  end;
end;

{ TXCustomShader }

{ 0x859A3C }
destructor TXCustomShader.Destroy;
begin
  FProgram.Free;
  Sub_00859D2C;
  FUniforms.Free;
  FIntegers.Free;
  inherited Destroy;
end;

{ 0x859A80 }
procedure TXCustomShader.Sub_00859A80(const Value: AnsiString);
begin
  FVertexProgram := Value;
  F1C := True;
end;

{ 0x859A98 }
procedure TXCustomShader.Sub_00859A98(const Value: AnsiString);
begin
  FFragmentProgram := Value;
  F1C := True;
end;

{ 0x859AB0: compile and link; a failed shader is logged; F1D (program usable) follows vIgnoreOpenGLErrors on
  failure. GL_MAX_VERTEX_UNIFORM_COMPONENTS ($8B4A) limits the bone matrix count. }
procedure TXCustomShader.Sub_00859AB0;
var
  Failed: Boolean;
  MaxComponents: Integer;
begin
  if F1D then Exit;
  Failed := False;
  F1C := False;
  FProgram.Sub_004C06C0;
  Sub_00848410(FVertexProgram);
  Sub_00848410(FFragmentProgram);
  try
    FProgram.Sub_004C0C9C(TOSWVertexShaderHandle, FVertexProgram, False);
  except
    Failed := True;
    Sub_008CECB0(FVertexFile + ' - ' + FProgram.Sub_004C093C);
  end;
  try
    if not Failed then
      FProgram.Sub_004C0C9C(TOSWFragmentShaderHandle, FFragmentProgram, False);
  except
    Failed := True;
    Sub_008CECB0(FFragmentFile + ' - ' + FProgram.Sub_004C093C);
  end;
  if Failed or not FProgram.Sub_004C0EB4 then
  begin
    F1D := vIgnoreOpenGLErrors;
    Sub_004B03B8;
  end
  else
    F1D := True;
  if not F1D then
    FProgram.Sub_004C0710;
  glGetIntegerv($8B4A, @MaxComponents);
  if F2C > MaxComponents div 16 + 8 then
    F2C := MaxComponents div 16;
end;

{ 0x859CA0 }
procedure TXCustomShader.Sub_00859CA0;
var
  I: Integer;
begin
  F1D := False;
  F31 := False;
  FProgram.Sub_004C0710;
  for I := 0 to FUniforms.FCount - 1 do
    TXShaderUniform(FUniforms.Sub_0089DF30(I)).FLocation := -1;
  for I := 0 to 10 do
    FLocations[I] := -1;
end;

{ 0x859D2C }
procedure TXCustomShader.Sub_00859D2C;
var
  I: Integer;
begin
  FVertexProgram := '';
  FFragmentProgram := '';
  FFlags := 0;
  for I := 0 to FUniforms.FCount - 1 do
    FUniforms.Sub_0089DF30(I).Free;
  FUniforms.Clear;
  F1C := True;
  F31 := False;
  F28 := False;
  F29 := False;
  F2C := 0;
  F30 := False;
  for I := 0 to 10 do
    FLocations[I] := -1;
end;

{ 0x859DE4 }
function TXCustomShader.Sub_00859DE4: TXShaderUniform;
begin
  Result := TXShaderUniform.Create(Self);
  FUniforms.Sub_0089DD90(Result);
end;

{ 0x859E08 }
function TXCustomShader.Sub_00859E08(const Name: AnsiString): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to FUniforms.FCount - 1 do
    if SameText(TXShaderUniform(FUniforms.Sub_0089DF30(I)).FName, Name) then
    begin
      Result := I;
      Break;
    end;
end;

{ 0x859E50 }
function TXCustomShader.Sub_00859E50(Index: Integer): TXShaderUniform;
begin
  if (Index >= 0) and (Index < FUniforms.FCount) then
    Result := TXShaderUniform(FUniforms.Sub_0089DF30(Index))
  else
    Result := nil;
end;

{ 0x859E74 }
function TXCustomShader.Sub_00859E74: Integer;
begin
  Result := FUniforms.FCount;
end;

{ 0x859E7C }
procedure TXCustomShader.Sub_00859E7C(Level: Integer);
var
  I: Integer;
begin
  for I := 0 to FIntegers.Count - 1 do
    if Level = FIntegers.Sub_004AA618(I) then Exit;
  FIntegers.Sub_004AA680(Level);
end;

{ 0x859EB4: FFlags bit N enables register N (vXShaderRegisterNames); bits 5/6 use the swapped locations +4C/+48 }
procedure TXCustomShader.Sub_00859EB4(var rci: TRenderContextInfo; Env: TXCustomShaderEnv);

  function Loc(Slot, Name: Integer): Integer;
  begin
    if FLocations[Slot] = -1 then
      FLocations[Slot] := FProgram.Sub_004C0F3C(vXShaderRegisterNames[Name]);
    Result := FLocations[Slot];
  end;

var
  I: Integer;
begin
  if FFlags and $001 <> 0 then
    if Loc(0, 0) >= 0 then FProgram.Sub_004C10C4(FLocations[0], Env.FColor);
  if FFlags and $002 <> 0 then
    if Loc(1, 1) >= 0 then FProgram.Sub_004C10C4(FLocations[1], Env.F14^);
  if FFlags and $004 <> 0 then
    if Loc(2, 2) >= 0 then FProgram.Sub_004C10DC(FLocations[2], Env.F24^);
  if FFlags and $008 <> 0 then
    if Loc(3, 3) >= 0 then
    begin
      if Env.F64 and (stFog in rci.GLStates.States) then
        FProgram.Sub_004C1094(FLocations[3], Env.F65 + 1)
      else
        FProgram.Sub_004C1094(FLocations[3], 0);
    end;
  if FFlags and $010 <> 0 then
    if Loc(4, 4) >= 0 then
    begin
      if Env.FFlag66 then
        FProgram.Sub_004C1094(FLocations[4], 1)
      else
        FProgram.Sub_004C1094(FLocations[4], 0);
    end;
  if FFlags and $040 <> 0 then
    if Loc(5, 6) >= 0 then FProgram.Sub_004C1094(FLocations[5], Env.F6C);
  if FFlags and $020 <> 0 then
    if Loc(6, 5) >= 0 then FProgram.Sub_004C1094(FLocations[6], Env.F68);
  if FFlags and $080 <> 0 then
    if Loc(7, 7) >= 0 then FProgram.Sub_004C1080(FLocations[7], Env.F70);
  if FFlags and $100 <> 0 then
    if Loc(8, 8) >= 0 then FProgram.Sub_004C1094(FLocations[8], Env.F74);
  if FFlags and $200 <> 0 then
    if Loc(9, 9) >= 0 then FProgram.Sub_004C1094(FLocations[9], Env.F78);
  if FFlags and $400 <> 0 then
    if Loc(10, 10) >= 0 then FProgram.Sub_004C0F78(FLocations[10], 6, @Env.F7C[0]);
  for I := 0 to FUniforms.FCount - 1 do
    TXShaderUniform(FUniforms.Sub_0089DF30(I)).Sub_00859264(rci);
end;

{ 0x85A144 }
procedure TXCustomShader.Sub_0085A144;
begin
  if F1C then
  begin
    Sub_00859CA0;
    Sub_00859AB0;
  end;
end;

{ 0x85A160 }
procedure TXCustomShader.Sub_0085A160(var rci: TRenderContextInfo; Env: TXCustomShaderEnv);
var
  I: Integer;
begin
  if F1C or (FProgram.Handle = 0) then
  begin
    Sub_00859CA0;
    Sub_00859AB0;
  end;
  if F1D then
  begin
    FProgram.Sub_004C0F5C;
    Sub_00859EB4(rci, Env);
    if F28 then rci.GLStates.Sub_0088FA48(0);
    if F29 then rci.GLStates.Sub_0088FA48(1);
    if FIntegers.Count > 0 then
    begin
      rci.GLStates.Sub_0088FA48(2);
      rci.GLStates.FTexUnits := [];
      for I := 0 to Sub_004A6D10(FIntegers.Count, 8) - 1 do
        rci.GLStates.Sub_0088FAA0(FIntegers.Sub_004AA618(I));
    end;
    F31 := True;
  end;
end;

{ 0x85A228 }
procedure TXCustomShader.Sub_0085A228(var rci: TRenderContextInfo);
begin
  if F1D then
    FProgram.Sub_004C0F6C;
  if F28 then rci.GLStates.Sub_0088FA74(0);
  if F29 then rci.GLStates.Sub_0088FA74(1);
  if FIntegers.Count > 0 then
  begin
    rci.GLStates.Sub_0088FA74(2);
    rci.GLStates.FTexUnits := [];
  end;
  rci.GLStates.Sub_0088FA74(3);
  rci.GLStates.F10C := -1;
  F31 := False;
end;

{ 0x85A2A0 }
procedure TXCustomShader.Sub_0085A2A0(Node: TOSWParserStruct);
var
  I: Integer;
  L: TOSWParserStruct;
begin
  if Node = nil then Exit;
  Sub_00859D2C;
  FVertexFile := Node.Sub_00896BAC('vertex', '');
  FFragmentFile := Node.Sub_00896BAC('fragment', '');
  F28 := Node.Sub_008967B4('tangentSpace', False);
  F29 := Node.Sub_008967B4('boneMatrices', False);
  F2C := Node.Sub_00896A8C('boneMatricesCount', 0);
  if Sub_004C3618(FVertexFile) then
    FVertexProgram := Sub_0089A764(FVertexFile);
  if Sub_004C3618(FFragmentFile) then
    FFragmentProgram := Sub_0089A764(FFragmentFile);
  for I := 0 to 10 do
    if Node.Sub_008967B4(vXShaderRegisterNames[I], False) then
      FFlags := FFlags or (1 shl I);
  F30 := Node.Sub_008967B4('decal', False);
  L := Node.Sub_008959F8('usedtexlevels');
  if L <> nil then
    for I := 0 to L.Sub_008959B0 - 1 do
      Sub_00859E7C(L.Sub_00895D5C(I).Sub_00895594);
  L := Node.Sub_008959F8('uniforms');
  if L <> nil then
    for I := 0 to L.Sub_008959B0 - 1 do
      Sub_00859DE4.Sub_00859640(L.Sub_00895D5C(I));
end;

{ 0x85A714 }
procedure TXCustomShader.Sub_0085A714(var rci: TRenderContextInfo; Obj: TObject);
var
  I: Integer;
  U: TXShaderUniform;
begin
  for I := 0 to FUniforms.FCount - 1 do
  begin
    U := TXShaderUniform(FUniforms.Sub_0089DF30(I));
    if not U.F50 then
    begin
      if U.F58 then
        U.FValue := TOSWBaseSceneObject(Obj).Sub_004CA134;
      U.Sub_008594F0(rci);
    end;
  end;
end;

{ TXCustomShaderLibrary }

{ 0x85A808 }
procedure TXCustomShaderLibrary.Sub_0085A808;
var
  I: Integer;
begin
  for I := 0 to FItems.FCount - 1 do
    TXCustomShader(FItems.Sub_0089DF30(I)).Sub_0085A144;
end;

{ 0x85A86C }
procedure TXCustomShaderLibrary.Sub_0085A86C(Node: TOSWParserStruct);
var
  N, I: Integer;
  S: TXCustomShader;
begin
  if Node = nil then Exit;
  Sub_0085A858;
  N := Node.Sub_008959B0;
  for I := 0 to N - 1 do
  begin
    S := TXCustomShader.Create;
    S.Sub_0085A2A0(Node.Sub_00895D5C(I));
    FItems.Sub_0089DD90(S);
  end;
end;

{ TXLightShader }

{ 0x85AD44 }
procedure TXLightShader.Sub_0085AD44;
begin
  FHFCustomShader20.Sub_0085A144;
  FDefCustomShader20.Sub_0085A144;
  FNoneCustomShader20.Sub_0085A144;
  FGrassCustomShader20.Sub_0085A144;
  FDecalCustomShader20.Sub_0085A144;
  FDecalCubeMapCustomShader20.Sub_0085A144;
  FCustomShaderLib20.Sub_0085A808;
  FHFCustomShader30.Sub_0085A144;
  FDefCustomShader30.Sub_0085A144;
  FNoneCustomShader30.Sub_0085A144;
  FGrassCustomShader30.Sub_0085A144;
  FDecalCustomShader30.Sub_0085A144;
  FDecalCubeMapCustomShader30.Sub_0085A144;
  FCustomShaderLib30.Sub_0085A808;
  F8C := True;
end;

{ 0x85B214 }
function TXLightShader.Sub_0085B214(Index: Integer; Level: TXShaderType): TXCustomShader;
begin
  if Ord(Level) = 1 then
  begin
    if (Index >= 0) and (Index < FCustomShaderLib20.Sub_0085A864) then
      Result := FCustomShaderLib20.Sub_0085A834(Index)
    else if Index = -1 then Result := FDefCustomShader20
    else if Index = -7 then Result := FNoneCustomShader20
    else if Index = -3 then Result := FHFCustomShader20
    else if Index = -4 then Result := FGrassCustomShader20
    else if Index = -5 then Result := FDecalCustomShader20
    else if Index = -6 then Result := FDecalCubeMapCustomShader20
    else Result := nil;
  end
  else if Ord(Level) = 2 then
  begin
    if (Index >= 0) and (Index < FCustomShaderLib30.Sub_0085A864) then
      Result := FCustomShaderLib30.Sub_0085A834(Index)
    else if Index = -1 then Result := FDefCustomShader30
    else if Index = -7 then Result := FNoneCustomShader30
    else if Index = -3 then Result := FHFCustomShader30
    else if Index = -4 then Result := FGrassCustomShader30
    else if Index = -5 then Result := FDecalCustomShader30
    else if Index = -6 then Result := FDecalCubeMapCustomShader30
    else Result := nil;
  end
  else
    Result := nil;
end;

{ 0x85B2F0 }
procedure TXLightShader.Sub_0085B2F0(const FileName: AnsiString);
var
  S: TStream;
begin
  S := Sub_004C32FC(FileName, 0, False);
  try
    FFileName := FileName;
    Sub_0085B350(S);
  finally
    S.Free;
  end;
end;

{ 0x85B350 }
procedure TXLightShader.Sub_0085B350(Stream: TStream);
var
  I: Byte;
  P: TOSWParserEx;
  N: TOSWParserStruct;
begin
  P := TOSWParserEx.Create;
  P.Sub_0089917C(Stream);
  if P.Sub_0089909C > 0 then
  begin
    N := P.Sub_008990A4(0).Sub_008959F8('Register');
    if N <> nil then
      for I := 0 to 10 do
        vXShaderRegisterNames[I] := N.Sub_00896BAC(cXShaderRegisterKeys[I], vXShaderRegisterNames[I]);
    N := P.Sub_008990A4(0).Sub_008959F8('ShadersSM20');
    if N <> nil then
    begin
      FHFCustomShader20.Sub_0085A2A0(N.Sub_008959F8('HeightField'));
      FDefCustomShader20.Sub_0085A2A0(N.Sub_008959F8('Default'));
      FNoneCustomShader20.Sub_0085A2A0(N.Sub_008959F8('None'));
      FGrassCustomShader20.Sub_0085A2A0(N.Sub_008959F8('Grass'));
      FDecalCustomShader20.Sub_0085A2A0(N.Sub_008959F8('Decal'));
      FDecalCubeMapCustomShader20.Sub_0085A2A0(N.Sub_008959F8('DecalCubeMap'));
      FCustomShaderLib20.Sub_0085A86C(N.Sub_008959F8('Custom'));
    end;
    N := P.Sub_008990A4(0).Sub_008959F8('ShadersSM30');
    if N <> nil then
    begin
      FHFCustomShader30.Sub_0085A2A0(N.Sub_008959F8('HeightField'));
      FDefCustomShader30.Sub_0085A2A0(N.Sub_008959F8('Default'));
      FNoneCustomShader30.Sub_0085A2A0(N.Sub_008959F8('None'));
      FGrassCustomShader30.Sub_0085A2A0(N.Sub_008959F8('Grass'));
      FDecalCustomShader30.Sub_0085A2A0(N.Sub_008959F8('Decal'));
      FDecalCubeMapCustomShader30.Sub_0085A2A0(N.Sub_008959F8('DecalCubeMap'));
      FCustomShaderLib30.Sub_0085A86C(N.Sub_008959F8('Custom'));
    end;
  end;
  P.Free;
  F8C := False;
end;

{ 0x85B648: colour material / fog also drive the vertexColor / fogMode uniforms of the applied shader }
procedure TXLightShader.SetGLState(State: TOSWState);
var
  L: TXCustomShader;
begin
  if Ord(State) = 3 then
  begin
    L := GetAppliedShader;
    if (L <> nil) and L.F31 and (L.FFlags and $20 <> 0) then
    begin
      if L.FLocations[6] = -1 then
        L.FLocations[6] := L.FProgram.Sub_004C0F3C(vXShaderRegisterNames[5]);
      if L.FLocations[6] >= 0 then
        L.FProgram.Sub_004C1094(L.FLocations[6], 1);
    end
    else
      glEnable(cOSWStateToGLEnum[State]);
  end
  else if Ord(State) = 7 then
  begin
    L := GetAppliedShader;
    if (L <> nil) and L.F31 and (L.FFlags and $08 <> 0) and FCondition.F64 then
    begin
      if L.FLocations[3] = -1 then
        L.FLocations[3] := L.FProgram.Sub_004C0F3C(vXShaderRegisterNames[3]);
      if L.FLocations[3] >= 0 then
        L.FProgram.Sub_004C1094(L.FLocations[3], FCondition.F65 + 1);
    end;
    glEnable(cOSWStateToGLEnum[State]);
  end
  else
    glEnable(cOSWStateToGLEnum[State]);
end;

{ 0x85B748 }
procedure TXLightShader.UnSetGLState(State: TOSWState);
var
  L: TXCustomShader;
begin
  if Ord(State) = 3 then
  begin
    L := GetAppliedShader;
    if (L <> nil) and L.F31 and (L.FFlags and $20 <> 0) then
    begin
      if L.FLocations[6] = -1 then
        L.FLocations[6] := L.FProgram.Sub_004C0F3C(vXShaderRegisterNames[5]);
      if L.FLocations[6] >= 0 then
        L.FProgram.Sub_004C1094(L.FLocations[6], 0);
    end
    else
      glDisable(cOSWStateToGLEnum[State]);
  end
  else if Ord(State) = 7 then
  begin
    L := GetAppliedShader;
    if (L <> nil) and L.F31 and (L.FFlags and $08 <> 0) and FCondition.F64 then
    begin
      if L.FLocations[3] = -1 then
        L.FLocations[3] := L.FProgram.Sub_004C0F3C(vXShaderRegisterNames[3]);
      if L.FLocations[3] >= 0 then
        L.FProgram.Sub_004C1094(L.FLocations[3], FCondition.F65 + 1);
    end;
    glDisable(cOSWStateToGLEnum[State]);
  end
  else
    glDisable(cOSWStateToGLEnum[State]);
end;

{ 0x85B844 }
procedure TXLightShader.MappingModeChanged(Mode: Integer);
var
  L: TXCustomShader;
begin
  L := GetAppliedShader;
  if L = nil then Exit;
  if not L.F31 then Exit;
  if L.FFlags and $100 = 0 then Exit;
  if L.FLocations[8] = -1 then
    L.FLocations[8] := L.FProgram.Sub_004C0F3C(vXShaderRegisterNames[8]);
  if L.FLocations[8] < 0 then Exit;
  L.FProgram.Sub_004C1094(L.FLocations[8], Mode);
end;

{ 0x85B8CC: the post-process register values (bytes stored as Single) }
procedure TXLightShader.Sub_0085B8CC(A: Integer; B, C, D, E, F: Byte);
begin
  if Byte(A) = 0 then
  begin
    FCondition.F7C[0] := 0;
    FCondition.F7C[1] := 0;
    FCondition.F7C[2] := 0;
    FCondition.F7C[3] := 0;
    FCondition.F7C[4] := 0;
    FCondition.F7C[5] := 0;
  end
  else if B = 0 then
  begin
    FCondition.F7C[0] := A and $7F;
    FCondition.F7C[1] := B;
    FCondition.F7C[2] := C;
    FCondition.F7C[3] := D;
    FCondition.F7C[4] := 0;
    FCondition.F7C[5] := 0;
  end
  else
  begin
    FCondition.F7C[0] := A and $7F;
    FCondition.F7C[1] := B;
    FCondition.F7C[2] := C;
    FCondition.F7C[3] := D;
    FCondition.F7C[4] := E;
    FCondition.F7C[5] := F;
  end;
end;

end.
