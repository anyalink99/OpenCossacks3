unit XTerrainData;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWVectorTypes, OSWContext, OSWPersistentClasses, OSWTexture, OSWScene, XMath, XCliff, XTile;

type
  TXTerrainSet = class;
  TXTerrainSetLibrary = class;
  TXTerrainData = class;
  TXCliffApply = (caDecreaseTwo, caDecreaseOne, caNone, caIncreaseOne, caIncreaseTwo);
  TXSelectionType = (stTile, stCliff, stWater, stRamp);
  TXTerrainUnion = record
    Field0: Integer;
    Field1: Integer;
    Field2: Byte;
    Field3: Boolean;
    Field4: SmallInt;
    Field5: TXCliffApply;
    Field6: Single;
    Field7: Single;
    Field8: TXSelectionType;
    Field9: SmallInt;
    Field12: SmallInt;
  end;
  TXTerrainBrush = record
    Field0: SmallInt;
    Field1: SmallInt;
    Field2: SmallInt;
    Field3: Boolean;
    Field4: TXCliffApply;
    Field5: ShortInt;
    Field6: Byte;
    Field7: Boolean;
    Field8: Single;
    Field9: Single;
  end;
  TXHMapGenTex = (hmapTexRect, hmapTex2D, hmapTex2DNPOT, hmapAuto);

  { InstanceSize 32 }
  TXTerrainSet = class(TObject)
  public
    FSetName: string; // +4
    FDefaultIndex: Integer; // +8
    FMaterialLibrary: TOSWMaterialLibrary; // +C
    FTileBlocks: TPersistentObjectList; // +10
    FCliffBlockSets: TPersistentObjectList; // +14
    FNULLTileBlock: TXTileBlock; // +18
    FNULLCliffBlockSet: TObject; // +1C
    destructor Destroy; override; // @009A9AB0
    constructor Create; // @009A9A38
    procedure Clear;
    procedure SetMaterialLibrary(Value: TOSWMaterialLibrary); // @009A9AF0
    procedure SetDefaultIndex(Value: Integer); // @009A9B34
    function GetTileBlock(Index: Integer): TXTileBlock; // @009A9B60
    procedure SetTileBlock(Index: Integer; Value: TXTileBlock); // @009A9B98
    function GetCliffBlockSet(Index: Integer): TXCliffBlockSet; // @009A9BCC
    procedure SetCliffBlockSet(Index: Integer; Value: TXCliffBlockSet); // @009A9C18
    function GetCount: Integer; // @009A9C48
    function GetDefaultTileBlock: TXTileBlock; // @009A9C50
    function GetDefaultCliffBlockSet: TXCliffBlockSet; // @009A9C68
    procedure PutDefaultIntoCountRange; // @009A9C80
    function IndexOf(ATileBlock: TXTileBlock): Integer; overload;
    function IndexOf(ACliffBlockSet: TXCliffBlockSet): Integer; overload;
    function FindTileBlock(const Name: string): Integer; // @009A9CA4
    function FindCliffBlockSet(const Name: string): Integer;
    function Swap(Index, Index2: Integer): Boolean;
    function AddItem(Tile: TXTileBlock; Cliff: TXCliffBlockSet): Integer; // @009A9D40
    function RemoveItem(Index: Integer): Boolean;
    procedure SaveAsBinary(Stream: TStream);
    procedure LoadAsBinary(Stream: TStream);
    property TileBlock[Index: Integer]: TXTileBlock read GetTileBlock write SetTileBlock;
    property CliffBlockSet[Index: Integer]: TXCliffBlockSet read GetCliffBlockSet write SetCliffBlockSet;
    property Count: Integer read GetCount; // ?
    property DefaultTileBlock: TXTileBlock read GetDefaultTileBlock; // ?
    property DefaultCliffBlockSet: TXCliffBlockSet read GetDefaultCliffBlockSet; // ?
    property CliffBlockSets: TPersistentObjectList read FCliffBlockSets write FCliffBlockSets; // ?
    property DefaultIndex: Integer read FDefaultIndex write SetDefaultIndex;
    property MaterialLibrary: TOSWMaterialLibrary read FMaterialLibrary write SetMaterialLibrary;
    property NULLCliffBlockSet: TObject read FNULLCliffBlockSet write FNULLCliffBlockSet;
    property NULLTileBlock: TXTileBlock read FNULLTileBlock write FNULLTileBlock;
    property SetName: string read FSetName write FSetName;
    property TileBlocks: TPersistentObjectList read FTileBlocks write FTileBlocks; // ?
  end;

  { InstanceSize 44 }
  TXTerrainSetLibrary = class(TPersistentObjectList)
  public
    FTileBlockLibrary: TXTileBlockLibrary; // +1C
    FCliffBlockSetLibrary: TXCliffBlockSetLibrary; // +20
    FDefaultIndex: Integer; // +24
    FNULLTerrainSet: TXTerrainSet; // +28
    constructor Create; // @009A9D74
    destructor Destroy; override; // @009A9DCC
    procedure Clear; // @009A9E00
    procedure SetDefaultIndex(Value: Integer); // @009A9E30
    function GetDefaultSet: TXTerrainSet; // @009A9E54
    procedure BuildNull; // @009A9E60
    procedure SetTileBlockLibrary(Value: TXTileBlockLibrary); // @009A9E9C
    procedure SetCliffBlockSetLibrary(Value: TXCliffBlockSetLibrary); // @009A9EA8
    function AddSet(ASet: TXTerrainSet): Integer; // @009A9EB4
    function RemoveSet(Index: Integer): Boolean; overload;
    function RemoveSet(const S: string): Boolean; overload;
    function RemoveSet(ATerrainSet: TXTerrainSet): Boolean; overload;
    function GetSet(Index: Integer): TXTerrainSet; overload; // @009A9EE8
    function GetSet(const Name: string): TXTerrainSet; overload; // @009A9F10
    function IndexOf(const Name: string): Integer; overload; // @009A9F58
    function IndexOf(Item: TXTerrainSet): Integer; overload; // @009A9F98
    procedure LoadFromStream(Stream: TStream); // @009A9FA0
    procedure LoadFromFile(const FileName: string); // @009AA208
    property TileBlockLibrary: TXTileBlockLibrary read FTileBlockLibrary write SetTileBlockLibrary;
    property CliffBlockSetLibrary: TXCliffBlockSetLibrary read FCliffBlockSetLibrary write SetCliffBlockSetLibrary;
    property NULLTerrainSet: TXTerrainSet read FNULLTerrainSet;
    property DefaultIndex: Integer read FDefaultIndex write SetDefaultIndex;
    property DefaultSet: TXTerrainSet read GetDefaultSet;
  end;

  { InstanceSize 104 }
  TXTerrainData = class(TObject)
  public
    FWidth: Integer; // +4
    FHeight: Integer; // +8
    FBlockSize: Integer; // +C
    FTag: Integer; // +10
    FTiles: Pointer; // +14
    FHeights: array of array of Single; // +18
    FBlocks: Pointer; // +1C
    FCells: Pointer; // +20
    FMinHeight: Single; // +24
    FMaxHeight: Single; // +28
    FHeightRangeValid: Boolean; // +2C
    FCliffs: array of array of TOSWProxyObject; // +30
    FWaters: array of array of TOSWBaseSceneObject; // +34
    FOnReset: TNotifyEvent; // +38
    FPad40: array[0..7] of Byte; // +40
    FTextureData: Pointer; // +48
    FTextureChanged: Boolean; // +4C
    FTextureTarget: Cardinal; // +50
    FTextureMode: Byte; // +54
    FTextureHandle: TOSWTextureHandle; // +58
    FTextureWidth: Integer; // +5C
    FTextureHeight: Integer; // +60
    FTextureDataSize: Integer; // +64
    constructor Create;
    destructor Destroy; overload; // @009AA258
    function MakeTileCalculATIOns: TVector4i;
    function CheckRange(Index, Index2: Integer): Boolean; // @009AA3C0
    function IsInRange(Index, Index2: Integer): Boolean; // @009AA40C
    function ISinRangeEXT(Index, Index2: Integer): Boolean; // @009AA448
    function GetColorData(Index, Index2: Integer): TVector; // @009AA480
    procedure SetColorData(Index, Index2: Integer; const Color: TVector); // @009AA4CC
    function GetTileInf(Index, Index2: Integer): TXTileInf; // @009AA51C
    procedure SetTileInf(Index, Index2: Integer; const ATileInf: TXTileInf); // @009AA56C
    function GetCliffInf(Index, Index2: Integer): TXCliffInf; // @009AA5C0
    procedure SetCliffInf(Index, Index2: Integer; var ACliffInf: TXCliffInf); // @009AA60C
    function GetHeightData(Index, Index2: Integer): Single; // @009AA68C
    procedure SetHeightData(Index, Index2: Integer; Value: Single); // @009AA6C4
    function GetMinHeightData(Index, Index2: Integer): Single; // @009AA73C
    procedure SetMinHeightData(Index, Index2: Integer; Value: Single);
    function GetMaxHeightData(Index, Index2: Integer): Single; // @009AA7A4
    procedure SetMaxHeightData(Index, Index2: Integer; Value: Single);
    procedure UpdateMinmaxHeightData(Index, Index2: Integer); // @009AA80C
    function GetMinHeight: Single; // @009AA920
    function GetMaxHeight: Single; // @009AA9D4
    function GetCliffProxy(Index, Index2: Integer): TXCliffProxy; // @009AAA88
    procedure SetCliffProxy(Index, Index2: Integer; Value: TXCliffProxy); // @009AAAAC
    function GetWaterProxy(Index, Index2: Integer): TXWaterProxy; // @009AAAD4
    procedure SetWaterProxy(Index, Index2: Integer; Value: TXWaterProxy); // @009AAAF8
    procedure UnChange;
    procedure ResetTileData(Value: Byte); // @009AAB20
    procedure ResetCliffData(Value: Byte); // @009AABB8
    procedure ResetHeightData(Value: Single); // @009AACB8
    procedure ResetProxyData; // @009AAD50
    procedure ResetSmoothHeight;
    procedure SetSize(AWidth, AHeight: Integer); // @009AAE04
    procedure SetMapWidth(Value: Integer);
    procedure SetMapHeight(Value: Integer);
    procedure SethMapGenTex(AHMapGenTex: TXHMapGenTex);
    procedure UpdatehMap; // @009AAF00
    function GethMapTexture: TOSWTextureHandle; // @009AB1A0
    procedure RaiseTerrain(Index, Index2: Integer; Square: Boolean; Radius: Byte; Delta: Single); // @009AB1B0
    procedure LowerTerrain(Index, Index2: Integer; Square: Boolean; Radius: Byte; Delta: Single); // @009AB1D0
    function CheckDispersion(Index, Index2: Integer; Value: Single): Boolean; // @009AB1F8
    procedure Plateau(Index, Index2: Integer; Round: Boolean; Radius: Byte; Apply: Boolean); // @009AB204
    function GetRightHeight(Index, Index2: Integer): Single; // @009AB3EC
    procedure Smooth(Index, Index2: Integer; Round: Boolean; Radius: Byte); // @009AB6A0
    procedure QuadraticSeed(Index, Index2: Integer; Value: Boolean; AValue: Byte; Value2: Single); // @009AB7C8
    procedure RandomHeight(Index, Index2: Integer; Round: Boolean; Radius: Byte; Amount: Single); // @009ABA08
    procedure ResetRandomHeight;
    function GetLevel(Value, Value2: Single): ShortInt;
    procedure LoadAsBinary(Stream: TStream; Legacy: Boolean); // @009ABD50
    procedure SaveAsBinary(Stream: TStream); // @009AC040
    function GetCliffInfiNum(Index, Index2: Integer): ShortInt; // @009AC12C
    procedure CliffInNeighbourhood(Index, Index2: Integer; var AValue: Byte); // @009AC1F4
    function CliffType(Index, Index2: Integer): ShortInt; // @009AC2B8
    procedure DoCorrectHeightLayer(Index, Index2: Integer); // @009AC388
    function IsLayerCorrect(Index, Index2: Integer; Radius: Byte): Boolean; // @009AC45C
    function IsCliffcHangAble(Index, Index2: Integer; S1: TXCliffApply; S2: ShortInt): Boolean; // @009AC52C
    function IsCliffCorrect(X1, Y1, X2, Y2: Integer): Boolean; // @009AC614
    procedure UpdateWater(Index, Index2: Integer); // @009AC698
    procedure IncLevel(Index, Index2: Integer; Value, Delta: ShortInt); // @009AC708
    procedure DecLevel(Index, Index2: Integer; AValue, AValue2: ShortInt);
    procedure SetLevel(Index, Index2: Integer; Value, Level: ShortInt); // @009AC82C
    procedure SetWater(Index, Index2: Integer; Low, High: ShortInt); // @009AC918
    procedure IncToRus(var ATerrainUnion: TXTerrainUnion; ACliffApply: TXCliffApply; Radius: Integer); // @009ACA6C
    procedure DoCorrectWaterLayer(Index, Index2: Integer; AValue: ShortInt; var Res: Byte); // @009ACB6C
    procedure SetLayer(const ATerrainUnion: TXTerrainUnion; var Res: Byte); // @009ACD70
    procedure SetTileData(var ATerrainUnion: TXTerrainUnion; var Res: Byte); // @009AD568
    procedure SetCliffData(var ATerrainUnion: TXTerrainUnion; var Res: Byte); // @009AD6A8
    procedure SetWaterData(const ATerrainUnion: TXTerrainUnion; var Res: Byte); // @009AD8B0
    function LinearNeighbour(Index, Index2: Integer; var AValue, AValue2: TVector2l): Boolean; // @009ADA78
    procedure SetRampData(var ATerrainUnion: TXTerrainUnion; var Res: Byte); // @009ADD04
    procedure SetTile(Index, Index2: Integer; Value: Byte); // @009AE158
    procedure DoOnDestroyTerrainData; // @009AE1F8
    procedure DoOnChangeTerrainDataQuad(Index, Index2: Integer); // @009AE20C
    function IsHeightDataRampED(Index, Index2: Integer): Boolean; // @009AE224
    function GetAngleAxisx(Index, Index2, Step: Integer): Single; // @009AE360
    function GetAngleAxisz(Index, Index2, Step: Integer): Single; // @009AE4CC
    property TileInf[Index, Index2: Integer]: TXTileInf read GetTileInf write SetTileInf;
    property ColorData[Index: Integer; Index2: Integer]: TVector read GetColorData write SetColorData;
    property CliffInf[Index: Integer; Index2: Integer]: TXCliffInf read GetCliffInf; // ?
    property HeightData[Index: Integer; Index2: Integer]: Single read GetHeightData write SetHeightData;
    property MinHeightData[Index: Integer; Index2: Integer]: Single read GetMinHeightData; // ?
    property MaxHeightData[Index: Integer; Index2: Integer]: Single read GetMaxHeightData; // ?
    property MinHeight: Single read GetMinHeight; // ?
    property MaxHeight: Single read GetMaxHeight; // ?
    property CliffProxy[Index: Integer; Index2: Integer]: TXCliffProxy read GetCliffProxy write SetCliffProxy;
    property WaterProxy[Index: Integer; Index2: Integer]: TXWaterProxy read GetWaterProxy write SetWaterProxy;
    property hMapTexture: TOSWTextureHandle read GethMapTexture; // ?
    property RightHeight[Index: Integer; Index2: Integer]: Single read GetRightHeight; // ?
    property CliffInfiNum[Index: Integer; Index2: Integer]: ShortInt read GetCliffInfiNum; // ?
    property Blocks: Pointer read FBlocks write FBlocks; // ?
    property BlockSize: Integer read FBlockSize write FBlockSize;
    property Cells: Pointer read FCells write FCells; // ?
    property Height: Integer read FHeight write FHeight;
    property HeightRangeValid: Boolean read FHeightRangeValid write FHeightRangeValid; // ?
    property OnReset: TNotifyEvent read FOnReset write FOnReset;
    property Tag: Integer read FTag write FTag; // ?
    property TextureChanged: Boolean read FTextureChanged write FTextureChanged;
    property TextureData: Pointer read FTextureData write FTextureData; // ?
    property TextureDataSize: Integer read FTextureDataSize write FTextureDataSize; // ?
    property TextureHandle: TOSWTextureHandle read FTextureHandle write FTextureHandle; // ?
    property TextureHeight: Integer read FTextureHeight write FTextureHeight; // ?
    property TextureMode: Byte read FTextureMode write FTextureMode;
    property TextureTarget: Cardinal read FTextureTarget write FTextureTarget; // ?
    property TextureWidth: Integer read FTextureWidth write FTextureWidth; // ?
    property Tiles: Pointer read FTiles write FTiles; // ?
    property Width: Integer read FWidth write FWidth;
  end;

