unit XFont;
{$I oc3.inc}

{ Port of the native unit XFont (0x005A40D8..0x005A4A00): the collection of bitmap fonts of the GUI, read from the
  font description file of the resources (OSWSerializer parser format: Name, FontFile, spacing, Family members,
  Material node and per-glyph "info" nodes). Translated from the game disassembly; native field offsets are kept as
  comments. Names and file names stay AnsiStrings exactly as read by the parser. }

interface

uses
  Classes, SysUtils, OSWVectorTypes, OSWGeometry, OSWMisc, OSWTexture, OSWBitmapFont, OSWSerializer,
  OSWApplicationFileIO;

type
  { native VMT 0x5A3F5C, InstanceSize $18 }
  TXFontItem = class(TCollectionItem)
  public
    FFont: TOSWBitmapFont;                       { 0C }
    FName: AnsiString;                           { 10 }
    FFontFile: AnsiString;                       { 14 }
    procedure Assign(Source: TPersistent); override;                       { 0x005A40D8 }
    procedure SetName(const Value: AnsiString);                            { 0x005A4140 }
    constructor Create(Collection: TCollection); override;                 { 0x005A4160 }
    destructor Destroy; override;                                          { 0x005A4240 }
    procedure Sub_005A4270(Node: TOSWParserStruct);                        { 0x005A4270 load from parser node }
  published
    property Name: AnsiString read FName write SetName;
    property Font: TOSWBitmapFont read FFont;
    property FontFile: AnsiString read FFontFile write FFontFile;
  end;

  { native VMT 0x5A4074, InstanceSize $18 }
  TXFontCollection = class(TCollection)
  public
    constructor Create;                                                    { 0x005A4620 }
    destructor Destroy; override;                                          { 0x005A465C }
    function Sub_005A4684: TXFontItem;                                     { 0x005A4684 add 'DefaultName<n>' }
    procedure Assign(Source: TPersistent); override;                       { 0x005A4710 }
    function Sub_005A4734(const AName: AnsiString): TXFontItem;            { 0x005A4734 find by name }
    function Sub_005A47C0(const AName: AnsiString): TOSWBitmapFont;        { 0x005A47C0 font by name }
    function Sub_005A4818(AFont: TOSWBitmapFont): TXFontItem;              { 0x005A4818 item of a font }
    function Sub_005A4860(Index: Integer): TXFontItem;                     { 0x005A4860 }
    procedure Sub_005A4874(const FileName: AnsiString);                    { 0x005A4874 load file }
    procedure Sub_005A48D4(Stream: TStream);                               { 0x005A48D4 load stream }
  end;

implementation

uses
  D7StrFloat;

{ ---------------------------------------------------------------- TXFontItem }

procedure TXFontItem.Assign(Source: TPersistent);
var
  S: TXFontItem;
begin
  if Source is TXFontItem then
  begin
    S := TXFontItem(Source);
    SetName(S.FName);
    FFontFile := S.FFontFile;
    if S.FFont <> nil then
    begin
      if FFont = nil then FFont := TOSWBitmapFont.Create(nil);
      FFont.Assign(S.FFont);
    end
    else
      FreeAndNil(FFont);
  end;
end;

procedure TXFontItem.SetName(const Value: AnsiString);
begin
  FName := Value;
  FFont.Field50 := Value;
end;

constructor TXFontItem.Create(Collection: TCollection);
begin
  inherited Create(Collection);
  FFont := TOSWBitmapFont.Create(nil);
  FFont.Material.BlendingMode := bmTransparency;
  FFont.Material.Texture.Disabled := False;
  FFont.Material.Texture.TextureMode := tmModulate;
  FFont.Material.Texture.MagFilter := TGLMagFilter(0);
  FFont.Material.Texture.MinFilter := TGLMinFilter(0);
  FFont.Material.FaceCulling := fcNoCull;
  FFont.Material.FFrontProperties.FDiffuse.Sub_004E9A90(clrWhite);
  FFont.Material.BackProperties.FDiffuse.Sub_004E9A90(clrWhite);
end;

destructor TXFontItem.Destroy;
begin
  FFont.Free;
  inherited Destroy;
end;

procedure TXFontItem.Sub_005A4270(Node: TOSWParserStruct);
var
  V, I: Integer;
  L, N: TOSWParserStruct;
  M: TFontFamilyMember;
  G: PBitmapFontGlyph;
  R: TVector;
