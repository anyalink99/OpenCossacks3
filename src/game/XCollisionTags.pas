unit XCollisionTags;

interface

uses Classes;

type
  TXTileCollisionTag = class;
  TXAngleCollisionTag = class;
  TXTileCollisionTag = class(TCollectionItem) // @size $14
  public
    FTileBlock: AnsiString; // @offset $0C
    FTag: Integer; // @offset $10
    constructor Create(Collection: TCollection); override; // @addr $5DD140 @slot $1C
    destructor Destroy; override; // @addr $5DD184
    procedure Assign(Source: TPersistent); override; // @addr $5DD1AC @slot $08
  published
    property TileBlock: AnsiString read FTileBlock write FTileBlock;
    property Tag: Integer read FTag write FTag;
  end;

  TXAngleCollisionTag = class(TCollectionItem) // @size $18
  public
    FStartAngle: Single; // @offset $0C
    FEndAngle: Single; // @offset $10
    FTag: Integer; // @offset $14
    constructor Create(Collection: TCollection); override; // @addr $5DD1DC @slot $1C
    destructor Destroy; override; // @addr $5DD220
    procedure Assign(Source: TPersistent); override; // @addr $5DD248 @slot $08
  published
    property StartAngle: Single read FStartAngle write FStartAngle;
    property EndAngle: Single read FEndAngle write FEndAngle;
    property Tag: Integer read FTag write FTag;
  end;

  TXTileCollisionTagCollection = class(TCollection) // @size $1C
  public
    FFileName: AnsiString; // @offset $18
    procedure LoadFromFile(const FileName: AnsiString); // @addr $5DD380
    constructor Create; // @addr $5DD278
    destructor Destroy; override; // @addr $5DD2BC
    function AddTileCollisionTag: TXTileCollisionTag; // @addr $5DD2E4
    procedure LoadFromStream(Stream: TStream); // @addr $5DD3EC
    function GetTagByTileBlock(Tile: AnsiString): Integer; // @addr $5DD2F0
    procedure Assign(Source: TPersistent); reintroduce; // @unbound
    procedure DeleteTileCollisionTag(Index: Word); // @unbound
    function GetTileCollisionTag(Index: Integer): TXTileCollisionTag; overload; // @unbound
    function GetTileCollisionTag(Tile: AnsiString): TXTileCollisionTag; overload; // @unbound
    function TagExists(Tag: Integer): Boolean; // @unbound
    procedure SaveToFile(const FileName: AnsiString); // @unbound
    procedure SaveToStream(Stream: TStream); // @unbound
  published
    property FileName: AnsiString read FFileName write FFileName;
  end;

  TXAngleCollisionTagCollection = class(TCollection) // @size $1C
  public
    FFileName: AnsiString; // @offset $18
    procedure LoadFromFile(const FileName: AnsiString); // @addr $5DD5FC
    constructor Create; // @addr $5DD490
    destructor Destroy; override; // @addr $5DD4D4
    function AddAngleCollisionTag: TXAngleCollisionTag; // @addr $5DD4FC
    procedure LoadFromStream(Stream: TStream); // @addr $5DD668
    procedure DeleteAngleCollisionTag(Index: Integer); // @addr $5DD508
    function GetAngleCollisionTag(Index: Integer): TXAngleCollisionTag; // @addr $5DD52C
    function TagExists(Tag: Integer): Boolean; // @addr $5DD554
    function GetTagByAngle(Angle: Single): Integer; // @addr $5DD594
    procedure SaveToFile(const FileName: AnsiString); // @addr $5DD730
    procedure SaveToStream(Stream: TStream); // @addr $5DD780
    procedure Assign(Source: TPersistent); reintroduce; // @unbound
  published
    property FileName: AnsiString read FFileName write FFileName;
  end;

implementation
uses SysUtils, OSWSerializer, OSWApplicationFileIO;

{ @routine $5DD140 TXTileCollisionTag_Create }
constructor TXTileCollisionTag.Create(Collection: TCollection);
begin
  inherited Create(Collection);
  FTileBlock := '';
  FTag := 0;
end;
{ @end $5DD140 }

{ @routine $5DD184 TXTileCollisionTag_Destroy }
destructor TXTileCollisionTag.Destroy;
begin
  inherited Destroy;
end;
{ @end $5DD184 }

{ @routine $5DD1AC TXTileCollisionTag_Assign }
procedure TXTileCollisionTag.Assign(Source: TPersistent);
begin
  if Source is TXTileCollisionTag then
  begin
    FTileBlock := TXTileCollisionTag(Source).FTileBlock;
    FTag := TXTileCollisionTag(Source).FTag;
  end;
end;
{ @end $5DD1AC }

{ @routine $5DD1DC TXAngleCollisionTag_Create }
constructor TXAngleCollisionTag.Create(Collection: TCollection);
begin
  inherited Create(Collection);
  FStartAngle := 0;
  FEndAngle := 0;
  FTag := 0;
