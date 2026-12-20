unit OSWCollection;

interface

uses Classes, SysUtils;

type
  EFilerException = class(Exception);
  TOSWCollectionItem = class;
  TOSWCollectionItemClass = class of TOSWCollectionItem;
  TOSWCollection = class;

  TOSWCollectionItem = class(TPersistent) // @size $0C
  public
    FOwner: TOSWCollection; // @offset $04
    FName: AnsiString; // @offset $08
    procedure Assign(Source: TPersistent); override; // @addr $4C43E0 @slot $08
    procedure SetName(const Value: AnsiString); virtual; // @addr $4C4414 @slot $0C
    procedure WriteToFiler(Writer: TWriter); virtual; // @addr $4C4474 @slot $10
    procedure ReadFromFiler(Reader: TReader); virtual; // @addr $4C4490 @slot $14
    procedure Loaded; virtual; // @addr $4C44E8 @slot $18
    constructor Create(AOwner: TOSWCollection); virtual; // @addr $4C4304 @slot $1C
    class function FriendlyName: AnsiString; virtual; abstract; // @slot $20
    class function FriendlyDescription: AnsiString; virtual; // @addr $4C4600 @slot $24
    class function ItemCategory: AnsiString; virtual; // @addr $4C4610 @slot $28
    class function UniqueItem: Boolean; virtual; // @addr $4C461C @slot $2C
    class function CanAddTo(Collection: TOSWCollection): Boolean; virtual; // @addr $4C4620 @slot $30
    function GetOwner: TPersistent; override; // @addr $4C4428 @dmt -1
    function GetNamePath: AnsiString; override; // @addr $4C44EC @dmt -2
    procedure SetOwner(Value: TOSWCollection); // @addr $4C442C
    procedure SetIndex(Value: Integer); // @addr $4C458C
    procedure MoveUp; // @unbound
    procedure MoveDown; // @unbound
    procedure RaiseFilerException(ArchiveVersion: Integer); // @unbound
    function Index: Integer; // @addr $4C45E8
    destructor Destroy; override; // @addr $4C439C
  published
    property Name: AnsiString read FName write SetName;
  end;

  TOSWCollection = class(TPersistent) // @size $10
  public
    Owner: TPersistent; // @offset $04
    Items: TList; // @offset $08
    FCount: Integer; // @offset $0C
    destructor Destroy; override; // @addr $4C4670
    procedure Assign(Source: TPersistent); override; // @addr $4C46BC @slot $08
    procedure BeforeDestroyItem(Item: TOSWCollectionItem); virtual; // @addr $4C477C @slot $0C
    constructor Create(AOwner: TPersistent); virtual; // @addr $4C4624 @slot $10
    class function ItemsClass: TOSWCollectionItemClass; virtual; // @addr $4C49A0 @slot $14
    procedure Loaded; // @addr $4C4750
    function Add(Item: TOSWCollectionItem): Integer; // @unbound
    function IndexOf(Item: TOSWCollectionItem): Integer; // @unbound
    procedure Remove(Item: TOSWCollectionItem); // @unbound
    procedure Delete(Index: Integer); // @addr $4C4AB0
    function GetOwner: TPersistent; override; // @addr $4C49BC @dmt -1
    function GetNamePath: AnsiString; override; // @addr $4C49C0 @dmt -2
    procedure WriteToFiler(Writer: TWriter); // @addr $4C4780
    procedure ReadFromFiler(Reader: TReader); // @addr $4C48A4
    function CanAdd(ItemClass: TOSWCollectionItemClass): Boolean; virtual; // @addr $4C4C94 @slot $18
    function AddNew(ItemClass: TOSWCollectionItemClass): TOSWCollectionItem; // @addr $4C4A74
    function GetOrCreate(ItemClass: TOSWCollectionItemClass): TOSWCollectionItem; // @addr $4C4A80
    procedure Clear; // @addr $4C4B00
    function GetByClass(ItemClass: TOSWCollectionItemClass): TOSWCollectionItem; // @addr $4C4BA0
    function IndexOfClass(ItemClass: TOSWCollectionItemClass): Integer; // @addr $4C4B58
    function GetItems(Index: Integer): TOSWCollectionItem; // @addr $4C49A8
    property CollectionItems[Index: Integer]: TOSWCollectionItem read GetItems; default;
    function IndexOfName(const Name: AnsiString): Integer; overload; // @addr $4C4BF0
    function IndexOfName(const Name: AnsiString; ItemClass: TOSWCollectionItemClass): Integer; overload; // @addr $4C4C38 @identity IndexOfNameAndClass
  end;

