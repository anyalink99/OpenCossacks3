unit XPattern;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWVectorTypes, OSWPersistentClasses, OSWSerializer, XSeasonType, XSpacePartition, XCliff, XTile,
  XPatternMask, XWorld, XPlayer, XTerrain;

type
  TXPatternObject = class;
  TXPatternDecal = class;
  TXPatternWater = class;
  TXPattern = class;
  TXPatternCollection = class;
  TXCollisionInf = record
    Field0: array[0..3] of Integer;
  end;

  TXPatternObject = class(TObject)
  public
    FRaceName: string;
    FBaseName: string;
    Position: TVector;
    Direction: TVector;
    Up: TVector;
    Scaling: TVector;
    function LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean; // @008C31C0
    function SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; // @008C3350
    property BaseName: string read FBaseName write FBaseName;
    property RaceName: string read FRaceName write FRaceName;
  end;

  TXPatternDecal = class(TObject)
  public
    FWidth: Single;
    FHeight: Single;
    Position: TAffineVector;
    TexOffset: TAffineVector;
    ScaleFactor: TAffineVector;
    TexScale: TAffineVector;
    FTexRollAngle: Single;
    FEpsilon: Single;
    FTexRotateEnable: Boolean;
    FTexScaleEnable: Boolean;
    FTexOffsetEnable: Boolean;
    FTexOffsetByRotate: Boolean;
    FLibMaterialName: string;
    FName: string;
    FSummerLibMaterialName: string;
    FAutumnLibMaterialName: string;
    FWinterLibMaterialName: string;
    FSpringLibMaterialName: string;
    function LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean; // @008C3434
    function SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; // @008C3818
    property AutumnLibMaterialName: string read FAutumnLibMaterialName write FAutumnLibMaterialName;
    property Epsilon: Single read FEpsilon write FEpsilon;
    property Height: Single read FHeight write FHeight;
    property LibMaterialName: string read FLibMaterialName write FLibMaterialName;
    property Name: string read FName write FName;
    property SpringLibMaterialName: string read FSpringLibMaterialName write FSpringLibMaterialName;
    property SummerLibMaterialName: string read FSummerLibMaterialName write FSummerLibMaterialName;
    property TexOffsetByRotate: Boolean read FTexOffsetByRotate write FTexOffsetByRotate;
    property TexOffsetEnable: Boolean read FTexOffsetEnable write FTexOffsetEnable;
    property TexRollAngle: Single read FTexRollAngle write FTexRollAngle;
    property TexRotateEnable: Boolean read FTexRotateEnable write FTexRotateEnable;
    property TexScaleEnable: Boolean read FTexScaleEnable write FTexScaleEnable;
    property Width: Single read FWidth write FWidth;
    property WinterLibMaterialName: string read FWinterLibMaterialName write FWinterLibMaterialName;
  end;

  TXPatternWater = class(TObject)
  public
    FName: string;
    FWidth: Single;
    FHeight: Single;
    Position: TAffineVector;
    function LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean; // @008C3AEC
    function SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; // @008C3BEC
    property Height: Single read FHeight write FHeight;
    property Name: string read FName write FName;
    property Width: Single read FWidth write FWidth;
  end;

  TXPattern = class(TObject)
  public
    FOwner: TXPatternCollection;
    FObjects: TPersistentObjectList;
    FDecals: TPersistentObjectList;
    FWaters: TPersistentObjectList;
    FName: string;
    FTilesStand: Boolean;
    FGameObjectsStand: Boolean;
    FDecalsStand: Boolean;
    FWidth: Integer;
    FHeight: Integer;
    FMask: array of array of Boolean;
    FHeights: array of array of Single;
    FTiles: array of array of TXTileInf;
    FCellHeights: array of array of TXCollisionInf;
    FCliffs: array of array of TXCliffInf;
    FHasCliffs: Boolean;
    FHeightFieldStand: Boolean;
    FHeightFieldReplace: Boolean;
    FHeightFieldReplaceForWater: Boolean;
    FHeightFieldUseRndScale: Boolean;
    FHeightFieldMinScale: Single;
    FHeightFieldMaxScale: Single;
    FHeightFieldScale: Single;
    FHeightFieldSmooth: Boolean;
    FHeightFieldSmoothRadius: Integer;
    FHeightFieldSmoothFactor: Integer;
    FHeightFieldSmoothOffset: Integer;
    FHeightFieldMin: Single;
    FHeightFieldMax: Single;
    FHeightFieldOffset: Single;
    FTerrainScale: Single;
    FObjectsScale: Single;
    FRotationAngle: Single;
    FOffsetX: Single;
    FOffsetZ: Single;
    FObjectsOffset: Boolean;
    FObjectsHeightOffset: Boolean;
    FIgnoreMatrix: Boolean;
    FObjAutoOffset: Boolean;
    FPatternMaskStand: Boolean;
    FPatternMaskReverceStand: Boolean;
    FCollisionStand: Boolean;
    FSeasonStand: Boolean;
    FNativeSeason: TXSeasonType;
    FSummer: Boolean;
    FAutumn: Boolean;
    FWinter: Boolean;
    FSpring: Boolean;
    FLoaded: Boolean;
    FObjectsLoaded: Boolean;
    FDecalsLoaded: Boolean;
    FWatersLoaded: Boolean;
    constructor Create; // @008C3C84
    destructor Destroy; override; // @008C3DAC
    function Add: TXPatternObject; // @008C3DF0
    function AddDecal: TXPatternDecal; // @008C3E14
    function AddWater: TXPatternWater; // @008C3E38
    function GetObject(Index: Integer): TXPatternObject; // @008C3E5C
    function GetDecal(Index: Integer): TXPatternDecal; // @008C3E70
    function GetWater(Index: Integer): TXPatternWater; // @008C3E84
    procedure Delete(Index: Integer); // @008C3E98
    procedure DeleteDecal(Index: Integer); // @008C3EC8
    procedure DeleteWater(Index: Integer); // @008C3EF8
    procedure Clear; // @008C3F28
    procedure SetCliffInfValue(Index, Index2: Integer; const Cell: TXCliffInf); // @008C3FE4
    function GetCliffInfValue(Index, Index2: Integer): TXCliffInf; // @008C4030
    procedure SetCollisionMaskValue(Index, Index2, Value: Integer); // @008C4084
    function GetCollisionMaskValue(Index, Index2: Integer): Integer; // @008C4120
    procedure SetPatternMaskValue(Index, Index2: Integer; Value: Boolean); // @008C4190
    function GetPatternMaskValue(Index, Index2: Integer): Boolean; // @008C41D0
    procedure SetHeightValue(Index, Index2: Integer; Value: Single); // @008C4204
    function GetHeightValue(Index, Index2: Integer): Single; // @008C43FC
    procedure SetTileInfValue(Index, Index2: Integer; const ATileInf: TXTileInf; ChangeSeason: Boolean); // @008C46C0
    function GetTileInfValue(Index, Index2: Integer): TXTileInf; // @008C497C
    function GetMaskValue(Index, Index2: Integer): Boolean; // @008C4BE4
    function TurnTileInf(const ATileInf: TXTileInf; Angle: Single): TXTileInf; // @008C4C24
    function TurnCliffInf(const ACliffInf: TXCliffInf; Angle: Single): TXCliffInf; // @008C4CC8
    function TurnCollisionInf(const ACollisionInf: TXCollisionInf; Angle: Single): TXCollisionInf; // @008C4D78
    procedure TerrainSmooth(CenterY, CenterX, Radius, Unused: Single); // @008C4E10
    procedure LoadFromArea(V1, V2: TAffineVector); // @008C4F44
    procedure Stand(P1: TXPlayer; P18, P14, Value, P4, P5: Single; P2: Boolean); overload; // @008C5B78
    procedure Stand(Player: TXPlayer; Value, Value2, Angle: Single; UpdateTerrain: Boolean); overload; // @008CBE70
    procedure StandGroup(Player: TXPlayer; Value, Value2, Angle, MinSlope, MaxSlope: Single; UpdateTerrain: Boolean); overload; // @008CBE94
    procedure StandGroup(Player: TXPlayer; Value, Value2, Angle: Single; UpdateTerrain: Boolean); overload; // @008CBF64
    procedure DeleteDataFile; // @008CBF88
    function GetPatternRootDir: string; // @008CC034
    function GetPatternRootExt: string; // @008CC04C
    function GetCount: Integer; // @008CC064
    function GetDecalCount: Integer; // @008CC06C
    function GetWaterCount: Integer; // @008CC074
    function LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean; // @008CC07C
    function SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; // @008CC728
    procedure LoadBin; // @008CCE70
    procedure UnloadBin; // @008CD354
    procedure LoadObj; // @008CD3A8
    procedure UnloadObj; // @008CD3C8
    procedure LoadDecals; // @008CD3F4
    procedure UnloadDecals; // @008CD414
    procedure LoadWaters; // @008CD440
    procedure UnloadWaters; // @008CD460
    property Decal[Index: Integer]: TXPatternDecal read GetDecal;
    property Water[Index: Integer]: TXPatternWater read GetWater;
    property CollisionMaskValue[Index: Integer; Index2: Integer]: Integer read GetCollisionMaskValue write SetCollisionMaskValue;
    property HeightValue[Index: Integer; Index2: Integer]: Single read GetHeightValue write SetHeightValue;
    property TileInfValue[Index: Integer; Index2: Integer]: TXTileInf read GetTileInfValue;
    property MaskValue[Index: Integer; Index2: Integer]: Boolean read GetMaskValue;
    property PatternRootDir: string read GetPatternRootDir;
    property PatternRootExt: string read GetPatternRootExt;
    property Count: Integer read GetCount;
    property DecalCount: Integer read GetDecalCount;
    property WaterCount: Integer read GetWaterCount;
    property Autumn: Boolean read FAutumn write FAutumn;
    property CollisionStand: Boolean read FCollisionStand write FCollisionStand;
    property Decals: TPersistentObjectList read FDecals write FDecals;
    property DecalsLoaded: Boolean read FDecalsLoaded write FDecalsLoaded;
    property DecalsStand: Boolean read FDecalsStand write FDecalsStand;
    property GameObjectsStand: Boolean read FGameObjectsStand write FGameObjectsStand;
    property HasCliffs: Boolean read FHasCliffs write FHasCliffs;
    property Height: Integer read FHeight write FHeight;
    property HeightFieldMax: Single read FHeightFieldMax write FHeightFieldMax;
    property HeightFieldMaxScale: Single read FHeightFieldMaxScale write FHeightFieldMaxScale;
    property HeightFieldMin: Single read FHeightFieldMin write FHeightFieldMin;
    property HeightFieldMinScale: Single read FHeightFieldMinScale write FHeightFieldMinScale;
    property HeightFieldOffset: Single read FHeightFieldOffset write FHeightFieldOffset;
    property HeightFieldReplace: Boolean read FHeightFieldReplace write FHeightFieldReplace;
    property HeightFieldReplaceForWater: Boolean read FHeightFieldReplaceForWater write FHeightFieldReplaceForWater;
    property HeightFieldScale: Single read FHeightFieldScale write FHeightFieldScale;
    property HeightFieldSmooth: Boolean read FHeightFieldSmooth write FHeightFieldSmooth;
    property HeightFieldSmoothFactor: Integer read FHeightFieldSmoothFactor write FHeightFieldSmoothFactor;
    property HeightFieldSmoothOffset: Integer read FHeightFieldSmoothOffset write FHeightFieldSmoothOffset;
    property HeightFieldSmoothRadius: Integer read FHeightFieldSmoothRadius write FHeightFieldSmoothRadius;
    property HeightFieldStand: Boolean read FHeightFieldStand write FHeightFieldStand;
    property HeightFieldUseRndScale: Boolean read FHeightFieldUseRndScale write FHeightFieldUseRndScale;
    property IgnoreMatrix: Boolean read FIgnoreMatrix write FIgnoreMatrix;
    property Loaded: Boolean read FLoaded write FLoaded;
    property Name: string read FName write FName;
    property NativeSeason: TXSeasonType read FNativeSeason write FNativeSeason;
    property ObjAutoOffset: Boolean read FObjAutoOffset write FObjAutoOffset;
    property Objects: TPersistentObjectList read FObjects write FObjects;
    property ObjectsHeightOffset: Boolean read FObjectsHeightOffset write FObjectsHeightOffset;
    property ObjectsLoaded: Boolean read FObjectsLoaded write FObjectsLoaded;
    property ObjectsOffset: Boolean read FObjectsOffset write FObjectsOffset;
    property ObjectsScale: Single read FObjectsScale write FObjectsScale;
    property OffsetX: Single read FOffsetX write FOffsetX;
    property OffsetZ: Single read FOffsetZ write FOffsetZ;
    property Owner: TXPatternCollection read FOwner write FOwner;
    property PatternMaskReverceStand: Boolean read FPatternMaskReverceStand write FPatternMaskReverceStand;
    property PatternMaskStand: Boolean read FPatternMaskStand write FPatternMaskStand;
    property RotationAngle: Single read FRotationAngle write FRotationAngle;
    property SeasonStand: Boolean read FSeasonStand write FSeasonStand;
    property Spring: Boolean read FSpring write FSpring;
    property Summer: Boolean read FSummer write FSummer;
    property TerrainScale: Single read FTerrainScale write FTerrainScale;
    property TilesStand: Boolean read FTilesStand write FTilesStand;
    property Waters: TPersistentObjectList read FWaters write FWaters;
    property WatersLoaded: Boolean read FWatersLoaded write FWatersLoaded;
    property Width: Integer read FWidth write FWidth;
    property Winter: Boolean read FWinter write FWinter;
  end;

  TXPatternCollection = class(TObject)
  public
    FPatterns: TPersistentObjectList;
    FPatternMask: TXPatternMask;
    FSpacePartition: TXSpacePartition;
    FTerrain: TXTerrain;
    FWorld: TXWorld;
    FMap: TObject;
    FTileSeasonLibrary: TObject;
    FFileName: string;
    FRootDir: string;
    FRootExt: string;
    constructor Create;
    destructor Destroy; overload; override; // @008CD4EC
    function Add: TXPattern; // @008CD520
    function GetPattern(Index: Integer): TXPattern; // @008CD544
    function GetPatternByName(const Name: string): TXPattern; // @008CD558
    function GetIndexByName(const S: string): Integer; // @008CD5A8
    procedure Delete(Index: Integer); // @008CD5F0
    procedure Clear; // @008CD624
    function GetCount: Integer; // @008CD64C
    procedure LoadFromFile(const S: string); // @008CD654
    procedure LoadFromStream(Stream: TStream); // @008CD6C0
    procedure SaveToFile(const S: string); // @008CD71C
    procedure SaveToStream(Stream: TStream); // @008CD77C
    function LoadObjectsToPattern(APattern: TXPattern): Boolean; // @008CD888
    function LoadDecalsToPattern(APattern: TXPattern): Boolean; // @008CDA08
    function LoadWatersToPattern(APattern: TXPattern): Boolean; // @008CDB88
    procedure LoadPatterns(Value, Value2: Boolean); // @008CDD64
    procedure UnloadPatterns(UnloadBin, UnloadLists: Boolean); // @008CE10C
    property Pattern[Index: Integer]: TXPattern read GetPattern;
    property PatternByName[const Name: string]: TXPattern read GetPatternByName;
    property IndexByName[const S: string]: Integer read GetIndexByName;
    property Count: Integer read GetCount;
    property FileName: string read FFileName write FFileName;
    property Map: TObject read FMap write FMap;
    property PatternMask: TXPatternMask read FPatternMask write FPatternMask;
    property Patterns: TPersistentObjectList read FPatterns write FPatterns;
    property RootDir: string read FRootDir write FRootDir;
    property RootExt: string read FRootExt write FRootExt;
    property SpacePartition: TXSpacePartition read FSpacePartition write FSpacePartition;
    property Terrain: TXTerrain read FTerrain write FTerrain;
    property TileSeasonLibrary: TObject read FTileSeasonLibrary write FTileSeasonLibrary;
    property World: TXWorld read FWorld write FWorld;
  end;

