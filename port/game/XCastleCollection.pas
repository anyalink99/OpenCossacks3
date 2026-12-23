unit XCastleCollection;
{$I oc3.inc}

{ Castle presets of the wall constructor: block variations, wall blocks (with nested child blocks), main wall blocks,
  castles, and the cell grid of a built castle wall. Translated from this repository's decomp/ recovery and the
  disassembly of the game binary (unit range 0x749118..0x74B85C). Field offsets are the native 32-bit ones.
  The castle/wall-block stream format (Write*/Read* routines) is kept byte for byte: AnsiStrings through ValueReader,
  4-byte counts, 1-byte block type, 4-byte Single size. }

interface

uses Classes, OSWVectorTypes;

type
  TXBlockType = (btWall, btTower, btGates);

  TXWallBlockCollection = class;
  TXMainWallBlockItem = class;
  TXCastleItem = class;
  TXCastleWall = class;

  { VMT 0x7485F0, size 0x14 }
  TXBlockVariationItem = class(TCollectionItem)
  private
    FIncludedWallBlocks: TList;                  { 0C }
    FName: String;                               { 10 }
  public
    constructor Create(Collection: TCollection); override;
    destructor Destroy; override;
  published
    property IncludedWallBlocks: TList read FIncludedWallBlocks write FIncludedWallBlocks;
    property Name: String read FName write FName;
  end;

  { VMT 0x748708 }
  TXBlockVariationCollection = class(TCollection)
  public
    constructor Create; reintroduce;
    destructor Destroy; override;
    function Sub_007492C4(Index: Integer): TXBlockVariationItem;            { item or nil }
    function Sub_007492EC(const Value: AnsiString): TXBlockVariationItem;   { last item with this name }
  end;

  { VMT 0x7487D8, size 0x24 }
  TXWallBlockItem = class(TCollectionItem)
  private
    FName: String;                               { 0C }
    FBaseName: String;                           { 10 }
    FChildren: TXWallBlockCollection;            { 14 }
    FOffsetX: Single;                            { 18 }
    FOffsetY: Single;                            { 1C }
    FOffsetZ: Single;                            { 20 }
  public
    constructor Create(Collection: TCollection); override;
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
    function Sub_00749408(Index: Integer): TXWallBlockItem;                 { child or nil }
    function Sub_00749434(const Value: AnsiString): TXWallBlockItem;        { child by name }
    procedure Sub_007494C4(Stream: TStream);                                { write }
    procedure Sub_00749530(Stream: TStream);                                { read }
  published
    property Name: String read FName write FName;
    property BaseName: String read FBaseName write FBaseName;
    property Children: TXWallBlockCollection read FChildren;
    property OffsetX: Single read FOffsetX write FOffsetX;
    property OffsetY: Single read FOffsetY write FOffsetY;
    property OffsetZ: Single read FOffsetZ write FOffsetZ;
  end;

  { VMT 0x748970 }
  TXWallBlockCollection = class(TCollection)
  public
    constructor Sub_007495E4(AItemClass: TCollectionItemClass);
    constructor Create; reintroduce;
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
    function Sub_007496A4(Index: Integer): TXWallBlockItem;                 { item or nil }
    function Sub_007496D0(const Value: AnsiString): TXWallBlockItem;        { last item with this name }
    function Sub_007497B8(const Value: AnsiString): TXWallBlockItem;        { recursive find }
    function Sub_00749850: TCollectionItem;                                 { Add }
    procedure Sub_00749858(Stream: TStream);                                { write }
    procedure Sub_007498AC(Stream: TStream);                                { read }
  end;

  { VMT 0x748A38, size 0x6C }
  TXMainWallBlockItem = class(TXWallBlockItem)
  private
    FPreviousCustomName: String;                 { 24 }
    FNextCustomName: String;                     { 28 }
    FGameObjectCustomName: String;               { 2C }
    FBlockType: TXBlockType;                     { 30 }
    FSize: Single;                               { 34 }
    FIndependent: Boolean;                       { 38 }
    FCastle: TXCastleItem;                       { 3C }
    FPreviousBlock: TXMainWallBlockItem;         { 40 }
    FNextBlock: TXMainWallBlockItem;             { 44 }
    FBlockVariations: TXBlockVariationCollection; { 48 }
    FVariationName: String;                      { 4C }
    FCurrentVariation: TXBlockVariationItem;     { 50 }
  public
    FPosition: TAffineVector;                    { 54 NullVector at creation }
    FDirection: TAffineVector;                   { 60 XVector at creation }
    constructor Create(Collection: TCollection); override;
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
    procedure Sub_00749A58;                                                 { frees every child }
    procedure Sub_00749A88(Stream: TStream);                                { write }
    procedure Sub_00749B60(Stream: TStream);                                { read }
    function GetKindByte: Byte;
    { Names used by other ported units }
    property FObjectName: String read FGameObjectCustomName write FGameObjectCustomName;
    property FKind: Byte read GetKindByte;
    property Field_30: TXBlockType read FBlockType write FBlockType;
  published
    property PreviousCustomName: String read FPreviousCustomName write FPreviousCustomName;
    property NextCustomName: String read FNextCustomName write FNextCustomName;
    property GameObjectCustomName: String read FGameObjectCustomName write FGameObjectCustomName;
    property BlockType: TXBlockType read FBlockType write FBlockType;
    property Size: Single read FSize write FSize;
    property Independent: Boolean read FIndependent write FIndependent;
    property Castle: TXCastleItem read FCastle write FCastle;
    property PreviousBlock: TXMainWallBlockItem read FPreviousBlock write FPreviousBlock;
    property NextBlock: TXMainWallBlockItem read FNextBlock write FNextBlock;
    property BlockVariations: TXBlockVariationCollection read FBlockVariations write FBlockVariations;
    property VariationName: String read FVariationName write FVariationName;
    property CurrentVariation: TXBlockVariationItem read FCurrentVariation write FCurrentVariation;
  end;

  { VMT 0x748CF4 }
  TXMainWallBlockCollection = class(TXWallBlockCollection)
  public
    constructor Create; reintroduce;
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
    function Sub_00749CEC(Index: Integer): TXMainWallBlockItem;             { item or nil }
    function Sub_00749D14(const Value: AnsiString): TXMainWallBlockItem;    { by Name }
    function Sub_00749DA0(const Value: AnsiString): TXMainWallBlockItem;    { by BaseName }
    function Sub_00749E2C(const Value: AnsiString): TXMainWallBlockItem;    { by GameObjectCustomName }
    function Sub_00749EB8: TXMainWallBlockItem;                             { Add }
    function Sub_00749EC4(Source: TXMainWallBlockItem): TXMainWallBlockItem; { add a copy }
    procedure Sub_00749EF4(Stream: TStream);                                { write }
    procedure Sub_00749F48(Stream: TStream);                                { read }
  end;

  { VMT 0x748DC4, size 0x20 }
  TXCastleItem = class(TCollectionItem)
  public { f5: private in the native class; read by XDScriptPlayer }
    FName: String;                               { 0C }
    FRaceName: String;                           { 10 }
    Fplayername: String;                         { 14 }
    FCastleIndex: Integer;                       { 18 }
    FMainWallBlocks: TXMainWallBlockCollection;  { 1C }
  public
    constructor Create(Collection: TCollection); override;
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
    function Sub_0074A008(Index: Integer): TXMainWallBlockItem;             { block or nil }
    function Sub_0074A030(const Value: AnsiString): TXMainWallBlockItem;    { block by name }
    procedure Sub_0074A0D0(Source: TPersistent);                            { copy name, race, index }
    procedure Sub_0074A10C(Stream: TStream);                                { write }
    procedure Sub_0074A150(Stream: TStream);                                { read }
    function Sub_0074A214: TXMainWallBlockItem;                             { last block }
    property Field_1C: TXMainWallBlockCollection read FMainWallBlocks;
  published
    property Name: String read FName write FName;
    property RaceName: String read FRaceName write FRaceName;
    property playername: String read Fplayername write Fplayername;
    property CastleIndex: Integer read FCastleIndex write FCastleIndex;
    property MainWallBlocks: TXMainWallBlockCollection read FMainWallBlocks write FMainWallBlocks;
  end;

  { VMT 0x748F48 }
  TXCastleCollection = class(TCollection)
  public
    constructor Create; reintroduce;
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
    function Sub_0074A2B8(Index: Integer): TXCastleItem;                    { item or nil }
    function Sub_0074A2E4(const Value: AnsiString): TXCastleItem;           { first castle with this name }
    function Sub_0074A3D0: TXCastleItem;                                    { add 'Castle<N>' }
    function Sub_0074A444(const Value: AnsiString): TXMainWallBlockItem;    { block by name, all castles }
    function Sub_0074A508(const Value: AnsiString): TXMainWallBlockItem;    { block by game object name }
    procedure Sub_0074A5C0(const FileName: AnsiString);                     { load presets file }
    procedure Sub_0074A658(Stream: TStream);                                { parse presets }
    procedure Sub_0074ABB4(const FileName: AnsiString);                     { load variations file }
    procedure Sub_0074AC4C(Stream: TStream);                                { parse block variations }
    procedure Sub_0074AF84(Stream: TStream);                                { write }
    procedure Sub_0074AFE0(Stream: TStream);                                { read }
  end;

  { VMT 0x749008, size 0x20 }
  TXCastleWallCell = class(TObject)
  public
    FGameObject: TObject;                        { 04 the game object standing on the cell (TXGameObject) }
    FX: Integer;                                 { 08 column }
    FY: Integer;                                 { 0C row }
    FPosition: TAffineVector;                    { 10 }
    FWall: TXCastleWall;                         { 1C }
    destructor Destroy; override;
    procedure Sub_0074B78C(Value: TObject);                                 { set the game object, keep the wall count }
    procedure Sub_0074B7A8;                                                 { detach from the track point }
    property Field_04: TObject read FGameObject write FGameObject;
    property Field_10: TAffineVector read FPosition write FPosition;
    property Field_1C: TXCastleWall read FWall write FWall;
  end;

  { VMT 0x7490F4, size 0x30 }
  TXCastleWall = class(TObject)
  public
    FCellWidth: Single;                          { 04 }
    FCellHeight: Single;                         { 08 }
    FCells: array of array of TXCastleWallCell;  { 0C }
    FBlock: TXMainWallBlockItem;                 { 10 }
    FStart: TAffineVector;                       { 14 }
    FEnd: TAffineVector;                         { 20 }
    FOccupiedCount: Integer;                     { 2C }
    constructor Create;
    destructor Destroy; override;
    function Sub_0074B05C: Integer;                                         { column count }
    function Sub_0074B068: Integer;                                         { row count }
    function Sub_0074B088(X, Y: Integer): TXCastleWallCell;                 { cell or nil }
    function Sub_0074B0C8(const P: TAffineVector): Integer;                 { column of a point }
    procedure Sub_0074B1A8(AConstructor: TObject);                          { build the grid (TXWallConstructor) }
    procedure Sub_0074B468(A, B: TXCastleWall);                             { hand objects over to neighbours }
    function Sub_0074B74C: TAffineVector;                                   { direction start -> end }
    function Sub_0074B764: TAffineVector;                                   { side vector }
    property Field_04: Single read FCellWidth write FCellWidth;
    property Field_08: Single read FCellHeight write FCellHeight;
  end;

