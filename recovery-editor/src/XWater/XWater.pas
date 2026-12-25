unit XWater;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWVectorTypes, OSWPersistentClasses, OSWSerializer, OSWTexture, XLightShader, XWaterShader;

type
  TXWaterManager = class;
  TXWaterItem = class;
  TXWaterCollection = class;
  TXWaterReflectionMode = (wrmLow, wrmMedium, wrmHigh, wrmUltra);

  TXWaterManager = class(TObject)
  public
    Quality: Integer;
    Collection: TXWaterCollection;
    Current: TXWaterItem;
    Shader: TXWaterShader;
    Member1122: TObject;
    Map: TObject;
    LastFrame: Integer;
    function GetCurrentWater: TXWaterItem; // @009CDFEC
    procedure SetCurrentWater(Item: TXWaterItem); // @009CDFF0
    function GetCurrentWaterName: string; // @009CE020
    procedure SetCurrentWaterName(const AName: string); // @009CE048
    function GetCurrentWaterIndex: Integer; // @009CE064
    procedure SetCurrentWaterIndex(Index: Integer); // @009CE070
    function GetCurrentWaterWidth: Single; // @009CE08C
    function GetCurrentWaterHeight: Single; // @009CE0AC
    function GetCurrentWaterOffset: Single; // @009CE0CC
    function GetCurrentWaterAlpha: Single; // @009CE0EC
    procedure SetReflectionMode(Value: TXWaterReflectionMode); // @009CE118
    procedure SetMap(AMap: TObject); // @009CE158
    procedure PrepareReflectionObjects; // @009CE198
    constructor Create; // @009CE32C
    destructor Destroy; override; // @009CE3A8
    procedure DoProgress(Sender: TObject; const DeltaTime, NewTime: Double); // @009CE3E4
    procedure SaveToFile(const S: string); // @009CE400
    procedure LoadFromFile(const AFileName: string); // @009CE40C
    procedure SaveToBinStream(Stream: TStream); // @009CE45C
    procedure LoadFromBinStream(Stream: TStream); // @009CE488
    procedure Reset; // @009CE4AC
    procedure DoWaterShaderApply(Sender: TObject; var rci: TRenderContextInfo); // @009CE4C8
    procedure DoWaterShadeRunApply(Sender: TObject; var rci: TRenderContextInfo); // @009CE66C
    function GetCurrentMaxDist: Single; // @009CE684
    function GetCurrentClipPlane: Boolean; // @009CE6A4
    property CurrentWater: TXWaterItem read GetCurrentWater write SetCurrentWater;
    property CurrentWaterName: string read GetCurrentWaterName write SetCurrentWaterName;
    property CurrentWaterIndex: Integer read GetCurrentWaterIndex write SetCurrentWaterIndex;
    property CurrentWaterWidth: Single read GetCurrentWaterWidth;
    property CurrentWaterHeight: Single read GetCurrentWaterHeight;
    property CurrentWaterOffset: Single read GetCurrentWaterOffset;
    property CurrentWaterAlpha: Single read GetCurrentWaterAlpha;
    property CurrentMaxDist: Single read GetCurrentMaxDist;
    property CurrentClipPlane: Boolean read GetCurrentClipPlane;
    property ReflectionMode: TXWaterReflectionMode write SetReflectionMode;
  end;

  TXWaterItem = class(TObject)
  public
    FName: string;
    FMaxDepth: Single;
    FMinDepth: Single;
    FMaxAlpha: Single;
    FMinAlpha: Single;
    DeepColor: TVector;
    ShallowColor: TVector;
    FReflectionAmount: Single;
    FWaterAmount: Single;
    FFresnelPower: Single;
    FFresnelBias: Single;
    FHDRMultiplier: Single;
    FWaveFreq: Single;
    FWaveAmp: Single;
    FDistFactor: Single;
    FBumpFactor: Single;
    FTexScaleS: Single;
    FTexScaleT: Single;
    WaveDir0: TVector2f;
    WaveDir1: TVector2f;
    FSpeed: Single;
    FNormalMapLibMaterialName: string;
    FDiffuseMapLibMaterialName: string;
    FWidth: Single;
    FHeight: Single;
    FOffset: Single;
    FLayerCount: Integer;
    FCustomEnable: Boolean;
    FCustomShaderID: Integer;
    FCustomUniforms: TXDynamicUniforms;
    FCustomReflection: Boolean;
    FCustomReflectionUnit: Integer;
    FCustomLibMaterialName: string;
    FCustomTexCoord: Boolean;
    FCustomTexCoordScale: Single;
    FCustomTexReflectMatrix: Boolean;
    FCustomTexReflectMatrixUnit: Integer;
    FCustomUseUniforms: Boolean;
    FHeightMapEnable: Boolean;
    FHeightMapTexUnit: Integer;
    FShadowMapEnable: Boolean;
    FShaderUniforms: TXWaterUniforms;
    FMirrorTexUnit: Integer;
    FNormalTexUnit: Integer;
    FDiffuseTexUnit: Integer;
    FBlendingMode: Byte;
    DiffuseTexScale0: TVector;
    DiffuseTexScale1: TVector;
    FTextureCombiners: string;
    procedure FromParserStruct(Node: TOSWParserStruct); // @009CE6B8
    procedure ToParserStruct(AParserStruct: TOSWParserStruct); // @009CF09C
    constructor Create; // @009CF880
    destructor Destroy; override; // @009CFB24
    procedure SetupWaterShader(Shader: TXWaterShader); // @009CFB60
    property BlendingMode: Byte read FBlendingMode write FBlendingMode;
    property BumpFactor: Single read FBumpFactor write FBumpFactor;
    property CustomEnable: Boolean read FCustomEnable write FCustomEnable;
    property CustomLibMaterialName: string read FCustomLibMaterialName write FCustomLibMaterialName;
    property CustomReflection: Boolean read FCustomReflection write FCustomReflection;
    property CustomReflectionUnit: Integer read FCustomReflectionUnit write FCustomReflectionUnit;
    property CustomShaderID: Integer read FCustomShaderID write FCustomShaderID;
    property CustomTexCoord: Boolean read FCustomTexCoord write FCustomTexCoord;
    property CustomTexCoordScale: Single read FCustomTexCoordScale write FCustomTexCoordScale;
    property CustomTexReflectMatrix: Boolean read FCustomTexReflectMatrix write FCustomTexReflectMatrix;
    property CustomTexReflectMatrixUnit: Integer read FCustomTexReflectMatrixUnit write FCustomTexReflectMatrixUnit;
    property CustomUniforms: TXDynamicUniforms read FCustomUniforms write FCustomUniforms;
    property CustomUseUniforms: Boolean read FCustomUseUniforms write FCustomUseUniforms;
    property DiffuseMapLibMaterialName: string read FDiffuseMapLibMaterialName write FDiffuseMapLibMaterialName;
    property DiffuseTexUnit: Integer read FDiffuseTexUnit write FDiffuseTexUnit;
    property DistFactor: Single read FDistFactor write FDistFactor;
    property FresnelBias: Single read FFresnelBias write FFresnelBias;
    property FresnelPower: Single read FFresnelPower write FFresnelPower;
    property HDRMultiplier: Single read FHDRMultiplier write FHDRMultiplier;
    property Height: Single read FHeight write FHeight;
    property HeightMapEnable: Boolean read FHeightMapEnable write FHeightMapEnable;
    property HeightMapTexUnit: Integer read FHeightMapTexUnit write FHeightMapTexUnit;
    property LayerCount: Integer read FLayerCount write FLayerCount;
    property MaxAlpha: Single read FMaxAlpha write FMaxAlpha;
    property MaxDepth: Single read FMaxDepth write FMaxDepth;
    property MinAlpha: Single read FMinAlpha write FMinAlpha;
    property MinDepth: Single read FMinDepth write FMinDepth;
    property MirrorTexUnit: Integer read FMirrorTexUnit write FMirrorTexUnit;
    property Name: string read FName write FName;
    property NormalMapLibMaterialName: string read FNormalMapLibMaterialName write FNormalMapLibMaterialName;
    property NormalTexUnit: Integer read FNormalTexUnit write FNormalTexUnit;
    property Offset: Single read FOffset write FOffset;
    property ReflectionAmount: Single read FReflectionAmount write FReflectionAmount;
    property ShaderUniforms: TXWaterUniforms read FShaderUniforms write FShaderUniforms;
    property ShadowMapEnable: Boolean read FShadowMapEnable write FShadowMapEnable;
    property Speed: Single read FSpeed write FSpeed;
    property TexScaleS: Single read FTexScaleS write FTexScaleS;
    property TexScaleT: Single read FTexScaleT write FTexScaleT;
    property TextureCombiners: string read FTextureCombiners write FTextureCombiners;
    property WaterAmount: Single read FWaterAmount write FWaterAmount;
    property WaveAmp: Single read FWaveAmp write FWaveAmp;
    property WaveFreq: Single read FWaveFreq write FWaveFreq;
    property Width: Single read FWidth write FWidth;
    property upWaterShader: TXWaterShader write SetupWaterShader;
  end;

  TXWaterCollection = class(TObject)
  public
    FItems: TPersistentObjectList;
    FMaterials: TOSWMaterialLibrary;
    FMaterialLibraryFileName: string;
    FDefaultWaterIndex: Integer;
    FTag: Integer;
    FVertexProgramFileName: string;
    FFragmentProgramFileName: string;
    FVertexProgramLODFileName: string;
    FFragmentProgramLODFileName: string;
    procedure FromParserStruct(AParserStruct: TOSWParserStruct); // @009CFD54
    procedure ToParserStruct(AParserStruct: TOSWParserStruct); // @009CFF94
    constructor Create; // @009D0144
    destructor Destroy; override; // @009D01C0
    procedure SaveToFile(const S: string); // @009D01FC
    procedure LoadFromFile(const S: string); // @009D0244
    function Add: TXWaterItem; // @009D029C
    procedure Delete(Index: Integer);
    function Insert(Index: Integer): TXWaterItem;
    function Remove(AWaterItem: TXWaterItem): Integer; // @009D02C0
    function Count: Integer; // @009D02CC
    procedure Clear; // @009D02D4
    function IndexOf(Item: TXWaterItem): Integer; overload; // @009D02E0
    function IndexOf(const AName: string): Integer; overload; // @009D02EC
    function Get(Index: Integer): TXWaterItem; overload; // @009D0338
    function Get(const AName: string): TXWaterItem; overload; // @009D0360
    property DefaultWaterIndex: Integer read FDefaultWaterIndex write FDefaultWaterIndex;
    property FField08: TOSWMaterialLibrary read FMaterials write FMaterials;
    property FragmentProgramFileName: string read FFragmentProgramFileName write FFragmentProgramFileName;
    property FragmentProgramLODFileName: string read FFragmentProgramLODFileName write FFragmentProgramLODFileName;
    property Items: TPersistentObjectList read FItems write FItems;
    property MaterialLibraryFileName: string read FMaterialLibraryFileName write FMaterialLibraryFileName;
    property Materials: TOSWMaterialLibrary read FMaterials write FMaterials;
    property Tag: Integer read FTag write FTag;
    property VertexProgramFileName: string read FVertexProgramFileName write FVertexProgramFileName;
    property VertexProgramLODFileName: string read FVertexProgramLODFileName write FVertexProgramLODFileName;
  end;

