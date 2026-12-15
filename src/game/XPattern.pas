unit XPattern;

interface

uses Math, XTile, XCliff, XPatternMask, XTerrain, XWorld, OSWPersistentClasses, Classes, OSWSerializer, OSWGeometry, XPlayer, XSeasonType;

var
  cSPatternRootDir: AnsiString = '.\data\pattern\'; // @addr $8FA524
  cSPatternRootExt: AnsiString = '.pattern'; // @addr $8FA528

type
  TXPattern = class;
  TXCollisionInf = record // @size $10
    Priority: array[0..1, 0..1] of Integer; // @offset $00
  end;
  TXPatternCollection = class;

  TXPatternObject = class(TObject) // @size $4C
  public
    FRaceName: AnsiString; // @offset $04
    FBaseName: AnsiString; // @offset $08
    FPosition: TVector; // @offset $0C
    FDirection: TVector; // @offset $1C
    FUp: TVector; // @offset $2C
    FScaling: TVector; // @offset $3C
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; // @addr $75463C
    function SaveToStruct(Node: TOSWParserStruct): Boolean; // @unbound
  end;

  TXPatternDecal = class(TObject) // @size $60
  public
    FWidth: Single; // @offset $04
    FHeight: Single; // @offset $08
    FPosition: TAffineVector; // @offset $0C
    FTexOffset: TAffineVector; // @offset $18
    FScaleFactor: TAffineVector; // @offset $24
    FTexScale: TAffineVector; // @offset $30
    FTexRollAngle: Single; // @offset $3C
    FEpsilon: Single; // @offset $40
    FTexRotateEnable: Boolean; // @offset $44
    FTexScaleEnable: Boolean; // @offset $45
    FTexOffsetEnable: Boolean; // @offset $46
    FTexOffsetByRotate: Boolean; // @offset $47
    FLibMaterialName: AnsiString; // @offset $48
    FName: AnsiString; // @offset $4C
    FSummerLibMaterialName: AnsiString; // @offset $50
    FAutumnLibMaterialName: AnsiString; // @offset $54
    FWinterLibMaterialName: AnsiString; // @offset $58
    FSpringLibMaterialName: AnsiString; // @offset $5C
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; // @addr $7547CC
    function SaveToStruct(Node: TOSWParserStruct): Boolean; // @unbound
  end;

  TXPatternWater = class(TObject) // @size $1C
  public
    FName: AnsiString; // @offset $04
    FWidth: Single; // @offset $08
    FHeight: Single; // @offset $0C
    FPosition: TAffineVector; // @offset $10
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; // @addr $754BB0
    function SaveToStruct(Node: TOSWParserStruct): Boolean; // @unbound
  end;

  TXPattern = class(TObject) // @size $90
  public
    FOwner: TXPatternCollection; // @offset $04
    FObjects: TPersistentObjectList; // @offset $08
    FDecals: TPersistentObjectList; // @offset $0C
    FWaters: TPersistentObjectList; // @offset $10
    FName: AnsiString; // @offset $14
    FTilesStand: Boolean; // @offset $18
    FGameObjectsStand: Boolean; // @offset $19
    FDecalsStand: Boolean; // @offset $1A
    FWidth: Integer; // @offset $1C
    FHeight: Integer; // @offset $20
    FTileFlags: array of array of Boolean; // @offset $24
    function GetMaskValue(X, Y: Integer): Boolean; // @addr $755B88
  public
    FHeights: array of array of Single; // @offset $28
    FTileData: array of array of TXTileInf; // @offset $2C
    FVertexData: array of array of TXCollisionInf; // @offset $30
    FCollisionData: array of array of TXCliffInf; // @offset $34
    FHasCollision: Boolean; // @offset $38
    FHeightFieldStand: Boolean; // @offset $39
    FHeightFieldReplace: Boolean; // @offset $3A
    FHeightFieldReplaceForWater: Boolean; // @offset $3B
    FHeightFieldUseRndScale: Boolean; // @offset $3C
    FHeightFieldMinScale: Single; // @offset $40
    FHeightFieldMaxScale: Single; // @offset $44
    FHeightFieldScale: Single; // @offset $48
    FHeightFieldSmooth: Boolean; // @offset $4C
    FHeightFieldSmoothRadius: Integer; // @offset $50
    FHeightFieldSmoothFactor: Integer; // @offset $54
    FHeightFieldSmoothOffset: Integer; // @offset $58
    FHeightFieldMin: Single; // @offset $5C
    FHeightFieldMax: Single; // @offset $60
    FHeightFieldOffset: Single; // @offset $64
    FTerrainScale: Single; // @offset $68
    FObjectsScale: Single; // @offset $6C
    FRotationAngle: Single; // @offset $70
    FOffsetX: Single; // @offset $74
    FOffsetZ: Single; // @offset $78
    FObjectsOffset: Boolean; // @offset $7C
    FObjectsHeightOffset: Boolean; // @offset $7D
    FIgnoreMatrix: Boolean; // @offset $7E
    FObjAutoOffset: Boolean; // @offset $7F
    FPatternMaskStand: Boolean; // @offset $80
    FPatternMaskReverceStand: Boolean; // @offset $81
    FCollisionStand: Boolean; // @offset $82
    FEnabled: Boolean; // @offset $83
    FNativeSeason: TXSeasonType; // @offset $84
    FSummer: Boolean; // @offset $85
    FAutumn: Boolean; // @offset $86
    FWinter: Boolean; // @offset $87
    FSpring: Boolean; // @offset $88
    TerrainLoaded: Boolean; // @offset $89
    ObjectsLoaded: Boolean; // @offset $8A
    DecalsLoaded: Boolean; // @offset $8B
    WatersLoaded: Boolean; // @offset $8C
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; // @addr $75C388
    function Add: TXPatternObject; overload; // @addr $754E1C
    function GetObject(Index: Integer): TXPatternObject; // @addr $754E88
    procedure Delete(Index: Integer); // @addr $754EC4
    procedure Stand(Player: TXPlayer; X, Y, Angle: Single; Editor: Boolean); overload; // @addr $75C228
    procedure Stand(Player: TXPlayer; X, Y, Angle, MinObjectAngle, MaxObjectAngle: Single; Editor: Boolean); overload; // @addr $755F30 @identity StandWithObjectAngles
    procedure StandGroup(Player: TXPlayer; X, Y, Angle, MinObjectAngle, MaxObjectAngle: Single; Editor: Boolean); overload; // @addr $75C24C @identity StandGroupWithObjectAngles
    procedure StandGroup(Player: TXPlayer; X, Y, Angle: Single; Editor: Boolean); overload; // @addr $75C31C
    function GetCount: Integer; // @addr $75C370
    procedure LoadObj; // @addr $75CF6C
    procedure UnloadObj; // @addr $75CF8C
    function AddDecal: TXPatternDecal; overload; // @addr $754E40
    function GetDecal(Index: Integer): TXPatternDecal; // @addr $754E9C
    procedure DeleteDecal(Index: Integer); // @addr $754EF4
    function GetDecalCount: Integer; // @addr $75C378
    procedure LoadDecals; // @addr $75CFB8
    procedure UnloadDecals; // @addr $75CFD8
    function AddWater: TXPatternWater; overload; // @addr $754E64
    function GetWater(Index: Integer): TXPatternWater; // @addr $754EB0
    procedure DeleteWater(Index: Integer); // @addr $754F24
    function GetWaterCount: Integer; // @addr $75C380
    procedure LoadWaters; // @addr $75D004
    procedure UnloadWaters; // @addr $75D024
    function GetPatternRootDir: AnsiString; // @addr $75C340
    function GetPatternRootExt: AnsiString; // @addr $75C358
    procedure UnloadBin; // @addr $75CF18
    procedure Clear; // @addr $754F54
    destructor Destroy; override; // @addr $754DD8
    constructor Create; // @addr $754CB0
    procedure LoadBin; // @addr $75CA34
    procedure SetCliffInfValue(Y, X: Integer; const Cell: TXCliffInf); // @addr $755010
    procedure SetCollisionMaskValue(Y, X, Priority: Integer); // @addr $75505C
    function GetCollisionMaskValue(Y, X: Integer): Integer; // @addr $7550F8
    function TurnTileInf(Cell: TXTileInf; Angle: Single): TXTileInf; // @addr $755BC8
    function TurnCliffInf(Cell: TXCliffInf; Angle: Single): TXCliffInf; // @addr $755C6C
    function TurnCollisionInf(Cell: TXCollisionInf; Angle: Single): TXCollisionInf; // @addr $755D1C @ida "void __userpurge $name(void *Self@<eax>, TXCollisionInf *Cell@<edx>, TXCollisionInf *Result@<ecx>, float Angle@<^0>);"
    procedure SetHeightValue(Y, X: Integer; Value: Single); // @addr $7551A8
    function GetHeightValue(Y, X: Integer): Single; // @addr $7553A0
    procedure TerrainSmooth(X, Y, Radius, Strength: Single); // @addr $755DB4
    procedure SetPatternMaskValue(Y, X: Integer; Value: Boolean); // @addr $755168
    function GetTileInfValue(Y, X: Integer): TXTileInf; // @addr $755920
    procedure SetTileInfValue(Y, X: Integer; Value: TXTileInf; TranslateSeason: Boolean); // @addr $755664
    function SaveToStruct(Node: TOSWParserStruct): Boolean; // @unbound
    function Add(Item: TXPatternObject): Integer; overload; // @unbound @identity AddItem
    function AddDecal(Item: TXPatternDecal): Integer; overload; // @unbound @identity AddDecalItem
    function AddWater(Item: TXPatternWater): Integer; overload; // @unbound @identity AddWaterItem
    function GetCliffInfValue(Y, X: Integer): TXCliffInf; // @unbound
    function GetPatternMaskValue(Y, X: Integer): Boolean; // @unbound
    procedure LoadFromArea(First, Last: TAffineVector); // @unbound
    procedure DeleteDataFile; // @unbound
  end;

  TXPatternCollection = class(TObject) // @size $2C
  public
    FPatterns: TPersistentObjectList; // @offset $04
    FPlacementMask: TXPatternMask; // @offset $08
    FSpacePartition: TObject; // @offset $0C
    FTerrain: TXTerrain; // @offset $10
    FWorld: TXWorld; // @offset $14
    FMap: TObject; // @offset $18
    FTileSeasonLibrary: TObject; // @offset $1C
    FFileName: AnsiString; // @offset $20
    FRootDir: AnsiString; // @offset $24
    FRootExt: AnsiString; // @offset $28
    procedure LoadFromFile(const FileName: AnsiString); // @addr $75D1D0
    function LoadObjectsToPattern(Pattern: TXPattern): Boolean; // @addr $75D340
    function LoadDecalsToPattern(Pattern: TXPattern): Boolean; // @addr $75D4C0
    function LoadWatersToPattern(Pattern: TXPattern): Boolean; // @addr $75D640
    constructor Create; // @addr $75D050
    destructor Destroy; override; // @addr $75D0B0
    function Add: TXPattern; overload; // @addr $75D0E4
    function GetPattern(Index: Integer): TXPattern; // @addr $75D108
    procedure Delete(Index: Integer); // @addr $75D16C
    function GetCount: Integer; // @addr $75D1C8
    procedure Clear; // @addr $75D1A0
    function GetPatternByName(const Name: AnsiString): TXPattern; // @addr $75D11C
    procedure LoadFromStream(Stream: TStream); // @addr $75D23C
    function GetPatternParserStructByPatternName(Parser: TOSWParserEx; const Name: AnsiString): TOSWParserStruct; // @addr $75D298
    procedure UnloadPatterns(Terrain, Contents: Boolean); // @addr $75DBC4
    procedure LoadPatterns(Terrain, Contents: Boolean); // @addr $75D81C
    function Add(Item: TXPattern): Integer; overload; // @unbound @identity AddItem
    function GetIndexByName(const Name: AnsiString): Integer; // @unbound
    procedure SaveToFile(const FileName: AnsiString); // @unbound
    procedure SaveToStream(Stream: TStream); // @unbound
  end;

implementation

uses {$IFDEF FPC}FileUtil, LazFileUtils,{$ENDIF} OSWVectorTypes, OSWScene, Types, XSpacePartition, XGroup, XGameObject, XMap, XTileSeason, SysUtils, XTerrainData, XTerrainDataLite, XTerrainBorders, XMath, XProject, XDecal, XWaterField, debug, OSWApplicationFileIO;

{ @routine $75463C TXPatternObject_LoadFromStruct }
function TXPatternObject.LoadFromStruct(Node: TOSWParserStruct): Boolean;
begin
  if Assigned(Node) then
  begin
    FRaceName := Node.ReadAsString('RaceName', '');
    FBaseName := Node.ReadAsString('BaseName', '');
    FPosition := Node.ReadAsVector('Position', NullHmgVector, 4);
    FDirection := Node.ReadAsVector('Direction', XHmgVector, 4);
    FUp := Node.ReadAsVector('Up', YHmgVector, 4);
    FScaling := Node.ReadAsVector('Scaling', TVector(XYZWHmgVector), 4);
    Result := True;
  end
  else Result := False;
end;
{ @end $75463C }

function TXPatternObject.SaveToStruct(Node: TOSWParserStruct): Boolean;
begin
  if Node <> nil then
  begin
    Node.WriteAsString('RaceName', FRaceName);
    Node.WriteAsString('BaseName', FBaseName);
    Node.WriteAsVector('Position', FPosition, 4);
    Node.WriteAsVector('Direction', FDirection, 4);
    Node.WriteAsVector('Up', FUp, 4);
    Node.WriteAsVector('Scaling', FScaling, 4);
    Result := True;
  end
  else Result := False;
end;

{ @routine $7547CC TXPatternDecal_LoadFromStruct }
function TXPatternDecal.LoadFromStruct(Node: TOSWParserStruct): Boolean;
begin
  if Assigned(Node) then
  begin
    FWidth := Node.ReadAsSingle('Width', 0);
    FHeight := Node.ReadAsSingle('Height', 0);
    FPosition := Node.ReadAsAffineVector('Position', NullVector, 3);
    FTexOffset := Node.ReadAsAffineVector('TexOffset', NullVector, 3);
    FScaleFactor := Node.ReadAsAffineVector('ScaleFactor', NullVector, 3);
    FTexScale := Node.ReadAsAffineVector('TexScale', NullVector, 3);
    FTexRollAngle := Node.ReadAsSingle('TexRollAngle', 0);
    FEpsilon := Node.ReadAsSingle('Epsilon', 0);
    FTexRotateEnable := Node.ReadAsBoolean('TexRotateEnable', False);
    FTexScaleEnable := Node.ReadAsBoolean('TexScaleEnable', False);
    FTexOffsetEnable := Node.ReadAsBoolean('TexOffsetEnable', False);
    FTexOffsetByRotate := Node.ReadAsBoolean('TexOffsetByRotate', False);
    FLibMaterialName := Node.ReadAsString('LibMaterialName', '');
    FName := Node.ReadAsString('Name', '');
    FSummerLibMaterialName := Node.ReadAsString('SummerLibMaterialName', '');
    FAutumnLibMaterialName := Node.ReadAsString('AutumnLibMaterialName', '');
    FWinterLibMaterialName := Node.ReadAsString('WinterLibMaterialName', '');
    FSpringLibMaterialName := Node.ReadAsString('SpringLibMaterialName', '');
    Result := True;
  end
  else Result := False;
end;
{ @end $7547CC }

