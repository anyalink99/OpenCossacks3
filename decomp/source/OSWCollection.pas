unit OSWCollection;
// Binary-derived reconstruction. Historical XCollection is a semantic clue,
// not the target version: Cossacks adds an item-deleting hook and has no
// archive-version field/header. Exact coverage is reported by decomp match.
interface
uses Classes, SysUtils;
type
  TOSWCollection = class;
  TOSWCollectionItem = class(TPersistent) // @size 0x0C
  private
    FOwner: TOSWCollection; // @offset 0x04
    FName: AnsiString; // @offset 0x08
  protected
    procedure SetName(const Value: AnsiString); virtual; // @addr 0x004C4414 @slot 0x0C
    function GetOwner: TPersistent; override; // @addr 0x004C4428
    procedure SetOwner(AOwner: TOSWCollection); // @addr 0x004C442C
  public
    constructor Create(AOwner: TOSWCollection); virtual; // @addr 0x004C4304 @slot 0x1C
    destructor Destroy; override; // @addr 0x004C439C
    class function FriendlyName: AnsiString; virtual; abstract; // @slot 0x20
    class function FriendlyDescription: AnsiString; virtual; // @addr 0x004C4600 @slot 0x24
    class function ItemCategory: AnsiString; virtual; // @addr 0x004C4610 @slot 0x28
    procedure Assign(Source: TPersistent); override; // @addr 0x004C43E0 @slot 0x08
    procedure WriteToFiler(Writer: TWriter); virtual; // @addr 0x004C4474 @slot 0x10
    procedure ReadFromFiler(Reader: TReader); virtual; // @addr 0x004C4490 @slot 0x14
    procedure Loaded; virtual; // @addr 0x004C44E8 @slot 0x18
    class function UniqueItem: Boolean; virtual; // @addr 0x004C461C @slot 0x2C
    class function CanAddTo(Collection: TOSWCollection): Boolean; virtual; // @addr 0x004C4620 @slot 0x30
    function Index: Integer; // @addr 0x004C45E8
    function GetNamePath: AnsiString; override; // @addr 0x004C44EC
    procedure MoveTo(NewIndex: Integer); // @addr 0x004C458C
    property Owner: TOSWCollection read FOwner write SetOwner;
  published
    property Name: AnsiString read FName write SetName;
  end;
  TOSWCollectionItemClass = class of TOSWCollectionItem;
  TOSWCollection = class(TPersistent) // @size 0x10
  private
    FOwner: TPersistent; // @offset 0x04
    FList: TList; // @offset 0x08
    FCount: Integer; // @offset 0x0C
  protected
    // Semantic name recovered from callers; original spelling is unavailable.
    procedure ItemDeleting(Item: TOSWCollectionItem); virtual; // @addr 0x004C477C @slot 0x0C
    function GetItems(Index: Integer): TOSWCollectionItem; // @addr 0x004C49A8
    function GetOwner: TPersistent; override; // @addr 0x004C49BC
    procedure ReadFromFiler(Reader: TReader); // @addr 0x004C48A4
    procedure WriteToFiler(Writer: TWriter); // @addr 0x004C4780
  public
    constructor Create(AOwner: TPersistent); virtual; // @addr 0x004C4624 @slot 0x10
    destructor Destroy; override; // @addr 0x004C4670
    procedure Assign(Source: TPersistent); override; // @addr 0x004C46BC @slot 0x08
    procedure Loaded; // @addr 0x004C4750
    function GetNamePath: AnsiString; override; // @addr 0x004C49C0
    class function ItemsClass: TOSWCollectionItemClass; virtual; // @addr 0x004C49A0 @slot 0x14
    function Add(ItemClass: TOSWCollectionItemClass): TOSWCollectionItem; // @addr 0x004C4A74
    function GetOrCreate(ItemClass: TOSWCollectionItemClass): TOSWCollectionItem; // @addr 0x004C4A80
    procedure Delete(Index: Integer); // @addr 0x004C4AB0
    procedure Clear; // @addr 0x004C4B00
    function IndexOfClass(AClass: TOSWCollectionItemClass): Integer; // @addr 0x004C4B58
    function GetByClass(AClass: TOSWCollectionItemClass): TOSWCollectionItem; // @addr 0x004C4BA0
    function IndexOfName(const AName: AnsiString): Integer; // @addr 0x004C4BF0
    function IndexOfNameAndClass(const AName: AnsiString; AClass: TOSWCollectionItemClass): Integer; // @addr 0x004C4C38
    function CanAdd(AClass: TOSWCollectionItemClass): Boolean; virtual; // @addr 0x004C4C94 @slot 0x18
    property Owner: TPersistent read FOwner;
    property Items[Index: Integer]: TOSWCollectionItem read GetItems; default;
    property Count: Integer read FCount;
  end;
