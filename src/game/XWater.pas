unit XWater;

interface

uses OSWVectorTypes, OSWState, Classes, OSWGeometry, OSWTexture, OSWSerializer, OSWPersistentClasses, XWaterShader, XLightShader, OSWMisc, XSpacePartition;

type
  TXWaterReflectionMode = (wrmLow, wrmMedium, wrmHigh, wrmUltra); // @size $01
  TXWaterCollection = class;
  TXWaterItem = class;

  TXWaterManager = class(TObject) // @size $20
  public
    procedure LoadFromBinStream(Stream: TStream); // @addr $852068
    procedure SaveToBinStream(Stream: TStream); // @addr $85203C
    destructor Destroy; override; // @addr $851F94
    constructor Create; // @addr $851F18
    function GetCurrentWaterAlpha: Single; // @addr $851CD8
    function GetCurrentWaterOffset: Single; // @addr $851CB8
    function GetCurrentWaterHeight: Single; // @addr $851C98
    function GetCurrentWaterWidth: Single; // @addr $851C78
    procedure LoadFromFile(const FileName: AnsiString); // @addr $851FEC
    function GetCurrentMaxDist: Single; // @addr $852264
    function GetCurrentClipPlane: Boolean; // @addr $852284
    procedure Reset; // @addr $85208C
    procedure SetCurrentWater(Value: TXWaterItem); // @addr $851BDC
    procedure SetCurrentWaterIndex(Index: Integer); // @addr $851C5C
    function GetCurrentWaterIndex: Integer; // @addr $851C50
    procedure SetCurrentWaterName(const Name: AnsiString); // @addr $851C34
    function GetCurrentWaterName: AnsiString; // @addr $851C0C
    procedure SetMap(Value: TObject); // @addr $851D44
    procedure PrepareReflectionObjects; // @addr $851D84
    procedure DoWaterShaderUnApply(Sender: TObject; var RCI: TRenderContextInfo); // @addr $85224C
    procedure SetReflectionMode(Value: TXWaterReflectionMode); // @addr $851D04
  public
    Quality: TXWaterReflectionMode; // @offset $04
    Collection: TXWaterCollection; // @offset $08
    Current: TXWaterItem; // @offset $0C
    Shader: TXWaterShader; // @offset $10
    ReflectionObject: TObject; // @offset $14
    Map: TObject; // @offset $18
    LastFrame: Integer; // @offset $1C
    procedure DoProgress(Sender: TObject; const DeltaTime, NewTime: Double); // @addr $851FD0
    procedure DoWaterShaderApply(Sender: TObject; var RCI: TRenderContextInfo); // @addr $8520A8
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    procedure RenderMirrorIfVisible(var RCI: TRenderContextInfo);
    {$ENDIF}{$ENDIF}
    function GetCurrentWater: TXWaterItem; // @unbound
    procedure SaveToFile(const FileName: AnsiString); // @unbound
  end;

  TXWaterItem = class(TObject) // @size $FC
  public
    destructor Destroy; override; // @addr $852F20
    procedure FromParserStruct(Node: TOSWParserStruct); // @addr $852298
    procedure SetupWaterShader(Shader: TXWaterShader); // @addr $852F5C
    constructor Create; // @addr $852C7C
  public
    Name: AnsiString; // @offset $04
    MaxDepth: Single; // @offset $08
    MinDepth: Single; // @offset $0C
    MaxAlpha: Single; // @offset $10
    MinAlpha: Single; // @offset $14
    DeepColor: TVector; // @offset $18
    ShallowColor: TVector; // @offset $28
    ReflectionAmount: Single; // @offset $38
    WaterAmount: Single; // @offset $3C
    FresnelPower: Single; // @offset $40
    FresnelBias: Single; // @offset $44
    HDRMultiplier: Single; // @offset $48
    WaveFreq: Single; // @offset $4C
    WaveAmp: Single; // @offset $50
    DistFactor: Single; // @offset $54
    BumpFactor: Single; // @offset $58
    TexScaleS: Single; // @offset $5C
    TexScaleT: Single; // @offset $60
    WaveDir0: TVector2f; // @offset $64
    WaveDir1: TVector2f; // @offset $6C
    Speed: Single; // @offset $74
    NormalMapLibMaterialName: AnsiString; // @offset $78
    DiffuseMapLibMaterialName: AnsiString; // @offset $7C
    Width: Single; // @offset $80
    Height: Single; // @offset $84
    Offset: Single; // @offset $88
    LayerCount: Integer; // @offset $8C
    CustomEnable: Boolean; // @offset $90
    CustomShaderID: Integer; // @offset $94
    CustomUniforms: TXDynamicUniforms; // @offset $98
    CustomReflection: Boolean; // @offset $9C
    CustomReflectionUnit: Integer; // @offset $A0
    CustomLibMaterialName: AnsiString; // @offset $A4
    CustomTexCoord: Boolean; // @offset $A8
    CustomTexCoordScale: Single; // @offset $AC
    CustomTexReflectMatrix: Boolean; // @offset $B0
    CustomTexReflectMatrixUnit: Integer; // @offset $B4
    CustomUseUniforms: Boolean; // @offset $B8
    HeightMapEnable: Boolean; // @offset $B9
    HeightMapTexUnit: Integer; // @offset $BC
    ShadowMapEnable: Boolean; // @offset $C0
    ShaderUniforms: TXWaterUniforms; // @offset $C4
    MirrorTexUnit: Integer; // @offset $C8
    NormalTexUnit: Integer; // @offset $CC
    DiffuseTexUnit: Integer; // @offset $D0
    BlendingMode: TBlendingMode; // @offset $D4
    DiffuseTexScale0: TVector; // @offset $D8
    DiffuseTexScale1: TVector; // @offset $E8
    TextureCombiners: AnsiString; // @offset $F8
    procedure ToParserStruct(Node: TOSWParserStruct); // @unbound
  end;

  TXWaterCollection = class(TObject) // @size $28
  public
    function IndexOf(const Name: AnsiString): Integer; overload; // @addr $8534E4 @identity IndexOfByName
    function Get(const Name: AnsiString): TXWaterItem; overload; // @addr $853558 @identity GetByName
    function Get(Index: Integer): TXWaterItem; overload; // @addr $853530
    function IndexOf(Item: TXWaterItem): Integer; overload; // @addr $8534D8
    procedure Clear; // @addr $8534CC
    function Count: Integer; // @addr $8534C4
    function Add: TXWaterItem; // @addr $8534A0
    procedure LoadFromFile(const FileName: AnsiString); // @addr $853448
    destructor Destroy; override; // @addr $85340C
    constructor Create; // @addr $853390
    procedure FromParserStruct(Node: TOSWParserStruct); // @addr $853150
  public
    Items: TPersistentObjectList; // @offset $04
    Materials: TOSWMaterialLibrary; // @offset $08
    MaterialLibraryFileName: AnsiString; // @offset $0C
    DefaultWaterIndex: Integer; // @offset $10
    Tag: Integer; // @offset $14
    VertexProgramFileName: AnsiString; // @offset $18
    FragmentProgramFileName: AnsiString; // @offset $1C
    VertexProgramLODFileName: AnsiString; // @offset $20
    FragmentProgramLODFileName: AnsiString; // @offset $24
    procedure ToParserStruct(Node: TOSWParserStruct); // @unbound
    procedure SaveToFile(const FileName: AnsiString); // @unbound
    procedure Delete(Index: Integer); // @unbound
    function Insert(Index: Integer): TXWaterItem; // @unbound
    function Remove(Item: TXWaterItem): Integer; // @unbound
  end;

