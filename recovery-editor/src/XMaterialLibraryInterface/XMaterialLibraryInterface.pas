unit XMaterialLibraryInterface;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWPersistentClasses, OSWVectorLists, OSWTexture, OSWVectorTypes;

type
  TXMaterialLibraryInterface = class;
  TXMaterialLibraryInterfaceItem = class;
  TXMaterialLibraryInterfaceCollection = class;

  { InstanceSize 72 }
  TXMaterialLibraryInterface = class(TComponent)
  public
    FTextureNames: TStringList; // +30
    FTextureFlags: TByteList; // +34
    FMaterialLibrary: TOSWMaterialLibrary; // +38
    FFileNameMaterialLibrary: string; // +3C
    FLinkToMaterialLibraryInterface: TXMaterialLibraryInterface; // +40
    FLinkedInterfaces: TPersistentObjectList; // +44
    procedure NotifyMaterialLibraryInterface(P0: Integer); // @009EF31C
    constructor Create(AOwner: TComponent); override; // @009EF3D8
    destructor Destroy; override; // @009EF458
    procedure Assign(Source: TComponent); // @009EF4BC
    function Add(const Name, ImageName: string): TOSWLibMaterial; overload; // @009EF4E4
    function Add(const Name: string): TOSWLibMaterial; overload; // @009EF55C
    function GetAdd(const Name, ImageName: string): TOSWLibMaterial; // @009EF5D0
    function GetLibMaterialName(Index: Integer): string; // @009EF6A0
    function GetLibMaterialIndex(const Name: string): Integer; // @009EF6C8
    procedure Remove(Index: Integer);
    procedure Clear; // @009EF714
    function GetMaterialLib(const Name: string): TOSWLibMaterial; overload; // @009EF740
    function GetMaterialLib(Index: Integer): TOSWLibMaterial; overload; // @009EF74C
    function MaterialLibExists(Index: Integer): Boolean; // @009EF778
    procedure LoadFromFile(const FileName: string); // @009EF79C
    procedure SaveToFile(const FileName: string);
    procedure LoadFromStream(Stream: TStream); // @009EF85C
    procedure SetToStrings(Value: TStrings);
    procedure SaveToStream(Stream: TStream);
    procedure LoadTex; // @009EFF5C
    procedure UnloadTex; // @009EFFC8
    procedure ReloadTex;
    procedure LoadRequestedTex; // @009F0018
    procedure UnloadUnRequestedTex;
    procedure UnRequestTex; // @009F0068
    procedure SetFileNameMaterialLibrary(const Value: string); // @009F009C
    function GetFileNameMaterialLibrary: string; // @009F00C4
    procedure SetMaterialLibrary(AMaterialLibrary: TOSWMaterialLibrary);
    function GetFile(Index: Integer): string;
    function GetLoad(Index: Integer): Boolean;
    procedure SetLinkToMaterialLibraryInterface(Value: TXMaterialLibraryInterface); // @009F00D8
    function GetCountMaterials: Integer; // @009F01A8
    function GetLinked: Boolean; // @009F01BC
    property FileNameMaterialLibrary: string read GetFileNameMaterialLibrary write SetFileNameMaterialLibrary;
    property Linked: Boolean read GetLinked;
    property MaterialLibrary: TOSWMaterialLibrary read FMaterialLibrary;
    property LinkToMaterialLibraryInterface: TXMaterialLibraryInterface read FLinkToMaterialLibraryInterface write SetLinkToMaterialLibraryInterface;
    property CountMaterials: Integer read GetCountMaterials;
    property LibMaterialName[Index: Integer]: string read GetLibMaterialName; // ?
    property LibMaterialIndex[const Name: string]: Integer read GetLibMaterialIndex; // ?
    property LinkedInterfaces: TPersistentObjectList read FLinkedInterfaces write FLinkedInterfaces; // ?
    property TextureFlags: TByteList read FTextureFlags write FTextureFlags; // ?
    property TextureNames: TStringList read FTextureNames write FTextureNames; // ?
  end;

  { InstanceSize 28 }
  TXMaterialLibraryInterfaceItem = class(TCollectionItem)
  public
    FMaterialLibraryInterfaceName: string; // +C
    FMaterialLibraryInterfaceFileName: string; // +10
    FMaterialLibraryInterface: TXMaterialLibraryInterface; // +14
    FMaterialLibraryInterfaceLoaded: Boolean; // +18
    function LoadMatLib: Boolean; // @009F01C8
    procedure UnloadMatLib; // @009F01F4
    procedure UnloadTex; // @009F0204
    procedure ReloadTex;
    procedure UnRequestTex;
    procedure UnloadUnRequestedTex;
    procedure SetMaterialLibraryInterface(Value: TXMaterialLibraryInterface); // @009F0210
    procedure SetMaterialLibraryInterfaceLoaded(Value: Boolean); // @009F021C
    function GetMaterialLibraryInterfaceLoaded: Boolean; // @009F0234
    procedure SetMaterialLibraryInterfaceFileName(const Value: string); // @009F0238
    constructor Create(Collection: TCollection); override; // @009F026C
    destructor Destroy; override; // @009F0350
    procedure Assign(Source: TPersistent); override; // @009F0384
    property MaterialLibraryInterfaceName: string read FMaterialLibraryInterfaceName write FMaterialLibraryInterfaceName;
    property MaterialLibraryInterfaceFileName: string read FMaterialLibraryInterfaceFileName write SetMaterialLibraryInterfaceFileName;
    property MaterialLibraryInterface: TXMaterialLibraryInterface read FMaterialLibraryInterface write SetMaterialLibraryInterface;
    property MaterialLibraryInterfaceLoaded: Boolean read GetMaterialLibraryInterfaceLoaded write SetMaterialLibraryInterfaceLoaded;
  end;

  { InstanceSize 24 }
  TXMaterialLibraryInterfaceCollection = class(TCollection)
  public
    function GetItems(Index: Integer): TXMaterialLibraryInterfaceItem; // @009F03CC
    function GetItemsByName(const Name: string): TXMaterialLibraryInterfaceItem; // @009F03F4
    function GetLibMaterial(LibraryName, MaterialName: string): TOSWLibMaterial; // @009F0480
    class procedure Create; // @009F04F8
    destructor Destroy; override; // @009F0534
    function FindItemID: TXMaterialLibraryInterfaceItem; // @009F0578
    procedure SaveToFile(const FileName: string);
    procedure SaveToStream(Stream: TStream);
    procedure LoadFromFile(const FileName: string); // @009F0728
    procedure LoadFromStream(Stream: TStream); // @009F0788
    procedure LoadColMatLib;
    procedure UnloadColMatLib;
    procedure UnloadColTex;
    procedure ReloadColTex; // @009F08B4
    procedure UnRequestColTex; // @009F08E0
    procedure UnloadUnRequestedColTex;
    property LibMaterial[LibraryName: string; MaterialName: string]: TOSWLibMaterial read GetLibMaterial; // ?
  end;


