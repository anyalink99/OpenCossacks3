unit XWater;

{$I oc3.inc}

{ Port of the native unit XWater (0x00851BDC..0x008535C3): the water manager of a map (TXWaterManager, VMT 0x851A40,
  size 0x20), the water kinds (TXWaterItem, VMT 0x851AC4, size 0xFC) loaded from the water library file and their
  collection (TXWaterCollection, VMT 0x851B50, size 0x28). The manager applies the current water kind to the water
  shader, collects the reflection render objects of the render tree by quality and renders through the GL state
  cache. No RTTI exists for these classes: the layout follows the installed code of decomp/game-g/cossacks.exe;
  bodies are from this repository's decomp/ recovery carriers, checked against the disassembly. Native 32-bit
  offsets are comments. The render tree of the map is not ported: its fields are read through native offsets
  (valid for the i386 build only, marked PORT).
  Saves: Sub_0085203C / Sub_00852068 write/read the index of the current water kind (32-bit). }

interface

uses
  Classes, SysUtils, OSWVectorTypes, OSWGeometry, OSWTexture, OSWSerializer, OSWPersistentClasses, XLightShader,
  XWaterShader;

type
  { the reflection quality of the water (names 0x8FAB7C) }
  TXWaterReflectionMode = (wrmLow, wrmMedium, wrmHigh, wrmUltra);

  { 0x851AC4, size 0xFC: one water kind }
  TXWaterItem = class(TObject)
  public
    FName: String;                               { 04 }
    FMaxDepth: Single;                           { 08 }
    FMinDepth: Single;                           { 0C }
    FMaxAlpha: Single;                           { 10 }
    FMinAlpha: Single;                           { 14 }
    FDeepColor: TVector;                         { 18 }
    FShallowColor: TVector;                      { 28 }
    FReflectionAmount: Single;                   { 38 }
    FWaterAmount: Single;                        { 3C }
    FFresnelPower: Single;                       { 40 }
    FFresnelBias: Single;                        { 44 }
    FHDRMultiplier: Single;                      { 48 }
    FWaveFreq: Single;                           { 4C }
    FWaveAmp: Single;                            { 50 }
    FDistFactor: Single;                         { 54 }
    FBumpFactor: Single;                         { 58 }
    FTexScaleS: Single;                          { 5C }
    FTexScaleT: Single;                          { 60 }
    FWaveDir0: TVector2f;                        { 64 }
    FWaveDir1: TVector2f;                        { 6C }
    FSpeed: Single;                              { 74 }
    FNormalMapLibMaterialName: String;           { 78 }
    FDiffuseMapLibMaterialName: String;          { 7C }
    FWidth: Single;                              { 80 }
    FHeight: Single;                             { 84 }
    FOffset: Single;                             { 88 }
    FLayerCount: Integer;                        { 8C }
    FCustomEnable: Boolean;                      { 90 }
    FCustomShaderID: Integer;                    { 94 }
    FCustomUniforms: TXDynamicUniforms;          { 98 }
    FCustomReflection: Boolean;                  { 9C }
    FCustomReflectionUnit: Integer;              { A0 }
    FCustomLibMaterialName: String;              { A4 }
    FCustomTexCoord: Boolean;                    { A8 }
    FCustomTexCoordScale: Single;                { AC }
    FCustomTexReflectMatrix: Boolean;            { B0 }
    FCustomTexReflectMatrixUnit: Integer;        { B4 }
    FCustomUseUniforms: Boolean;                 { B8 }
    FHeightMapEnable: Boolean;                   { B9 }
    FHeightMapTexUnit: Integer;                  { BC }
    FShadowMapEnable: Boolean;                   { C0 }
    FShaderUniforms: TXWaterUniforms;            { C4 }
    FMirrorTexUnit: Integer;                     { C8 }
    FNormalTexUnit: Integer;                     { CC }
    FDiffuseTexUnit: Integer;                    { D0 }
    FBlendingMode: Byte;                         { D4 }
    FDiffuseTexScale0: TVector;                  { D8 }
    FDiffuseTexScale1: TVector;                  { E8 }
    FTextureCombiners: String;                   { F8 }
    constructor Create;                                                     { 0x852C7C }
    destructor Destroy; override;                                           { 0x852F20 }
    procedure Sub_00852298(Node: TOSWParserStruct);                         { load from a parser node }
    procedure Sub_00852F5C(Shader: TXWaterShader);                          { apply to the water shader }
    property Name: String read FName;
  end;

  { 0x851B50, size 0x28: the water library }
  TXWaterCollection = class(TObject)
  public
    FItems: TPersistentObjectList;               { 04 }
    FMaterials: TOSWMaterialLibrary;             { 08 }
    FMaterialLibraryFileName: String;            { 0C }
    FDefaultWaterIndex: Integer;                 { 10 }
    FTag: Integer;                               { 14 }
    FVertexProgramFileName: String;              { 18 }
    FFragmentProgramFileName: String;            { 1C }
    FVertexProgramLODFileName: String;           { 20 }
    FFragmentProgramLODFileName: String;         { 24 }
    constructor Create;                                                     { 0x853390 }
    destructor Destroy; override;                                           { 0x85340C }
    procedure Sub_00853150(Node: TOSWParserStruct);                         { load the library node }
    procedure Sub_00853448(const AFileName: AnsiString);                    { load the library file }
    function Sub_008534A0: TXWaterItem;                                     { add a water kind }
    function Sub_008534C4: Integer;                                         { count }
    procedure Sub_008534CC;                                                 { clear }
    function Sub_008534D8(Item: TXWaterItem): Integer;                      { index of }
    function Sub_008534E4(const AName: AnsiString): Integer;                { index by name }
    function Sub_00853530(Index: Integer): TXWaterItem;                     { item or nil }
    function Sub_00853558(const AName: AnsiString): TXWaterItem;            { item by name }
    property FField08: TOSWMaterialLibrary read FMaterials;                 { name used by XResource }
    property Materials: TOSWMaterialLibrary read FMaterials;
    property Count: Integer read Sub_008534C4;
  end;

  { 0x851A40, size 0x20: the water of a map }
  TXWaterManager = class(TObject)
  public   { PORT: fields read by other units }
    FField04: Byte;                              { 04 Quality (TXWaterReflectionMode) }
    Collection: TXWaterCollection;               { 08 }
    Current: TXWaterItem;                        { 0C }
    Shader: TXWaterShader;                       { 10 }
    Member1122: TObject;                         { 14 render pool item of the water fields (TXRenderPoolItem) }
    Map: TObject;                                { 18 TXMap }
    LastFrame: Integer;                          { 1C }
    constructor Create;                                                     { 0x851F18 }
    destructor Destroy; override;                                           { 0x851F94 }
    procedure Sub_00851BDC(Item: TXWaterItem);                              { set the current water kind }
    function Sub_00851C0C: AnsiString;                                      { current name }
    procedure Sub_00851C34(const AName: AnsiString);                        { select by name }
    function Sub_00851C50: Integer;                                         { current index }
    procedure Sub_00851C5C(Index: Integer);                                 { select by index }
    function Sub_00851C78: Single;                                          { width }
    function Sub_00851C98: Single;                                          { height }
    function Sub_00851CB8: Single;                                          { offset (water level) }
    function Sub_00851CD8: Single;                                          { half alpha range }
    procedure Sub_00851D04(Value: Byte);                                    { set the quality }
    procedure Sub_00851D44(AMap: TObject);                                  { set the map }
    procedure Sub_00851D84;                                                 { collect the reflection objects }
    procedure Sub_00851FD0(Sender: TObject; const DeltaTime, NewTime: Double); { progress: shader time }
    procedure Sub_00851FEC(const AFileName: AnsiString);                    { load the water library }
    procedure Sub_0085203C(Stream: TStream);                                { save }
    procedure Sub_00852068(Stream: TStream);                                { load }
    procedure Sub_0085208C;                                                 { reset to the default water }
    procedure Sub_008520A8(Sender: TObject; var rci: TRenderContextInfo);   { apply the shader (render pool) }
    procedure Sub_0085224C(Sender: TObject; var rci: TRenderContextInfo);   { unapply the shader }
    function Sub_00852264: Single;                                          { far distance of the water pool }
    function Sub_00852284: Boolean;                                         { reflections above medium }
    property Quality: Byte read FField04;
  end;