function FindOSWCollectionItemClass(const ClassName: AnsiString): TOSWCollectionItemClass; // @addr 0x004C4254
procedure RegisterOSWCollectionItemClass(AClass: TOSWCollectionItemClass); // @addr 0x004C41EC
procedure UnregisterOSWCollectionItemClass(AClass: TOSWCollectionItemClass); // @addr 0x004C4228
implementation
var
  CollectionDestroyEvent: TNotifyEvent; // @addr 0x00902E74
  CollectionItemClasses: TList; // @addr 0x00902E70
{ @routine $004C41EC RegisterOSWCollectionItemClass }
procedure RegisterOSWCollectionItemClass(AClass: TOSWCollectionItemClass);
begin
  if not Assigned(CollectionItemClasses) then
    CollectionItemClasses := TList.Create;
  if CollectionItemClasses.IndexOf(AClass) < 0 then
    CollectionItemClasses.Add(AClass);
end;
{ @end $004C41EC }
{ @routine $004C4228 UnregisterOSWCollectionItemClass }
procedure UnregisterOSWCollectionItemClass(AClass: TOSWCollectionItemClass);
begin
  if Assigned(CollectionItemClasses) and (CollectionItemClasses.IndexOf(AClass) >= 0) then
    CollectionItemClasses.Remove(AClass);
end;
{ @end $004C4228 }
{ @routine $004C4254 FindOSWCollectionItemClass }
function FindOSWCollectionItemClass(const ClassName: AnsiString): TOSWCollectionItemClass;
var
  I: Integer;
begin
  Result := nil;
  if Assigned(CollectionItemClasses) then
    for I := 0 to CollectionItemClasses.Count - 1 do
      if SameText(TOSWCollectionItemClass(CollectionItemClasses[I]).ClassName, ClassName) then
      begin
        Result := TOSWCollectionItemClass(CollectionItemClasses[I]);
        Break;
      end;
end;
{ @end $004C4254 }
{ @routine $004C442C TOSWCollectionItem_SetOwner }
procedure TOSWCollectionItem.SetOwner(AOwner: TOSWCollection);
begin
  if FOwner <> nil then
  begin
    FOwner.FList.Remove(Self);
    FOwner.FCount := FOwner.FList.Count;
  end;
  FOwner := AOwner;
  if FOwner <> nil then
  begin
    FOwner.FList.Add(Self);
    FOwner.FCount := FOwner.FList.Count;
  end;
end;
{ @end $004C442C }
{ @routine $004C44EC TOSWCollectionItem_GetNamePath }
function TOSWCollectionItem.GetNamePath: AnsiString;
begin
  if FOwner <> nil then
    Result := Format('%s[%d]', [FOwner.GetNamePath, Index])
  else
    Result := inherited GetNamePath;
end;
{ @end $004C44EC }
{ @routine $004C458C TOSWCollectionItem_MoveTo }
procedure TOSWCollectionItem.MoveTo(NewIndex: Integer);
var
  OldIndex, ListCount: Integer;
begin
  if FOwner <> nil then
  begin
    OldIndex := FOwner.FList.IndexOf(Self);
    if NewIndex < 0 then NewIndex := 0;
    ListCount := FOwner.FList.Count;
    if ListCount <= NewIndex then
      NewIndex := ListCount - 1;
    if NewIndex <> Index then
    begin
      FOwner.FList.Delete(OldIndex);
      FOwner.FList.Insert(NewIndex, Self);
    end;
  end;