var
  cSPatternRootDir: string; // @00A2EB80
  cSPatternRootEXT: string; // @00A2EB84

implementation

uses
  OSWGeometry, OSWApplicationFileIO, OSWMisc, XTerrainData, XGameObject, XDecal, XWaterField, OSWTexture, XMath, XTerrainDataLite, XTerrainBorders, XMap, XSeason, XTileSeason, XProject, XGroup, debug;

function TXPatternObject.LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean; {@008C31C0}
begin
end;

function TXPatternObject.SaveToStruct(AParserStruct: TOSWParserStruct): Boolean;
begin
  if AParserStruct <> nil then
  begin
    AParserStruct.WriteAsString('RaceName', FRaceName);
    AParserStruct.WriteAsString('BaseName', FBaseName);
    AParserStruct.WriteAsVector('Position', Position);
    AParserStruct.WriteAsVector('Direction', Direction);
    AParserStruct.WriteAsVector('Up', Up);
    AParserStruct.WriteAsVector('Scaling', Scaling);
    Result := True;
  end
  else
    Result := False;
end;

function TXPatternDecal.LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean; {@008C3434}
begin
end;

function TXPatternDecal.SaveToStruct(AParserStruct: TOSWParserStruct): Boolean;
begin
  if AParserStruct <> nil then
  begin
    AParserStruct.WriteAsSingle('Width', FWidth);
    AParserStruct.WriteAsSingle('Height', FHeight);
    AParserStruct.WriteAsAffineVector('Position', Position);
    AParserStruct.WriteAsAffineVector('TexOffset', TexOffset);
    AParserStruct.WriteAsAffineVector('ScaleFactor', ScaleFactor);
    AParserStruct.WriteAsAffineVector('TexScale', TexScale);
    AParserStruct.WriteAsSingle('TexRollAngle', FTexRollAngle);
    AParserStruct.WriteAsSingle('Epsilon', FEpsilon);
    AParserStruct.WriteAsBoolean('TexRotateEnable', FTexRotateEnable);
    AParserStruct.WriteAsBoolean('TexScaleEnable', FTexScaleEnable);
    AParserStruct.WriteAsBoolean('TexOffsetEnable', FTexOffsetEnable);
    AParserStruct.WriteAsBoolean('TexOffsetByRotate', FTexOffsetByRotate);
    AParserStruct.WriteAsString('LibMaterialName', FLibMaterialName);
    AParserStruct.WriteAsString('Name', FName);
    AParserStruct.WriteAsString('SummerLibMaterialName', FSummerLibMaterialName);
    AParserStruct.WriteAsString('AutumnLibMaterialName', FAutumnLibMaterialName);
    AParserStruct.WriteAsString('WinterLibMaterialName', FWinterLibMaterialName);
    AParserStruct.WriteAsString('SpringLibMaterialName', FSpringLibMaterialName);
    Result := True;
  end
  else
    Result := False;