var
  gManagerCollection: TCollection = nil; // @addr $8F4D4C @indirect $8FBFA0

procedure RegisterOSWCollectionDestroyEvent(Event: TNotifyEvent); // @unbound
procedure DeRegisterOSWCollectionDestroyEvent(Event: TNotifyEvent); // @unbound
function GetOSWCollectionItemClassesList(ItemClass: TOSWCollectionItemClass): TList; // @unbound
procedure UnregisterOSWCollectionItemClass(ItemClass: TOSWCollectionItemClass); // @addr $4C4228
function FindOSWCollectionItemClass(const ClassName: AnsiString): TOSWCollectionItemClass; // @addr $4C4254

procedure RegisterOSWCollectionItemClass(ItemClass: TOSWCollectionItemClass); // @addr $4C41EC

implementation

type
  TCollectionConstructor = class of TOSWCollectionItem;

var
  CollectionItemClasses: TList; // @addr $902E70
  OnCollectionDestroyed: TNotifyEvent; // @addr $902E74

resourcestring
  cUnknownArchiveVersion = 'Unknown archive version : ';

procedure RegisterOSWCollectionDestroyEvent(Event: TNotifyEvent);
begin
  OnCollectionDestroyed := Event;
end;

procedure DeRegisterOSWCollectionDestroyEvent(Event: TNotifyEvent);
begin
  OnCollectionDestroyed := nil;
end;

{ @routine $4C41EC RegisterOSWCollectionItemClass }
procedure RegisterOSWCollectionItemClass(ItemClass: TOSWCollectionItemClass);
begin
  if not Assigned(CollectionItemClasses) then CollectionItemClasses := TList.Create;
  if CollectionItemClasses.IndexOf(ItemClass) < 0 then CollectionItemClasses.Add(ItemClass);
end;
{ @end $4C41EC }

{ @routine $4C4228 UnregisterOSWCollectionItemClass }
procedure UnregisterOSWCollectionItemClass(ItemClass: TOSWCollectionItemClass);
begin
  if Assigned(CollectionItemClasses) and (CollectionItemClasses.IndexOf(ItemClass) >= 0) then
    CollectionItemClasses.Remove(ItemClass);
end;
{ @end $4C4228 }

{ @routine $4C4254 FindOSWCollectionItemClass }
function FindOSWCollectionItemClass(const ClassName: AnsiString): TOSWCollectionItemClass;
var
  I: Integer;
begin
  Result := nil;
  if Assigned(CollectionItemClasses) then
    for I := 0 to CollectionItemClasses.Count - 1 do
      if SameText(TClass(CollectionItemClasses[I]).ClassName, ClassName) then
      begin
        Result := TOSWCollectionItemClass(CollectionItemClasses[I]);
        Break;
      end;
end;
{ @end $4C4254 }

function GetOSWCollectionItemClassesList(ItemClass: TOSWCollectionItemClass): TList;
var
  I: Integer;
begin
  Result := TList.Create;
  if ItemClass = nil then ItemClass := TOSWCollectionItem;
  if Assigned(CollectionItemClasses) then
    for I := 0 to CollectionItemClasses.Count - 1 do
      if TOSWCollectionItemClass(CollectionItemClasses[I]).InheritsFrom(ItemClass) then
        Result.Add(CollectionItemClasses[I]);
end;

{ @routine $4C4304 TOSWCollectionItem_Create }
constructor TOSWCollectionItem.Create(AOwner: TOSWCollection);
begin
  inherited Create;
  FOwner := AOwner;
  if AOwner <> nil then
  begin
    AOwner.Items.Add(Self);
    AOwner.FCount := AOwner.Items.Count;
  end;
  FName := FriendlyName;
end;
{ @end $4C4304 }

{ @routine $4C439C TOSWCollectionItem_Destroy }
destructor TOSWCollectionItem.Destroy;
begin
  if Assigned(FOwner) then
  begin
    FOwner.Items.Remove(Self);
    FOwner.FCount := FOwner.Items.Count;
  end;
  inherited Destroy;