begin
  if Node = nil then Exit;
  Node.Sub_00895F6C(FName, 'Name');
  FFont.Field50 := FName;
  Node.Sub_00895F6C(FFontFile, 'FontFile');
  if Node.Sub_00895E58(V, 'HSpace') then FFont.Sub_0053CF50(V);
  if Node.Sub_00895E58(V, 'VSpace') then FFont.Sub_0053CF60(V);
  if Node.Sub_00895E58(V, 'CharHeight') then FFont.CharHeight := V;
  if Node.Sub_00895E58(V, 'MaxChar') then FFont.Sub_0053CF08(V);
  FFont.FamilyList.Sub_0053C244;
  L := Node.Sub_008959F8('Family');
  if L <> nil then
    for I := 0 to L.Sub_008959B0 - 1 do
    begin
      N := L.Sub_00895D5C(I);
      M := TFontFamilyMember(FFont.FamilyList.Sub_0053C214);
      M.FontName := N.Sub_00896BAC('FontName', '');
      M.StyleName := N.Sub_00896BAC('StyleName', '');
    end;
  FFont.Material.Sub_004EEE8C(Node.Sub_008959F8('Material'));
  L := Node.Sub_008959F8('info');
  if L <> nil then
    for I := 0 to L.Sub_008959B0 - 1 do
    begin
      N := L.Sub_00895D5C(I);
      G := FFont.Sub_0053CF38(D7StrToIntDef(N.FName, -1));
      if G <> nil then
      begin
        G^.Width := N.Sub_00896A8C('Width', 0);
        G^.OffsetX := N.Sub_00896A8C('OffsX', 0);
        G^.OffsetY := N.Sub_00896A8C('OffsY', 0);
        G^.QuadWidth := N.Sub_00896A8C('PixelW', 0);
        G^.QuadHeight := N.Sub_00896A8C('PixelH', 0);
        R := N.Sub_00896CD4('Rect', @NullHmgVector, 4);
        Move(R, G^.TexA, SizeOf(TVector));    { +04..+13: S, T of TexA and TexB }
      end;
    end;
end;

{ ---------------------------------------------------------------- TXFontCollection }

constructor TXFontCollection.Create;
begin
  inherited Create(TXFontItem);
end;

destructor TXFontCollection.Destroy;
begin
  inherited Destroy;
end;

function TXFontCollection.Sub_005A4684: TXFontItem;
begin
  Result := TXFontItem(Add);
  Result.SetName('DefaultName' + IntToStr(Count - 1));
end;

procedure TXFontCollection.Assign(Source: TPersistent);
begin
  if Source is TXFontCollection then inherited Assign(Source);
end;

function TXFontCollection.Sub_005A4734(const AName: AnsiString): TXFontItem;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if SameText(Sub_005A4860(I).FName, AName) then
    begin
      Result := Sub_005A4860(I);
      Break;
    end;
end;

function TXFontCollection.Sub_005A47C0(const AName: AnsiString): TOSWBitmapFont;
var
  R: TXFontItem;
begin
  R := Sub_005A4734(AName);
  if R <> nil then Result := R.FFont else Result := nil;
end;

function TXFontCollection.Sub_005A4818(AFont: TOSWBitmapFont): TXFontItem;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if AFont = Sub_005A4860(I).FFont then
    begin
      Result := Sub_005A4860(I);
      Break;
    end;
end;

function TXFontCollection.Sub_005A4860(Index: Integer): TXFontItem;
begin
  Result := TXFontItem(Items[Index]);
end;

procedure TXFontCollection.Sub_005A4874(const FileName: AnsiString);
var
  S: TStream;
begin
  if not Sub_004C3618(FileName) then Exit;
  S := Sub_004C32FC(FileName, $20, False);
  try
    Sub_005A48D4(S);
  finally
    S.Free;
  end;
end;

procedure TXFontCollection.Sub_005A48D4(Stream: TStream);
var
  P: TOSWParserEx;
  I, J: Integer;
  M: TFontFamilyMember;
  T: TXFontItem;
begin
  Clear;
  if Stream = nil then Exit;
  P := TOSWParserEx.Create;
  P.Sub_0089917C(Stream);
  for I := 0 to P.Sub_0089909C - 1 do
    Sub_005A4684.Sub_005A4270(P.Sub_008990A4(I));
  for I := 0 to Count - 1 do
    for J := 0 to Sub_005A4860(I).FFont.FamilyList.Sub_0053C20C - 1 do
    begin
      M := TFontFamilyMember(Sub_005A4860(I).FFont.FamilyList.Sub_0053C1F8(J));
      T := Sub_005A4734(M.FontName);
      if T <> nil then
        M.Font := T.FFont
      else
        M.Font := Sub_005A4860(I).FFont;
    end;
  P.Free;
end;

end.
