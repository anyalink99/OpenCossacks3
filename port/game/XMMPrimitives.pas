unit XMMPrimitives;
{$I oc3.inc}

{ Mini map primitive templates (native unit XMMPrimitives, 0x5A1C6C..0x5A2184): a collection of named texture
  rectangles read from the mini map definition node, with the shared material. Ported from this repository's
  decomp/ recovery and checked against the disassembly of the game binary. }

interface

uses Classes, SysUtils, OSWMisc, OSWTexture, OSWVectorTypes, OSWSerializer;

type
  { 0x5A1ACC }
  TXMMPrimitiveItem = class(TCollectionItem)
  public
    Name: AnsiString;                                                   { 0C }
    Left: Single;                                                       { 10 }
    Top: Single;                                                        { 14 }
    Right: Single;                                                      { 18 }
    Bottom: Single;                                                     { 1C }
    Width: Single;                                                      { 20 }
    Height: Single;                                                     { 24 }
    CriticalScale: Single;                                              { 28 }
    CriticalColor: TVector;                                             { 2C..3B (four singles, 0x5A1DB6) }
    NoZoom: Boolean;                                                    { 3C }
    constructor Create(ACollection: TCollection); override;             { 0x5A1C6C }
    destructor Destroy; override;                                       { 0x5A1CA8 }
    function Sub_005A1CD0(Node: TOSWParserStruct): Boolean;             { LoadFromStruct }
  end;

  TXMMPrimitiveCollection = class(TCollection)
  public
    FMaterial: TOSWMaterial;                                            { 18 }
    FMaterialTextureImage: AnsiString;                                  { 1C }
    constructor Create;                                                 { 0x5A1EDC }
    destructor Destroy; override;                                       { 0x5A1F30 }
    function Sub_005A1F60(I: Integer): TXMMPrimitiveItem;               { item }
    function Sub_005A1F74(const AName: AnsiString): TXMMPrimitiveItem;  { by name }
    function Sub_005A1FF4: TXMMPrimitiveItem;                           { add }
    function Sub_005A2028(Node: TOSWParserStruct): Boolean;             { LoadFromStruct }
  end;

implementation

{ ------------------------------------------------------------------ TXMMPrimitiveItem }

constructor TXMMPrimitiveItem.Create(ACollection: TCollection);
begin
  inherited Create(ACollection);
  NoZoom := False;
end;

destructor TXMMPrimitiveItem.Destroy;
begin
  inherited Destroy;
end;

function TXMMPrimitiveItem.Sub_005A1CD0(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if Node = nil then
    Exit;
  Name := Node.Sub_00896BAC('Name', '<noname>');
  Left := Node.Sub_00896B1C('LeftTop.X', 0);
  Top := Node.Sub_00896B1C('LeftTop.Y', 0);
  Right := Node.Sub_00896B1C('RightBottom.X', 0);
  Bottom := Node.Sub_00896B1C('RightBottom.Y', 0);
  Width := Node.Sub_00896B1C('Width', 2);
  Height := Node.Sub_00896B1C('Height', 2);
  CriticalScale := Node.Sub_00896B1C('CriticalScale', 0);
  CriticalColor := Node.Sub_008968D4('CriticalColor', clrTransparent, 4);
  NoZoom := Node.Sub_008967B4('NoZoom', False);
  Result := True;
end;

{ ------------------------------------------------------------------ TXMMPrimitiveCollection }

constructor TXMMPrimitiveCollection.Create;
begin
  inherited Create(TXMMPrimitiveItem);
  FMaterial := TOSWMaterial.Create(nil);
  FMaterialTextureImage := '';
end;

destructor TXMMPrimitiveCollection.Destroy;
begin
  FMaterial.Free;
  inherited Destroy;
end;

function TXMMPrimitiveCollection.Sub_005A1F60(I: Integer): TXMMPrimitiveItem;
begin
  Result := TXMMPrimitiveItem(Items[I]);
end;

function TXMMPrimitiveCollection.Sub_005A1F74(const AName: AnsiString): TXMMPrimitiveItem;
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
  begin
    Result := Sub_005A1F60(I);
    if SameText(Result.Name, AName) then
      Exit;
  end;
  Result := nil;
end;

function TXMMPrimitiveCollection.Sub_005A1FF4: TXMMPrimitiveItem;
begin
  Result := TXMMPrimitiveItem(Add);
  Result.Name := '<noname>';
end;

function TXMMPrimitiveCollection.Sub_005A2028(Node: TOSWParserStruct): Boolean;
var
  L: TOSWParserStruct;
  I: Integer;
begin
  Clear;
  Result := False;
  if Node = nil then
    Exit;
  L := Node.Sub_008959F8('Items');
  if L <> nil then
    for I := 0 to L.Sub_008959B0 - 1 do
      Sub_005A1FF4.Sub_005A1CD0(L.Sub_00895D5C(I));
  FMaterial.Sub_004EEE8C(Node.Sub_008959F8('Material'));
  FMaterialTextureImage := Node.Sub_00896BAC('Material.Texture.Image', '');
  Result := True;
end;

end.
