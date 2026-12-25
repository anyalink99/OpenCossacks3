unit XCursor;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWSerializer, OSWTexture, OSWHUDObjects, XViewer, OSWVectorTypes;

type
  TXCursorItem = class;
  TXCursorsCollection = class;
  TXCursorLayer = class;

  { InstanceSize 52 }
  TXCursorItem = class(TCollectionItem)
  public
    FCursor: Integer; // +C
    FName: string; // +10
    FFileIcon: string; // +14
    FFileTexture: string; // +18
    FMaterial: TOSWLibMaterial; // +1C
    FCursorWidth: Integer; // +20
    FCursorHeight: Integer; // +24
    FSpotX: Integer; // +28
    FSpotY: Integer; // +2C
    FHandle: HCURSOR; // +30
    procedure Assign(Source: TPersistent); override; // @005BFA88
    constructor Create(Collection: TCollection); override; // @005BFAE8
    destructor Destroy; override; // @005BFB64
    function LoadCursorFromFile(const S: string): HICON;
    procedure ReloadCursor; // @005BFB9C
    procedure LoadFromStruct(Node: TOSWParserStruct); // @005BFE88
    procedure SaveTostuct(Node: TOSWParserStruct);
    property Name: string read FName write FName;
    property FileIcon: string read FFileIcon write FFileIcon;
    property FileTexture: string read FFileTexture write FFileTexture;
    property Cursor: Integer read FCursor write FCursor;
    property Material: TOSWLibMaterial read FMaterial;
    property CursorWidth: Integer read FCursorWidth write FCursorWidth;
    property CursorHeight: Integer read FCursorHeight write FCursorHeight;
    property SpotX: Integer read FSpotX write FSpotX;
    property SpotY: Integer read FSpotY write FSpotY;
    property Handle: HCURSOR read FHandle write FHandle; // ?
  end;

  { InstanceSize 36 }
  TXCursorsCollection = class(TCollection)
  public
    FFileName: string; // +18
    FUseIconCursors: Boolean; // +1C
    FMaterialLibrary: TOSWMaterialLibrary; // +20
    function AddCursorItem: TXCursorItem; // @005C0124
    constructor Create; // @005C0214
    destructor Destroy; override; // @005C026C
    function GetCursorItem(Index: Integer): TXCursorItem; // @005C02A0
    procedure SetUseIconCursors(Value: Boolean); // @005C02B4
    function GetItemByCursor(ACursorIndex: Integer): TXCursorItem; // @005C02B8
    function GetItemByName(AName: string): TXCursorItem; // @005C0300
    procedure LoadFromFile(const AFileName: string); // @005C038C
    procedure LoadFromStream(Stream: TStream); // @005C03F8
    procedure SaveToFile(const FileName: string);
    procedure SaveToStream(Stream: TStream);
    property FileName: string read FFileName write FFileName;
    property UseIconCursors: Boolean read FUseIconCursors write SetUseIconCursors;
    property CursorItem[Index: Integer]: TXCursorItem read GetCursorItem; // ?
    property ItemByCursor[ACursorIndex: Integer]: TXCursorItem read GetItemByCursor; // ?
    property ItemByName[AName: string]: TXCursorItem read GetItemByName; // ?
    property MaterialLibrary: TOSWMaterialLibrary read FMaterialLibrary write FMaterialLibrary; // ?
  end;

  { InstanceSize 408 }
  TXCursorLayer = class(TOSWHUDSprite)
  public
    FCursorIndex: Integer; // +188
    FViewer: TObject; // +18C
    FEnabled: Boolean; // +190
    FCursors: TXCursorsCollection; // +194
    constructor Create(AOwner: TComponent); override; // @005C05F4
    procedure MouseMove(Index, Index2: Integer); // @005C065C
    procedure SetCursor(Value: Integer); // @005C0678
    procedure SetCursorCollection(Value: TXCursorsCollection); // @005C068C
    procedure SetShowCursor(Value: Boolean); // @005C0698
    procedure SetViewer(Value: TXViewer); // @005C06AC
    procedure UpdateCursor; // @005C06B8
    property CursorIndex: Integer read FCursorIndex write FCursorIndex; // ?
    property Cursors: TXCursorsCollection read FCursors write FCursors; // ?
    property Enabled: Boolean read FEnabled write FEnabled; // ?
    property Viewer: TObject read FViewer write FViewer; // ?
    property Cursor: Integer read FCursorIndex write SetCursor; // ?
    property CursorCollection: TXCursorsCollection read FCursors write SetCursorCollection; // ?
    property ShowCursor: Boolean read FEnabled write SetShowCursor; // ?
  end;