end;
{ @end $4C439C }

{ @routine $4C43E0 TOSWCollectionItem_Assign }
procedure TOSWCollectionItem.Assign(Source: TPersistent);
begin
  if Source is TOSWCollectionItem then
    FName := TOSWCollectionItem(Source).FName
  else
    inherited Assign(Source);
end;
{ @end $4C43E0 }

{ @routine $4C4414 TOSWCollectionItem_SetName }
procedure TOSWCollectionItem.SetName(const Value: AnsiString);
begin
  FName := Value;
end;
{ @end $4C4414 }

{ @routine $4C4428 TOSWCollectionItem_GetOwner }
function TOSWCollectionItem.GetOwner: TPersistent;
begin
  Result := FOwner;
end;
{ @end $4C4428 }

{ @routine $4C442C TOSWCollectionItem_SetOwner }
procedure TOSWCollectionItem.SetOwner(Value: TOSWCollection);
begin
  if Assigned(FOwner) then
  begin
    FOwner.Items.Remove(Self);
    FOwner.FCount := FOwner.Items.Count;
  end;
  FOwner := Value;
  if Assigned(FOwner) then
  begin
    FOwner.Items.Add(Self);
    FOwner.FCount := FOwner.Items.Count;
  end;
end;
{ @end $4C442C }

{ @routine $4C4474 TOSWCollectionItem_WriteToFiler }
procedure TOSWCollectionItem.WriteToFiler(Writer: TWriter);
begin
  Writer.WriteInteger(0);
  Writer.WriteString(FName);
end;
{ @end $4C4474 }

{ @routine $4C4490 TOSWCollectionItem_ReadFromFiler }
procedure TOSWCollectionItem.ReadFromFiler(Reader: TReader);
begin
  Reader.ReadInteger;
  FName := Reader.ReadString;
end;
{ @end $4C4490 }

{ @routine $4C44E8 TOSWCollectionItem_Loaded }
procedure TOSWCollectionItem.Loaded;
begin
end;
{ @end $4C44E8 }

{ @routine $4C44EC TOSWCollectionItem_GetNamePath }
function TOSWCollectionItem.GetNamePath: AnsiString;
begin
  if FOwner <> nil then
    Result := Format('%s[%d]', [TPersistent(FOwner).GetNamePath, Index])
  else
    Result := inherited GetNamePath;
end;
{ @end $4C44EC }

{ @routine $4C458C TOSWCollectionItem_SetIndex }
procedure TOSWCollectionItem.SetIndex(Value: Integer);
var
  OldIndex, Count: Integer;
begin
  if FOwner <> nil then
  begin
    OldIndex := FOwner.Items.IndexOf(Self);
    if Value < 0 then Value := 0;
    Count := FOwner.Items.Count;
    if Value >= Count then Value := Count - 1;
    if Value <> Index then
    begin
      FOwner.Items.Delete(OldIndex);
      FOwner.Items.Insert(Value, Self);
    end;
  end;
end;
{ @end $4C458C }

procedure TOSWCollectionItem.MoveUp;
var
  I: Integer;
begin
  if Assigned(FOwner) then
  begin
    I := FOwner.Items.IndexOf(Self);
    if I > 0 then FOwner.Items.Exchange(I, I - 1);
  end;
end;

procedure TOSWCollectionItem.MoveDown;
var
  I: Cardinal;
begin
  if Assigned(FOwner) then
  begin
    I := FOwner.Items.IndexOf(Self);
    if I < Cardinal(FOwner.Items.Count - 1) then FOwner.Items.Exchange(I, I + 1);
  end;
end;

{ @routine $4C45E8 TOSWCollectionItem_Index }
function TOSWCollectionItem.Index: Integer;
begin
  if Assigned(FOwner) then
    Result := FOwner.Items.IndexOf(Self)
  else
    Result := -1;
end;
{ @end $4C45E8 }

procedure TOSWCollectionItem.RaiseFilerException(ArchiveVersion: Integer);
begin
  raise EFilerException.Create(ClassName + cUnknownArchiveVersion + IntToStr(ArchiveVersion));
end;

