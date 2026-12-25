unit XCastleCollection;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWVectorTypes, XGameObject;

type
  TXBlockVariationItem = class;
  TXBlockVariationCollection = class;
  TXWallBlockItem = class;
  TXWallBlockCollection = class;
  TXMainWallBlockItem = class;
  TXMainWallBlockCollection = class;
  TXCastleItem = class;
  TXCastleCollection = class;
  TXCastleWallCell = class;
  TXCastleWall = class;
  TXBlockType = (btWall, btTower, btGates);

  { InstanceSize 20 }
  TXBlockVariationItem = class(TCollectionItem)
  public
    FIncludedWallBlocks: TList; // +C
    FName: string; // +10
    constructor Create(Collection: TCollection); override; // @008B7CE0
    destructor Destroy; override; // @008B7D24
    property IncludedWallBlocks: TList read FIncludedWallBlocks write FIncludedWallBlocks;
    property Name: string read FName write FName;
  end;

  { InstanceSize 24 }
  TXBlockVariationCollection = class(TCollection)
  public
    constructor Create; // @008B7D58
    destructor Destroy; override; // @008B7D94
    function GetBlockVariation(Index: Integer): TXBlockVariationItem; // @008B7DBC
    function GetBlockVariationByName(Value: string): TXBlockVariationItem; // @008B7DE4
    procedure SaveToBinStream(Stream: TStream);
    procedure LoadFromBinStream(Stream: TStream);
    property BlockVariation[Index: Integer]: TXBlockVariationItem read GetBlockVariation; // ?
    property BlockVariationByName[Value: string]: TXBlockVariationItem read GetBlockVariationByName; // ?
  end;

  { InstanceSize 36 }
  TXWallBlockItem = class(TCollectionItem)
  public
    FName: string; // +C
    FBaseName: string; // +10
    FChildren: TXWallBlockCollection; // +14
    FOffsetX: Single; // +18
    FOffsetY: Single; // +1C
    FOffsetZ: Single; // +20
    constructor Create(Collection: TCollection); override; // @008B7E6C
    destructor Destroy; override; // @008B7ED0
    function GetChild(Index: Integer): TXWallBlockItem; // @008B7F00
    procedure SetChild(Index: Integer; AWallBlockItem: TXWallBlockItem);
    function GetChildByName(Value: string): TXWallBlockItem; // @008B7F2C
    procedure SetChildByName(const S: string; AWallBlockItem: TXWallBlockItem);
    procedure Assign(Source: TPersistent); override; // @008B7F7C
    procedure CutAssign(Source: TPersistent);
    procedure AddNewChild; overload;
    procedure AddNewChild(AWallBlockItem: TXWallBlockItem); overload;
    procedure SaveToBinStream(Stream: TStream); // @008B7FBC
    procedure LoadFromBinStream(Stream: TStream); // @008B8028
    property Name: string read FName write FName;
    property BaseName: string read FBaseName write FBaseName;
    property Children: TXWallBlockCollection read FChildren;
    property OffsetX: Single read FOffsetX write FOffsetX;
    property OffsetY: Single read FOffsetY write FOffsetY;
    property OffsetZ: Single read FOffsetZ write FOffsetZ;
    property Child[Index: Integer]: TXWallBlockItem read GetChild; // ?
    property ChildByName[Value: string]: TXWallBlockItem read GetChildByName; // ?
  end;

  { InstanceSize 24 }
  TXWallBlockCollection = class(TCollection)
  public
    constructor Create(AItemClass: TCollectionItemClass); overload; // @008B80DC
    constructor Create; overload; // @008B8114
    destructor Destroy; override; // @008B8150
    function GetWallBlock(Index: Integer): TXWallBlockItem; // @008B819C
    procedure SetWallBlock(Index: Integer; AWallBlockItem: TXWallBlockItem);
    function GetWallBlockByName(Value: string): TXWallBlockItem; // @008B81C8
    procedure SetWallBlockByName(const S: string; AWallBlockItem: TXWallBlockItem);
    function GetItemByPath(const S: string): TXWallBlockItem;
    function GetItemByName(Value: string): TXWallBlockItem; // @008B82B0
    function GetItemByBaseName(const S: string): TXWallBlockItem; overload;
    function GetItemByBaseName(Index: Integer; const S: string): TXWallBlockItem; overload;
    procedure AddWallBlock; // @008B8348
    procedure SaveToBinStream(Stream: TStream); // @008B8350
    procedure LoadFromBinStream(Stream: TStream); // @008B83A4
    property WallBlock[Index: Integer]: TXWallBlockItem read GetWallBlock; // ?
    property WallBlockByName[Value: string]: TXWallBlockItem read GetWallBlockByName; // ?
    property ItemByName[Value: string]: TXWallBlockItem read GetItemByName; // ?
  end;

  { InstanceSize 108 }
  TXMainWallBlockItem = class(TXWallBlockItem)
  public
    FPreviousCustomName: string; // +24
    FNextCustomName: string; // +28
    FGameObjectCustomName: string; // +2C
    FBlockType: TXBlockType; // +30
    FSize: Single; // +34
    FIndependent: Boolean; // +38
    FCastle: TXCastleItem; // +3C
    FPreviousBlock: TXMainWallBlockItem; // +40
    FNextBlock: TXMainWallBlockItem; // +44
    FBlockVariations: TXBlockVariationCollection; // +48
    FVariationName: string; // +4C
    FCurrentVariation: TXBlockVariationItem; // +50
    Position: TAffineVector; // +54
    Direction: TAffineVector; // +60
    constructor Create(Collection: TCollection); override; // @008B83F4
    destructor Destroy; override; // @008B8490
    procedure Assign(Source: TPersistent); override; // @008B84E8
    procedure CutAssign(Source: TPersistent);
    procedure Clear; // @008B8550
    procedure SaveToBinStream(Stream: TStream); // @008B8580
    procedure LoadFromBinStream(Stream: TStream); // @008B8658
    property PreviousCustomName: string read FPreviousCustomName write FPreviousCustomName;
    property NextCustomName: string read FNextCustomName write FNextCustomName;
    property GameObjectCustomName: string read FGameObjectCustomName write FGameObjectCustomName;
    property BlockType: TXBlockType read FBlockType write FBlockType;
    property Size: Single read FSize write FSize;
    property Independent: Boolean read FIndependent write FIndependent;
    property Castle: TXCastleItem read FCastle write FCastle;
    property PreviousBlock: TXMainWallBlockItem read FPreviousBlock write FPreviousBlock;
    property NextBlock: TXMainWallBlockItem read FNextBlock write FNextBlock;
    property BlockVariations: TXBlockVariationCollection read FBlockVariations write FBlockVariations;
    property VariationName: string read FVariationName write FVariationName;
    property CurrentVariation: TXBlockVariationItem read FCurrentVariation write FCurrentVariation;
    property Field_30: TXBlockType read FBlockType write FBlockType;
    property FObjectName: string read FGameObjectCustomName write FGameObjectCustomName;
  end;

  { InstanceSize 24 }
  TXMainWallBlockCollection = class(TXWallBlockCollection)
  public
    constructor Create; // @008B8724
    destructor Destroy; override; // @008B8760
    function GetMainWallBlock(Index: Integer): TXMainWallBlockItem; // @008B87E4
    procedure SetMainWallBlock(Index: Integer; AMainWallBlockItem: TXMainWallBlockItem);
    function GetMainWallBlockByName(Value: string): TXMainWallBlockItem; // @008B880C
    procedure SetMainWallBlockByName(const S: string; AMainWallBlockItem: TXMainWallBlockItem);
    function GetMainWallBlockByBaseName(Value: string): TXMainWallBlockItem; // @008B8898
    procedure SetMainWallBlockByBaseName(const S: string; AMainWallBlockItem: TXMainWallBlockItem);
    function GetMainWallBlockByCustomName(Value: string): TXMainWallBlockItem; // @008B8924
    procedure SetMainWallBlockByCustomName(const S: string; AMainWallBlockItem: TXMainWallBlockItem);
    function AddMainWallBlock: TXMainWallBlockItem; overload; // @008B89B0
    function AddMainWallBlock(Source: TXMainWallBlockItem): TXMainWallBlockItem; overload; // @008B89BC
    procedure SaveToBinStream(Stream: TStream); // @008B89EC
    procedure LoadFromBinStream(Stream: TStream); // @008B8A40
    function GetItemByBaseName(const S: string): TXMainWallBlockItem; overload;
    function GetItemByBaseName(Index: Integer; const S: string): TXMainWallBlockItem; overload;
    property MainWallBlock[Index: Integer]: TXMainWallBlockItem read GetMainWallBlock; // ?
    property MainWallBlockByName[Value: string]: TXMainWallBlockItem read GetMainWallBlockByName; // ?
    property MainWallBlockByBaseName[Value: string]: TXMainWallBlockItem read GetMainWallBlockByBaseName; // ?
    property MainWallBlockByCustomName[Value: string]: TXMainWallBlockItem read GetMainWallBlockByCustomName; // ?
  end;

  { InstanceSize 32 }
  TXCastleItem = class(TCollectionItem)
  public
    FName: string; // +C
    FRaceName: string; // +10
    Fplayername: string; // +14
    FCastleIndex: Integer; // +18
    FMainWallBlocks: TXMainWallBlockCollection; // +1C
    constructor Create(Collection: TCollection); override; // @008B8A8C
    destructor Destroy; override; // @008B8AD0
    function GetMainWallBlock(Index: Integer): TXMainWallBlockItem; // @008B8B00
    procedure SetMainWallBlock(Index: Integer; AMainWallBlockItem: TXMainWallBlockItem);
    function GetMainWallBlockByName(Value: string): TXMainWallBlockItem; // @008B8B28
    procedure SetMainWallBlockByName(const S: string; AMainWallBlockItem: TXMainWallBlockItem);
    function GetMainWallBlockByCustomName(const S: string): TXMainWallBlockItem;
    procedure SetMainWallBlockByCustomName(const S: string; AMainWallBlockItem: TXMainWallBlockItem);
    procedure Assign(Source: TPersistent); override; // @008B8B78
    procedure CutAssign(Source: TPersistent); // @008B8BC8
    procedure SaveToBinStream(Stream: TStream); // @008B8C04
    procedure LoadFromBinStream(Stream: TStream); // @008B8C48
    function LastMainWallBlock: TXMainWallBlockItem; // @008B8D0C
    property Name: string read FName write FName;
    property RaceName: string read FRaceName write FRaceName;
    property playername: string read Fplayername write Fplayername;
    property CastleIndex: Integer read FCastleIndex write FCastleIndex;
    property MainWallBlocks: TXMainWallBlockCollection read FMainWallBlocks write FMainWallBlocks;
    property MainWallBlock[Index: Integer]: TXMainWallBlockItem read GetMainWallBlock; // ?
    property MainWallBlockByName[Value: string]: TXMainWallBlockItem read GetMainWallBlockByName; // ?
    property Field_1C: TXMainWallBlockCollection read FMainWallBlocks write FMainWallBlocks;
  end;

  { InstanceSize 24 }
  TXCastleCollection = class(TCollection)
  public
    constructor Create; // @008B8D28
    destructor Destroy; override; // @008B8D64
    function GetCastle(Index: Integer): TXCastleItem; // @008B8DB0
    procedure SetCastle(Index: Integer; ACastleItem: TXCastleItem);
    function GetCastleByName(Value: string): TXCastleItem; // @008B8DDC
    procedure SetCastleByName(const S: string; ACastleItem: TXCastleItem);
    function GetCastleByPlayerName(Name: string): TXCastleItem;
    function AddCastle: TXCastleItem; // @008B8F54
    function GetMainWallBlockByName(Value: string): TXMainWallBlockItem; // @008B8FC8
    function GetMainWallBlockByCustomName(Value: string): TXMainWallBlockItem; // @008B908C
    function GetWallBlockByName(const S: string): TXWallBlockItem;
    procedure LoadFromFile(FileName: string); // @008B9144
    procedure LoadFromStream(Stream: TStream); // @008B91DC
    procedure LoadVariationsFromFile(FileName: string); // @008B9738
    procedure LoadVariationsFromStream(Stream: TStream); // @008B97D0
    procedure SaveToBinStream(Stream: TStream); // @008B9B08
    procedure LoadFromBinStream(Stream: TStream); // @008B9B64
    property Castle[Index: Integer]: TXCastleItem read GetCastle; // ?
    property CastleByName[Value: string]: TXCastleItem read GetCastleByName; // ?
    property CastleByPlayerName[S: string]: TXCastleItem read GetCastleByPlayerName; // ?
    property MainWallBlockByName[Value: string]: TXMainWallBlockItem read GetMainWallBlockByName; // ?
    property MainWallBlockByCustomName[Value: string]: TXMainWallBlockItem read GetMainWallBlockByCustomName; // ?
  end;

  { InstanceSize 32 }
  TXCastleWallCell = class(TObject)
  public
    FGameObject: TObject; // +4
    FX: Integer; // +8
    FY: Integer; // +C
    Position: TAffineVector; // +10
    FWall: TXCastleWall; // +1C
    procedure SetGameObject(Value: TXGameObject); // @008BA310
    procedure Reset; // @008BA32C
    destructor Destroy; override; // @008BA37C
    property Field_04: TObject read FGameObject write FGameObject;
    property Field_1C: TXCastleWall read FWall write FWall;
    property GameObject: TObject read FGameObject write FGameObject; // ?
    property Wall: TXCastleWall read FWall write FWall; // ?
  end;

  { InstanceSize 48 }
  TXCastleWall = class(TObject)
  public
    FCellWidth: Single; // +4
    FCellHeight: Single; // +8
    FCells: array of array of TXCastleWallCell; // +C
    FBlock: TXMainWallBlockItem; // +10
    Start: TAffineVector; // +14
    FEnd: TAffineVector; // +20
    FOccupiedCount: Integer; // +2C
    constructor Create; virtual; // @008B9BB0
    function GetGridCols: Integer; // @008B9BE0
    function GetGridRows: Integer; // @008B9BEC
    function GetGridGameObject(Index, Index2: Integer): TXCastleWallCell; // @008B9C0C
    function WorldToCol(const V: TAffineVector): Integer; // @008B9C4C
    procedure Update(AConstructor: TObject); // @008B9D2C
    procedure MergeCells(ACastleWall, ACastleWall2: TXCastleWall); // @008B9FEC
    destructor Destroy; override; // @008BA244
    function GetWallDirection: TAffineVector; // @008BA2D0
    function GetWallFace: TAffineVector; // @008BA2E8
    property GridCols: Integer read GetGridCols; // ?
    property GridRows: Integer read GetGridRows; // ?
    property GridGameObject[Index: Integer; Index2: Integer]: TXCastleWallCell read GetGridGameObject; // ?
    property WallDirection: TAffineVector read GetWallDirection; // ?
    property WallFace: TAffineVector read GetWallFace; // ?
    property Block: TXMainWallBlockItem read FBlock write FBlock; // ?
    property CellHeight: Single read FCellHeight write FCellHeight; // ?
    property CellWidth: Single read FCellWidth write FCellWidth; // ?
    property Field_04: Single read FCellWidth write FCellWidth;
    property Field_08: Single read FCellHeight write FCellHeight;
    property OccupiedCount: Integer read FOccupiedCount write FOccupiedCount; // ?
  end;

