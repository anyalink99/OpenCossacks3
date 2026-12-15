unit XSeason;

interface

uses OSWGeometry, Classes, XTerrainData, XSeasonType;

type
  TXSeasonSetLibrary = class;

  TXSeasonSet = class(TObject) // @size $88
  public
    FName: AnsiString; // @offset $04
    SeasonTerrainSets: array[TXSeasonType] of TXTerrainSet; // @offset $08
    FSeasonIndex: TXSeasonType; // @offset $18
    FTerrainSetLibrary: TXTerrainSetLibrary; // @offset $1C
    FSeasonSetLibrary: TXSeasonSetLibrary; // @offset $20
    TextureScale: TVector; // @offset $24
    TextureOffset: TVector; // @offset $34
    TextureMatrix: TMatrix; // @offset $44
    TextureMatrixIdentity: Boolean; // @offset $84
    DisableTerrainCover: Boolean; // @offset $85
    function CreateCopy: TXSeasonSet; // @unbound
    function GetDefaultSeason: TXTerrainSet; // @addr $576E34
    function GetSeason(Season: TXSeasonType): TXTerrainSet; // @addr $576DFC
    procedure SetSeason(Season: TXSeasonType; Value: TXTerrainSet); // @addr $576E04
    procedure CalculateTextureMatrix; // @addr $576CA8
    constructor Create; // @addr $576D04
    destructor Destroy; override; // @addr $576D74
    procedure Clear; // @addr $576DC4
    procedure SetDefaultIndex(Value: TXSeasonType); // @addr $576E08
    procedure SetTerrainSetLibrary(Value: TXTerrainSetLibrary); // @addr $576E30
    procedure SaveAsBinary(Stream: TStream); // @addr $576E40
    procedure LoadAsBinary(Stream: TStream); // @addr $576E88
  published
    property SetName: AnsiString read FName write FName;
    property DefaultIndex: TXSeasonType read FSeasonIndex write SetDefaultIndex;
    property DefaultSeason: TXTerrainSet read GetDefaultSeason;
    property TerrainSetLibrary: TXTerrainSetLibrary read FTerrainSetLibrary write SetTerrainSetLibrary;
    property SeasonSetLibrary: TXSeasonSetLibrary read FSeasonSetLibrary write FSeasonSetLibrary;
  end;

  TXSeasonSetLibrary = class(TList) // @size $1C
  public
    FDefaultIndex: Integer; // @offset $10
    FallbackSet: TXSeasonSet; // @offset $14
    FTerrainSetLibrary: TXTerrainSetLibrary; // @offset $18
    procedure BuildNull; // @addr $576FA8
    function GetDefaultSet: TXSeasonSet; // @addr $576F90
    function GetSet(Index: Integer): TXSeasonSet; overload; // @addr $57703C
    function IndexOf(const Name: AnsiString): Integer; // @addr $576FD8
    function RemoveSet(Value: TXSeasonSet): Boolean; overload; // @unbound
    function RemoveSet(Index: Integer): Boolean; overload; // @unbound @identity RemoveSetByIndex
    function RemoveSet(const Name: AnsiString): Boolean; overload; // @unbound @identity RemoveSetByName
    procedure AddSet(Value: TXSeasonSet); // @addr $57701C
    procedure SetTerrainSetLibrary(Value: TXTerrainSetLibrary); // @addr $576F9C
    procedure LoadFromFile(const FileName: AnsiString); // @addr $57734C
    procedure LoadFromStream(Stream: TStream); // @addr $5770B0
    constructor Create; // @addr $576EE4
    destructor Destroy; override; // @addr $576F28
    procedure Clear; override; // @addr $576F64
    function GetSet(const Name: AnsiString): TXSeasonSet; overload; // @addr $577068 @identity GetSetByName
    procedure SetDefaultIndex(Index: Integer); // @addr $576F6C
  published
    property TerrainSetLibrary: TXTerrainSetLibrary read FTerrainSetLibrary write SetTerrainSetLibrary;
    property NULLSet: TXSeasonSet read FallbackSet;
    property DefaultIndex: Integer read FDefaultIndex write SetDefaultIndex;
    property DefaultSet: TXSeasonSet read GetDefaultSet;
  end;