var
  ctXWaterReflectionMode: array[TXWaterReflectionMode] of string; // @00A2F21C

implementation

uses
  OSWState, OSWScene, OSWApplicationFileIO, XMap, XTerrainData, XHorizonRender, XRenderPool, XShadowMap, XRenderer, XTerrain;

function TXWaterManager.GetCurrentWater: TXWaterItem;
begin
  Result := TXWaterItem(Current);
end;

procedure TXWaterManager.SetCurrentWater(Item: TXWaterItem); {@009CDFF0}
begin
end;

function TXWaterManager.GetCurrentWaterName: string; {@009CE020}
begin
end;

procedure TXWaterManager.SetCurrentWaterName(const AName: string); {@009CE048}
begin
end;

function TXWaterManager.GetCurrentWaterIndex: Integer; {@009CE064}
begin
end;

procedure TXWaterManager.SetCurrentWaterIndex(Index: Integer); {@009CE070}
begin
end;

function TXWaterManager.GetCurrentWaterWidth: Single; {@009CE08C}
begin
end;

function TXWaterManager.GetCurrentWaterHeight: Single; {@009CE0AC}
begin
end;

function TXWaterManager.GetCurrentWaterOffset: Single; {@009CE0CC}
begin
end;

function TXWaterManager.GetCurrentWaterAlpha: Single; {@009CE0EC}
begin
end;

