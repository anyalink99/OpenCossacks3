unit XCastleCollection;

interface

uses Classes, OSWGeometry, XGameObject;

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
  TXChildMode = (cmRequired, cmAdditional); // @size $01
  TXBlockType = (btWall, btTower, btGates); // @size $01

  TXCastleWall = class;

  TXBlockVariationItem = class(TCollectionItem) // @size $14
  public
    FIncludedWallBlocks: TList; // @offset $0C
    FName: AnsiString; // @offset $10
    constructor Create(Collection: TCollection); override; // @addr $7491E8 @slot $1C
    destructor Destroy; override; // @addr $74922C
  published
    property IncludedWallBlocks: TList read FIncludedWallBlocks write FIncludedWallBlocks;
    property Name: AnsiString read FName write FName;
  end;

  TXBlockVariationCollection = class(TCollection) // @size $18
  public
    constructor Create; // @addr $749260
    destructor Destroy; override; // @addr $74929C
    function GetBlockVariation(Index: Integer): TXBlockVariationItem; // @addr $7492C4
    function GetBlockVariationByName(Name: AnsiString): TXBlockVariationItem; // @addr $7492EC
    procedure SaveToBinStream(Stream: TStream); // @unbound
    procedure LoadFromBinStream(Stream: TStream); // @unbound
  end;

  TXWallBlockItem = class(TCollectionItem) // @size $24
  public
    FName: AnsiString; // @offset $0C
    FBaseName: AnsiString; // @offset $10
    FChildren: TXWallBlockCollection; // @offset $14
    FOffsetX: Single; // @offset $18
    FOffsetY: Single; // @offset $1C
    FOffsetZ: Single; // @offset $20
    constructor Create(Collection: TCollection); override; // @addr $749374 @slot $1C
    destructor Destroy; override; // @addr $7493D8
    function GetChild(Index: Integer): TXWallBlockItem; // @addr $749408
    function GetChildByName(Name: AnsiString): TXWallBlockItem; // @addr $749434
    procedure Assign(Source: TPersistent); override; // @addr $749484 @slot $08
    procedure SaveToBinStream(Stream: TStream); // @addr $7494C4
    procedure LoadFromBinStream(Stream: TStream); // @addr $749530
    procedure SetChild(Index: Integer; Value: TXWallBlockItem); // @unbound
    procedure SetChildByName(Name: AnsiString; Value: TXWallBlockItem); // @unbound
    procedure CutAssign(Source: TPersistent); // @unbound
    procedure AddNewChild; overload; // @unbound
    procedure AddNewChild(Value: TXWallBlockItem); overload; // @unbound @identity AddNewChildItem
  published
    property Name: AnsiString read FName write FName;
    property BaseName: AnsiString read FBaseName write FBaseName;
    property Children: TXWallBlockCollection read FChildren;
    property OffsetX: Single read FOffsetX write FOffsetX;
    property OffsetY: Single read FOffsetY write FOffsetY;
    property OffsetZ: Single read FOffsetZ write FOffsetZ;
  end;

  TXWallBlockCollection = class(TCollection) // @size $18
  public
    constructor Create(ItemClass: TCollectionItemClass); overload; // @addr $7495E4 @identity CreateWithClass
    constructor Create; overload; // @addr $74961C
    destructor Destroy; override; // @addr $749658
    function GetWallBlock(Index: Integer): TXWallBlockItem; // @addr $7496A4
    function GetWallBlockByName(Name: AnsiString): TXWallBlockItem; // @addr $7496D0
    function GetItemByName(Name: AnsiString): TXWallBlockItem; // @addr $7497B8
    procedure AddWallBlock; overload; // @addr $749850
    procedure Assign(Source: TPersistent); override; // @addr $749758 @slot $08
    procedure SaveToBinStream(Stream: TStream); // @addr $749858
    procedure LoadFromBinStream(Stream: TStream); // @addr $7498AC
    procedure AddWallBlock(Value: TXWallBlockItem); overload; // @unbound @identity AddWallBlockItem
    procedure SetWallBlock(Index: Integer; Value: TXWallBlockItem); // @unbound
    procedure SetWallBlockByName(Name: AnsiString; Value: TXWallBlockItem); // @unbound
    function GetItemByPath(Path: AnsiString): TXWallBlockItem; // @unbound
    function GetItemByBaseName(Name: AnsiString): TXWallBlockItem; overload; // @unbound
    function GetItemByBaseName(Occurrence: Integer; Name: AnsiString): TXWallBlockItem; overload; // @unbound @identity GetItemByBaseNameOccurrence
  end;

  TXMainWallBlockItem = class(TXWallBlockItem) // @size $6C
  public
    FPreviousCustomName: AnsiString; // @offset $24
    FNextCustomName: AnsiString; // @offset $28
    FGameObjectCustomName: AnsiString; // @offset $2C
    FBlockType: TXBlockType; // @offset $30
    FSize: Single; // @offset $34
    FIndependent: Boolean; // @offset $38
    FCastle: TXCastleItem; // @offset $3C
    FPreviousBlock: TXMainWallBlockItem; // @offset $40
    FNextBlock: TXMainWallBlockItem; // @offset $44
    FBlockVariations: TXBlockVariationCollection; // @offset $48
    FVariationName: AnsiString; // @offset $4C
    FCurrentVariation: TXBlockVariationItem; // @offset $50
    FPosition: TAffineVector; // @offset $54
    FDirection: TAffineVector; // @offset $60
    destructor Destroy; override; // @addr $749998
    constructor Create(Collection: TCollection); override; // @addr $7498FC @slot $1C
    procedure Assign(Source: TPersistent); override; // @addr $7499F0 @slot $08
    procedure SaveToBinStream(Stream: TStream); // @addr $749A88
    procedure LoadFromBinStream(Stream: TStream); // @addr $749B60
    procedure Clear; // @addr $749A58
    procedure CutAssign(Source: TPersistent); // @unbound
  published
    property PreviousCustomName: AnsiString read FPreviousCustomName write FPreviousCustomName;
    property NextCustomName: AnsiString read FNextCustomName write FNextCustomName;
    property GameObjectCustomName: AnsiString read FGameObjectCustomName write FGameObjectCustomName;
    property BlockType: TXBlockType read FBlockType write FBlockType;
    property Size: Single read FSize write FSize;
    property Independent: Boolean read FIndependent write FIndependent;
    property Castle: TXCastleItem read FCastle write FCastle;
    property PreviousBlock: TXMainWallBlockItem read FPreviousBlock write FPreviousBlock;
    property NextBlock: TXMainWallBlockItem read FNextBlock write FNextBlock;
    property BlockVariations: TXBlockVariationCollection read FBlockVariations write FBlockVariations;
    property VariationName: AnsiString read FVariationName write FVariationName;
    property CurrentVariation: TXBlockVariationItem read FCurrentVariation write FCurrentVariation;
  end;

  TXMainWallBlockCollection = class(TXWallBlockCollection) // @size $18
  public
    constructor Create; // @addr $749C2C
    destructor Destroy; override; // @addr $749C68
    function GetMainWallBlock(Index: Integer): TXMainWallBlockItem; // @addr $749CEC
    function GetMainWallBlockByName(Name: AnsiString): TXMainWallBlockItem; // @addr $749D14
    function GetMainWallBlockByBaseName(Name: AnsiString): TXMainWallBlockItem; // @addr $749DA0
    function GetMainWallBlockByCustomName(Name: AnsiString): TXMainWallBlockItem; // @addr $749E2C
    function AddMainWallBlock: TXMainWallBlockItem; overload; // @addr $749EB8
    function AddMainWallBlock(Source: TXMainWallBlockItem): TXMainWallBlockItem; overload; // @addr $749EC4 @identity AddCopy
    procedure Assign(Source: TPersistent); override; // @addr $749C90 @slot $08
    procedure SaveToBinStream(Stream: TStream); // @addr $749EF4
    procedure LoadFromBinStream(Stream: TStream); // @addr $749F48
    procedure SetMainWallBlock(Index: Integer; Value: TXMainWallBlockItem); // @unbound
    procedure SetMainWallBlockByName(Name: AnsiString; Value: TXMainWallBlockItem); // @unbound
    procedure SetMainWallBlockByBaseName(Name: AnsiString; Value: TXMainWallBlockItem); // @unbound
    procedure SetMainWallBlockByCustomName(Name: AnsiString; Value: TXMainWallBlockItem); // @unbound
    function GetItemByBaseName(Name: AnsiString): TXMainWallBlockItem; overload; // @unbound
    function GetItemByBaseName(Occurrence: Integer; Name: AnsiString): TXMainWallBlockItem; overload; // @unbound @identity GetItemByBaseNameOccurrence
  end;

  TXCastleItem = class(TCollectionItem) // @size $20
  public
    FName: AnsiString; // @offset $0C
    FRaceName: AnsiString; // @offset $10
    FPlayerName: AnsiString; // @offset $14
    FCastleIndex: Integer; // @offset $18
    FMainWallBlocks: TXMainWallBlockCollection; // @offset $1C
    constructor Create(Collection: TCollection); override; // @addr $749F94 @slot $1C
    destructor Destroy; override; // @addr $749FD8
    function GetMainWallBlock(Index: Integer): TXMainWallBlockItem; // @addr $74A008
    function GetMainWallBlockByName(Name: AnsiString): TXMainWallBlockItem; // @addr $74A030
    function LastMainWallBlock: TXMainWallBlockItem; // @addr $74A214
    procedure Assign(Source: TPersistent); override; // @addr $74A080 @slot $08
    procedure CutAssign(Source: TPersistent); // @addr $74A0D0
    procedure SaveToBinStream(Stream: TStream); // @addr $74A10C
    procedure LoadFromBinStream(Stream: TStream); // @addr $74A150
    procedure SetMainWallBlock(Index: Integer; Value: TXMainWallBlockItem); // @unbound
    procedure SetMainWallBlockByName(Name: AnsiString; Value: TXMainWallBlockItem); // @unbound
    procedure SetMainWallBlockByCustomName(Name: AnsiString; Value: TXMainWallBlockItem); // @unbound
    function GetMainWallBlockByCustomName(Name: AnsiString): TXMainWallBlockItem; // @unbound
  published
    property Name: AnsiString read FName write FName;
    property RaceName: AnsiString read FRaceName write FRaceName;
    property playername: AnsiString read FPlayerName write FPlayerName;
    property CastleIndex: Integer read FCastleIndex write FCastleIndex;
    property MainWallBlocks: TXMainWallBlockCollection read FMainWallBlocks write FMainWallBlocks;
  end;

  TXCastleCollection = class(TCollection) // @size $18
  public
    procedure LoadFromFile(FileName: AnsiString); // @addr $74A5C0
    procedure LoadVariationsFromFile(FileName: AnsiString); // @addr $74ABB4
    constructor Create; // @addr $74A230
    destructor Destroy; override; // @addr $74A26C
    function GetCastle(Index: Integer): TXCastleItem; // @addr $74A2B8
    function GetCastleByName(Name: AnsiString): TXCastleItem; // @addr $74A2E4
    function AddCastle: TXCastleItem; overload; // @addr $74A3D0
    procedure Assign(Source: TPersistent); override; // @addr $74A368 @slot $08
    procedure LoadFromStream(Stream: TStream); // @addr $74A658
    procedure LoadVariationsFromStream(Stream: TStream); // @addr $74AC4C
    function GetMainWallBlockByName(Name: AnsiString): TXMainWallBlockItem; // @addr $74A444
    function GetMainWallBlockByCustomName(Name: AnsiString): TXMainWallBlockItem; // @addr $74A508
    procedure SaveToBinStream(Stream: TStream); // @addr $74AF84
    procedure LoadFromBinStream(Stream: TStream); // @addr $74AFE0
    procedure SetCastle(Index: Integer; Value: TXCastleItem); // @unbound
    procedure SetCastleByName(Name: AnsiString; Value: TXCastleItem); // @unbound
    function GetCastleByPlayerName(Name: AnsiString): TXCastleItem; // @unbound
    function AddCastle(Source: TXCastleItem): TXCastleItem; overload; // @unbound @identity AddCastleCopy
    function GetWallBlockByName(Name: AnsiString): TXWallBlockItem; // @unbound
  end;

  TXCastleWallCell = class(TObject) // @size $20
  public
    Occupant: TObject; // @offset $04
    Column: Integer; // @offset $08
    Row: Integer; // @offset $0C
    Position: TAffineVector; // @offset $10
    Wall: TXCastleWall; // @offset $1C
    destructor Destroy; override; // @addr $74B7F8
    procedure SetGameObject(Value: TXGameObject); // @addr $74B78C
    procedure Reset; // @addr $74B7A8
  end;

  TXCastleWall = class(TObject) // @size $30
  public
    CellLength: Single; // @offset $04
    CellDepth: Single; // @offset $08
    Cells: array of array of TXCastleWallCell; // @offset $0C
    Block: TXMainWallBlockItem; // @offset $10
    Start: TAffineVector; // @offset $14
    Finish: TAffineVector; // @offset $20
    OccupiedCellCount: Integer; // @offset $2C
    constructor Create; virtual; // @addr $74B02C @slot $00
    destructor Destroy; override; // @addr $74B6C0
    function GetGridCols: Integer; // @addr $74B05C
    function GetGridRows: Integer; // @addr $74B068
    function GetGridGameObject(Column, Row: Integer): TXCastleWallCell; // @addr $74B088
    function WorldToCol(Position: TAffineVector): Integer; // @addr $74B0C8 @ida "int __usercall $name@<eax>(void *Self@<eax>, const float *Position@<edx>);"
    procedure Update(Builder: TObject); // @addr $74B1A8
    function GetWallDirection: TAffineVector; // @addr $74B74C @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    function GetWallFace: TAffineVector; // @addr $74B764 @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    procedure MergeCells(StartWall, FinishWall: TXCastleWall); // @addr $74B468
  end;