function Sub_00749118(const Value: AnsiString): TXBlockType;               { block type from text }

implementation

uses D7Compare, SysUtils, OSWGeometry, XMath, OSWSerializer, OSWUtils, OSWApplicationFileIO, ValueReader, OSWScene,
  XGameObject, XPlayer, XWallConstructor, XTrackPoint;

{ 0x749118: no match leaves the result undefined in the original (register garbage); here it is btWall. }
function Sub_00749118(const Value: AnsiString): TXBlockType;
begin
  Result := btWall; // PORT: undefined in the original when nothing matches
  if LowerCase(Value) = 'btwall' then Result := btWall;
  if LowerCase(Value) = 'bttower' then Result := btTower;
  if LowerCase(Value) = 'btgates' then Result := btGates;
end;

{ TXBlockVariationItem }

{ 0x7491E8 }
constructor TXBlockVariationItem.Create(Collection: TCollection);
begin
  inherited Create(Collection);
  FIncludedWallBlocks := TList.Create;
end;

{ 0x74922C }
destructor TXBlockVariationItem.Destroy;
begin
  if FIncludedWallBlocks <> nil then FIncludedWallBlocks.Destroy;
  inherited Destroy;
end;

{ TXBlockVariationCollection }

{ 0x749260 }
constructor TXBlockVariationCollection.Create;
begin
  inherited Create(TXBlockVariationItem);