procedure TXWaterManager.SetReflectionMode(Value: TXWaterReflectionMode); {@009CE118}
begin
end;

procedure TXWaterManager.SetMap(AMap: TObject); {@009CE158}
begin
end;

procedure TXWaterManager.PrepareReflectionObjects; {@009CE198}
begin
end;

constructor TXWaterManager.Create; {@009CE32C}
begin
end;

destructor TXWaterManager.Destroy; {@009CE3A8}
begin
end;

procedure TXWaterManager.DoProgress(Sender: TObject; const DeltaTime, NewTime: Double); {@009CE3E4}
begin
end;

procedure TXWaterManager.SaveToFile(const S: string);
begin
  TXWaterCollection(Collection).SaveToFile(S);
end;

procedure TXWaterManager.LoadFromFile(const AFileName: string); {@009CE40C}
begin
end;

procedure TXWaterManager.SaveToBinStream(Stream: TStream); {@009CE45C}
begin
end;

procedure TXWaterManager.LoadFromBinStream(Stream: TStream); {@009CE488}
begin
end;

procedure TXWaterManager.Reset; {@009CE4AC}
begin
end;

procedure TXWaterManager.DoWaterShaderApply(Sender: TObject; var rci: TRenderContextInfo); {@009CE4C8}
begin
end;