function StrToBlockType(Name: AnsiString): TXBlockType; // @addr $749118

function StrToChildMode(Name: AnsiString): TXChildMode; // @unbound

implementation

uses OSWUtils, XMisc, OSWSerializer, SysUtils, OSWScene, XMath, XPlayer, XWallConstructor, XTrackPoint, OSWApplicationFileIO;

function StrToChildMode(Name: AnsiString): TXChildMode;
begin
  if LowerCase(Name) = 'cmrequired' then Result := cmRequired;
  if LowerCase(Name) = 'cmadditional' then Result := cmAdditional;
end;

{ @routine $749118 StrToBlockType }
function StrToBlockType(Name: AnsiString): TXBlockType;
begin
  if LowerCase(Name) = 'btwall' then Result := btWall;
  if LowerCase(Name) = 'bttower' then Result := btTower;
  if LowerCase(Name) = 'btgates' then Result := btGates;
end;
{ @end $749118 }

{ @routine $7491E8 TXBlockVariationItem_Create }
constructor TXBlockVariationItem.Create(Collection: TCollection);
begin
  inherited Create(Collection);
  FIncludedWallBlocks := TList.Create;
end;
{ @end $7491E8 }

{ @routine $74922C TXBlockVariationItem_Destroy }
destructor TXBlockVariationItem.Destroy;
begin
  if Assigned(FIncludedWallBlocks) then FIncludedWallBlocks.Destroy;
  inherited Destroy;