const
  cTXWaterReflectionMode: array[TXWaterReflectionMode] of AnsiString = ('wrmLow', 'wrmMedium', 'wrmHigh', 'wrmUltra'); // @addr $8FAB7C @indirect $8FBDEC

var
  vWaterQuadsRenderCount: Integer = 0; // @addr $8FAB8C @indirect $8FCBE4

implementation

uses SysUtils, OSWScene, XMap, XRenderer, XTerrain, XTerrainData, XHorizonRender, XShadowMap, XRenderPool, OSWApplicationFileIO;

var
  WaterReflectionPlane: TVector4d = (0, 0, 0, 1); // @addr $8FAB90

function TXWaterManager.GetCurrentWater: TXWaterItem;
begin
  Result := Current;
end;

{ @routine $851BDC TXWaterManager_SetCurrentWater }
procedure TXWaterManager.SetCurrentWater(Value: TXWaterItem);
begin
  Current := Value;
  if Assigned(Current) then Current.SetupWaterShader(Shader) else Shader.SetDefaultProgram;
  Shader.UseReflection := GetCurrentClipPlane;
end;
{ @end $851BDC }

{ @routine $851C0C TXWaterManager_GetCurrentWaterName }
function TXWaterManager.GetCurrentWaterName: AnsiString;
begin
  if Assigned(Current) then Result := Current.Name else Result := '';
end;
{ @end $851C0C }

{ @routine $851C34 TXWaterManager_SetCurrentWaterName }
procedure TXWaterManager.SetCurrentWaterName(const Name: AnsiString);
begin
  SetCurrentWater(Collection.Get(Name));
end;
{ @end $851C34 }

{ @routine $851C50 TXWaterManager_GetCurrentWaterIndex }
function TXWaterManager.GetCurrentWaterIndex: Integer;
begin
  Result := Collection.IndexOf(Current);
end;
{ @end $851C50 }

{ @routine $851C5C TXWaterManager_SetCurrentWaterIndex }
procedure TXWaterManager.SetCurrentWaterIndex(Index: Integer);
begin
  SetCurrentWater(Collection.Get(Index));
end;
{ @end $851C5C }

{ @routine $851C78 TXWaterManager_GetCurrentWaterWidth }
function TXWaterManager.GetCurrentWaterWidth: Single;
begin
  if Assigned(Current) then Result := Current.Width else Result := 1;
end;
{ @end $851C78 }