procedure TXWaterManager.DoWaterShadeRunApply(Sender: TObject; var rci: TRenderContextInfo); {@009CE66C}
begin
end;

function TXWaterManager.GetCurrentMaxDist: Single; {@009CE684}
begin
end;

function TXWaterManager.GetCurrentClipPlane: Boolean; {@009CE6A4}
begin
end;

procedure TXWaterItem.FromParserStruct(Node: TOSWParserStruct); {@009CE6B8}
begin
end;

procedure TXWaterItem.ToParserStruct(AParserStruct: TOSWParserStruct);
begin
  AParserStruct.WriteAsString('Name', FName);
  AParserStruct.WriteAsSingle('MaxDepth', FMaxDepth);
  AParserStruct.WriteAsSingle('MinDepth', FMinDepth);
  AParserStruct.WriteAsSingle('MaxAlpha', FMaxAlpha);
  AParserStruct.WriteAsSingle('MinAlpha', FMinAlpha);
  AParserStruct.WriteAsColor('DeepColor', DeepColor);
  AParserStruct.WriteAsColor('ShallowColor', ShallowColor);
  AParserStruct.WriteAsSingle('ReflectionAmount', FReflectionAmount);
  AParserStruct.WriteAsSingle('WaterAmount', FWaterAmount);
  AParserStruct.WriteAsSingle('FresnelPower', FFresnelPower);
  AParserStruct.WriteAsSingle('FresnelBias', FFresnelBias);
  AParserStruct.WriteAsSingle('HDRMultiplier', FHDRMultiplier);
  AParserStruct.WriteAsSingle('WaveFreq', FWaveFreq);
  AParserStruct.WriteAsSingle('WaveAmp', FWaveAmp);
  AParserStruct.WriteAsSingle('DistFactor', FDistFactor);
  AParserStruct.WriteAsSingle('BumpFactor', FBumpFactor);
  AParserStruct.WriteAsSingle('TexScaleS', FTexScaleS);
  AParserStruct.WriteAsSingle('TexScaleT', FTexScaleT);
  AParserStruct.WriteAsVector2f('WaveDir0', WaveDir0);
  AParserStruct.WriteAsVector2f('WaveDir1', WaveDir1);
  AParserStruct.WriteAsSingle('Speed', FSpeed);
  AParserStruct.WriteAsString('NormalMapLibMaterialName', FNormalMapLibMaterialName);
  AParserStruct.WriteAsString('DiffuseMapLibMaterialName', FDiffuseMapLibMaterialName);
  AParserStruct.WriteAsSingle('Width', FWidth);
  AParserStruct.WriteAsSingle('Height', FHeight);
  AParserStruct.WriteAsSingle('Offset', FOffset);
  AParserStruct.WriteAsInteger('LayerCount', FLayerCount);
  AParserStruct.WriteAsBoolean('CustomEnable', FCustomEnable);
  AParserStruct.WriteAsInteger('CustomShaderID', FCustomShaderID);
  FCustomUniforms.SaveToStruct(AParserStruct.AddChild('CustomUniforms'));
  AParserStruct.WriteAsBoolean('CustomReflection', FCustomReflection);
  AParserStruct.WriteAsInteger('CustomReflectionUnit', FCustomReflectionUnit);
  AParserStruct.WriteAsString('CustomLibMaterialName', FCustomLibMaterialName);
  AParserStruct.WriteAsBoolean('CustomTexCoord', FCustomTexCoord);
  AParserStruct.WriteAsSingle('CustomTexCoordScale', FCustomTexCoordScale);
  AParserStruct.WriteAsBoolean('CustomTexReflectMatrix', FCustomTexReflectMatrix);
  AParserStruct.WriteAsInteger('CustomTexReflectMatrixUnit', FCustomTexReflectMatrixUnit);
  AParserStruct.WriteAsBoolean('CustomUseUniforms', FCustomUseUniforms);
  AParserStruct.WriteAsBoolean('HeightMapEnable', FHeightMapEnable);
  AParserStruct.WriteAsInteger('HeightMapTexUnit', FHeightMapTexUnit);
  AParserStruct.WriteAsBoolean('ShadowMapEnable', FShadowMapEnable);
  FShaderUniforms.SaveToStruct(AParserStruct.AddChild('ShaderUniforms'));
  AParserStruct.WriteAsInteger('MirrorTexUnit', FMirrorTexUnit);
  AParserStruct.WriteAsInteger('NormalTexUnit', FNormalTexUnit);
  AParserStruct.WriteAsInteger('DiffuseTexUnit', FDiffuseTexUnit);
  AParserStruct.WriteAsString('BlendingMode', ctBlendingMode[TBlendingMode(FBlendingMode)]);
  AParserStruct.WriteAsVector('DiffuseTexScale0', DiffuseTexScale0);
  AParserStruct.WriteAsVector('DiffuseTexScale1', DiffuseTexScale1);
  AParserStruct.WriteAsStrings('TextureCombiners', FTextureCombiners, True);