function IsInRange(Index, Minimum, Maximum: Integer): Boolean; // @addr $576C90

implementation

uses OSWSerializer, SysUtils, XTile, XCliff, OSWApplicationFileIO;

{ @routine $576C90 IsInRange }
function IsInRange(Index, Minimum, Maximum: Integer): Boolean;
begin
  if Minimum <= Maximum then
    Result := (Minimum <= Index) and (Index <= Maximum)
  else
    Result := False;
end;
{ @end $576C90 }

{ @routine $576CA8 TXSeasonSet_CalculateTextureMatrix }
procedure TXSeasonSet.CalculateTextureMatrix;
begin
  if AffineVectorEquals(TextureOffset, NullHmgVector) and AffineVectorEquals(TextureScale, XYZHmgVector) then
    TextureMatrixIdentity := True
  else
  begin
    TextureMatrixIdentity := False;
    TextureMatrix := CreateScaleAndTranslationMatrix(TextureScale, TextureOffset);
  end;
end;
{ @end $576CA8 }

{ @routine $576D04 TXSeasonSet_Create }
constructor TXSeasonSet.Create;
begin
  inherited Create;
  FSeasonIndex := stSummer;
  FTerrainSetLibrary := nil;
  TextureScale := XYZHmgVector;
  TextureOffset := NullHmgVector;
  CalculateTextureMatrix;
  DisableTerrainCover := False;
end;
{ @end $576D04 }

function TXSeasonSet.CreateCopy: TXSeasonSet;
var
  Season: TXSeasonType;
begin
  Result := TXSeasonSet.Create;
  Result.SetName := SetName;
  Result.TerrainSetLibrary := TerrainSetLibrary;
  for Season := Low(TXSeasonType) to High(TXSeasonType) do
  begin
    { The retail copy shares these terrain sets and expects all four entries. }
    Result.SeasonTerrainSets[Season] := SeasonTerrainSets[Season];
    Result.GetSeason(Season).DefaultIndex := GetSeason(Season).DefaultIndex;
  end;
  Result.DefaultIndex := DefaultIndex;
  Result.TextureScale := TextureScale;
  Result.TextureOffset := TextureOffset;
  Result.TextureMatrixIdentity := TextureMatrixIdentity;
  Result.DisableTerrainCover := DisableTerrainCover;
end;

{ @routine $576D74 TXSeasonSet_Destroy }
destructor TXSeasonSet.Destroy;
var
  Season: TXSeasonType;
begin
  for Season := Low(TXSeasonType) to High(TXSeasonType) do
    if SeasonTerrainSets[Season] <> nil then
    begin
      SeasonTerrainSets[Season].Free;
      SeasonTerrainSets[Season] := nil;
    end;
  inherited Destroy;
end;
{ @end $576D74 }

{ @routine $576DC4 TXSeasonSet_Clear }
procedure TXSeasonSet.Clear;
var
  Season: TXSeasonType;
begin
  for Season := Low(TXSeasonType) to High(TXSeasonType) do
    if GetSeason(Season) <> nil then
    begin
      GetSeason(Season).Free;
      SetSeason(Season, nil);
    end;
end;
{ @end $576DC4 }

{ @routine $576DFC TXSeasonSet_GetSeason }
function TXSeasonSet.GetSeason(Season: TXSeasonType): TXTerrainSet;
begin
  Result := SeasonTerrainSets[Season];
end;
{ @end $576DFC }

{ @routine $576E04 TXSeasonSet_SetSeason }
procedure TXSeasonSet.SetSeason(Season: TXSeasonType; Value: TXTerrainSet);
begin
end;
{ @end $576E04 }

{ @routine $576E08 TXSeasonSet_SetDefaultIndex }
procedure TXSeasonSet.SetDefaultIndex(Value: TXSeasonType);
begin
  if Value <> DefaultIndex then
  begin
    FTerrainSetLibrary.TileLibrary.Unload;
    FTerrainSetLibrary.CliffLibrary.Unload;
    FSeasonIndex := Value;
  end;
end;
{ @end $576E08 }