const
  { 0x8FAB7C }
  G008FAB7C: array[TXWaterReflectionMode] of AnsiString = ('wrmLow', 'wrmMedium', 'wrmHigh', 'wrmUltra');

var
  { 0x8FAB90: the water clip plane copied into the shader each frame (Plane[1] = terrain minimum height) }
  G008FAB90: TClipPlaneRec = (Plane: (0, 0, 0, 1));

implementation

uses OSWState, OSWScene, OSWApplicationFileIO, XMap, XTerrainData, XHorizonRender, XRenderPool, XShadowMap;

{ PORT: native i386 offsets inside the not ported render tree / terrain of the map }
function FObj(O: TObject; Ofs: Integer): TObject; inline;
begin
  Result := TObject(PPointer(PByte(O) + Ofs)^);
end;

function RenderTree(AMap: TObject): TObject; inline;
begin
  Result := XMap.TXMap(AMap).Sub_00739BD8;
end;

function TerrainData(AMap: TObject): TXTerrainData; inline;
begin
  Result := TXTerrainData(FObj(XMap.TXMap(AMap).Sub_00739BF8, $C8));   // PORT: TXTerrain +$C8
end;

{ ---------------------------------------------------------------- TXWaterItem }

constructor TXWaterItem.Create;
var
  V: TVector;