function StrToBlockType(Value: string): TXBlockType; // @008B7C10

implementation

constructor TXBlockVariationItem.Create(Collection: TCollection); {@008B7CE0}
begin
end;

destructor TXBlockVariationItem.Destroy; {@008B7D24}
begin
end;

constructor TXBlockVariationCollection.Create; {@008B7D58}
begin
end;

destructor TXBlockVariationCollection.Destroy; {@008B7D94}
begin
end;

function TXBlockVariationCollection.GetBlockVariation(Index: Integer): TXBlockVariationItem; {@008B7DBC}
begin
end;

function TXBlockVariationCollection.GetBlockVariationByName(Value: string): TXBlockVariationItem; {@008B7DE4}
begin
end;

procedure TXBlockVariationCollection.SaveToBinStream(Stream: TStream);
begin
end;

procedure TXBlockVariationCollection.LoadFromBinStream(Stream: TStream);
begin
end;

constructor TXWallBlockItem.Create(Collection: TCollection); {@008B7E6C}
begin
end;

destructor TXWallBlockItem.Destroy; {@008B7ED0}
begin
end;

function TXWallBlockItem.GetChild(Index: Integer): TXWallBlockItem; {@008B7F00}
begin
end;

procedure TXWallBlockItem.SetChild(Index: Integer; AWallBlockItem: TXWallBlockItem);
begin
end;