end;

function TXPatternWater.LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean; {@008C3AEC}
begin
end;

function TXPatternWater.SaveToStruct(AParserStruct: TOSWParserStruct): Boolean;
begin
  if AParserStruct <> nil then
  begin
    AParserStruct.WriteAsString('Name', FName);
    AParserStruct.WriteAsSingle('Width', FWidth);
    AParserStruct.WriteAsSingle('Height', FHeight);
    AParserStruct.WriteAsAffineVector('Position', Position);
    Result := True;
  end
  else
    Result := False;
end;

constructor TXPattern.Create; {@008C3C84}
begin
end;

destructor TXPattern.Destroy; {@008C3DAC}
begin
end;

function TXPattern.Add: TXPatternObject; {@008C3DF0}
begin
end;

function TXPattern.AddDecal: TXPatternDecal; {@008C3E14}
begin
end;

function TXPattern.AddWater: TXPatternWater; {@008C3E38}
begin
end;

function TXPattern.GetObject(Index: Integer): TXPatternObject; {@008C3E5C}
begin
end;

function TXPattern.GetDecal(Index: Integer): TXPatternDecal; {@008C3E70}
begin
end;

function TXPattern.GetWater(Index: Integer): TXPatternWater; {@008C3E84}
begin
end;

procedure TXPattern.Delete(Index: Integer); {@008C3E98}
begin
end;