var
  cMapSizeN: array[0..12] of Integer; // @00A2EDB8
  cMapSizeIndex: array[0..12] of Byte; // @00A2EDEC
  cMapSizes: array[0..12] of string; // @00A2ED84

procedure ArrangeLibMatsByPriority(Lib: TOSWMaterialLibrary; ASet: TXTerrainSet; Blocks: TXTileBlockLibrary); // @009A9384
procedure SetNullBrush(var ATerrainBrush: TXTerrainBrush); // @009A980C
function CalculateRadius(Radius: Byte): Integer; // @009A9834
procedure CalculateSignedShifts(Index: Integer; Radius: Byte; var First, Last: Integer); // @009A9860
function Centre(Index: Integer): Single; // @009A9898
function IsInRange(Value, Min, Max: Integer): Boolean; // @009A98D0
procedure NormalizeCliffInf(var ACliffInf: TXCliffInf); // @009A98E4
function IsNullCliffInf(const ACliffInf: TXCliffInf): Boolean; // @009A991C
function GetmeTrix(const ACliffInf: TXCliffInf): ShortInt; // @009A9930
function MaxCellValue(const ACliffInf: TXCliffInf): ShortInt; // @009A9938
function MinCellValue(const ACliffInf: TXCliffInf): ShortInt; // @009A9978
function IsCliffInfCorrect(const ACliffInf: TXCliffInf): Boolean; // @009A99B8
function CountOfCells(const ACliffInf: TXCliffInf; Offset: ShortInt): Byte; overload; // @009A99DC
function CountOfCells(const ACliffInf: TXCliffInf; Value: Boolean): Byte; overload; // @009A9A18