function TXWallBlockItem.GetChildByName(Value: string): TXWallBlockItem; {@008B7F2C}
begin
end;

procedure TXWallBlockItem.SetChildByName(const S: string; AWallBlockItem: TXWallBlockItem);
begin
end;

procedure TXWallBlockItem.Assign(Source: TPersistent); {@008B7F7C}
begin
end;

procedure TXWallBlockItem.CutAssign(Source: TPersistent);
begin
end;

procedure TXWallBlockItem.AddNewChild;
begin
end;

procedure TXWallBlockItem.AddNewChild(AWallBlockItem: TXWallBlockItem);
begin
end;

procedure TXWallBlockItem.SaveToBinStream(Stream: TStream); {@008B7FBC}
begin
end;

procedure TXWallBlockItem.LoadFromBinStream(Stream: TStream); {@008B8028}
begin
end;

constructor TXWallBlockCollection.Create(AItemClass: TCollectionItemClass); {@008B80DC}
begin
end;

constructor TXWallBlockCollection.Create; {@008B8114}
begin
end;

destructor TXWallBlockCollection.Destroy; {@008B8150}
begin
end;

function TXWallBlockCollection.GetWallBlock(Index: Integer): TXWallBlockItem; {@008B819C}
begin
end;

procedure TXWallBlockCollection.SetWallBlock(Index: Integer; AWallBlockItem: TXWallBlockItem);
begin
end;