implementation

uses
  OSWApplicationFileIO;

procedure TXCursorItem.Assign(Source: TPersistent); {@005BFA88}
begin
end;

constructor TXCursorItem.Create(Collection: TCollection); {@005BFAE8}
begin
end;

destructor TXCursorItem.Destroy; {@005BFB64}
begin
end;

function TXCursorItem.LoadCursorFromFile(const S: string): HICON;
begin
end;

procedure TXCursorItem.ReloadCursor; {@005BFB9C}
begin
end;

procedure TXCursorItem.LoadFromStruct(Node: TOSWParserStruct); {@005BFE88}
begin
end;

procedure TXCursorItem.SaveTostuct(Node: TOSWParserStruct);
begin
  if Node <> nil then
  begin
    Node.DoAsString(FName, 'Name');
    Node.DoAsInteger(FCursor, 'Index');
    Node.DoAsInteger(FCursorWidth, 'CurWidth');
    Node.DoAsInteger(FCursorHeight, 'CurHeight');
    Node.DoAsString(FFileIcon, 'FileIcon');
    Node.DoAsString(FFileTexture, 'FileTexture');
    Node.WriteAsInteger('SpotX', FSpotX);
    Node.WriteAsInteger('SpotY', FSpotY);
    FMaterial.Material.SaveToStruct(Node.AddChild('TextureMaterial'));
  end;
end;

function TXCursorsCollection.AddCursorItem: TXCursorItem; {@005C0124}
begin
end;

constructor TXCursorsCollection.Create; {@005C0214}
begin
end;

destructor TXCursorsCollection.Destroy; {@005C026C}
begin
end;

function TXCursorsCollection.GetCursorItem(Index: Integer): TXCursorItem; {@005C02A0}
begin
end;

procedure TXCursorsCollection.SetUseIconCursors(Value: Boolean); {@005C02B4}
begin
end;

function TXCursorsCollection.GetItemByCursor(ACursorIndex: Integer): TXCursorItem; {@005C02B8}
begin
end;

function TXCursorsCollection.GetItemByName(AName: string): TXCursorItem; {@005C0300}
begin
end;

procedure TXCursorsCollection.LoadFromFile(const AFileName: string); {@005C038C}
begin
end;

procedure TXCursorsCollection.LoadFromStream(Stream: TStream); {@005C03F8}
begin
end;

procedure TXCursorsCollection.SaveToFile(const FileName: string);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(FileName, fmCreate);
  try
    SaveToStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXCursorsCollection.SaveToStream(Stream: TStream);
var
  I: Integer;
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
begin
  Parser := TOSWParserEx.Create;
  Node := Parser.AddSection(nil, '', '', '');
  Node.DoAsBoolean(FUseIconCursors, 'UseIconCursors');
  Node := Node.AddChild('Cursors');
  for I := 0 to Count - 1 do
    GetCursorItem(I).SaveTostuct(Node.AddChild('*'));
  Parser.SaveToStream(Stream);
  Parser.Free;
end;

constructor TXCursorLayer.Create(AOwner: TComponent); {@005C05F4}
begin
end;

procedure TXCursorLayer.MouseMove(Index, Index2: Integer); {@005C065C}
begin
end;

procedure TXCursorLayer.SetCursor(Value: Integer); {@005C0678}
begin
end;

procedure TXCursorLayer.SetCursorCollection(Value: TXCursorsCollection); {@005C068C}
begin
end;

procedure TXCursorLayer.SetShowCursor(Value: Boolean); {@005C0698}
begin
end;

procedure TXCursorLayer.SetViewer(Value: TXViewer); {@005C06AC}
begin
end;

procedure TXCursorLayer.UpdateCursor; {@005C06B8}
begin
end;

end.