end;

{ 0x74929C }
destructor TXBlockVariationCollection.Destroy;
begin
  inherited Destroy;
end;

{ 0x7492C4 }
function TXBlockVariationCollection.Sub_007492C4(Index: Integer): TXBlockVariationItem;
begin
  if (Index >= 0) and (Index < Count) then Result := TXBlockVariationItem(Items[Index]) else Result := nil;
end;

{ 0x7492EC }
function TXBlockVariationCollection.Sub_007492EC(const Value: AnsiString): TXBlockVariationItem;
var I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if Sub_007492C4(I).FName = Value then Result := Sub_007492C4(I);
end;

{ TXWallBlockItem }

{ 0x749374 }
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

{ 0x7493D8 }
destructor TXWallBlockItem.Destroy;
begin
  FChildren.Free;
  inherited Destroy;
end;

{ 0x749408 }
function TXWallBlockItem.Sub_00749408(Index: Integer): TXWallBlockItem;
begin
  if (Index > -1) and (Index < FChildren.Count) then Result := TXWallBlockItem(FChildren.Items[Index])
  else Result := nil;
end;

{ 0x749434 }
function TXWallBlockItem.Sub_00749434(const Value: AnsiString): TXWallBlockItem;
begin
  Result := FChildren.Sub_007496D0(Value);
end;

{ 0x749484 }
procedure TXWallBlockItem.Assign(Source: TPersistent);
begin
  if Source is TXWallBlockItem then
  begin
    FName := TXWallBlockItem(Source).FName;
    FBaseName := TXWallBlockItem(Source).FBaseName;
    FChildren.Assign(TXWallBlockItem(Source).FChildren);
  end;
end;

{ 0x7494C4 }
procedure TXWallBlockItem.Sub_007494C4(Stream: TStream);
var I, N: Integer;
begin
  Sub_00846A88(Stream, FName);
  Sub_00846A88(Stream, FBaseName);
  N := FChildren.Count;
  Stream.Write(N, 4);
  for I := 0 to FChildren.Count - 1 do
    FChildren.Sub_007496A4(I).Sub_007494C4(Stream);
end;

{ 0x749530 }
procedure TXWallBlockItem.Sub_00749530(Stream: TStream);
var I, N: Integer;
begin
  FName := Sub_00846A44(Stream);
  FBaseName := Sub_00846A44(Stream);
  Stream.Read(N, 4);
  for I := 0 to N - 1 do
  begin
    FChildren.Sub_00749850;
    FChildren.Sub_007496A4(I).Sub_00749530(Stream);
  end;
end;

{ TXWallBlockCollection }

{ 0x7495E4 }
constructor TXWallBlockCollection.Sub_007495E4(AItemClass: TCollectionItemClass);
begin
  inherited Create(AItemClass);
end;

{ 0x74961C }
constructor TXWallBlockCollection.Create;
begin
  Sub_007495E4(TXWallBlockItem);
end;

{ 0x749658 }
destructor TXWallBlockCollection.Destroy;
var I: Integer;
begin
  for I := Count - 1 downto 0 do
    Items[I].Destroy;
  inherited Destroy;
end;

{ 0x7496A4 }
function TXWallBlockCollection.Sub_007496A4(Index: Integer): TXWallBlockItem;
begin
  Result := nil;
  if (Index > -1) and (Index < Count) then Result := TXWallBlockItem(Items[Index]);
end;

{ 0x7496D0 }
function TXWallBlockCollection.Sub_007496D0(const Value: AnsiString): TXWallBlockItem;
var I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if Sub_007496A4(I).FName = Value then Result := Sub_007496A4(I);
end;

{ 0x749758: no inherited call; existing items are overwritten, missing ones added }
procedure TXWallBlockCollection.Assign(Source: TPersistent);
var I: Integer;
begin
  if Source is TXWallBlockCollection then
    for I := 0 to TXWallBlockCollection(Source).Count - 1 do
    begin
      if I = Count then Sub_00749850;
      Items[I].Assign(TXWallBlockCollection(Source).Sub_007496A4(I));
    end;
end;

{ 0x7497B8 }
function TXWallBlockCollection.Sub_007497B8(const Value: AnsiString): TXWallBlockItem;
var I: Integer;
begin
  Result := Sub_007496D0(Value);
  if Result = nil then
    for I := 0 to Count - 1 do
    begin
      if Result = nil then Result := Sub_007496A4(I).FChildren.Sub_007497B8(Value);
      if Result <> nil then Break;
    end;
end;

{ 0x749850 }
function TXWallBlockCollection.Sub_00749850: TCollectionItem;
begin
  Result := Add;