function TXWallBlockCollection.GetWallBlockByName(Value: string): TXWallBlockItem; {@008B81C8}
begin
end;

procedure TXWallBlockCollection.SetWallBlockByName(const S: string; AWallBlockItem: TXWallBlockItem);
begin
end;

function TXWallBlockCollection.GetItemByPath(const S: string): TXWallBlockItem;
begin
end;

function TXWallBlockCollection.GetItemByName(Value: string): TXWallBlockItem; {@008B82B0}
begin
end;

function TXWallBlockCollection.GetItemByBaseName(const S: string): TXWallBlockItem;
begin
end;

function TXWallBlockCollection.GetItemByBaseName(Index: Integer; const S: string): TXWallBlockItem;
begin
end;

procedure TXWallBlockCollection.AddWallBlock; {@008B8348}
begin
end;

procedure TXWallBlockCollection.SaveToBinStream(Stream: TStream); {@008B8350}
begin
end;

procedure TXWallBlockCollection.LoadFromBinStream(Stream: TStream); {@008B83A4}
begin
end;

constructor TXMainWallBlockItem.Create(Collection: TCollection); {@008B83F4}
begin
end;

destructor TXMainWallBlockItem.Destroy; {@008B8490}
begin
end;

procedure TXMainWallBlockItem.Assign(Source: TPersistent); {@008B84E8}
begin
end;