{ @routine $851C98 TXWaterManager_GetCurrentWaterHeight }
function TXWaterManager.GetCurrentWaterHeight: Single;
begin
  if Assigned(Current) then Result := Current.Height else Result := 1;
end;
{ @end $851C98 }

{ @routine $851CB8 TXWaterManager_GetCurrentWaterOffset }
function TXWaterManager.GetCurrentWaterOffset: Single;
begin
  if Assigned(Current) then Result := Current.Offset else Result := 0.5;
end;
{ @end $851CB8 }

{ @routine $851CD8 TXWaterManager_GetCurrentWaterAlpha }
function TXWaterManager.GetCurrentWaterAlpha: Single;
begin
  if Assigned(Current) then Result := (Current.MaxAlpha - Current.MinAlpha) * 0.5 else Result := 1;
end;
{ @end $851CD8 }

{ @routine $851D04 TXWaterManager_SetReflectionMode }
procedure TXWaterManager.SetReflectionMode(Value: TXWaterReflectionMode);
begin
  Quality := Value;
  if ReflectionObject <> nil then TXRenderPoolItem(ReflectionObject).SetMaxDist(GetCurrentMaxDist);
  Shader.UseReflection := GetCurrentClipPlane;
  PrepareReflectionObjects;
end;
{ @end $851D04 }

{ @routine $851D44 TXWaterManager_SetMap }
procedure TXWaterManager.SetMap(Value: TObject);
begin
  Map := Value;
  if (Map <> nil) and (TXMap(Map).GetRenderTree <> nil) and (TXMap(Map).GetRenderTree.FShadowMap <> nil) then
    Shader.LightShader := TXMap(Map).GetRenderTree.FShadowMap.LightShader
  else
    Shader.LightShader := nil;
  PrepareReflectionObjects;
end;
{ @end $851D44 }

{ @routine $851D84 TXWaterManager_PrepareReflectionObjects }
procedure TXWaterManager.PrepareReflectionObjects;
var
  RenderTree: TXRenderTree;
begin
  if Map <> nil then
  begin
    RenderTree := TXMap(Map).GetRenderTree;
    if RenderTree = nil then Exit;
    Shader.ReflectionObjectsClear;
    case Quality of
      wrmLow, wrmMedium:
        Shader.ReflectionObjectsAdd(RenderTree.Environment);
      wrmHigh:
        begin
          Shader.ReflectionObjectsAdd(RenderTree.Environment);
          Shader.ReflectionObjectsAdd(RenderTree.FTerrain);
          Shader.ReflectionObjectsAdd(RenderTree.FSpacePartition);
        end;
      wrmUltra:
        begin
          Shader.ReflectionObjectsAdd(RenderTree.Environment);
          Shader.ReflectionObjectsAdd(RenderTree.FTerrain);
          Shader.ReflectionObjectsAdd(RenderTree.FSpacePartition);
          Shader.ReflectionObjectsAdd(RenderTree.FTracerRenderer);
          Shader.ReflectionObjectsAdd(RenderTree.FThorRenderer);
          Shader.ReflectionObjectsAdd(RenderTree.FFountainRenderer);
          Shader.ReflectionObjectsAdd(RenderTree.FFireRenderer);
          Shader.ReflectionObjectsAdd(RenderTree.FTrailRenderer);
          Shader.ReflectionObjectsAdd(RenderTree.FAtmosphereRenderer);
          Shader.ReflectionObjectsAdd(RenderTree.FParticleRenderer);
          Shader.ReflectionObjectsAdd(RenderTree.FSpriteRenderer);
          Shader.ReflectionObjectsAdd(RenderTree.FAnimatedSpriteRenderer);
        end;
    end;
  end;
end;
{ @end $851D84 }

{ @routine $851F18 TXWaterManager_Create }
constructor TXWaterManager.Create;
begin
  Collection := TXWaterCollection.Create;
  Current := nil;
  Shader := TXWaterShader.Create(nil);
  Shader.SetMaterialLibrary(Collection.Materials);
  ReflectionObject := nil;
  Map := nil;
  SetReflectionMode(wrmLow);
  LastFrame := -1;
end;
{ @end $851F18 }

{ @routine $851F94 TXWaterManager_Destroy }
destructor TXWaterManager.Destroy;
begin
  Shader.Free;
  Current := nil;
  Collection.Free;
  inherited Destroy;
end;
{ @end $851F94 }

{ @routine $851FD0 TXWaterManager_DoProgress }
procedure TXWaterManager.DoProgress(Sender: TObject; const DeltaTime, NewTime: Double);
begin
  Shader.Time := NewTime;
end;
{ @end $851FD0 }

procedure TXWaterManager.SaveToFile(const FileName: AnsiString);
begin
  Collection.SaveToFile(FileName);
end;

{ @routine $851FEC TXWaterManager_LoadFromFile }
procedure TXWaterManager.LoadFromFile(const FileName: AnsiString);
begin
  Collection.LoadFromFile(FileName);
  if (Length(Collection.VertexProgramFileName) > 0) and (Length(Collection.FragmentProgramFileName) > 0) then
  begin
    Shader.LoadVertexProgram(Collection.VertexProgramFileName);
    Shader.LoadFragmentProgram(Collection.FragmentProgramFileName);
  end;
  Reset;
