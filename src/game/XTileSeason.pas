unit XTileSeason;

interface

uses OSWPersistentClasses, OSWSerializer, XSeasonType, Classes;

type
  TXTileSeason = class(TObject) // @size $18
  public
    FName: AnsiString; // @offset $04
    FSummer: AnsiString; // @offset $08
    FAutumn: AnsiString; // @offset $0C
    FWinter: AnsiString; // @offset $10
    FSpring: AnsiString; // @offset $14
    constructor Create; // @addr $5DF344
    destructor Destroy; override; // @addr $5DF398
    function GetTexNameBySeason(Season: TXSeasonType): AnsiString; // @addr $5DF3A8
    function SaveToStruct(Node: TOSWParserStruct): Boolean; // @unbound
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; // @addr $5DF3FC
  published
    property TexName: AnsiString read FName write FName;
    property Summer: AnsiString read FSummer write FSummer;
    property Autumn: AnsiString read FAutumn write FAutumn;
    property Winter: AnsiString read FWinter write FWinter;
    property Spring: AnsiString read FSpring write FSpring;
  end;

  TXTileSeasonLibrary = class(TObject) // @size $0C
  public
    FItems: TPersistentObjectList; // @offset $04
    FileName: AnsiString; // @offset $08
    procedure SaveToFile(const FileName: AnsiString); // @unbound
    procedure SaveToStream(Stream: TStream); // @unbound
    procedure LoadFromFile(const FileName: AnsiString); // @addr $5DF6D0
    constructor Create; // @addr $5DF534
    procedure Clear; // @addr $5DF6A0
    function GetCount: Integer; // @addr $5DF6C8
    procedure Delete(Index: Integer); // @addr $5DF66C
    destructor Destroy; override; // @addr $5DF578
    function Add(Item: TXTileSeason): Integer; overload; // @unbound
    function Add: TXTileSeason; overload; // @addr $5DF5AC
    function GetTileSeason(Index: Integer): TXTileSeason; // @addr $5DF5D0
    function GetTileSeasonByTexName(Name: AnsiString): TXTileSeason; // @addr $5DF5E4
    procedure LoadFromStream(Stream: TStream); // @addr $5DF73C
  published
    property Count: Integer read GetCount;
  end;

implementation

uses SysUtils, OSWApplicationFileIO;

{ @routine $5DF344 TXTileSeason_Create }
constructor TXTileSeason.Create;
begin
  FName := '';
  Summer := '';
  Autumn := '';
  Winter := '';
  Spring := '';
end;
{ @end $5DF344 }

{ @routine $5DF398 TXTileSeason_Destroy }
destructor TXTileSeason.Destroy;
begin
end;
{ @end $5DF398 }

{ @routine $5DF3A8 TXTileSeason_GetTexNameBySeason }
function TXTileSeason.GetTexNameBySeason(Season: TXSeasonType): AnsiString;
begin
  Result := '';
  case Season of
    stSummer: Result := Summer;
    stAutumn: Result := Autumn;
    stWinter: Result := Winter;
    stSpring: Result := Spring;
  end;
end;
{ @end $5DF3A8 }

{ @routine $5DF3FC TXTileSeason_LoadFromStruct }
function TXTileSeason.LoadFromStruct(Node: TOSWParserStruct): Boolean;
begin
  if Node <> nil then
  begin
    FName := Node.ReadAsString('TexName', '');
    Summer := Node.ReadAsString('Summer', '');
    Autumn := Node.ReadAsString('Autumn', '');
    Winter := Node.ReadAsString('Winter', '');
    Spring := Node.ReadAsString('Spring', '');
  end
  else Result := False;
end;
{ @end $5DF3FC }

function TXTileSeason.SaveToStruct(Node: TOSWParserStruct): Boolean;
begin
  if Node <> nil then
  begin
    Node.WriteAsString('TexName', FName);
    Node.WriteAsString('Summer', Summer);
    Node.WriteAsString('Autumn', Autumn);
    Node.WriteAsString('Winter', Winter);
    Node.WriteAsString('Spring', Spring);
  end
  else Result := False;
