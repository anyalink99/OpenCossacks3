unit XHeightField;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWVectorTypes, OSWContext, OSWGeometry, OSWMisc, OSWPersistentClasses, OSWTexture, OSWScene, OSWGraph,
  XCover, XShadowMap, XTile, XTerrainData, XSeason;

type
  TCacheFlag = (cfSectors, cfCoordinates);
  TCacheFlags = set of TCacheFlag;
  TXHeightFieldCacheInfo = class;
  TXHeightFieldFaceGroup = class;
  TXHeightFieldSector = class;
  TXHeightField = class;
  TCacheCellsLine = array of Byte;
  TMultMaterialVertexDataArray = array of Byte;
  TMaterialDepth = (tex1, tex2, tex3, tex4);
  TMultMaterialQuadDataArray = array of Byte;
  TMultMaterialGroupData = record
    Material: Integer;
    Flag: TMaterialDepth;
    Quads: TMultMaterialQuadDataArray;
    Count: Integer;
  end;
  TMultMaterialGroupDataArray = array of TMultMaterialGroupData;
  TTexPointQuad = array[0..3] of TTexPoint;
  TMultMaterialQuadData = record
    Indices: array[0..3] of Integer;
    TexPoints: TTexPointQuad;
    TexPoints2: TTexPointQuad;
  end;
  TCacheCellData = record
    Field0: Single;
    Field1: Single;
    Field2: Single;
    Field3: TVector;
    Field4: TTexPoint;
    Field5: TAffineVector;
  end;
  TMultMaterialLayer = record
    Field0: Integer;
    Field1: TMaterialDepth;
    Field2: TTexPointQuad;
    Field3: TTexPointQuad;
  end;
  TMultMaterialLayerArray = array[0..4] of TMultMaterialLayer;
  TMultMaterialEvent = procedure(const x: Single; const y: Single; var multmateriallayerarray: TMultMaterialLayerArray; var materialcount: Byte) of object;

  { InstanceSize 460 }
  TXHeightFieldCacheInfo = class(TObject)
  public
    FCells: array of TCacheCellsLine; // +4
    FLineLength: Integer; // +8
    FColumn: Integer; // +C
    FRow: Integer; // +10
    FMinX: Single; // +14
    FMinY: Single; // +18
    FMaxX: Single; // +1C
    FMaxY: Single; // +20
    FStepX: Single; // +24
    FStepY: Single; // +28
    FInvStepX: Single; // +2C
    FInvStepY: Single; // +30
    FGroupLists: TPersistentObjectList; // +34
    FSectorList: TPersistentObjectList; // +38
    FReserved3C: Integer; // +3C
    FPad40: array[0..375] of Byte; // +40
    FVertices: TMultMaterialVertexDataArray; // +1B8
    FVertexCount: Integer; // +1BC
    FGroups: TMultMaterialGroupDataArray; // +1C0
    FGroupCount: Integer; // +1C4
    FOwner: TXHeightField; // +1C8
    constructor Create(AOwner: TXHeightField); // @00996184
    destructor Destroy; override; // @009961E4
    procedure AddQuad(const Value: TMultMaterialQuadData; Material: Integer; Flag: TMaterialDepth); // @009962A8
    procedure AddVertex(const Value: TCacheCellData); // @00996408
    procedure MultMaterial2Field(var Count: Single; Value: Single; AValue: Byte); // @009964C0 ?
    function Texture2Name(Index: Integer): Boolean; // @009964DC
    procedure Initialize(Size, StepX: Single; StepY: Integer); // @00996504
    procedure InitializeIgnoreMaterials(Size, StepX: Single; StepY: Integer); // @00996664
    procedure SetColumnInfo(Column: Integer; MinX, MaxX: Single); // @00996700
    procedure SetRowInfoAndPrepare(Row: Integer; MinY, MaxY: Single); // @00996718
    function GetRow(Index: Integer): TCacheCellsLine; // @009967F0
    property Row[Index: Integer]: TCacheCellsLine read GetRow; // ?
    property Column: Integer read FColumn write FColumn; // ?
    property GroupCount: Integer read FGroupCount write FGroupCount; // ?
    property GroupLists: TPersistentObjectList read FGroupLists write FGroupLists; // ?
    property Groups: TMultMaterialGroupDataArray read FGroups write FGroups; // ?
    property InvStepX: Single read FInvStepX write FInvStepX; // ?
    property InvStepY: Single read FInvStepY write FInvStepY; // ?
    property LineLength: Integer read FLineLength write FLineLength; // ?
    property MaxX: Single read FMaxX write FMaxX; // ?
    property MaxY: Single read FMaxY write FMaxY; // ?
    property MinX: Single read FMinX write FMinX; // ?
    property MinY: Single read FMinY write FMinY; // ?
    property Owner: TXHeightField read FOwner write FOwner; // ?
    property Reserved3C: Integer read FReserved3C write FReserved3C; // ?
    property SectorList: TPersistentObjectList read FSectorList write FSectorList; // ?
    property StepX: Single read FStepX write FStepX; // ?
    property StepY: Single read FStepY write FStepY; // ?
    property VertexCount: Integer read FVertexCount write FVertexCount; // ?
    property Vertices: TMultMaterialVertexDataArray read FVertices write FVertices; // ?
  end;

  { InstanceSize 16 }
  TXHeightFieldFaceGroup = class(TObject)
  public
    FMaterial: Integer; // +4
    FListHandle: TOSWListHandle; // +8
    FSector: TXHeightFieldSector; // +C
    destructor Destroy; override; // @0099611C
    constructor Create; // @009960E8
    function GetHandle: Cardinal; // @00996150
    property Handle: Cardinal read GetHandle; // ?
    property ListHandle: TOSWListHandle read FListHandle write FListHandle; // ?
    property Material: Integer read FMaterial write FMaterial; // ?
    property Sector: TXHeightFieldSector read FSector write FSector; // ?
  end;

  { InstanceSize 48 }
  TXHeightFieldSector = class(TObject)
  public
    FMinX: Single; // +4
    FMinY: Single; // +8
    FMaxX: Single; // +C
    FMaxY: Single; // +10
    FColumns: Integer; // +14
    FRows: Integer; // +18
    FGroups: TPersistentObjectList; // +1C
    FListHandle: TOSWListHandle; // +20
    FDirty: Boolean; // +24
    FTriangles: Integer; // +28
    FVertexCount: Integer; // +2C
    constructor Create; // @00993FA4
    destructor Destroy; override; // @00994018
    function AddNewFaceGroup: TXHeightFieldFaceGroup; // @00994050
    function GetFaceGroup(Index: Integer): TXHeightFieldFaceGroup; // @00994074
    function GetFaceGroupsCount: Integer; // @00994088
    procedure RebuildSector(Info: TXHeightFieldCacheInfo; DrawLowDetail: Boolean); // @0099418C
    procedure RebuildSectorDepth(AHeightFieldCacheInfo: TXHeightFieldCacheInfo); // @009956C4
    function GetHandle: Cardinal; // @009960C8
    property FaceGroup[Index: Integer]: TXHeightFieldFaceGroup read GetFaceGroup; // ?
    property FaceGroupsCount: Integer read GetFaceGroupsCount; // ?
    property Handle: Cardinal read GetHandle; // ?
    property Columns: Integer read FColumns write FColumns; // ?
    property Dirty: Boolean read FDirty write FDirty; // ?
    property Groups: TPersistentObjectList read FGroups write FGroups; // ?
    property ListHandle: TOSWListHandle read FListHandle write FListHandle; // ?
    property MaxX: Single read FMaxX write FMaxX; // ?
    property MaxY: Single read FMaxY write FMaxY; // ?
    property MinX: Single read FMinX write FMinX; // ?
    property MinY: Single read FMinY write FMinY; // ?
    property Rows: Integer read FRows write FRows; // ?
    property Triangles: Integer read FTriangles write FTriangles; // ?
    property VertexCount: Integer read FVertexCount write FVertexCount; // ?
  end;

  { InstanceSize 420 }
  TXHeightField = class(TOSWBaseSceneObject)
  public
    FData: TXTerrainData; // +A0
    FTerrainSet: TXTerrainSet; // +A4
    FLinkA8: TObject; // +A8
    FMaterialLibrary: TOSWMaterialLibrary; // +AC
    FPadB0: array[0..23] of Byte; // +B0
    FHasFaceQuery: Boolean; // +C8
    FDrawMode: Byte; // +C9
    FPadCA: array[0..97] of Byte; // +CA
    FCacheInfo: TXHeightFieldCacheInfo; // +12C
    FSectors: array of array of TXHeightFieldSector; // +130
    FColumns: Integer; // +134
    FRows: Integer; // +138
    FStep: Integer; // +13C
    FCornerHeights: array of array of SmallInt; // +140
    FCornerMarks: array of array of ShortInt; // +144
    FCacheFlags: TCacheFlags; // +148
    FOptions: THeightFieldOptions; // +149
    FTriangleCount: Integer; // +14C
    FColorMode: THeightFieldColorMode; // +150
    FScaleX: Single; // +154
    FScaleY: Single; // +158
    FFlag15C: Boolean; // +15C
    FPad15D: array[0..10] of Byte; // +15D
    FLowDetail: Boolean; // +168
    FCacheDirty: Boolean; // +169
    FMaterial: TOSWMaterial; // +16C
    FFBOHandle: TOSWFBOHandle; // +170
    FFBOEnabled: Boolean; // +174
    FShadowMap: TXShadowMap; // +178
    FCoverManager: TXCoverManager; // +17C
    FFlag180: Boolean; // +180
    FFlag181: Boolean; // +181
    FFlag182: Boolean; // +182
    FFlag183: Boolean; // +183
    FFlag184: Boolean; // +184
    FSingle188: Single; // +188
    BoundsMin: TAffineVector; // +18C
    BoundsMax: TAffineVector; // +198
    procedure CreateMultMaterialLibrary; // @0098DE6C
    procedure DestroyMultMaterialLibrary; // @0098DE8C
    constructor Create(AOwner: TComponent); override; // @0098DE94
    destructor Destroy; override; // @0098E108
    procedure SetOnGetMultMaterial(Value: TMultMaterialEvent); // @0098E194
    procedure MultMaterial2Field(var Faces, Count: Single; const AValue: TMultMaterialLayerArray; AValue2: Byte); // @0098E4E8
    procedure SetMultMaterialLibrary(Value: TOSWMaterialLibrary); // @0098EA7C
    procedure Assign(Source: TPersistent); override; // @0098EA84
    function IsRampED(Index, Index2: Integer): Boolean; // @0098EB40
    function GetMultTextureMode: Boolean; // @0098ED00
    procedure SetMultTextureMode(Value: Boolean);
    function GetHorizonFBOEnable: Boolean; // @0098ED20
    procedure PrepareHorizonTextureFBO; // @0098ED3C
    procedure PrepareHorizonTexturePBO; // @0098ED68
    procedure SetHorizonFBOEnable(Value: Boolean);
    procedure FBOPrepareImage(var Sender: TObject; Target: Cardinal); // @0098ED94
    procedure PrepareHorizonMaterial; // @0098EE58
    procedure BuildList(var rci: TRenderContextInfo); override; // @0098F054
    procedure BuildListMultTextureDepthEXT(var rci: TRenderContextInfo); // @0098F17C
    procedure BuildListMultTextureDepth(const AValue: TRenderContextInfo); // @0098F6A4
    procedure BuildListMultTexture(var rci: TRenderContextInfo); // @009905AC
    function GetTileBlock(Value, Value2: Single): TXTileBlock; // @00990F1C
    function GetNoCachedTileBlock(X, Y: Single): TXTileBlock;
    procedure RenderCover(var rci: TRenderContextInfo; const Min, Max: TAffineVector); // @009912CC
    procedure RenderCoverLight(var rci: TRenderContextInfo; const Min, Max: TAffineVector); // @00991AAC
    procedure RenderCoverAdvance(var rci: TRenderContextInfo; const Min, Max: TAffineVector); // @009927C4
    procedure BuildSector(Index, Index2: Integer); // @00993044
    procedure DoRender(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override; // @00993218
    procedure DoProgress(const ProgressTime: TProgressTimes); override; // @009932A4
    procedure GetHeight(Value, Value2, Value3: Single; var V: TVector; const AValue: TTexPoint); // @009932B8
    function GetHeightValue(Value, Value2: Single): Single; // @00993484
    procedure SetTerrainSet(Value: TXTerrainSet); // @00993610
    procedure SetTerrainData(Value: TXTerrainData); // @00993648
    procedure SetSectorSize(Value: Integer);
    procedure NotifyTerrainDataChangedQuad(Index, Index2: Integer); // @00993680
    procedure DoChangeSectors; // @009937C4
    procedure DoInitializeSectors; // @009938B0
    function IndexSectorxToPosition(Index: Integer): Single; // @00993A48
    function IndexSectoryToPosition(Index: Integer): Single; // @00993A8C
    function PositionxToIndexSector(Value: Single): Integer; // @00993AD0
    function PositionyToIndexSector(Value: Single): Integer; // @00993B20
    procedure IssuePoint(Value, Value2, Value3: Single; const V: TVector; const AValue: TTexPoint; const Normal: TAffineVector); // @00993B70
    procedure OnChangeTerrainDataQuadEvent(Sender: TXTerrainData; Index, Index2: Integer); // @00993D2C
    procedure OnDestroyTerrainDataEvent(Sender: TObject); // @00993DA0
    procedure DefaultHeightField(const Value, Value2: Single; var Value3: Single; var Color: TVector; var TexPoint: TTexPoint); // @00993DA8
    procedure Height2Field(const Value, Value2: Single; var Value3: Single; var Color: TVector; var TexPoint: TTexPoint); // @00993E14
    procedure DoReleaseSectors; // @00993E3C
    procedure NotifyTerrainDataDestroy; // @00993E44
    function Blended: Boolean; override; // @00993EE0
    procedure SetColorMode(Value: THeightFieldColorMode); // @00993EE4
    procedure SetOnGetHeight(Value: THeightFieldGetHeightEvent);
    procedure SetOnGetHeight2(Value: THeightFieldGetHeight2Event);
    procedure SetOptions(Value: THeightFieldOptions);
    procedure SetxStep(Value: Single);
    procedure SetyStep(Value: Single);
    function IsCachedInfo: Boolean;
    function GetCoverNeeded: Boolean; // @00993F74
    function GetSeasonSet: TXSeasonSet; // @00993F98
    property MultTextureMode: Boolean read GetMultTextureMode; // ?
    property HorizonFBOEnable: Boolean read GetHorizonFBOEnable; // ?
    property TileBlock[Value: Single; Value2: Single]: TXTileBlock read GetTileBlock; // ?
    property NoCachedTileBlock[Value: Single; Value2: Single]: TXTileBlock read GetNoCachedTileBlock; // ?
    property HeightValue[Value: Single; Value2: Single]: Single read GetHeightValue; // ?
    property CoverNeeded: Boolean read GetCoverNeeded; // ?
    property SeasonSet: TXSeasonSet read GetSeasonSet; // ?
    property CacheDirty: Boolean read FCacheDirty write FCacheDirty;
    property CacheInfo: TXHeightFieldCacheInfo read FCacheInfo write FCacheInfo; // ?
    property ColorMode: THeightFieldColorMode read FColorMode write SetColorMode;
    property Columns: Integer read FColumns write FColumns; // ?
    property CoverManager: TXCoverManager read FCoverManager write FCoverManager;
    property Data: TXTerrainData read FData write SetTerrainData;
    property DrawMode: Byte read FDrawMode write FDrawMode;
    property FBOEnabled: Boolean read FFBOEnabled write FFBOEnabled; // ?
    property FBOHandle: TOSWFBOHandle read FFBOHandle write FFBOHandle;
    property Flag15C: Boolean read FFlag15C write FFlag15C; // ?
    property Flag180: Boolean read FFlag180 write FFlag180;
    property Flag181: Boolean read FFlag181 write FFlag181;
    property Flag182: Boolean read FFlag182 write FFlag182; // ?
    property Flag183: Boolean read FFlag183 write FFlag183; // ?
    property Flag184: Boolean read FFlag184 write FFlag184;
    property HasFaceQuery: Boolean read FHasFaceQuery write FHasFaceQuery; // ?
    property LinkA8: TObject read FLinkA8 write FLinkA8; // ?
    property LowDetail: Boolean read FLowDetail write FLowDetail;
    property Material: TOSWMaterial read FMaterial write FMaterial;
    property MaterialLibrary: TOSWMaterialLibrary read FMaterialLibrary write SetMultMaterialLibrary;
    property Options: THeightFieldOptions read FOptions write FOptions;
    property Rows: Integer read FRows write FRows; // ?
    property ScaleX: Single read FScaleX write FScaleX; // ?
    property ScaleY: Single read FScaleY write FScaleY; // ?
    property ShadowMap: TXShadowMap read FShadowMap write FShadowMap;
    property Single188: Single read FSingle188 write FSingle188; // ?
    property Step: Integer read FStep write FStep;
    property TerrainSet: TXTerrainSet read FTerrainSet write SetTerrainSet;
    property TriangleCount: Integer read FTriangleCount write FTriangleCount;
    property OnGetMultMaterial: TMultMaterialEvent write SetOnGetMultMaterial; // ?
    property MultMaterialLibrary: TOSWMaterialLibrary read FMaterialLibrary write SetMultMaterialLibrary; // ?
    property TerrainData: TXTerrainData read FData write SetTerrainData; // ?
  end;


implementation

constructor TXHeightFieldCacheInfo.Create(AOwner: TXHeightField); {@00996184}
begin
end;

destructor TXHeightFieldCacheInfo.Destroy; {@009961E4}
begin
end;

procedure TXHeightFieldCacheInfo.AddQuad(const Value: TMultMaterialQuadData; Material: Integer; Flag: TMaterialDepth); {@009962A8}
begin
end;

procedure TXHeightFieldCacheInfo.AddVertex(const Value: TCacheCellData); {@00996408}
begin
end;

procedure TXHeightFieldCacheInfo.MultMaterial2Field(var Count: Single; Value: Single; AValue: Byte); {@009964C0}
begin
end;

function TXHeightFieldCacheInfo.Texture2Name(Index: Integer): Boolean; {@009964DC}
begin
end;

procedure TXHeightFieldCacheInfo.Initialize(Size, StepX: Single; StepY: Integer); {@00996504}
begin
end;

procedure TXHeightFieldCacheInfo.InitializeIgnoreMaterials(Size, StepX: Single; StepY: Integer); {@00996664}
begin
end;

procedure TXHeightFieldCacheInfo.SetColumnInfo(Column: Integer; MinX, MaxX: Single); {@00996700}
begin
end;

procedure TXHeightFieldCacheInfo.SetRowInfoAndPrepare(Row: Integer; MinY, MaxY: Single); {@00996718}
begin
end;

function TXHeightFieldCacheInfo.GetRow(Index: Integer): TCacheCellsLine; {@009967F0}
begin
end;

destructor TXHeightFieldFaceGroup.Destroy; {@0099611C}
begin
end;

constructor TXHeightFieldFaceGroup.Create; {@009960E8}
begin
end;

function TXHeightFieldFaceGroup.GetHandle: Cardinal; {@00996150}
begin
end;

constructor TXHeightFieldSector.Create; {@00993FA4}
begin
end;

destructor TXHeightFieldSector.Destroy; {@00994018}
begin
end;

function TXHeightFieldSector.AddNewFaceGroup: TXHeightFieldFaceGroup; {@00994050}
begin
end;

function TXHeightFieldSector.GetFaceGroup(Index: Integer): TXHeightFieldFaceGroup; {@00994074}
begin
end;

function TXHeightFieldSector.GetFaceGroupsCount: Integer; {@00994088}
begin
end;

procedure TXHeightFieldSector.RebuildSector(Info: TXHeightFieldCacheInfo; DrawLowDetail: Boolean); {@0099418C}
begin
end;

procedure TXHeightFieldSector.RebuildSectorDepth(AHeightFieldCacheInfo: TXHeightFieldCacheInfo); {@009956C4}
begin
end;

function TXHeightFieldSector.GetHandle: Cardinal; {@009960C8}
begin
end;

procedure TXHeightField.CreateMultMaterialLibrary; {@0098DE6C}
begin
end;

procedure TXHeightField.DestroyMultMaterialLibrary; {@0098DE8C}
begin
end;

constructor TXHeightField.Create(AOwner: TComponent); {@0098DE94}
begin
end;

destructor TXHeightField.Destroy; {@0098E108}
begin
end;

procedure TXHeightField.SetOnGetMultMaterial(Value: TMultMaterialEvent); {@0098E194}
begin
end;

procedure TXHeightField.MultMaterial2Field(var Faces, Count: Single; const AValue: TMultMaterialLayerArray; AValue2: Byte); {@0098E4E8}
begin
end;

procedure TXHeightField.SetMultMaterialLibrary(Value: TOSWMaterialLibrary); {@0098EA7C}
begin
end;

procedure TXHeightField.Assign(Source: TPersistent); {@0098EA84}
begin
end;

function TXHeightField.IsRampED(Index, Index2: Integer): Boolean; {@0098EB40}
begin
end;

function TXHeightField.GetMultTextureMode: Boolean; {@0098ED00}
begin
end;

procedure TXHeightField.SetMultTextureMode(Value: Boolean);
begin
end;

function TXHeightField.GetHorizonFBOEnable: Boolean; {@0098ED20}
begin
end;

procedure TXHeightField.PrepareHorizonTextureFBO; {@0098ED3C}
begin
end;

procedure TXHeightField.PrepareHorizonTexturePBO; {@0098ED68}
begin
end;

procedure TXHeightField.SetHorizonFBOEnable(Value: Boolean);
begin
end;

procedure TXHeightField.FBOPrepareImage(var Sender: TObject; Target: Cardinal); {@0098ED94}
begin
end;

procedure TXHeightField.PrepareHorizonMaterial; {@0098EE58}
begin
end;

procedure TXHeightField.BuildList(var rci: TRenderContextInfo); {@0098F054}
begin
end;

procedure TXHeightField.BuildListMultTextureDepthEXT(var rci: TRenderContextInfo); {@0098F17C}
begin
end;

procedure TXHeightField.BuildListMultTextureDepth(const AValue: TRenderContextInfo); {@0098F6A4}
begin
end;

procedure TXHeightField.BuildListMultTexture(var rci: TRenderContextInfo); {@009905AC}
begin
end;

function TXHeightField.GetTileBlock(Value, Value2: Single): TXTileBlock; {@00990F1C}
begin
end;

function TXHeightField.GetNoCachedTileBlock(X, Y: Single): TXTileBlock;
var
  HalfWidth, HalfHeight, TileX, TileY: Integer;
  Inf: TXTileInf;
begin
  Result := nil;
  HalfWidth := FData.FWidth div 2;
  HalfHeight := FData.FHeight div 2;
  TileX := Floor(X);
  TileY := Floor(Y);
  if (Abs(TileX) < HalfWidth) and (Abs(TileY) < HalfHeight) then
    if FData.GetWaterProxy(HalfWidth + TileX, HalfHeight + TileY) = nil then
    begin
      Inf := FData.GetTileInf(HalfWidth + TileX, HalfHeight + TileY);
      if (X - TileX <= 0.5) and (Y - TileY <= 0.5) then
        Result := FTerrainSet.GetTileBlock(Inf.Tiles[0, 0])
      else if (X - TileX <= 0.5) and (Y - TileY > 0.5) then
        Result := FTerrainSet.GetTileBlock(Inf.Tiles[0, 1])
      else if (X - TileX > 0.5) and (Y - TileY <= 0.5) then
        Result := FTerrainSet.GetTileBlock(Inf.Tiles[1, 0])
      else if (X - TileX > 0.5) and (Y - TileY > 0.5) then
        Result := FTerrainSet.GetTileBlock(Inf.Tiles[1, 1]);
    end;
end;

procedure TXHeightField.RenderCover(var rci: TRenderContextInfo; const Min, Max: TAffineVector); {@009912CC}
begin
end;

procedure TXHeightField.RenderCoverLight(var rci: TRenderContextInfo; const Min, Max: TAffineVector); {@00991AAC}
begin
end;

procedure TXHeightField.RenderCoverAdvance(var rci: TRenderContextInfo; const Min, Max: TAffineVector); {@009927C4}
begin
end;

procedure TXHeightField.BuildSector(Index, Index2: Integer); {@00993044}
begin
end;

procedure TXHeightField.DoRender(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); {@00993218}
begin
end;

procedure TXHeightField.DoProgress(const ProgressTime: TProgressTimes); {@009932A4}
begin
end;

procedure TXHeightField.GetHeight(Value, Value2, Value3: Single; var V: TVector; const AValue: TTexPoint); {@009932B8}
begin
end;

function TXHeightField.GetHeightValue(Value, Value2: Single): Single; {@00993484}
begin
end;

procedure TXHeightField.SetTerrainSet(Value: TXTerrainSet); {@00993610}
begin
end;

procedure TXHeightField.SetTerrainData(Value: TXTerrainData); {@00993648}
begin
end;

procedure TXHeightField.SetSectorSize(Value: Integer);
begin
end;

procedure TXHeightField.NotifyTerrainDataChangedQuad(Index, Index2: Integer); {@00993680}
begin
end;

procedure TXHeightField.DoChangeSectors; {@009937C4}
begin
end;

procedure TXHeightField.DoInitializeSectors; {@009938B0}
begin
end;

function TXHeightField.IndexSectorxToPosition(Index: Integer): Single; {@00993A48}
begin
end;

function TXHeightField.IndexSectoryToPosition(Index: Integer): Single; {@00993A8C}
begin
end;

function TXHeightField.PositionxToIndexSector(Value: Single): Integer; {@00993AD0}
begin
end;

function TXHeightField.PositionyToIndexSector(Value: Single): Integer; {@00993B20}
begin
end;

procedure TXHeightField.IssuePoint(Value, Value2, Value3: Single; const V: TVector; const AValue: TTexPoint; const Normal: TAffineVector); {@00993B70}
begin
end;

procedure TXHeightField.OnChangeTerrainDataQuadEvent(Sender: TXTerrainData; Index, Index2: Integer); {@00993D2C}
begin
end;

procedure TXHeightField.OnDestroyTerrainDataEvent(Sender: TObject); {@00993DA0}
begin
end;

procedure TXHeightField.DefaultHeightField(const Value, Value2: Single; var Value3: Single; var Color: TVector; var TexPoint: TTexPoint); {@00993DA8}
begin
end;

procedure TXHeightField.Height2Field(const Value, Value2: Single; var Value3: Single; var Color: TVector; var TexPoint: TTexPoint); {@00993E14}
begin
end;

procedure TXHeightField.DoReleaseSectors; {@00993E3C}
begin
end;

procedure TXHeightField.NotifyTerrainDataDestroy; {@00993E44}
begin
end;

function TXHeightField.Blended: Boolean; {@00993EE0}
begin
end;

procedure TXHeightField.SetColorMode(Value: THeightFieldColorMode); {@00993EE4}
begin
end;

procedure TXHeightField.SetOnGetHeight(Value: THeightFieldGetHeightEvent);
begin
end;

procedure TXHeightField.SetOnGetHeight2(Value: THeightFieldGetHeight2Event);
begin
end;

procedure TXHeightField.SetOptions(Value: THeightFieldOptions);
begin
end;

procedure TXHeightField.SetxStep(Value: Single);
begin
end;

procedure TXHeightField.SetyStep(Value: Single);
begin
end;

function TXHeightField.IsCachedInfo: Boolean;
begin
  Result := not (cfSectors in FCacheFlags) and (FCornerHeights <> nil);
end;

function TXHeightField.GetCoverNeeded: Boolean; {@00993F74}
begin
end;

function TXHeightField.GetSeasonSet: TXSeasonSet; {@00993F98}
begin
end;

end.