begin
  inherited Create;
  FName := '';
  FMaxDepth := 1;
  FMinDepth := 0;
  FMaxAlpha := 1;
  FMinAlpha := 0;
  Sub_004A21E8(V, 0, 0, 0, 0.5);
  FDeepColor := V;
  Sub_004A21E8(V, 0, 0, 0, 0.5);
  FShallowColor := V;
  FReflectionAmount := 0.4;
  FWaterAmount := 0.3;
  FFresnelPower := 4;
  FFresnelBias := 0.1;
  FHDRMultiplier := 0.5;
  FWaveFreq := 1;
  FWaveAmp := 0.05;
  FDistFactor := 2;
  FBumpFactor := 0.02;
  FTexScaleS := 0.4;
  FTexScaleT := 0.8;
  FWaveDir0[0] := -1;
  FWaveDir0[1] := 0;
  FWaveDir1[0] := -0.7;
  FWaveDir1[1] := 0.7;
  FSpeed := 1;
  FNormalMapLibMaterialName := '';
  FDiffuseMapLibMaterialName := '';
  FWidth := 1;
  FHeight := 1;
  FOffset := 0.5;
  FLayerCount := 1;
  FCustomEnable := False;
  FCustomShaderID := 0;
  FCustomUniforms := TXDynamicUniforms.Create;
  FCustomReflection := False;
  FCustomReflectionUnit := 0;
  FCustomLibMaterialName := '';
  FCustomTexCoord := True;
  FCustomTexCoordScale := 1;
  FCustomTexReflectMatrix := False;
  FCustomTexReflectMatrixUnit := 0;
  FCustomUseUniforms := False;
  FHeightMapEnable := False;
  FHeightMapTexUnit := 2;
  FShadowMapEnable := False;
  FShaderUniforms := TXWaterUniforms.Create;
  FMirrorTexUnit := 0;
  FNormalTexUnit := 1;
  FDiffuseTexUnit := 0;
  FBlendingMode := 1;
  Sub_004A21E8(V, 0.8, 0.8, 0.05, 0.05);
  FDiffuseTexScale0 := V;
  Sub_004A21E8(V, 1.6, 1.6, 0.15, 0.0165);
  FDiffuseTexScale1 := V;
  FTextureCombiners := 'Tex0:=Tex1*Tex0;'#13#10'Tex1:=Tex0+Col;';