implementation

destructor TXTerrainSet.Destroy; {@009A9AB0}
begin
end;

constructor TXTerrainSet.Create; {@009A9A38}
begin
end;

procedure TXTerrainSet.Clear;
begin
end;

procedure TXTerrainSet.SetMaterialLibrary(Value: TOSWMaterialLibrary); {@009A9AF0}
begin
end;

procedure TXTerrainSet.SetDefaultIndex(Value: Integer); {@009A9B34}
begin
end;

function TXTerrainSet.GetTileBlock(Index: Integer): TXTileBlock; {@009A9B60}
begin
end;

procedure TXTerrainSet.SetTileBlock(Index: Integer; Value: TXTileBlock); {@009A9B98}
begin
end;

function TXTerrainSet.GetCliffBlockSet(Index: Integer): TXCliffBlockSet; {@009A9BCC}
begin
end;

procedure TXTerrainSet.SetCliffBlockSet(Index: Integer; Value: TXCliffBlockSet); {@009A9C18}
begin
end;

function TXTerrainSet.GetCount: Integer; {@009A9C48}
begin
end;

function TXTerrainSet.GetDefaultTileBlock: TXTileBlock; {@009A9C50}
begin
end;

function TXTerrainSet.GetDefaultCliffBlockSet: TXCliffBlockSet; {@009A9C68}
begin
end;