{ @routine $576E30 TXSeasonSet_SetTerrainSetLibrary }
procedure TXSeasonSet.SetTerrainSetLibrary(Value: TXTerrainSetLibrary);
begin
  FTerrainSetLibrary := Value;
end;
{ @end $576E30 }

{ @routine $576E34 TXSeasonSet_GetDefaultSeason }
function TXSeasonSet.GetDefaultSeason: TXTerrainSet;
begin
  Result := SeasonTerrainSets[DefaultIndex];
end;
{ @end $576E34 }

{ @routine $576E40 TXSeasonSet_SaveAsBinary }
procedure TXSeasonSet.SaveAsBinary(Stream: TStream);
var
  Name: ShortString;
begin
  if Stream <> nil then
  begin
    Name := FName;
    Stream.Write(Name, SizeOf(Name));
    Stream.Write(FSeasonIndex, SizeOf(FSeasonIndex));
  end;
end;
{ @end $576E40 }

{ @routine $576E88 TXSeasonSet_LoadAsBinary }
procedure TXSeasonSet.LoadAsBinary(Stream: TStream);
var
  SeasonIndex: TXSeasonType;
  Name: ShortString;
begin
  if (Stream <> nil) and (FTerrainSetLibrary <> nil) then
  begin
    Clear;
    Stream.Read(Name, SizeOf(Name));
    FName := Name;
    Stream.Read(SeasonIndex, SizeOf(SeasonIndex));
    SetDefaultIndex(SeasonIndex);
  end;
end;
{ @end $576E88 }

{ @routine $576EE4 TXSeasonSetLibrary_Create }
constructor TXSeasonSetLibrary.Create;
begin
  inherited Create;
  FDefaultIndex := 0;
  FallbackSet := nil;
  FTerrainSetLibrary := nil;
end;
{ @end $576EE4 }

{ @routine $576F28 TXSeasonSetLibrary_Destroy }
destructor TXSeasonSetLibrary.Destroy;
begin
  Clear;
  if FallbackSet <> nil then FreeAndNil(FallbackSet);
  inherited Destroy;
end;
{ @end $576F28 }

{ @routine $576F64 TXSeasonSetLibrary_Clear }
procedure TXSeasonSetLibrary.Clear;
begin
  inherited Clear;
end;
{ @end $576F64 }

{ @routine $576F6C TXSeasonSetLibrary_SetDefaultIndex }
procedure TXSeasonSetLibrary.SetDefaultIndex(Index: Integer);
begin
  FDefaultIndex := Index;
  if not IsInRange(Index, 0, Count - 1) then
    FDefaultIndex := -1;
end;
{ @end $576F6C }

{ @routine $576F90 TXSeasonSetLibrary_GetDefaultSet }
function TXSeasonSetLibrary.GetDefaultSet: TXSeasonSet;
begin
  Result := GetSet(DefaultIndex);
end;
{ @end $576F90 }

{ @routine $576F9C TXSeasonSetLibrary_SetTerrainSetLibrary }
procedure TXSeasonSetLibrary.SetTerrainSetLibrary(Value: TXTerrainSetLibrary);
begin
  FTerrainSetLibrary := Value;
  BuildNull;
end;
{ @end $576F9C }

{ @routine $576FA8 TXSeasonSetLibrary_BuildNull }
procedure TXSeasonSetLibrary.BuildNull;
var
  Season: TXSeasonType;
begin
  if FallbackSet = nil then
  begin
    FallbackSet := TXSeasonSet.Create;
    FallbackSet.SetTerrainSetLibrary(FTerrainSetLibrary);
    for Season := Low(TXSeasonType) to High(TXSeasonType) do
    begin
    end;
  end;
end;
{ @end $576FA8 }

{ @routine $576FD8 TXSeasonSetLibrary_IndexOf }
function TXSeasonSetLibrary.IndexOf(const Name: AnsiString): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to Count - 1 do
    if TXSeasonSet(Items[I]).FName = Name then
    begin
      Result := I;
      Break;
    end;
end;
{ @end $576FD8 }