end;

destructor TXWaterItem.Destroy;
begin
  FCustomUniforms.Free;
  FShaderUniforms.Free;
  inherited Destroy;
end;

procedure TXWaterItem.Sub_00852298(Node: TOSWParserStruct);
var
  V2: TVector2f;
  Sub: TOSWParserStruct;
begin
  FName := Node.Sub_00896BAC('Name', '');
  FMaxDepth := Node.Sub_00896B1C('MaxDepth', 0);
  FMinDepth := Node.Sub_00896B1C('MinDepth', 0);
  FMaxAlpha := Node.Sub_00896B1C('MaxAlpha', 0);
  FMinAlpha := Node.Sub_00896B1C('MinAlpha', 0);
  FDeepColor := Node.Sub_008968D4('DeepColor', Sub_004A21E8(0, 0, 0, 0.5), 4);
  FShallowColor := Node.Sub_008968D4('ShallowColor', Sub_004A21E8(0, 0, 0, 0.5), 4);
  FReflectionAmount := Node.Sub_00896B1C('ReflectionAmount', 0);
  FWaterAmount := Node.Sub_00896B1C('WaterAmount', 0);
  FFresnelPower := Node.Sub_00896B1C('FresnelPower', 0);
  FFresnelBias := Node.Sub_00896B1C('FresnelBias', 0);
  FHDRMultiplier := Node.Sub_00896B1C('HDRMultiplier', 0);
  FWaveFreq := Node.Sub_00896B1C('WaveFreq', 0);
  FWaveAmp := Node.Sub_00896B1C('WaveAmp', 0);
  FDistFactor := Node.Sub_00896B1C('DistFactor', 0);
  FBumpFactor := Node.Sub_00896B1C('BumpFactor', 0);
  FTexScaleS := Node.Sub_00896B1C('TexScaleS', 0);
  FTexScaleT := Node.Sub_00896B1C('TexScaleT', 0);
  V2[0] := -1;
  V2[1] := 0;
  FWaveDir0 := Node.Sub_008976E0('WaveDir0', V2);
  V2[0] := -0.7;
  V2[1] := 0.7;
  FWaveDir1 := Node.Sub_008976E0('WaveDir1', V2);
  FSpeed := Node.Sub_00896B1C('Speed', 0);
  FNormalMapLibMaterialName := Node.Sub_00896BAC('NormalMapLibMaterialName', '');
  FDiffuseMapLibMaterialName := Node.Sub_00896BAC('DiffuseMapLibMaterialName', '');
  FWidth := Node.Sub_00896B1C('Width', 0);
  FHeight := Node.Sub_00896B1C('Height', 0);
  FOffset := Node.Sub_00896B1C('Offset', 0);
  FLayerCount := Node.Sub_00896A8C('LayerCount', 0);
  FCustomEnable := Node.Sub_008967B4('CustomEnable', FCustomEnable);
  FCustomShaderID := Node.Sub_00896A8C('CustomShaderID', FCustomShaderID);
  FCustomUniforms.Sub_00859044(Node.Sub_008959F8('CustomUniforms'));
  FCustomReflection := Node.Sub_008967B4('CustomReflection', FCustomReflection);
  FCustomReflectionUnit := Node.Sub_00896A8C('CustomReflectionUnit', FCustomReflectionUnit);
  FCustomLibMaterialName := Node.Sub_00896BAC('CustomLibMaterialName', FCustomLibMaterialName);
  FCustomTexCoord := Node.Sub_008967B4('CustomTexCoord', FCustomTexCoord);
  FCustomTexCoordScale := Node.Sub_00896B1C('CustomTexCoordScale', FCustomTexCoordScale);
  FCustomTexReflectMatrix := Node.Sub_008967B4('CustomTexReflectMatrix', FCustomTexReflectMatrix);
  FCustomTexReflectMatrixUnit := Node.Sub_00896A8C('CustomTexReflectMatrixUnit', FCustomTexReflectMatrixUnit);
  FCustomUseUniforms := Node.Sub_008967B4('CustomUseUniforms', FCustomUseUniforms);
  FHeightMapEnable := Node.Sub_008967B4('HeightMapEnable', FHeightMapEnable);
  FHeightMapTexUnit := Node.Sub_00896A8C('HeightMapTexUnit', FHeightMapTexUnit);
  FShadowMapEnable := Node.Sub_008967B4('ShadowMapEnable', FShadowMapEnable);
  Sub := Node.Sub_008959F8('ShaderUniforms');
  if Sub <> nil then
    FShaderUniforms.Sub_00854398(Sub);
  FMirrorTexUnit := Node.Sub_00896A8C('MirrorTexUnit', FMirrorTexUnit);
  FNormalTexUnit := Node.Sub_00896A8C('NormalTexUnit', FNormalTexUnit);
  FDiffuseTexUnit := Node.Sub_00896A8C('DiffuseTexUnit', FDiffuseTexUnit);
  FBlendingMode := Byte(Sub_00895358(cOSWBlendingModeNames, Node.Sub_00896BAC('BlendingMode', ''), FBlendingMode));
  FDiffuseTexScale0 := Node.Sub_00896CD4('DiffuseTexScale0', FDiffuseTexScale0, 4);
  FDiffuseTexScale1 := Node.Sub_00896CD4('DiffuseTexScale1', FDiffuseTexScale1, 4);
  FTextureCombiners := Node.Sub_00897A90('TextureCombiners', FTextureCombiners, True);
