unit XFont;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWSerializer, OSWBitmapFont, OSWVectorTypes;

type
  TXFontItem = class;
  TXFontCollection = class;

  { InstanceSize 24 }
  TXFontItem = class(TCollectionItem)
  public
    FFont: TOSWBitmapFont; // +C
    FName: string; // +10
    FFontFile: string; // +14
    procedure Assign(Source: TPersistent); override; // @005BD4FC
    constructor Create(Collection: TCollection); override; // @005BD584
    destructor Destroy; override; // @005BD664
    procedure SetName(const Value: string); // @005BD564
    procedure LoadFromStruct(Node: TOSWParserStruct); // @005BD694
    procedure ReloadFont; // @005BDA44
    procedure SaveTostuct(AParserStruct: TOSWParserStruct); // @005BDA74
    property Name: string read FName write SetName;
    property Font: TOSWBitmapFont read FFont;
    property FontFile: string read FFontFile write FFontFile;
  end;

  { InstanceSize 24 }
  TXFontCollection = class(TCollection)
  public
    destructor Destroy; override; // @005BDE28
    constructor Create; // @005BDDEC
    function AddFontItem: TXFontItem; // @005BDE50
    function GetItemByName(AName: string): TXFontItem; // @005BDF00
    function GetFontByName(AName: string): TOSWBitmapFont; // @005BDF8C
    function GetItemByFont(AFont: TOSWBitmapFont): TXFontItem; // @005BDFE4
    function GetFontItem(Index: Integer): TXFontItem; // @005BE02C
    procedure LoadFromFile(const FileName: string); // @005BE040
    procedure LoadFromStream(Stream: TStream); // @005BE0A0
    procedure SaveToFile(const S: string); // @005BE19C
    procedure SaveToStream(Stream: TStream); // @005BE1EC
    procedure ReloadFonts; // @005BE250
    property ItemByName[AName: string]: TXFontItem read GetItemByName; // ?
    property FontByName[AName: string]: TOSWBitmapFont read GetFontByName; // ?
    property ItemByFont[AFont: TOSWBitmapFont]: TXFontItem read GetItemByFont; // ?
    property FontItem[Index: Integer]: TXFontItem read GetFontItem; // ?
  end;


implementation

uses
  OSWApplicationFileIO;


procedure TXFontItem.Assign(Source: TPersistent); {@005BD4FC}
begin
end;

procedure TXFontItem.SetName(const Value: string); {@005BD564}
begin
end;

constructor TXFontItem.Create(Collection: TCollection); {@005BD584}
begin
end;

destructor TXFontItem.Destroy; {@005BD664}
begin
end;

procedure TXFontItem.LoadFromStruct(Node: TOSWParserStruct); {@005BD694}
begin
end;

procedure TXFontItem.ReloadFont;
begin
  if FileStreamExists(FFontFile) then
  begin
    FFont.Material.Texture.Image.LoadFromFile(FFontFile);
    FFont.ReleaseFont;
  end;
end;

procedure TXFontItem.SaveTostuct(AParserStruct: TOSWParserStruct);
var
  I: Integer;
  Member: TFontFamilyMember;
  Node, Child: TOSWParserStruct;
begin
  if AParserStruct <> nil then
  begin
    AParserStruct.DoAsString(FName, 'Name');
    AParserStruct.DoAsString(FFontFile, 'FontFile');
    I := FFont.HSpace;
    AParserStruct.DoAsInteger(I, 'HSpace');
    I := FFont.VSpace;
    AParserStruct.DoAsInteger(I, 'VSpace');
    I := FFont.CharHeight;
    AParserStruct.DoAsInteger(I, 'CharHeight');
    AParserStruct.WriteAsInteger('MaxChar', FFont.GlyphCount);
    if FFont.Family.Count > 0 then
    begin
      Node := AParserStruct.AddChild('Family');
      for I := 0 to FFont.Family.Count - 1 do
      begin
        Child := Node.AddChild('*');
        Member := FFont.Family.Get(I);
        Child.WriteAsString('FontName', Member.FontName);
        Child.WriteAsString('StyleName', Member.StyleName);
      end;
    end;
    FFont.Material.SaveToStruct(AParserStruct.AddChild('Material'));
    AParserStruct.WriteAsString('Material.Texture.Image', FFontFile);
    Node := AParserStruct.AddChild('info');
    for I := 0 to FFont.GlyphCount - 1 do
    begin
      with FFont.GetCharInfo(I)^ do
      begin
        Child := Node.AddChild(IntToStr(I));
        Child.WriteAsInteger('Width', Field0);
        Child.WriteAsInteger('OffsX', Field4);
        Child.WriteAsInteger('OffsY', Field5);
        Child.WriteAsInteger('PixelW', Field2);
        Child.WriteAsInteger('PixelH', Field3);
        Child.WriteAsVector('Rect', Field1, 4);
      end;
    end;
  end;
end;

constructor TXFontCollection.Create; {@005BDDEC}
begin
end;

destructor TXFontCollection.Destroy; {@005BDE28}
begin
end;

function TXFontCollection.AddFontItem: TXFontItem; {@005BDE50}
begin
end;

function TXFontCollection.GetItemByName(AName: string): TXFontItem; {@005BDF00}
begin
end;

function TXFontCollection.GetFontByName(AName: string): TOSWBitmapFont; {@005BDF8C}
begin
end;

function TXFontCollection.GetItemByFont(AFont: TOSWBitmapFont): TXFontItem; {@005BDFE4}
begin
end;

function TXFontCollection.GetFontItem(Index: Integer): TXFontItem; {@005BE02C}
begin
end;

procedure TXFontCollection.LoadFromFile(const FileName: string); {@005BE040}
begin
end;

procedure TXFontCollection.LoadFromStream(Stream: TStream); {@005BE0A0}
begin
end;

procedure TXFontCollection.SaveToFile(const S: string);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(S, fmCreate);
  try
    SaveToStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXFontCollection.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  I: Integer;
begin
  Parser := TOSWParserEx.Create;
  for I := 0 to Count - 1 do
    GetFontItem(I).SaveTostuct(Parser.AddSection(nil, '', '', ''));
  Parser.SaveToStream(Stream);
  Parser.Free;
end;

procedure TXFontCollection.ReloadFonts;
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    GetFontItem(I).ReloadFont;
end;

end.