function TXPatternDecal.SaveToStruct(Node: TOSWParserStruct): Boolean;
begin
  if Node <> nil then
  begin
    Node.WriteAsSingle('Width', FWidth);
    Node.WriteAsSingle('Height', FHeight);
    Node.WriteAsAffineVector('Position', FPosition, 3);
    Node.WriteAsAffineVector('TexOffset', FTexOffset, 3);
    Node.WriteAsAffineVector('ScaleFactor', FScaleFactor, 3);
    Node.WriteAsAffineVector('TexScale', FTexScale, 3);
    Node.WriteAsSingle('TexRollAngle', FTexRollAngle);
    Node.WriteAsSingle('Epsilon', FEpsilon);
    Node.WriteAsBoolean('TexRotateEnable', FTexRotateEnable);
    Node.WriteAsBoolean('TexScaleEnable', FTexScaleEnable);
    Node.WriteAsBoolean('TexOffsetEnable', FTexOffsetEnable);
    Node.WriteAsBoolean('TexOffsetByRotate', FTexOffsetByRotate);
    Node.WriteAsString('LibMaterialName', FLibMaterialName);
    Node.WriteAsString('Name', FName);
    Node.WriteAsString('SummerLibMaterialName', FSummerLibMaterialName);
    Node.WriteAsString('AutumnLibMaterialName', FAutumnLibMaterialName);
    Node.WriteAsString('WinterLibMaterialName', FWinterLibMaterialName);
    Node.WriteAsString('SpringLibMaterialName', FSpringLibMaterialName);
    Result := True;
  end
  else Result := False;
end;

{ @routine $754BB0 TXPatternWater_LoadFromStruct }
function TXPatternWater.LoadFromStruct(Node: TOSWParserStruct): Boolean;
begin
  if Assigned(Node) then
  begin
    FName := Node.ReadAsString('Name', FName);
    FWidth := Node.ReadAsSingle('Width', FWidth);
    FHeight := Node.ReadAsSingle('Height', FHeight);
    FPosition := Node.ReadAsAffineVector('Position', NullVector, 3);
    Result := True;
  end
  else Result := False;
end;
{ @end $754BB0 }

function TXPatternWater.SaveToStruct(Node: TOSWParserStruct): Boolean;
begin
  if Node <> nil then
  begin
    Node.WriteAsString('Name', FName);
    Node.WriteAsSingle('Width', FWidth);
    Node.WriteAsSingle('Height', FHeight);
    Node.WriteAsAffineVector('Position', FPosition, 3);
    Result := True;
  end
  else Result := False;
end;

{ @routine $754CB0 TXPattern_Create }
constructor TXPattern.Create;
begin
  inherited Create;
  FObjects := TPersistentObjectList.Create;
  FDecals := TPersistentObjectList.Create;
  FWaters := TPersistentObjectList.Create;
  FTilesStand := True;
  FGameObjectsStand := True;
  FDecalsStand := True;
  FHeightFieldStand := True;
  FHeightFieldReplace := False;
  FHeightFieldReplaceForWater := False;
  FHeightFieldSmooth := True;
  FHeightFieldSmoothRadius := 3;
  FHeightFieldSmoothFactor := 4;
  FHeightFieldSmoothOffset := 2;
  FHeightFieldMinScale := 1;
  FHeightFieldMaxScale := 1;
  FHeightFieldScale := 1;
  FTerrainScale := 1;
  FObjectsScale := 1;
  FRotationAngle := 0;
  FPatternMaskStand := False;
  FCollisionStand := True;
  FObjectsOffset := False;
  FObjectsHeightOffset := False;
  FIgnoreMatrix := False;
  FObjAutoOffset := False;
  FHasCollision := False;
  FEnabled := True;
  FNativeSeason := stSummer;
  FSummer := True;
  FAutumn := True;
  FWinter := True;
  FSpring := True;
  TerrainLoaded := False;
  ObjectsLoaded := False;
  DecalsLoaded := False;
  WatersLoaded := False;
  FOwner := nil;
end;
{ @end $754CB0 }

{ @routine $754DD8 TXPattern_Destroy }
destructor TXPattern.Destroy;
begin
  Clear;
  FWaters.Free;
  FDecals.Free;
  FObjects.Free;
  inherited Destroy;
end;
{ @end $754DD8 }

function TXPattern.Add(Item: TXPatternObject): Integer; // @identity AddItem
begin
  Result := FObjects.Add(Item);
end;

{ @routine $754E1C TXPattern_Add }
function TXPattern.Add: TXPatternObject;
begin
  Result := TXPatternObject.Create;
  FObjects.Add(Result);
end;
{ @end $754E1C }

function TXPattern.AddDecal(Item: TXPatternDecal): Integer; // @identity AddDecalItem
begin
  Result := FDecals.Add(Item);
end;

{ @routine $754E40 TXPattern_AddDecal }
function TXPattern.AddDecal: TXPatternDecal;
begin
  Result := TXPatternDecal.Create;
  FDecals.Add(Result);
end;
{ @end $754E40 }

function TXPattern.AddWater(Item: TXPatternWater): Integer; // @identity AddWaterItem
begin
  Result := FWaters.Add(Item);
end;

{ @routine $754E64 TXPattern_AddWater }
function TXPattern.AddWater: TXPatternWater;
begin
  Result := TXPatternWater.Create;
  FWaters.Add(Result);
end;
{ @end $754E64 }

{ @routine $754E88 TXPattern_GetObject }
function TXPattern.GetObject(Index: Integer): TXPatternObject;
begin
  Result := TXPatternObject(FObjects[Index]);
end;
{ @end $754E88 }

{ @routine $754E9C TXPattern_GetDecal }
function TXPattern.GetDecal(Index: Integer): TXPatternDecal;
begin
  Result := TXPatternDecal(FDecals[Index]);
end;
{ @end $754E9C }

{ @routine $754EB0 TXPattern_GetWater }
function TXPattern.GetWater(Index: Integer): TXPatternWater;
begin
  Result := TXPatternWater(FWaters[Index]);
end;
{ @end $754EB0 }

{ @routine $754EC4 TXPattern_Delete }
procedure TXPattern.Delete(Index: Integer);
begin
  if (Index >= 0) and (Index < FObjects.Count) then
  begin
    TXPatternObject(FObjects[Index]).Free;
    FObjects.Delete(Index);
  end;
end;
{ @end $754EC4 }

{ @routine $754EF4 TXPattern_DeleteDecal }
procedure TXPattern.DeleteDecal(Index: Integer);
begin
  if (Index >= 0) and (Index < FDecals.Count) then
  begin
    TXPatternDecal(FDecals[Index]).Free;
    FDecals.Delete(Index);
  end;
end;
{ @end $754EF4 }

{ @routine $754F24 TXPattern_DeleteWater }
procedure TXPattern.DeleteWater(Index: Integer);
begin
  if (Index >= 0) and (Index < FWaters.Count) then
  begin
    TXPatternWater(FWaters[Index]).Free;
    FWaters.Delete(Index);
  end;
end;
{ @end $754F24 }

{ @routine $754F54 TXPattern_Clear }
procedure TXPattern.Clear;
var
  I: Integer;
begin
  FTileFlags := nil;
  FHeights := nil;
  FTileData := nil;
  FVertexData := nil;
  FCollisionData := nil;
  for I := FObjects.Count - 1 downto 0 do Delete(I);
  for I := FDecals.Count - 1 downto 0 do DeleteDecal(I);
  for I := FWaters.Count - 1 downto 0 do DeleteWater(I);
  TerrainLoaded := False;
  ObjectsLoaded := False;
  DecalsLoaded := False;
  WatersLoaded := False;
end;
{ @end $754F54 }

{ @routine $755010 TXPattern_SetCliffInfValue }
procedure TXPattern.SetCliffInfValue(Y, X: Integer; const Cell: TXCliffInf);
var
  HalfHeight, HalfWidth: Integer;
begin
  HalfHeight := FOwner.FTerrain.TerrainData.Height div 2;
  HalfWidth := FOwner.FTerrain.TerrainData.Width div 2;
  FOwner.FTerrain.TerrainData.SetCliffInf(X + HalfWidth, Y + HalfHeight, Cell);
end;
{ @end $755010 }

function TXPattern.GetCliffInfValue(Y, X: Integer): TXCliffInf;
var
  HalfHeight, HalfWidth: Integer;
begin
  HalfHeight := FOwner.FTerrain.TerrainData.Height div 2;
  HalfWidth := FOwner.FTerrain.TerrainData.Width div 2;
  Result := FOwner.FTerrain.TerrainData.GetCliffInf(X + HalfWidth, Y + HalfHeight);
end;

{ @routine $75505C TXPattern_SetCollisionMaskValue }
procedure TXPattern.SetCollisionMaskValue(Y, X, Priority: Integer);
var
  Row, Col: Integer;
begin
  if (Y > -FOwner.FWorld.Height div 2) and (Y < FOwner.FWorld.Height div 2) and
     (X > -FOwner.FWorld.Width div 2) and (X < FOwner.FWorld.Width div 2) then
  begin
    Row := Y + FOwner.FWorld.Height div 2;
    Col := X + FOwner.FWorld.Width div 2;
    if FOwner.FWorld.FTrackPriorityChanges then FOwner.FWorld.RecalcCellQuadTreesByTag(Row, Col, Priority);
    FOwner.FWorld.Cells[Row, Col].Priority := Priority;
  end;
end;
{ @end $75505C }

{ @routine $7550F8 TXPattern_GetCollisionMaskValue }
function TXPattern.GetCollisionMaskValue(Y, X: Integer): Integer;
begin
  Result := 0;
  if (Y > -FOwner.FWorld.Height div 2) and (Y < FOwner.FWorld.Height div 2) and
     (X > -FOwner.FWorld.Width div 2) and (X < FOwner.FWorld.Width div 2) then
    Result := FOwner.FWorld.Cells[Y + FOwner.FWorld.Height div 2, X + FOwner.FWorld.Width div 2].Priority;
end;
{ @end $7550F8 }

{ @routine $755168 TXPattern_SetPatternMaskValue }
procedure TXPattern.SetPatternMaskValue(Y, X: Integer; Value: Boolean);
begin
  FOwner.FPlacementMask.SetCell(Y + FOwner.FPlacementMask.FHeight div 2, X + FOwner.FPlacementMask.FWidth div 2, Value);
end;
{ @end $755168 }

function TXPattern.GetPatternMaskValue(Y, X: Integer): Boolean;
begin
  Result := FOwner.FPlacementMask.GetCell(Y + FOwner.FPlacementMask.FHeight div 2, X + FOwner.FPlacementMask.FWidth div 2);
end;

{ @routine $7551A8 TXPattern_SetHeightValue }
procedure TXPattern.SetHeightValue(Y, X: Integer; Value: Single);
var
  HalfHeight, HalfWidth, Border: Integer;
begin
  HalfHeight := FOwner.FTerrain.TerrainData.Height div 2;
  HalfWidth := FOwner.FTerrain.TerrainData.Width div 2;
  Border := OSWGeometry.Round(TXTerrainBorders(FOwner.FTerrain.Borders).BorderSize);
  if Y < -HalfHeight then
  begin
    if X < -HalfWidth then
      TXTerrainBorders(FOwner.FTerrain.Borders).Grids[bdNorthWest].SetHeightData(Y + Border + HalfHeight, X + Border + HalfWidth, Value)
    else if X <= HalfWidth then
      TXTerrainBorders(FOwner.FTerrain.Borders).Grids[bdNorth].SetHeightData(Y + Border + HalfHeight, X + HalfWidth, Value)
    else
      TXTerrainBorders(FOwner.FTerrain.Borders).Grids[bdNorthEast].SetHeightData(Y + Border + HalfHeight, X - HalfWidth, Value)
  end
  else if Y <= HalfHeight then
  begin
    if X < -HalfWidth then
      TXTerrainBorders(FOwner.FTerrain.Borders).Grids[bdWest].SetHeightData(Y + HalfHeight, X + Border + HalfWidth, Value)
    else if X <= HalfWidth then
      FOwner.FTerrain.TerrainData.SetHeightData(X + HalfWidth, HalfHeight - Y, Value)
    else
      TXTerrainBorders(FOwner.FTerrain.Borders).Grids[bdEast].SetHeightData(Y + HalfHeight, X - HalfWidth, Value)
  end
  else
  begin
    if X < -HalfWidth then
      TXTerrainBorders(FOwner.FTerrain.Borders).Grids[bdSouthWest].SetHeightData(Y - HalfHeight, X + Border + HalfWidth, Value)
    else if X <= HalfWidth then
      TXTerrainBorders(FOwner.FTerrain.Borders).Grids[bdSouth].SetHeightData(Y - HalfHeight, X + HalfWidth, Value)
    else
      TXTerrainBorders(FOwner.FTerrain.Borders).Grids[bdSouthEast].SetHeightData(Y - HalfHeight, X - HalfWidth, Value)
  end;
end;
{ @end $7551A8 }

{ @routine $7553A0 TXPattern_GetHeightValue }
function TXPattern.GetHeightValue(Y, X: Integer): Single;
var
  HalfHeight, HalfWidth, Border: Integer;
begin
  HalfHeight := FOwner.FTerrain.TerrainData.Height div 2;
  HalfWidth := FOwner.FTerrain.TerrainData.Width div 2;
  Border := TXTerrainBorders(FOwner.FTerrain.Borders).Grids[bdWest].Width;
  if Y < -HalfHeight then
  begin
    if X < -HalfWidth then
      Result := TXTerrainBorders(FOwner.FTerrain.Borders).Grids[bdNorthWest].GetHeightData(Y + Border + HalfHeight, X + Border + HalfWidth)
    else if X <= HalfWidth then
      Result := TXTerrainBorders(FOwner.FTerrain.Borders).Grids[bdNorth].GetHeightData(Y + Border + HalfHeight, X + HalfWidth)
    else
      Result := TXTerrainBorders(FOwner.FTerrain.Borders).Grids[bdNorthEast].GetHeightData(Y + Border + HalfHeight, X - HalfWidth)
  end
  else if Y <= HalfHeight then
  begin
    if X < -HalfWidth then
      Result := TXTerrainBorders(FOwner.FTerrain.Borders).Grids[bdWest].GetHeightData(Y + HalfHeight, X + Border + HalfWidth)
    else if X <= HalfWidth then
      Result := FOwner.FTerrain.TerrainData.GetHeightData(X + HalfWidth, HalfHeight - Y)
    else
      Result := TXTerrainBorders(FOwner.FTerrain.Borders).Grids[bdEast].GetHeightData(Y + HalfHeight, X - HalfWidth)
  end
  else
  begin
    if X < -HalfWidth then
      Result := TXTerrainBorders(FOwner.FTerrain.Borders).Grids[bdSouthWest].GetHeightData(Y - HalfHeight, X + Border + HalfWidth)
    else if X <= HalfWidth then
      Result := TXTerrainBorders(FOwner.FTerrain.Borders).Grids[bdSouth].GetHeightData(Y - HalfHeight, X + HalfWidth)
    else
      Result := TXTerrainBorders(FOwner.FTerrain.Borders).Grids[bdSouthEast].GetHeightData(Y - HalfHeight, X - HalfWidth)
  end;
end;
{ @end $7553A0 }

{ @routine $755664 TXPattern_SetTileInfValue }
procedure TXPattern.SetTileInfValue(Y, X: Integer; Value: TXTileInf; TranslateSeason: Boolean);
var
  HalfHeight, HalfWidth, Border: Integer;
  FirstCorner: Byte;

  // @nested $755578 ChangeIndex
  function ChangeIndex(Index: Integer): Integer; // @addr $755578
  var
    Tile: TXTileBlock;
    SeasonalTile: TXTileSeason;
    Name: AnsiString;
    MappedIndex: Integer;
  begin
    Result := Index;
    if FNativeSeason <> TXMap(FOwner.FMap).FSeasonSet.DefaultIndex then
    begin
      Tile := TXMap(FOwner.FMap).FSeasonSet.GetSeason(FNativeSeason).GetTileBlock(Index);
      if Tile <> nil then
      begin
        SeasonalTile := TXTileSeasonLibrary(FOwner.FTileSeasonLibrary).GetTileSeasonByTexName(Tile.FTileBlockName);
        if SeasonalTile <> nil then
          Name := SeasonalTile.GetTexNameBySeason(TXMap(FOwner.FMap).FSeasonSet.DefaultIndex);
      end;
      if Name <> '' then
      begin
        MappedIndex := TXMap(FOwner.FMap).FSeasonSet.GetSeason(
          TXMap(FOwner.FMap).FSeasonSet.DefaultIndex).FindTileBlock(Name);
        if MappedIndex >= 0 then Result := MappedIndex;
      end;
    end;
  end;