procedure TXTerrainSet.PutDefaultIntoCountRange; {@009A9C80}
begin
end;

function TXTerrainSet.IndexOf(ATileBlock: TXTileBlock): Integer;
begin
end;

function TXTerrainSet.IndexOf(ACliffBlockSet: TXCliffBlockSet): Integer;
begin
end;

function TXTerrainSet.FindTileBlock(const Name: string): Integer; {@009A9CA4}
begin
end;

function TXTerrainSet.FindCliffBlockSet(const Name: string): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to FCliffBlockSets.Count - 1 do
    if FCliffBlockSets.List[I] <> nil then
      if TXCliffBlockSet(FCliffBlockSets.List[I]).FName = Name then
      begin
        Result := I;
        Exit;
      end;
end;

function TXTerrainSet.Swap(Index, Index2: Integer): Boolean;
begin
end;

function TXTerrainSet.AddItem(Tile: TXTileBlock; Cliff: TXCliffBlockSet): Integer; {@009A9D40}
begin
end;

function TXTerrainSet.RemoveItem(Index: Integer): Boolean;
begin
end;

procedure TXTerrainSet.SaveAsBinary(Stream: TStream);
begin
end;

procedure TXTerrainSet.LoadAsBinary(Stream: TStream);
begin
end;

constructor TXTerrainSetLibrary.Create; {@009A9D74}
begin
end;