end;
{ @end $851FEC }

{ @routine $85203C TXWaterManager_SaveToBinStream }
procedure TXWaterManager.SaveToBinStream(Stream: TStream);
var
  Index: Integer;
begin
  if Assigned(Stream) then
  begin
    Index := Collection.IndexOf(Current);
    Stream.Write(Index, SizeOf(Index));
  end;
end;
{ @end $85203C }

{ @routine $852068 TXWaterManager_LoadFromBinStream }
procedure TXWaterManager.LoadFromBinStream(Stream: TStream);
var
  Index: Integer;
begin
  if Assigned(Stream) then
  begin
    Stream.Read(Index, SizeOf(Index));
    SetCurrentWaterIndex(Index);
  end;
end;
{ @end $852068 }

{ @routine $85208C TXWaterManager_Reset }
procedure TXWaterManager.Reset;
begin
  SetCurrentWaterIndex(Collection.DefaultWaterIndex);
  LastFrame := -1;
end;
{ @end $85208C }

{ @routine $8520A8 TXWaterManager_DoWaterShaderApply }
procedure TXWaterManager.DoWaterShaderApply(Sender: TObject; var RCI: TRenderContextInfo);
var
  RenderTree: TXRenderTree;
  Terrain: TXTerrain;
  TerrainData: TXTerrainData;
begin
  if (Shader <> nil) and (not Shader.ShaderActive) then
  begin
    RenderTree := nil;
    Terrain := nil;
    TerrainData := nil;
    if Map <> nil then
    begin
      RenderTree := TXMap(Map).GetRenderTree;
      Terrain := TXMap(Map).GetTerrain;
      if Terrain <> nil then
        TerrainData := Terrain.TerrainData;
    end;
    if TerrainData <> nil then
      WaterReflectionPlane[1] := TerrainData.GetMinHeight;
    Shader.ReflectionClipPlane := WaterReflectionPlane;
    if (RenderTree <> nil) and (RenderTree.FHorizon <> nil) and RenderTree.FHorizon.FEnabled then
      Shader.ReflectionDistance := RenderTree.FHorizon.GetHDepthOfView
    else if (RCI.Scene <> nil) and (TOSWScene(RCI.Scene).CurrentCamera <> nil) then
      Shader.ReflectionDistance := TOSWScene(RCI.Scene).CurrentCamera.DepthOfView;
    if (Map <> nil) and (TerrainData <> nil) and (Current <> nil) and Current.HeightMapEnable then
    begin
      Shader.HeightMapTexture := TerrainData.GetHMapTexture;
      Shader.HMapTarget := TerrainData.TextureTarget;
      Shader.HMapWidth := TXMap(Map).FWidth;
      Shader.HMapHeight := TXMap(Map).FHeight;
      Shader.HMapMin := TerrainData.GetMinHeight;
      Shader.HMapMax := TerrainData.GetMaxHeight;
    end
    else Shader.HeightMapTexture := nil;
    if (RenderTree <> nil) and (Current <> nil) and Current.ShadowMapEnable then
      Shader.ShadowMap := RenderTree.FShadowMap
    else Shader.ShadowMap := nil;
    RCI.States.ApplyShader(Shader, @RCI, Self);
  end;
end;
{ @end $8520A8 }

{ @routine $85224C TXWaterManager_DoWaterShaderUnApply }
procedure TXWaterManager.DoWaterShaderUnApply(Sender: TObject; var RCI: TRenderContextInfo);
begin
  if (Shader <> nil) and Shader.ShaderActive then RCI.States.UnApplyShader(Shader, @RCI);
end;
{ @end $85224C }

{$IFDEF CPUX86_64}{$IFDEF FPC}
procedure TXWaterManager.RenderMirrorIfVisible(var RCI: TRenderContextInfo);
begin
  if (vWaterQuadsRenderCount <= 0) or (Shader = nil) then
  begin
    if Shader <> nil then
      Shader.ReflectionActive := False;
    Exit;
  end;
  if Shader.GetGLSLEnable and Shader.GetGLFBOSupport then
  begin
    if (RCI.Buffer <> nil) and (TOSWSceneBuffer(RCI.Buffer).FFrameCount <> LastFrame) then
    begin
      LastFrame := TOSWSceneBuffer(RCI.Buffer).FFrameCount;
      Shader.DoRenderMirrorTexture(RCI);
    end
    else
      Shader.ReflectionActive := False;
  end;
end;
{$ENDIF}{$ENDIF}

{ @routine $852264 TXWaterManager_GetCurrentMaxDist }
function TXWaterManager.GetCurrentMaxDist: Single;
begin
  if Quality = wrmLow then Result := Collection.Tag else Result := 512;
end;
{ @end $852264 }

{ @routine $852284 TXWaterManager_GetCurrentClipPlane }
function TXWaterManager.GetCurrentClipPlane: Boolean;
begin
  if (Quality = wrmLow) or (Quality = wrmMedium) then Result := False else Result := True;