procedure TXPattern.DeleteDecal(Index: Integer); {@008C3EC8}
begin
end;

procedure TXPattern.DeleteWater(Index: Integer); {@008C3EF8}
begin
end;

procedure TXPattern.Clear; {@008C3F28}
begin
end;

procedure TXPattern.SetCliffInfValue(Index, Index2: Integer; const Cell: TXCliffInf); {@008C3FE4}
begin
end;

function TXPattern.GetCliffInfValue(Index, Index2: Integer): TXCliffInf;
var
  HalfHeight, HalfWidth: Integer;
begin
  HalfHeight := FOwner.FTerrain.FTerrainData.FHeight div 2;
  HalfWidth := FOwner.FTerrain.FTerrainData.FWidth div 2;
  Result := FOwner.FTerrain.FTerrainData.GetCliffInf(Index2 + HalfWidth, Index + HalfHeight);
end;

procedure TXPattern.SetCollisionMaskValue(Index, Index2, Value: Integer); {@008C4084}
begin
end;

function TXPattern.GetCollisionMaskValue(Index, Index2: Integer): Integer; {@008C4120}
begin
end;

procedure TXPattern.SetPatternMaskValue(Index, Index2: Integer; Value: Boolean); {@008C4190}
begin
end;

function TXPattern.GetPatternMaskValue(Index, Index2: Integer): Boolean;
begin
  Result := FOwner.FPatternMask.GetCell(Index + FOwner.FPatternMask.FieldA4 div 2, Index2 + FOwner.FPatternMask.FieldA0 div 2);