destructor TXTerrainSetLibrary.Destroy; {@009A9DCC}
begin
end;

procedure TXTerrainSetLibrary.Clear; {@009A9E00}
begin
end;

procedure TXTerrainSetLibrary.SetDefaultIndex(Value: Integer); {@009A9E30}
begin
end;

function TXTerrainSetLibrary.GetDefaultSet: TXTerrainSet; {@009A9E54}
begin
end;

procedure TXTerrainSetLibrary.BuildNull; {@009A9E60}
begin
end;

procedure TXTerrainSetLibrary.SetTileBlockLibrary(Value: TXTileBlockLibrary); {@009A9E9C}
begin
end;

procedure TXTerrainSetLibrary.SetCliffBlockSetLibrary(Value: TXCliffBlockSetLibrary); {@009A9EA8}
begin
end;

function TXTerrainSetLibrary.AddSet(ASet: TXTerrainSet): Integer; {@009A9EB4}
begin
end;

function TXTerrainSetLibrary.RemoveSet(Index: Integer): Boolean;
begin
end;

function TXTerrainSetLibrary.RemoveSet(const S: string): Boolean;
begin
end;

function TXTerrainSetLibrary.RemoveSet(ATerrainSet: TXTerrainSet): Boolean;
begin
end;

function TXTerrainSetLibrary.GetSet(Index: Integer): TXTerrainSet; {@009A9EE8}
begin
end;