end;
{ @end $852284 }

{ @routine $852298 TXWaterItem_FromParserStruct }
procedure TXWaterItem.FromParserStruct(Node: TOSWParserStruct);
var
  Child: TOSWParserStruct;
begin
  Name := Node.ReadAsString('Name', '');
  MaxDepth := Node.ReadAsSingle('MaxDepth', 0);
  MinDepth := Node.ReadAsSingle('MinDepth', 0);
  MaxAlpha := Node.ReadAsSingle('MaxAlpha', 0);
  MinAlpha := Node.ReadAsSingle('MinAlpha', 0);
  DeepColor := Node.ReadAsColor('DeepColor', VectorMake(0, 0, 0, 0.5), 4);
  ShallowColor := Node.ReadAsColor('ShallowColor', VectorMake(0, 0, 0, 0.5), 4);
  ReflectionAmount := Node.ReadAsSingle('ReflectionAmount', 0);
  WaterAmount := Node.ReadAsSingle('WaterAmount', 0);
  FresnelPower := Node.ReadAsSingle('FresnelPower', 0);
  FresnelBias := Node.ReadAsSingle('FresnelBias', 0);
  HDRMultiplier := Node.ReadAsSingle('HDRMultiplier', 0);
  WaveFreq := Node.ReadAsSingle('WaveFreq', 0);
  WaveAmp := Node.ReadAsSingle('WaveAmp', 0);
  DistFactor := Node.ReadAsSingle('DistFactor', 0);
  BumpFactor := Node.ReadAsSingle('BumpFactor', 0);
  TexScaleS := Node.ReadAsSingle('TexScaleS', 0);
  TexScaleT := Node.ReadAsSingle('TexScaleT', 0);
  WaveDir0 := Node.ReadAsVector2f('WaveDir0', Vector2fMake(-1, 0));
  WaveDir1 := Node.ReadAsVector2f('WaveDir1', Vector2fMake(-0.7, 0.7));
  Speed := Node.ReadAsSingle('Speed', 0);
  NormalMapLibMaterialName := Node.ReadAsString('NormalMapLibMaterialName', '');
  DiffuseMapLibMaterialName := Node.ReadAsString('DiffuseMapLibMaterialName', '');
  Width := Node.ReadAsSingle('Width', 0);
  Height := Node.ReadAsSingle('Height', 0);
  Offset := Node.ReadAsSingle('Offset', 0);
  LayerCount := Node.ReadAsInteger('LayerCount', 0);
  CustomEnable := Node.ReadAsBoolean('CustomEnable', CustomEnable);
  CustomShaderID := Node.ReadAsInteger('CustomShaderID', CustomShaderID);
  Child := Node.GetChild('CustomUniforms');
  if Assigned(Child) then CustomUniforms.LoadFromStruct(Child);
  CustomReflection := Node.ReadAsBoolean('CustomReflection', CustomReflection);
  CustomReflectionUnit := Node.ReadAsInteger('CustomReflectionUnit', CustomReflectionUnit);
  CustomLibMaterialName := Node.ReadAsString('CustomLibMaterialName', CustomLibMaterialName);
  CustomTexCoord := Node.ReadAsBoolean('CustomTexCoord', CustomTexCoord);
  CustomTexCoordScale := Node.ReadAsSingle('CustomTexCoordScale', CustomTexCoordScale);
  CustomTexReflectMatrix := Node.ReadAsBoolean('CustomTexReflectMatrix', CustomTexReflectMatrix);
  CustomTexReflectMatrixUnit := Node.ReadAsInteger('CustomTexReflectMatrixUnit', CustomTexReflectMatrixUnit);
  CustomUseUniforms := Node.ReadAsBoolean('CustomUseUniforms', CustomUseUniforms);
  HeightMapEnable := Node.ReadAsBoolean('HeightMapEnable', HeightMapEnable);
  HeightMapTexUnit := Node.ReadAsInteger('HeightMapTexUnit', HeightMapTexUnit);
  ShadowMapEnable := Node.ReadAsBoolean('ShadowMapEnable', ShadowMapEnable);
  Child := Node.GetChild('ShaderUniforms');
  if Assigned(Child) then ShaderUniforms.LoadFromStruct(Child);
  MirrorTexUnit := Node.ReadAsInteger('MirrorTexUnit', MirrorTexUnit);
  NormalTexUnit := Node.ReadAsInteger('NormalTexUnit', NormalTexUnit);
  DiffuseTexUnit := Node.ReadAsInteger('DiffuseTexUnit', DiffuseTexUnit);
  BlendingMode := TBlendingMode(GetEnumByName(cTBlendingMode, Node.ReadAsString('BlendingMode', ''), Ord(BlendingMode)));
  DiffuseTexScale0 := Node.ReadAsVector('DiffuseTexScale0', DiffuseTexScale0, 4);
  DiffuseTexScale1 := Node.ReadAsVector('DiffuseTexScale1', DiffuseTexScale1, 4);
  TextureCombiners := Node.ReadAsStrings('TextureCombiners', TextureCombiners, True);
end;
{ @end $852298 }