{ @routine $57701C TXSeasonSetLibrary_AddSet }
procedure TXSeasonSetLibrary.AddSet(Value: TXSeasonSet);
begin
  if inherited IndexOf(Value) < 0 then Add(Value);
end;
{ @end $57701C }

function TXSeasonSetLibrary.RemoveSet(Value: TXSeasonSet): Boolean;
begin
  Result := False;
  Result := Remove(Value) > -1;
end;

function TXSeasonSetLibrary.RemoveSet(Index: Integer): Boolean; // @identity RemoveSetByIndex
begin
  Result := RemoveSet(GetSet(Index));
end;

function TXSeasonSetLibrary.RemoveSet(const Name: AnsiString): Boolean; // @identity RemoveSetByName
begin
  Result := RemoveSet(GetSet(Name));
end;

{ @routine $57703C TXSeasonSetLibrary_GetSet }
function TXSeasonSetLibrary.GetSet(Index: Integer): TXSeasonSet;
begin
  Result := FallbackSet;
  if IsInRange(Index, 0, Count - 1) then Result := TXSeasonSet(Items[Index]);
end;
{ @end $57703C }

{ @routine $577068 TXSeasonSetLibrary_GetSetByName }
function TXSeasonSetLibrary.GetSet(const Name: AnsiString): TXSeasonSet; // @identity GetSetByName
var
  I: Integer;
begin
  Result := FallbackSet;
  for I := 0 to Count - 1 do
    if TXSeasonSet(Items[I]).FName = Name then Result := TXSeasonSet(Items[I]);
end;
{ @end $577068 }

{ @routine $5770B0 TXSeasonSetLibrary_LoadFromStream }
procedure TXSeasonSetLibrary.LoadFromStream(Stream: TStream);
var
  Value: AnsiString;
  NodeIndex, SeasonIndex: Integer;
  Parser: TOSWParserEx;
  Season: TXSeasonType;
  SeasonSet: TXSeasonSet;
  Node: TOSWParserStruct;
begin
  if Stream <> nil then
  begin
    Clear;
    Parser := TOSWParserEx.Create;
    if Parser.LoadFromStream(Stream) then
      for NodeIndex := 0 to Parser.GetCount - 1 do
      begin
        Node := Parser.GetSection(NodeIndex);
        if Node.DoAsString(Value, 'Name') and (IndexOf(Value) <= -1) then
        begin
          SeasonSet := TXSeasonSet.Create;
          SeasonSet.FName := Value;
          SeasonSet.SetTerrainSetLibrary(FTerrainSetLibrary);
          SeasonSet.FSeasonSetLibrary := Self;
          AddSet(SeasonSet);
          if Node.DoAsString(Value, 'Default') then SeasonSet.SetDefaultIndex(StrToSeasonType(Value));
          SeasonSet.TextureOffset := Node.ReadAsVector('TextureOffset', NullHmgVector, 4);
          SeasonSet.TextureScale := Node.ReadAsVector('TextureScale', XYZHmgVector, 4);
          SeasonSet.CalculateTextureMatrix;
          SeasonSet.DisableTerrainCover := Node.ReadAsBoolean('CoverDisabled', False);
          Node := Node.GetChild('seasons');
          if Node <> nil then
            for SeasonIndex := 0 to Node.GetCount - 1 do
            begin
              Season := StrToSeasonType(Node.GetChildByIndex(SeasonIndex).Name);
              if CompareText(Node.GetChildByIndex(SeasonIndex).Value, 'NULL') <> 0 then
                SeasonSet.SeasonTerrainSets[Season] := FTerrainSetLibrary.GetSet(Node.GetChildByIndex(SeasonIndex).Value);
            end;
        end;
      end;
    Parser.Destroy;
  end;
end;
{ @end $5770B0 }

{ @routine $57734C TXSeasonSetLibrary_LoadFromFile }
procedure TXSeasonSetLibrary.LoadFromFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  try
    Stream := CreateFileStream(FileName, fmOpenRead, False);
    LoadFromStream(Stream);
  finally
    Stream.Free;
  end;
end;
{ @end $57734C }

// @unit-initialization $5773CC
// @unit-finalization $57739C
initialization
finalization
end.