end;

{ @routine $5DF534 TXTileSeasonLibrary_Create }
constructor TXTileSeasonLibrary.Create;
begin
  inherited Create;
  FItems := TPersistentObjectList.Create;
end;
{ @end $5DF534 }

{ @routine $5DF578 TXTileSeasonLibrary_Destroy }
destructor TXTileSeasonLibrary.Destroy;
begin
  Clear;
  FItems.Free;
  inherited;
end;
{ @end $5DF578 }

function TXTileSeasonLibrary.Add(Item: TXTileSeason): Integer;
begin
  Result := FItems.Add(Item);
end;

{ @routine $5DF5AC TXTileSeasonLibrary_Add }
function TXTileSeasonLibrary.Add: TXTileSeason;
begin
  Result := TXTileSeason.Create;
  FItems.Add(Result);
end;
{ @end $5DF5AC }

{ @routine $5DF5D0 TXTileSeasonLibrary_GetTileSeason }
function TXTileSeasonLibrary.GetTileSeason(Index: Integer): TXTileSeason;
begin
  Result := TXTileSeason(FItems.Get(Index));
end;
{ @end $5DF5D0 }

{ @routine $5DF5E4 TXTileSeasonLibrary_GetTileSeasonByTexName }
function TXTileSeasonLibrary.GetTileSeasonByTexName(Name: AnsiString): TXTileSeason;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to FItems.Count - 1 do
    if SameText(Name, GetTileSeason(I).FName) then Result := GetTileSeason(I);
end;
{ @end $5DF5E4 }

{ @routine $5DF66C TXTileSeasonLibrary_Delete }
procedure TXTileSeasonLibrary.Delete(Index: Integer);
begin
  if (Index >= 0) and (Index < GetCount) then
  begin
    TObject(FItems.Get(Index)).Free;
    FItems.Delete(Index);
  end;
end;
{ @end $5DF66C }

{ @routine $5DF6A0 TXTileSeasonLibrary_Clear }
procedure TXTileSeasonLibrary.Clear;
var
  Index: Integer;
begin
  for Index := GetCount - 1 downto 0 do Delete(Index);
end;
{ @end $5DF6A0 }

{ @routine $5DF6C8 TXTileSeasonLibrary_GetCount }
function TXTileSeasonLibrary.GetCount: Integer;
begin
  Result := FItems.Count;
end;
{ @end $5DF6C8 }

{ @routine $5DF6D0 TXTileSeasonLibrary_LoadFromFile }
procedure TXTileSeasonLibrary.LoadFromFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileStreamExists(FileName) then
  begin
    Stream := CreateFileStream(FileName, $20, False);
    try
      LoadFromStream(Stream);
      Self.FileName := FileName;
    finally
      Stream.Free;
    end;
  end;
end;
{ @end $5DF6D0 }

{ @routine $5DF73C TXTileSeasonLibrary_LoadFromStream }
procedure TXTileSeasonLibrary.LoadFromStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  I: Integer;
begin
  if Stream <> nil then
  begin
    Parser := TOSWParserEx.Create;
    Parser.LoadFromStream(Stream);
    for I := 0 to Parser.GetCount - 1 do Add.LoadFromStruct(Parser.GetSection(I));
    Parser.Free;
  end;
end;
{ @end $5DF73C }

procedure TXTileSeasonLibrary.SaveToFile(const FileName: AnsiString);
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

procedure TXTileSeasonLibrary.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Index: Integer;
begin
  Parser := TOSWParserEx.Create;
  for Index := 0 to GetCount - 1 do
    GetTileSeason(Index).SaveToStruct(Parser.AddSection(nil, '', '', ''));
  Parser.SaveToStream(Stream);
  Parser.Free;
end;

// @unit-initialization $5DF7C8
// @unit-finalization $5DF798
initialization
finalization
end.
