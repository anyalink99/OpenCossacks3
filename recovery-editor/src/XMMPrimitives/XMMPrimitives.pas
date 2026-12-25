unit XMMPrimitives;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWVectorTypes, OSWSerializer, OSWTexture;

type
  TXMMPrimitiveItem = class;
  TXMMPrimitiveCollection = class;

  { InstanceSize 64 }
  TXMMPrimitiveItem = class(TCollectionItem)
  public
    Name: string; // +C
    Left: Single; // +10
    Top: Single; // +14
    Right: Single; // +18
    Bottom: Single; // +1C
    Width: Single; // +20
    Height: Single; // +24
    CriticalScale: Single; // +28
    CriticalColor: TVector; // +2C
    NoZoom: Boolean; // +3C
    constructor Create(Collection: TCollection); override; // @005BAE00
    destructor Destroy; override; // @005BAE3C
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; // @005BAE64
    function SaveToStruct(Node: TOSWParserStruct): Boolean;
  end;

  { InstanceSize 32 }
  TXMMPrimitiveCollection = class(TCollection)
  public
    FMaterial: TOSWMaterial; // +18
    FMaterialTextureImage: string; // +1C
    constructor Create; virtual; // @005BB1E8
    destructor Destroy; override; // @005BB23C
    function GetItem(Index: Integer): TXMMPrimitiveItem; // @005BB26C
    function GetItemByName(AName: string): TXMMPrimitiveItem; // @005BB280
    function Add: TXMMPrimitiveItem; // @005BB300
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; // @005BB334
    function SaveToStruct(Node: TOSWParserStruct): Boolean;
    procedure SetImageFile(const Value: string);
    property Item[Index: Integer]: TXMMPrimitiveItem read GetItem; // ?
    property ItemByName[AName: string]: TXMMPrimitiveItem read GetItemByName; // ?
    property Material: TOSWMaterial read FMaterial write FMaterial; // ?
    property MaterialTextureImage: string read FMaterialTextureImage write FMaterialTextureImage; // ?
    property ImageFile: string read FMaterialTextureImage write SetImageFile; // ?
  end;


implementation

constructor TXMMPrimitiveItem.Create(Collection: TCollection); {@005BAE00}
begin
end;

destructor TXMMPrimitiveItem.Destroy; {@005BAE3C}
begin
end;

function TXMMPrimitiveItem.LoadFromStruct(Node: TOSWParserStruct): Boolean; {@005BAE64}
begin
end;

function TXMMPrimitiveItem.SaveToStruct(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if Node <> nil then
  begin
    Node.WriteAsString('Name', Name);
    Node.WriteAsSingle('Width', Width);
    Node.WriteAsSingle('Height', Height);
    Node.WriteAsSingle('LeftTop.X', Left);
    Node.WriteAsSingle('LeftTop.Y', Top);
    Node.WriteAsSingle('RightBottom.X', Right);
    Node.WriteAsSingle('RightBottom.Y', Bottom);
    Node.WriteAsSingle('CriticalScale', CriticalScale);
    Node.WriteAsColor('CriticalColor', CriticalColor);
    Node.WriteAsBoolean('NoZoom', NoZoom);
    Result := True;
  end;
end;

constructor TXMMPrimitiveCollection.Create; {@005BB1E8}
begin
end;

destructor TXMMPrimitiveCollection.Destroy; {@005BB23C}
begin
end;

function TXMMPrimitiveCollection.GetItem(Index: Integer): TXMMPrimitiveItem; {@005BB26C}
begin
end;

function TXMMPrimitiveCollection.GetItemByName(AName: string): TXMMPrimitiveItem; {@005BB280}
begin
end;

function TXMMPrimitiveCollection.Add: TXMMPrimitiveItem; {@005BB300}
begin
end;

function TXMMPrimitiveCollection.LoadFromStruct(Node: TOSWParserStruct): Boolean; {@005BB334}
begin
end;

function TXMMPrimitiveCollection.SaveToStruct(Node: TOSWParserStruct): Boolean;
var
  I: Integer;
  Items: TOSWParserStruct;
begin
  Result := False;
  if Node <> nil then
  begin
    Items := Node.AddChild('Items');
    for I := 0 to Count - 1 do
      GetItem(I).SaveToStruct(Items.AddChild('*'));
    FMaterial.SaveToStruct(Node.AddChild('Material'));
    Node.WriteAsString('Material.Texture.Image', FMaterialTextureImage);
    Result := True;
  end;
end;

procedure TXMMPrimitiveCollection.SetImageFile(const Value: string);
begin
  if not SameText(FMaterialTextureImage, Value) then
  begin
    FMaterialTextureImage := Value;
    FMaterial.Texture.Disabled := False;
    FMaterial.Texture.Image.LoadFromFile(FMaterialTextureImage);
  end;
end;

end.