end;
{ @end $74922C }

{ @routine $749260 TXBlockVariationCollection_Create }
constructor TXBlockVariationCollection.Create;
begin
  inherited Create(TXBlockVariationItem);
end;
{ @end $749260 }

{ @routine $74929C TXBlockVariationCollection_Destroy }
destructor TXBlockVariationCollection.Destroy;
begin
  inherited Destroy;
end;
{ @end $74929C }

{ @routine $7492C4 TXBlockVariationCollection_GetBlockVariation }
function TXBlockVariationCollection.GetBlockVariation(Index: Integer): TXBlockVariationItem;
begin
  if (Index >= 0) and (Index < Count) then Result := TXBlockVariationItem(Items[Index])
  else Result := nil;
end;
{ @end $7492C4 }

{ @routine $7492EC TXBlockVariationCollection_GetBlockVariationByName }
function TXBlockVariationCollection.GetBlockVariationByName(Name: AnsiString): TXBlockVariationItem;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if GetBlockVariation(I).FName = Name then
      Result := GetBlockVariation(I);
end;
{ @end $7492EC }

procedure TXBlockVariationCollection.SaveToBinStream(Stream: TStream);
begin
end;

procedure TXBlockVariationCollection.LoadFromBinStream(Stream: TStream);
begin
end;

{ @routine $749374 TXWallBlockItem_Create }
constructor TXWallBlockItem.Create(Collection: TCollection);
begin
  inherited Create(Collection);
  FChildren := TXWallBlockCollection.Create;
  FName := '';
  FBaseName := '';
  FOffsetX := 0;
  FOffsetY := 0;
  FOffsetZ := 0;
end;
{ @end $749374 }

{ @routine $7493D8 TXWallBlockItem_Destroy }
destructor TXWallBlockItem.Destroy;
begin
  FChildren.Free;
  inherited Destroy;
end;
{ @end $7493D8 }

{ @routine $749408 TXWallBlockItem_GetChild }
function TXWallBlockItem.GetChild(Index: Integer): TXWallBlockItem;
begin
  if (Index > -1) and (Index < FChildren.Count) then Result := TXWallBlockItem(FChildren.Items[Index])
  else Result := nil;
end;
{ @end $749408 }

procedure TXWallBlockItem.SetChild(Index: Integer; Value: TXWallBlockItem);
begin
  if (Index > -1) and (Index < FChildren.Count) then FChildren.Items[Index].Assign(Value);
end;

{ @routine $749434 TXWallBlockItem_GetChildByName }
function TXWallBlockItem.GetChildByName(Name: AnsiString): TXWallBlockItem;
begin
  Result := FChildren.GetWallBlockByName(Name);
end;
{ @end $749434 }

procedure TXWallBlockItem.SetChildByName(Name: AnsiString; Value: TXWallBlockItem);
begin
  FChildren.GetWallBlockByName(Name).Assign(Value);
end;

{ @routine $749484 TXWallBlockItem_Assign }
procedure TXWallBlockItem.Assign(Source: TPersistent);
begin
  if Source is TXWallBlockItem then
  begin
    FName := TXWallBlockItem(Source).FName;
    FBaseName := TXWallBlockItem(Source).FBaseName;
    FChildren.Assign(TXWallBlockItem(Source).FChildren);
  end;
end;
{ @end $749484 }

procedure TXWallBlockItem.CutAssign(Source: TPersistent);
begin
  if Source is TXWallBlockItem then
  begin
    FName := TXWallBlockItem(Source).FName;
    FBaseName := TXWallBlockItem(Source).FBaseName;
  end;
end;

procedure TXWallBlockItem.AddNewChild;
begin
  FChildren.Add;
end;

procedure TXWallBlockItem.AddNewChild(Value: TXWallBlockItem); // @identity AddNewChildItem
begin
  FChildren.AddWallBlock(Value);
end;

{ @routine $7494C4 TXWallBlockItem_SaveToBinStream }
procedure TXWallBlockItem.SaveToBinStream(Stream: TStream);
var
  I: Integer;
begin
  SaveStrStream(Stream, FName);
  SaveStrStream(Stream, FBaseName);
  I := FChildren.Count;
  Stream.Write(I, SizeOf(I));
  for I := 0 to FChildren.Count - 1 do FChildren.GetWallBlock(I).SaveToBinStream(Stream);
end;
{ @end $7494C4 }

{ @routine $749530 TXWallBlockItem_LoadFromBinStream }
procedure TXWallBlockItem.LoadFromBinStream(Stream: TStream);
var
  N, I: Integer;
begin
  FName := LoadStrStream(Stream);
  FBaseName := LoadStrStream(Stream);
  Stream.Read(N, SizeOf(N));
  for I := 0 to N - 1 do
  begin
    FChildren.AddWallBlock;
    FChildren.GetWallBlock(I).LoadFromBinStream(Stream);
  end;
end;
{ @end $749530 }

{ @routine $7495E4 TXWallBlockCollection_CreateWithClass }
constructor TXWallBlockCollection.Create(ItemClass: TCollectionItemClass); // @identity CreateWithClass
begin
  inherited Create(ItemClass);
end;
{ @end $7495E4 }

{ @routine $74961C TXWallBlockCollection_Create }
constructor TXWallBlockCollection.Create;
begin
  Create(TXWallBlockItem);
end;
{ @end $74961C }

{ @routine $749658 TXWallBlockCollection_Destroy }
destructor TXWallBlockCollection.Destroy;
var
  I: Integer;
begin
  for I := Count - 1 downto 0 do Items[I].Destroy;
  inherited Destroy;
end;
{ @end $749658 }

{ @routine $7496A4 TXWallBlockCollection_GetWallBlock }
function TXWallBlockCollection.GetWallBlock(Index: Integer): TXWallBlockItem;
begin
  Result := nil;
  if (Index > -1) and (Index < Count) then Result := TXWallBlockItem(Items[Index]);
end;
{ @end $7496A4 }

procedure TXWallBlockCollection.SetWallBlock(Index: Integer; Value: TXWallBlockItem);
begin
  if (Index > -1) and (Index < Count) then Items[Index].Assign(Value);
end;

{ @routine $7496D0 TXWallBlockCollection_GetWallBlockByName }
function TXWallBlockCollection.GetWallBlockByName(Name: AnsiString): TXWallBlockItem;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if GetWallBlock(I).FName = Name then
      Result := GetWallBlock(I);
end;
{ @end $7496D0 }

procedure TXWallBlockCollection.SetWallBlockByName(Name: AnsiString; Value: TXWallBlockItem);
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    if GetWallBlock(I).FName = Name then
      GetWallBlock(I).Assign(Value);
end;

{ @routine $749758 TXWallBlockCollection_Assign }
procedure TXWallBlockCollection.Assign(Source: TPersistent);
var
  I: Integer;
begin
  if Source is TXWallBlockCollection then
    for I := 0 to TXWallBlockCollection(Source).Count - 1 do
    begin
      if I = Count then AddWallBlock;
      Items[I].Assign(TXWallBlockCollection(Source).GetWallBlock(I));
    end;
end;
{ @end $749758 }

function TXWallBlockCollection.GetItemByPath(Path: AnsiString): TXWallBlockItem;
var
  Part: AnsiString;
  Node: TXWallBlockItem;
begin
  Node := nil;
  if Pos('.', Path) = 0 then Result := GetWallBlockByName(Path)
  else
  begin
    while Pos('.', Path) > 0 do
    begin
      Part := Copy(Path, 1, Pos('.', Path) - 1);
      System.Delete(Path, 1, Pos('.', Path));
      if Node = nil then Node := GetWallBlockByName(Part)
      else Node := Node.GetChildByName(Part);
    end;
    Result := Node.GetChildByName(Path);
  end;