end;

{ 0x749858 }
procedure TXWallBlockCollection.Sub_00749858(Stream: TStream);
var I, N: Integer;
begin
  N := Count;
  Stream.Write(N, 4);
  for I := 0 to Count - 1 do
    Sub_007496A4(I).Sub_007494C4(Stream);
end;

{ 0x7498AC }
procedure TXWallBlockCollection.Sub_007498AC(Stream: TStream);
var I, N: Integer;
begin
  Clear;
  Stream.Read(N, 4);
  for I := 0 to N - 1 do
  begin
    Sub_00749850;
    Sub_007496A4(Count - 1).Sub_00749530(Stream);
  end;
end;

{ TXMainWallBlockItem }

{ 0x7498FC }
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

{ 0x749998: the neighbour links are cleared before they are tested (as in the original) }
destructor TXMainWallBlockItem.Destroy;
begin
  if FBlockVariations <> nil then FBlockVariations.Destroy;
  FNextBlock := nil;
  FPreviousBlock := nil;
  if FNextBlock <> nil then FNextBlock.FPreviousBlock := nil;
  if FPreviousBlock <> nil then FPreviousBlock.FNextBlock := nil;
  inherited Destroy;
end;

{ 0x7499F0: no inherited call; offsets and the game object name are not copied }
procedure TXMainWallBlockItem.Assign(Source: TPersistent);
var S: TXMainWallBlockItem;
begin
  if Source is TXMainWallBlockItem then
  begin
    S := TXMainWallBlockItem(Source);
    FName := S.FName;
    FVariationName := S.FVariationName;
    FBaseName := S.FBaseName;
    FBlockType := S.FBlockType;
    FSize := S.FSize;
    FIndependent := S.FIndependent;
    FChildren.Assign(S.FChildren);
    FCurrentVariation := S.FCurrentVariation;
    FCastle := S.FCastle;
  end;
end;

function TXMainWallBlockItem.GetKindByte: Byte;
begin
  Result := Ord(FBlockType);
end;

{ 0x749A58 }
procedure TXMainWallBlockItem.Sub_00749A58;
var I: Integer;
begin
  for I := FChildren.Count - 1 downto 0 do
    Sub_00749408(I).Destroy;
end;

{ 0x749A88 }
procedure TXMainWallBlockItem.Sub_00749A88(Stream: TStream);
var PreviousName, NextName: AnsiString;
begin
  if FPreviousBlock <> nil then PreviousName := FPreviousBlock.FGameObjectCustomName else PreviousName := '';
  if FNextBlock <> nil then NextName := FNextBlock.FGameObjectCustomName else NextName := '';
  Stream.Write(FBlockType, 1);
  Stream.Write(FSize, 4);
  Sub_00846A88(Stream, FVariationName);
  Sub_00846A88(Stream, FGameObjectCustomName);
  Sub_00846A88(Stream, PreviousName);
  Sub_00846A88(Stream, NextName);
  Sub_007494C4(Stream);
  FChildren.Sub_00749858(Stream);
end;

{ 0x749B60: the children are read twice in the stream, as written by 0x749A88 }
procedure TXMainWallBlockItem.Sub_00749B60(Stream: TStream);
begin
  Stream.Read(FBlockType, 1);
  Stream.Read(FSize, 4);
  FVariationName := Sub_00846A44(Stream);
  FGameObjectCustomName := Sub_00846A44(Stream);
  FPreviousCustomName := Sub_00846A44(Stream);
  FNextCustomName := Sub_00846A44(Stream);
  Sub_00749530(Stream);
  FChildren.Sub_007498AC(Stream);
end;

{ TXMainWallBlockCollection }

{ 0x749C2C }
constructor TXMainWallBlockCollection.Create;
begin
  Sub_007495E4(TXMainWallBlockItem);
end;

{ 0x749C68 }
destructor TXMainWallBlockCollection.Destroy;
begin
  inherited Destroy;
end;

{ 0x749C90 }
procedure TXMainWallBlockCollection.Assign(Source: TPersistent);
var I: Integer;
begin
  Clear;
  if Source is TXMainWallBlockCollection then
    for I := 0 to TXMainWallBlockCollection(Source).Count - 1 do
    begin
      Sub_00749EB8;
      Items[I].Assign(TXMainWallBlockCollection(Source).Sub_00749CEC(I));
    end;
end;

{ 0x749CEC }
function TXMainWallBlockCollection.Sub_00749CEC(Index: Integer): TXMainWallBlockItem;
begin
  if (Index >= 0) and (Index < Count) then Result := TXMainWallBlockItem(Items[Index]) else Result := nil;
end;

{ 0x749D14 }
function TXMainWallBlockCollection.Sub_00749D14(const Value: AnsiString): TXMainWallBlockItem;
var I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if Sub_00749CEC(I).FName = Value then
    begin
      Result := Sub_00749CEC(I);
      Break;
    end;
end;

{ 0x749DA0 }
function TXMainWallBlockCollection.Sub_00749DA0(const Value: AnsiString): TXMainWallBlockItem;
var I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if Sub_00749CEC(I).FBaseName = Value then
    begin
      Result := Sub_00749CEC(I);
      Break;
    end;
end;

{ 0x749E2C }
function TXMainWallBlockCollection.Sub_00749E2C(const Value: AnsiString): TXMainWallBlockItem;
var I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if Sub_00749CEC(I).FGameObjectCustomName = Value then
    begin
      Result := Sub_00749CEC(I);
      Break;
    end;
end;

{ 0x749EB8 }
function TXMainWallBlockCollection.Sub_00749EB8: TXMainWallBlockItem;
begin
  Result := TXMainWallBlockItem(Add);
end;