begin
  HalfHeight := FOwner.FTerrain.TerrainData.Height div 2;
  HalfWidth := FOwner.FTerrain.TerrainData.Width div 2;
  Border := OSWGeometry.Round(TXTerrainBorders(FOwner.FTerrain.Borders).BorderSize);
  if (Y < -HalfHeight) or (Y >= HalfHeight) or (X < -HalfWidth) or (X >= HalfWidth) then
  begin
    FirstCorner := Value.Corners[0, 0];
    Value.Corners[0, 0] := Value.Corners[0, 1];
    Value.Corners[0, 1] := Value.Corners[1, 1];
    Value.Corners[1, 1] := Value.Corners[1, 0];
    Value.Corners[1, 0] := FirstCorner;
  end;
  if FEnabled then
    if TranslateSeason then
    begin
      Value.Corners[0, 0] := ChangeIndex(Value.Corners[0, 0]);
      Value.Corners[0, 1] := ChangeIndex(Value.Corners[0, 1]);
      Value.Corners[1, 1] := ChangeIndex(Value.Corners[1, 1]);
      Value.Corners[1, 0] := ChangeIndex(Value.Corners[1, 0]);
    end;
  if Y < -HalfHeight then
  begin
    if X < -HalfWidth then
      TXTerrainBorders(FOwner.FTerrain.Borders).Grids[bdNorthWest].SetTileInf(-Y - HalfHeight - 1, X + Border + HalfWidth, Value)
    else if X < HalfWidth then
      TXTerrainBorders(FOwner.FTerrain.Borders).Grids[bdNorth].SetTileInf(-Y - HalfHeight - 1, X + HalfWidth, Value)
    else
      TXTerrainBorders(FOwner.FTerrain.Borders).Grids[bdNorthEast].SetTileInf(-Y - HalfHeight - 1, X - HalfWidth, Value)
  end
  else if Y < HalfHeight then
  begin
    if X < -HalfWidth then
      TXTerrainBorders(FOwner.FTerrain.Borders).Grids[bdWest].SetTileInf(-Y + HalfHeight - 1, X + Border + HalfWidth, Value)
    else if X < HalfWidth then
      FOwner.FTerrain.TerrainData.SetTileInf(X + HalfWidth, Y + HalfHeight, Value)
    else
      TXTerrainBorders(FOwner.FTerrain.Borders).Grids[bdEast].SetTileInf(-Y + HalfHeight - 1, X - HalfWidth, Value)
  end
  else
  begin
    if X < -HalfWidth then
      TXTerrainBorders(FOwner.FTerrain.Borders).Grids[bdSouthWest].SetTileInf(-Y + Border + HalfHeight - 1, X + Border + HalfWidth, Value)
    else if X < HalfWidth then
      TXTerrainBorders(FOwner.FTerrain.Borders).Grids[bdSouth].SetTileInf(-Y + Border + HalfHeight - 1, X + HalfWidth, Value)
    else
      TXTerrainBorders(FOwner.FTerrain.Borders).Grids[bdSouthEast].SetTileInf(-Y + Border + HalfHeight - 1, X - HalfWidth, Value)
  end;
end;
{ @end $755664 }

{ @routine $755920 TXPattern_GetTileInfValue }
function TXPattern.GetTileInfValue(Y, X: Integer): TXTileInf;
var
  HalfHeight, HalfWidth, Border: Integer;
  FirstCorner: Byte;
begin
  HalfHeight := FOwner.FTerrain.TerrainData.Height div 2;
  HalfWidth := FOwner.FTerrain.TerrainData.Width div 2;
  Border := TXTerrainBorders(FOwner.FTerrain.Borders).Grids[bdWest].Width;
  if Y < -HalfHeight then
  begin
    if X < -HalfWidth then
      Result := TXTerrainBorders(FOwner.FTerrain.Borders).Grids[bdNorthWest].GetTileInf(-Y - HalfHeight - 1, X + Border + HalfWidth)
    else if X < HalfWidth then
      Result := TXTerrainBorders(FOwner.FTerrain.Borders).Grids[bdNorth].GetTileInf(-Y - HalfHeight - 1, X + HalfWidth)
    else
      Result := TXTerrainBorders(FOwner.FTerrain.Borders).Grids[bdNorthEast].GetTileInf(-Y - HalfHeight - 1, X - HalfWidth)
  end
  else if Y < HalfHeight then
  begin
    if X < -HalfWidth then
      Result := TXTerrainBorders(FOwner.FTerrain.Borders).Grids[bdWest].GetTileInf(-Y + HalfHeight - 1, X + Border + HalfWidth)
    else if X < HalfWidth then
      Result := FOwner.FTerrain.TerrainData.GetTileInf(X + HalfWidth, Y + HalfHeight)
    else
      Result := TXTerrainBorders(FOwner.FTerrain.Borders).Grids[bdEast].GetTileInf(-Y + HalfHeight - 1, X - HalfWidth)
  end
  else
  begin
    if X < -HalfWidth then
      Result := TXTerrainBorders(FOwner.FTerrain.Borders).Grids[bdSouthWest].GetTileInf(-Y + Border + HalfHeight - 1, X + Border + HalfWidth)
    else if X < HalfWidth then
      Result := TXTerrainBorders(FOwner.FTerrain.Borders).Grids[bdSouth].GetTileInf(-Y + Border + HalfHeight - 1, X + HalfWidth)
    else
      Result := TXTerrainBorders(FOwner.FTerrain.Borders).Grids[bdSouthEast].GetTileInf(-Y + Border + HalfHeight - 1, X - HalfWidth)
  end;
  if (Y < -HalfHeight) or (Y >= HalfHeight) or (X < -HalfWidth) or (X >= HalfWidth) then
  begin
    FirstCorner := Result.Corners[0, 0];
    Result.Corners[0, 0] := Result.Corners[1, 0];
    Result.Corners[1, 0] := Result.Corners[1, 1];
    Result.Corners[1, 1] := Result.Corners[0, 1];
    Result.Corners[0, 1] := FirstCorner;
  end;
end;
{ @end $755920 }

{ @routine $755B88 TXPattern_GetMaskValue }
function TXPattern.GetMaskValue(X, Y: Integer): Boolean;
begin
  if (X > -1) and (X <= High(FTileFlags)) and (Y > -1) and (Y <= High(FTileFlags[X])) then
    Result := FTileFlags[X, Y]
  else
    Result := True;
end;
{ @end $755B88 }

{ @routine $755BC8 TXPattern_TurnTileInf }
function TXPattern.TurnTileInf(Cell: TXTileInf; Angle: Single): TXTileInf;
var
  I: Integer;
begin
  Result := Cell;
  if Angle < 0 then Angle := Angle + 2 * Pi;
  for I := 1 to OSWGeometry.Round(OSWGeometry.RadToDeg(Angle) / 90) do
  begin
    Result.Corners[0, 0] := Cell.Corners[0, 1];
    Result.Corners[1, 0] := Cell.Corners[0, 0];
    Result.Corners[1, 1] := Cell.Corners[1, 0];
    Result.Corners[0, 1] := Cell.Corners[1, 1];
    Cell := Result;
  end;
end;
{ @end $755BC8 }

{ @routine $755C6C TXPattern_TurnCliffInf }
function TXPattern.TurnCliffInf(Cell: TXCliffInf; Angle: Single): TXCliffInf;
var
  I: Integer;
begin
  Result := Cell;
  if Angle < 0 then Angle := Angle + 2 * Pi;
  for I := 1 to OSWGeometry.Round(OSWGeometry.RadToDeg(Angle) / 90) do
  begin
    Result.Corners[0, 0] := Cell.Corners[0, 1];
    Result.Corners[1, 0] := Cell.Corners[0, 0];
    Result.Corners[1, 1] := Cell.Corners[1, 0];
    Result.Corners[0, 1] := Cell.Corners[1, 1];
    Result.Flags[0, 0] := Cell.Flags[0, 1];
    Result.Flags[1, 0] := Cell.Flags[0, 0];
    Result.Flags[1, 1] := Cell.Flags[1, 0];
    Result.Flags[0, 1] := Cell.Flags[1, 1];
    Cell := Result;
  end;
end;
{ @end $755C6C }

{ @routine $755D1C TXPattern_TurnCollisionInf }
function TXPattern.TurnCollisionInf(Cell: TXCollisionInf; Angle: Single): TXCollisionInf;
var
  I: Integer;
begin
  Result := Cell;
  if Angle < 0 then Angle := Angle + 2 * Pi;
  for I := 1 to OSWGeometry.Round(OSWGeometry.RadToDeg(Angle) / 90) do
  begin
    Result.Priority[0, 0] := Cell.Priority[1, 0];
    Result.Priority[0, 1] := Cell.Priority[0, 0];
    Result.Priority[1, 1] := Cell.Priority[0, 1];
    Result.Priority[1, 0] := Cell.Priority[1, 1];
    Cell := Result;
  end;
end;
{ @end $755D1C }

{ @routine $755DB4 TXPattern_TerrainSmooth }
procedure TXPattern.TerrainSmooth(X, Y, Radius, Strength: Single);
var
  I, J, MinX, MaxX, MinY, MaxY: Integer;
  UnusedHeight, Up, Down, Left, Right: Single;
begin
  MinY := OSWGeometry.Round(Y - Radius);
  MaxY := OSWGeometry.Round(Y + Radius);
  MinX := OSWGeometry.Round(X - Radius);
  MaxX := OSWGeometry.Round(X + Radius);
  for J := MinY to MaxY do
    for I := MinX to MaxX do
      if Sqr(J - Y) + Sqr(I - X) < Sqr(Radius) then
      begin
        Up := GetHeightValue(J - 1, I);
        Down := GetHeightValue(J + 1, I);
        Left := GetHeightValue(J, I - 1);
        Right := GetHeightValue(J, I + 1);
        SetHeightValue(J, I, (Up + Down + Left + Right) / 4);
      end;
end;
{ @end $755DB4 }

procedure TXPattern.LoadFromArea(First, Last: TAffineVector);
var
  Cell: TPoint;
  Width, Height: Integer;
  Center: TVector;
  I, J, Left, Top, Right, Bottom: Integer;
  Stream: TFileStream;
  Masked: Boolean;
  GroundHeight: Single;
  Tile: TXTileInf;
  Cliff: TXCliffInf;
  Collision: TXCollisionInf;
  Candidates: TPersistentObjectList;
  PatternObject: TXPatternObject;
  PatternDecal: TXPatternDecal;
  PatternWater: TXPatternWater;
begin
  Clear;
  First[2] := -First[2];
  Last[2] := -Last[2];
  if First[0] > Last[0] then
  begin
    First[0] := First[0] + Last[0];
    Last[0] := First[0] - Last[0];
    First[0] := First[0] - Last[0];
  end;
  if First[2] > Last[2] then
  begin
    First[2] := First[2] + Last[2];
    Last[2] := First[2] - Last[2];
    First[2] := First[2] - Last[2];
  end;
  First[0] := OSWGeometry.Floor(First[0]);
  Last[0] := OSWGeometry.Floor(Last[0]) + 1;
  First[2] := OSWGeometry.Floor(First[2]);
  Last[2] := OSWGeometry.Floor(Last[2]) + 1;
  Left := OSWGeometry.Round(First[0]);
  Top := OSWGeometry.Round(First[2]);
  Right := OSWGeometry.Round(Last[0]);
  Bottom := OSWGeometry.Round(Last[2]);
  Width := Right - Left + 1;
  Height := Bottom - Top + 1;
  FWidth := Width;
  FHeight := Height;
  Stream := TFileStream.Create(GetPatternRootDir + FName + GetPatternRootExt, fmCreate);
  Stream.Write(Width, SizeOf(Width));
  Stream.Write(Height, SizeOf(Height));
  for I := Top to Bottom - 1 do
    for J := Left to Right - 1 do
    begin
      Masked := GetPatternMaskValue(I, J);
      Stream.Write(Masked, SizeOf(Masked));
    end;
  FHeightFieldMin := 3.4E38;
  FHeightFieldMax := -3.4E38;
  for I := Top to Bottom do
    for J := Left to Right do
    begin
      GroundHeight := GetHeightValue(I, J);
      if FHeightFieldMin > GroundHeight then FHeightFieldMin := GroundHeight;
      if FHeightFieldMax < GroundHeight then FHeightFieldMax := GroundHeight;
      Stream.Write(GroundHeight, SizeOf(GroundHeight));
    end;
  for I := Top to Bottom - 1 do
    for J := Left to Right - 1 do
    begin
      Tile := GetTileInfValue(I, J);
      Stream.Write(Tile, SizeOf(Tile));
    end;
  for I := Top to Bottom - 1 do
    for J := Left to Right - 1 do
    begin
      Collision.Priority[0, 0] := GetCollisionMaskValue(2 * I, 2 * J);
      Collision.Priority[0, 1] := GetCollisionMaskValue(2 * I, 2 * J + 1);
      Collision.Priority[1, 0] := GetCollisionMaskValue(2 * I + 1, 2 * J);
      Collision.Priority[1, 1] := GetCollisionMaskValue(2 * I + 1, 2 * J + 1);
      Stream.Write(Collision, SizeOf(Collision));
    end;
  for I := Top to Bottom - 1 do
    for J := Left to Right - 1 do
    begin
      Cliff := GetCliffInfValue(I, J);
      Stream.Write(Cliff, SizeOf(Cliff));
    end;
  Stream.Free;

  Candidates := TPersistentObjectList.Create;
  if (First[0] = Last[0]) and (First[2] = Last[2]) then
    TXSpacePartition(FOwner.FSpacePartition).GetChildrenInPoint(First[0], First[2], Candidates)
  else
  begin
    if First[0] = Last[0] then Last[0] := First[0] + 0.1;
    if First[2] = Last[2] then Last[2] := First[2] + 0.1;
    TXSpacePartition(FOwner.FSpacePartition).GetChildrenInArea(First[0], First[2], Last[0], Last[2], Candidates);
  end;
  Center[0] := (First[0] + Last[0]) / 2;
  Center[1] := 0;
  Center[2] := (First[2] + Last[2]) / 2;
  for I := 0 to Candidates.Count - 1 do
    if Candidates[I] is TXGameObject then
    begin
      Cell := FOwner.FPlacementMask.PositionToMask(TXGameObject(Candidates[I]).FPosition.AsAffineVector);
      if not FOwner.FPlacementMask.GetCell(Cell.Y, Cell.X) and
        (TXGameObject(Candidates[I]).FPosition.AsAffineVector[0] >= First[0]) and
        (TXGameObject(Candidates[I]).FPosition.AsAffineVector[0] <= Last[0]) and
        (TXGameObject(Candidates[I]).FPosition.AsAffineVector[2] >= First[2]) and
        (TXGameObject(Candidates[I]).FPosition.AsAffineVector[2] <= Last[2]) then
      begin
        PatternObject := Add;
        PatternObject.FRaceName := TXGameObject(Candidates[I]).GetRaceName;
        PatternObject.FBaseName := TXGameObject(Candidates[I]).GetBaseName;
        PatternObject.FPosition := VectorSubtract(TXGameObject(Candidates[I]).FPosition.AsVector, Center);
        PatternObject.FDirection := TXGameObject(Candidates[I]).FDirection.AsVector;
        PatternObject.FUp := TXGameObject(Candidates[I]).FUp.AsVector;
        PatternObject.FScaling := TXGameObject(Candidates[I]).FScale.AsVector;
      end;
    end
    else if Candidates[I] is TXDecal then
    begin
      Cell := FOwner.FPlacementMask.PositionToMask(TXDecal(Candidates[I]).FPosition.AsAffineVector);
      if not FOwner.FPlacementMask.GetCell(Cell.Y, Cell.X) and
        (TXDecal(Candidates[I]).FPosition.AsAffineVector[0] >= First[0]) and
        (TXDecal(Candidates[I]).FPosition.AsAffineVector[0] <= Last[0]) and
        (TXDecal(Candidates[I]).FPosition.AsAffineVector[2] >= First[2]) and
        (TXDecal(Candidates[I]).FPosition.AsAffineVector[2] <= Last[2]) then
      begin
        PatternDecal := AddDecal;
        PatternDecal.FWidth := TXDecal(Candidates[I]).Width;
        PatternDecal.FHeight := TXDecal(Candidates[I]).Height;
        PatternDecal.FPosition := VectorSubtract(TXDecal(Candidates[I]).FPosition.AsAffineVector, AffineVectorMake(Center));
        PatternDecal.FTexOffset := TXDecal(Candidates[I]).TexOffset;
        PatternDecal.FScaleFactor := TXDecal(Candidates[I]).ScaleFactor;
        PatternDecal.FTexScale := TXDecal(Candidates[I]).TexScale;
        PatternDecal.FTexRollAngle := TXDecal(Candidates[I]).GetTexRollAngle;
        PatternDecal.FEpsilon := TXDecal(Candidates[I]).Epsilon;
        PatternDecal.FTexRotateEnable := TXDecal(Candidates[I]).TexRotateEnable;
        PatternDecal.FTexScaleEnable := TXDecal(Candidates[I]).TexScaleEnable;
        PatternDecal.FTexOffsetEnable := TXDecal(Candidates[I]).TexOffsetEnable;
        PatternDecal.FTexOffsetByRotate := TXDecal(Candidates[I]).TexOffsetByRotate;
        PatternDecal.FLibMaterialName := TXDecal(Candidates[I]).Material.LibMaterialName;
        PatternDecal.FName := TXDecal(Candidates[I]).Name;
        PatternDecal.FSummerLibMaterialName := TXDecal(Candidates[I]).SummerLibMaterialName;
        PatternDecal.FAutumnLibMaterialName := TXDecal(Candidates[I]).AutumnLibMaterialName;
        PatternDecal.FWinterLibMaterialName := TXDecal(Candidates[I]).WinterLibMaterialName;
        PatternDecal.FSpringLibMaterialName := TXDecal(Candidates[I]).SpringLibMaterialName;
      end;
    end
    else if Candidates[I] is TXWaterField then
    begin
      Cell := FOwner.FPlacementMask.PositionToMask(TXWaterField(Candidates[I]).FPosition.AsAffineVector);
      if not FOwner.FPlacementMask.GetCell(Cell.Y, Cell.X) and
        (TXWaterField(Candidates[I]).FPosition.AsAffineVector[0] >= First[0]) and
        (TXWaterField(Candidates[I]).FPosition.AsAffineVector[0] <= Last[0]) and
        (TXWaterField(Candidates[I]).FPosition.AsAffineVector[2] >= First[2]) and
        (TXWaterField(Candidates[I]).FPosition.AsAffineVector[2] <= Last[2]) then
      begin
        PatternWater := AddWater;
        PatternWater.FName := TXWaterField(Candidates[I]).Name;
        PatternWater.FWidth := TXWaterField(Candidates[I]).Width;
        PatternWater.FHeight := TXWaterField(Candidates[I]).Depth;
        PatternWater.FPosition := VectorSubtract(TXWaterField(Candidates[I]).FPosition.AsAffineVector, AffineVectorMake(Center));
      end;
    end;
  Candidates.Destroy;
  ObjectsLoaded := True;
  DecalsLoaded := True;
  WatersLoaded := True;