function TXTerrainSetLibrary.GetSet(const Name: string): TXTerrainSet; {@009A9F10}
begin
end;

function TXTerrainSetLibrary.IndexOf(const Name: string): Integer; {@009A9F58}
begin
end;

function TXTerrainSetLibrary.IndexOf(Item: TXTerrainSet): Integer; {@009A9F98}
begin
end;

procedure TXTerrainSetLibrary.LoadFromStream(Stream: TStream); {@009A9FA0}
begin
end;

procedure TXTerrainSetLibrary.LoadFromFile(const FileName: string); {@009AA208}
begin
end;

constructor TXTerrainData.Create;
begin
end;

destructor TXTerrainData.Destroy; {@009AA258}
begin
end;

function TXTerrainData.MakeTileCalculATIOns: TVector4i;
begin
end;

function TXTerrainData.CheckRange(Index, Index2: Integer): Boolean; {@009AA3C0}
begin
end;

function TXTerrainData.IsInRange(Index, Index2: Integer): Boolean; {@009AA40C}
begin
end;

function TXTerrainData.ISinRangeEXT(Index, Index2: Integer): Boolean; {@009AA448}
begin
end;

function TXTerrainData.GetColorData(Index, Index2: Integer): TVector; {@009AA480}
begin
end;

procedure TXTerrainData.SetColorData(Index, Index2: Integer; const Color: TVector); {@009AA4CC}
begin
end;

function TXTerrainData.GetTileInf(Index, Index2: Integer): TXTileInf; {@009AA51C}
begin
end;

procedure TXTerrainData.SetTileInf(Index, Index2: Integer; const ATileInf: TXTileInf); {@009AA56C}
begin
end;

function TXTerrainData.GetCliffInf(Index, Index2: Integer): TXCliffInf; {@009AA5C0}
begin
end;

procedure TXTerrainData.SetCliffInf(Index, Index2: Integer; var ACliffInf: TXCliffInf); {@009AA60C}
begin
end;

function TXTerrainData.GetHeightData(Index, Index2: Integer): Single; {@009AA68C}
begin
end;

procedure TXTerrainData.SetHeightData(Index, Index2: Integer; Value: Single); {@009AA6C4}
begin
end;

function TXTerrainData.GetMinHeightData(Index, Index2: Integer): Single; {@009AA73C}
begin
end;

procedure TXTerrainData.SetMinHeightData(Index, Index2: Integer; Value: Single);
begin
end;

function TXTerrainData.GetMaxHeightData(Index, Index2: Integer): Single; {@009AA7A4}
begin
end;

procedure TXTerrainData.SetMaxHeightData(Index, Index2: Integer; Value: Single);
begin
end;

procedure TXTerrainData.UpdateMinmaxHeightData(Index, Index2: Integer); {@009AA80C}
begin
end;

function TXTerrainData.GetMinHeight: Single; {@009AA920}
begin
end;

function TXTerrainData.GetMaxHeight: Single; {@009AA9D4}
begin
end;

function TXTerrainData.GetCliffProxy(Index, Index2: Integer): TXCliffProxy; {@009AAA88}
begin
end;

procedure TXTerrainData.SetCliffProxy(Index, Index2: Integer; Value: TXCliffProxy); {@009AAAAC}
begin
end;

function TXTerrainData.GetWaterProxy(Index, Index2: Integer): TXWaterProxy; {@009AAAD4}
begin
end;

procedure TXTerrainData.SetWaterProxy(Index, Index2: Integer; Value: TXWaterProxy); {@009AAAF8}
begin
end;

procedure TXTerrainData.UnChange;
begin
end;

procedure TXTerrainData.ResetTileData(Value: Byte); {@009AAB20}
begin
end;