procedure TXWaterItem.ToParserStruct(Node: TOSWParserStruct);
begin
  Node.WriteAsString('Name', Name);
  Node.WriteAsSingle('MaxDepth', MaxDepth);
  Node.WriteAsSingle('MinDepth', MinDepth);
  Node.WriteAsSingle('MaxAlpha', MaxAlpha);
  Node.WriteAsSingle('MinAlpha', MinAlpha);
  Node.WriteAsColor('DeepColor', DeepColor, 4);
  Node.WriteAsColor('ShallowColor', ShallowColor, 4);
  Node.WriteAsSingle('ReflectionAmount', ReflectionAmount);
  Node.WriteAsSingle('WaterAmount', WaterAmount);
  Node.WriteAsSingle('FresnelPower', FresnelPower);
  Node.WriteAsSingle('FresnelBias', FresnelBias);
  Node.WriteAsSingle('HDRMultiplier', HDRMultiplier);
  Node.WriteAsSingle('WaveFreq', WaveFreq);
  Node.WriteAsSingle('WaveAmp', WaveAmp);
  Node.WriteAsSingle('DistFactor', DistFactor);
  Node.WriteAsSingle('BumpFactor', BumpFactor);
  Node.WriteAsSingle('TexScaleS', TexScaleS);
  Node.WriteAsSingle('TexScaleT', TexScaleT);
  Node.WriteAsVector2f('WaveDir0', WaveDir0);
  Node.WriteAsVector2f('WaveDir1', WaveDir1);
  Node.WriteAsSingle('Speed', Speed);
  Node.WriteAsString('NormalMapLibMaterialName', NormalMapLibMaterialName);
  Node.WriteAsString('DiffuseMapLibMaterialName', DiffuseMapLibMaterialName);
  Node.WriteAsSingle('Width', Width);
  Node.WriteAsSingle('Height', Height);
  Node.WriteAsSingle('Offset', Offset);
  Node.WriteAsInteger('LayerCount', LayerCount);
  Node.WriteAsBoolean('CustomEnable', CustomEnable);
  Node.WriteAsInteger('CustomShaderID', CustomShaderID);
  CustomUniforms.SaveToStruct(Node.AddChild('CustomUniforms'));
  Node.WriteAsBoolean('CustomReflection', CustomReflection);
  Node.WriteAsInteger('CustomReflectionUnit', CustomReflectionUnit);
  Node.WriteAsString('CustomLibMaterialName', CustomLibMaterialName);
  Node.WriteAsBoolean('CustomTexCoord', CustomTexCoord);
  Node.WriteAsSingle('CustomTexCoordScale', CustomTexCoordScale);
  Node.WriteAsBoolean('CustomTexReflectMatrix', CustomTexReflectMatrix);
  Node.WriteAsInteger('CustomTexReflectMatrixUnit', CustomTexReflectMatrixUnit);
  Node.WriteAsBoolean('CustomUseUniforms', CustomUseUniforms);
  Node.WriteAsBoolean('HeightMapEnable', HeightMapEnable);
  Node.WriteAsInteger('HeightMapTexUnit', HeightMapTexUnit);
  Node.WriteAsBoolean('ShadowMapEnable', ShadowMapEnable);
  ShaderUniforms.SaveToStruct(Node.AddChild('ShaderUniforms'));
  Node.WriteAsInteger('MirrorTexUnit', MirrorTexUnit);
  Node.WriteAsInteger('NormalTexUnit', NormalTexUnit);
  Node.WriteAsInteger('DiffuseTexUnit', DiffuseTexUnit);
  Node.WriteAsString('BlendingMode', cTBlendingMode[Ord(BlendingMode)]);
  Node.WriteAsVector('DiffuseTexScale0', DiffuseTexScale0, 4);
  Node.WriteAsVector('DiffuseTexScale1', DiffuseTexScale1, 4);
  Node.WriteAsStrings('TextureCombiners', TextureCombiners, True);
end;

{ @routine $852C7C TXWaterItem_Create }
constructor TXWaterItem.Create;
begin
  inherited Create;
  Name := '';
  MaxDepth := 1;
  MinDepth := 0;
  MaxAlpha := 1;
  MinAlpha := 0;
  DeepColor := VectorMake(0, 0, 0, 0.5);
  ShallowColor := VectorMake(0, 0, 0, 0.5);
  ReflectionAmount := 0.4;
  WaterAmount := 0.3;
  FresnelPower := 4;
  FresnelBias := 0.1;
  HDRMultiplier := 0.5;
  WaveFreq := 1;
  WaveAmp := 0.05;
  DistFactor := 2;
  BumpFactor := 0.02;
  TexScaleS := 0.4;
  TexScaleT := 0.8;
  WaveDir0 := Vector2fMake(-1, 0);
  WaveDir1 := Vector2fMake(-0.7, 0.7);
  Speed := 1;
  NormalMapLibMaterialName := '';
  DiffuseMapLibMaterialName := '';
  Width := 1;
  Height := 1;
  Offset := 0.5;
  LayerCount := 1;
  CustomEnable := False;
  CustomShaderID := 0;
  CustomUniforms := TXDynamicUniforms.Create;
  CustomReflection := False;
  CustomReflectionUnit := 0;
  CustomLibMaterialName := '';
  CustomTexCoord := True;
  CustomTexCoordScale := 1;
  CustomTexReflectMatrix := False;
  CustomTexReflectMatrixUnit := 0;
  CustomUseUniforms := False;
  HeightMapEnable := False;
  HeightMapTexUnit := 2;
  ShadowMapEnable := False;
  ShaderUniforms := TXWaterUniforms.Create;
  MirrorTexUnit := 0;
  NormalTexUnit := 1;
  DiffuseTexUnit := 0;
  BlendingMode := bmTransparency;
  DiffuseTexScale0 := VectorMake(0.8, 0.8, 0.05, 0.05);
  DiffuseTexScale1 := VectorMake(1.6, 1.6, 0.15, 0.0165);
  TextureCombiners := 'Tex0:=Tex1*Tex0;'#13#10'Tex1:=Tex0+Col;';