{ 0x749EC4 }
function TXMainWallBlockCollection.Sub_00749EC4(Source: TXMainWallBlockItem): TXMainWallBlockItem;
begin
  Result := Sub_00749EB8;
  Sub_00749CEC(Count - 1).Assign(Source);
end;

{ 0x749EF4 }
procedure TXMainWallBlockCollection.Sub_00749EF4(Stream: TStream);
var I, N: Integer;
begin
  N := Count;
  Stream.Write(N, 4);
  for I := 0 to Count - 1 do
    Sub_00749CEC(I).Sub_00749A88(Stream);
end;

{ 0x749F48 }
procedure TXMainWallBlockCollection.Sub_00749F48(Stream: TStream);
var I, N: Integer;
begin
  Stream.Read(N, 4);
  for I := 0 to N - 1 do
  begin
    Sub_00749EB8;
    Sub_00749CEC(I).Sub_00749B60(Stream);
  end;
end;

{ TXCastleItem }

{ 0x749F94 }
constructor TXCastleItem.Create(Collection: TCollection);
begin
  inherited Create(Collection);
  FMainWallBlocks := TXMainWallBlockCollection.Create;
end;

{ 0x749FD8 }
destructor TXCastleItem.Destroy;
begin
  FMainWallBlocks.Destroy;
  inherited Destroy;
end;

{ 0x74A008 }
function TXCastleItem.Sub_0074A008(Index: Integer): TXMainWallBlockItem;
begin
  if (Index >= 0) and (Index < FMainWallBlocks.Count) then Result := FMainWallBlocks.Sub_00749CEC(Index)
  else Result := nil;
end;

{ 0x74A030 }
function TXCastleItem.Sub_0074A030(const Value: AnsiString): TXMainWallBlockItem;
begin
  Result := FMainWallBlocks.Sub_00749D14(Value);
end;

{ 0x74A080 }
procedure TXCastleItem.Assign(Source: TPersistent);
var S: TXCastleItem;
begin
  if Source is TXCastleItem then
  begin
    S := TXCastleItem(Source);
    FName := S.FName;
    FCastleIndex := S.FCastleIndex;
    FRaceName := S.FRaceName;
    Fplayername := S.Fplayername;
    FMainWallBlocks.Assign(S.FMainWallBlocks);
  end;
end;

{ 0x74A0D0 }
procedure TXCastleItem.Sub_0074A0D0(Source: TPersistent);
begin
  if Source is TXCastleItem then
  begin
    FName := TXCastleItem(Source).FName;
    FRaceName := TXCastleItem(Source).FRaceName;
    FCastleIndex := TXCastleItem(Source).FCastleIndex;
  end;
end;

{ 0x74A10C }
procedure TXCastleItem.Sub_0074A10C(Stream: TStream);
begin
  Sub_00846A88(Stream, FName);
  Sub_00846A88(Stream, FRaceName);
  Sub_00846A88(Stream, Fplayername);
  Stream.Write(FCastleIndex, 4);
  FMainWallBlocks.Sub_00749EF4(Stream);
end;

{ 0x74A150 }
procedure TXCastleItem.Sub_0074A150(Stream: TStream);
var I: Integer;
begin
  FName := Sub_00846A44(Stream);
  FRaceName := Sub_00846A44(Stream);
  Fplayername := Sub_00846A44(Stream);
  Stream.Read(FCastleIndex, 4);
  FMainWallBlocks.Sub_00749F48(Stream);
  for I := 0 to FMainWallBlocks.Count - 1 do
    FMainWallBlocks.Sub_00749CEC(I).FCastle := Self;
end;

{ 0x74A214 }
function TXCastleItem.Sub_0074A214: TXMainWallBlockItem;
begin
  Result := FMainWallBlocks.Sub_00749CEC(FMainWallBlocks.Count - 1);
end;

{ TXCastleCollection }

{ 0x74A230 }
constructor TXCastleCollection.Create;
begin
  inherited Create(TXCastleItem);
end;

{ 0x74A26C }
destructor TXCastleCollection.Destroy;
var I: Integer;
begin
  for I := Count - 1 downto 0 do
    Items[I].Destroy;
  inherited Destroy;
end;

{ 0x74A2B8 }
function TXCastleCollection.Sub_0074A2B8(Index: Integer): TXCastleItem;
begin
  Result := nil;
  if (Index > -1) and (Index < Count) then Result := TXCastleItem(Items[Index]);
end;

{ 0x74A2E4 }
function TXCastleCollection.Sub_0074A2E4(const Value: AnsiString): TXCastleItem;
var I: Integer;
begin
  for I := 0 to Count - 1 do
    if Sub_0074A2B8(I).FName = Value then
    begin
      Result := Sub_0074A2B8(I);
      Exit;
    end;
  Result := nil;
end;

{ 0x74A368: TCollection.Assign first, then the items are assigned once more }
procedure TXCastleCollection.Assign(Source: TPersistent);
var I: Integer;
begin
  inherited Assign(Source);
  if Source is TXCastleCollection then
    for I := 0 to TXCastleCollection(Source).Count - 1 do
    begin
      if I = Count then Sub_0074A3D0;
      Items[I].Assign(TXCastleCollection(Source).Sub_0074A2B8(I));
    end;
end;

{ 0x74A3D0 }
function TXCastleCollection.Sub_0074A3D0: TXCastleItem;
begin
  Result := TXCastleItem(Add);
  Result.FName := 'Castle' + IntToStr(Count - 1);
end;

{ 0x74A444 }
function TXCastleCollection.Sub_0074A444(const Value: AnsiString): TXMainWallBlockItem;
var I, J: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    for J := 0 to Sub_0074A2B8(I).FMainWallBlocks.Count - 1 do
      if Sub_0074A2B8(I).FMainWallBlocks.Sub_00749CEC(J).FName = Value then
      begin
        Result := Sub_0074A2B8(I).FMainWallBlocks.Sub_00749CEC(J);
        Exit;
      end;