end;

{ @routine $755F30 TXPattern_StandWithObjectAngles }
procedure TXPattern.Stand(Player: TXPlayer; X, Y, Angle, MinObjectAngle, MaxObjectAngle: Single; Editor: Boolean); // @identity StandWithObjectAngles
var
  GroundHeight: Single;
  Row, MaxX, MaxY: Integer;
  HeightScale: Single;
  TargetY, TargetX: Integer;
  PlaceObject, HasCliffEdge: Boolean;
  OriginX, OriginY: Single;
  UnreferencedOriginValue: Integer; // Unreferenced local in the Windows frame.
  SkipCell: Boolean;
  HeightValue: Single;
  Surface: TXTileInf;
  Cliff: TXCliffInf;
  Priorities: TXCollisionInf;
  Mask: array of array of Boolean;
  GameObject: TXGameObject;
  HalfWidth, HalfHeight: Integer;
  Source, Rotated: TAffineVector;
  UnreferencedVectorSlots: array[0..23] of Byte; // Unreferenced native frame storage.
  GridPosition, Position: TAffineVector;
  CenterX, CenterY, ObjectOriginX, ObjectOriginY: Single;
  Sine, Cosine, FirstSlope, SecondSlope: Single;
  Col, MinX, MinY, I: Integer;
  C, B, A, Normal, GridOffset, OriginOffset: TAffineVector;
  PatternObject: TXPatternObject;
  PatternDecal: TXPatternDecal;
  PatternWater: TXPatternWater;
  Decal: TXDecal;
  Water: TXWaterField;
  CosA, SinA: Integer;
  MidX, MidY, SmoothDist: Single;
  NeedSeasonTranslate: Boolean;
  SeasonMap: array[0..255] of SmallInt;
  LoadStream: TStream;
  LoadParser: TOSWParserEx;
  LoadSection, LoadChild: TOSWParserStruct;
  PatIdx: Integer;

  function MapSeasonCorner(Index: Byte): Byte;
  var
    Mapped: SmallInt;
    Tile: TXTileBlock;
    SeasonalTile: TXTileSeason;
    TexName: AnsiString;
    MappedIndex: Integer;
  begin
    Mapped := SeasonMap[Index];
    if Mapped >= 0 then
    begin
      Result := Byte(Mapped);
      Exit;
    end;
    MappedIndex := Index;
    TexName := '';
    Tile := TXMap(FOwner.FMap).FSeasonSet.GetSeason(FNativeSeason).GetTileBlock(Index);
    if Tile <> nil then
    begin
      SeasonalTile := TXTileSeasonLibrary(FOwner.FTileSeasonLibrary).GetTileSeasonByTexName(Tile.FTileBlockName);
      if SeasonalTile <> nil then
        TexName := SeasonalTile.GetTexNameBySeason(TXMap(FOwner.FMap).FSeasonSet.DefaultIndex);
    end;
    if TexName <> '' then
    begin
      MappedIndex := TXMap(FOwner.FMap).FSeasonSet.GetSeason(
        TXMap(FOwner.FMap).FSeasonSet.DefaultIndex).FindTileBlock(TexName);
      if MappedIndex < 0 then MappedIndex := Index;
    end;
    SeasonMap[Index] := SmallInt(MappedIndex);
    Result := Byte(MappedIndex);
  end;