end;
{ @end $852C7C }

{ @routine $852F20 TXWaterItem_Destroy }
destructor TXWaterItem.Destroy;
begin
  CustomUniforms.Free;
  ShaderUniforms.Free;
  inherited Destroy;
end;
{ @end $852F20 }

{ @routine $852F5C TXWaterItem_SetupWaterShader }
procedure TXWaterItem.SetupWaterShader(Shader: TXWaterShader);
begin
  if Assigned(Shader) then
  begin
    Shader.MaxDepth := MaxDepth;
    Shader.MinDepth := MinDepth;
    Shader.MaxAlpha := MaxAlpha;
    Shader.MinAlpha := MinAlpha;
    Shader.DeepColor := DeepColor;
    Shader.ShallowColor := ShallowColor;
    Shader.ReflectionAmount := ReflectionAmount;
    Shader.WaterAmount := WaterAmount;
    Shader.FresnelPower := FresnelPower;
    Shader.FresnelBias := FresnelBias;
    Shader.HDRMultiplier := HDRMultiplier;
    Shader.WaveFreq := WaveFreq;
    Shader.WaveAmp := WaveAmp;
    Shader.DistFactor := DistFactor;
    Shader.BumpFactor := BumpFactor;
    Shader.TexScaleS := TexScaleS;
    Shader.TexScaleT := TexScaleT;
    Shader.WaveDir0 := WaveDir0;
    Shader.WaveDir1 := WaveDir1;
    Shader.Speed := Speed;
    Shader.SetNormalMapLibMaterialName(NormalMapLibMaterialName);
    Shader.SetDiffuseMapLibMaterialName(DiffuseMapLibMaterialName);
    Shader.CustomEnable := CustomEnable;
    Shader.CustomShaderID := CustomShaderID;
    Shader.CustomUniforms.Assign(CustomUniforms);
    Shader.CustomReflection := CustomReflection;
    Shader.CustomReflectionUnit := CustomReflectionUnit;
    Shader.SetCustomLibMaterialName(CustomLibMaterialName);
    Shader.CustomTexCoord := CustomTexCoord;
    Shader.CustomTexCoordScale := CustomTexCoordScale;
    Shader.CustomTexReflectMatrix := CustomTexReflectMatrix;
    Shader.CustomTexReflectMatrixUnit := CustomTexReflectMatrixUnit;
    Shader.CustomUseUniforms := CustomUseUniforms;
    Shader.HeightMapTexUnit := HeightMapTexUnit;
    Shader.ShaderUniforms.Assign(ShaderUniforms);
    Shader.MirrorTexUnit := MirrorTexUnit;
    Shader.NormalTexUnit := NormalTexUnit;
    Shader.DiffuseTexUnit := DiffuseTexUnit;
    Shader.BlendingMode := BlendingMode;
    Shader.DiffuseTexScale0 := DiffuseTexScale0;
    Shader.DiffuseTexScale1 := DiffuseTexScale1;
    Shader.TextureCombiners := TextureCombiners;
  end;
end;
{ @end $852F5C }

{ @routine $853150 TXWaterCollection_FromParserStruct }
procedure TXWaterCollection.FromParserStruct(Node: TOSWParserStruct);
var
  I: Integer;
  Waters, Child: TOSWParserStruct;
begin
  Clear;
  Waters := Node.GetChild('waters');
  if Assigned(Waters) then
    for I := 0 to Waters.GetCount - 1 do
    begin
      Child := Waters.GetChildByIndex(I);
      Add.FromParserStruct(Child);
    end;
  MaterialLibraryFileName := Node.ReadAsString('MaterialLibraryFileName', '');
  Materials.LoadFromTextFile(MaterialLibraryFileName);
  DefaultWaterIndex := Node.ReadAsInteger('DefaultWaterIndex', 0);
  Tag := Node.ReadAsInteger('Tag', 0);
  VertexProgramFileName := Node.ReadAsString('VertexProgramFileName', '');
  FragmentProgramFileName := Node.ReadAsString('FragmentProgramFileName', '');
  VertexProgramLODFileName := Node.ReadAsString('VertexProgramLODFileName', '');
  FragmentProgramLODFileName := Node.ReadAsString('FragmentProgramLODFileName', '');