end;

{ @routine $7497B8 TXWallBlockCollection_GetItemByName }
function TXWallBlockCollection.GetItemByName(Name: AnsiString): TXWallBlockItem;
var
  I: Integer;
begin
  Result := GetWallBlockByName(Name);
  if Result = nil then
    for I := 0 to Count - 1 do
    begin
      if Result = nil then Result := GetWallBlock(I).FChildren.GetItemByName(Name);
      if Assigned(Result) then Exit;
    end;
end;
{ @end $7497B8 }

function TXWallBlockCollection.GetItemByBaseName(Name: AnsiString): TXWallBlockItem;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if GetWallBlock(I).FBaseName = Name then
      Result := GetWallBlock(I);
  if Result = nil then
    for I := 0 to Count - 1 do
      if Result = nil then Result := GetWallBlock(I).FChildren.GetItemByBaseName(Name);
end;

function TXWallBlockCollection.GetItemByBaseName(Occurrence: Integer; Name: AnsiString): TXWallBlockItem; // @identity GetItemByBaseNameOccurrence
var
  MatchCount, I: Integer;
begin
  Result := nil;
  MatchCount := 0;
  for I := 0 to Count - 1 do
    if GetWallBlock(I).FBaseName = Name then
    begin
      Inc(MatchCount);
      if MatchCount = Occurrence then
      begin
        Result := GetWallBlock(I);
        Break;
      end;
    end;
  if Result = nil then
    for I := 0 to Count - 1 do
      if Result = nil then Result := GetWallBlock(I).FChildren.GetItemByBaseName(Name);
end;

{ @routine $749850 TXWallBlockCollection_AddWallBlock }
procedure TXWallBlockCollection.AddWallBlock;
begin
  inherited Add;
end;
{ @end $749850 }

procedure TXWallBlockCollection.AddWallBlock(Value: TXWallBlockItem); // @identity AddWallBlockItem
begin
end;

{ @routine $749858 TXWallBlockCollection_SaveToBinStream }
procedure TXWallBlockCollection.SaveToBinStream(Stream: TStream);
var
  I: Integer;
begin
  I := Count;
  Stream.Write(I, SizeOf(I));
  for I := 0 to Count - 1 do
    GetWallBlock(I).SaveToBinStream(Stream);
end;
{ @end $749858 }

{ @routine $7498AC TXWallBlockCollection_LoadFromBinStream }
procedure TXWallBlockCollection.LoadFromBinStream(Stream: TStream);
var
  N, I: Integer;
begin
  Clear;
  Stream.Read(N, SizeOf(N));
  for I := 0 to N - 1 do
  begin
    AddWallBlock;
    GetWallBlock(Count - 1).LoadFromBinStream(Stream);
  end;
end;
{ @end $7498AC }

{ @routine $7498FC TXMainWallBlockItem_Create }
constructor TXMainWallBlockItem.Create(Collection: TCollection);
begin
  inherited Create(Collection);
  FSize := 0;
  FIndependent := True;
  FCastle := nil;
  FPreviousBlock := nil;
  FNextBlock := nil;
  FVariationName := '';
  FCurrentVariation := nil;
  if FBlockVariations = nil then FBlockVariations := TXBlockVariationCollection.Create;
  FPosition := NullVector;
  FDirection := XVector;
end;
{ @end $7498FC }

{ @routine $749998 TXMainWallBlockItem_Destroy }
destructor TXMainWallBlockItem.Destroy;
begin
  if Assigned(FBlockVariations) then FBlockVariations.Destroy;
  FNextBlock := nil;
  FPreviousBlock := nil;
  if Assigned(FNextBlock) then FNextBlock.FPreviousBlock := nil;
  if Assigned(FPreviousBlock) then FPreviousBlock.FNextBlock := nil;
  inherited Destroy;
end;
{ @end $749998 }

{ @routine $7499F0 TXMainWallBlockItem_Assign }
procedure TXMainWallBlockItem.Assign(Source: TPersistent);
begin
  if Source is TXMainWallBlockItem then
  begin
    FName := TXMainWallBlockItem(Source).FName;
    FVariationName := TXMainWallBlockItem(Source).FVariationName;
    FBaseName := TXMainWallBlockItem(Source).FBaseName;
    FBlockType := TXMainWallBlockItem(Source).FBlockType;
    FSize := TXMainWallBlockItem(Source).FSize;
    FIndependent := TXMainWallBlockItem(Source).FIndependent;
    FChildren.Assign(TXMainWallBlockItem(Source).FChildren);
    FCurrentVariation := TXMainWallBlockItem(Source).FCurrentVariation;
    FCastle := TXMainWallBlockItem(Source).FCastle;
  end;
end;
{ @end $7499F0 }

procedure TXMainWallBlockItem.CutAssign(Source: TPersistent);
begin
  if Source is TXMainWallBlockItem then
  begin
    FName := TXMainWallBlockItem(Source).FName;
    FBaseName := TXMainWallBlockItem(Source).FBaseName;
    FBlockType := TXMainWallBlockItem(Source).FBlockType;
    FSize := TXMainWallBlockItem(Source).FSize;
    FIndependent := TXMainWallBlockItem(Source).FIndependent;
  end;
end;

{ @routine $749A58 TXMainWallBlockItem_Clear }
procedure TXMainWallBlockItem.Clear;
var
  I: Integer;
begin
  for I := FChildren.Count - 1 downto 0 do GetChild(I).Destroy;
end;
{ @end $749A58 }

{ @routine $749A88 TXMainWallBlockItem_SaveToBinStream }
procedure TXMainWallBlockItem.SaveToBinStream(Stream: TStream);
var
  PreviousName, NextName: AnsiString;
begin
  if Assigned(FPreviousBlock) then PreviousName := FPreviousBlock.FGameObjectCustomName else PreviousName := '';
  if Assigned(FNextBlock) then NextName := FNextBlock.FGameObjectCustomName else NextName := '';
  Stream.Write(FBlockType, SizeOf(FBlockType));
  Stream.Write(FSize, SizeOf(FSize));
  SaveStrStream(Stream, FVariationName);
  SaveStrStream(Stream, FGameObjectCustomName);
  SaveStrStream(Stream, PreviousName);
  SaveStrStream(Stream, NextName);
  inherited SaveToBinStream(Stream);
  FChildren.SaveToBinStream(Stream);
end;
{ @end $749A88 }

{ @routine $749B60 TXMainWallBlockItem_LoadFromBinStream }
procedure TXMainWallBlockItem.LoadFromBinStream(Stream: TStream);
begin
  Stream.Read(FBlockType, SizeOf(FBlockType));
  Stream.Read(FSize, SizeOf(FSize));
  FVariationName := LoadStrStream(Stream);
  FGameObjectCustomName := LoadStrStream(Stream);
  FPreviousCustomName := LoadStrStream(Stream);
  FNextCustomName := LoadStrStream(Stream);
  inherited LoadFromBinStream(Stream);
  FChildren.LoadFromBinStream(Stream);
end;
{ @end $749B60 }

{ @routine $749C2C TXMainWallBlockCollection_Create }
constructor TXMainWallBlockCollection.Create;
begin
  inherited Create(TXMainWallBlockItem);
end;
{ @end $749C2C }

{ @routine $749C68 TXMainWallBlockCollection_Destroy }
destructor TXMainWallBlockCollection.Destroy;
begin
  inherited Destroy;
end;
{ @end $749C68 }