begin
  if not TerrainLoaded then LoadBin;
  if (not ObjectsLoaded or not DecalsLoaded or not WatersLoaded) and
     (FOwner <> nil) and
     ((Ord(not ObjectsLoaded) + Ord(not DecalsLoaded) + Ord(not WatersLoaded)) > 1) and
     FileStreamExists(FOwner.FFileName) then
  begin
    PatIdx := FOwner.FPatterns.IndexOf(Self);
    if (PatIdx >= 0) and (PatIdx < FOwner.FPatterns.Count) then
    begin
      LoadStream := CreateFileStream(FOwner.FFileName, 0, False);
      LoadParser := TOSWParserEx.Create;
      try
        LoadParser.LoadFromStream(LoadStream);
        if PatIdx < LoadParser.GetCount then
        begin
          LoadSection := LoadParser.GetSection(PatIdx);
          if not SameText(LoadSection.ReadAsString('Name', ''), FName) then
            LoadSection := FOwner.GetPatternParserStructByPatternName(LoadParser, FName);
        end
        else LoadSection := FOwner.GetPatternParserStructByPatternName(LoadParser, FName);
        if Assigned(LoadSection) then
        begin
          if not ObjectsLoaded then
          begin
            LoadChild := LoadSection.GetChild('Objects');
            if Assigned(LoadChild) then
              for I := 0 to LoadChild.GetCount - 1 do
                Add.LoadFromStruct(LoadChild.GetChildByIndex(I));
          end;
          if not DecalsLoaded then
          begin
            LoadChild := LoadSection.GetChild('Decals');
            if Assigned(LoadChild) then
              for I := 0 to LoadChild.GetCount - 1 do
                AddDecal.LoadFromStruct(LoadChild.GetChildByIndex(I));
          end;
          if not WatersLoaded then
          begin
            LoadChild := LoadSection.GetChild('Waters');
            if Assigned(LoadChild) then
              for I := 0 to LoadChild.GetCount - 1 do
                AddWater.LoadFromStruct(LoadChild.GetChildByIndex(I));
          end;
        end;
      finally
        LoadParser.Free;
        LoadStream.Free;
      end;
    end;
    ObjectsLoaded := True;
    DecalsLoaded := True;
    WatersLoaded := True;
  end
  else
  begin
    if not ObjectsLoaded then LoadObj;
    if not DecalsLoaded then LoadDecals;
    if not WatersLoaded then LoadWaters;
  end;
  if Abs(Angle - Round(Angle / (Pi / 2)) * (Pi / 2)) < XMath.Epsilon then
  begin
    SetAffineVector(OriginOffset, FOffsetX, 0, FOffsetZ);
    RotateVectorAroundY(OriginOffset, -Angle);
    OriginX := X + OriginOffset[0];
    OriginY := Y + OriginOffset[2];
  end
  else
  begin
    OriginX := X + FOffsetX;
    OriginY := Y + FOffsetZ;
  end;
  HalfWidth := (FWidth - 1) div 2;
  HalfHeight := (FHeight - 1) div 2;
  MinX := Floor(OriginX - HalfWidth);
  MinY := Floor(OriginY - HalfHeight);
  MaxX := FWidth + MinX - 1;
  MaxY := FHeight + MinY - 1;
  MidX := (MinX + MaxX) / 2;
  MidY := (MinY + MaxY) / 2;
  CosA := Round(Cos(Angle));
  SinA := Round(Sin(Angle));
  CenterX := Floor(MidX) + 0.5;
  ObjectOriginX := MidX - CenterX;
  CenterY := Floor(MidY) + 0.5;
  ObjectOriginY := MidY - CenterY;
  SetVector(GridOffset, ObjectOriginX, 0, ObjectOriginY);
  RotateVectorAroundY(GridOffset, 2 * Pi - Angle);
  ObjectOriginX := GridOffset[0] + CenterX;
  ObjectOriginY := GridOffset[2] + CenterY;
  SetLength(Mask, MaxY - MinY + 1, MaxX - MinX + 1);
  for Row := 0 to MaxY - MinY do Mask[Row][MaxX - MinX] := True;
  for Col := 0 to MaxX - MinX do Mask[MaxY - MinY][Col] := True;
  for Row := MinY to MaxY - 1 do
    for Col := MinX to MaxX - 1 do
    begin
      SkipCell := FTileFlags[Row - MinY][Col - MinX];
      TargetY := Round(CosA * (Row - CenterY + 0.5) +
        SinA * (Col - CenterX + 0.5) + CenterY - 0.5);
      TargetX := Round(CosA * (Col - CenterX + 0.5) -
        SinA * (Row - CenterY + 0.5) + CenterX - 0.5);
      if FPatternMaskStand and SkipCell then SetPatternMaskValue(TargetY, TargetX, SkipCell);
      if FPatternMaskReverceStand and not SkipCell then SetPatternMaskValue(TargetY, TargetX, not SkipCell);
      Mask[Row - MinY][Col - MinX] := SkipCell;
    end;
  if FHeightFieldUseRndScale then
    HeightScale := OSWGeometry.Lerp(FHeightFieldMinScale, FHeightFieldMaxScale, Random)
  else HeightScale := FHeightFieldScale;
  GroundHeight := FOwner.FTerrain.RayCastIntersect2(OriginX, -OriginY);
  if FHeightFieldStand then
    for Row := MinY to MaxY do
      for Col := MinX to MaxX do
      begin
        TargetY := Floor((Row - MidY) * CosA +
          (Col - MidX) * SinA + MidY);
        TargetX := Floor((Col - MidX) * CosA -
          (Row - MidY) * SinA + MidX);
        HeightValue := FHeights[Row - MinY][Col - MinX];
        if not FHeightFieldReplaceForWater then
          HeightValue := (HeightValue - FHeightFieldMin) * HeightScale + FHeightFieldMin
        else HeightValue := HeightValue * HeightScale;
        if not Mask[Row - MinY][Col - MinX] then
          if FHeightFieldReplaceForWater then
            SetHeightValue(TargetY, TargetX, HeightValue + FHeightFieldOffset)
          else if FHeightFieldReplace then
            SetHeightValue(TargetY, TargetX, GroundHeight + HeightValue + FHeightFieldOffset)
          else
            SetHeightValue(TargetY, TargetX, (GroundHeight - GetHeightValue(TargetY, TargetX)) *
              FTerrainScale + HeightValue + FHeightFieldOffset + GetHeightValue(TargetY, TargetX));
      end;
  if FTilesStand then
  begin
    NeedSeasonTranslate := FEnabled and (FNativeSeason <> TXMap(FOwner.FMap).FSeasonSet.DefaultIndex);
    if NeedSeasonTranslate then
      for I := 0 to 255 do SeasonMap[I] := -1;
    for Row := MinY to MaxY - 1 do
      for Col := MinX to MaxX - 1 do
      begin
        TargetY := Floor((Row - MidY) * CosA +
          (Col - MidX) * SinA + MidY);
        TargetX := Floor((Col - MidX) * CosA -
          (Row - MidY) * SinA + MidX);
        Surface := FTileData[Row - MinY][Col - MinX];
        if not Mask[Row - MinY][Col - MinX] then
        begin
          Surface := TurnTileInf(Surface, Angle);
          if NeedSeasonTranslate then
          begin
            Surface.Corners[0, 0] := MapSeasonCorner(Surface.Corners[0, 0]);
            Surface.Corners[0, 1] := MapSeasonCorner(Surface.Corners[0, 1]);
            Surface.Corners[1, 1] := MapSeasonCorner(Surface.Corners[1, 1]);
            Surface.Corners[1, 0] := MapSeasonCorner(Surface.Corners[1, 0]);
          end;
          SetTileInfValue(TargetY, TargetX, Surface, False);
        end;
      end;
  end;
  if FCollisionStand then
    for Row := MinY to MaxY - 1 do
      for Col := MinX to MaxX - 1 do
      begin
        TargetY := Floor((Row - MidY) * CosA +
          (Col - MidX) * SinA + MidY);
        TargetX := Floor((Col - MidX) * CosA -
          (Row - MidY) * SinA + MidX);
        Priorities := FVertexData[Row - MinY][Col - MinX];
        if not Mask[Row - MinY][Col - MinX] then
        begin
          Priorities := TurnCollisionInf(Priorities, Angle);
          if GetCollisionMaskValue(2 * TargetY, 2 * TargetX) = 0 then
            SetCollisionMaskValue(2 * TargetY, 2 * TargetX, Priorities.Priority[0, 0]);
          if GetCollisionMaskValue(2 * TargetY, 2 * TargetX + 1) = 0 then
            SetCollisionMaskValue(2 * TargetY, 2 * TargetX + 1, Priorities.Priority[0, 1]);
          if GetCollisionMaskValue(2 * TargetY + 1, 2 * TargetX) = 0 then
            SetCollisionMaskValue(2 * TargetY + 1, 2 * TargetX, Priorities.Priority[1, 0]);
          if GetCollisionMaskValue(2 * TargetY + 1, 2 * TargetX + 1) = 0 then
            SetCollisionMaskValue(2 * TargetY + 1, 2 * TargetX + 1, Priorities.Priority[1, 1]);
        end;
      end;
  HasCliffEdge := False;
  if FHasCollision then
    for Row := MinY to MaxY - 1 do
      for Col := MinX to MaxX - 1 do
      begin
        TargetY := Floor((Row - MidY) * CosA +
          (Col - MidX) * SinA + MidY);
        TargetX := Floor((Col - MidX) * CosA -
          (Row - MidY) * SinA + MidX);
        Cliff := FCollisionData[Row - MinY][Col - MinX];
        if not Mask[Row - MinY][Col - MinX] then
          SetCliffInfValue(TargetY, TargetX, TurnCliffInf(Cliff, Angle));
        if Cliff.EdgeX > -1 then HasCliffEdge := True;
      end;
  if FHeightFieldStand and FHeightFieldSmooth then
    for Row := MinY to MaxY do
      for Col := MinX to MaxX do
      begin
        TargetY := Floor((Row - MidY) * CosA +
          (Col - MidX) * SinA + MidY);
        TargetX := Floor((Col - MidX) * CosA -
          (Row - MidY) * SinA + MidX);
        if not Mask[Row - MinY][Col - MinX] and
          ((Row = MinY) or (Row = MaxY) or (Col = MinX) or (Col = MaxX) or
           Mask[Row - MinY + 1][Col - MinX] or Mask[Row - MinY - 1][Col - MinX] or
           Mask[Row - MinY][Col - MinX + 1] or Mask[Row - MinY][Col - MinX + 1] or
           Mask[Row - MinY + 1][Col - MinX + 1] or
           Mask[Row - MinY + 1][Col - MinX - 1] or Mask[Row - MinY - 1][Col - MinX - 1] or
           Mask[Row - MinY - 1][Col - MinX + 1]) then
        begin
          SmoothDist := Sqrt(Sqr(TargetX - OriginX) + Sqr(TargetY - OriginY));
          if SmoothDist > 1e-6 then
            for I := 0 to FHeightFieldSmoothFactor - 1 do
              TerrainSmooth(Round((TargetX - OriginX) *
                (FHeightFieldSmoothRadius - FHeightFieldSmoothOffset) /
                SmoothDist + TargetX),
                Round(((FHeightFieldSmoothRadius - FHeightFieldSmoothOffset) * 0.8) * (TargetY - OriginY) /
                SmoothDist + TargetY),
                FHeightFieldSmoothRadius, 0)
          else
            for I := 0 to FHeightFieldSmoothFactor - 1 do
              TerrainSmooth(TargetX, TargetY, FHeightFieldSmoothRadius, 0);
        end;
      end;
  if HasCliffEdge then
  begin
    FOwner.FTerrain.Smooth(Round(OriginX), -Round(OriginY), True,
      Round(Sqrt(Sqr(FWidth) + Sqr(FHeight)) / 2) + 1);
    FOwner.FTerrain.Smooth(Round(OriginX), -Round(OriginY), True,
      Round(Sqrt(Sqr(FWidth) + Sqr(FHeight)) / 2) + 1);
  end;
  if FTilesStand then
    for Row := MinY to MaxY - 1 do
      for Col := MinX to MaxX - 1 do
        if Mask[Row - MinY][Col - MinX] then
        begin
          if (Row <> MinY) and not Mask[Row - MinY - 1][Col - MinX] then
          begin
            TargetY := Floor((Row - 1 - (MinY + MaxY) / 2) * Round(Cos(Angle)) +
              (Col - (MinX + MaxX) / 2) * Round(Sin(Angle)) + (MinY + MaxY) / 2);
            TargetX := Floor((Col - (MinX + MaxX) / 2) * Round(Cos(Angle)) -
              (Row - 1 - (MinY + MaxY) / 2) * Round(Sin(Angle)) + (MinX + MaxX) / 2);
            Surface := TurnTileInf(GetTileInfValue(TargetY, TargetX), -Angle);
            TargetY := Floor((Row - (MinY + MaxY) / 2) * Round(Cos(Angle)) +
              (Col - (MinX + MaxX) / 2) * Round(Sin(Angle)) + (MinY + MaxY) / 2);
            TargetX := Floor((Col - (MinX + MaxX) / 2) * Round(Cos(Angle)) -
              (Row - (MinY + MaxY) / 2) * Round(Sin(Angle)) + (MinX + MaxX) / 2);
            Surface.Corners[0, 1] :=
              TurnTileInf(GetTileInfValue(TargetY, TargetX), -Angle).Corners[0, 0];
            Surface.Corners[1, 1] :=
              TurnTileInf(GetTileInfValue(TargetY, TargetX), -Angle).Corners[1, 0];
            TargetY := Floor((Row - 1 - (MinY + MaxY) / 2) * Round(Cos(Angle)) +
              (Col - (MinX + MaxX) / 2) * Round(Sin(Angle)) + (MinY + MaxY) / 2);
            TargetX := Floor((Col - (MinX + MaxX) / 2) * Round(Cos(Angle)) -
              (Row - 1 - (MinY + MaxY) / 2) * Round(Sin(Angle)) + (MinX + MaxX) / 2);
            SetTileInfValue(TargetY, TargetX, TurnTileInf(Surface, Angle), False);
          end;
          if (Row <> MaxY) and not Mask[Row - MinY + 1][Col - MinX] then
          begin
            TargetY := Floor((Row + 1 - (MinY + MaxY) / 2) * Round(Cos(Angle)) +
              (Col - (MinX + MaxX) / 2) * Round(Sin(Angle)) + (MinY + MaxY) / 2);
            TargetX := Floor((Col - (MinX + MaxX) / 2) * Round(Cos(Angle)) -
              (Row + 1 - (MinY + MaxY) / 2) * Round(Sin(Angle)) + (MinX + MaxX) / 2);
            Surface := TurnTileInf(GetTileInfValue(TargetY, TargetX), -Angle);
            TargetY := Floor((Row - (MinY + MaxY) / 2) * Round(Cos(Angle)) +
              (Col - (MinX + MaxX) / 2) * Round(Sin(Angle)) + (MinY + MaxY) / 2);
            TargetX := Floor((Col - (MinX + MaxX) / 2) * Round(Cos(Angle)) -
              (Row - (MinY + MaxY) / 2) * Round(Sin(Angle)) + (MinX + MaxX) / 2);
            Surface.Corners[0, 0] :=
              TurnTileInf(GetTileInfValue(TargetY, TargetX), -Angle).Corners[0, 1];
            Surface.Corners[1, 0] :=
              TurnTileInf(GetTileInfValue(TargetY, TargetX), -Angle).Corners[1, 1];
            TargetY := Floor((Row + 1 - (MinY + MaxY) / 2) * Round(Cos(Angle)) +
              (Col - (MinX + MaxX) / 2) * Round(Sin(Angle)) + (MinY + MaxY) / 2);
            TargetX := Floor((Col - (MinX + MaxX) / 2) * Round(Cos(Angle)) -
              (Row + 1 - (MinY + MaxY) / 2) * Round(Sin(Angle)) + (MinX + MaxX) / 2);
            SetTileInfValue(TargetY, TargetX, TurnTileInf(Surface, Angle), False);
          end;
          if (Col <> MinX) and not Mask[Row - MinY][Col - MinX - 1] then
          begin
            TargetY := Floor((Row - (MinY + MaxY) / 2) * Round(Cos(Angle)) +
              (Col - 1 - (MinX + MaxX) / 2) * Round(Sin(Angle)) + (MinY + MaxY) / 2);
            TargetX := Floor((Col - 1 - (MinX + MaxX) / 2) * Round(Cos(Angle)) -
              (Row - (MinY + MaxY) / 2) * Round(Sin(Angle)) + (MinX + MaxX) / 2);
            Surface := TurnTileInf(GetTileInfValue(TargetY, TargetX), -Angle);
            TargetY := Floor((Row - (MinY + MaxY) / 2) * Round(Cos(Angle)) +
              (Col - (MinX + MaxX) / 2) * Round(Sin(Angle)) + (MinY + MaxY) / 2);
            TargetX := Floor((Col - (MinX + MaxX) / 2) * Round(Cos(Angle)) -
              (Row - (MinY + MaxY) / 2) * Round(Sin(Angle)) + (MinX + MaxX) / 2);
            Surface.Corners[1, 0] :=
              TurnTileInf(GetTileInfValue(TargetY, TargetX), -Angle).Corners[0, 0];
            Surface.Corners[1, 1] :=
              TurnTileInf(GetTileInfValue(TargetY, TargetX), -Angle).Corners[0, 1];
            TargetY := Floor((Row - (MinY + MaxY) / 2) * Round(Cos(Angle)) +
              (Col - 1 - (MinX + MaxX) / 2) * Round(Sin(Angle)) + (MinY + MaxY) / 2);
            TargetX := Floor((Col - 1 - (MinX + MaxX) / 2) * Round(Cos(Angle)) -
              (Row - (MinY + MaxY) / 2) * Round(Sin(Angle)) + (MinX + MaxX) / 2);
            SetTileInfValue(TargetY, TargetX, TurnTileInf(Surface, Angle), False);
          end;
          if (Col <> MaxX) and not Mask[Row - MinY][Col - MinX + 1] then
          begin
            TargetY := Floor((Row - (MinY + MaxY) / 2) * Round(Cos(Angle)) +
              (Col + 1 - (MinX + MaxX) / 2) * Round(Sin(Angle)) + (MinY + MaxY) / 2);
            TargetX := Floor((Col + 1 - (MinX + MaxX) / 2) * Round(Cos(Angle)) -
              (Row - (MinY + MaxY) / 2) * Round(Sin(Angle)) + (MinX + MaxX) / 2);
            Surface := TurnTileInf(GetTileInfValue(TargetY, TargetX), -Angle);
            TargetY := Floor((Row - (MinY + MaxY) / 2) * Round(Cos(Angle)) +
              (Col - (MinX + MaxX) / 2) * Round(Sin(Angle)) + (MinY + MaxY) / 2);
            TargetX := Floor((Col - (MinX + MaxX) / 2) * Round(Cos(Angle)) -
              (Row - (MinY + MaxY) / 2) * Round(Sin(Angle)) + (MinX + MaxX) / 2);
            Surface.Corners[0, 0] :=
              TurnTileInf(GetTileInfValue(TargetY, TargetX), -Angle).Corners[1, 0];
            Surface.Corners[0, 1] :=
              TurnTileInf(GetTileInfValue(TargetY, TargetX), -Angle).Corners[1, 1];
            TargetY := Floor((Row - (MinY + MaxY) / 2) * Round(Cos(Angle)) +
              (Col + 1 - (MinX + MaxX) / 2) * Round(Sin(Angle)) + (MinY + MaxY) / 2);
            TargetX := Floor((Col + 1 - (MinX + MaxX) / 2) * Round(Cos(Angle)) -
              (Row - (MinY + MaxY) / 2) * Round(Sin(Angle)) + (MinX + MaxX) / 2);
            SetTileInfValue(TargetY, TargetX, TurnTileInf(Surface, Angle), False);
          end;
          if (Row <> MinY) and (Col <> MinX) and not Mask[Row - MinY - 1][Col - MinX - 1] then
          begin
            TargetY := Floor((Row - 1 - (MinY + MaxY) / 2) * Round(Cos(Angle)) +
              (Col - 1 - (MinX + MaxX) / 2) * Round(Sin(Angle)) + (MinY + MaxY) / 2);
            TargetX := Floor((Col - 1 - (MinX + MaxX) / 2) * Round(Cos(Angle)) -
              (Row - 1 - (MinY + MaxY) / 2) * Round(Sin(Angle)) + (MinX + MaxX) / 2);
            Surface := TurnTileInf(GetTileInfValue(TargetY, TargetX), -Angle);
            TargetY := Floor((Row - (MinY + MaxY) / 2) * Round(Cos(Angle)) +
              (Col - (MinX + MaxX) / 2) * Round(Sin(Angle)) + (MinY + MaxY) / 2);
            TargetX := Floor((Col - (MinX + MaxX) / 2) * Round(Cos(Angle)) -
              (Row - (MinY + MaxY) / 2) * Round(Sin(Angle)) + (MinX + MaxX) / 2);
            Surface.Corners[1, 1] :=
              TurnTileInf(GetTileInfValue(TargetY, TargetX), -Angle).Corners[0, 0];
            TargetY := Floor((Row - 1 - (MinY + MaxY) / 2) * Round(Cos(Angle)) +
              (Col - 1 - (MinX + MaxX) / 2) * Round(Sin(Angle)) + (MinY + MaxY) / 2);
            TargetX := Floor((Col - 1 - (MinX + MaxX) / 2) * Round(Cos(Angle)) -
              (Row - 1 - (MinY + MaxY) / 2) * Round(Sin(Angle)) + (MinX + MaxX) / 2);
            SetTileInfValue(TargetY, TargetX, TurnTileInf(Surface, Angle), False);
          end;
          if (Row <> MinY) and (Col <> MaxX) and not Mask[Row - MinY - 1][Col - MinX + 1] then
          begin
            TargetY := Floor((Row - 1 - (MinY + MaxY) / 2) * Round(Cos(Angle)) +
              (Col + 1 - (MinX + MaxX) / 2) * Round(Sin(Angle)) + (MinY + MaxY) / 2);
            TargetX := Floor((Col + 1 - (MinX + MaxX) / 2) * Round(Cos(Angle)) -
              (Row - 1 - (MinY + MaxY) / 2) * Round(Sin(Angle)) + (MinX + MaxX) / 2);
            Surface := TurnTileInf(GetTileInfValue(TargetY, TargetX), -Angle);
            TargetY := Floor((Row - (MinY + MaxY) / 2) * Round(Cos(Angle)) +
              (Col - (MinX + MaxX) / 2) * Round(Sin(Angle)) + (MinY + MaxY) / 2);
            TargetX := Floor((Col - (MinX + MaxX) / 2) * Round(Cos(Angle)) -
              (Row - (MinY + MaxY) / 2) * Round(Sin(Angle)) + (MinX + MaxX) / 2);
            Surface.Corners[0, 1] :=
              TurnTileInf(GetTileInfValue(TargetY, TargetX), -Angle).Corners[1, 0];
            TargetY := Floor((Row - 1 - (MinY + MaxY) / 2) * Round(Cos(Angle)) +
              (Col + 1 - (MinX + MaxX) / 2) * Round(Sin(Angle)) + (MinY + MaxY) / 2);
            TargetX := Floor((Col + 1 - (MinX + MaxX) / 2) * Round(Cos(Angle)) -
              (Row - 1 - (MinY + MaxY) / 2) * Round(Sin(Angle)) + (MinX + MaxX) / 2);
            SetTileInfValue(TargetY, TargetX, TurnTileInf(Surface, Angle), False);
          end;
          if (Row <> MaxY) and (Col <> MinX) and not Mask[Row - MinY + 1][Col - MinX - 1] then
          begin
            TargetY := Floor((Row + 1 - (MinY + MaxY) / 2) * Round(Cos(Angle)) +
              (Col - 1 - (MinX + MaxX) / 2) * Round(Sin(Angle)) + (MinY + MaxY) / 2);
            TargetX := Floor((Col - 1 - (MinX + MaxX) / 2) * Round(Cos(Angle)) -
              (Row + 1 - (MinY + MaxY) / 2) * Round(Sin(Angle)) + (MinX + MaxX) / 2);
            Surface := TurnTileInf(GetTileInfValue(TargetY, TargetX), -Angle);
            TargetY := Floor((Row - (MinY + MaxY) / 2) * Round(Cos(Angle)) +
              (Col - (MinX + MaxX) / 2) * Round(Sin(Angle)) + (MinY + MaxY) / 2);
            TargetX := Floor((Col - (MinX + MaxX) / 2) * Round(Cos(Angle)) -
              (Row - (MinY + MaxY) / 2) * Round(Sin(Angle)) + (MinX + MaxX) / 2);
            Surface.Corners[1, 0] :=
              TurnTileInf(GetTileInfValue(TargetY, TargetX), -Angle).Corners[0, 1];
            TargetY := Floor((Row + 1 - (MinY + MaxY) / 2) * Round(Cos(Angle)) +
              (Col - 1 - (MinX + MaxX) / 2) * Round(Sin(Angle)) + (MinY + MaxY) / 2);
            TargetX := Floor((Col - 1 - (MinX + MaxX) / 2) * Round(Cos(Angle)) -
              (Row + 1 - (MinY + MaxY) / 2) * Round(Sin(Angle)) + (MinX + MaxX) / 2);
            SetTileInfValue(TargetY, TargetX, TurnTileInf(Surface, Angle), False);
          end;
          if (Row <> MaxX) and (Col <> MaxX) and not Mask[Row - MinY + 1][Col - MinX + 1] then
          begin
            TargetY := Floor((Row + 1 - (MinY + MaxY) / 2) * Round(Cos(Angle)) +
              (Col + 1 - (MinX + MaxX) / 2) * Round(Sin(Angle)) + (MinY + MaxY) / 2);
            TargetX := Floor((Col + 1 - (MinX + MaxX) / 2) * Round(Cos(Angle)) -
              (Row + 1 - (MinY + MaxY) / 2) * Round(Sin(Angle)) + (MinX + MaxX) / 2);
            Surface := TurnTileInf(GetTileInfValue(TargetY, TargetX), -Angle);
            TargetY := Floor((Row - (MinY + MaxY) / 2) * Round(Cos(Angle)) +
              (Col - (MinX + MaxX) / 2) * Round(Sin(Angle)) + (MinY + MaxY) / 2);
            TargetX := Floor((Col - (MinX + MaxX) / 2) * Round(Cos(Angle)) -
              (Row - (MinY + MaxY) / 2) * Round(Sin(Angle)) + (MinX + MaxX) / 2);
            Surface.Corners[0, 0] :=
              TurnTileInf(GetTileInfValue(TargetY, TargetX), -Angle).Corners[1, 1];
            TargetY := Floor((Row + 1 - (MinY + MaxY) / 2) * Round(Cos(Angle)) +
              (Col + 1 - (MinX + MaxX) / 2) * Round(Sin(Angle)) + (MinY + MaxY) / 2);
            TargetX := Floor((Col + 1 - (MinX + MaxX) / 2) * Round(Cos(Angle)) -
              (Row + 1 - (MinY + MaxY) / 2) * Round(Sin(Angle)) + (MinX + MaxX) / 2);
            SetTileInfValue(TargetY, TargetX, TurnTileInf(Surface, Angle), False);
          end;
        end;
  if FTilesStand then
    for Col := MinX to MaxX - 1 do
    begin
      Row := MinY;
      if not Mask[Row - MinY][Col - MinX] then
      begin
        TargetY := Floor((Row - (MinY + MaxY) / 2) * Round(Cos(Angle)) +
          (Col - (MinX + MaxX) / 2) * Round(Sin(Angle)) + (MinY + MaxY) / 2);
        TargetX := Floor((Col - (MinX + MaxX) / 2) * Round(Cos(Angle)) -
          (Row - (MinY + MaxY) / 2) * Round(Sin(Angle)) + (MinX + MaxX) / 2);
        Surface := TurnTileInf(GetTileInfValue(TargetY, TargetX), -Angle);
        TargetY := Floor((Row - 1 - (MinY + MaxY) / 2) * Round(Cos(Angle)) +
          (Col - (MinX + MaxX) / 2) * Round(Sin(Angle)) + (MinY + MaxY) / 2);
        TargetX := Floor((Col - (MinX + MaxX) / 2) * Round(Cos(Angle)) -
          (Row - 1 - (MinY + MaxY) / 2) * Round(Sin(Angle)) + (MinX + MaxX) / 2);
        Surface.Corners[0, 0] :=
              TurnTileInf(GetTileInfValue(TargetY, TargetX), -Angle).Corners[0, 1];
        Surface.Corners[1, 0] :=
              TurnTileInf(GetTileInfValue(TargetY, TargetX), -Angle).Corners[1, 1];
        TargetY := Floor((Row - (MinY + MaxY) / 2) * Round(Cos(Angle)) +
          (Col - (MinX + MaxX) / 2) * Round(Sin(Angle)) + (MinY + MaxY) / 2);
        TargetX := Floor((Col - (MinX + MaxX) / 2) * Round(Cos(Angle)) -
          (Row - (MinY + MaxY) / 2) * Round(Sin(Angle)) + (MinX + MaxX) / 2);
        SetTileInfValue(TargetY, TargetX, TurnTileInf(Surface, Angle), False);
      end;
      Row := MaxY - 1;
      if not Mask[Row - MinY][Col - MinX] then
      begin
        TargetY := Floor((Row - (MinY + MaxY) / 2) * Round(Cos(Angle)) +
          (Col - (MinX + MaxX) / 2) * Round(Sin(Angle)) + (MinY + MaxY) / 2);
        TargetX := Floor((Col - (MinX + MaxX) / 2) * Round(Cos(Angle)) -
          (Row - (MinY + MaxY) / 2) * Round(Sin(Angle)) + (MinX + MaxX) / 2);
        Surface := TurnTileInf(GetTileInfValue(TargetY, TargetX), -Angle);
        TargetY := Floor((Row + 1 - (MinY + MaxY) / 2) * Round(Cos(Angle)) +
          (Col - (MinX + MaxX) / 2) * Round(Sin(Angle)) + (MinY + MaxY) / 2);
        TargetX := Floor((Col - (MinX + MaxX) / 2) * Round(Cos(Angle)) -
          (Row + 1 - (MinY + MaxY) / 2) * Round(Sin(Angle)) + (MinX + MaxX) / 2);
        Surface.Corners[0, 1] :=
              TurnTileInf(GetTileInfValue(TargetY, TargetX), -Angle).Corners[0, 0];
        Surface.Corners[1, 1] :=
              TurnTileInf(GetTileInfValue(TargetY, TargetX), -Angle).Corners[1, 0];
        TargetY := Floor((Row - (MinY + MaxY) / 2) * Round(Cos(Angle)) +
          (Col - (MinX + MaxX) / 2) * Round(Sin(Angle)) + (MinY + MaxY) / 2);
        TargetX := Floor((Col - (MinX + MaxX) / 2) * Round(Cos(Angle)) -
          (Row - (MinY + MaxY) / 2) * Round(Sin(Angle)) + (MinX + MaxX) / 2);
        SetTileInfValue(TargetY, TargetX, TurnTileInf(Surface, Angle), False);
      end;
    end;
  if FTilesStand then
    for Row := MinY to MaxY - 1 do
    begin
      Col := MinX;
      if not Mask[Row - MinY][Col - MinX] then
      begin
        TargetY := Floor((Row - (MinY + MaxY) / 2) * Round(Cos(Angle)) +
          (Col - (MinX + MaxX) / 2) * Round(Sin(Angle)) + (MinY + MaxY) / 2);
        TargetX := Floor((Col - (MinX + MaxX) / 2) * Round(Cos(Angle)) -
          (Row - (MinY + MaxY) / 2) * Round(Sin(Angle)) + (MinX + MaxX) / 2);
        Surface := TurnTileInf(GetTileInfValue(TargetY, TargetX), -Angle);
        TargetY := Floor((Row - (MinY + MaxY) / 2) * Round(Cos(Angle)) +
          (Col - 1 - (MinX + MaxX) / 2) * Round(Sin(Angle)) + (MinY + MaxY) / 2);
        TargetX := Floor((Col - 1 - (MinX + MaxX) / 2) * Round(Cos(Angle)) -
          (Row - (MinY + MaxY) / 2) * Round(Sin(Angle)) + (MinX + MaxX) / 2);
        Surface.Corners[0, 0] :=
              TurnTileInf(GetTileInfValue(TargetY, TargetX), -Angle).Corners[1, 0];
        Surface.Corners[0, 1] :=
              TurnTileInf(GetTileInfValue(TargetY, TargetX), -Angle).Corners[1, 1];
        TargetY := Floor((Row - (MinY + MaxY) / 2) * Round(Cos(Angle)) +
          (Col - (MinX + MaxX) / 2) * Round(Sin(Angle)) + (MinY + MaxY) / 2);
        TargetX := Floor((Col - (MinX + MaxX) / 2) * Round(Cos(Angle)) -
          (Row - (MinY + MaxY) / 2) * Round(Sin(Angle)) + (MinX + MaxX) / 2);
        SetTileInfValue(TargetY, TargetX, TurnTileInf(Surface, Angle), False);
      end;
      Col := MaxX - 1;
      if not Mask[Row - MinY][Col - MinX] then
      begin
        TargetY := Floor((Row - (MinY + MaxY) / 2) * Round(Cos(Angle)) +
          (Col - (MinX + MaxX) / 2) * Round(Sin(Angle)) + (MinY + MaxY) / 2);
        TargetX := Floor((Col - (MinX + MaxX) / 2) * Round(Cos(Angle)) -
          (Row - (MinY + MaxY) / 2) * Round(Sin(Angle)) + (MinX + MaxX) / 2);
        Surface := TurnTileInf(GetTileInfValue(TargetY, TargetX), -Angle);
        TargetY := Floor((Row - (MinY + MaxY) / 2) * Round(Cos(Angle)) +
          (Col + 1 - (MinX + MaxX) / 2) * Round(Sin(Angle)) + (MinY + MaxY) / 2);
        TargetX := Floor((Col + 1 - (MinX + MaxX) / 2) * Round(Cos(Angle)) -
          (Row - (MinY + MaxY) / 2) * Round(Sin(Angle)) + (MinX + MaxX) / 2);
        Surface.Corners[1, 0] :=
              TurnTileInf(GetTileInfValue(TargetY, TargetX), -Angle).Corners[0, 0];
        Surface.Corners[1, 1] :=
              TurnTileInf(GetTileInfValue(TargetY, TargetX), -Angle).Corners[0, 1];
        TargetY := Floor((Row - (MinY + MaxY) / 2) * Round(Cos(Angle)) +
          (Col - (MinX + MaxX) / 2) * Round(Sin(Angle)) + (MinY + MaxY) / 2);
        TargetX := Floor((Col - (MinX + MaxX) / 2) * Round(Cos(Angle)) -
          (Row - (MinY + MaxY) / 2) * Round(Sin(Angle)) + (MinX + MaxX) / 2);
        SetTileInfValue(TargetY, TargetX, TurnTileInf(Surface, Angle), False);
      end;
    end;
  if Editor and FHeightFieldStand then FOwner.FTerrain.Update;
  if Assigned(Player) and FGameObjectsStand then
    for Row := 0 to GetCount - 1 do
    begin
      PatternObject := GetObject(Row);
      SetVector(Source, PatternObject.FPosition[0], 0, PatternObject.FPosition[2]);
      VectorRotateAroundY(Source, 2 * Pi - Angle, Rotated);
      ScaleVector(Rotated, FObjectsScale);
      if FObjectsOffset then
        SetVector(Position, OriginX + Rotated[0], 0, OriginY + Rotated[2])
      else
        SetVector(Position, ObjectOriginX + Rotated[0], 0, ObjectOriginY + Rotated[2]);
      if FObjectsHeightOffset then
        Position[1] := PatternObject.FPosition[1] * FObjectsScale * HeightScale;
      PlaceObject := False;
      if ((MinObjectAngle > 0) or (MaxObjectAngle < 90)) and
        OSWGeometry.IsInRange(Position[0], -FOwner.FTerrain.Width div 2, FOwner.FTerrain.Width div 2) and
        OSWGeometry.IsInRange(Position[2], -FOwner.FTerrain.Height div 2, FOwner.FTerrain.Height div 2) then
        with FOwner.FTerrain.TerrainData do
        begin
          SetVector(GridPosition, FOwner.FTerrain.Width div 2 + Position[0], 0,
            -Position[2] + FOwner.FTerrain.Height div 2);
          TargetY := Floor(GridPosition[0]);
          TargetX := Floor(GridPosition[2]);
          C := AffineVectorMake(TargetY, GetHeightData(TargetY, TargetX), TargetX);
          B := AffineVectorMake(TargetY + 1, GetHeightData(TargetY + 1, TargetX + 1), TargetX + 1);
          A := AffineVectorMake(TargetY, GetHeightData(TargetY, TargetX + 1), TargetX + 1);
          Source := VectorNormalize(VectorSubtract(A, C));
          Rotated := VectorNormalize(VectorSubtract(A, B));
          Normal := VectorNormalize(VectorCrossProduct(Rotated, Source));
          Sine := VectorLength(VectorCrossProduct(Normal, YVector));
          Cosine := VectorDotProduct(Normal, YVector);
          FirstSlope := RadToDeg(AngleBySinCos(Sine, Cosine));
          if FirstSlope > 90 then FirstSlope := 180 - FirstSlope;
          C := AffineVectorMake(TargetY, GetHeightData(TargetY, TargetX), TargetX);
          B := AffineVectorMake(TargetY + 1, GetHeightData(TargetY + 1, TargetX + 1), TargetX + 1);
          A := AffineVectorMake(TargetY + 1, GetHeightData(TargetY + 1, TargetX), TargetX);
          Source := VectorNormalize(VectorSubtract(A, C));
          Rotated := VectorNormalize(VectorSubtract(A, B));
          Normal := VectorNormalize(VectorCrossProduct(Rotated, Source));
          Sine := VectorLength(VectorCrossProduct(Normal, YVector));
          Cosine := VectorDotProduct(Normal, YVector);
          SecondSlope := RadToDeg(AngleBySinCos(Sine, Cosine));
          if SecondSlope > 90 then SecondSlope := 180 - SecondSlope;
          if (FirstSlope < MaxObjectAngle) and (SecondSlope < MaxObjectAngle) and
            (FirstSlope > MinObjectAngle) and (SecondSlope > MinObjectAngle) then PlaceObject := True;
        end
      else PlaceObject := True;
      if PlaceObject then
      begin
        GameObject := TXGameObject(Player.AddNewGameObject(PatternObject.FRaceName, PatternObject.FBaseName,
          Position, nil, nil, nil, nil, nil, nil, nil));
        if GameObject <> nil then
        begin
          if FObjAutoOffset and not GameObject.GetAutoRayCast then
          begin
            GroundHeight := FOwner.FTerrain.RayCastIntersect2(Position[0], -Position[2]);
            Position[1] := Position[1] + GroundHeight;
            GameObject.FPosition.AsAffineVector := Position;
          end;
          if FObjectsHeightOffset then
          begin
            GameObject.SetAutoRayCast(False);
            GameObject.FPosition.AsAffineVector := Position;
          end;
          if not FIgnoreMatrix then
          begin
            GameObject.FDirection.SetAsVector(PatternObject.FDirection);
            GameObject.FScale.SetAsVector(VectorScale(PatternObject.FScaling, FObjectsScale));
            GameObject.FUp.SetAsVector(PatternObject.FUp);
            GameObject.VirtualTurn(RadToDeg(Angle));
            Position[1] := GameObject.FPosition.AsAffineVector[1];
            GameObject.FPosition.AsAffineVector := Position;
          end;
        end
        else
          {$IFNDEF UTILITY}eLog('TXPattern.Stand()-pattern: ' + FName + ', failed to create gameobject: ' +
            PatternObject.FRaceName + ' ' + PatternObject.FBaseName){$ENDIF};
      end;
    end;
  if FDecalsStand then
    for Row := 0 to GetDecalCount - 1 do
    begin
      PatternDecal := GetDecal(Row);
      SetVector(Source, PatternDecal.FPosition[0], 0, PatternDecal.FPosition[2]);
      VectorRotateAroundY(Source, 2 * Pi - Angle, Rotated);
      ScaleVector(Rotated, FObjectsScale);
      if FObjectsOffset then
        SetVector(Position, OriginX + Rotated[0], 0, OriginY + Rotated[2])
      else
        SetVector(Position, ObjectOriginX + Rotated[0], 0, ObjectOriginY + Rotated[2]);
      Decal := TXDecalManager(TXProject(TXMap(FOwner.FMap).FProjectOwner).GetDecalManager).AddNewDecal;
      if Decal <> nil then
      begin
        Decal.SetWidth(PatternDecal.FWidth);
        Decal.SetHeight(PatternDecal.FHeight);
        Decal.FPosition.AsAffineVector := Position;
        Decal.TexOffset := PatternDecal.FTexOffset;
        Decal.SetScaleFactor(VectorScale(PatternDecal.FScaleFactor, FObjectsScale));
        Decal.TexScale := PatternDecal.FTexScale;
        Decal.SetTexRollAngle(PatternDecal.FTexRollAngle);
        Decal.SetEpsilon(PatternDecal.FEpsilon);
        Decal.FTexRotateEnable := PatternDecal.FTexRotateEnable;
        Decal.FTexScaleEnable := PatternDecal.FTexScaleEnable;
        Decal.FTexOffsetEnable := PatternDecal.FTexOffsetEnable;
        Decal.FTexOffsetByRotate := PatternDecal.FTexOffsetByRotate;
        Decal.Material.SetLibMaterialName(PatternDecal.FLibMaterialName);
        Decal.FName := PatternDecal.FName;
        Decal.FMaterialName := PatternDecal.FSummerLibMaterialName;
        Decal.FAutumnMaterialName := PatternDecal.FAutumnLibMaterialName;
        Decal.FWinterMaterialName := PatternDecal.FWinterLibMaterialName;
        Decal.FSpringMaterialName := PatternDecal.FSpringLibMaterialName;
        Decal.Turn(RadToDeg(Angle));
        Decal.SeasonChanged;
      end;
    end;
  for Row := 0 to GetWaterCount - 1 do
  begin
    PatternWater := GetWater(Row);
    SetVector(Source, PatternWater.FPosition[0], PatternWater.FPosition[1], PatternWater.FPosition[2]);
    if not FHeightFieldReplaceForWater then Source[1] := Source[1] + GroundHeight;
    VectorRotateAroundY(Source, 2 * Pi - Angle, Rotated);
    ScaleVector(Rotated, FObjectsScale);
    if FObjectsOffset then
      SetVector(Position, OriginX + Rotated[0], Rotated[1], OriginY + Rotated[2])
    else
      SetVector(Position, ObjectOriginX + Rotated[0], Rotated[1], ObjectOriginY + Rotated[2]);
    Water := TXMap(FOwner.FMap).FWaterFields.AddWaterField;
    if Water <> nil then
    begin
      Water.Name := PatternWater.FName;
      Water.SetWidth(PatternWater.FWidth);
      Water.SetHeight(PatternWater.FHeight);
      Water.FPosition.AsAffineVector := Position;
    end;
  end;