end;

procedure TXPattern.SetHeightValue(Index, Index2: Integer; Value: Single); {@008C4204}
begin
end;

function TXPattern.GetHeightValue(Index, Index2: Integer): Single; {@008C43FC}
begin
end;

procedure TXPattern.SetTileInfValue(Index, Index2: Integer; const ATileInf: TXTileInf; ChangeSeason: Boolean); {@008C46C0}
begin
end;

function TXPattern.GetTileInfValue(Index, Index2: Integer): TXTileInf; {@008C497C}
begin
end;

function TXPattern.GetMaskValue(Index, Index2: Integer): Boolean; {@008C4BE4}
begin
end;

function TXPattern.TurnTileInf(const ATileInf: TXTileInf; Angle: Single): TXTileInf; {@008C4C24}
begin
end;

function TXPattern.TurnCliffInf(const ACliffInf: TXCliffInf; Angle: Single): TXCliffInf; {@008C4CC8}
begin
end;

function TXPattern.TurnCollisionInf(const ACollisionInf: TXCollisionInf; Angle: Single): TXCollisionInf; {@008C4D78}
begin
end;

procedure TXPattern.TerrainSmooth(CenterY, CenterX, Radius, Unused: Single); {@008C4E10}
begin
end;

procedure TXPattern.LoadFromArea(V1, V2: TAffineVector);
var
  P: TPoint;
  W, H, I, J, X1, Y1, X2, Y2: Integer;
  Stream: TFileStream;
  Mask: Boolean;
  Height: Single;
  Center: TVector;
  TileInf: TXTileInf;
  CliffInf: TXCliffInf;
  Collision: array [0..3] of Integer;
  List: TPersistentObjectList;
  Item: TXPatternObject;
  Decal: TXPatternDecal;
  Water: TXPatternWater;