end;

{ 0x74A508 }
function TXCastleCollection.Sub_0074A508(const Value: AnsiString): TXMainWallBlockItem;
var I, J: Integer; Blocks: TXMainWallBlockCollection;
begin
  Result := nil;
  for I := 0 to Count - 1 do
  begin
    Blocks := Sub_0074A2B8(I).FMainWallBlocks;
    for J := 0 to Blocks.Count - 1 do
      if Blocks.Sub_00749CEC(J).FGameObjectCustomName = Value then
      begin
        Result := Blocks.Sub_00749CEC(J);
        Exit;
      end;
  end;
end;

{ 0x74A5C0 }
procedure TXCastleCollection.Sub_0074A5C0(const FileName: AnsiString);
var Stream: TStream;
begin
  if Sub_004C3618(FileName) then
  begin
    Stream := Sub_004C32FC(FileName, $20, False);
    try
      Sub_0074A658(Stream);
    finally
      Stream.Free;
    end;
  end;
end;

{ 0x74A658: castle presets (text/binary parser tree). Main keeps its value from the previous block when a block has
  no 'name' (as in the original). }
procedure TXCastleCollection.Sub_0074A658(Stream: TStream);
var
  Parser: TOSWParserEx;
  Node, BlockNode, ChildNode: TOSWParserStruct;
  I, J, K: Integer;
  Main: TXMainWallBlockItem;
  Child: TXWallBlockItem;
  Value, ParentPath, Part: AnsiString;
  Blocks: TXMainWallBlockCollection;
  Children: TXWallBlockCollection;
begin
  Main := nil;
  Parser := TOSWParserEx.Create;
  Parser.Sub_0089917C(Stream);
  for I := 0 to Parser.Sub_0089909C - 1 do
  begin
    Sub_0074A3D0;
    Sub_0074A2B8(Count - 1).FCastleIndex := Count - 1;
    Node := Parser.Sub_008990A4(I);
    if Node = nil then Continue;
    if Node.Sub_00895F6C(Value, 'name') then Sub_0074A2B8(Count - 1).FName := Value;
    if Node.Sub_00895F6C(Value, 'RaceName') then Sub_0074A2B8(Count - 1).FRaceName := Value;
    if not Node.Sub_00895F6C(Value, 'MainWallBlocks') then Continue;
    Node := Node.Sub_008959F8('MainWallBlocks');
    for J := 0 to Node.Sub_008959B0 - 1 do
    begin
      BlockNode := Node.Sub_00895D5C(J);
      if BlockNode.Sub_00895F6C(Value, 'name') then
      begin
        Sub_0074A2B8(Count - 1).FMainWallBlocks.Sub_00749EB8;
        Blocks := Sub_0074A2B8(Count - 1).FMainWallBlocks;
        Main := Blocks.Sub_00749CEC(Blocks.Count - 1);
        Main.FName := Value;
        Main.FCastle := Sub_0074A2B8(Count - 1);
      end;
      if BlockNode.Sub_00895F6C(Value, 'basename') then Main.FBaseName := Value;
      if BlockNode.Sub_00895F6C(Value, 'BlockType') then Main.FBlockType := Sub_00749118(Value);
      if BlockNode.Sub_00895F6C(Value, 'Size') then Main.FSize := Sub_0089A5D4(Value, 0);
      if BlockNode.Sub_00895F6C(Value, 'Independent') then Main.FIndependent := StrToBool(Value);
      if not BlockNode.Sub_00895F6C(Value, 'WallBlocks') then Continue;
      BlockNode := BlockNode.Sub_008959F8('WallBlocks');
      for K := 0 to BlockNode.Sub_008959B0 - 1 do
      begin
        ChildNode := BlockNode.Sub_00895D5C(K);
        Main.FChildren.Sub_00749850;
        Children := Main.FChildren;
        Child := Children.Sub_007496A4(Children.Count - 1);
        if ChildNode.Sub_00895F6C(ParentPath, 'Parent') then
        begin
          Child := Main;
          while Pos('.', ParentPath) > 0 do
          begin
            Part := Copy(ParentPath, 1, Pos('.', ParentPath) - 1);
            System.Delete(ParentPath, 1, Pos('.', ParentPath));
            Child := Child.Sub_00749434(Part);
          end;
          if ParentPath <> '' then Child := Child.Sub_00749434(ParentPath);
          Child.FChildren.Sub_00749850;
          Children := Child.FChildren;
          Child := Children.Sub_007496A4(Children.Count - 1);
        end;
        if ChildNode.Sub_00895F6C(Value, 'name') then Child.FName := Value;
        if ChildNode.Sub_00895F6C(Value, 'basename') then Child.FBaseName := Value;
        if ChildNode.Sub_00895F6C(Value, 'OffsetX') then Child.FOffsetX := Sub_0089A5D4(Value, 0);
        if ChildNode.Sub_00895F6C(Value, 'OffsetY') then Child.FOffsetY := Sub_0089A5D4(Value, 0);
        if ChildNode.Sub_00895F6C(Value, 'OffsetZ') then Child.FOffsetZ := Sub_0089A5D4(Value, 0);
      end;
    end;
  end;
  Parser.Free;
end;

{ 0x74ABB4 }
procedure TXCastleCollection.Sub_0074ABB4(const FileName: AnsiString);
var Stream: TStream;
begin
  if Sub_004C3618(FileName) then
  begin
    Stream := Sub_004C32FC(FileName, $20, False);
    try
      Sub_0074AC4C(Stream);
    finally
      Stream.Free;
    end;
  end;
end;