end;

procedure TXWaterItem.Sub_00852F5C(Shader: TXWaterShader);
begin
  if Shader = nil then
    Exit;
  Shader.MaxDepth := FMaxDepth;
  Shader.MinDepth := FMinDepth;
  Shader.MaxAlpha := FMaxAlpha;
  Shader.MinAlpha := FMinAlpha;
  Shader.DeepColor := FDeepColor;
  Shader.ShallowColor := FShallowColor;
  Shader.ReflectionAmount := FReflectionAmount;
  Shader.WaterAmount := FWaterAmount;
  Shader.FresnelPower := FFresnelPower;
  Shader.FresnelBias := FFresnelBias;
  Shader.HDRMultiplier := FHDRMultiplier;
  Shader.WaveFreq := FWaveFreq;
  Shader.WaveAmp := FWaveAmp;
  Shader.DistFactor := FDistFactor;
  Shader.BumpFactor := FBumpFactor;
  Shader.TexScaleS := FTexScaleS;
  Shader.TexScaleT := FTexScaleT;
  Shader.WaveDir0[0] := FWaveDir0[0];
  Shader.WaveDir0[1] := FWaveDir0[1];
  Shader.WaveDir1[0] := FWaveDir1[0];
  Shader.WaveDir1[1] := FWaveDir1[1];
  Shader.Speed := FSpeed;
  Shader.Sub_00855A80(FNormalMapLibMaterialName);
  Shader.Sub_00855AB0(FDiffuseMapLibMaterialName);
  Shader.CustomEnable := FCustomEnable;
  Shader.CustomShaderID := FCustomShaderID;
  TXDynamicUniforms(Shader.CustomUniforms).Sub_00858E88(FCustomUniforms);
  Shader.CustomReflection := FCustomReflection;
  Shader.CustomReflectionUnit := FCustomReflectionUnit;
  Shader.Sub_00855AE0(FCustomLibMaterialName);
  Shader.CustomTexCoord := FCustomTexCoord;
  Shader.CustomTexCoordScale := FCustomTexCoordScale;
  Shader.CustomTexReflectMatrix := FCustomTexReflectMatrix;
  Shader.CustomTexReflectMatrixUnit := FCustomTexReflectMatrixUnit;
  Shader.CustomUseUniforms := FCustomUseUniforms;
  Shader.HeightMapTexUnit := FHeightMapTexUnit;
  TXWaterUniforms(Shader.ShaderUniforms).Sub_00853EF0(FShaderUniforms);
  Shader.MirrorTexUnit := FMirrorTexUnit;
  Shader.NormalTexUnit := FNormalTexUnit;
  Shader.DiffuseTexUnit := FDiffuseTexUnit;
  Shader.BlendingMode := FBlendingMode;
  Shader.DiffuseTexScale0 := FDiffuseTexScale0;
  Shader.DiffuseTexScale1 := FDiffuseTexScale1;
  Shader.TextureCombiners := FTextureCombiners;