end;
{ @end $755F30 }

{ @routine $75C228 TXPattern_Stand }
procedure TXPattern.Stand(Player: TXPlayer; X, Y, Angle: Single; Editor: Boolean);
begin
  Stand(Player, X, Y, Angle, 0, 90, Editor);
end;
{ @end $75C228 }

{ @routine $75C24C TXPattern_StandGroupWithObjectAngles }
procedure TXPattern.StandGroup(Player: TXPlayer; X, Y, Angle, MinObjectAngle, MaxObjectAngle: Single; Editor: Boolean); // @identity StandGroupWithObjectAngles
var
  FirstObject, I: Integer;
  Group: TXGroup;
  GameObject: TXGameObject;
begin
  FirstObject := Player.CountOfGameObject;
  Stand(Player, X, Y, Angle, MinObjectAngle, MaxObjectAngle, Editor);
  Group := Player.AddNewGroup;
  Group.GroupName := 'group.' + IntToStr(Player.FGroups.Count);
  for I := Player.CountOfGameObject - 1 downto FirstObject do
  begin
    GameObject := Player.GetGameObject(I);
    Group.AddGameObject(GameObject);
  end;
end;
{ @end $75C24C }

{ @routine $75C31C TXPattern_StandGroup }
procedure TXPattern.StandGroup(Player: TXPlayer; X, Y, Angle: Single; Editor: Boolean);
begin
  StandGroup(Player, X, Y, Angle, 0, 90, Editor);
