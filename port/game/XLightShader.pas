unit XLightShader;
{$I oc3.inc}
{ GLSL light shaders of the native unit XLightShader. PARTIAL PORT (see .local/port/handoff/r18.md):
  only the TXLightShader core, the shader library and the name tables are translated; the uniform classes
  (TXDynamicUniform 0x857CEC, TXDynamicUniforms 0x857D4C, TXShaderUniform 0x857DDC) and the TXCustomShader
  program build/apply routines (0x858A98..0x85A714, 0x85AD44..) are not yet translated.
  Classes (VMT, size): TXCustomShaderEnv 0x857C5C 0x94, TXCustomShader 0x857E4C 0x60,
  TXCustomShaderLibrary 0x8582B0 0x08, TXLightShader 0x858348 0xC4 (parent OSWTexture.TOSWShader).
  Layout from the constructors and the published RTTI of the game binary; field comments give native offsets.
  Regions no translated routine touches yet are kept as Integer placeholders (FUnknownXX) so that the native
  offsets stay readable; they are not streamed. }

interface

uses
  Classes, SysUtils, OSWMisc, OSWVectorTypes, OSWGeometry, OSWPersistentClasses, OSWVectorLists, OSWContext,
  OSWSerializer, OSWTexture;

type
  TXShaderType = (stNone, stSM20, stSM30);
  TXShaderTarget = (stHF, stDef, stNon, stGrass, stDecal, stDecalCubeMap, stCustom);
  TXShaderUniformType = (sut1i, sut1f, sut2f, sut3f, sut4f, sutMat4f);

  TXCustomShader = class;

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
    FUnknown68: Integer;                         { 68 }
    FUnknown6C: Integer;                         { 6C }
    F70: Integer;                                { 70 }
    FUnknown74: Integer;                         { 74 }
    F78: Integer;                                { 78 }
    FUnknown7C: array[0..5] of Integer;          { 7C..93 }
    procedure SetFlag66(Value: Boolean);
    function GetFlag66: Boolean;
    property FFlag66: Boolean read GetFlag66 write SetFlag66;  { byte at native +66 }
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
    FUnknown20: Integer;                         { 20 }
    FUnknown24: Integer;                         { 24 }
    F28: Boolean;                                { 28 }
    F29: Boolean;                                { 29 }
    F2C: Integer;                                { 2C }
    F30: Boolean;                                { 30 }
    F31: Boolean;                                { 31 applied }
    FLocations: array[0..10] of Integer;         { 34..5C uniform locations, -1 = none }
    constructor Create;                                                        { 0x859958 }
    procedure Sub_0085A694(Uniforms: TXDynamicUniforms);                       { s4d: push the dynamic uniform values }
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
    procedure Sub_008593C8(U: TXDynamicUniform);                               { s4d: upload one value }
  end;

  TXCustomShaderLibrary = class(TObject)
  private
    FItems: TPersistentObjectList;               { 04 }
  public
    constructor Create;                                                        { 0x85A798 }
    destructor Destroy; override;                                              { 0x85A7D4 }
    function Sub_0085A834(I: Integer): TXCustomShader;                         { GetItem }
    procedure Sub_0085A858;                                                    { Clean }
    function Sub_0085A864: Integer;                                            { Count }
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
    FUnknown94: Integer;                         { 94 }
    FUnknown98: Integer;                         { 98 }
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
    function Sub_VMT60(const Name: AnsiString): Integer; override;             { 24: 0x85B88C }
    function Sub_VMT64(const Name: AnsiString): Integer; override;             { 25: 0x85B8AC }
    function Sub_0085AF74(Index: Integer): TXCustomShader;                     { 0x85AF74 shader by script index }
    function Sub_0085AF28: TXCustomShaderLibrary;                              { s4d: library of the shader level }
    function Sub_0085AF44(Index: Integer): Boolean;                            { s4d: script index valid }
    procedure Sub_0085B184(Index: Integer);                                    { 0x85B184 select shader by script index }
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

implementation

uses
  OSWOpenGL, OC3Random, OSWScene;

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
begin
  // PORT: body missing: 0x85AE2C initialises once (0x85AD44), fills FCondition (+14 colour from 0x8FBD00, +24 the
  // inverted model-view matrix of rci, +64/+65/+68/+6C/+74), then applies GetCurrentShader through 0x85A160 and stores
  // it in FDirectShaderApplied (+90), FShaderTarget into +94 and FShaderID into +98. Needs the TXCustomShaderEnv layout.
end;

{ 0x85AF08: Result is always False. }
function TXLightShader.DoUnApply(var rci: TRenderContextInfo): Boolean;
begin
  if FDirectShaderApplied <> nil then
    ; // PORT: TODO FDirectShaderApplied.Sub_0085A228 (unapply the custom shader, 36 instructions, not yet translated)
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

end.
