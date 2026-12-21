unit XCollisionTags;
{$I oc3.inc}

{ Port of the native unit XCollisionTags (0x005DD140..0x005DD88B): the tile collision tags (tile block name ->
  tag) and the angle collision tags (angle range -> tag) of the resource, loaded from parser files and (angle tags)
  saved back as text. Translated from this repository's decomp/ recovery and the disassembly of the game binary.
  Field offsets are the Delphi 7 ones of the original (TCollectionItem fields from $0C, TCollection fields from $18). }

interface

uses
  Classes, SysUtils, OSWSerializer, OSWApplicationFileIO;

type
  { native class 0x5DCD0C }
  TXTileCollisionTag = class(TCollectionItem)
  public
    FTileBlock: AnsiString;                    { 0C }
    FTag: Integer;                             { 10 }
    constructor Create(ACollection: TCollection); override;      { 0x005DD140 }
    destructor Destroy; override;                                 { 0x005DD184 }
    procedure Assign(Source: TPersistent); override;              { 0x005DD1AC }
  published
    property TileBlock: AnsiString read FTileBlock write FTileBlock;
    property Tag: Integer read FTag write FTag;
  end;

  { native class 0x5DCE18 }
  TXAngleCollisionTag = class(TCollectionItem)
  public
    FStartAngle: Single;                       { 0C }
    FEndAngle: Single;                         { 10 }
    FTag: Integer;                             { 14 }
    constructor Create(ACollection: TCollection); override;      { 0x005DD1DC }
    destructor Destroy; override;                                 { 0x005DD220 }
    procedure Assign(Source: TPersistent); override;              { 0x005DD248 }
  published
    property StartAngle: Single read FStartAngle write FStartAngle;
    property EndAngle: Single read FEndAngle write FEndAngle;
    property Tag: Integer read FTag write FTag;
  end;

  TXTileCollisionTagCollection = class(TCollection)
  public
    FFileName: AnsiString;                     { 18 }
    constructor Create;                                           { 0x005DD278 }
    destructor Destroy; override;                                 { 0x005DD2BC }
    function Sub_005DD2E4: TXTileCollisionTag;                    { Add }
    function Sub_005DD2F0(const Name: AnsiString): Integer;       { tag of a tile block name (0 if none) }
    procedure Sub_005DD380(const FileName: AnsiString);           { load from file }
    procedure Sub_005DD3EC(Stream: TStream);                      { load from stream }
  published
    property FileName: AnsiString read FFileName write FFileName;
  end;

  TXAngleCollisionTagCollection = class(TCollection)
  public
    FFileName: AnsiString;                     { 18 }
    constructor Create;                                           { 0x005DD490 }
    destructor Destroy; override;                                 { 0x005DD4D4 }
    function Sub_005DD4FC: TXAngleCollisionTag;                   { Add }
    procedure Sub_005DD508(Index: Integer);                       { Delete (range checked) }
    function Sub_005DD52C(Index: Integer): TXAngleCollisionTag;   { item or nil }
    function Sub_005DD554(Tag: Integer): Boolean;                 { tag present }
    function Sub_005DD594(Angle: Single): Integer;                { tag of an angle (0 if none) }
    procedure Sub_005DD5FC(const FileName: AnsiString);           { load from file }
    procedure Sub_005DD668(Stream: TStream);                      { load from stream }
    procedure Sub_005DD730(const FileName: AnsiString);           { save to file }
    procedure Sub_005DD780(Stream: TStream);                      { save to stream }
  published
    property FileName: AnsiString read FFileName write FFileName;
  end;

implementation

{ TXTileCollisionTag }

constructor TXTileCollisionTag.Create(ACollection: TCollection);
begin
  inherited Create(ACollection);
  FTileBlock := '';
  FTag := 0;
end;

destructor TXTileCollisionTag.Destroy;
begin
  inherited Destroy;
end;

procedure TXTileCollisionTag.Assign(Source: TPersistent);
begin
  if Source is TXTileCollisionTag then
  begin
    FTileBlock := TXTileCollisionTag(Source).FTileBlock;
    FTag := TXTileCollisionTag(Source).FTag;
  end;
end;

{ TXAngleCollisionTag }

constructor TXAngleCollisionTag.Create(ACollection: TCollection);
begin
  inherited Create(ACollection);
  FStartAngle := 0;
  FEndAngle := 0;
  FTag := 0;
end;

destructor TXAngleCollisionTag.Destroy;
begin
  inherited Destroy;
end;

procedure TXAngleCollisionTag.Assign(Source: TPersistent);
begin
  if Source is TXAngleCollisionTag then
  begin
    FStartAngle := TXAngleCollisionTag(Source).FStartAngle;
    FEndAngle := TXAngleCollisionTag(Source).FEndAngle;
    FTag := TXAngleCollisionTag(Source).FTag;
  end;
end;

{ TXTileCollisionTagCollection }

constructor TXTileCollisionTagCollection.Create;
begin
  inherited Create(TXTileCollisionTag);
  FFileName := '';
end;

destructor TXTileCollisionTagCollection.Destroy;
begin
  inherited Destroy;
end;

function TXTileCollisionTagCollection.Sub_005DD2E4: TXTileCollisionTag;
begin
  Result := TXTileCollisionTag(Add);
