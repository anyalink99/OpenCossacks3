unit XProgressBarCollection;

interface

uses Classes, OSWSerializer;

type
  TXProgressBarCollectionItem = class(TCollectionItem) // @size $14
  public
    FName: AnsiString; // @offset $0C
    FFileName: AnsiString; // @offset $10
    constructor Create(Collection: TCollection); override; // @addr $5DC9BC @slot $1C
    procedure Assign(Source: TPersistent); override; // @addr $5DC988 @slot $08
    procedure SaveToStruct(Parser: TOSWParserStruct); // @unbound
    procedure LoadFromStruct(Parser: TOSWParserStruct); // @addr $5DCA04
  end;

  TXProgressBarCollection = class(TCollection) // @size $1C
  public
    FContext: TObject; // @offset $18
    procedure SaveToFile(const FileName: AnsiString); // @unbound
    procedure SaveToStream(Stream: TStream); // @unbound
    function GetFileByName(Name: AnsiString): AnsiString; // @unbound
    procedure LoadFromFile(const FileName: AnsiString); // @addr $5DCB14
    function IndexByName(Name: AnsiString): Integer; // @addr $5DCC24
    constructor Create; // @addr $5DCAAC
    destructor Destroy; override; // @addr $5DCAEC
    procedure Assign(Source: TPersistent); override; // @addr $5DCBD8 @slot $08
    procedure LoadFromStream(Stream: TStream); // @addr $5DCB74
    function AddItem: TXProgressBarCollectionItem; // @addr $5DCBE0
    function GetFileByIndex(Index: Integer): AnsiString; // @addr $5DCBEC
    function NameByIndex(Index: Integer): AnsiString; // @addr $5DCC9C
  end;

implementation

uses SysUtils, OSWApplicationFileIO;

{ @routine $5DC988 TXProgressBarCollectionItem_Assign }
procedure TXProgressBarCollectionItem.Assign(Source: TPersistent);
begin
  if Source is TXProgressBarCollectionItem then
    with TXProgressBarCollectionItem(Source) do
    begin
      Self.FName := FName;
      Self.FFileName := FFileName;
    end;
end;
{ @end $5DC988 }

{ @routine $5DC9BC TXProgressBarCollectionItem_Create }
constructor TXProgressBarCollectionItem.Create(Collection: TCollection);
begin
  inherited Create(Collection);
  FName := '';
  FFileName := '';
end;
{ @end $5DC9BC }

{ @routine $5DCA04 TXProgressBarCollectionItem_LoadFromStruct }
procedure TXProgressBarCollectionItem.LoadFromStruct(Parser: TOSWParserStruct);
begin
  if Assigned(Parser) then
  begin
    FName := Parser.ReadAsString('name', '');
    FFileName := Parser.ReadAsString('filename', '');
  end;
end;
{ @end $5DCA04 }

procedure TXProgressBarCollectionItem.SaveToStruct(Parser: TOSWParserStruct);
begin
  if Assigned(Parser) then
  begin
    Parser.WriteAsString('name', FName);
    Parser.WriteAsString('filename', FFileName);
  end;
end;

{ @routine $5DCAAC TXProgressBarCollection_Create }
constructor TXProgressBarCollection.Create;
begin
  inherited Create(TXProgressBarCollectionItem);
  FContext := nil;
end;
{ @end $5DCAAC }

{ @routine $5DCAEC TXProgressBarCollection_Destroy }
destructor TXProgressBarCollection.Destroy;
begin
  inherited Destroy;
end;
{ @end $5DCAEC }

{ @routine $5DCB14 TXProgressBarCollection_LoadFromFile }
procedure TXProgressBarCollection.LoadFromFile(const FileName: AnsiString);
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
{ @end $5DCB14 }

{ @routine $5DCB74 TXProgressBarCollection_LoadFromStream }
procedure TXProgressBarCollection.LoadFromStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Index: Integer;
begin
  Parser := TOSWParserEx.Create;
  Clear;
  if Parser.LoadFromStream(Stream) then
    for Index := 0 to Parser.GetCount - 1 do
      AddItem.LoadFromStruct(Parser.GetSection(Index));
  Parser.Free;
end;
{ @end $5DCB74 }

{ @routine $5DCBD8 TXProgressBarCollection_Assign }
procedure TXProgressBarCollection.Assign(Source: TPersistent);
begin
  inherited Assign(Source);
end;
{ @end $5DCBD8 }

{ @routine $5DCBE0 TXProgressBarCollection_AddItem }
function TXProgressBarCollection.AddItem: TXProgressBarCollectionItem;
begin
  Result := TXProgressBarCollectionItem(Add);
end;
{ @end $5DCBE0 }

procedure TXProgressBarCollection.SaveToFile(const FileName: AnsiString);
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

procedure TXProgressBarCollection.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  I: Integer;
begin
  if Stream = nil then Exit;
  Parser := TOSWParserEx.Create;
  for I := 0 to Count - 1 do
    TXProgressBarCollectionItem(Items[I]).SaveToStruct(Parser.AddSection(nil, '', '', ''));
  Parser.SaveToStream(Stream);
  Parser.Free;
end;

{ @routine $5DCBEC TXProgressBarCollection_GetFileByIndex }
function TXProgressBarCollection.GetFileByIndex(Index: Integer): AnsiString;
begin
  if (Index < 0) or (Index >= Count) then
    Result := ''
  else
    Result := TXProgressBarCollectionItem(Items[Index]).FFileName;
end;
{ @end $5DCBEC }

{ @routine $5DCC24 TXProgressBarCollection_IndexByName }
function TXProgressBarCollection.IndexByName(Name: AnsiString): Integer;
begin
  for Result := 0 to Count - 1 do
    if SameText(TXProgressBarCollectionItem(Items[Result]).FName, Name) then
      Exit;
  Result := -1;
end;
{ @end $5DCC24 }

function TXProgressBarCollection.GetFileByName(Name: AnsiString): AnsiString;
var
  Index: Integer;
begin
  Index := IndexByName(Name);
  if Index > -1 then
    Result := GetFileByIndex(Index)
  else
    Result := '';
end;

{ @routine $5DCC9C TXProgressBarCollection_NameByIndex }
function TXProgressBarCollection.NameByIndex(Index: Integer): AnsiString;
begin
  if (Index < 0) or (Index >= Count) then
    Result := ''
  else
    Result := TXProgressBarCollectionItem(Items[Index]).FName;
end;
{ @end $5DCC9C }

// @unit-initialization $5DCD04
// @unit-finalization $5DCCD4
initialization
end.
