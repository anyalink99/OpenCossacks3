unit XFont;

interface

uses Classes, OSWBitmapFont, OSWGeometry, OSWSerializer, SysUtils;

type
  TXFontItem = class;

  TXFontItem = class(TCollectionItem) // @size $18
  public
    constructor Create(Collection: TCollection); override; // @addr $5A4160
    procedure Assign(Source: TPersistent); override; // @addr $5A40D8
  public
    FFont: TOSWBitmapFont; // @offset $0C
    FName: AnsiString; // @offset $10
    FFontFile: AnsiString; // @offset $14
    destructor Destroy; override; // @addr $5A4240
    procedure SetName(const Value: AnsiString); // @addr $5A4140
    procedure ReloadFont; // @unbound
    procedure LoadFromStruct(Parser: TOSWParserStruct); // @addr $5A4270
    procedure SaveToStuct(Node: TOSWParserStruct); // @unbound
  published
    property Name: AnsiString read FName write SetName;
    property Font: TOSWBitmapFont read FFont;
    property FontFile: AnsiString read FFontFile write FFontFile;
  end;

  TXFontCollection = class(TCollection) // @size $18
  public
    procedure ReloadFonts; // @unbound
    procedure LoadFromFile(const FileName: AnsiString); // @addr $5A4874
    procedure SaveToFile(const FileName: AnsiString); // @unbound
    procedure SaveToStream(Stream: TStream); // @unbound
    function GetFontItem(Index: Integer): TXFontItem; // @addr $5A4860
    constructor Create; // @addr $5A4620
    function GetItemByName(Name: AnsiString): TXFontItem; // @addr $5A4734
    destructor Destroy; override; // @addr $5A465C
    procedure Assign(Source: TPersistent); override; // @addr $5A4710
    function AddFontItem: TXFontItem; // @addr $5A4684
    function GetFontByName(Name: AnsiString): TOSWBitmapFont; // @addr $5A47C0
    function GetItemByFont(Font: TOSWBitmapFont): TXFontItem; // @addr $5A4818
    procedure LoadFromStream(Stream: TStream); // @addr $5A48D4
  end;

implementation

uses OSWTexture, OSWApplicationFileIO, OSWMisc;
{ @routine $5A40D8 TXFontItem_Assign }
procedure TXFontItem.Assign(Source: TPersistent);
begin
  if Source is TXFontItem then
    with TXFontItem(Source) do
    begin
      Self.SetName(FName);
      Self.FFontFile := FFontFile;
      if Font <> nil then
      begin
        if Self.Font = nil then Self.FFont := TOSWBitmapFont.Create(nil);
        Self.Font.Assign(Font);
      end
      else FreeAndNil(Self.FFont);
    end;
end;
{ @end $5A40D8 }

{ @routine $5A4140 TXFontItem_SetName }
procedure TXFontItem.SetName(const Value: AnsiString);
begin
  FName := Value;
  if Font <> nil then
    Font.FFontName := Value;
end;
{ @end $5A4140 }

{ @routine $5A4160 TXFontItem_Create }
constructor TXFontItem.Create(Collection: TCollection);
begin
  inherited Create(Collection);
  FFont := TOSWBitmapFont.Create(nil);
  Font.FMaterial.BlendingMode := bmTransparency;
  Font.FMaterial.GetTexture.SetDisabled(False);
  Font.FMaterial.GetTexture.SetTextureMode(tmModulate);
  Font.FMaterial.GetTexture.SetMagFilter(maNearest);
  Font.FMaterial.GetTexture.SetMinFilter(miNearest);
  Font.FMaterial.FaceCulling := fcNoCull;
  Font.FMaterial.FrontProperties.Diffuse.SetColorVector(clrWhite);
  Font.FMaterial.BackProperties.Diffuse.SetColorVector(clrWhite);
end;
{ @end $5A4160 }

{ @routine $5A4240 TXFontItem_Destroy }
destructor TXFontItem.Destroy;
begin
  Font.Free;
  inherited Destroy;
end;
{ @end $5A4240 }

