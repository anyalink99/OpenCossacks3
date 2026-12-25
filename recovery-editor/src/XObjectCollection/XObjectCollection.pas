unit XObjectCollection;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, XLODActor, XProperty, XLODActorLibrary, OSWVectorTypes;

type
  TXObjectItem = class;
  TXObjectCollection = class;

  { InstanceSize 24 }
  TXObjectItem = class(TCollectionItem)
  public
    FLODActorLibItem: TXLODActorLibItem; // +C
    FProperties: TXProperties; // +10
    FPropertiesFileName: string; // +14
    function GetDisplayName: string; override; // @005880DC
    function GetLODActorLibItem: TXLODActorLibItem; // @0058817C
    function GetLODActorRequest: TXLODActor; // @005881E8
    function GetLODActor: TXLODActor; // @00588214
    function GetLODActorName: string; // @00588244
    function GetLODActorFileName: string; // @0058826C
    procedure SetLODActorLoaded(Value: Boolean); // @0058829C
    function GetLODActorLoaded: Boolean; // @005882C0
    procedure SetProperties(Value: TXProperties); // @005882E0
    function GetProperties: TXProperties; // @005882EC
    function GetPriority: Integer; // @005882F0
    function GetBaseName: string; // @00588304
    function GetRaceName: string; // @0058832C
    function GetCategorieName: string; // @00588354
    procedure SetPriority(Value: Integer); // @0058837C
    procedure SetBaseName(const Value: string); // @0058838C
    procedure SetRaceName(const Value: string); // @005883AC
    procedure SetCategorieName(const Value: string); // @005883CC
    function GetLODActorLibrary: TXLODActorLibrary; // @005883EC
    function GetRace: TCollection; // @005883F8
    constructor Create(Collection: TCollection); override; // @00588400
    destructor Destroy; override; // @005884C0
    procedure Assign(Source: TPersistent); override; // @005884F0
    property LODActorLibItem: TXLODActorLibItem read GetLODActorLibItem;
    property LODActorRequest: TXLODActor read GetLODActorRequest;
    property LODActor: TXLODActor read GetLODActor;
    property LODActorName: string read GetLODActorName;
    property LODActorFileName: string read GetLODActorFileName;
    property LODActorLoaded: Boolean read GetLODActorLoaded write SetLODActorLoaded;
    property Properties: TXProperties read GetProperties write SetProperties;
    property PropertiesFileName: string read FPropertiesFileName write FPropertiesFileName;
    property Priority: Integer read GetPriority write SetPriority;
    property BaseName: string read GetBaseName write SetBaseName;
    property RaceName: string read GetRaceName write SetRaceName;
    property CategorieName: string read GetCategorieName write SetCategorieName;
    property LODActorLibrary: TXLODActorLibrary read GetLODActorLibrary;
    property Race: TCollection read GetRace;
  end;

  { InstanceSize 44 }
  TXObjectCollection = class(TCollection)
  public
    FRace: TCollection; // +18
    FLODActorLibrary: TXLODActorLibrary; // +1C
    FFileName: string; // +20
    FNameIndex: TStringList; // +24
    FIndexDirty: Boolean; // +28
    procedure SetObjectItems(Index: Integer; AObjectItem: TXObjectItem);
    function GetObjectItems(Index: Integer): TXObjectItem; // @00588538
    procedure SetRace(Value: TCollection); // @0058854C
    function GetRaceName: string; // @005885C4
    function GetLODActorLibrary: TXLODActorLibrary; // @005885EC
    procedure SetLODActorLibrary(Value: TXLODActorLibrary); // @005885F0
    constructor Create(ALODActorLibrary: TXLODActorLibrary); // @00588620
    destructor Destroy; override; // @00588694
    function Add: TXObjectItem; // @00588710
    procedure RemoveObjectItem(AObjectItem: TXObjectItem);
    procedure RemoveObjectItemByBaseName(const S: string);
    procedure RemoveObjectItemByIndex(Index: Integer);
    function FindObjectItemID(Index: Integer): TXObjectItem;
    function FindIndexBaseName(const BaseName: string): Integer; // @0058872C
    function FindObjectItemBaseName(const BaseName: string): TXObjectItem; // @0058876C
    procedure GetCategorieStringList(List: TStringList; RaceName: string);
    procedure GetObjectItemsList(List: TList; CategorieName: string);
    procedure SaveToFile(const FileName: string);
    procedure LoadFromFile(const FileName: string); // @0058898C
    procedure LoadFromStream(Stream: TStream); // @005889F8
    procedure SaveToStream(Stream: TStream);
    procedure Load;
    procedure Unload; // @00588C28
    procedure ResetAddr; // @00588C58
    procedure DoRefreshBinTree; // @00588CBC
    procedure RefreshBinTree;
    property LODActorLibrary: TXLODActorLibrary read GetLODActorLibrary write SetLODActorLibrary;
    property Race: TCollection read FRace write SetRace;
    property RaceName: string read GetRaceName;
    property FileName: string read FFileName write FFileName;
    property ObjectItems[Index: Integer]: TXObjectItem read GetObjectItems; // ?
    property IndexDirty: Boolean read FIndexDirty write FIndexDirty; // ?
    property NameIndex: TStringList read FNameIndex write FNameIndex; // ?
  end;


implementation

uses
  OSWApplicationFileIO, OSWSerializer, XMisc;

function TXObjectItem.GetDisplayName: string; {@005880DC}
begin
end;

function TXObjectItem.GetLODActorLibItem: TXLODActorLibItem; {@0058817C}
begin
end;

function TXObjectItem.GetLODActorRequest: TXLODActor; {@005881E8}
begin
end;

