unit XMMPrimitives;

interface

uses Classes, OSWGeometry, OSWSerializer, OSWTexture;

type
  TXMMPrimitiveItem = class(TCollectionItem) // @size $40
  public
    Name: AnsiString; // @offset $0C
    Left: Single; // @offset $10
    Top: Single; // @offset $14
    Right: Single; // @offset $18
    Bottom: Single; // @offset $1C
    Width: Single; // @offset $20
    Height: Single; // @offset $24
    CriticalScale: Single; // @offset $28
    CriticalColor: TVector; // @offset $2C
    NoZoom: Boolean; // @offset $3C
    constructor Create(Collection: TCollection); override; // @addr $5A1C6C @slot $1C
    destructor Destroy; override; // @addr $5A1CA8
    function SaveToStruct(Node: TOSWParserStruct): Boolean; // @unbound
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; // @addr $5A1CD0
  end;

  TXMMPrimitiveCollection = class(TCollection) // @size $20
  public
    Material: TOSWMaterial; // @offset $18
    ImagePath: AnsiString; // @offset $1C
    constructor Create; virtual; // @addr $5A1EDC @slot $28
    destructor Destroy; override; // @addr $5A1F30
    function GetItem(Index: Integer): TXMMPrimitiveItem; // @addr $5A1F60
    procedure SetImageFile(const FileName: AnsiString); // @unbound
    function GetItemByName(Name: AnsiString): TXMMPrimitiveItem; // @addr $5A1F74
    function Add: TXMMPrimitiveItem; // @addr $5A1FF4
    function SaveToStruct(Node: TOSWParserStruct): Boolean; // @unbound
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; // @addr $5A2028
  end;

implementation

uses SysUtils;

{ @routine $5A1C6C TXMMPrimitiveItem_Create }
constructor TXMMPrimitiveItem.Create(Collection: TCollection);
begin
  inherited Create(Collection);
  NoZoom := False;
end;
{ @end $5A1C6C }

{ @routine $5A1CA8 TXMMPrimitiveItem_Destroy }
destructor TXMMPrimitiveItem.Destroy;
begin
  inherited Destroy;
end;
{ @end $5A1CA8 }

{ @routine $5A1CD0 TXMMPrimitiveItem_LoadFromStruct }
function TXMMPrimitiveItem.LoadFromStruct(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if Assigned(Node) then
  begin
    Name := Node.ReadAsString('Name', '<noname>');
    Left := Node.ReadAsSingle('LeftTop.X', 0);
    Top := Node.ReadAsSingle('LeftTop.Y', 0);
    Right := Node.ReadAsSingle('RightBottom.X', 0);
    Bottom := Node.ReadAsSingle('RightBottom.Y', 0);
    Width := Node.ReadAsSingle('Width', 2);
    Height := Node.ReadAsSingle('Height', 2);
    CriticalScale := Node.ReadAsSingle('CriticalScale', 0);
    CriticalColor := Node.ReadAsColor('CriticalColor', clrTransparent, 4);
    NoZoom := Node.ReadAsBoolean('NoZoom', False);
    Result := True;
  end;
end;
{ @end $5A1CD0 }

function TXMMPrimitiveItem.SaveToStruct(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if Node = nil then Exit;
  Node.WriteAsString('Name', Self.Name);
  Node.WriteAsSingle('Width', Width);
  Node.WriteAsSingle('Height', Height);
  Node.WriteAsSingle('LeftTop.X', Left);
  Node.WriteAsSingle('LeftTop.Y', Top);
  Node.WriteAsSingle('RightBottom.X', Right);
  Node.WriteAsSingle('RightBottom.Y', Bottom);
  Node.WriteAsSingle('CriticalScale', CriticalScale);
  Node.WriteAsColor('CriticalColor', CriticalColor, 4);
  Node.WriteAsBoolean('NoZoom', NoZoom);
  Result := True;
end;

{ @routine $5A1EDC TXMMPrimitiveCollection_Create }
constructor TXMMPrimitiveCollection.Create;
begin
  inherited Create(TXMMPrimitiveItem);
  Material := TOSWMaterial.Create(nil);
  ImagePath := '';
end;
{ @end $5A1EDC }

{ @routine $5A1F30 TXMMPrimitiveCollection_Destroy }
destructor TXMMPrimitiveCollection.Destroy;
begin
  Material.Free;
  inherited Destroy;
end;
{ @end $5A1F30 }

{ @routine $5A1F60 TXMMPrimitiveCollection_GetItem }
function TXMMPrimitiveCollection.GetItem(Index: Integer): TXMMPrimitiveItem;
begin
  Result := TXMMPrimitiveItem(Items[Index]);
end;
{ @end $5A1F60 }

{ @routine $5A1F74 TXMMPrimitiveCollection_GetItemByName }
function TXMMPrimitiveCollection.GetItemByName(Name: AnsiString): TXMMPrimitiveItem;
var
  Index: Integer;
begin
  for Index := 0 to Count - 1 do
  begin
    Result := GetItem(Index);
    if SameText(Result.Name, Name) then Exit;
  end;
  Result := nil;
end;
{ @end $5A1F74 }

{ @routine $5A1FF4 TXMMPrimitiveCollection_Add }
function TXMMPrimitiveCollection.Add: TXMMPrimitiveItem;
begin
  Result := TXMMPrimitiveItem(inherited Add);
  Result.Name := '<noname>';
end;
{ @end $5A1FF4 }

{ @routine $5A2028 TXMMPrimitiveCollection_LoadFromStruct }
function TXMMPrimitiveCollection.LoadFromStruct(Node: TOSWParserStruct): Boolean;
var
  ItemsNode: TOSWParserStruct;
  Index: Integer;
begin
  Clear;
  Result := False;
  if Node = nil then Exit;
  ItemsNode := Node.GetChild('Items');
  if ItemsNode <> nil then
    for Index := 0 to ItemsNode.GetCount - 1 do
      Add.LoadFromStruct(ItemsNode.GetChildByIndex(Index));
  Material.LoadFromStruct(Node.GetChild('Material'));
  ImagePath := Node.ReadAsString('Material.Texture.Image', '');
  Result := True;
end;
{ @end $5A2028 }

function TXMMPrimitiveCollection.SaveToStruct(Node: TOSWParserStruct): Boolean;
var
  ItemsNode: TOSWParserStruct;
  Index: Integer;
begin
  Result := False;
  if Node = nil then Exit;
  ItemsNode := Node.AddChild('Items');
  for Index := 0 to Self.Count - 1 do
    Self.GetItem(Index).SaveToStruct(ItemsNode.AddChild('*'));
  Material.SaveToStruct(Node.AddChild('Material'));
  Node.WriteAsString('Material.Texture.Image', ImagePath);
  Result := True;
end;

procedure TXMMPrimitiveCollection.SetImageFile(const FileName: AnsiString);
begin
  if not SameText(ImagePath, FileName) then
  begin
    ImagePath := FileName;
    Material.GetTexture.Disabled := False;
    Material.GetTexture.Image.LoadFromFile(ImagePath);
  end;
end;

// @unit-initialization $5A217C
// @unit-finalization $5A214C
initialization
end.