procedure TXMainWallBlockItem.CutAssign(Source: TPersistent);
begin
end;

procedure TXMainWallBlockItem.Clear; {@008B8550}
begin
end;

procedure TXMainWallBlockItem.SaveToBinStream(Stream: TStream); {@008B8580}
begin
end;

procedure TXMainWallBlockItem.LoadFromBinStream(Stream: TStream); {@008B8658}
begin
end;

constructor TXMainWallBlockCollection.Create; {@008B8724}
begin
end;

destructor TXMainWallBlockCollection.Destroy; {@008B8760}
begin
end;

function TXMainWallBlockCollection.GetMainWallBlock(Index: Integer): TXMainWallBlockItem; {@008B87E4}
begin
end;

procedure TXMainWallBlockCollection.SetMainWallBlock(Index: Integer; AMainWallBlockItem: TXMainWallBlockItem);
begin
end;

function TXMainWallBlockCollection.GetMainWallBlockByName(Value: string): TXMainWallBlockItem; {@008B880C}
begin
end;

procedure TXMainWallBlockCollection.SetMainWallBlockByName(const S: string; AMainWallBlockItem: TXMainWallBlockItem);
begin
end;

function TXMainWallBlockCollection.GetMainWallBlockByBaseName(Value: string): TXMainWallBlockItem; {@008B8898}
begin
end;

