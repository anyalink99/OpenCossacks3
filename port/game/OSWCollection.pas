unit OSWCollection;
{$I oc3.inc}

{$O+}{$R-}{$Q-}{$B-}{$A8}

interface

uses Classes, SysUtils;

type

TOSWCollection = class;

TOSWCollectionItem = class;

TOSWCollectionItem = class(TPersistent)
  private
  FOwner: TOSWCollection;
  private
  FName: AnsiString;
  public
  public
  procedure Assign(Source: TPersistent); override;
  protected
  procedure SetName(const Value: AnsiString); virtual;
  public
  procedure WriteToFiler(Writer: TWriter); virtual;
  public
  procedure ReadFromFiler(Reader: TReader); virtual;
  public
  procedure Loaded; virtual;
  public
  constructor Create(AOwner: TOSWCollection); virtual;
  public
  class function FriendlyName: AnsiString; virtual; abstract;
  public
  class function FriendlyDescription: AnsiString; virtual;
  public
  class function ItemCategory: AnsiString; virtual;
  public
  class function UniqueItem: Boolean; virtual;
  public
  class function CanAddTo(Collection: TOSWCollection): Boolean; virtual;
  protected
  function GetOwner: TPersistent; override;
  protected
  procedure SetOwner(AOwner: TOSWCollection);
  public
  destructor Destroy; override;
  public
  function Index: Integer;
  public
  function GetNamePath: AnsiString; override;
  public
  procedure MoveTo(NewIndex: Integer);
  public
  property Owner: TOSWCollection read FOwner write SetOwner;
  public
  procedure Sub_004C458C(NewIndex: Integer); { = MoveTo }
  published
  property Name: AnsiString read FName write SetName;
end;

TOSWCollectionItemClass = class of TOSWCollectionItem;

TOSWCollection = class(TPersistent)
  private
  FOwner: TPersistent;
  private
  FList: TList;
  private
  FCount: Integer;
  public
  public
  procedure Assign(Source: TPersistent); override;
  protected
  procedure ItemDeleting(Item: TOSWCollectionItem); virtual;
  public
  constructor Create(AOwner: TPersistent); virtual;
  public
  class function ItemsClass: TOSWCollectionItemClass; virtual;
  public
  function CanAdd(AClass: TOSWCollectionItemClass): Boolean; virtual;
  protected
  function GetItems(Index: Integer): TOSWCollectionItem;
  protected
  function GetOwner: TPersistent; override;
  protected
  procedure ReadFromFiler(Reader: TReader);
  protected
  procedure WriteToFiler(Writer: TWriter);
  public
  destructor Destroy; override;
  public
  procedure Loaded;
  public
  function GetNamePath: AnsiString; override;
  public
  function Add(ItemClass: TOSWCollectionItemClass): TOSWCollectionItem;
  public
  function GetOrCreate(ItemClass: TOSWCollectionItemClass): TOSWCollectionItem;
  public
  procedure Delete(Index: Integer);
  public
  procedure Clear;
  public
  function IndexOfClass(AClass: TOSWCollectionItemClass): Integer;
  public
  function GetByClass(AClass: TOSWCollectionItemClass): TOSWCollectionItem;
  public
  function IndexOfName(const AName: AnsiString): Integer;
  public
  function IndexOfNameAndClass(const AName: AnsiString; AClass: TOSWCollectionItemClass): Integer;
  public
  property Owner: TPersistent read FOwner;
  public
  property Items[Index: Integer]: TOSWCollectionItem read GetItems; default;
  public
  { native field +$C (FCount) as other units name it }
  property FC: Integer read FCount;
  public
  property Count: Integer read FCount;
end;

procedure RegisterOSWCollectionItemClass(AClass: TOSWCollectionItemClass);

procedure UnregisterOSWCollectionItemClass(AClass: TOSWCollectionItemClass);

function FindOSWCollectionItemClass(const ClassName: AnsiString): TOSWCollectionItemClass;

function Address_TOSWCollectionItem_SetOwner: Pointer;

function Address_TOSWCollectionItem_GetNamePath: Pointer;

function Address_TOSWCollectionItem_MoveTo: Pointer;

function Address_TOSWCollection_GetNamePath: Pointer;

function Address_TOSWCollection_Create: Pointer;

function Address_TOSWCollection_Destroy: Pointer;

function Address_TOSWCollection_Assign: Pointer;

function Address_TOSWCollection_Loaded: Pointer;

function Address_TOSWCollection_ItemDeleting: Pointer;

function Address_TOSWCollection_ItemsClass: Pointer;

function Address_TOSWCollection_GetItems: Pointer;

function Address_TOSWCollection_Add: Pointer;

function Address_TOSWCollection_GetOrCreate: Pointer;

function Address_TOSWCollection_Delete: Pointer;

function Address_TOSWCollection_Clear: Pointer;

function Address_TOSWCollection_IndexOfClass: Pointer;

function Address_TOSWCollection_GetByClass: Pointer;

function Address_TOSWCollection_IndexOfName: Pointer;

function Address_TOSWCollection_IndexOfNameAndClass: Pointer;