end;
{ @end $5DD1DC }

{ @routine $5DD220 TXAngleCollisionTag_Destroy }
destructor TXAngleCollisionTag.Destroy;
begin
  inherited Destroy;
end;
{ @end $5DD220 }

{ @routine $5DD248 TXAngleCollisionTag_Assign }
procedure TXAngleCollisionTag.Assign(Source: TPersistent);
begin
  if Source is TXAngleCollisionTag then
  begin
    FStartAngle := TXAngleCollisionTag(Source).FStartAngle;
    FEndAngle := TXAngleCollisionTag(Source).FEndAngle;
    FTag := TXAngleCollisionTag(Source).FTag;
  end;
end;
{ @end $5DD248 }

{ @routine $5DD278 TXTileCollisionTagCollection_Create }
constructor TXTileCollisionTagCollection.Create;
begin
  inherited Create(TXTileCollisionTag);
  FFileName := '';
end;
{ @end $5DD278 }

{ @routine $5DD2BC TXTileCollisionTagCollection_Destroy }
destructor TXTileCollisionTagCollection.Destroy;
begin
  inherited Destroy;
end;
{ @end $5DD2BC }

procedure TXTileCollisionTagCollection.Assign(Source: TPersistent);
begin
  if Source is TXTileCollisionTagCollection then
  begin
    FileName := TXTileCollisionTagCollection(Source).FileName;
    inherited Assign(Source);
  end;
end;

{ @routine $5DD2E4 TXTileCollisionTagCollection_AddTileCollisionTag }
function TXTileCollisionTagCollection.AddTileCollisionTag: TXTileCollisionTag;
begin
  Result := TXTileCollisionTag(inherited Add);
end;
{ @end $5DD2E4 }

procedure TXTileCollisionTagCollection.DeleteTileCollisionTag(Index: Word);
begin
  if Index < Count then Delete(Index);
end;

function TXTileCollisionTagCollection.GetTileCollisionTag(Tile: AnsiString): TXTileCollisionTag;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if SameText(TXTileCollisionTag(Items[I]).TileBlock, Tile) then
    begin
      Result := TXTileCollisionTag(Items[I]);
      Break;
    end;
end;

function TXTileCollisionTagCollection.TagExists(Tag: Integer): Boolean;
var
  I: Integer;
begin
  Result := False;
  for I := 0 to Count - 1 do
    if TXTileCollisionTag(Items[I]).FTag = Tag then
    begin
      Result := True;
      Break;
    end;
end;

function TXTileCollisionTagCollection.GetTileCollisionTag(Index: Integer): TXTileCollisionTag;
begin
  if (Index >= 0) and (Index < Count) then Result := TXTileCollisionTag(Items[Index])
  else Result := nil;
end;

{ @routine $5DD2F0 TXTileCollisionTagCollection_GetTagByTileBlock }
function TXTileCollisionTagCollection.GetTagByTileBlock(Tile: AnsiString): Integer;
var
  I: Integer;
begin
  Result := 0;
  for I := 0 to Count - 1 do
    if SameText(TXTileCollisionTag(Items[I]).FTileBlock, Tile) then
    begin
      Result := TXTileCollisionTag(Items[I]).FTag;
      Break;
    end;
end;
{ @end $5DD2F0 }

{ @routine $5DD380 TXTileCollisionTagCollection_LoadFromFile }
procedure TXTileCollisionTagCollection.LoadFromFile(const FileName: AnsiString);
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
{ @end $5DD380 }

{ @routine $5DD3EC TXTileCollisionTagCollection_LoadFromStream }
procedure TXTileCollisionTagCollection.LoadFromStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
  Tag: TXTileCollisionTag;
  I: Integer;
begin
  Parser := TOSWParserEx.Create;
  Parser.LoadFromStream(Stream);
  for I := 0 to Parser.GetCount - 1 do
  begin
    Tag := AddTileCollisionTag;
    Node := Parser.GetSection(I);
    Node.DoAsString(Tag.FTileBlock, 'TileBlock');
    Node.DoAsInteger(Tag.FTag, 'Tag');
  end;
  Parser.Free;
end;
{ @end $5DD3EC }

procedure TXTileCollisionTagCollection.SaveToFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(FileName, fmCreate, False);
  try
    SaveToStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXTileCollisionTagCollection.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
  Tag: TXTileCollisionTag;
  I: Integer;
begin
  Parser := TOSWParserEx.Create;
  for I := 0 to Count - 1 do
  begin
    Tag := GetTileCollisionTag(I);
    Node := Parser.AddSection(nil, '', '', '');
    Node.DoAsString(Tag.FTileBlock, 'TileBlock');
    Node.DoAsInteger(Tag.FTag, 'Tag');
  end;
  Parser.SaveToStream(Stream);
  Parser.Free;
end;