procedure TXMainWallBlockCollection.SetMainWallBlockByBaseName(const S: string; AMainWallBlockItem: TXMainWallBlockItem);
begin
end;

function TXMainWallBlockCollection.GetMainWallBlockByCustomName(Value: string): TXMainWallBlockItem; {@008B8924}
begin
end;

procedure TXMainWallBlockCollection.SetMainWallBlockByCustomName(const S: string; AMainWallBlockItem: TXMainWallBlockItem);
begin
end;

function TXMainWallBlockCollection.AddMainWallBlock: TXMainWallBlockItem; {@008B89B0}
begin
end;

function TXMainWallBlockCollection.AddMainWallBlock(Source: TXMainWallBlockItem): TXMainWallBlockItem; {@008B89BC}
begin
end;

procedure TXMainWallBlockCollection.SaveToBinStream(Stream: TStream); {@008B89EC}
begin
end;

procedure TXMainWallBlockCollection.LoadFromBinStream(Stream: TStream); {@008B8A40}
begin
end;

function TXMainWallBlockCollection.GetItemByBaseName(const S: string): TXMainWallBlockItem;
begin
end;

function TXMainWallBlockCollection.GetItemByBaseName(Index: Integer; const S: string): TXMainWallBlockItem;
begin
end;

constructor TXCastleItem.Create(Collection: TCollection); {@008B8A8C}
begin
end;

destructor TXCastleItem.Destroy; {@008B8AD0}
begin
end;

function TXCastleItem.GetMainWallBlock(Index: Integer): TXMainWallBlockItem; {@008B8B00}
begin
end;

procedure TXCastleItem.SetMainWallBlock(Index: Integer; AMainWallBlockItem: TXMainWallBlockItem);
begin
end;

function TXCastleItem.GetMainWallBlockByName(Value: string): TXMainWallBlockItem; {@008B8B28}
begin
end;

procedure TXCastleItem.SetMainWallBlockByName(const S: string; AMainWallBlockItem: TXMainWallBlockItem);
begin
end;

function TXCastleItem.GetMainWallBlockByCustomName(const S: string): TXMainWallBlockItem;
begin
end;

procedure TXCastleItem.SetMainWallBlockByCustomName(const S: string; AMainWallBlockItem: TXMainWallBlockItem);
begin
end;