{ 0x74AC4C: block variations; each entry names the main block itself or one of its (nested) child blocks }
procedure TXCastleCollection.Sub_0074AC4C(Stream: TStream);
var
  Parser: TOSWParserEx;
  Node, BlockNode, VariationNode, EntryNode: TOSWParserStruct;
  Castle: TXCastleItem;
  Block: TXMainWallBlockItem;
  Variations: TXBlockVariationCollection;
  I, J, K, L: Integer;
  Value: AnsiString;
begin
  Parser := TOSWParserEx.Create;
  Parser.Sub_0089917C(Stream);
  for I := 0 to Parser.Sub_0089909C - 1 do
  begin
    Node := Parser.Sub_008990A4(I);
    if Node = nil then Continue;
    if Node.Sub_00895F6C(Value, 'CastleName') then Castle := Sub_0074A2E4(Value) else Castle := nil;
    if not Node.Sub_00895F6C(Value, 'MainWallBlocks') then Continue;
    if Castle = nil then Continue;
    Node := Node.Sub_008959F8('MainWallBlocks');
    for J := 0 to Node.Sub_008959B0 - 1 do
    begin
      BlockNode := Node.Sub_00895D5C(J);
      if BlockNode.Sub_00895F6C(Value, 'name') then Block := Castle.Sub_0074A030(Value) else Block := nil;
      if not BlockNode.Sub_00895F6C(Value, 'BlockVariations') then Continue;
      if Block = nil then Continue;
      if Block.FBlockVariations = nil then Block.FBlockVariations := TXBlockVariationCollection.Create;
      BlockNode := BlockNode.Sub_008959F8('BlockVariations');
      for K := 0 to BlockNode.Sub_008959B0 - 1 do
      begin
        VariationNode := BlockNode.Sub_00895D5C(K);
        Block.FBlockVariations.Add;
        if VariationNode.Sub_00895F6C(Value, 'name') then
        begin
          Variations := Block.FBlockVariations;
          Variations.Sub_007492C4(Variations.Count - 1).FName := Value;
        end;
        for L := 0 to VariationNode.Sub_008959B0 - 1 do
          if not SameText(VariationNode.Sub_00895D5C(L).FName, 'name') then
          begin
            EntryNode := VariationNode.Sub_00895D5C(L);
            Value := EntryNode.FValue;
            Variations := Block.FBlockVariations;
            if Block.FName = Value then
              Variations.Sub_007492C4(Variations.Count - 1).FIncludedWallBlocks.Add(Block)
            else
              Variations.Sub_007492C4(Variations.Count - 1).FIncludedWallBlocks.Add(
                Block.FChildren.Sub_007497B8(Value));
          end;
      end;
      Block.FCurrentVariation := Block.FBlockVariations.Sub_007492C4(0);
      Block.FVariationName := Block.FBlockVariations.Sub_007492C4(0).FName;
    end;
  end;
  Parser.Destroy;
end;

{ 0x74AF84 }
procedure TXCastleCollection.Sub_0074AF84(Stream: TStream);
var I, N: Integer;
begin
  if Stream <> nil then
  begin
    N := Count;
    Stream.Write(N, 4);
    for I := 0 to Count - 1 do
      Sub_0074A2B8(I).Sub_0074A10C(Stream);
  end;
end;

{ 0x74AFE0 }
procedure TXCastleCollection.Sub_0074AFE0(Stream: TStream);
var I, N: Integer;
begin
  Stream.Read(N, 4);
  for I := 0 to N - 1 do
  begin
    Sub_0074A3D0;
    Sub_0074A2B8(I).Sub_0074A150(Stream);
  end;
end;

{ TXCastleWall }

{ 0x74B02C }
constructor TXCastleWall.Create;
begin
  FCellWidth := 0.25;
  FCellHeight := 0.25;
end;

{ 0x74B05C }
function TXCastleWall.Sub_0074B05C: Integer;
begin
  Result := Length(FCells);
end;

{ 0x74B068 }
function TXCastleWall.Sub_0074B068: Integer;
begin
  if Length(FCells) > 0 then Result := Length(FCells[0]) else Result := 0;
end;

{ 0x74B088 }
function TXCastleWall.Sub_0074B088(X, Y: Integer): TXCastleWallCell;
begin
  if (X >= 0) and (Y >= 0) and (X < Length(FCells)) and (Y < Length(FCells[X])) then Result := FCells[X][Y]
  else Result := nil;
end;

{ 0x74B0C8 }
function TXCastleWall.Sub_0074B0C8(const P: TAffineVector): Integer;
var C, D, T1, T2: TAffineVector;
begin
  C := Sub_00510528(FStart, FEnd);
  Sub_0050E688(P, FStart, C, D);
  T1 := Sub_004A2504(D, FEnd);
  T2 := Sub_004A2504(D, FStart);
  if Sub_004A29D0(T2, T1) > 0 then
  begin
    T1 := Sub_004A2504(D, FStart);
    if NotTrue(Sub_004A29D0(T1, C) >= 0) then Result := 0  { 74B15C }
    else Result := Sub_0074B05C - 1;
  end
  else
    Result := Sub_004A6E54(Sub_004A698C(Sub_004A3910(D, FStart) / FCellWidth), 0, Sub_0074B05C - 1);
end;

{ 0x74B1A8: start and end are swapped when the castle's game object lies on the other side; then the grid is
  rebuilt (columns along the wall, 6 cell heights across it) }
procedure TXCastleWall.Sub_0074B1A8(AConstructor: TObject);
var
  I, J: Integer;
  Obj: TObject;
  Cell: TXCastleWallCell;
  ObjectPos, Tmp, R, Dir, Side, A, B, C: TAffineVector;
  Len, W: Single;