{ @routine $749C90 TXMainWallBlockCollection_Assign }
procedure TXMainWallBlockCollection.Assign(Source: TPersistent);
var
  I: Integer;
begin
  Clear;
  if Source is TXMainWallBlockCollection then
    for I := 0 to TXMainWallBlockCollection(Source).Count - 1 do
    begin
      AddMainWallBlock;
      Items[I].Assign(TXMainWallBlockCollection(Source).GetMainWallBlock(I));
    end;
end;
{ @end $749C90 }

{ @routine $749CEC TXMainWallBlockCollection_GetMainWallBlock }
function TXMainWallBlockCollection.GetMainWallBlock(Index: Integer): TXMainWallBlockItem;
begin
  if (Index >= 0) and (Index < Count) then Result := TXMainWallBlockItem(Items[Index])
  else Result := nil;
end;
{ @end $749CEC }

procedure TXMainWallBlockCollection.SetMainWallBlock(Index: Integer; Value: TXMainWallBlockItem);
begin
  if (Index >= 0) and (Index < Count) then Items[Index].Assign(Value);
end;

{ @routine $749D14 TXMainWallBlockCollection_GetMainWallBlockByName }
function TXMainWallBlockCollection.GetMainWallBlockByName(Name: AnsiString): TXMainWallBlockItem;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if GetMainWallBlock(I).FName = Name then
    begin
      Result := GetMainWallBlock(I);
      Break;
    end;
end;
{ @end $749D14 }

procedure TXMainWallBlockCollection.SetMainWallBlockByName(Name: AnsiString; Value: TXMainWallBlockItem);
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    if GetMainWallBlock(I).FName = Name then
    begin
      GetMainWallBlock(I).Assign(Value);
      Break;
    end;
end;

{ @routine $749DA0 TXMainWallBlockCollection_GetMainWallBlockByBaseName }
function TXMainWallBlockCollection.GetMainWallBlockByBaseName(Name: AnsiString): TXMainWallBlockItem;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if GetMainWallBlock(I).FBaseName = Name then
    begin
      Result := GetMainWallBlock(I);
      Break;
    end;
end;
{ @end $749DA0 }

procedure TXMainWallBlockCollection.SetMainWallBlockByBaseName(Name: AnsiString; Value: TXMainWallBlockItem);
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    if GetMainWallBlock(I).FBaseName = Name then
    begin
      GetMainWallBlock(I).Assign(Value);
      Break;
    end;
end;

{ @routine $749E2C TXMainWallBlockCollection_GetMainWallBlockByCustomName }
function TXMainWallBlockCollection.GetMainWallBlockByCustomName(Name: AnsiString): TXMainWallBlockItem;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if GetMainWallBlock(I).FGameObjectCustomName = Name then
    begin
      Result := GetMainWallBlock(I);
      Break;
    end;
end;
{ @end $749E2C }

procedure TXMainWallBlockCollection.SetMainWallBlockByCustomName(Name: AnsiString; Value: TXMainWallBlockItem);
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    if GetMainWallBlock(I).FGameObjectCustomName = Name then
    begin
      GetMainWallBlock(I).Assign(Value);
      Break;
    end;
end;

{ @routine $749EB8 TXMainWallBlockCollection_AddMainWallBlock }
function TXMainWallBlockCollection.AddMainWallBlock: TXMainWallBlockItem;
begin
  Result := TXMainWallBlockItem(inherited Add);
end;
{ @end $749EB8 }

{ @routine $749EC4 TXMainWallBlockCollection_AddCopy }
function TXMainWallBlockCollection.AddMainWallBlock(Source: TXMainWallBlockItem): TXMainWallBlockItem; // @identity AddCopy
begin
  Result := AddMainWallBlock;
  GetMainWallBlock(Count - 1).Assign(Source);
end;
{ @end $749EC4 }

{ @routine $749EF4 TXMainWallBlockCollection_SaveToBinStream }
procedure TXMainWallBlockCollection.SaveToBinStream(Stream: TStream);
var
  N, I: Integer;
begin
  N := Count;
  Stream.Write(N, SizeOf(N));
  for I := 0 to Count - 1 do
    GetMainWallBlock(I).SaveToBinStream(Stream);
end;
{ @end $749EF4 }

{ @routine $749F48 TXMainWallBlockCollection_LoadFromBinStream }
procedure TXMainWallBlockCollection.LoadFromBinStream(Stream: TStream);
var
  N, I: Integer;
begin
  Stream.Read(N, SizeOf(N));
  for I := 0 to N - 1 do
  begin
    AddMainWallBlock;
    GetMainWallBlock(I).LoadFromBinStream(Stream);
  end;
end;
{ @end $749F48 }

function TXMainWallBlockCollection.GetItemByBaseName(Name: AnsiString): TXMainWallBlockItem;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if GetMainWallBlock(I).FBaseName = Name then
    begin
      Result := GetMainWallBlock(I);
      Break;
    end;
end;

function TXMainWallBlockCollection.GetItemByBaseName(Occurrence: Integer; Name: AnsiString): TXMainWallBlockItem; // @identity GetItemByBaseNameOccurrence
var
  MatchCount, I: Integer;
begin
  Result := nil;
  MatchCount := 0;
  for I := 0 to Count - 1 do
    if GetMainWallBlock(I).FBaseName = Name then
    begin
      Inc(MatchCount);
      if MatchCount = Occurrence then
      begin
        Result := GetMainWallBlock(I);
        Break;
      end;
    end;
end;

{ @routine $749F94 TXCastleItem_Create }
constructor TXCastleItem.Create(Collection: TCollection);
begin
  inherited Create(Collection);
  FMainWallBlocks := TXMainWallBlockCollection.Create;
end;
{ @end $749F94 }

{ @routine $749FD8 TXCastleItem_Destroy }
destructor TXCastleItem.Destroy;
begin
  FMainWallBlocks.Destroy;
  inherited Destroy;
end;
{ @end $749FD8 }

{ @routine $74A008 TXCastleItem_GetMainWallBlock }
function TXCastleItem.GetMainWallBlock(Index: Integer): TXMainWallBlockItem;
begin
  if (Index >= 0) and (Index < FMainWallBlocks.Count) then Result := FMainWallBlocks.GetMainWallBlock(Index)
  else Result := nil;
end;
{ @end $74A008 }

procedure TXCastleItem.SetMainWallBlock(Index: Integer; Value: TXMainWallBlockItem);
begin
  FMainWallBlocks.SetMainWallBlock(Index, Value);
end;

{ @routine $74A030 TXCastleItem_GetMainWallBlockByName }
function TXCastleItem.GetMainWallBlockByName(Name: AnsiString): TXMainWallBlockItem;
begin
  Result := FMainWallBlocks.GetMainWallBlockByName(Name);
end;
{ @end $74A030 }

procedure TXCastleItem.SetMainWallBlockByName(Name: AnsiString; Value: TXMainWallBlockItem);
begin
  FMainWallBlocks.GetMainWallBlockByName(Name).Assign(Value);
end;

function TXCastleItem.GetMainWallBlockByCustomName(Name: AnsiString): TXMainWallBlockItem;
begin
  Result := FMainWallBlocks.GetMainWallBlockByCustomName(Name);
end;

procedure TXCastleItem.SetMainWallBlockByCustomName(Name: AnsiString; Value: TXMainWallBlockItem);
begin
  FMainWallBlocks.GetMainWallBlockByCustomName(Name).Assign(Value);
end;

{ @routine $74A080 TXCastleItem_Assign }
procedure TXCastleItem.Assign(Source: TPersistent);
begin
  if Source is TXCastleItem then
  begin
    FName := TXCastleItem(Source).FName;
    FCastleIndex := TXCastleItem(Source).FCastleIndex;
    FRaceName := TXCastleItem(Source).FRaceName;
    FPlayerName := TXCastleItem(Source).FPlayerName;
    FMainWallBlocks.Assign(TXCastleItem(Source).FMainWallBlocks);
  end;