{ @routine $5A4270 TXFontItem_LoadFromStruct }
procedure TXFontItem.LoadFromStruct(Parser: TOSWParserStruct);
var
  I, CharCode: Integer;
  Member: TFontFamilyMember;
  Node, Child: TOSWParserStruct;
  Info: POSWCharInfo;
begin
  if Parser <> nil then
  begin
    Parser.DoAsString(FName, 'Name');
    Font.FFontName := FName;
    Parser.DoAsString(FFontFile, 'FontFile');
    if Parser.DoAsInteger(I, 'HSpace') then Font.HSpace := I;
    if Parser.DoAsInteger(I, 'VSpace') then Font.VSpace := I;
    if Parser.DoAsInteger(I, 'CharHeight') then Font.FFontHeight := I;
    if Parser.DoAsInteger(I, 'MaxChar') then Font.MaxChar := I;
    Font.FFamily.Clear;
    Node := Parser.GetChild('Family');
    if Node <> nil then
      for I := 0 to Node.GetCount - 1 do
      begin
        Child := Node.GetChildByIndex(I);
        Member := Font.FFamily.Add;
        Member.FFontName := Child.ReadAsString('FontName', '');
        Member.FStyleName := Child.ReadAsString('StyleName', '');
      end;
    Font.FMaterial.LoadFromStruct(Parser.GetChild('Material'));
    Node := Parser.GetChild('info');
    if Node <> nil then
      for I := 0 to Node.GetCount - 1 do
      begin
        Child := Node.GetChildByIndex(I);
        CharCode := StrToIntDef(Child.Name, -1);
        Info := Font.CharInfo[CharCode];
        if Info = nil then Continue;
        Info.Width := Child.ReadAsInteger('Width', 0);
        Info.OffsX := Child.ReadAsInteger('OffsX', 0);
        Info.OffsY := Child.ReadAsInteger('OffsY', 0);
        Info.PixelW := Child.ReadAsInteger('PixelW', 0);
        Info.PixelH := Child.ReadAsInteger('PixelH', 0);
        Info.Rect := Child.ReadAsVector('Rect', NullHmgVector, 4);
      end;
  end;
end;
{ @end $5A4270 }

procedure TXFontItem.ReloadFont;
begin
  if FileStreamExists(FFontFile) then
  begin
    FFont.FMaterial.GetTexture.Image.LoadFromFile(FFontFile);
    FFont.ReleaseFont;
  end;
end;

procedure TXFontItem.SaveToStuct(Node: TOSWParserStruct);
var
  I: Integer;
  Member: TFontFamilyMember;
  Section, Child: TOSWParserStruct;
  Info: POSWCharInfo;
begin
  if Node <> nil then
  begin
    Node.DoAsString(FName, 'Name');
    Node.DoAsString(FFontFile, 'FontFile');
    I := Font.HSpace;
    Node.DoAsInteger(I, 'HSpace');
    I := Font.VSpace;
    Node.DoAsInteger(I, 'VSpace');
    I := Font.FFontHeight;
    Node.DoAsInteger(I, 'CharHeight');
    Node.WriteAsInteger('MaxChar', Font.MaxChar);
    if Font.FFamily.Count > 0 then
    begin
      Section := Node.AddChild('Family');
      for I := 0 to Font.FFamily.Count - 1 do
      begin
        Child := Section.AddChild('*');
        Member := Font.FFamily.Get(I);
        Child.WriteAsString('FontName', Member.FFontName);
        Child.WriteAsString('StyleName', Member.FStyleName);
      end;
    end;
    Font.FMaterial.SaveToStruct(Node.AddChild('Material'));
    Node.WriteAsString('Material.Texture.Image', FFontFile);
    Section := Node.AddChild('info');
    for I := 0 to Font.MaxChar - 1 do
    begin
      Info := Font.CharInfo[I];
      if Info = nil then Continue;
      Child := Section.AddChild(IntToStr(I));
      Child.WriteAsInteger('Width', Info.Width);
      Child.WriteAsInteger('OffsX', Info.OffsX);
      Child.WriteAsInteger('OffsY', Info.OffsY);
      Child.WriteAsInteger('PixelW', Info.PixelW);
      Child.WriteAsInteger('PixelH', Info.PixelH);
      Child.WriteAsVector('Rect', Info.Rect, 4);
    end;
  end;