implementation

uses
  OSWApplicationFileIO, OSWSerializer, XMisc;

procedure TXMaterialLibraryInterface.NotifyMaterialLibraryInterface(P0: Integer); {@009EF31C}
begin
end;

constructor TXMaterialLibraryInterface.Create(AOwner: TComponent); {@009EF3D8}
begin
end;

destructor TXMaterialLibraryInterface.Destroy; {@009EF458}
begin
end;

procedure TXMaterialLibraryInterface.Assign(Source: TComponent); {@009EF4BC}
begin
end;

function TXMaterialLibraryInterface.Add(const Name, ImageName: string): TOSWLibMaterial; {@009EF4E4}
begin
end;

function TXMaterialLibraryInterface.Add(const Name: string): TOSWLibMaterial; {@009EF55C}
begin
end;

function TXMaterialLibraryInterface.GetAdd(const Name, ImageName: string): TOSWLibMaterial; {@009EF5D0}
begin
end;

function TXMaterialLibraryInterface.GetLibMaterialName(Index: Integer): string; {@009EF6A0}
begin
end;

function TXMaterialLibraryInterface.GetLibMaterialIndex(const Name: string): Integer; {@009EF6C8}
begin
end;

procedure TXMaterialLibraryInterface.Remove(Index: Integer);
begin
  if GetMaterialLib(Index) <> nil then
  begin
    FMaterialLibrary.Materials.Delete(Index);
    FTextureNames.Delete(Index);
    FTextureFlags.Delete(Index);
  end;