end;
{ @end $853150 }

procedure TXWaterCollection.ToParserStruct(Node: TOSWParserStruct);
var
  I: Integer;
  Waters, Child: TOSWParserStruct;
begin
  Waters := Node.AddChild('waters');
  for I := 0 to Count - 1 do
  begin
    Child := Waters.AddChild('*');
    Get(I).ToParserStruct(Child);
  end;
  Node.WriteAsString('MaterialLibraryFileName', MaterialLibraryFileName);
  Node.WriteAsInteger('DefaultWaterIndex', DefaultWaterIndex);
  Node.WriteAsInteger('Tag', Tag);
  Node.WriteAsString('VertexProgramFileName', VertexProgramFileName);
  Node.WriteAsString('FragmentProgramFileName', FragmentProgramFileName);
  Node.WriteAsString('VertexProgramLODFileName', VertexProgramLODFileName);
  Node.WriteAsString('FragmentProgramLODFileName', FragmentProgramLODFileName);
end;

{ @routine $853390 TXWaterCollection_Create }
constructor TXWaterCollection.Create;
begin
  Items := TPersistentObjectList.Create;
  Materials := TOSWMaterialLibrary.Create(nil);
  MaterialLibraryFileName := '';
  DefaultWaterIndex := 0;
  VertexProgramFileName := '';
  FragmentProgramFileName := '';
  VertexProgramLODFileName := '';
  FragmentProgramLODFileName := '';
end;
{ @end $853390 }

{ @routine $85340C TXWaterCollection_Destroy }
destructor TXWaterCollection.Destroy;
begin
  Clear;
  Items.Free;
  Materials.Free;
  inherited Destroy;
end;
{ @end $85340C }

procedure TXWaterCollection.SaveToFile(const FileName: AnsiString);
var
  Parser: TOSWParserEx;
begin
  if FileName <> '' then
  begin
    Parser := TOSWParserEx.Create;
    try
      ToParserStruct(Parser.AddSection(nil, '', '', ''));
      Parser.SaveToFile(FileName);
    finally
      Parser.Free;
    end;
  end;
end;

{ @routine $853448 TXWaterCollection_LoadFromFile }
procedure TXWaterCollection.LoadFromFile(const FileName: AnsiString);
var
  Parser: TOSWParserEx;
begin
  if FileStreamExists(FileName) then
  begin
    Parser := TOSWParserEx.Create;
    try
      Parser.LoadFromFile(FileName);
      if Parser.GetSection(0) <> nil then FromParserStruct(Parser.GetSection(0));
    finally
      Parser.Free;
    end;
  end;
end;
{ @end $853448 }

{ @routine $8534A0 TXWaterCollection_Add }
function TXWaterCollection.Add: TXWaterItem;
begin
  Result := TXWaterItem.Create;
  Items.Add(Result);
end;
{ @end $8534A0 }

procedure TXWaterCollection.Delete(Index: Integer);
begin
  if Assigned(Get(Index)) then
  begin
    Get(Index).Free;
    Items.Delete(Index);
  end;
end;

function TXWaterCollection.Insert(Index: Integer): TXWaterItem;
begin
  Result := TXWaterItem.Create;
  Items.Insert(Index, Result);
end;

function TXWaterCollection.Remove(Item: TXWaterItem): Integer;
begin
  Result := Items.RemoveAndFree(Item);
end;

{ @routine $8534C4 TXWaterCollection_Count }
function TXWaterCollection.Count: Integer;
begin
  Result := Items.Count;
end;
{ @end $8534C4 }

{ @routine $8534CC TXWaterCollection_Clear }
procedure TXWaterCollection.Clear;
begin
  Items.Clean;
end;
{ @end $8534CC }

{ @routine $8534D8 TXWaterCollection_IndexOf }
function TXWaterCollection.IndexOf(Item: TXWaterItem): Integer;
begin
  Result := Items.IndexOf(Item);
end;
{ @end $8534D8 }

{ @routine $8534E4 TXWaterCollection_IndexOfByName }
function TXWaterCollection.IndexOf(const Name: AnsiString): Integer; // @identity IndexOfByName
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to Count - 1 do
    if SameText(TXWaterItem(Items[I]).Name, Name) then
    begin
      Result := I;
      Break;
    end;
end;
{ @end $8534E4 }

{ @routine $853530 TXWaterCollection_Get }
function TXWaterCollection.Get(Index: Integer): TXWaterItem;
begin
  if (Index >= 0) and (Index < Count) then Result := TXWaterItem(Items[Index])
  else Result := nil;
end;
{ @end $853530 }

{ @routine $853558 TXWaterCollection_GetByName }
function TXWaterCollection.Get(const Name: AnsiString): TXWaterItem; // @identity GetByName
begin
  Result := Get(IndexOf(Name));
end;
{ @end $853558 }

// @unit-initialization $8535BC
// @unit-finalization $853574
initialization
finalization
end.