end;

function TXTileCollisionTagCollection.Sub_005DD2F0(const Name: AnsiString): Integer;
var
  I: Integer;
begin
  Result := 0;
  for I := 0 to Count - 1 do
    if SameText(TXTileCollisionTag(Items[I]).FTileBlock, Name) then
    begin
      Result := TXTileCollisionTag(Items[I]).FTag;
      Break;
    end;
end;

procedure TXTileCollisionTagCollection.Sub_005DD380(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if Sub_004C3618(FileName) then
  begin
    Stream := Sub_004C32FC(FileName, $20, False);
    try
      Sub_005DD3EC(Stream);
      FFileName := FileName;
    finally
      Stream.Free;
    end;
  end;
end;

procedure TXTileCollisionTagCollection.Sub_005DD3EC(Stream: TStream);
var
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
  Tag: TXTileCollisionTag;
  I, N: Integer;
begin
  Parser := TOSWParserEx.Create;
  Parser.Sub_0089917C(Stream);
  N := Parser.Sub_0089909C;
  for I := 0 to N - 1 do
  begin
    Tag := Sub_005DD2E4;
    Node := Parser.Sub_008990A4(I);
    Node.Sub_00895F6C(Tag.FTileBlock, 'TileBlock');
    Node.Sub_00895E58(Tag.FTag, 'Tag');
  end;
  Parser.Free;
end;

{ TXAngleCollisionTagCollection }

constructor TXAngleCollisionTagCollection.Create;
begin
  inherited Create(TXAngleCollisionTag);
  FFileName := '';
end;

destructor TXAngleCollisionTagCollection.Destroy;
begin
  inherited Destroy;
end;

function TXAngleCollisionTagCollection.Sub_005DD4FC: TXAngleCollisionTag;
begin
  Result := TXAngleCollisionTag(Add);
end;

procedure TXAngleCollisionTagCollection.Sub_005DD508(Index: Integer);
begin
  if (Index >= 0) and (Index < Count) then
    Delete(Index);
end;

function TXAngleCollisionTagCollection.Sub_005DD52C(Index: Integer): TXAngleCollisionTag;
begin
  if (Index >= 0) and (Index < Count) then
    Result := TXAngleCollisionTag(Items[Index])
  else
    Result := nil;
end;

function TXAngleCollisionTagCollection.Sub_005DD554(Tag: Integer): Boolean;
var
  I: Integer;
begin
  Result := False;
  for I := 0 to Count - 1 do
    if Tag = TXAngleCollisionTag(Items[I]).FTag then
    begin
      Result := True;
      Break;
    end;
end;

function TXAngleCollisionTagCollection.Sub_005DD594(Angle: Single): Integer;
var
  I: Integer;
begin
  { 0x5DD5BC: skip if StartAngle > Angle (ja), skip if EndAngle < Angle (jb) }
  Result := 0;
  for I := 0 to Count - 1 do
    if (TXAngleCollisionTag(Items[I]).FStartAngle <= Angle) and
       (TXAngleCollisionTag(Items[I]).FEndAngle >= Angle) then
    begin
      Result := TXAngleCollisionTag(Items[I]).FTag;
      Break;
    end;
end;

procedure TXAngleCollisionTagCollection.Sub_005DD5FC(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if Sub_004C3618(FileName) then
  begin
    Stream := Sub_004C32FC(FileName, $20, False);
    try
      Sub_005DD668(Stream);
      FFileName := FileName;
    finally
      Stream.Free;
    end;
  end;
end;

procedure TXAngleCollisionTagCollection.Sub_005DD668(Stream: TStream);
var
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
  Tag: TXAngleCollisionTag;
  I, N: Integer;
begin
  Parser := TOSWParserEx.Create;
  Parser.Sub_0089917C(Stream);
  N := Parser.Sub_0089909C;
  for I := 0 to N - 1 do
  begin
    Tag := Sub_005DD4FC;
    Node := Parser.Sub_008990A4(I);
    Node.Sub_00895F10(Tag.FStartAngle, 'StartAngle');
    Node.Sub_00895F10(Tag.FEndAngle, 'EndAngle');
    Node.Sub_00895E58(Tag.FTag, 'Tag');
  end;
  Parser.Free;
end;

procedure TXAngleCollisionTagCollection.Sub_005DD730(const FileName: AnsiString);
var
  Stream: TStream;
begin
  Stream := Sub_004C32FC(FileName, $FFFF, False);
  try
    Sub_005DD780(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXAngleCollisionTagCollection.Sub_005DD780(Stream: TStream);
var
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
  Tag: TXAngleCollisionTag;
  I, N: Integer;
begin
  Parser := TOSWParserEx.Create;
  N := Count;
  for I := 0 to N - 1 do
  begin
    Tag := Sub_005DD52C(I);
    Node := Parser.Sub_00899DBC(nil, '', '', '');
    Node.Sub_00895F10(Tag.FStartAngle, 'StartAngle');
    Node.Sub_00895F10(Tag.FEndAngle, 'EndAngle');
    Node.Sub_00895E58(Tag.FTag, 'Tag');
  end;
  Parser.Sub_00899ADC(Stream);
  Parser.Free;
end;

end.