{ @routine $4C4600 TOSWCollectionItem_FriendlyDescription }
class function TOSWCollectionItem.FriendlyDescription: AnsiString;
begin
  Result := FriendlyName;
end;
{ @end $4C4600 }

{ @routine $4C4610 TOSWCollectionItem_ItemCategory }
class function TOSWCollectionItem.ItemCategory: AnsiString;
begin
  Result := '';
end;
{ @end $4C4610 }

{ @routine $4C461C TOSWCollectionItem_UniqueItem }
class function TOSWCollectionItem.UniqueItem: Boolean;
begin
  Result := False;
end;
{ @end $4C461C }

{ @routine $4C4620 TOSWCollectionItem_CanAddTo }
class function TOSWCollectionItem.CanAddTo(Collection: TOSWCollection): Boolean;
begin
  Result := True;
end;
{ @end $4C4620 }

{ @routine $4C4624 TOSWCollection_Create }
constructor TOSWCollection.Create(AOwner: TPersistent);
begin
  inherited Create;
  Owner := AOwner;
  Items := TList.Create;
end;
{ @end $4C4624 }

{ @routine $4C4670 TOSWCollection_Destroy }
destructor TOSWCollection.Destroy;
begin
  if Assigned(OnCollectionDestroyed) then
    OnCollectionDestroyed(Self);
  Clear;
  Items.Free;
  inherited Destroy;
end;
{ @end $4C4670 }

{ @routine $4C46BC TOSWCollection_Assign }
procedure TOSWCollection.Assign(Source: TPersistent);
var
  I: Integer;
  SourceItem, NewItem: TOSWCollectionItem;
begin
  if not Assigned(Source) then
    Clear
  else if Source.ClassType = ClassType then
  begin
    Clear;
    Items.Capacity := TOSWCollection(Source).Items.Count;
    for I := 0 to TOSWCollection(Source).FCount - 1 do
    begin
      SourceItem := TOSWCollectionItem(TOSWCollection(Source).Items[I]);
      NewItem := TCollectionConstructor(SourceItem.ClassType).Create(Self);
      NewItem.Assign(SourceItem);
    end;
  end
  else
    inherited Assign(Source);
  FCount := Items.Count;
end;
{ @end $4C46BC }

{ @routine $4C4750 TOSWCollection_Loaded }
procedure TOSWCollection.Loaded;
var
  I: Integer;
begin
  for I := 0 to Items.Count - 1 do
    TOSWCollectionItem(Items[I]).Loaded;
end;
{ @end $4C4750 }

{ @routine $4C477C TOSWCollection_BeforeDestroyItem }
procedure TOSWCollection.BeforeDestroyItem(Item: TOSWCollectionItem);
begin
end;
{ @end $4C477C }

{ @routine $4C4780 TOSWCollection_WriteToFiler }
procedure TOSWCollection.WriteToFiler(Writer: TWriter);
var
  I, ClassIndex: Integer;
  SeenClasses: TList;
  Item: TOSWCollectionItem;
begin
  SeenClasses := TList.Create;
  try
    Writer.WriteInteger(Items.Count);
    for I := 0 to Items.Count - 1 do
    begin
      Item := TOSWCollectionItem(Items[I]);
      ClassIndex := SeenClasses.IndexOf(Item.ClassType);
      if ClassIndex < 0 then
      begin
        Writer.WriteString(Item.ClassName);
        SeenClasses.Add(Item.ClassType);
      end
      else
        Writer.WriteInteger(ClassIndex);
      Item.WriteToFiler(Writer);
    end;
  finally
    SeenClasses.Free;
  end;
end;
{ @end $4C4780 }

{ @routine $4C48A4 TOSWCollection_ReadFromFiler }
procedure TOSWCollection.ReadFromFiler(Reader: TReader);
var
  I: Integer;
  SeenClasses: TList;
  ClassName: AnsiString;
  ItemClass: TOSWCollectionItemClass;
  Item: TOSWCollectionItem;
begin
  Clear;
  SeenClasses := TList.Create;
  try
    for I := 1 to Reader.ReadInteger do
    begin
      if Reader.NextValue in [Classes.vaString, Classes.vaLString] then
      begin
        ClassName := Reader.ReadString;
        ItemClass := FindOSWCollectionItemClass(ClassName);
        SeenClasses.Add(ItemClass);
      end
      else
        ItemClass := TOSWCollectionItemClass(SeenClasses[Reader.ReadInteger]);
      Item := TCollectionConstructor(ItemClass).Create(Self);
      Item.ReadFromFiler(Reader);
    end;
  finally
    SeenClasses.Free;
  end;
  FCount := Items.Count;