end;
{ @end $74A080 }

{ @routine $74A0D0 TXCastleItem_CutAssign }
procedure TXCastleItem.CutAssign(Source: TPersistent);
begin
  if Source is TXCastleItem then
  begin
    FName := TXCastleItem(Source).FName;
    FRaceName := TXCastleItem(Source).FRaceName;
    FCastleIndex := TXCastleItem(Source).FCastleIndex;
  end;
end;
{ @end $74A0D0 }

{ @routine $74A10C TXCastleItem_SaveToBinStream }
procedure TXCastleItem.SaveToBinStream(Stream: TStream);
begin
  SaveStrStream(Stream, FName);
  SaveStrStream(Stream, FRaceName);
  SaveStrStream(Stream, FPlayerName);
  Stream.Write(FCastleIndex, SizeOf(FCastleIndex));
  FMainWallBlocks.SaveToBinStream(Stream);
end;
{ @end $74A10C }

{ @routine $74A150 TXCastleItem_LoadFromBinStream }
procedure TXCastleItem.LoadFromBinStream(Stream: TStream);
var
  I: Integer;
begin
  FName := LoadStrStream(Stream);
  FRaceName := LoadStrStream(Stream);
  FPlayerName := LoadStrStream(Stream);
  Stream.Read(FCastleIndex, SizeOf(FCastleIndex));
  FMainWallBlocks.LoadFromBinStream(Stream);
  for I := 0 to FMainWallBlocks.Count - 1 do FMainWallBlocks.GetMainWallBlock(I).FCastle := Self;
end;
{ @end $74A150 }

{ @routine $74A214 TXCastleItem_LastMainWallBlock }
function TXCastleItem.LastMainWallBlock: TXMainWallBlockItem;
begin
  Result := FMainWallBlocks.GetMainWallBlock(FMainWallBlocks.Count - 1);
end;
{ @end $74A214 }

{ @routine $74A230 TXCastleCollection_Create }
constructor TXCastleCollection.Create;
begin
  inherited Create(TXCastleItem);
end;
{ @end $74A230 }

{ @routine $74A26C TXCastleCollection_Destroy }
destructor TXCastleCollection.Destroy;
var
  I: Integer;
begin
  for I := Count - 1 downto 0 do Items[I].Destroy;
  inherited Destroy;
end;
{ @end $74A26C }

{ @routine $74A2B8 TXCastleCollection_GetCastle }
function TXCastleCollection.GetCastle(Index: Integer): TXCastleItem;
begin
  Result := nil;
  if (Index > -1) and (Index < Count) then Result := TXCastleItem(Items[Index]);
end;
{ @end $74A2B8 }

procedure TXCastleCollection.SetCastle(Index: Integer; Value: TXCastleItem);
begin
  if (Index > -1) and (Index < Count) and (Value <> nil) then Items[Index].Assign(Value);
end;

{ @routine $74A2E4 TXCastleCollection_GetCastleByName }
function TXCastleCollection.GetCastleByName(Name: AnsiString): TXCastleItem;
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    if GetCastle(I).FName = Name then
    begin
      Result := GetCastle(I);
      Exit;
    end;
  Result := nil;
end;
{ @end $74A2E4 }

procedure TXCastleCollection.SetCastleByName(Name: AnsiString; Value: TXCastleItem);
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    if GetCastle(I).FName = Name then
      GetCastle(I).Assign(Value);
end;

function TXCastleCollection.GetCastleByPlayerName(Name: AnsiString): TXCastleItem;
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

{ @routine $74A368 TXCastleCollection_Assign }
procedure TXCastleCollection.Assign(Source: TPersistent);
var
  I: Integer;
begin
  inherited Assign(Source);
  if Source is TXCastleCollection then
    for I := 0 to TXCastleCollection(Source).Count - 1 do
    begin
      if I = Count then AddCastle;
      Items[I].Assign(TXCastleCollection(Source).GetCastle(I));
    end;
end;
{ @end $74A368 }

{ @routine $74A3D0 TXCastleCollection_AddCastle }
function TXCastleCollection.AddCastle: TXCastleItem;
begin
  Result := TXCastleItem(inherited Add);
  Result.Name := 'Castle' + IntToStr(Count - 1);
end;
{ @end $74A3D0 }

function TXCastleCollection.AddCastle(Source: TXCastleItem): TXCastleItem; // @identity AddCastleCopy
begin
  Result := AddCastle;
  Result.Assign(Source);
end;

{ @routine $74A444 TXCastleCollection_GetMainWallBlockByName }
function TXCastleCollection.GetMainWallBlockByName(Name: AnsiString): TXMainWallBlockItem;
var
  I, J: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
  begin
    for J := 0 to GetCastle(I).FMainWallBlocks.Count - 1 do
      if GetCastle(I).FMainWallBlocks.GetMainWallBlock(J).FName = Name then
      begin
        Result := GetCastle(I).FMainWallBlocks.GetMainWallBlock(J);
        Exit;
      end;
  end;
end;
{ @end $74A444 }

{ @routine $74A508 TXCastleCollection_GetMainWallBlockByCustomName }
function TXCastleCollection.GetMainWallBlockByCustomName(Name: AnsiString): TXMainWallBlockItem;
var
  I, J: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    with GetCastle(I).MainWallBlocks do
      for J := 0 to Count - 1 do
        if GetMainWallBlock(J).GameObjectCustomName = Name then
        begin
          Result := GetMainWallBlock(J);
          Exit;
        end;
end;
{ @end $74A508 }

function TXCastleCollection.GetWallBlockByName(Name: AnsiString): TXWallBlockItem;
var
  I, J: Integer;
  Blocks: TXMainWallBlockCollection;
begin
  Result := nil;
  for I := 0 to Count - 1 do
  begin
    Blocks := GetCastle(I).FMainWallBlocks;
    for J := 0 to Blocks.Count - 1 do
      if Blocks.GetItemByName(Name) <> nil then
      begin
        Result := Blocks.GetItemByName(Name);
        Exit;
      end;
  end;
end;