end;
{ @end $75C31C }

procedure TXPattern.DeleteDataFile;
begin
{$IFDEF FPC}
  if FileExistsUTF8(GetPatternRootDir + FName + GetPatternRootExt) then
    DeleteFileUTF8(GetPatternRootDir + FName + GetPatternRootExt);
{$ELSE}
  if FileExists(GetPatternRootDir + FName + GetPatternRootExt) then
    SysUtils.DeleteFile(GetPatternRootDir + FName + GetPatternRootExt);
{$ENDIF}
end;

{ @routine $75C340 TXPattern_GetPatternRootDir }
function TXPattern.GetPatternRootDir: AnsiString;
begin
  Result := FOwner.FRootDir;
end;
{ @end $75C340 }

{ @routine $75C358 TXPattern_GetPatternRootExt }
function TXPattern.GetPatternRootExt: AnsiString;
begin
  Result := FOwner.FRootExt;
end;
{ @end $75C358 }

{ @routine $75C370 TXPattern_GetCount }
function TXPattern.GetCount: Integer;
begin
  Result := FObjects.Count;
end;
{ @end $75C370 }

{ @routine $75C378 TXPattern_GetDecalCount }
function TXPattern.GetDecalCount: Integer;
begin
  Result := FDecals.Count;
end;
{ @end $75C378 }

{ @routine $75C380 TXPattern_GetWaterCount }
function TXPattern.GetWaterCount: Integer;
begin
  Result := FWaters.Count;
end;
{ @end $75C380 }

{ @routine $75C388 TXPattern_LoadFromStruct }
function TXPattern.LoadFromStruct(Node: TOSWParserStruct): Boolean;
var
  UnreferencedPatternLocals: array[0..23] of Byte;
begin
  Clear;
  if Assigned(Node) then
  begin
    FName := Node.ReadAsString('Name', '');
    FWidth := Node.ReadAsInteger('Width', 0);
    FHeight := Node.ReadAsInteger('Height', 0);
    FTilesStand := Node.ReadAsBoolean('TilesStand', True);
    FGameObjectsStand := Node.ReadAsBoolean('GameObjectsStand', True);
    FDecalsStand := Node.ReadAsBoolean('DecalsStand', True);
    FHeightFieldStand := Node.ReadAsBoolean('HeightFieldStand', True);
    FHeightFieldReplace := Node.ReadAsBoolean('HeightFieldReplace', False);
    FHeightFieldReplaceForWater := Node.ReadAsBoolean('HeightFieldReplaceForWater', False);
    FHeightFieldUseRndScale := Node.ReadAsBoolean('HeightFieldUseRndScale', False);
    FHeightFieldMinScale := Node.ReadAsSingle('HeightFieldMinScale', 1);
    FHeightFieldMaxScale := Node.ReadAsSingle('HeightFieldMaxScale', 1);
    FHeightFieldScale := Node.ReadAsSingle('HeightFieldScale', 1);
    FTerrainScale := Node.ReadAsSingle('TerrainScale', 1);
    FObjectsScale := Node.ReadAsSingle('ObjectsScale', 1);
    FRotationAngle := Node.ReadAsSingle('RotationAngle', 1);
    FHeightFieldSmooth := Node.ReadAsBoolean('HeightFieldSmooth', False);
    FHeightFieldSmoothRadius := Node.ReadAsInteger('HeightFieldSmoothRadius', 0);
    FHeightFieldSmoothFactor := Node.ReadAsInteger('HeightFieldSmoothFactor', 0);
    FHeightFieldSmoothOffset := Node.ReadAsInteger('HeightFieldSmoothOffset', 2);
    FPatternMaskStand := Node.ReadAsBoolean('PatternMaskStand', False);
    FPatternMaskReverceStand := Node.ReadAsBoolean('PatternMaskReverceStand', False);
    FCollisionStand := Node.ReadAsBoolean('CollisionStand', True);
    FOffsetX := Node.ReadAsSingle('OffsetX', 0);
    FOffsetZ := Node.ReadAsSingle('OffsetZ', 0);
    FObjectsOffset := Node.ReadAsBoolean('ObjectsOffset', False);
    FObjectsHeightOffset := Node.ReadAsBoolean('ObjectsHeightOffset', False);
    FIgnoreMatrix := Node.ReadAsBoolean('IgnoreMatrix', False);
    FObjAutoOffset := Node.ReadAsBoolean('ObjAutoOffset', False);
    FHeightFieldMin := Node.ReadAsSingle('HeightFieldMin', 1);
    FHeightFieldMax := Node.ReadAsSingle('HeightFieldMax', 1);
    FHeightFieldOffset := Node.ReadAsSingle('HeightFieldOffset', 0);
    FNativeSeason := StrToSeasonType(Node.ReadAsString('NativeSeason', 'Summer'));
    FSummer := Node.ReadAsBoolean('Summer', True);
    FAutumn := Node.ReadAsBoolean('Autumn', True);
    FWinter := Node.ReadAsBoolean('Winter', True);
    FSpring := Node.ReadAsBoolean('Spring', True);
    Result := True;
  end
  else Result := False;
end;
{ @end $75C388 }

function TXPattern.SaveToStruct(Node: TOSWParserStruct): Boolean;
var
  I: Integer;
  Section: TOSWParserStruct;
begin
  if Node <> nil then
  begin
    Node.WriteAsString('Name', FName);
    Node.WriteAsInteger('Width', FWidth);
    Node.WriteAsInteger('Height', FHeight);
    Node.WriteAsBoolean('TilesStand', FTilesStand);
    Node.WriteAsBoolean('GameObjectsStand', FGameObjectsStand);
    Node.WriteAsBoolean('DecalsStand', FDecalsStand);
    Node.WriteAsBoolean('HeightFieldStand', FHeightFieldStand);
    Node.WriteAsBoolean('HeightFieldReplace', FHeightFieldReplace);
    Node.WriteAsBoolean('HeightFieldReplaceForWater', FHeightFieldReplaceForWater);
    Node.WriteAsBoolean('HeightFieldUseRndScale', FHeightFieldUseRndScale);
    Node.WriteAsSingle('HeightFieldMinScale', FHeightFieldMinScale);
    Node.WriteAsSingle('HeightFieldMaxScale', FHeightFieldMaxScale);
    Node.WriteAsSingle('HeightFieldScale', FHeightFieldScale);
    Node.WriteAsSingle('TerrainScale', FTerrainScale);
    Node.WriteAsSingle('ObjectsScale', FObjectsScale);
    Node.WriteAsSingle('RotationAngle', FRotationAngle);
    Node.WriteAsBoolean('HeightFieldSmooth', FHeightFieldSmooth);
    Node.WriteAsInteger('HeightFieldSmoothRadius', FHeightFieldSmoothRadius);
    Node.WriteAsInteger('HeightFieldSmoothFactor', FHeightFieldSmoothFactor);
    Node.WriteAsInteger('HeightFieldSmoothOffset', FHeightFieldSmoothOffset);
    Node.WriteAsBoolean('PatternMaskStand', FPatternMaskStand);
    Node.WriteAsBoolean('PatternMaskReverceStand', FPatternMaskReverceStand);
    Node.WriteAsBoolean('CollisionStand', FCollisionStand);
    Node.WriteAsSingle('OffsetX', FOffsetX);
    Node.WriteAsSingle('OffsetZ', FOffsetZ);
    Node.WriteAsBoolean('ObjectsOffset', FObjectsOffset);
    Node.WriteAsBoolean('ObjectsHeightOffset', FObjectsHeightOffset);
    Node.WriteAsBoolean('IgnoreMatrix', FIgnoreMatrix);
    Node.WriteAsBoolean('ObjAutoOffset', FObjAutoOffset);
    Node.WriteAsSingle('HeightFieldMin', FHeightFieldMin);
    Node.WriteAsSingle('HeightFieldMax', FHeightFieldMax);
    Node.WriteAsSingle('HeightFieldOffset', FHeightFieldOffset);
    Node.WriteAsString('NativeSeason', SeasonTypeToStr(FNativeSeason));
    Node.WriteAsBoolean('Summer', FSummer);
    Node.WriteAsBoolean('Autumn', FAutumn);
    Node.WriteAsBoolean('Winter', FWinter);
    Node.WriteAsBoolean('Spring', FSpring);
    Section := Node.AddChild('Objects');
    for I := 0 to FObjects.Count - 1 do
      GetObject(I).SaveToStruct(Section.AddChild('*'));
    Section := Node.AddChild('Decals');
    for I := 0 to FDecals.Count - 1 do
      if GetDecal(I).FLibMaterialName <> '' then
        GetDecal(I).SaveToStruct(Section.AddChild('*'));
    Section := Node.AddChild('Waters');
    for I := 0 to FWaters.Count - 1 do
      GetWater(I).SaveToStruct(Section.AddChild('*'));
    Result := True;
  end
  else Result := False;
end;

{ @routine $75CA34 TXPattern_LoadBin }
procedure TXPattern.LoadBin;
var
  LegacyFormat: Boolean;
  Stream: TStream;
  FileName: AnsiString;
  X, Y, FileSize, Offset, RowBytes: Integer;
  Legacy: array[0..4] of Byte;
  Buf: array of Byte;

  procedure ReadBytes(var Dest; Count: Integer);
  var
    Avail: Integer;
  begin
    if Count <= 0 then Exit;
    if Offset >= FileSize then
    begin
      FillChar(Dest, Count, 0);
      Exit;
    end;
    Avail := FileSize - Offset;
    if Avail >= Count then
    begin
      Move(Buf[Offset], Dest, Count);
      Inc(Offset, Count);
    end
    else
    begin
      Move(Buf[Offset], Dest, Avail);
      FillChar(PAnsiChar(@Dest)[Avail], Count - Avail, 0);
      Offset := FileSize;
    end;
  end;