begin
  Clear;
  V1[2] := -V1[2];
  V2[2] := -V2[2];
  if V1[0] > V2[0] then
  begin
    V1[0] := V1[0] + V2[0];
    V2[0] := V1[0] - V2[0];
    V1[0] := V1[0] - V2[0];
  end;
  if V1[2] > V2[2] then
  begin
    V1[2] := V1[2] + V2[2];
    V2[2] := V1[2] - V2[2];
    V1[2] := V1[2] - V2[2];
  end;
  V1[0] := Floor(V1[0]);
  V2[0] := Floor(V2[0]) + 1;
  V1[2] := Floor(V1[2]);
  V2[2] := Floor(V2[2]) + 1;
  X1 := OSWGeometry.Round(V1[0]);
  Y1 := OSWGeometry.Round(V1[2]);
  X2 := OSWGeometry.Round(V2[0]);
  Y2 := OSWGeometry.Round(V2[2]);
  W := X2 - X1 + 1;
  H := Y2 - Y1 + 1;
  FWidth := W;
  FHeight := H;
  Stream := TFileStream.Create(GetPatternRootDir + FName + GetPatternRootExt, fmCreate);
  Stream.Write(W, SizeOf(W));
  Stream.Write(H, SizeOf(H));
  for I := Y1 to Y2 - 1 do
    for J := X1 to X2 - 1 do
    begin
      Mask := GetPatternMaskValue(I, J);
      Stream.Write(Mask, SizeOf(Mask));
    end;
  FHeightFieldMin := 3.4E38;
  FHeightFieldMax := -3.4E38;
  for I := Y1 to Y2 do
    for J := X1 to X2 do
    begin
      Height := GetHeightValue(I, J);
      if FHeightFieldMin > Height then
        FHeightFieldMin := Height;
      if FHeightFieldMax < Height then
        FHeightFieldMax := Height;
      Stream.Write(Height, SizeOf(Height));
    end;
  for I := Y1 to Y2 - 1 do
    for J := X1 to X2 - 1 do
    begin
      TileInf := GetTileInfValue(I, J);
      Stream.Write(TileInf, SizeOf(TileInf));
    end;
  for I := Y1 to Y2 - 1 do
    for J := X1 to X2 - 1 do
    begin
      Collision[0] := GetCollisionMaskValue(I * 2, J * 2);
      Collision[1] := GetCollisionMaskValue(I * 2, J * 2 + 1);
      Collision[2] := GetCollisionMaskValue(I * 2 + 1, J * 2);
      Collision[3] := GetCollisionMaskValue(I * 2 + 1, J * 2 + 1);
      Stream.Write(Collision, SizeOf(Collision));
    end;
  for I := Y1 to Y2 - 1 do
    for J := X1 to X2 - 1 do
    begin
      CliffInf := GetCliffInfValue(I, J);
      Stream.Write(CliffInf, SizeOf(CliffInf));
    end;
  Stream.Free;
  List := TPersistentObjectList.Create;
  if (V1[0] = V2[0]) and (V1[2] = V2[2]) then
    FOwner.FSpacePartition.GetChildrenInPoint(V1[0], V1[2], List)
  else
  begin
    if V1[0] = V2[0] then
      V2[0] := V1[0] + 0.1;
    if V1[2] = V2[2] then
      V2[2] := V1[2] + 0.1;
    FOwner.FSpacePartition.GetChildrenInArea(V1[0], V1[2], V2[0], V2[2], List);
  end;
  Center[0] := (V1[0] + V2[0]) / 2;
  Center[1] := 0;
  Center[2] := (V1[2] + V2[2]) / 2;
  for I := 0 to List.Count - 1 do
    if List.Get(I) is TXGameObject then
    begin
        P := FOwner.FPatternMask.PositionToMask(TXGameObject(List.Get(I)).Position.AsAffineVector);
        if not FOwner.FPatternMask.GetCell(P.Y, P.X) and
          (TXGameObject(List.Get(I)).Position.AsAffineVector[0] >= V1[0]) and
          (TXGameObject(List.Get(I)).Position.AsAffineVector[0] <= V2[0]) and
          (TXGameObject(List.Get(I)).Position.AsAffineVector[2] >= V1[2]) and
          (TXGameObject(List.Get(I)).Position.AsAffineVector[2] <= V2[2]) then
        begin
          Item := Add;
          Item.FRaceName := TXGameObject(List.Get(I)).RaceName;
          Item.FBaseName := TXGameObject(List.Get(I)).BaseName;
          Item.Position := VectorSubtract(TXGameObject(List.Get(I)).Position.AsVector, Center);
          Item.Direction := TXGameObject(List.Get(I)).Direction.AsVector;
          Item.Up := TXGameObject(List.Get(I)).Up.AsVector;
          Item.Scaling := TXGameObject(List.Get(I)).Scale.AsVector;
        end;
    end
    else if List.Get(I) is TXDecal then
    begin
        P := FOwner.FPatternMask.PositionToMask(TXDecal(List.Get(I)).Position.AsAffineVector);
        if not FOwner.FPatternMask.GetCell(P.Y, P.X) and
          (TXDecal(List.Get(I)).Position.AsAffineVector[0] >= V1[0]) and
          (TXDecal(List.Get(I)).Position.AsAffineVector[0] <= V2[0]) and
          (TXDecal(List.Get(I)).Position.AsAffineVector[2] >= V1[2]) and
          (TXDecal(List.Get(I)).Position.AsAffineVector[2] <= V2[2]) then
        begin
          Decal := AddDecal;
          Decal.FWidth := TXDecal(List.Get(I)).Width;
          Decal.FHeight := TXDecal(List.Get(I)).Height;
          Decal.Position := VectorSubtract(TXDecal(List.Get(I)).Position.AsAffineVector, AffineVectorMake(Center));
          Decal.TexOffset := TXDecal(List.Get(I)).TexOffset;
          Decal.ScaleFactor := TXDecal(List.Get(I)).Scale;
          Decal.TexScale := TXDecal(List.Get(I)).TexScale;
          Decal.FTexRollAngle := TXDecal(List.Get(I)).TexRollAngle;
          Decal.FEpsilon := TXDecal(List.Get(I)).FEpsilon;
          Decal.FTexRotateEnable := TXDecal(List.Get(I)).FTexRotateEnable;
          Decal.FTexScaleEnable := TXDecal(List.Get(I)).FTexScaleEnable;
          Decal.FTexOffsetEnable := TXDecal(List.Get(I)).FTexOffsetEnable;
          Decal.FTexOffsetByRotate := TXDecal(List.Get(I)).FTexOffsetByRotate;
          Decal.FLibMaterialName := TXDecal(List.Get(I)).Material.LibMaterialName;
          Decal.FName := TXDecal(List.Get(I)).FName;
          Decal.FSummerLibMaterialName := TXDecal(List.Get(I)).FSummerLibMaterialName;
          Decal.FAutumnLibMaterialName := TXDecal(List.Get(I)).FAutumnLibMaterialName;
          Decal.FWinterLibMaterialName := TXDecal(List.Get(I)).FWinterLibMaterialName;
          Decal.FSpringLibMaterialName := TXDecal(List.Get(I)).FSpringLibMaterialName;
        end;
    end
    else if List.Get(I) is TXWaterField then
    begin
        P := FOwner.FPatternMask.PositionToMask(TXWaterField(List.Get(I)).Position.AsAffineVector);
        if not FOwner.FPatternMask.GetCell(P.Y, P.X) and
          (TXWaterField(List.Get(I)).Position.AsAffineVector[0] >= V1[0]) and
          (TXWaterField(List.Get(I)).Position.AsAffineVector[0] <= V2[0]) and
          (TXWaterField(List.Get(I)).Position.AsAffineVector[2] >= V1[2]) and
          (TXWaterField(List.Get(I)).Position.AsAffineVector[2] <= V2[2]) then
        begin
          Water := AddWater;
          Water.FName := TXWaterField(List.Get(I)).FFieldName;
          Water.FWidth := TXWaterField(List.Get(I)).FFieldA8;
          Water.FHeight := TXWaterField(List.Get(I)).FFieldA4;
          Water.Position := VectorSubtract(TXWaterField(List.Get(I)).Position.AsAffineVector, AffineVectorMake(Center));
        end;
    end;
  List.Destroy;
  FObjectsLoaded := True;
  FDecalsLoaded := True;
  FWatersLoaded := True;