{ @routine $74A5C0 TXCastleCollection_LoadFromFile }
procedure TXCastleCollection.LoadFromFile(FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileStreamExists(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
    try
      LoadFromStream(Stream);
    finally
      Stream.Free;
    end;
  end;
end;
{ @end $74A5C0 }

{ @routine $74A658 TXCastleCollection_LoadFromStream }
procedure TXCastleCollection.LoadFromStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Node, PropertyNode, Child: TOSWParserStruct;
  I, J, K: Integer;
  MainBlock: TXMainWallBlockItem;
  Castle: TXCastleItem;
  Item: TXWallBlockItem;
  Value, ParentPath, Part: AnsiString;
begin
  Parser := TOSWParserEx.Create;
  Parser.LoadFromStream(Stream);
  for I := 0 to Parser.GetCount - 1 do
  begin
    AddCastle;
    Castle := GetCastle(Count - 1);
    Castle.FCastleIndex := Count - 1;
    Node := Parser.GetSection(I);
    if Assigned(Node) then
    begin
      if Node.DoAsString(Value, 'name') then GetCastle(Count - 1).FName := Value;
      if Node.DoAsString(Value, 'RaceName') then GetCastle(Count - 1).FRaceName := Value;
      if Node.DoAsString(Value, 'MainWallBlocks') then
      begin
        Node := Node.GetChild('MainWallBlocks');
        for J := 0 to Node.GetCount - 1 do
        begin
          PropertyNode := Node.GetChildByIndex(J);
          if PropertyNode.DoAsString(Value, 'name') then
          begin
            GetCastle(Count - 1).FMainWallBlocks.AddMainWallBlock;
            with GetCastle(Count - 1).FMainWallBlocks do MainBlock := GetMainWallBlock(Count - 1);
            MainBlock.FName := Value;
            MainBlock.FCastle := GetCastle(Count - 1);
          end;
          if PropertyNode.DoAsString(Value, 'basename') then MainBlock.FBaseName := Value;
          if PropertyNode.DoAsString(Value, 'BlockType') then MainBlock.FBlockType := StrToBlockType(Value);
          if PropertyNode.DoAsString(Value, 'Size') then MainBlock.FSize := OSWUtils.StrToFloatDef(Value, 0);
          if PropertyNode.DoAsString(Value, 'Independent') then MainBlock.FIndependent := StrToBool(Value);
          if PropertyNode.DoAsString(Value, 'WallBlocks') then
          begin
            PropertyNode := PropertyNode.GetChild('WallBlocks');
            for K := 0 to PropertyNode.GetCount - 1 do
            begin
              Child := PropertyNode.GetChildByIndex(K);
              MainBlock.FChildren.AddWallBlock;
              with MainBlock.FChildren do Item := GetWallBlock(Count - 1);
              if Child.DoAsString(ParentPath, 'Parent') then
              begin
                Item := MainBlock;
                while Pos('.', ParentPath) > 0 do
                begin
                  Part := Copy(ParentPath, 1, Pos('.', ParentPath) - 1);
                  System.Delete(ParentPath, 1, Pos('.', ParentPath));
                  Item := Item.GetChildByName(Part);
                end;
                if ParentPath <> '' then Item := Item.GetChildByName(ParentPath);
                Item.FChildren.AddWallBlock;
                with Item.FChildren do Item := GetWallBlock(Count - 1);
              end;
              if Child.DoAsString(Value, 'name') then Item.FName := Value;
              if Child.DoAsString(Value, 'basename') then Item.FBaseName := Value;
              if Child.DoAsString(Value, 'OffsetX') then Item.FOffsetX := OSWUtils.StrToFloatDef(Value, 0);
              if Child.DoAsString(Value, 'OffsetY') then Item.FOffsetY := OSWUtils.StrToFloatDef(Value, 0);
              if Child.DoAsString(Value, 'OffsetZ') then Item.FOffsetZ := OSWUtils.StrToFloatDef(Value, 0);
            end;
          end;
        end;
      end;
    end;
  end;
  Parser.Free;
end;
{ @end $74A658 }

{ @routine $74ABB4 TXCastleCollection_LoadVariationsFromFile }
procedure TXCastleCollection.LoadVariationsFromFile(FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileStreamExists(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
    try
      LoadVariationsFromStream(Stream);
    finally
      Stream.Free;
    end;
  end;
end;
{ @end $74ABB4 }

{ @routine $74AC4C TXCastleCollection_LoadVariationsFromStream }
procedure TXCastleCollection.LoadVariationsFromStream(Stream: TStream);
var
  Variation, Root, Node, Entry: TOSWParserStruct;
  Parser: TOSWParserEx;
  Castle: TXCastleItem;
  I, J, K: Integer;
  Wall: TXMainWallBlockItem;
  L: Integer;
  Value: AnsiString;
begin
  Parser := TOSWParserEx.Create;
  Parser.LoadFromStream(Stream);
  for I := 0 to Parser.GetCount - 1 do
  begin
    Root := Parser.GetSection(I);
    if Assigned(Root) then
    begin
      if Root.DoAsString(Value, 'CastleName') then Castle := GetCastleByName(Value) else Castle := nil;
      if Root.DoAsString(Value, 'MainWallBlocks') and Assigned(Castle) then
      begin
        Root := Root.GetChild('MainWallBlocks');
        for J := 0 to Root.GetCount - 1 do
        begin
          Node := Root.GetChildByIndex(J);
          if Node.DoAsString(Value, 'name') then Wall := Castle.GetMainWallBlockByName(Value) else Wall := nil;
          if Node.DoAsString(Value, 'BlockVariations') and Assigned(Wall) then
          begin
            if Wall.FBlockVariations = nil then Wall.FBlockVariations := TXBlockVariationCollection.Create;
            Node := Node.GetChild('BlockVariations');
            for K := 0 to Node.GetCount - 1 do
            begin
              Variation := Node.GetChildByIndex(K);
              Wall.FBlockVariations.Add;
              if Variation.DoAsString(Value, 'name') then
                Wall.FBlockVariations.GetBlockVariation(Wall.FBlockVariations.Count - 1).FName := Value;
              for L := 0 to Variation.GetCount - 1 do
                if not SameText(Variation.GetChildByIndex(L).Name, 'name') then
                begin
                  Entry := Variation.GetChildByIndex(L);
                  Value := Entry.Value;
                  with Wall.FBlockVariations do
                    if Wall.FName = Value then GetBlockVariation(Count - 1).FIncludedWallBlocks.Add(Wall)
                    else GetBlockVariation(Count - 1).FIncludedWallBlocks.Add(Wall.FChildren.GetItemByName(Value));
                end;
            end;
            Wall.FCurrentVariation := Wall.FBlockVariations.GetBlockVariation(0);
            Wall.FVariationName := Wall.FBlockVariations.GetBlockVariation(0).FName;
          end;
        end;
      end;
    end;
  end;
  Parser.Destroy;
end;
{ @end $74AC4C }

{ @routine $74AF84 TXCastleCollection_SaveToBinStream }
procedure TXCastleCollection.SaveToBinStream(Stream: TStream);
var
  N, I: Integer;
begin
  if Assigned(Stream) then
  begin
    N := Count;
    Stream.Write(N, SizeOf(N));
    for I := 0 to Count - 1 do GetCastle(I).SaveToBinStream(Stream);
  end;
end;
{ @end $74AF84 }

{ @routine $74AFE0 TXCastleCollection_LoadFromBinStream }
procedure TXCastleCollection.LoadFromBinStream(Stream: TStream);
var
  N, I: Integer;
begin
  Stream.Read(N, SizeOf(N));
  for I := 0 to N - 1 do
  begin
    AddCastle;
    GetCastle(I).LoadFromBinStream(Stream);
  end;
end;
{ @end $74AFE0 }

{ @routine $74B02C TXCastleWall_Create }
constructor TXCastleWall.Create;
begin
  CellLength := 0.25;
  CellDepth := 0.25;
end;
{ @end $74B02C }

{ @routine $74B05C TXCastleWall_GetGridCols }
function TXCastleWall.GetGridCols: Integer;
begin
  Result := Length(Cells);
end;
{ @end $74B05C }

{ @routine $74B068 TXCastleWall_GetGridRows }
function TXCastleWall.GetGridRows: Integer;
begin
  if Length(Cells) > 0 then
    Result := Length(Cells[0])
  else
    Result := 0;
end;
{ @end $74B068 }

{ @routine $74B088 TXCastleWall_GetGridGameObject }
function TXCastleWall.GetGridGameObject(Column, Row: Integer): TXCastleWallCell;
begin
  if (Column >= 0) and (Row >= 0) and (Column < Length(Cells)) and
    (Row < Length(Cells[Column])) then
    Result := Cells[Column, Row]
  else
    Result := nil;
end;
{ @end $74B088 }

{ @routine $74B0C8 TXCastleWall_WorldToCol }
function TXCastleWall.WorldToCol(Position: TAffineVector): Integer;
var
  Axis, Projection: TAffineVector;
begin
  Axis := VectorDirection(Start, Finish);
  Projection := ProjectPointOnLine(Position, Start, Axis);
  if VectorDotProduct(VectorSubtract(Projection, Start), VectorSubtract(Projection, Finish)) > 0 then
  begin
    if VectorDotProduct(VectorSubtract(Projection, Start), Axis) < 0 then
      Result := 0
    else
      Result := GetGridCols - 1;
  end
  else
    Result := ClampValue(OSWGeometry.Trunc(VectorDistance(Projection, Start) / CellLength), 0, GetGridCols - 1);
end;
{ @end $74B0C8 }

{ @routine $74B1A8 TXCastleWall_Update }
procedure TXCastleWall.Update(Builder: TObject);
var
  ColumnIndex, RowIndex: Integer;
  Player: TXPlayer;
  GameObject: TXGameObject;
  Axis, Across, Offset, Up: TAffineVector;
  WallLength, WallDepth, UpComponent: Single;
begin
  if Builder <> nil then
  begin
    for ColumnIndex := 0 to TXWallConstructor(Builder).Castles.Count - 1 do
    begin
      Player := TXWallConstructor(Builder).CastlePlayer(ColumnIndex);
      GameObject := Player.GetGameObjectByCustomName(Block.GameObjectCustomName);
      if GameObject <> nil then
        Break;
    end;
    if GameObject <> nil then
    begin
      Up := AffineVectorMake(GameObject.GetAbsoluteUp);
      Offset := VectorSubtract(Start, Finish);
      Offset[1] := 0;
      UpComponent := VectorCrossProduct(Offset, Up)[1];
      if UpComponent < 0 then
      begin
        Offset := Start;
        Start := Finish;
        Finish := Offset;
      end;
    end;
  end;
  for ColumnIndex := GetGridCols - 1 downto 0 do
    for RowIndex := GetGridRows - 1 downto 0 do
      if (ColumnIndex < Length(Cells)) and (RowIndex < Length(Cells[ColumnIndex])) then
      begin
        Cells[ColumnIndex, RowIndex].Free;
        Cells[ColumnIndex, RowIndex] := nil;
      end;
  Axis := GetWallDirection;
  WallLength := VectorDistance(Start, Finish);
  Across := GetWallFace;
  WallDepth := CellDepth * 6;
  SetLength(Cells, OSWGeometry.Trunc(WallLength / CellLength), OSWGeometry.Trunc(WallDepth / CellDepth));
  for ColumnIndex := GetGridCols - 1 downto 0 do
    for RowIndex := GetGridRows - 1 downto 0 do
    begin
      Cells[ColumnIndex, RowIndex] := TXCastleWallCell.Create;
      Cells[ColumnIndex, RowIndex].Column := ColumnIndex;
      Cells[ColumnIndex, RowIndex].Row := RowIndex;
      Cells[ColumnIndex, RowIndex].Occupant := nil;
      Cells[ColumnIndex, RowIndex].Position := VectorAdd(Start, VectorSubtract(
        VectorScale(Axis, ColumnIndex * CellLength),
        VectorScale(Across, RowIndex * CellDepth - GetGridRows * CellDepth / 2)));
      Cells[ColumnIndex, RowIndex].Wall := Self;
    end;
end;
{ @end $74B1A8 }

{ @routine $74B468 TXCastleWall_MergeCells }
procedure TXCastleWall.MergeCells(StartWall, FinishWall: TXCastleWall);
var
  Column, Row, Width: Integer;
  Cell: TXCastleWallCell;
begin
  if StartWall <> nil then
    for Column := StartWall.GetGridCols - 1 downto 0 do
      for Row := StartWall.GetGridRows - 1 downto 0 do
      begin
        if (Column < Length(Cells)) and (Row < Length(Cells[Column])) then
          Cell := Cells[Column, Row]
        else Cell := nil;
        if (Cell <> nil) and (Cell.Occupant <> nil) and (TXGameObject(Cell.Occupant).FMoveData <> nil) then
        begin
          with TXGameObject(Cell.Occupant).FMoveData do
          FActiveWallCell := StartWall.GetGridGameObject(Column, Row);
          if StartWall.GetGridGameObject(Column, Row) <> nil then
            StartWall.GetGridGameObject(Column, Row).Occupant := Cell.Occupant;
        end;
      end;
  if FinishWall <> nil then
    for Column := 1 to FinishWall.GetGridCols do
      for Row := 1 to FinishWall.GetGridRows do
      begin
        Width := Length(Cells);
        if (Width - Column >= 0) and (Width - Column < Width) and
          (Length(Cells[Width - Column]) - Row >= 0) and
          (Length(Cells[Width - Column]) - Row < Length(Cells[Width - Column])) then
          Cell := Cells[Width - Column, Length(Cells[Width - Column]) - Row]
        else Cell := nil;
        if (Cell <> nil) and (Cell.Occupant <> nil) and (TXGameObject(Cell.Occupant).FMoveData <> nil) then
        begin
          with TXGameObject(Cell.Occupant).FMoveData do
          FActiveWallCell := FinishWall.GetGridGameObject(FinishWall.GetGridCols - Column, FinishWall.GetGridRows - Row);
          if FinishWall.GetGridGameObject(FinishWall.GetGridCols - Column, FinishWall.GetGridRows - Row) <> nil then
            FinishWall.GetGridGameObject(FinishWall.GetGridCols - Column, FinishWall.GetGridRows - Row).Occupant := Cell.Occupant;
        end;
      end;
end;
{ @end $74B468 }

{ @routine $74B6C0 TXCastleWall_Destroy }
destructor TXCastleWall.Destroy;
var
  Column, Row: Integer;
begin
  for Column := GetGridCols - 1 downto 0 do
    for Row := GetGridRows - 1 downto 0 do
      if (Column < Length(Cells)) and (Row < Length(Cells[Column])) then
        Cells[Column, Row].Free;
  Cells := nil;
  inherited Destroy;
end;
{ @end $74B6C0 }

{ @routine $74B74C TXCastleWall_GetWallDirection }
function TXCastleWall.GetWallDirection: TAffineVector;
begin
  Result := VectorDirection(Start, Finish);
end;
{ @end $74B74C }

{ @routine $74B764 TXCastleWall_GetWallFace }
function TXCastleWall.GetWallFace: TAffineVector;
begin
  Result := VectorCrossProduct(YVector, GetWallDirection);
end;
{ @end $74B764 }

{ @routine $74B78C TXCastleWallCell_SetGameObject }
procedure TXCastleWallCell.SetGameObject(Value: TXGameObject);
begin
  if Occupant <> nil then
    Wall.OccupiedCellCount := Wall.OccupiedCellCount - 1;
  Occupant := Value;
  if Occupant <> nil then
    Wall.OccupiedCellCount := Wall.OccupiedCellCount + 1;
end;
{ @end $74B78C }

{ @routine $74B7A8 TXCastleWallCell_Reset }
procedure TXCastleWallCell.Reset;
var
  Movement: TXTrackPoint;
begin
  if Occupant <> nil then
  begin
    Movement := TXGameObject(Occupant).FMoveData;
    if Self = Movement.FActiveWallCell then
      Movement.FActiveWallCell := nil;
    if Self = Movement.FWantWallCell then
      Movement.SetWantWallCell(nil);
    if Self = Movement.FTargetWallCell then
      Movement.FTargetWallCell := nil;
  end;
  SetGameObject(nil);
end;
{ @end $74B7A8 }

{ @routine $74B7F8 TXCastleWallCell_Destroy }
destructor TXCastleWallCell.Destroy;
begin
  Reset;
  inherited Destroy;
end;
{ @end $74B7F8 }

// @unit-initialization $74B854
// @unit-finalization $74B824
initialization
end.