end;

procedure TXMaterialLibraryInterface.Clear; {@009EF714}
begin
end;

function TXMaterialLibraryInterface.GetMaterialLib(const Name: string): TOSWLibMaterial; {@009EF740}
begin
end;

function TXMaterialLibraryInterface.GetMaterialLib(Index: Integer): TOSWLibMaterial; {@009EF74C}
begin
end;

function TXMaterialLibraryInterface.MaterialLibExists(Index: Integer): Boolean; {@009EF778}
begin
end;

procedure TXMaterialLibraryInterface.LoadFromFile(const FileName: string); {@009EF79C}
begin
end;

procedure TXMaterialLibraryInterface.SaveToFile(const FileName: string);
var
  Stream: TStream;
begin
  if FileCreateValid(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmCreate);
    try
      SaveToStream(Stream);
    finally
      Stream.Free;
    end;
  end;
end;

procedure TXMaterialLibraryInterface.LoadFromStream(Stream: TStream); {@009EF85C}
begin
end;

procedure TXMaterialLibraryInterface.SetToStrings(Value: TStrings);
begin
end;

procedure TXMaterialLibraryInterface.SaveToStream(Stream: TStream);
var
  I: Integer;
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
  Tag: Integer;
  Value: string;
  Vector: TVector;
begin
  Parser := TOSWParserEx.Create;
  for I := 0 to FMaterialLibrary.Materials.Count - 1 do
  begin
    Node := Parser.AddSection(nil, '', '', '');
    Node := Node.AddChild('Material');
    Value := FMaterialLibrary.Materials[I].Name;
    Node.DoAsString(Value, 'name');
    Tag := FMaterialLibrary.Materials[I].Tag;
    Node.DoAsInteger(Tag, 'Tag');
    Value := '[nil]';
    Node.DoAsString(Value, 'Shader');
    Value := FMaterialLibrary.Materials[I].Texture2Name;
    Node.DoAsString(Value, 'Texture2Name');
    Vector := FMaterialLibrary.Materials[I].TextureOffset.AsVector;
    Node.DoAsVector(Vector, 'TextureOffset', 3);
    Vector := FMaterialLibrary.Materials[I].TextureScale.AsVector;
    Node.DoAsVector(Vector, 'TextureScale', 3);
    FMaterialLibrary.Materials[I].ShaderTexEx.SaveToStruct(Node.AddChild('ShaderTexEx'));
    FMaterialLibrary.Materials[I].Material.SaveToStruct(Node);
  end;
  Parser.SaveToStream(Stream);
  Parser.Free;
end;

procedure TXMaterialLibraryInterface.LoadTex; {@009EFF5C}
begin
end;

procedure TXMaterialLibraryInterface.UnloadTex; {@009EFFC8}
begin
end;

procedure TXMaterialLibraryInterface.ReloadTex;
begin
end;

procedure TXMaterialLibraryInterface.LoadRequestedTex; {@009F0018}
begin
end;

procedure TXMaterialLibraryInterface.UnloadUnRequestedTex;
begin
end;

procedure TXMaterialLibraryInterface.UnRequestTex; {@009F0068}
begin
end;

procedure TXMaterialLibraryInterface.SetFileNameMaterialLibrary(const Value: string); {@009F009C}
begin
end;

function TXMaterialLibraryInterface.GetFileNameMaterialLibrary: string; {@009F00C4}
begin
end;

procedure TXMaterialLibraryInterface.SetMaterialLibrary(AMaterialLibrary: TOSWMaterialLibrary);
begin
end;

function TXMaterialLibraryInterface.GetFile(Index: Integer): string;
begin
end;

function TXMaterialLibraryInterface.GetLoad(Index: Integer): Boolean;
begin
end;

procedure TXMaterialLibraryInterface.SetLinkToMaterialLibraryInterface(Value: TXMaterialLibraryInterface); {@009F00D8}
begin
end;

function TXMaterialLibraryInterface.GetCountMaterials: Integer; {@009F01A8}
begin
end;

function TXMaterialLibraryInterface.GetLinked: Boolean; {@009F01BC}
begin
end;

function TXMaterialLibraryInterfaceItem.LoadMatLib: Boolean; {@009F01C8}
begin
end;