end;
{ @end $4C48A4 }

{ @routine $4C49A0 TOSWCollection_ItemsClass }
class function TOSWCollection.ItemsClass: TOSWCollectionItemClass;
begin
  Result := TOSWCollectionItem;
end;
{ @end $4C49A0 }

{ @routine $4C49A8 TOSWCollection_GetItems }
function TOSWCollection.GetItems(Index: Integer): TOSWCollectionItem;
begin
  Result := TOSWCollectionItem(Items[Index]);
end;
{ @end $4C49A8 }

{ @routine $4C49BC TOSWCollection_GetOwner }
function TOSWCollection.GetOwner: TPersistent;
begin
  Result := Owner;
end;
{ @end $4C49BC }

{ @routine $4C49C0 TOSWCollection_GetNamePath }
function TOSWCollection.GetNamePath: AnsiString;
var
  OwnerPath: AnsiString;
begin
  Result := ClassName;
  if GetOwner <> nil then
  begin
    OwnerPath := GetOwner.GetNamePath;
    if OwnerPath <> '' then Result := OwnerPath + '.OSWCollection';
  end;
end;
{ @end $4C49C0 }

function TOSWCollection.Add(Item: TOSWCollectionItem): Integer;
begin
  if Assigned(Item.FOwner) then
  begin
    Item.FOwner.Items.Remove(Item);
    Item.FOwner.FCount := Item.FOwner.Items.Count;
  end;
  Item.FOwner := Self;
  Result := Items.Add(Item);
  FCount := Items.Count;
end;

{ @routine $4C4A74 TOSWCollection_AddNew }
function TOSWCollection.AddNew(ItemClass: TOSWCollectionItemClass): TOSWCollectionItem;
begin
  Result := TCollectionConstructor(ItemClass).Create(Self);
end;
{ @end $4C4A74 }

{ @routine $4C4A80 TOSWCollection_GetOrCreate }
function TOSWCollection.GetOrCreate(ItemClass: TOSWCollectionItemClass): TOSWCollectionItem;
var
  Index: Integer;
begin
  Index := Self.IndexOfClass(ItemClass);
  if Index >= 0 then Result := TOSWCollectionItem(Self[Index])
  else Result := ItemClass.Create(Self);
end;
{ @end $4C4A80 }

{ @routine $4C4AB0 TOSWCollection_Delete }
procedure TOSWCollection.Delete(Index: Integer);
var
  Item: TOSWCollectionItem;
begin
  Item := TOSWCollectionItem(Items[Index]);
  BeforeDestroyItem(TOSWCollectionItem(Items[Item.Index]));
  Item.FOwner := nil;
  Item.Free;
  Items.Delete(Index);
  FCount := Items.Count;
end;
{ @end $4C4AB0 }

procedure TOSWCollection.Remove(Item: TOSWCollectionItem);
var
  I: Integer;
begin
  I := IndexOf(Item);
  if I >= 0 then Delete(I);
end;

{ @routine $4C4B00 TOSWCollection_Clear }
procedure TOSWCollection.Clear;
var
  I: Integer;
  Item: TOSWCollectionItem;
begin
  for I := 0 to Items.Count - 1 do
  begin
    Item := TOSWCollectionItem(Items[I]);
    BeforeDestroyItem(TOSWCollectionItem(Items[I]));
    Item.FOwner := nil;
    Item.Free;
  end;
  Items.Clear;
  FCount := 0;
end;
{ @end $4C4B00 }

function TOSWCollection.IndexOf(Item: TOSWCollectionItem): Integer;
begin
  Result := Items.IndexOf(Item);
end;

{ @routine $4C4B58 TOSWCollection_IndexOfClass }
function TOSWCollection.IndexOfClass(ItemClass: TOSWCollectionItemClass): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to Items.Count - 1 do
    if TOSWCollectionItem(Items[I]) is TClass(ItemClass) then
    begin
      Result := I;
      Break;
    end;
end;
{ @end $4C4B58 }