begin
  if not TerrainLoaded then
  begin
    FileName := GetPatternRootDir + FName + GetPatternRootExt;
    if FileStreamExists(FileName) then
    begin
      Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
      try
        FileSize := Integer(Stream.Size);
        if FileSize < SizeOf(FWidth) + SizeOf(FHeight) then
        begin
          TerrainLoaded := True;
          Exit;
        end;
        SetLength(Buf, FileSize);
        Stream.Read(Buf[0], FileSize);
      finally
        Stream.Free;
      end;
      Offset := 0;
      ReadBytes(FWidth, SizeOf(FWidth));
      ReadBytes(FHeight, SizeOf(FHeight));
      Dec(FWidth);
      Dec(FHeight);
      FTileFlags := nil;
      FHeights := nil;
      FTileData := nil;
      FVertexData := nil;
      FCollisionData := nil;
      if (FWidth < 0) or (FHeight < 0) then
      begin
        Inc(FWidth);
        Inc(FHeight);
        TerrainLoaded := True;
        Exit;
      end;
      SetLength(FTileFlags, FHeight, FWidth);
      SetLength(FHeights, FHeight + 1, FWidth + 1);
      SetLength(FTileData, FHeight, FWidth);
      SetLength(FVertexData, FHeight, FWidth);
      SetLength(FCollisionData, FHeight, FWidth);
      if FWidth > 0 then
      begin
        RowBytes := FWidth * SizeOf(Boolean);
        for Y := 0 to FHeight - 1 do
          ReadBytes(FTileFlags[Y, 0], RowBytes);
      end;
      RowBytes := (FWidth + 1) * SizeOf(Single);
      for Y := 0 to FHeight do
        ReadBytes(FHeights[Y, 0], RowBytes);
      LegacyFormat := Int64(Offset) + Int64(SizeOf(TXTileInf)) * FWidth * FHeight +
         Int64(SizeOf(TVector4f)) * FWidth * FHeight + Int64(SizeOf(TXCliffInf)) * FWidth * FHeight > FileSize;
      if LegacyFormat then
      begin
        for Y := 0 to FHeight - 1 do
          for X := 0 to FWidth - 1 do
          begin
            ReadBytes(Legacy[0], SizeOf(Legacy));
            Move(Legacy[0], FTileData[Y, X].Corners, 4);
            FTileData[Y, X].Variant := Legacy[4];
            FTileData[Y, X].Color := cNullTileInf.Color;
          end;
      end
      else if FWidth > 0 then
      begin
        RowBytes := FWidth * SizeOf(TXTileInf);
        for Y := 0 to FHeight - 1 do
          ReadBytes(FTileData[Y, 0], RowBytes);
      end;
      if FWidth > 0 then
      begin
        RowBytes := FWidth * SizeOf(TXCollisionInf);
        for Y := 0 to FHeight - 1 do
          ReadBytes(FVertexData[Y, 0], RowBytes);
      end;
      if Offset < FileSize then
      begin
        if FWidth > 0 then
        begin
          RowBytes := FWidth * SizeOf(TXCliffInf);
          for Y := 0 to FHeight - 1 do
            ReadBytes(FCollisionData[Y, 0], RowBytes);
        end;
        FHasCollision := True;
      end;
      Inc(FWidth);
      Inc(FHeight);
    end;
    TerrainLoaded := True;
  end;
end;
{ @end $75CA34 }

{ @routine $75CF18 TXPattern_UnloadBin }
procedure TXPattern.UnloadBin;
begin
  FTileFlags := nil;
  FHeights := nil;
  FTileData := nil;
  FVertexData := nil;
  FCollisionData := nil;
  TerrainLoaded := False;
end;
{ @end $75CF18 }

{ @routine $75CF6C TXPattern_LoadObj }
procedure TXPattern.LoadObj;
begin
  if ObjectsLoaded then Exit;
  FOwner.LoadObjectsToPattern(Self);
  ObjectsLoaded := True;
end;
{ @end $75CF6C }

{ @routine $75CF8C TXPattern_UnloadObj }
procedure TXPattern.UnloadObj;
var
  I: Integer;
begin
  for I := FObjects.Count - 1 downto 0 do Delete(I);
  ObjectsLoaded := False;
end;
{ @end $75CF8C }

{ @routine $75CFB8 TXPattern_LoadDecals }
procedure TXPattern.LoadDecals;
begin
  if DecalsLoaded then Exit;
  FOwner.LoadDecalsToPattern(Self);
  DecalsLoaded := True;
end;
{ @end $75CFB8 }

{ @routine $75CFD8 TXPattern_UnloadDecals }
procedure TXPattern.UnloadDecals;
var
  I: Integer;
begin
  for I := FDecals.Count - 1 downto 0 do DeleteDecal(I);
  DecalsLoaded := False;
end;
{ @end $75CFD8 }

{ @routine $75D004 TXPattern_LoadWaters }
procedure TXPattern.LoadWaters;
begin
  if WatersLoaded then Exit;
  FOwner.LoadWatersToPattern(Self);
  WatersLoaded := True;
end;
{ @end $75D004 }

{ @routine $75D024 TXPattern_UnloadWaters }
procedure TXPattern.UnloadWaters;
var
  I: Integer;
begin
  for I := FWaters.Count - 1 downto 0 do DeleteWater(I);
  WatersLoaded := False;
end;
{ @end $75D024 }

{ @routine $75D050 TXPatternCollection_Create }
constructor TXPatternCollection.Create;
begin
  inherited Create;
  FPatterns := TPersistentObjectList.Create;
  FRootDir := cSPatternRootDir;
  FRootExt := cSPatternRootExt;
end;
{ @end $75D050 }

{ @routine $75D0B0 TXPatternCollection_Destroy }
destructor TXPatternCollection.Destroy;
begin
  Clear;
  FPatterns.Free;
  inherited Destroy;
end;
{ @end $75D0B0 }

function TXPatternCollection.Add(Item: TXPattern): Integer; // @identity AddItem
begin
  Result := FPatterns.Add(Item);
  Item.FOwner := Self;
end;

{ @routine $75D0E4 TXPatternCollection_Add }
function TXPatternCollection.Add: TXPattern;
begin
  Result := TXPattern.Create;
  FPatterns.Add(Result);
  Result.FOwner := Self;
end;
{ @end $75D0E4 }

{ @routine $75D108 TXPatternCollection_GetPattern }
function TXPatternCollection.GetPattern(Index: Integer): TXPattern;
begin
  Result := TXPattern(FPatterns[Index]);
end;
{ @end $75D108 }

{ @routine $75D11C TXPatternCollection_GetPatternByName }
function TXPatternCollection.GetPatternByName(const Name: AnsiString): TXPattern;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to FPatterns.Count - 1 do
    if SameText(Name, GetPattern(I).FName) then
    begin
      Result := GetPattern(I);
      Break;
    end;
end;
{ @end $75D11C }

function TXPatternCollection.GetIndexByName(const Name: AnsiString): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to FPatterns.Count - 1 do
    if SameText(Name, GetPattern(I).FName) then
    begin
      Result := I;
      Break;
    end;
end;

{ @routine $75D16C TXPatternCollection_Delete }
procedure TXPatternCollection.Delete(Index: Integer);
begin
  if (Index >= 0) and (Index < GetCount) then
  begin
    TXPattern(FPatterns[Index]).Free;
    FPatterns.Delete(Index);
  end;
end;
{ @end $75D16C }

{ @routine $75D1A0 TXPatternCollection_Clear }
procedure TXPatternCollection.Clear;
var
  I: Integer;
begin
  for I := GetCount - 1 downto 0 do Delete(I);
end;
{ @end $75D1A0 }

{ @routine $75D1C8 TXPatternCollection_GetCount }
function TXPatternCollection.GetCount: Integer;
begin
  Result := FPatterns.Count;
end;
{ @end $75D1C8 }

{ @routine $75D1D0 TXPatternCollection_LoadFromFile }
procedure TXPatternCollection.LoadFromFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileStreamExists(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
    try
      LoadFromStream(Stream);
      FFileName := FileName;
    finally
      Stream.Free;
    end;
  end;
end;
{ @end $75D1D0 }

{ @routine $75D23C TXPatternCollection_LoadFromStream }
procedure TXPatternCollection.LoadFromStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  I: Integer;
begin
  if Assigned(Stream) then
  begin
    Parser := TOSWParserEx.Create;
    Parser.LoadFromStream(Stream);
    for I := 0 to Parser.GetCount - 1 do
      Add.LoadFromStruct(Parser.GetSection(I));
    Parser.Free;
  end;
end;
{ @end $75D23C }

procedure TXPatternCollection.SaveToFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  LoadPatterns(False, True);
  Stream := CreateFileStream(FileName, fmCreate, False);
  try
    SaveToStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXPatternCollection.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  I: Integer;
begin
  Parser := TOSWParserEx.Create;
  for I := 0 to GetCount - 1 do
    GetPattern(I).SaveToStruct(Parser.AddSection(nil, '', '', ''));
  Parser.SaveToStream(Stream);
  Parser.Free;
end;

{ @routine $75D298 TXPatternCollection_GetPatternParserStructByPatternName }
function TXPatternCollection.GetPatternParserStructByPatternName(Parser: TOSWParserEx; const Name: AnsiString): TOSWParserStruct;
var
  I: Integer;
  Node: TOSWParserStruct;
begin
  Result := nil;
  for I := 0 to Parser.GetCount - 1 do
  begin
    Node := Parser.GetSection(I);
    if SameText(Name, Node.ReadAsString('Name', '')) then
    begin
      Result := Node;
      Break;
    end;
  end;
end;
{ @end $75D298 }

{ @routine $75D340 TXPatternCollection_LoadObjectsToPattern }
function TXPatternCollection.LoadObjectsToPattern(Pattern: TXPattern): Boolean;
var
  Index, I: Integer;
  Section, Node: TOSWParserStruct;
  Parser: TOSWParserEx;
  Stream: TStream;
begin
  Result := False;
  Index := FPatterns.IndexOf(Pattern);
  if (Index >= 0) and (Index < FPatterns.Count) and FileStreamExists(FFileName) then
  begin
    Stream := CreateFileStream(FFileName, 0, False);
    Parser := TOSWParserEx.Create;
    try
      Parser.LoadFromStream(Stream);
      if Index < Parser.GetCount then
      begin
        Section := Parser.GetSection(Index);
        if not SameText(Section.ReadAsString('Name', ''), Pattern.FName) then
          Section := GetPatternParserStructByPatternName(Parser, Pattern.FName);
      end
      else Section := GetPatternParserStructByPatternName(Parser, Pattern.FName);
      if Assigned(Section) then
      begin
        Node := Section.GetChild('Objects');
        if Assigned(Node) then
        begin
          for I := 0 to Node.GetCount - 1 do
            Pattern.Add.LoadFromStruct(Node.GetChildByIndex(I));
          Result := True;
        end;
      end;
    finally
      Parser.Free;
      Stream.Free;
    end;
  end;
end;
{ @end $75D340 }

{ @routine $75D4C0 TXPatternCollection_LoadDecalsToPattern }
function TXPatternCollection.LoadDecalsToPattern(Pattern: TXPattern): Boolean;
var
  Index, I: Integer;
  Section, Node: TOSWParserStruct;
  Parser: TOSWParserEx;
  Stream: TStream;
begin
  Result := False;
  Index := FPatterns.IndexOf(Pattern);
  if (Index >= 0) and (Index < FPatterns.Count) and FileStreamExists(FFileName) then
  begin
    Stream := CreateFileStream(FFileName, 0, False);
    Parser := TOSWParserEx.Create;
    try
      Parser.LoadFromStream(Stream);
      if Index < Parser.GetCount then
      begin
        Section := Parser.GetSection(Index);
        if not SameText(Section.ReadAsString('Name', ''), Pattern.FName) then
          Section := GetPatternParserStructByPatternName(Parser, Pattern.FName);
      end
      else Section := GetPatternParserStructByPatternName(Parser, Pattern.FName);
      if Assigned(Section) then
      begin
        Node := Section.GetChild('Decals');
        if Assigned(Node) then
        begin
          for I := 0 to Node.GetCount - 1 do
            Pattern.AddDecal.LoadFromStruct(Node.GetChildByIndex(I));
          Result := True;
        end;
      end;
    finally
      Parser.Free;
      Stream.Free;
    end;
  end;
end;
{ @end $75D4C0 }

{ @routine $75D640 TXPatternCollection_LoadWatersToPattern }
function TXPatternCollection.LoadWatersToPattern(Pattern: TXPattern): Boolean;
var
  Index, I: Integer;
  Section, Node: TOSWParserStruct;
  Parser: TOSWParserEx;
  Stream: TStream;
begin
  Result := False;
  Index := FPatterns.IndexOf(Pattern);
  if (Index >= 0) and (Index < FPatterns.Count) and FileStreamExists(FFileName) then
  begin
    Stream := CreateFileStream(FFileName, 0, False);
    Parser := TOSWParserEx.Create;
    try
      Parser.LoadFromStream(Stream);
      if Index < Parser.GetCount then
      begin
        Section := Parser.GetSection(Index);
        if not SameText(Section.ReadAsString('Name', ''), Pattern.FName) then
          Section := GetPatternParserStructByPatternName(Parser, Pattern.FName);
      end
      else Section := GetPatternParserStructByPatternName(Parser, Pattern.FName);
      if Assigned(Section) then
      begin
        Node := Section.GetChild('Waters');
        if Assigned(Node) then
        begin
          for I := 0 to Node.GetCount - 1 do
            Pattern.AddWater.LoadFromStruct(Node.GetChildByIndex(I));
          Result := True;
        end;
      end;
    finally
      Parser.Free;
      Stream.Free;
    end;
  end;
end;
{ @end $75D640 }

{ @routine $75D81C TXPatternCollection_LoadPatterns }
procedure TXPatternCollection.LoadPatterns(Terrain, Contents: Boolean);
var
  Stream: TStream;
  Parser: TOSWParserEx;
  Pattern: TXPattern;
  I, J: Integer;
  Node, Objects, Decals, Waters: TOSWParserStruct;

  // @nested $75D7C0 LoadStreamToParser
  procedure LoadStreamToParser; // @addr $75D7C0
  begin
    if Contents and FileStreamExists(FFileName) then
    begin
      Stream := CreateFileStream(FFileName, fmOpenRead, False);
      Parser := TOSWParserEx.Create;
      Parser.LoadFromStream(Stream);
    end;
  end;
begin
  Stream := nil;
  Parser := nil;
  try
    for I := 0 to FPatterns.Count - 1 do
    begin
      Pattern := TXPattern(FPatterns.List^[I]);
      if Terrain and not Pattern.TerrainLoaded then Pattern.LoadBin;
      if Contents and (not Pattern.ObjectsLoaded or not Pattern.DecalsLoaded or not Pattern.WatersLoaded) then
      begin
        if Parser = nil then LoadStreamToParser;
        Node := nil;
        if Assigned(Parser) then
        begin
          if I < Parser.GetCount then
          begin
            Node := Parser.GetSection(I);
            if not SameText(Pattern.FName, Node.ReadAsString('Name', '')) then
              Node := GetPatternParserStructByPatternName(Parser, Pattern.FName);
          end
          else Node := GetPatternParserStructByPatternName(Parser, Pattern.FName);
        end;
        if not Pattern.ObjectsLoaded then
        begin
          if Assigned(Node) then
          begin
            Objects := Node.GetChild('Objects');
            if Assigned(Objects) then
              for J := 0 to Objects.GetCount - 1 do
                Pattern.Add.LoadFromStruct(Objects.GetChildByIndex(J));
          end;
          Pattern.ObjectsLoaded := True;
        end;
        if not Pattern.DecalsLoaded then
        begin
          if Assigned(Node) then
          begin
            Decals := Node.GetChild('Decals');
            if Assigned(Decals) then
              for J := 0 to Decals.GetCount - 1 do
                Pattern.AddDecal.LoadFromStruct(Decals.GetChildByIndex(J));
          end;
          Pattern.DecalsLoaded := True;
        end;
        if not Pattern.WatersLoaded then
        begin
          if Assigned(Node) then
          begin
            Waters := Node.GetChild('Waters');
            if Assigned(Waters) then
              for J := 0 to Waters.GetCount - 1 do
                Pattern.AddWater.LoadFromStruct(Waters.GetChildByIndex(J));
          end;
          Pattern.WatersLoaded := True;
        end;
      end;
    end;
  finally
    Parser.Free;
    Stream.Free;
  end;
end;
{ @end $75D81C }

{ @routine $75DBC4 TXPatternCollection_UnloadPatterns }
procedure TXPatternCollection.UnloadPatterns(Terrain, Contents: Boolean);
var
  I: Integer;
  Pattern: TXPattern;
begin
  for I := 0 to FPatterns.Count - 1 do
  begin
    Pattern := TXPattern(FPatterns.List^[I]);
    if Terrain and Pattern.TerrainLoaded then Pattern.UnloadBin;
    if Contents and Pattern.ObjectsLoaded then Pattern.UnloadObj;
    if Contents and Pattern.DecalsLoaded then Pattern.UnloadDecals;
    if Contents and Pattern.WatersLoaded then Pattern.UnloadWaters;
  end;
end;
{ @end $75DBC4 }

// @unit-initialization $75DC94
// @unit-finalization $75DC50
initialization
finalization
end.