end;

{ ---------------------------------------------------------------- TXWaterCollection }

constructor TXWaterCollection.Create;
begin
  inherited Create;
  FItems := TPersistentObjectList.Create;
  FMaterials := TOSWMaterialLibrary.Create(nil);
  FMaterialLibraryFileName := '';
  FDefaultWaterIndex := 0;
  FVertexProgramFileName := '';
  FFragmentProgramFileName := '';
  FVertexProgramLODFileName := '';
  FFragmentProgramLODFileName := '';
end;

destructor TXWaterCollection.Destroy;
begin
  Sub_008534CC;
  FItems.Free;
  FMaterials.Free;
  inherited Destroy;
end;

procedure TXWaterCollection.Sub_00853150(Node: TOSWParserStruct);
var
  Waters, W: TOSWParserStruct;
  I, N: Integer;
begin
  Sub_008534CC;
  Waters := Node.Sub_008959F8('waters');
  if Waters <> nil then
  begin
    N := Waters.Sub_008959B0;
    for I := 0 to N - 1 do
    begin
      W := Waters.Sub_00895D5C(I);
      Sub_008534A0.Sub_00852298(W);
    end;
  end;
  FMaterialLibraryFileName := Node.Sub_00896BAC('MaterialLibraryFileName', '');
  FMaterials.Sub_004F1A78(FMaterialLibraryFileName);
  FDefaultWaterIndex := Node.Sub_00896A8C('DefaultWaterIndex', 0);
  FTag := Node.Sub_00896A8C('Tag', 0);
  FVertexProgramFileName := Node.Sub_00896BAC('VertexProgramFileName', '');
  FFragmentProgramFileName := Node.Sub_00896BAC('FragmentProgramFileName', '');
  FVertexProgramLODFileName := Node.Sub_00896BAC('VertexProgramLODFileName', '');
  FFragmentProgramLODFileName := Node.Sub_00896BAC('FragmentProgramLODFileName', '');
end;

procedure TXWaterCollection.Sub_00853448(const AFileName: AnsiString);
var
  Parser: TOSWParserEx;
begin
  if not OSWApplicationFileIO.Sub_004C3618(AFileName) then
    Exit;
  Parser := TOSWParserEx.Create;
  Parser.Sub_008990CC(AFileName);
  if Parser.Sub_008990A4(0) <> nil then
    Sub_00853150(Parser.Sub_008990A4(0));
  Parser.Destroy;
end;

function TXWaterCollection.Sub_008534A0: TXWaterItem;
begin
  Result := TXWaterItem.Create;
  FItems.Sub_0089DD90(Result);
end;

function TXWaterCollection.Sub_008534C4: Integer;
begin
  Result := FItems.Count;
end;

procedure TXWaterCollection.Sub_008534CC;
begin
  FItems.Clear;
end;

function TXWaterCollection.Sub_008534D8(Item: TXWaterItem): Integer;
begin
  Result := FItems.Sub_0089DF38(Item);
end;

function TXWaterCollection.Sub_008534E4(const AName: AnsiString): Integer;
var
  I, N: Integer;