end;

procedure TXPattern.Stand(P1: TXPlayer; P18, P14, Value, P4, P5: Single; P2: Boolean); {@008C5B78}
var
  Mask: array of array of Boolean;
begin
  SetLength(Mask, FHeight, FWidth);
end;

procedure TXPattern.Stand(Player: TXPlayer; Value, Value2, Angle: Single; UpdateTerrain: Boolean); {@008CBE70}
begin
end;

procedure TXPattern.StandGroup(Player: TXPlayer; Value, Value2, Angle, MinSlope, MaxSlope: Single; UpdateTerrain: Boolean); {@008CBE94}
begin
end;

procedure TXPattern.StandGroup(Player: TXPlayer; Value, Value2, Angle: Single; UpdateTerrain: Boolean); {@008CBF64}
begin
end;

procedure TXPattern.DeleteDataFile;
begin
  if FileExists(GetPatternRootDir + FName + GetPatternRootExt) then
    DeleteFile(GetPatternRootDir + FName + GetPatternRootExt);
end;

function TXPattern.GetPatternRootDir: string; {@008CC034}
begin
end;

function TXPattern.GetPatternRootExt: string; {@008CC04C}
begin
end;

function TXPattern.GetCount: Integer; {@008CC064}
begin
end;

function TXPattern.GetDecalCount: Integer; {@008CC06C}
begin
end;

function TXPattern.GetWaterCount: Integer; {@008CC074}
begin
end;

function TXPattern.LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean; {@008CC07C}
begin
end;

function TXPattern.SaveToStruct(AParserStruct: TOSWParserStruct): Boolean;
var
  I: Integer;
  Node: TOSWParserStruct;
