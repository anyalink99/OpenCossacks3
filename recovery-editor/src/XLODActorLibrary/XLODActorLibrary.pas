unit XLODActorLibrary;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWMisc, OSWTexture, OSWScene, XMaterialLibraryInterface, XMeshObjectsLibrary, XLODActor, OSWVectorTypes;

type
  TXDummyCollection = class;
  TXLODActorLibItem = class;
  TXLODActorLibrary = class;

  { InstanceSize 160 }
  TXDummyCollection = class(TOSWBaseSceneObject)
  public
    procedure DoRender(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override; // @0057BC68
    procedure RenderChildren(FirstChildIndex, LastChildIndex: Integer; var rci: TRenderContextInfo); override; // @0057BC70
    procedure DoProgress(const ProgressTime: TProgressTimes); override; // @0057BC78
    procedure BuildList(var rci: TRenderContextInfo); override; // @0057BC7C
  end;

  { InstanceSize 32 }
  TXLODActorLibItem = class(TCollectionItem)
  public
    FLODActor: TXLODActor; // +C
    FLODActorFileName: string; // +10
    FPad14: array[0..0] of Byte; // +14
    FHoldRequested: Boolean; // +15
    FMaterialLibraryInterfaceName: string; // +18
    FMaterialLibraryInterfaceItem: TXMaterialLibraryInterfaceItem; // +1C
    procedure SetLODActor(Value: TXLODActor); // @0057BC80
    procedure SetLODActorLoaded(Value: Boolean); // @0057BC94
    function GetLODActorLoaded: Boolean; // @0057BCC0
    function GetLODActorRequested: Boolean; // @0057BCC8
    procedure SetLODActorFileName(const Value: string); // @0057BCD0
    function GetDummyCollection: TXDummyCollection; // @0057BD04
    function GetMaterialLibraryInterfaceCollection: TXMaterialLibraryInterfaceCollection; // @0057BD0C
    procedure SetMaterialLibraryInterfaceName(const Value: string); // @0057BD14
    function GetMaterialLibraryInterface: TXMaterialLibraryInterface; // @0057BD88
    function GetLibActorName: string; // @0057BD98
    procedure SetLibActorName(const Value: string); // @0057BDB4
    constructor Create(Collection: TCollection); override; // @0057BDCC
    destructor Destroy; override; // @0057BEF4
    procedure Assign(Source: TPersistent); override; // @0057BF28
    function Load: Boolean; // @0057BFBC
    procedure Unload; // @0057C018
    procedure UnRequest;
    procedure Request; // @0057C030
    property LODActor: TXLODActor read FLODActor write SetLODActor;
    property LibActorName: string read GetLibActorName write SetLibActorName;
    property LODActorFileName: string read FLODActorFileName write SetLODActorFileName;
    property LODActorLoaded: Boolean read GetLODActorLoaded write SetLODActorLoaded;
    property LODActorRequested: Boolean read GetLODActorRequested;
    property MaterialLibraryInterfaceName: string read FMaterialLibraryInterfaceName write SetMaterialLibraryInterfaceName;
    property MaterialLibraryInterfaceCollection: TXMaterialLibraryInterfaceCollection read GetMaterialLibraryInterfaceCollection;
    property MaterialLibraryInterface: TXMaterialLibraryInterface read GetMaterialLibraryInterface;
    property DummyCollection: TXDummyCollection read GetDummyCollection;
    property HoldRequested: Boolean read FHoldRequested;
    property MaterialLibraryInterfaceItem: TXMaterialLibraryInterfaceItem read FMaterialLibraryInterfaceItem write FMaterialLibraryInterfaceItem; // ?
  end;

  { InstanceSize 48 }
  TXLODActorLibrary = class(TCollection)
  public
    FDummyCollection: TXDummyCollection; // +18
    FMaterialLibraryInterfaceCollection: TXMaterialLibraryInterfaceCollection; // +1C
    FMeshObjectsLibrary: TXMeshObjectsLibrary; // +20
    FNames: TStringList; // +24
    FNamesChanged: Boolean; // +28
    FLevelNames: TStringList; // +2C
    procedure SetLibItems(Index: Integer; ALODActorLibItem: TXLODActorLibItem);
    function GetLibItems(Index: Integer): TXLODActorLibItem; // @0057C040
    procedure SetLibItemsByName(const S: string; ALODActorLibItem: TXLODActorLibItem);
    function GetLibItemsByName(Name: string): TXLODActorLibItem; // @0057C068
    procedure SetDummyCollection(Value: TXDummyCollection); // @0057C0C8
    procedure SetMaterialLibraryInterfaceCollection(Value: TXMaterialLibraryInterfaceCollection); // @0057C108
    constructor Create; // @0057C14C
    destructor Destroy; override; // @0057C1E0
    function Add: TXLODActorLibItem; // @0057C260
    function FindItemID(Index: Integer): TXLODActorLibItem;
    function IndexOfName(const Name: string): Integer; // @0057C27C
    procedure SaveToFile(const FileName: string);
    procedure SaveToStream(Stream: TStream);
    procedure LoadFromFile(const FileName: string); // @0057C4F4
    procedure LoadFromStream(Stream: TStream); // @0057C554
    procedure Load;
    procedure Unload; // @0057C704
    procedure DestroyImposterHandles;
    procedure UnRequest; // @0057C730
    procedure UnloadUnRequested;
    procedure DoRefreshBinTree; // @0057C760
    procedure RefreshBinTree;
    procedure LoadAAGroupsFromFile(const FileName: string); // @0057C7EC
    procedure LoadAAGroupsFromStream(Stream: TStream); // @0057C84C
    procedure ReIndexIngAAGroups; // @0057C928
    function GetLibItemByAAGroups(Item: TXLODActorLibItem; Level: Integer): TXLODActorLibItem; // @0057CA14
    property DummyCollection: TXDummyCollection read FDummyCollection write SetDummyCollection;
    property MaterialLibraryInterfaceCollection: TXMaterialLibraryInterfaceCollection read FMaterialLibraryInterfaceCollection write SetMaterialLibraryInterfaceCollection;
    property MeshObjectsLibrary: TXMeshObjectsLibrary read FMeshObjectsLibrary;
    property LibraryEntries[Index: Integer]: TXLODActorLibItem read GetLibItems; // ?
    property LibraryEntryNamed[Name: string]: TXLODActorLibItem read GetLibItemsByName; // ?
    property LibItemByAAGroups[Item: TXLODActorLibItem; Level: Integer]: TXLODActorLibItem read GetLibItemByAAGroups; // ?
    property LevelNames: TStringList read FLevelNames write FLevelNames; // ?
    property Names: TStringList read FNames write FNames; // ?
    property NamesChanged: Boolean read FNamesChanged write FNamesChanged; // ?
  end;


implementation

uses
  OSWApplicationFileIO, OSWSerializer, XMisc;

procedure TXDummyCollection.DoRender(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); {@0057BC68}
begin
end;

procedure TXDummyCollection.RenderChildren(FirstChildIndex, LastChildIndex: Integer; var rci: TRenderContextInfo); {@0057BC70}
begin
end;

procedure TXDummyCollection.DoProgress(const ProgressTime: TProgressTimes); {@0057BC78}
begin
end;

procedure TXDummyCollection.BuildList(var rci: TRenderContextInfo); {@0057BC7C}
begin
end;

procedure TXLODActorLibItem.SetLODActor(Value: TXLODActor); {@0057BC80}
begin
end;

procedure TXLODActorLibItem.SetLODActorLoaded(Value: Boolean); {@0057BC94}
begin
end;

function TXLODActorLibItem.GetLODActorLoaded: Boolean; {@0057BCC0}
begin
end;

function TXLODActorLibItem.GetLODActorRequested: Boolean; {@0057BCC8}
begin
end;

procedure TXLODActorLibItem.SetLODActorFileName(const Value: string); {@0057BCD0}
begin
end;

function TXLODActorLibItem.GetDummyCollection: TXDummyCollection; {@0057BD04}
begin
end;

function TXLODActorLibItem.GetMaterialLibraryInterfaceCollection: TXMaterialLibraryInterfaceCollection; {@0057BD0C}
begin
end;

procedure TXLODActorLibItem.SetMaterialLibraryInterfaceName(const Value: string); {@0057BD14}
begin
end;

function TXLODActorLibItem.GetMaterialLibraryInterface: TXMaterialLibraryInterface; {@0057BD88}
begin
end;

function TXLODActorLibItem.GetLibActorName: string; {@0057BD98}
begin
end;

procedure TXLODActorLibItem.SetLibActorName(const Value: string); {@0057BDB4}
begin
end;

constructor TXLODActorLibItem.Create(Collection: TCollection); {@0057BDCC}
begin
end;

destructor TXLODActorLibItem.Destroy; {@0057BEF4}
begin
end;

procedure TXLODActorLibItem.Assign(Source: TPersistent); {@0057BF28}
begin
end;

function TXLODActorLibItem.Load: Boolean; {@0057BFBC}
begin
end;

procedure TXLODActorLibItem.Unload; {@0057C018}
begin
end;

procedure TXLODActorLibItem.UnRequest;
begin
end;

procedure TXLODActorLibItem.Request; {@0057C030}
begin
end;

procedure TXLODActorLibrary.SetLibItems(Index: Integer; ALODActorLibItem: TXLODActorLibItem);
begin
end;

function TXLODActorLibrary.GetLibItems(Index: Integer): TXLODActorLibItem; {@0057C040}
begin
end;

procedure TXLODActorLibrary.SetLibItemsByName(const S: string; ALODActorLibItem: TXLODActorLibItem);
begin
end;

function TXLODActorLibrary.GetLibItemsByName(Name: string): TXLODActorLibItem; {@0057C068}
begin
end;

procedure TXLODActorLibrary.SetDummyCollection(Value: TXDummyCollection); {@0057C0C8}
begin
end;

procedure TXLODActorLibrary.SetMaterialLibraryInterfaceCollection(Value: TXMaterialLibraryInterfaceCollection); {@0057C108}
begin
end;

constructor TXLODActorLibrary.Create; {@0057C14C}
begin
end;

destructor TXLODActorLibrary.Destroy; {@0057C1E0}
begin
end;

function TXLODActorLibrary.Add: TXLODActorLibItem; {@0057C260}
begin
end;

function TXLODActorLibrary.FindItemID(Index: Integer): TXLODActorLibItem;
begin
end;

function TXLODActorLibrary.IndexOfName(const Name: string): Integer; {@0057C27C}
begin
end;

procedure TXLODActorLibrary.SaveToFile(const FileName: string);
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

procedure TXLODActorLibrary.SaveToStream(Stream: TStream);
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
      Value := GetLibItems(I).GetLibActorName;
      Section.DoAsString(Value, 'LODActorName');
      Value := GetLibItems(I).FLODActorFileName;
      Section.DoAsString(Value, 'LODActorFileName');
      Value := GetLibItems(I).FMaterialLibraryInterfaceName;
      Section.DoAsString(Value, 'MaterialLibraryInterfaceName');
      Section.WriteAsBoolean('HoldRequested', GetLibItems(I).FHoldRequested);
      if GetLibItems(I).FLODActor.FAAGroup >= 0 then
        Section.WriteAsInteger('AAGroup', GetLibItems(I).FLODActor.FAAGroup);
    end;
    Parser.SaveToStream(Stream);
    Parser.Free;
  end;
end;

procedure TXLODActorLibrary.LoadFromFile(const FileName: string); {@0057C4F4}
begin
end;

procedure TXLODActorLibrary.LoadFromStream(Stream: TStream); {@0057C554}
begin
end;

procedure TXLODActorLibrary.Load;
begin
end;

procedure TXLODActorLibrary.Unload; {@0057C704}
begin
end;

procedure TXLODActorLibrary.DestroyImposterHandles;
begin
end;

procedure TXLODActorLibrary.UnRequest; {@0057C730}
begin
end;

procedure TXLODActorLibrary.UnloadUnRequested;
begin
end;

procedure TXLODActorLibrary.DoRefreshBinTree; {@0057C760}
begin
end;

procedure TXLODActorLibrary.RefreshBinTree;
begin
end;

procedure TXLODActorLibrary.LoadAAGroupsFromFile(const FileName: string); {@0057C7EC}
begin
end;

procedure TXLODActorLibrary.LoadAAGroupsFromStream(Stream: TStream); {@0057C84C}
begin
end;

procedure TXLODActorLibrary.ReIndexIngAAGroups; {@0057C928}
begin
end;

function TXLODActorLibrary.GetLibItemByAAGroups(Item: TXLODActorLibItem; Level: Integer): TXLODActorLibItem; {@0057CA14}
begin
end;

end.