function Address_TOSWCollection_CanAdd: Pointer;

function Address_TOSWCollection_WriteToFiler: Pointer;

function Address_TOSWCollection_ReadFromFiler: Pointer;

function Address_TOSWCollectionItem_Create: Pointer;

function Address_TOSWCollectionItem_Destroy: Pointer;

function Address_TOSWCollectionItem_FriendlyDescription: Pointer;

function Address_TOSWCollectionItem_ItemCategory: Pointer;

function Address_TOSWCollectionItem_Assign: Pointer;

function Address_TOSWCollectionItem_ReadFromFiler: Pointer;

function Address_TOSWCollectionItem_WriteToFiler: Pointer;

function Address_TOSWCollectionItem_Loaded: Pointer;

function Address_TOSWCollectionItem_UniqueItem: Pointer;

function Address_TOSWCollectionItem_CanAddTo: Pointer;

function Address_TOSWCollectionItem_SetName: Pointer;

function Address_TOSWCollectionItem_Index: Pointer;

function Address_TOSWCollectionItem_GetOwner: Pointer;

function Address_TOSWCollection_GetOwner: Pointer;

procedure LinkRecoveredTypes;

{ Native-address aliases used by other units (Sub_<VA8> convention). }
procedure Sub_004C41EC(AClass: TOSWCollectionItemClass);
procedure Sub_004C4228(AClass: TOSWCollectionItemClass);
function Sub_004C4254(const ClassName: AnsiString): TOSWCollectionItemClass;
function Sub_004C45E8(Item: TOSWCollectionItem): Integer;
procedure Sub_004C46BC(Dest: TOSWCollection; Source: TPersistent);
procedure Sub_004C4750(C: TOSWCollection);
procedure Sub_004C4780(C: TOSWCollection; Writer: TWriter);
procedure Sub_004C48A4(C: TOSWCollection; Reader: TReader);
function Sub_004C49A8(C: TOSWCollection; Index: Integer): TOSWCollectionItem;
function Sub_004C4A74(C: TOSWCollection; ItemClass: TOSWCollectionItemClass): TOSWCollectionItem;
function Sub_004C4A80(C: TOSWCollection; ItemClass: TOSWCollectionItemClass): TOSWCollectionItem;
procedure Sub_004C4AB0(C: TOSWCollection; Index: Integer);
procedure Sub_004C4B00(C: TOSWCollection);
function Sub_004C4B58(C: TOSWCollection; AClass: TOSWCollectionItemClass): Integer;
function Sub_004C4BA0(C: TOSWCollection; AClass: TOSWCollectionItemClass): TOSWCollectionItem;
function Sub_004C4BF0(C: TOSWCollection; const AName: AnsiString): Integer;
function Sub_004C4C38(C: TOSWCollection; const AName: AnsiString; AClass: TOSWCollectionItemClass): Integer;

implementation

function Address_TOSWCollectionItem_SetOwner: Pointer; begin Result := @TOSWCollectionItem.SetOwner; end;

function Address_TOSWCollectionItem_GetNamePath: Pointer; begin Result := @TOSWCollectionItem.GetNamePath; end;

function Address_TOSWCollectionItem_MoveTo: Pointer; begin Result := @TOSWCollectionItem.MoveTo; end;

function Address_TOSWCollection_GetNamePath: Pointer; begin Result := @TOSWCollection.GetNamePath; end;

function Address_TOSWCollection_Create: Pointer; begin Result := @TOSWCollection.Create; end;

function Address_TOSWCollection_Destroy: Pointer; begin Result := @TOSWCollection.Destroy; end;

function Address_TOSWCollection_Assign: Pointer; begin Result := @TOSWCollection.Assign; end;

function Address_TOSWCollection_Loaded: Pointer; begin Result := @TOSWCollection.Loaded; end;

function Address_TOSWCollection_ItemDeleting: Pointer; begin Result := @TOSWCollection.ItemDeleting; end;

function Address_TOSWCollection_ItemsClass: Pointer; begin Result := @TOSWCollection.ItemsClass; end;

function Address_TOSWCollection_GetItems: Pointer; begin Result := @TOSWCollection.GetItems; end;

function Address_TOSWCollection_Add: Pointer; begin Result := @TOSWCollection.Add; end;

function Address_TOSWCollection_GetOrCreate: Pointer; begin Result := @TOSWCollection.GetOrCreate; end;

function Address_TOSWCollection_Delete: Pointer; begin Result := @TOSWCollection.Delete; end;

function Address_TOSWCollection_Clear: Pointer; begin Result := @TOSWCollection.Clear; end;

function Address_TOSWCollection_IndexOfClass: Pointer; begin Result := @TOSWCollection.IndexOfClass; end;

function Address_TOSWCollection_GetByClass: Pointer; begin Result := @TOSWCollection.GetByClass; end;

function Address_TOSWCollection_IndexOfName: Pointer; begin Result := @TOSWCollection.IndexOfName; end;

function Address_TOSWCollection_IndexOfNameAndClass: Pointer; begin Result := @TOSWCollection.IndexOfNameAndClass; end;