end;
{ @end $004C458C }
{ @routine $004C49C0 TOSWCollection_GetNamePath }
function TOSWCollection.GetNamePath: AnsiString;
var
  S: AnsiString;
begin
  Result := ClassName;
  if GetOwner = nil then Exit;
  S := GetOwner.GetNamePath;
  if S = '' then Exit;
  Result := S + '.OSWCollection';
end;
{ @end $004C49C0 }
{ @routine $004C4624 TOSWCollection_Create }
constructor TOSWCollection.Create(AOwner: TPersistent);
begin
  inherited Create;
  FOwner := AOwner;
  FList := TList.Create;
end;
{ @end $004C4624 }
{ @routine $004C4670 TOSWCollection_Destroy }
destructor TOSWCollection.Destroy;
begin
  if Assigned(CollectionDestroyEvent) then
    CollectionDestroyEvent(Self);
  Clear;
  FList.Free;
  inherited Destroy;
end;
{ @end $004C4670 }
{ @routine $004C46BC TOSWCollection_Assign }
procedure TOSWCollection.Assign(Source: TPersistent);
var
  I: Integer;
  SrcItem, NewItem: TOSWCollectionItem;
begin
  if not Assigned(Source) then
    Clear
  else if Source.ClassType = Self.ClassType then
  begin
    Clear;
    FList.Capacity := TOSWCollection(Source).FList.Count;
    for I := 0 to TOSWCollection(Source).Count - 1 do
    begin
      SrcItem := TOSWCollectionItem(TOSWCollection(Source).FList[I]);
      NewItem := TOSWCollectionItemClass(SrcItem.ClassType).Create(Self);
      NewItem.Assign(SrcItem);
    end;
  end
  else
    inherited Assign(Source);
  FCount := FList.Count;
end;
{ @end $004C46BC }
{ @routine $004C4750 TOSWCollection_Loaded }
procedure TOSWCollection.Loaded;
var
  I: Integer;
begin
  for I := 0 to FList.Count - 1 do
    TOSWCollectionItem(FList[I]).Loaded;
end;
{ @end $004C4750 }
{ @routine $004C477C TOSWCollection_ItemDeleting }
procedure TOSWCollection.ItemDeleting(Item: TOSWCollectionItem);
begin
end;
{ @end $004C477C }
{ @routine $004C49A0 TOSWCollection_ItemsClass }
class function TOSWCollection.ItemsClass: TOSWCollectionItemClass;
begin
  Result := TOSWCollectionItem;
end;
{ @end $004C49A0 }
{ @routine $004C49A8 TOSWCollection_GetItems }
function TOSWCollection.GetItems(Index: Integer): TOSWCollectionItem;
begin
  Result := TOSWCollectionItem(FList[Index]);
end;
{ @end $004C49A8 }
{ @routine $004C4A74 TOSWCollection_Add }
function TOSWCollection.Add(ItemClass: TOSWCollectionItemClass): TOSWCollectionItem;
begin
  Result := ItemClass.Create(Self);
end;
{ @end $004C4A74 }
{ @routine $004C4A80 TOSWCollection_GetOrCreate }
function TOSWCollection.GetOrCreate(ItemClass: TOSWCollectionItemClass): TOSWCollectionItem;
var
  I: Integer;
begin
  I := Self.IndexOfClass(ItemClass);
  if I >= 0 then
    Result := TOSWCollectionItem(Self.Items[I])
  else
    Result := ItemClass.Create(Self);
end;
{ @end $004C4A80 }
{ @routine $004C4AB0 TOSWCollection_Delete }
procedure TOSWCollection.Delete(Index: Integer);
var
  Item: TOSWCollectionItem;
begin
  Item := TOSWCollectionItem(FList[Index]);
  ItemDeleting(TOSWCollectionItem(FList[Item.Index]));
  Item.FOwner := nil;
  Item.Free;
  FList.Delete(Index);
  FCount := FList.Count;
end;
{ @end $004C4AB0 }
{ @routine $004C4B00 TOSWCollection_Clear }
procedure TOSWCollection.Clear;
var
  I: Integer;