begin
  if AParserStruct <> nil then
  begin
    AParserStruct.WriteAsString('Name', FName);
    AParserStruct.WriteAsInteger('Width', FWidth);
    AParserStruct.WriteAsInteger('Height', FHeight);
    AParserStruct.WriteAsBoolean('TilesStand', FTilesStand);
    AParserStruct.WriteAsBoolean('GameObjectsStand', FGameObjectsStand);
    AParserStruct.WriteAsBoolean('DecalsStand', FDecalsStand);
    AParserStruct.WriteAsBoolean('HeightFieldStand', FHeightFieldStand);
    AParserStruct.WriteAsBoolean('HeightFieldReplace', FHeightFieldReplace);
    AParserStruct.WriteAsBoolean('HeightFieldReplaceForWater', FHeightFieldReplaceForWater);
    AParserStruct.WriteAsBoolean('HeightFieldUseRndScale', FHeightFieldUseRndScale);
    AParserStruct.WriteAsSingle('HeightFieldMinScale', FHeightFieldMinScale);
    AParserStruct.WriteAsSingle('HeightFieldMaxScale', FHeightFieldMaxScale);
    AParserStruct.WriteAsSingle('HeightFieldScale', FHeightFieldScale);
    AParserStruct.WriteAsSingle('TerrainScale', FTerrainScale);
    AParserStruct.WriteAsSingle('ObjectsScale', FObjectsScale);
    AParserStruct.WriteAsSingle('RotationAngle', FRotationAngle);
    AParserStruct.WriteAsBoolean('HeightFieldSmooth', FHeightFieldSmooth);
    AParserStruct.WriteAsInteger('HeightFieldSmoothRadius', FHeightFieldSmoothRadius);
    AParserStruct.WriteAsInteger('HeightFieldSmoothFactor', FHeightFieldSmoothFactor);
    AParserStruct.WriteAsInteger('HeightFieldSmoothOffset', FHeightFieldSmoothOffset);
    AParserStruct.WriteAsBoolean('PatternMaskStand', FPatternMaskStand);
    AParserStruct.WriteAsBoolean('PatternMaskReverceStand', FPatternMaskReverceStand);
    AParserStruct.WriteAsBoolean('CollisionStand', FCollisionStand);
    AParserStruct.WriteAsSingle('OffsetX', FOffsetX);
    AParserStruct.WriteAsSingle('OffsetZ', FOffsetZ);
    AParserStruct.WriteAsBoolean('ObjectsOffset', FObjectsOffset);
    AParserStruct.WriteAsBoolean('ObjectsHeightOffset', FObjectsHeightOffset);
    AParserStruct.WriteAsBoolean('IgnoreMatrix', FIgnoreMatrix);
    AParserStruct.WriteAsBoolean('ObjAutoOffset', FObjAutoOffset);
    AParserStruct.WriteAsSingle('HeightFieldMin', FHeightFieldMin);
    AParserStruct.WriteAsSingle('HeightFieldMax', FHeightFieldMax);
    AParserStruct.WriteAsSingle('HeightFieldOffset', FHeightFieldOffset);
    AParserStruct.WriteAsString('NativeSeason', SeasonTypeToStr(FNativeSeason));
    AParserStruct.WriteAsBoolean('Summer', FSummer);
    AParserStruct.WriteAsBoolean('Autumn', FAutumn);
    AParserStruct.WriteAsBoolean('Winter', FWinter);
    AParserStruct.WriteAsBoolean('Spring', FSpring);
    Node := AParserStruct.AddChild('Objects');
    for I := 0 to FObjects.Count - 1 do
      GetObject(I).SaveToStruct(Node.AddChild('*'));
    Node := AParserStruct.AddChild('Decals');
    for I := 0 to FDecals.Count - 1 do
      if GetDecal(I).FLibMaterialName <> '' then
        GetDecal(I).SaveToStruct(Node.AddChild('*'));
    Node := AParserStruct.AddChild('Waters');
    for I := 0 to FWaters.Count - 1 do
      GetWater(I).SaveToStruct(Node.AddChild('*'));
  end
  else
    Result := False;
end;

procedure TXPattern.LoadBin; {@008CCE70}
begin
end;

procedure TXPattern.UnloadBin; {@008CD354}
begin
end;

procedure TXPattern.LoadObj; {@008CD3A8}
begin
end;

procedure TXPattern.UnloadObj; {@008CD3C8}
begin
end;

procedure TXPattern.LoadDecals; {@008CD3F4}
begin
end;

procedure TXPattern.UnloadDecals; {@008CD414}
begin
end;

procedure TXPattern.LoadWaters; {@008CD440}
begin
end;

procedure TXPattern.UnloadWaters; {@008CD460}
begin
end;

destructor TXPatternCollection.Destroy; {@008CD4EC}
begin
end;

function TXPatternCollection.Add: TXPattern; {@008CD520}
begin
end;

function TXPatternCollection.GetPattern(Index: Integer): TXPattern; {@008CD544}
begin
end;

function TXPatternCollection.GetPatternByName(const Name: string): TXPattern; {@008CD558}
begin
end;

function TXPatternCollection.GetIndexByName(const S: string): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to FPatterns.Count - 1 do
    if SameText(S, GetPattern(I).FName) then
    begin
      Result := I;
      Break;
    end;
end;

procedure TXPatternCollection.Delete(Index: Integer); {@008CD5F0}
begin
end;

procedure TXPatternCollection.Clear; {@008CD624}
begin
end;

function TXPatternCollection.GetCount: Integer; {@008CD64C}
begin
end;

procedure TXPatternCollection.LoadFromFile(const S: string); {@008CD654}
begin
end;

procedure TXPatternCollection.LoadFromStream(Stream: TStream); {@008CD6C0}
begin
end;

procedure TXPatternCollection.SaveToFile(const S: string);
var
  Stream: TStream;
begin
  LoadPatterns(False, True);
  Stream := CreateFileStream(S, fmCreate);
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

function TXPatternCollection.LoadObjectsToPattern(APattern: TXPattern): Boolean; {@008CD888}
begin
end;

function TXPatternCollection.LoadDecalsToPattern(APattern: TXPattern): Boolean; {@008CDA08}
begin
end;

function TXPatternCollection.LoadWatersToPattern(APattern: TXPattern): Boolean; {@008CDB88}
begin
end;

procedure TXPatternCollection.LoadPatterns(Value, Value2: Boolean); {@008CDD64}
begin
end;

procedure TXPatternCollection.UnloadPatterns(UnloadBin, UnloadLists: Boolean); {@008CE10C}
begin
end;

constructor TXPatternCollection.Create;
begin
end;

end.