function TXObjectItem.GetLODActor: TXLODActor; {@00588214}
begin
end;

function TXObjectItem.GetLODActorName: string; {@00588244}
begin
end;

function TXObjectItem.GetLODActorFileName: string; {@0058826C}
begin
end;

procedure TXObjectItem.SetLODActorLoaded(Value: Boolean); {@0058829C}
begin
end;

function TXObjectItem.GetLODActorLoaded: Boolean; {@005882C0}
begin
end;

procedure TXObjectItem.SetProperties(Value: TXProperties); {@005882E0}
begin
end;

function TXObjectItem.GetProperties: TXProperties; {@005882EC}
begin
end;

function TXObjectItem.GetPriority: Integer; {@005882F0}
begin
end;

function TXObjectItem.GetBaseName: string; {@00588304}
begin
end;

function TXObjectItem.GetRaceName: string; {@0058832C}
begin
end;

function TXObjectItem.GetCategorieName: string; {@00588354}
begin
end;

procedure TXObjectItem.SetPriority(Value: Integer); {@0058837C}
begin
end;

procedure TXObjectItem.SetBaseName(const Value: string); {@0058838C}
begin
end;

procedure TXObjectItem.SetRaceName(const Value: string); {@005883AC}
begin
end;

procedure TXObjectItem.SetCategorieName(const Value: string); {@005883CC}
begin
end;

function TXObjectItem.GetLODActorLibrary: TXLODActorLibrary; {@005883EC}
begin
end;

function TXObjectItem.GetRace: TCollection; {@005883F8}
begin
end;

constructor TXObjectItem.Create(Collection: TCollection); {@00588400}
begin
end;

destructor TXObjectItem.Destroy; {@005884C0}
begin
end;

procedure TXObjectItem.Assign(Source: TPersistent); {@005884F0}
begin
end;

procedure TXObjectCollection.SetObjectItems(Index: Integer; AObjectItem: TXObjectItem);
begin
end;

function TXObjectCollection.GetObjectItems(Index: Integer): TXObjectItem; {@00588538}
begin
end;

procedure TXObjectCollection.SetRace(Value: TCollection); {@0058854C}
begin
end;

function TXObjectCollection.GetRaceName: string; {@005885C4}
begin
end;

function TXObjectCollection.GetLODActorLibrary: TXLODActorLibrary; {@005885EC}
begin
end;

procedure TXObjectCollection.SetLODActorLibrary(Value: TXLODActorLibrary); {@005885F0}
begin
end;

constructor TXObjectCollection.Create(ALODActorLibrary: TXLODActorLibrary); {@00588620}
begin
end;

destructor TXObjectCollection.Destroy; {@00588694}
begin
end;

function TXObjectCollection.Add: TXObjectItem; {@00588710}
begin
end;

procedure TXObjectCollection.RemoveObjectItem(AObjectItem: TXObjectItem);
begin
end;

procedure TXObjectCollection.RemoveObjectItemByBaseName(const S: string);
begin
end;

procedure TXObjectCollection.RemoveObjectItemByIndex(Index: Integer);
begin
end;

function TXObjectCollection.FindObjectItemID(Index: Integer): TXObjectItem;
begin
end;

function TXObjectCollection.FindIndexBaseName(const BaseName: string): Integer; {@0058872C}
begin
end;

function TXObjectCollection.FindObjectItemBaseName(const BaseName: string): TXObjectItem; {@0058876C}
begin
end;

procedure TXObjectCollection.GetCategorieStringList(List: TStringList; RaceName: string);
var
  I: Integer;
begin
  if List <> nil then
  begin
    List.Clear;
    for I := 0 to Count - 1 do
      if SameText(GetObjectItems(I).GetRaceName, RaceName) or (RaceName = '') then
        if List.IndexOf(GetObjectItems(I).GetCategorieName) = -1 then
          List.Add(GetObjectItems(I).GetCategorieName);
  end;
end;

procedure TXObjectCollection.GetObjectItemsList(List: TList; CategorieName: string);
var
  I: Integer;
begin
  if List <> nil then
  begin
    List.Clear;
    for I := 0 to Count - 1 do
      if SameText(GetObjectItems(I).GetCategorieName, CategorieName) then
        if List.IndexOf(GetObjectItems(I)) = -1 then
          List.Add(GetObjectItems(I));
  end;
end;

procedure TXObjectCollection.SaveToFile(const FileName: string);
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

procedure TXObjectCollection.LoadFromFile(const FileName: string); {@0058898C}
begin
end;

procedure TXObjectCollection.LoadFromStream(Stream: TStream); {@005889F8}
begin
end;

procedure TXObjectCollection.SaveToStream(Stream: TStream);
var
  I: Integer;
  Value: string;
  Parser: TOSWParserEx;
  Section, Node: TOSWParserStruct;
begin
  if Stream <> nil then
  begin
    Parser := TOSWParserEx.Create;
    Section := Parser.AddSection(nil, '', '', '');
    for I := 0 to Count - 1 do
    begin
      Node := Section.AddChild(IntToStr(I));
      Value := GetObjectItems(I).FPropertiesFileName;
      Node.DoAsString(Value, 'PropertiesFileName');
    end;
    Parser.SaveToStream(Stream);
    Parser.Free;
  end;
end;

procedure TXObjectCollection.Load;
begin
end;

procedure TXObjectCollection.Unload; {@00588C28}
begin
end;

procedure TXObjectCollection.ResetAddr; {@00588C58}
begin
end;

procedure TXObjectCollection.DoRefreshBinTree; {@00588CBC}
begin
end;

procedure TXObjectCollection.RefreshBinTree;
begin
end;

end.