{ @routine $4C4BA0 TOSWCollection_GetByClass }
function TOSWCollection.GetByClass(ItemClass: TOSWCollectionItemClass): TOSWCollectionItem;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Items.Count - 1 do
    if TOSWCollectionItem(Items[I]) is TClass(ItemClass) then
    begin
      Result := TOSWCollectionItem(Items[I]);
      Break;
    end;
end;
{ @end $4C4BA0 }

{$IFDEF FPC}
function FastSameAsciiText(const A, B: AnsiString): Boolean; inline;
var
  Len, I: Integer;
  CA, CB: Byte;
begin
  Len := Length(A);
  if Len <> Length(B) then
  begin
    Result := False;
    Exit;
  end;
  if Pointer(A) = Pointer(B) then
  begin
    Result := True;
    Exit;
  end;
  for I := 1 to Len do
  begin
    CA := Byte(A[I]);
    CB := Byte(B[I]);
    if CA <> CB then
    begin
      if (CA >= Ord('A')) and (CA <= Ord('Z')) then CA := CA or 32;
      if (CB >= Ord('A')) and (CB <= Ord('Z')) then CB := CB or 32;
      if CA <> CB then
      begin
        Result := False;
        Exit;
      end;
    end;
  end;
  Result := True;
end;
{$ENDIF}

{ @routine $4C4BF0 TOSWCollection_IndexOfName }
function TOSWCollection.IndexOfName(const Name: AnsiString): Integer;
var
  I: Integer;
begin
  Result := -1;
  {$IFDEF FPC}
  for I := 0 to Items.Count - 1 do
    if FastSameAsciiText(TOSWCollectionItem(Items.List^[I]).FName, Name) then
    begin
      Result := I;
      Break;
    end;
  {$ELSE}
  for I := 0 to Items.Count - 1 do
    if SameText(TOSWCollectionItem(Items[I]).FName, Name) then
    begin
      Result := I;
      Break;
    end;
  {$ENDIF}
end;
{ @end $4C4BF0 }

{ @routine $4C4C38 TOSWCollection_IndexOfNameAndClass }
function TOSWCollection.IndexOfName(const Name: AnsiString;
  ItemClass: TOSWCollectionItemClass): Integer; // @identity IndexOfNameAndClass
{$IFDEF FPC}
var
  Item: TOSWCollectionItem;
{$ENDIF}
begin
  {$IFDEF FPC}
  for Result := 0 to Items.Count - 1 do
  begin
    Item := TOSWCollectionItem(Items.List^[Result]);
    if FastSameAsciiText(Item.FName, Name) and
       ((Item.ClassType = TClass(ItemClass)) or Item.InheritsFrom(TClass(ItemClass))) then
      Exit;
  end;
  {$ELSE}
  for Result := 0 to Items.Count - 1 do
    if SameText(TOSWCollectionItem(Items[Result]).FName, Name) and
      TOSWCollectionItem(Items[Result]).InheritsFrom(TClass(ItemClass)) then
      Exit;
  {$ENDIF}
  Result := -1;
end;
{ @end $4C4C38 }

{ @routine $4C4C94 TOSWCollection_CanAdd }
function TOSWCollection.CanAdd(ItemClass: TOSWCollectionItemClass): Boolean;
var
  ExistingClass: TOSWCollectionItemClass;
  Index: Integer;
begin
  Result := True;
  if not ItemClass.CanAddTo(Self) then
  begin
    Result := False;
    Exit;
  end;
  if ItemClass.UniqueItem then
    for Index := 0 to FCount - 1 do
    begin
      if GetItems(Index) is ItemClass then
      begin
        Result := False;
        Break;
      end;
    end;
  if Result then
    for Index := 0 to FCount - 1 do
    begin
      ExistingClass := TOSWCollectionItemClass(GetItems(Index).ClassType);
      if ExistingClass.UniqueItem and ItemClass.InheritsFrom(ExistingClass) then
      begin
        Result := False;
        Break;
      end;
    end;
end;
{ @end $4C4C94 }

// @unit-initialization $4C4D88
// @unit-finalization $4C4D3C
initialization

finalization
  if CollectionItemClasses <> nil then
  begin
    CollectionItemClasses.Free;
    CollectionItemClasses := nil;
  end;

end.