begin
  for I := 0 to FList.Count - 1 do
    with TOSWCollectionItem(FList[I]) do
    begin
      ItemDeleting(TOSWCollectionItem(FList[I]));
      FOwner := nil;
      Free;
    end;
  FList.Clear;
  FCount := 0;
end;
{ @end $004C4B00 }
{ @routine $004C4B58 TOSWCollection_IndexOfClass }
function TOSWCollection.IndexOfClass(AClass: TOSWCollectionItemClass): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to FList.Count - 1 do
    if TOSWCollectionItem(FList[I]) is AClass then
    begin
      Result := I;
      Break;
    end;
end;
{ @end $004C4B58 }
{ @routine $004C4BA0 TOSWCollection_GetByClass }
function TOSWCollection.GetByClass(AClass: TOSWCollectionItemClass): TOSWCollectionItem;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to FList.Count - 1 do
    if TOSWCollectionItem(FList[I]) is AClass then
    begin
      Result := TOSWCollectionItem(FList[I]);
      Break;
    end;
end;
{ @end $004C4BA0 }
{ @routine $004C4BF0 TOSWCollection_IndexOfName }
function TOSWCollection.IndexOfName(const AName: AnsiString): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to FList.Count - 1 do
    if SameText(TOSWCollectionItem(FList[I]).Name, AName) then
    begin
      Result := I;
      Break;
    end;
end;
{ @end $004C4BF0 }
{ @routine $004C4C38 TOSWCollection_IndexOfNameAndClass }
function TOSWCollection.IndexOfNameAndClass(const AName: AnsiString; AClass: TOSWCollectionItemClass): Integer;
begin
  for Result := 0 to FList.Count - 1 do
    if SameText(TOSWCollectionItem(FList[Result]).Name, AName) and
      TOSWCollectionItem(FList[Result]).InheritsFrom(AClass) then
      Exit;
  Result := -1;
end;
{ @end $004C4C38 }
{ @routine $004C4C94 TOSWCollection_CanAdd }
function TOSWCollection.CanAdd(AClass: TOSWCollectionItemClass): Boolean;
var
  I: Integer;
  ItemClass: TOSWCollectionItemClass;
begin
  Result := True;
  if not AClass.CanAddTo(Self) then
  begin
    Result := False;
    Exit;
  end;
  if AClass.UniqueItem then
    for I := 0 to Count - 1 do
      if Items[I] is AClass then
      begin
        Result := False;
        Break;
      end;
  if Result then
    for I := 0 to Count - 1 do
    begin
      ItemClass := TOSWCollectionItemClass(Items[I].ClassType);
      if ItemClass.UniqueItem and AClass.InheritsFrom(ItemClass) then
      begin
        Result := False;
        Break;
      end;
    end;
end;
{ @end $004C4C94 }
{ @routine $004C4780 TOSWCollection_WriteToFiler }
procedure TOSWCollection.WriteToFiler(Writer: TWriter);
var
  I, N: Integer;
  ClassList: TList;
  Item: TOSWCollectionItem;
begin
  ClassList := TList.Create;
  try
    with Writer do
    begin
      WriteInteger(FList.Count);
      for I := 0 to FList.Count - 1 do
      begin
        Item := TOSWCollectionItem(FList[I]);
        N := ClassList.IndexOf(Item.ClassType);
        if N < 0 then
        begin
          WriteString(Item.ClassName);
          ClassList.Add(Item.ClassType);
        end
        else
          WriteInteger(N);
        Item.WriteToFiler(Writer);
      end;
    end;
  finally
    ClassList.Free;
  end;
end;
{ @end $004C4780 }
{ @routine $004C48A4 TOSWCollection_ReadFromFiler }
procedure TOSWCollection.ReadFromFiler(Reader: TReader);
var
  N, CountToRead: Integer;
  ClassList: TList;
  CName: AnsiString;
  ItemClass: TOSWCollectionItemClass;
  Item: TOSWCollectionItem;
begin
  Clear;
  ClassList := TList.Create;
  try
    with Reader do
    begin
      CountToRead := ReadInteger;
      for N := 1 to CountToRead do
      begin
        if NextValue in [vaString, vaLString] then
        begin
          CName := ReadString;
          ItemClass := FindOSWCollectionItemClass(CName);
          ClassList.Add(ItemClass);
        end
        else
          ItemClass := TOSWCollectionItemClass(ClassList[ReadInteger]);
        Item := ItemClass.Create(Self);
        Item.ReadFromFiler(Reader);
      end;
    end;
  finally
    ClassList.Free;
  end;
  FCount := FList.Count;