procedure TXMaterialLibraryInterfaceItem.UnloadMatLib; {@009F01F4}
begin
end;

procedure TXMaterialLibraryInterfaceItem.UnloadTex; {@009F0204}
begin
end;

procedure TXMaterialLibraryInterfaceItem.ReloadTex;
begin
end;

procedure TXMaterialLibraryInterfaceItem.UnRequestTex;
begin
end;

procedure TXMaterialLibraryInterfaceItem.UnloadUnRequestedTex;
begin
end;

procedure TXMaterialLibraryInterfaceItem.SetMaterialLibraryInterface(Value: TXMaterialLibraryInterface); {@009F0210}
begin
end;

procedure TXMaterialLibraryInterfaceItem.SetMaterialLibraryInterfaceLoaded(Value: Boolean); {@009F021C}
begin
end;

function TXMaterialLibraryInterfaceItem.GetMaterialLibraryInterfaceLoaded: Boolean; {@009F0234}
begin
end;

procedure TXMaterialLibraryInterfaceItem.SetMaterialLibraryInterfaceFileName(const Value: string); {@009F0238}
begin
end;

constructor TXMaterialLibraryInterfaceItem.Create(Collection: TCollection); {@009F026C}
begin
end;

destructor TXMaterialLibraryInterfaceItem.Destroy; {@009F0350}
begin
end;

procedure TXMaterialLibraryInterfaceItem.Assign(Source: TPersistent); {@009F0384}
begin
end;

function TXMaterialLibraryInterfaceCollection.GetItems(Index: Integer): TXMaterialLibraryInterfaceItem; {@009F03CC}
begin
end;

function TXMaterialLibraryInterfaceCollection.GetItemsByName(const Name: string): TXMaterialLibraryInterfaceItem; {@009F03F4}
begin
end;

function TXMaterialLibraryInterfaceCollection.GetLibMaterial(LibraryName, MaterialName: string): TOSWLibMaterial; {@009F0480}
begin
end;

class procedure TXMaterialLibraryInterfaceCollection.Create; {@009F04F8}
begin
end;

destructor TXMaterialLibraryInterfaceCollection.Destroy; {@009F0534}
begin
end;

function TXMaterialLibraryInterfaceCollection.FindItemID: TXMaterialLibraryInterfaceItem; {@009F0578}
begin
end;

procedure TXMaterialLibraryInterfaceCollection.SaveToFile(const FileName: string);
var
  Stream: TStream;
begin
  if FileCreateValid(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmCreate);
    try
      SaveToStream(Stream);
    finally
      Stream.Free;
    end;
  end;
end;

procedure TXMaterialLibraryInterfaceCollection.SaveToStream(Stream: TStream);
var
  I: Integer;
  Parser: TOSWParserEx;
  Section: TOSWParserStruct;
  Value: string;
begin
  if Stream <> nil then
  begin
    Parser := TOSWParserEx.Create;
    for I := 0 to Count - 1 do
    begin
      Section := Parser.AddSection(nil, '', '', '');
      Value := GetItems(I).FMaterialLibraryInterfaceName;
      Section.DoAsString(Value, 'MaterialLibraryInterfaceName=%s');
      Value := GetItems(I).FMaterialLibraryInterfaceFileName;
      Section.DoAsString(Value, 'MaterialLibraryInterfaceFileName=%s');
    end;
    Parser.SaveToStream(Stream);
    Parser.Free;
  end;
end;

procedure TXMaterialLibraryInterfaceCollection.LoadFromFile(const FileName: string); {@009F0728}
begin
end;

procedure TXMaterialLibraryInterfaceCollection.LoadFromStream(Stream: TStream); {@009F0788}
begin
end;

procedure TXMaterialLibraryInterfaceCollection.LoadColMatLib;
begin
end;

procedure TXMaterialLibraryInterfaceCollection.UnloadColMatLib;
begin
end;

procedure TXMaterialLibraryInterfaceCollection.UnloadColTex;
begin
end;

procedure TXMaterialLibraryInterfaceCollection.ReloadColTex; {@009F08B4}
begin
end;

procedure TXMaterialLibraryInterfaceCollection.UnRequestColTex; {@009F08E0}
begin
end;

procedure TXMaterialLibraryInterfaceCollection.UnloadUnRequestedColTex;
begin
end;

end.