end;

{ @routine $5A4620 TXFontCollection_Create }
constructor TXFontCollection.Create;
begin
  inherited Create(TXFontItem);
end;
{ @end $5A4620 }

{ @routine $5A465C TXFontCollection_Destroy }
destructor TXFontCollection.Destroy;
begin
  inherited Destroy;
end;
{ @end $5A465C }

{ @routine $5A4684 TXFontCollection_AddFontItem }
function TXFontCollection.AddFontItem: TXFontItem;
begin
  Result := TXFontItem(Add);
  Result.SetName('DefaultName' + IntToStr(Count - 1));
end;
{ @end $5A4684 }

{ @routine $5A4710 TXFontCollection_Assign }
procedure TXFontCollection.Assign(Source: TPersistent);
begin
  if Source is TXFontCollection then
    inherited Assign(Source);
end;
{ @end $5A4710 }

{ @routine $5A4734 TXFontCollection_GetItemByName }
function TXFontCollection.GetItemByName(Name: AnsiString): TXFontItem;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if SameText(GetFontItem(I).FName, Name) then
    begin
      Result := GetFontItem(I);
      Break;
    end;
end;
{ @end $5A4734 }

{ @routine $5A47C0 TXFontCollection_GetFontByName }
function TXFontCollection.GetFontByName(Name: AnsiString): TOSWBitmapFont;
var
  Item: TXFontItem;
begin
  Item := GetItemByName(Name);
  if Item <> nil then
    Result := Item.Font
  else
    Result := nil;
end;
{ @end $5A47C0 }

{ @routine $5A4818 TXFontCollection_GetItemByFont }
function TXFontCollection.GetItemByFont(Font: TOSWBitmapFont): TXFontItem;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if GetFontItem(I).Font = Font then
    begin
      Result := GetFontItem(I);
      Break;
    end;
end;
{ @end $5A4818 }

{ @routine $5A4860 TXFontCollection_GetFontItem }
function TXFontCollection.GetFontItem(Index: Integer): TXFontItem;
begin
  Result := TXFontItem(Items[Index]);
end;
{ @end $5A4860 }

{ @routine $5A4874 TXFontCollection_LoadFromFile }
procedure TXFontCollection.LoadFromFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileStreamExists(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
    try
      LoadFromStream(Stream);
    finally
      Stream.Free;
    end;
  end;
end;
{ @end $5A4874 }

{ @routine $5A48D4 TXFontCollection_LoadFromStream }
procedure TXFontCollection.LoadFromStream(Stream: TStream);
var
  I, J: Integer;
  Parser: TOSWParserEx;
  Member: TFontFamilyMember;
  Item: TXFontItem;
begin
  Clear;
  if Stream = nil then Exit;
  Parser := TOSWParserEx.Create;
  try
    Parser.LoadFromStream(Stream);
    for I := 0 to Parser.GetCount - 1 do
      AddFontItem.LoadFromStruct(Parser.GetSection(I));
    for I := 0 to Count - 1 do
      for J := 0 to GetFontItem(I).Font.FFamily.Count - 1 do
        begin
          Member := GetFontItem(I).Font.FFamily.Get(J);
          Item := GetItemByName(Member.FFontName);
          if Item <> nil then
            Member.FFont := Item.Font
          else
            Member.FFont := GetFontItem(I).Font;
        end;
  finally
    Parser.Free;
  end;
end;
{ @end $5A48D4 }

procedure TXFontCollection.SaveToFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(FileName, fmCreate, False);
  try
    SaveToStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXFontCollection.SaveToStream(Stream: TStream);
var
  I: Integer;
  Parser: TOSWParserEx;
begin
  Parser := TOSWParserEx.Create;
  try
    for I := 0 to Count - 1 do
      GetFontItem(I).SaveToStuct(Parser.AddSection(nil, '', '', ''));
    Parser.SaveToStream(Stream);
  finally
    Parser.Free;
  end;
end;

procedure TXFontCollection.ReloadFonts;
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    GetFontItem(I).ReloadFont;
end;

// @unit-initialization $5A4A00
// @unit-finalization $5A49D0
initialization
end.