end;
{ @end $004C48A4 }
{ @routine $004C4304 TOSWCollectionItem_Create }
constructor TOSWCollectionItem.Create(AOwner: TOSWCollection);
begin
  inherited Create;
  FOwner := AOwner;
  if AOwner <> nil then
  begin
    AOwner.FList.Add(Self);
    AOwner.FCount := AOwner.FList.Count;
  end;
  FName := FriendlyName;
end;
{ @end $004C4304 }
{ @routine $004C439C TOSWCollectionItem_Destroy }
destructor TOSWCollectionItem.Destroy;
begin
  if FOwner <> nil then
  begin
    FOwner.FList.Remove(Self);
    FOwner.FCount := FOwner.FList.Count;
  end;
  inherited Destroy;
end;
{ @end $004C439C }
{ @routine $004C4600 TOSWCollectionItem_FriendlyDescription }
class function TOSWCollectionItem.FriendlyDescription: AnsiString;
begin
  Result := FriendlyName;
end;
{ @end $004C4600 }
{ @routine $004C4610 TOSWCollectionItem_ItemCategory }
class function TOSWCollectionItem.ItemCategory: AnsiString;
begin
  Result := '';
end;
{ @end $004C4610 }
{ @routine $004C43E0 TOSWCollectionItem_Assign }
procedure TOSWCollectionItem.Assign(Source: TPersistent);
begin
  if Source is TOSWCollectionItem then
    FName := TOSWCollectionItem(Source).FName
  else
    inherited Assign(Source);
end;
{ @end $004C43E0 }
{ @routine $004C4490 TOSWCollectionItem_ReadFromFiler }
procedure TOSWCollectionItem.ReadFromFiler(Reader: TReader);
begin
  with Reader do
  begin
    ReadInteger;
    FName := ReadString;
  end;
end;
{ @end $004C4490 }
{ @routine $004C4474 TOSWCollectionItem_WriteToFiler }
procedure TOSWCollectionItem.WriteToFiler(Writer: TWriter);
begin
  with Writer do
  begin
    WriteInteger(0);
    WriteString(FName);
  end;
end;
{ @end $004C4474 }
{ @routine $004C44E8 TOSWCollectionItem_Loaded }
procedure TOSWCollectionItem.Loaded;
begin
end;
{ @end $004C44E8 }
{ @routine $004C461C TOSWCollectionItem_UniqueItem }
class function TOSWCollectionItem.UniqueItem: Boolean;
begin
  Result := False;
end;
{ @end $004C461C }
{ @routine $004C4620 TOSWCollectionItem_CanAddTo }
class function TOSWCollectionItem.CanAddTo(Collection: TOSWCollection): Boolean;
begin
  Result := True;
end;
{ @end $004C4620 }
{ @routine $004C4414 TOSWCollectionItem_SetName }
procedure TOSWCollectionItem.SetName(const Value: AnsiString);
begin
  FName := Value;
end;
{ @end $004C4414 }
{ @routine $004C45E8 TOSWCollectionItem_Index }
function TOSWCollectionItem.Index: Integer;
begin
  if FOwner <> nil then
    Result := FOwner.FList.IndexOf(Self)
  else
    Result := -1;
end;
{ @end $004C45E8 }
{ @routine $004C4428 TOSWCollectionItem_GetOwner }
function TOSWCollectionItem.GetOwner: TPersistent;
begin
  Result := FOwner;
end;
{ @end $004C4428 }
{ @routine $004C49BC TOSWCollection_GetOwner }
function TOSWCollection.GetOwner: TPersistent;
begin
  Result := FOwner;
end;
{ @end $004C49BC }
// @unit-initialization $004C4D88
// @unit-finalization $004C4D3C
initialization
finalization
  if Assigned(CollectionItemClasses) then
  begin
    CollectionItemClasses.Free;
    CollectionItemClasses := nil;
  end;
end.