begin
  Result := -1;
  N := Sub_008534C4;
  for I := 0 to N - 1 do
    if SameText(TXWaterItem(FItems.Sub_0089DF30(I)).FName, AName) then
    begin
      Result := I;
      Break;
    end;
end;

function TXWaterCollection.Sub_00853530(Index: Integer): TXWaterItem;
begin
  if (Index >= 0) and (Index < Sub_008534C4) then
    Result := TXWaterItem(FItems.Sub_0089DF30(Index))
  else
    Result := nil;
end;

function TXWaterCollection.Sub_00853558(const AName: AnsiString): TXWaterItem;
begin
  Result := Sub_00853530(Sub_008534E4(AName));
end;

{ ---------------------------------------------------------------- TXWaterManager }

constructor TXWaterManager.Create;
begin
  inherited Create;
  Collection := TXWaterCollection.Create;
  Current := nil;
  Shader := TXWaterShader.Create(nil);
  Shader.Sub_00855B10(Collection.FMaterials);
  Member1122 := nil;
  Map := nil;
  Sub_00851D04(0);
  LastFrame := -1;
end;

destructor TXWaterManager.Destroy;
begin
  Shader.Free;
  Current := nil;
  Collection.Free;
  inherited Destroy;
end;

procedure TXWaterManager.Sub_00851BDC(Item: TXWaterItem);
begin
  Current := Item;
  if Item <> nil then
    Item.Sub_00852F5C(Shader)
  else
    Shader.Sub_00856080;
  Shader.Member1246 := Sub_00852284;
end;

function TXWaterManager.Sub_00851C0C: AnsiString;
begin
  if Current <> nil then
    Result := Current.FName
  else
    Result := '';
end;

procedure TXWaterManager.Sub_00851C34(const AName: AnsiString);
begin
  Sub_00851BDC(Collection.Sub_00853558(AName));
end;

function TXWaterManager.Sub_00851C50: Integer;
begin
  Result := Collection.Sub_008534D8(Current);
end;

procedure TXWaterManager.Sub_00851C5C(Index: Integer);
begin
  Sub_00851BDC(Collection.Sub_00853530(Index));
end;

function TXWaterManager.Sub_00851C78: Single;
begin
  if Current <> nil then
    Result := Current.FWidth
  else
    Result := 1;
end;

function TXWaterManager.Sub_00851C98: Single;
begin
  if Current <> nil then
    Result := Current.FHeight
  else
    Result := 1;
end;

function TXWaterManager.Sub_00851CB8: Single;
begin
  if Current <> nil then
    Result := Current.FOffset
  else
    Result := 0.5;
end;

function TXWaterManager.Sub_00851CD8: Single;
begin
  if Current <> nil then
    Result := (Current.FMaxAlpha - Current.FMinAlpha) * 0.5
  else
    Result := 1;
end;

procedure TXWaterManager.Sub_00851D04(Value: Byte);
begin
  FField04 := Value;
  if Member1122 <> nil then
    TXRenderPoolItem(Member1122).Sub_00545BB0(Sub_00852264);
  Shader.Member1246 := Sub_00852284;
  Sub_00851D84;
end;

procedure TXWaterManager.Sub_00851D44(AMap: TObject);
begin
  Map := AMap;
  if Map <> nil then
    Shader.LightShader := TOSWShader(FObj(FObj(RenderTree(Map), $C4), $190))  // PORT: render tree +$C4 -> +$190
  else
    Shader.LightShader := nil;
  Sub_00851D84;
end;

procedure TXWaterManager.Sub_00851D84;
const
  { PORT: render tree offsets of the reflection objects, by quality }
  cHigh: array[0..2] of Integer = ($B8, $B4, $B0);
  cUltra: array[0..11] of Integer = ($B8, $B4, $B0, $FC, $100, $104, $F8, $108, $10C, $F4, $110, $114);
var
  I: Integer;