procedure TXTerrainData.ResetCliffData(Value: Byte); {@009AABB8}
begin
end;

procedure TXTerrainData.ResetHeightData(Value: Single); {@009AACB8}
begin
end;

procedure TXTerrainData.ResetProxyData; {@009AAD50}
begin
end;

procedure TXTerrainData.ResetSmoothHeight;
var
  X, Y: Integer;
begin
  for X := -FWidth div 8 to FWidth div 8 do
    for Y := -FHeight div 8 to FHeight div 8 do
      Smooth(X * 4, Y * 4, False, 4);
end;

procedure TXTerrainData.SetSize(AWidth, AHeight: Integer); {@009AAE04}
begin
end;

procedure TXTerrainData.SetMapWidth(Value: Integer);
begin
end;

procedure TXTerrainData.SetMapHeight(Value: Integer);
begin
end;

procedure TXTerrainData.SethMapGenTex(AHMapGenTex: TXHMapGenTex);
begin
end;

procedure TXTerrainData.UpdatehMap; {@009AAF00}
begin
end;

function TXTerrainData.GethMapTexture: TOSWTextureHandle; {@009AB1A0}
begin
end;

procedure TXTerrainData.RaiseTerrain(Index, Index2: Integer; Square: Boolean; Radius: Byte; Delta: Single); {@009AB1B0}
begin
end;

procedure TXTerrainData.LowerTerrain(Index, Index2: Integer; Square: Boolean; Radius: Byte; Delta: Single); {@009AB1D0}
begin
end;

function TXTerrainData.CheckDispersion(Index, Index2: Integer; Value: Single): Boolean; {@009AB1F8}
begin
end;

procedure TXTerrainData.Plateau(Index, Index2: Integer; Round: Boolean; Radius: Byte; Apply: Boolean); {@009AB204}
begin
end;

function TXTerrainData.GetRightHeight(Index, Index2: Integer): Single; {@009AB3EC}
begin
end;

procedure TXTerrainData.Smooth(Index, Index2: Integer; Round: Boolean; Radius: Byte); {@009AB6A0}
begin
end;

procedure TXTerrainData.QuadraticSeed(Index, Index2: Integer; Value: Boolean; AValue: Byte; Value2: Single); {@009AB7C8}
begin
end;

procedure TXTerrainData.RandomHeight(Index, Index2: Integer; Round: Boolean; Radius: Byte; Amount: Single); {@009ABA08}
begin
end;

procedure TXTerrainData.ResetRandomHeight;
var
  I, X, Y: Integer;
begin
  ResetHeightData(0);
  for I := 0 to FHeight * FWidth div 100 do
  begin
    X := Random(FWidth + 1) - FWidth div 2;
    Y := Random(FHeight + 1) - FHeight div 2;
    QuadraticSeed(X, Y, BinToBool(Random(2)), Random(20), BinToSign(Random(2)) * Random);
  end;
  for I := 0 to FHeight * FWidth div 1000 do
  begin
    X := Random(FWidth + 1) - FWidth div 2;
    Y := Random(FHeight + 1) - FHeight div 2;
    QuadraticSeed(X, Y, BinToBool(Random(2)), Random(20), BinToSign(Random(2)) * Random);
  end;
  ResetSmoothHeight;
end;

function TXTerrainData.GetLevel(Value, Value2: Single): ShortInt;
begin
end;

procedure TXTerrainData.LoadAsBinary(Stream: TStream; Legacy: Boolean); {@009ABD50}
begin
end;

procedure TXTerrainData.SaveAsBinary(Stream: TStream); {@009AC040}
begin
end;

function TXTerrainData.GetCliffInfiNum(Index, Index2: Integer): ShortInt; {@009AC12C}
begin
end;

procedure TXTerrainData.CliffInNeighbourhood(Index, Index2: Integer; var AValue: Byte); {@009AC1F4}
begin
end;

function TXTerrainData.CliffType(Index, Index2: Integer): ShortInt; {@009AC2B8}
begin
end;

procedure TXTerrainData.DoCorrectHeightLayer(Index, Index2: Integer); {@009AC388}
begin
end;

function TXTerrainData.IsLayerCorrect(Index, Index2: Integer; Radius: Byte): Boolean; {@009AC45C}
begin
end;

function TXTerrainData.IsCliffcHangAble(Index, Index2: Integer; S1: TXCliffApply; S2: ShortInt): Boolean; {@009AC52C}
begin
end;