begin
  if AConstructor <> nil then
  begin
    Obj := nil; // PORT: undefined in the original when there are no castles
    for I := 0 to TXWallConstructor(AConstructor).FCastles.Count - 1 do
    begin
      Obj := TXWallConstructor(AConstructor).Sub_00745528(I).Sub_0078E3F4(FBlock.FGameObjectCustomName);
      if Obj <> nil then Break;
    end;
    if Obj <> nil then
    begin
      Sub_004A215C(TXGameObject(Obj).Sub_004CA3B8, ObjectPos);
      Tmp := Sub_004A2504(FStart, FEnd);
      Tmp[1] := 0;
      Sub_004A2A60(Tmp, ObjectPos, R);
      if NotTrue(R[1] >= 0) then  { 74B24D }
      begin
        Tmp := FStart;
        FStart := FEnd;
        FEnd := Tmp;
      end;
    end;
  end;
  for I := Sub_0074B05C - 1 downto 0 do
    for J := Sub_0074B068 - 1 downto 0 do
      if (I < Length(FCells)) and (J < Length(FCells[I])) then
      begin
        FCells[I][J].Free;
        FCells[I][J] := nil;
      end;
  Dir := Sub_0074B74C;
  Len := Sub_004A3910(FStart, FEnd);
  Side := Sub_0074B764;
  W := FCellHeight * 6;
  J := Sub_004A698C(W / FCellHeight);
  I := Sub_004A698C(Len / FCellWidth);
  SetLength(FCells, I, J);
  for I := Sub_0074B05C - 1 downto 0 do
    for J := Sub_0074B068 - 1 downto 0 do
    begin
      Cell := TXCastleWallCell.Create;
      FCells[I][J] := Cell;
      Cell.FX := I;
      Cell.FY := J;
      Cell.FGameObject := nil;
      A := Sub_004A368C(Side, J * FCellHeight - Sub_0074B068 * FCellHeight / 2);
      B := Sub_004A368C(Dir, I * FCellWidth);
      C := Sub_004A2504(B, A);
      Cell := FCells[I][J];
      Cell.FPosition := Sub_004A2338(FStart, C);
      Cell.FWall := Self;
    end;
end;

{ 0x74B468: the objects on this wall's first cells go to A (same indices), those on its last cells to B (mirrored
  indices); the track point of each object gets the new cell. The cell's object is written directly (no counter). }
procedure TXCastleWall.Sub_0074B468(A, B: TXCastleWall);
var
  I, J, L, L2: Integer;
  C: TXCastleWallCell;
  TP: TXTrackPoint;
begin
  if A <> nil then
    for I := A.Sub_0074B05C - 1 downto 0 do
      for J := A.Sub_0074B068 - 1 downto 0 do
      begin
        if (I < Length(FCells)) and (J < Length(FCells[I])) then C := FCells[I][J] else C := nil;
        if (C <> nil) and (C.FGameObject <> nil) and (TXGameObject(C.FGameObject).FField0495 <> nil) then
        begin
          TP := TXTrackPoint(TXGameObject(C.FGameObject).FField0495);
          TP.F15C := A.Sub_0074B088(I, J);
          if A.Sub_0074B088(I, J) <> nil then A.Sub_0074B088(I, J).FGameObject := C.FGameObject;
        end;
      end;
  if B <> nil then
    for I := 1 to B.Sub_0074B05C do
      for J := 1 to B.Sub_0074B068 do
      begin
        L := Length(FCells);
        C := nil;
        if (L - I >= 0) and (L > L - I) then
        begin
          L2 := Length(FCells[L - I]);
          if (L2 - J >= 0) and (L2 - J < L2) then C := FCells[L - I][L2 - J];
        end;
        if (C <> nil) and (C.FGameObject <> nil) and (TXGameObject(C.FGameObject).FField0495 <> nil) then
        begin
          TP := TXTrackPoint(TXGameObject(C.FGameObject).FField0495);
          TP.F15C := B.Sub_0074B088(B.Sub_0074B05C - I, B.Sub_0074B068 - J);
          if B.Sub_0074B088(B.Sub_0074B05C - I, B.Sub_0074B068 - J) <> nil then
            B.Sub_0074B088(B.Sub_0074B05C - I, B.Sub_0074B068 - J).FGameObject := C.FGameObject;
        end;
      end;
end;

{ 0x74B6C0 }
destructor TXCastleWall.Destroy;
var I, J: Integer;
begin
  for I := Sub_0074B05C - 1 downto 0 do
    for J := Sub_0074B068 - 1 downto 0 do
      if (I < Length(FCells)) and (J < Length(FCells[I])) then
        FCells[I][J].Free;
  FCells := nil;
  inherited Destroy;
end;

{ 0x74B74C }
function TXCastleWall.Sub_0074B74C: TAffineVector;
begin
  Result := Sub_00510528(FStart, FEnd);
end;

{ 0x74B764 }
function TXCastleWall.Sub_0074B764: TAffineVector;
var V: TAffineVector;
begin
  V := Sub_0074B74C;
  Sub_004A2A60(YVector, V, Result);
end;

{ TXCastleWallCell }

{ 0x74B78C }
procedure TXCastleWallCell.Sub_0074B78C(Value: TObject);
begin
  if FGameObject <> nil then Dec(FWall.FOccupiedCount);
  FGameObject := Value;
  if FGameObject <> nil then Inc(FWall.FOccupiedCount);
end;

{ 0x74B7A8 }
procedure TXCastleWallCell.Sub_0074B7A8;
var TP: TXTrackPoint;
begin
  if FGameObject <> nil then
  begin
    TP := TXTrackPoint(TXGameObject(FGameObject).FField0495);
    if TObject(TP.F15C) = Self then TP.F15C := nil;
    if TObject(TP.F160) = Self then TP.Sub_007D6E70(nil);
    if TObject(TP.F164) = Self then TP.F164 := nil;
  end;
  Sub_0074B78C(nil);
end;

{ 0x74B7F8 }
destructor TXCastleWallCell.Destroy;
begin
  Sub_0074B7A8;
  inherited Destroy;
end;

end.