end;

constructor TXWaterItem.Create; {@009CF880}
begin
end;

destructor TXWaterItem.Destroy; {@009CFB24}
begin
end;

procedure TXWaterItem.SetupWaterShader(Shader: TXWaterShader); {@009CFB60}
begin
end;

procedure TXWaterCollection.FromParserStruct(AParserStruct: TOSWParserStruct); {@009CFD54}
begin
end;

procedure TXWaterCollection.ToParserStruct(AParserStruct: TOSWParserStruct);
var
  I: Integer;
  Waters, Node: TOSWParserStruct;
begin
  Waters := AParserStruct.AddChild('waters');
  for I := 0 to Count - 1 do
  begin
    Node := Waters.AddChild('*');
    Get(I).ToParserStruct(Node);
  end;
  AParserStruct.WriteAsString('MaterialLibraryFileName', FMaterialLibraryFileName);
  AParserStruct.WriteAsInteger('DefaultWaterIndex', FDefaultWaterIndex);
  AParserStruct.WriteAsInteger('Tag', FTag);
  AParserStruct.WriteAsString('VertexProgramFileName', FVertexProgramFileName);
  AParserStruct.WriteAsString('FragmentProgramFileName', FFragmentProgramFileName);
  AParserStruct.WriteAsString('VertexProgramLODFileName', FVertexProgramLODFileName);
  AParserStruct.WriteAsString('FragmentProgramLODFileName', FFragmentProgramLODFileName);
end;

constructor TXWaterCollection.Create; {@009D0144}
begin
end;

destructor TXWaterCollection.Destroy; {@009D01C0}
begin
end;

procedure TXWaterCollection.SaveToFile(const S: string);
var
  Parser: TOSWParserEx;
begin
  if S <> '' then
  begin
    Parser := TOSWParserEx.Create;
    ToParserStruct(Parser.AddSection(nil, '', '', ''));
    Parser.SaveToFile(S);
    Parser.Destroy;
  end;
end;

procedure TXWaterCollection.LoadFromFile(const S: string); {@009D0244}
begin
end;

function TXWaterCollection.Add: TXWaterItem; {@009D029C}
begin
end;

function TXWaterCollection.Remove(AWaterItem: TXWaterItem): Integer;
begin
  Result := FItems.RemoveAndFree(AWaterItem);
end;

function TXWaterCollection.Count: Integer; {@009D02CC}
begin
end;

procedure TXWaterCollection.Clear; {@009D02D4}
begin
end;

function TXWaterCollection.IndexOf(Item: TXWaterItem): Integer; {@009D02E0}
begin
end;

function TXWaterCollection.IndexOf(const AName: string): Integer; {@009D02EC}
begin
end;

function TXWaterCollection.Get(Index: Integer): TXWaterItem; {@009D0338}
begin
end;

function TXWaterCollection.Get(const AName: string): TXWaterItem; {@009D0360}
begin
end;

procedure TXWaterCollection.Delete(Index: Integer);
begin
end;

function TXWaterCollection.Insert(Index: Integer): TXWaterItem;
begin
end;

end.