{ @routine $5DD490 TXAngleCollisionTagCollection_Create }
constructor TXAngleCollisionTagCollection.Create;
begin
  inherited Create(TXAngleCollisionTag);
  FFileName := '';
end;
{ @end $5DD490 }

{ @routine $5DD4D4 TXAngleCollisionTagCollection_Destroy }
destructor TXAngleCollisionTagCollection.Destroy;
begin
  inherited Destroy;
end;
{ @end $5DD4D4 }

procedure TXAngleCollisionTagCollection.Assign(Source: TPersistent);
begin
  if Source is TXAngleCollisionTagCollection then
  begin
    FileName := TXAngleCollisionTagCollection(Source).FileName;
    inherited Assign(Source);
  end;
end;

{ @routine $5DD4FC TXAngleCollisionTagCollection_AddAngleCollisionTag }
function TXAngleCollisionTagCollection.AddAngleCollisionTag: TXAngleCollisionTag;
begin
  Result := TXAngleCollisionTag(inherited Add);
end;
{ @end $5DD4FC }

{ @routine $5DD508 TXAngleCollisionTagCollection_DeleteAngleCollisionTag }
procedure TXAngleCollisionTagCollection.DeleteAngleCollisionTag(Index: Integer);
begin
  if (Index >= 0) and (Index < Count) then Delete(Index);
end;
{ @end $5DD508 }

{ @routine $5DD52C TXAngleCollisionTagCollection_GetAngleCollisionTag }
function TXAngleCollisionTagCollection.GetAngleCollisionTag(Index: Integer): TXAngleCollisionTag;
begin
  if (Index >= 0) and (Index < Count) then Result := TXAngleCollisionTag(Items[Index])
  else Result := nil;
end;
{ @end $5DD52C }

{ @routine $5DD554 TXAngleCollisionTagCollection_TagExists }
function TXAngleCollisionTagCollection.TagExists(Tag: Integer): Boolean;
var
  I: Integer;
begin
  Result := False;
  for I := 0 to Count - 1 do
    if TXAngleCollisionTag(Items[I]).FTag = Tag then
    begin
      Result := True;
      Break;
    end;
end;
{ @end $5DD554 }

{ @routine $5DD594 TXAngleCollisionTagCollection_GetTagByAngle }
function TXAngleCollisionTagCollection.GetTagByAngle(Angle: Single): Integer;
var
  I: Integer;
begin
  Result := 0;
  for I := 0 to Count - 1 do
    if (TXAngleCollisionTag(Items[I]).FStartAngle <= Angle) and (TXAngleCollisionTag(Items[I]).FEndAngle >= Angle) then
    begin
      Result := TXAngleCollisionTag(Items[I]).FTag;
      Break;
    end;
end;
{ @end $5DD594 }

{ @routine $5DD5FC TXAngleCollisionTagCollection_LoadFromFile }
procedure TXAngleCollisionTagCollection.LoadFromFile(const FileName: AnsiString);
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
{ @end $5DD5FC }

{ @routine $5DD668 TXAngleCollisionTagCollection_LoadFromStream }
procedure TXAngleCollisionTagCollection.LoadFromStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
  Tag: TXAngleCollisionTag;
  I: Integer;
begin
  Parser := TOSWParserEx.Create;
  Parser.LoadFromStream(Stream);
  for I := 0 to Parser.GetCount - 1 do
  begin
    Tag := AddAngleCollisionTag;
    Node := Parser.GetSection(I);
    Node.DoAsSingle(Tag.FStartAngle, 'StartAngle');
    Node.DoAsSingle(Tag.FEndAngle, 'EndAngle');
    Node.DoAsInteger(Tag.FTag, 'Tag');
  end;
  Parser.Free;
end;
{ @end $5DD668 }

{ @routine $5DD730 TXAngleCollisionTagCollection_SaveToFile }
procedure TXAngleCollisionTagCollection.SaveToFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(FileName, fmCreate, False);
  try
    SaveToStream(Stream);
  finally
    Stream.Free;
  end;
end;
{ @end $5DD730 }

{ @routine $5DD780 TXAngleCollisionTagCollection_SaveToStream }
procedure TXAngleCollisionTagCollection.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
  Tag: TXAngleCollisionTag;
  I: Integer;
begin
  Parser := TOSWParserEx.Create;
  for I := 0 to Count - 1 do
  begin
    Tag := GetAngleCollisionTag(I);
    Node := Parser.AddSection(nil, '', '', '');
    Node.DoAsSingle(Tag.FStartAngle, 'StartAngle');
    Node.DoAsSingle(Tag.FEndAngle, 'EndAngle');
    Node.DoAsInteger(Tag.FTag, 'Tag');
  end;
  Parser.SaveToStream(Stream);
  Parser.Free;
end;
{ @end $5DD780 }

// @unit-initialization $5DD884
// @unit-finalization $5DD854
initialization
end.
