unit XCollisionTags;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWVectorTypes;

type
  TXTileCollisionTag = class;
  TXAngleCollisionTag = class;
  TXTileCollisionTagCollection = class;
  TXAngleCollisionTagCollection = class;

  { InstanceSize 20 }
  TXTileCollisionTag = class(TCollectionItem)
  public
    FTileBlock: string; // +C
    FTag: Integer; // +10
    constructor Create(Collection: TCollection); override; // @005F7410
    destructor Destroy; override; // @005F7454
    procedure Assign(Source: TPersistent); override; // @005F747C
    property TileBlock: string read FTileBlock write FTileBlock;
    property Tag: Integer read FTag write FTag;
  end;

  { InstanceSize 24 }
  TXAngleCollisionTag = class(TCollectionItem)
  public
    FStartAngle: Single; // +C
    FEndAngle: Single; // +10
    FTag: Integer; // +14
    constructor Create(Collection: TCollection); override; // @005F74AC
    destructor Destroy; override; // @005F74F0
    procedure Assign(Source: TPersistent); override; // @005F7518
    property StartAngle: Single read FStartAngle write FStartAngle;
    property EndAngle: Single read FEndAngle write FEndAngle;
    property Tag: Integer read FTag write FTag;
  end;

  { InstanceSize 28 }
  TXTileCollisionTagCollection = class(TCollection)
  public
    FFileName: string; // +18
    constructor Create; // @005F7548
    destructor Destroy; override; // @005F758C
    procedure Assign(Source: TPersistent);
    function AddTileCollisionTag: TXTileCollisionTag; // @005F75B4
    procedure DeleteTileCollisionTag(AValue: Word);
    function TagExists(Index: Integer): Boolean;
    function GetTileCollisionTag(Index: Integer): TXTileCollisionTag;
    function GetTagByTileBlock(Name: string): Integer; // @005F75E8
    procedure LoadFromFile(const FileName: string); // @005F7678
    procedure LoadFromStream(Stream: TStream); // @005F76E4
    procedure SaveToFile(const FileName: string);
    procedure SaveToStream(Stream: TStream);
    property FileName: string read FFileName write FFileName;
    property TileCollisionTag[Index: Integer]: TXTileCollisionTag read GetTileCollisionTag; // ?
    property TagByTileBlock[Name: string]: Integer read GetTagByTileBlock; // ?
  end;

  { InstanceSize 28 }
  TXAngleCollisionTagCollection = class(TCollection)
  public
    FFileName: string; // +18
    constructor Create; // @005F7888
    destructor Destroy; override; // @005F78CC
    procedure Assign(Source: TPersistent);
    function AddAngleCollisionTag: TXAngleCollisionTag; // @005F78F4
    procedure DeleteAngleCollisionTag(Index: Integer); // @005F7900
    function GetAngleCollisionTag(Index: Integer): TXAngleCollisionTag; // @005F7924
    function TagExists(Tag: Integer): Boolean; // @005F794C
    function GetTagByAngle(Angle: Single): Integer; // @005F798C
    procedure LoadFromFile(const FileName: string); // @005F79F4
    procedure LoadFromStream(Stream: TStream); // @005F7A60
    procedure SaveToFile(const FileName: string); // @005F7B28
    procedure SaveToStream(Stream: TStream); // @005F7B78
    property FileName: string read FFileName write FFileName;
    property AngleCollisionTag[Index: Integer]: TXAngleCollisionTag read GetAngleCollisionTag; // ?
    property TagByAngle[Angle: Single]: Integer read GetTagByAngle; // ?
  end;


implementation

uses
  OSWApplicationFileIO, OSWSerializer;

constructor TXTileCollisionTag.Create(Collection: TCollection); {@005F7410}
begin
end;

destructor TXTileCollisionTag.Destroy; {@005F7454}
begin
end;

procedure TXTileCollisionTag.Assign(Source: TPersistent); {@005F747C}
begin
end;

constructor TXAngleCollisionTag.Create(Collection: TCollection); {@005F74AC}
begin
end;

destructor TXAngleCollisionTag.Destroy; {@005F74F0}
begin
end;

procedure TXAngleCollisionTag.Assign(Source: TPersistent); {@005F7518}
begin
end;

constructor TXTileCollisionTagCollection.Create; {@005F7548}
begin
end;

destructor TXTileCollisionTagCollection.Destroy; {@005F758C}
begin
end;

procedure TXTileCollisionTagCollection.Assign(Source: TPersistent);
begin
end;

function TXTileCollisionTagCollection.AddTileCollisionTag: TXTileCollisionTag; {@005F75B4}
begin
end;

procedure TXTileCollisionTagCollection.DeleteTileCollisionTag(AValue: Word);
begin
end;

function TXTileCollisionTagCollection.TagExists(Index: Integer): Boolean;
begin
end;

function TXTileCollisionTagCollection.GetTileCollisionTag(Index: Integer): TXTileCollisionTag;
begin
  if (Index >= 0) and (Index < Count) then
    Result := TXTileCollisionTag(inherited Items[Index])
  else
    Result := nil;
end;

function TXTileCollisionTagCollection.GetTagByTileBlock(Name: string): Integer; {@005F75E8}
begin
end;

procedure TXTileCollisionTagCollection.LoadFromFile(const FileName: string); {@005F7678}
begin
end;

procedure TXTileCollisionTagCollection.LoadFromStream(Stream: TStream); {@005F76E4}
begin
end;

procedure TXTileCollisionTagCollection.SaveToFile(const FileName: string);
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

procedure TXTileCollisionTagCollection.SaveToStream(Stream: TStream);
var
  I: Integer;
  Parser: TOSWParserEx;
  Section: TOSWParserStruct;
  Tag: TXTileCollisionTag;
begin
  Parser := TOSWParserEx.Create;
  for I := 0 to Count - 1 do
  begin
    Tag := GetTileCollisionTag(I);
    Section := Parser.AddSection(nil, '', '', '');
    Section.DoAsString(Tag.FTileBlock, 'TileBlock');
    Section.DoAsInteger(Tag.FTag, 'Tag');
  end;
  Parser.SaveToStream(Stream);
  Parser.Free;
end;

constructor TXAngleCollisionTagCollection.Create; {@005F7888}
begin
end;

destructor TXAngleCollisionTagCollection.Destroy; {@005F78CC}
begin
end;

procedure TXAngleCollisionTagCollection.Assign(Source: TPersistent);
begin
end;

function TXAngleCollisionTagCollection.AddAngleCollisionTag: TXAngleCollisionTag; {@005F78F4}
begin
end;

procedure TXAngleCollisionTagCollection.DeleteAngleCollisionTag(Index: Integer); {@005F7900}
begin
end;

function TXAngleCollisionTagCollection.GetAngleCollisionTag(Index: Integer): TXAngleCollisionTag; {@005F7924}
begin
end;

function TXAngleCollisionTagCollection.TagExists(Tag: Integer): Boolean; {@005F794C}
begin
end;

function TXAngleCollisionTagCollection.GetTagByAngle(Angle: Single): Integer; {@005F798C}
begin
end;

procedure TXAngleCollisionTagCollection.LoadFromFile(const FileName: string); {@005F79F4}
begin
end;

procedure TXAngleCollisionTagCollection.LoadFromStream(Stream: TStream); {@005F7A60}
begin
end;

procedure TXAngleCollisionTagCollection.SaveToFile(const FileName: string); {@005F7B28}
begin
end;

procedure TXAngleCollisionTagCollection.SaveToStream(Stream: TStream); {@005F7B78}
begin
end;

end.