function Address_TOSWCollection_CanAdd: Pointer; begin Result := @TOSWCollection.CanAdd; end;

function Address_TOSWCollection_WriteToFiler: Pointer; begin Result := @TOSWCollection.WriteToFiler; end;

function Address_TOSWCollection_ReadFromFiler: Pointer; begin Result := @TOSWCollection.ReadFromFiler; end;

function Address_TOSWCollectionItem_Create: Pointer; begin Result := @TOSWCollectionItem.Create; end;

function Address_TOSWCollectionItem_Destroy: Pointer; begin Result := @TOSWCollectionItem.Destroy; end;

function Address_TOSWCollectionItem_FriendlyDescription: Pointer; begin Result := @TOSWCollectionItem.FriendlyDescription; end;

function Address_TOSWCollectionItem_ItemCategory: Pointer; begin Result := @TOSWCollectionItem.ItemCategory; end;

function Address_TOSWCollectionItem_Assign: Pointer; begin Result := @TOSWCollectionItem.Assign; end;

function Address_TOSWCollectionItem_ReadFromFiler: Pointer; begin Result := @TOSWCollectionItem.ReadFromFiler; end;

function Address_TOSWCollectionItem_WriteToFiler: Pointer; begin Result := @TOSWCollectionItem.WriteToFiler; end;

function Address_TOSWCollectionItem_Loaded: Pointer; begin Result := @TOSWCollectionItem.Loaded; end;

function Address_TOSWCollectionItem_UniqueItem: Pointer; begin Result := @TOSWCollectionItem.UniqueItem; end;

function Address_TOSWCollectionItem_CanAddTo: Pointer; begin Result := @TOSWCollectionItem.CanAddTo; end;

function Address_TOSWCollectionItem_SetName: Pointer; begin Result := @TOSWCollectionItem.SetName; end;

function Address_TOSWCollectionItem_Index: Pointer; begin Result := @TOSWCollectionItem.Index; end;

function Address_TOSWCollectionItem_GetOwner: Pointer; begin Result := @TOSWCollectionItem.GetOwner; end;

function Address_TOSWCollection_GetOwner: Pointer; begin Result := @TOSWCollection.GetOwner; end;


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
// @unit-finalization $004C4D3C (checked against the game image: free and nil the class list)




procedure TOSWCollectionItem.Sub_004C458C(NewIndex: Integer); begin MoveTo(NewIndex); end;
procedure Sub_004C41EC(AClass: TOSWCollectionItemClass); begin RegisterOSWCollectionItemClass(AClass); end;
procedure Sub_004C4228(AClass: TOSWCollectionItemClass); begin UnregisterOSWCollectionItemClass(AClass); end;
function Sub_004C4254(const ClassName: AnsiString): TOSWCollectionItemClass; begin Result := FindOSWCollectionItemClass(ClassName); end;
function Sub_004C45E8(Item: TOSWCollectionItem): Integer; begin Result := Item.Index; end;
procedure Sub_004C46BC(Dest: TOSWCollection; Source: TPersistent); begin Dest.Assign(Source); end;
procedure Sub_004C4750(C: TOSWCollection); begin C.Loaded; end;
procedure Sub_004C4780(C: TOSWCollection; Writer: TWriter); begin C.WriteToFiler(Writer); end;
procedure Sub_004C48A4(C: TOSWCollection; Reader: TReader); begin C.ReadFromFiler(Reader); end;
function Sub_004C49A8(C: TOSWCollection; Index: Integer): TOSWCollectionItem; begin Result := C.GetItems(Index); end;
function Sub_004C4A74(C: TOSWCollection; ItemClass: TOSWCollectionItemClass): TOSWCollectionItem; begin Result := C.Add(ItemClass); end;
function Sub_004C4A80(C: TOSWCollection; ItemClass: TOSWCollectionItemClass): TOSWCollectionItem; begin Result := C.GetOrCreate(ItemClass); end;
procedure Sub_004C4AB0(C: TOSWCollection; Index: Integer); begin C.Delete(Index); end;
procedure Sub_004C4B00(C: TOSWCollection); begin C.Clear; end;
function Sub_004C4B58(C: TOSWCollection; AClass: TOSWCollectionItemClass): Integer; begin Result := C.IndexOfClass(AClass); end;
function Sub_004C4BA0(C: TOSWCollection; AClass: TOSWCollectionItemClass): TOSWCollectionItem; begin Result := C.GetByClass(AClass); end;
function Sub_004C4BF0(C: TOSWCollection; const AName: AnsiString): Integer; begin Result := C.IndexOfName(AName); end;
function Sub_004C4C38(C: TOSWCollection; const AName: AnsiString; AClass: TOSWCollectionItemClass): Integer; begin Result := C.IndexOfNameAndClass(AName, AClass); end;

procedure LinkRecoveredTypes;
begin
  TOSWCollection.ClassName;
  TOSWCollectionItem.ClassName;
end;

initialization



finalization


  if Assigned(CollectionItemClasses) then
  begin
    CollectionItemClasses.Free;
    CollectionItemClasses := nil;
  end;

end.