function TXTerrainData.IsCliffCorrect(X1, Y1, X2, Y2: Integer): Boolean; {@009AC614}
begin
end;

procedure TXTerrainData.UpdateWater(Index, Index2: Integer); {@009AC698}
begin
end;

procedure TXTerrainData.IncLevel(Index, Index2: Integer; Value, Delta: ShortInt); {@009AC708}
begin
end;

procedure TXTerrainData.DecLevel(Index, Index2: Integer; AValue, AValue2: ShortInt);
begin
end;

procedure TXTerrainData.SetLevel(Index, Index2: Integer; Value, Level: ShortInt); {@009AC82C}
begin
end;

procedure TXTerrainData.SetWater(Index, Index2: Integer; Low, High: ShortInt); {@009AC918}
begin
end;

procedure TXTerrainData.IncToRus(var ATerrainUnion: TXTerrainUnion; ACliffApply: TXCliffApply; Radius: Integer); {@009ACA6C}
begin
end;

procedure TXTerrainData.DoCorrectWaterLayer(Index, Index2: Integer; AValue: ShortInt; var Res: Byte); {@009ACB6C}
begin
end;

procedure TXTerrainData.SetLayer(const ATerrainUnion: TXTerrainUnion; var Res: Byte); {@009ACD70}
begin
end;

procedure TXTerrainData.SetTileData(var ATerrainUnion: TXTerrainUnion; var Res: Byte); {@009AD568}
begin
end;

procedure TXTerrainData.SetCliffData(var ATerrainUnion: TXTerrainUnion; var Res: Byte); {@009AD6A8}
begin
end;

procedure TXTerrainData.SetWaterData(const ATerrainUnion: TXTerrainUnion; var Res: Byte); {@009AD8B0}
begin
end;

function TXTerrainData.LinearNeighbour(Index, Index2: Integer; var AValue, AValue2: TVector2l): Boolean; {@009ADA78}
begin
end;

procedure TXTerrainData.SetRampData(var ATerrainUnion: TXTerrainUnion; var Res: Byte); {@009ADD04}
begin
end;

procedure TXTerrainData.SetTile(Index, Index2: Integer; Value: Byte); {@009AE158}
begin
end;

procedure TXTerrainData.DoOnDestroyTerrainData; {@009AE1F8}
begin
end;

procedure TXTerrainData.DoOnChangeTerrainDataQuad(Index, Index2: Integer); {@009AE20C}
begin
end;

function TXTerrainData.IsHeightDataRampED(Index, Index2: Integer): Boolean; {@009AE224}
begin
end;

function TXTerrainData.GetAngleAxisx(Index, Index2, Step: Integer): Single; {@009AE360}
begin
end;

function TXTerrainData.GetAngleAxisz(Index, Index2, Step: Integer): Single; {@009AE4CC}
begin
end;

procedure ArrangeLibMatsByPriority(Lib: TOSWMaterialLibrary; ASet: TXTerrainSet; Blocks: TXTileBlockLibrary); {@009A9384}
begin
end;

procedure SetNullBrush(var ATerrainBrush: TXTerrainBrush); {@009A980C}
begin
end;

function CalculateRadius(Radius: Byte): Integer; {@009A9834}
begin
end;

procedure CalculateSignedShifts(Index: Integer; Radius: Byte; var First, Last: Integer); {@009A9860}
begin
end;

function Centre(Index: Integer): Single; {@009A9898}
begin
end;

function IsInRange(Value, Min, Max: Integer): Boolean; {@009A98D0}
begin
end;

procedure NormalizeCliffInf(var ACliffInf: TXCliffInf); {@009A98E4}
begin
end;

function IsNullCliffInf(const ACliffInf: TXCliffInf): Boolean; {@009A991C}
begin
end;

function GetmeTrix(const ACliffInf: TXCliffInf): ShortInt; {@009A9930}
begin
end;

function MaxCellValue(const ACliffInf: TXCliffInf): ShortInt; {@009A9938}
begin
end;

function MinCellValue(const ACliffInf: TXCliffInf): ShortInt; {@009A9978}
begin
end;

function IsCliffInfCorrect(const ACliffInf: TXCliffInf): Boolean; {@009A99B8}
begin
end;

function CountOfCells(const ACliffInf: TXCliffInf; Offset: ShortInt): Byte; {@009A99DC}
begin
end;

function CountOfCells(const ACliffInf: TXCliffInf; Value: Boolean): Byte; {@009A9A18}
begin
end;

end.