begin
  if Map = nil then
    Exit;
  Shader.Sub_00857870;
  case FField04 of
    0, 1:
      Shader.Sub_00857864(FObj(RenderTree(Map), $B8));
    2:
      for I := 0 to High(cHigh) do
        Shader.Sub_00857864(FObj(RenderTree(Map), cHigh[I]));
    3:
      for I := 0 to High(cUltra) do
        Shader.Sub_00857864(FObj(RenderTree(Map), cUltra[I]));
  end;
end;

procedure TXWaterManager.Sub_00851FD0(Sender: TObject; const DeltaTime, NewTime: Double);
begin
  Shader.Time := NewTime;
end;

procedure TXWaterManager.Sub_00851FEC(const AFileName: AnsiString);
begin
  Collection.Sub_00853448(AFileName);
  if Length(Collection.FVertexProgramFileName) > 0 then
    if Length(Collection.FFragmentProgramFileName) > 0 then
    begin
      Shader.Sub_00854A08(Collection.FVertexProgramFileName);
      Shader.Sub_00854A64(Collection.FFragmentProgramFileName);
    end;
  Sub_0085208C;
end;

procedure TXWaterManager.Sub_0085203C(Stream: TStream);
var
  V: LongInt;
begin
  if Stream = nil then
    Exit;
  V := Collection.Sub_008534D8(Current);
  Stream.Write(V, 4);
end;

procedure TXWaterManager.Sub_00852068(Stream: TStream);
var
  V: LongInt;
begin
  if Stream = nil then
    Exit;
  Stream.Read(V, 4);
  Sub_00851C5C(V);
end;

procedure TXWaterManager.Sub_0085208C;
begin
  Sub_00851C5C(Collection.FDefaultWaterIndex);
  LastFrame := -1;
end;

procedure TXWaterManager.Sub_008520A8(Sender: TObject; var rci: TRenderContextInfo);
var
  RT: TObject;
begin
  if Shader.FShaderActive then
    Exit;
  if Map <> nil then
    G008FAB90.Plane[1] := TerrainData(Map).Sub_0082F060;
  Shader.Member1118 := G008FAB90;
  if (Map <> nil) and PBoolean(PByte(FObj(RenderTree(Map), $144)) + $104)^ then  // PORT: render tree +$144 horizon
    Shader.Member1119 := TXHorizonRender(FObj(RenderTree(Map), $144)).Sub_00777CD0
  else
    Shader.Member1119 := TOSWScene(rci.scene).FCurrentGLCamera.FDepthOfView;
  if (Map <> nil) and (Current <> nil) and Current.FHeightMapEnable then
  begin
    Shader.Member1035 := TerrainData(Map).Sub_0082F86C;
    Shader.Member1040 := TerrainData(Map).FTextureTarget;
    Shader.HMapWidth := XMap.TXMap(Map).FWidth;
    Shader.HMapHeight := XMap.TXMap(Map).FHeight;
    Shader.HMapMin := TerrainData(Map).Sub_0082F060;
    Shader.HMapMax := TerrainData(Map).Sub_0082F114;
  end
  else
    Shader.Member1035 := nil;
  if (Map <> nil) and (Current <> nil) and Current.FShadowMapEnable then
  begin
    RT := RenderTree(Map);
    Shader.ShadowMap := TXShadowMap(FObj(RT, $C4));                      // PORT: render tree +$C4
  end
  else
    Shader.ShadowMap := nil;
  rci.GLStates.Sub_0088F1B8(Shader, rci, Self);
end;

procedure TXWaterManager.Sub_0085224C(Sender: TObject; var rci: TRenderContextInfo);
begin
  if Shader.FShaderActive then
    rci.GLStates.Sub_0088F244(Shader, rci);
end;

function TXWaterManager.Sub_00852264: Single;
begin
  if FField04 = 0 then
    Result := Collection.FTag
  else
    Result := 512;
end;

function TXWaterManager.Sub_00852284: Boolean;
begin
  if (FField04 = 0) or (FField04 = 1) then
  begin
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