procedure TXCastleItem.Assign(Source: TPersistent); {@008B8B78}
begin
end;

procedure TXCastleItem.CutAssign(Source: TPersistent); {@008B8BC8}
begin
end;

procedure TXCastleItem.SaveToBinStream(Stream: TStream); {@008B8C04}
begin
end;

procedure TXCastleItem.LoadFromBinStream(Stream: TStream); {@008B8C48}
begin
end;

function TXCastleItem.LastMainWallBlock: TXMainWallBlockItem; {@008B8D0C}
begin
end;

constructor TXCastleCollection.Create; {@008B8D28}
begin
end;

destructor TXCastleCollection.Destroy; {@008B8D64}
begin
end;

function TXCastleCollection.GetCastle(Index: Integer): TXCastleItem; {@008B8DB0}
begin
end;

procedure TXCastleCollection.SetCastle(Index: Integer; ACastleItem: TXCastleItem);
begin
end;

function TXCastleCollection.GetCastleByName(Value: string): TXCastleItem; {@008B8DDC}
begin
end;

procedure TXCastleCollection.SetCastleByName(const S: string; ACastleItem: TXCastleItem);
begin
end;

function TXCastleCollection.GetCastleByPlayerName(Name: string): TXCastleItem;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if GetCastle(I).FPlayerName = Name then
    begin
      Result := GetCastle(I);
      Break;
    end;
end;

function TXCastleCollection.AddCastle: TXCastleItem; {@008B8F54}
begin
end;

function TXCastleCollection.GetMainWallBlockByName(Value: string): TXMainWallBlockItem; {@008B8FC8}
begin
end;

function TXCastleCollection.GetMainWallBlockByCustomName(Value: string): TXMainWallBlockItem; {@008B908C}
begin
end;

function TXCastleCollection.GetWallBlockByName(const S: string): TXWallBlockItem;
begin
end;

procedure TXCastleCollection.LoadFromFile(FileName: string); {@008B9144}
begin
end;

procedure TXCastleCollection.LoadFromStream(Stream: TStream); {@008B91DC}
begin
end;

procedure TXCastleCollection.LoadVariationsFromFile(FileName: string); {@008B9738}
begin
end;

procedure TXCastleCollection.LoadVariationsFromStream(Stream: TStream); {@008B97D0}
begin
end;

procedure TXCastleCollection.SaveToBinStream(Stream: TStream); {@008B9B08}
begin
end;

procedure TXCastleCollection.LoadFromBinStream(Stream: TStream); {@008B9B64}
begin
end;

procedure TXCastleWallCell.SetGameObject(Value: TXGameObject); {@008BA310}
begin
end;

procedure TXCastleWallCell.Reset; {@008BA32C}
begin
end;

destructor TXCastleWallCell.Destroy; {@008BA37C}
begin
end;

constructor TXCastleWall.Create; {@008B9BB0}
begin
end;

function TXCastleWall.GetGridCols: Integer; {@008B9BE0}
begin
end;

function TXCastleWall.GetGridRows: Integer; {@008B9BEC}
begin
end;

function TXCastleWall.GetGridGameObject(Index, Index2: Integer): TXCastleWallCell; {@008B9C0C}
begin
end;

function TXCastleWall.WorldToCol(const V: TAffineVector): Integer; {@008B9C4C}
begin
end;

procedure TXCastleWall.Update(AConstructor: TObject); {@008B9D2C}
begin
end;

procedure TXCastleWall.MergeCells(ACastleWall, ACastleWall2: TXCastleWall); {@008B9FEC}
begin
end;

destructor TXCastleWall.Destroy; {@008BA244}
begin
end;

function TXCastleWall.GetWallDirection: TAffineVector; {@008BA2D0}
begin
end;

function TXCastleWall.GetWallFace: TAffineVector; {@008BA2E8}
begin
end;

function StrToBlockType(Value: string): TXBlockType; {@008B7C10}
begin
end;

end.
