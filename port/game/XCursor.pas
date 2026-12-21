unit XCursor;
{$I oc3.inc}

{ Cursor definitions (TXCursorItem / TXCursorsCollection) and the HUD cursor sprite (TXCursorLayer).
  Translated from this repository's decomp/ recovery and the game binary (field offsets from the RTTI and the
  disassembly). }

interface

uses Windows, SysUtils, Classes, Graphics, Forms, Controls, OSWMisc, OSWTexture, OSWScene, OSWObjects, OSWHUDObjects,
  OSWSerializer;

type
  TXCursorItem = class(TCollectionItem)
  public   { PORT: read by XDScriptGui }
    FCursorIndex: Integer;                       { 0C }
    FName: AnsiString;                           { 10 }
    FFileIcon: AnsiString;                       { 14 }
    FFileTexture: AnsiString;                    { 18 }
    FMaterial: TOSWLibMaterial;                  { 1C }
    FCursorWidth: Integer;                       { 20 }
    FCursorHeight: Integer;                      { 24 }
    FSpotX: Integer;                             { 28 }
    FSpotY: Integer;                             { 2C }
    FHandle: HCURSOR;                            { 30 }
  public
    constructor Create(Collection: TCollection); override;              { 0x5A623C }
    destructor Destroy; override;                                       { 0x5A62B8 }
    procedure Assign(Source: TPersistent); override;                    { 0x5A61DC }
    procedure Sub_005A62F0;                                             { build the native cursor / texture }
    procedure Sub_005A65DC(Node: TOSWParserStruct);                     { read the definition node }
  published
    property Name: AnsiString read FName write FName;
    property FileIcon: AnsiString read FFileIcon write FFileIcon;
    property FileTexture: AnsiString read FFileTexture write FFileTexture;
    property Cursor: Integer read FCursorIndex write FCursorIndex;
    property Material: TOSWLibMaterial read FMaterial;
    property CursorWidth: Integer read FCursorWidth write FCursorWidth;
    property CursorHeight: Integer read FCursorHeight write FCursorHeight;
    property SpotX: Integer read FSpotX write FSpotX;
    property SpotY: Integer read FSpotY write FSpotY;
  end;

  TXCursorsCollection = class(TCollection)
  public
    FFileName: String;                           { 18 }
    FUseIconCursors: Boolean;                    { 1C }
    FMaterialLibrary: TOSWMaterialLibrary;       { 20 }
    procedure dep_005A68BC(Value: Boolean);
  public
    constructor Create;                                                 { 0x5A681C }
    destructor Destroy; override;                                       { 0x5A6874 }
    procedure Assign(Source: TPersistent); override;                    { 0x5A67EC }
    function Sub_005A672C: TXCursorItem;                                { add a new item }
    function Sub_005A68A8(Index: Integer): TXCursorItem;                { item by index }
    function Sub_005A68C0(ACursorIndex: Integer): TXCursorItem;        { find by cursor index }
    function Sub_005A6908(const AName: AnsiString): TXCursorItem;      { find by name }
    procedure Sub_005A6994(const AFileName: AnsiString);               { load from file }
    procedure Sub_005A6A00(Stream: TStream);                            { load from stream }
    procedure SetUseIconCursors(Value: Boolean);
  published
    property FileName: String read FFileName write FFileName;
    property UseIconCursors: Boolean read FUseIconCursors write dep_005A68BC;
  end;

  TXCursorLayer = class(TOSWHUDSprite)
  public
    FCursorIndex: Integer;                       { 188 }
    FViewer: TObject;                            { 18C TXViewer }
    FEnabled: Boolean;                           { 190 }
    FCursors: TXCursorsCollection;               { 194 }
  public
    constructor Create(AOwner: TComponent); override;                   { 0x5A6ADC }
    procedure Sub_005A6B44(X, Y: Integer);                              { set the screen position }
    procedure Sub_005A6B60(Value: Integer);                             { set the cursor index }
    procedure Sub_005A6B74(Value: TXCursorsCollection);                 { set the cursor collection }
    procedure Sub_005A6B80(Value: Boolean);                             { enable }
    procedure Sub_005A6B94(Value: TObject);                             { set the viewer }
    procedure Sub_005A6BA0;                                             { refresh }
  end;

{ PORT: the cursor of a 32-bit image (BGRA, as Sub_005A62F0 makes it): transparent where the alpha is 0, the
  colour elsewhere. The native passes a 24-bit bitmap of the inverted alpha as the mask; with the bitmaps of the
  LCL CreateIconIndirect turned that mask black everywhere, and the cursor was drawn with its black square. The
  mask is a monochrome bitmap of its own here (bit set = transparent, as the grey 255 of the native mask). }
function CursorFromImage(Image: TBitmap; HotX, HotY: Integer): HCURSOR;

implementation

uses OSWApplicationFileIO, OSWGraphicsFormats, XViewer;

function CursorFromImage(Image: TBitmap; HotX, HotY: Integer): HCURSOR;
var
  Color: TBitmap;
  Mask: array of Byte;
  RowBytes, I, J: Integer;
  P: PByteArray;
  II: TIconInfo;
begin
  Image.PixelFormat := pf32bit;
  RowBytes := ((Image.Width + 15) div 16) * 2;           { CreateBitmap: rows of whole words }
  SetLength(Mask, RowBytes * Image.Height);
  Color := TBitmap.Create;
  try
    Color.Width := Image.Width;
    Color.Height := Image.Height;
    Color.PixelFormat := pf24bit;
    for I := 0 to Image.Height - 1 do
    begin
      P := PByteArray(Image.ScanLine[I]);
      for J := 0 to Image.Width - 1 do
      begin
        if P^[J * 4 + 3] = 0 then
          Mask[I * RowBytes + J div 8] := Mask[I * RowBytes + J div 8] or ($80 shr (J mod 8));
        Color.Canvas.Pixels[J, I] := Windows.RGB(P^[J * 4 + 2], P^[J * 4 + 1], P^[J * 4]);
      end;
    end;
    II.fIcon := False;
    II.xHotspot := DWORD(HotX);
    II.yHotspot := DWORD(HotY);
    II.hbmMask := CreateBitmap(Image.Width, Image.Height, 1, 1, Pointer(Mask));
    II.hbmColor := Color.Handle;
    try
      Result := CreateIconIndirect(II);
    finally
      DeleteObject(II.hbmMask);
    end;
  finally
    Color.Free;
  end;
end;

{ TXCursorItem }

{ 0x5A61DC }
procedure TXCursorItem.Assign(Source: TPersistent);
var
  A: TXCursorItem;
begin
  if not (Source is TXCursorItem) then Exit;
  A := TXCursorItem(Source);
  FName := A.FName;
  FFileIcon := A.FFileIcon;
  FFileTexture := A.FFileTexture;
  FSpotX := A.FSpotX;
  FSpotY := A.FSpotY;
  FCursorWidth := A.FCursorWidth;
  FCursorHeight := A.FCursorHeight;
  Sub_005A62F0;
end;

{ 0x5A623C }
constructor TXCursorItem.Create(Collection: TCollection);
begin
  inherited Create(Collection);
  FCursorIndex := 0;
  FName := '<noname>';
  FFileIcon := '';
  FFileTexture := '';
  FMaterial := nil;
  FCursorWidth := 0;
  FCursorHeight := 0;
end;

{ 0x5A62B8 }
destructor TXCursorItem.Destroy;
begin
  if FHandle <> 0 then
  begin
    DestroyCursor(FHandle);
    FHandle := 0;
  end;
  inherited Destroy;
end;

{ 0x5A62F0 }
procedure TXCursorItem.Sub_005A62F0;
var
  B1: TBitmap;
begin
  if FHandle <> 0 then
  begin
    DestroyCursor(FHandle);
    FHandle := 0;
  end;
  if Sub_004C3618(FFileIcon) and (FCursorIndex > 0) then
  begin
    if SameText(ExtractFileExt(FFileIcon), '.cur') then
      FHandle := LoadCursorFromFileA(PAnsiChar(FFileIcon))
    else
    begin
      B1 := TBitmap.Create;
      try
        TOSWGraphicFormats.Sub_004E6624(FFileIcon, B1, nil);
        FHandle := CursorFromImage(B1, FSpotX, FSpotY);    { PORT: the mask, see there }
      finally
        B1.Free;
      end;
    end;
    Screen.Cursors[FCursorIndex] := FHandle;
  end;
  if Sub_004C3618(FFileTexture) then
  begin
    FMaterial.FMaterial.GetTexture.Disabled := False;
    FMaterial.FMaterial.GetTexture.FImage.LoadFromFile(FFileTexture);
  end;
end;

{ 0x5A65DC }
procedure TXCursorItem.Sub_005A65DC(Node: TOSWParserStruct);
begin
  if Node = nil then Exit;
  Node.Sub_00895F6C(FName, 'Name');
  Node.Sub_00895E58(FCursorIndex, 'Index');
  Node.Sub_00895E58(FCursorWidth, 'CurWidth');
  Node.Sub_00895E58(FCursorHeight, 'CurHeight');
  Node.Sub_00895F6C(FFileIcon, 'FileIcon');
  Node.Sub_00895F6C(FFileTexture, 'FileTexture');
  FSpotX := Node.Sub_00896A8C('SpotX', 0);
  FSpotY := Node.Sub_00896A8C('SpotY', 0);
  FMaterial.FMaterial.Sub_004EEE8C(Node.Sub_008959F8('TextureMaterial'));
end;

{ TXCursorsCollection }

{ 0x5A672C }
function TXCursorsCollection.Sub_005A672C: TXCursorItem;
begin
  Result := TXCursorItem(Add);
  Result.FName := 'DefaultName' + IntToStr(Count - 1);
  { PORT: the material name is made from the item's address, like the original }
  Result.FMaterial := FMaterialLibrary.Sub_004F1EF4('mat_' + IntToStr(PtrInt(Result)), '', False);
end;

{ 0x5A67EC }
procedure TXCursorsCollection.Assign(Source: TPersistent);
begin
  if not (Source is TXCursorsCollection) then Exit;
  FFileName := TXCursorsCollection(Source).FFileName;
  inherited Assign(Source);
end;

{ 0x5A681C }
constructor TXCursorsCollection.Create;
begin
  FFileName := '';
  FUseIconCursors := True;
  inherited Create(TXCursorItem);
  FMaterialLibrary := TOSWMaterialLibrary.Create(nil);
end;

{ 0x5A6874 }
destructor TXCursorsCollection.Destroy;
begin
  FMaterialLibrary.Free;
  FMaterialLibrary := nil;
  inherited Destroy;
end;

{ 0x5A68A8 }
function TXCursorsCollection.Sub_005A68A8(Index: Integer): TXCursorItem;
begin
  Result := TXCursorItem(inherited GetItem(Index));
end;

{ 0x5A68BC }
procedure TXCursorsCollection.dep_005A68BC(Value: Boolean);
begin
  FUseIconCursors := Value;
end;

procedure TXCursorsCollection.SetUseIconCursors(Value: Boolean);
begin
  dep_005A68BC(Value);
end;

{ 0x5A68C0 }
function TXCursorsCollection.Sub_005A68C0(ACursorIndex: Integer): TXCursorItem;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if ACursorIndex = Sub_005A68A8(I).FCursorIndex then
    begin
      Result := Sub_005A68A8(I);
      Exit;
    end;
end;

{ 0x5A6908 }
function TXCursorsCollection.Sub_005A6908(const AName: AnsiString): TXCursorItem;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if CompareText(Sub_005A68A8(I).FName, AName) = 0 then
    begin
      Result := Sub_005A68A8(I);
      Break;
    end;
end;

{ 0x5A6994 }
procedure TXCursorsCollection.Sub_005A6994(const AFileName: AnsiString);
var
  L: TStream;
begin
  if not Sub_004C3618(AFileName) then Exit;
  L := nil;
  try
    L := Sub_004C32FC(AFileName, fmShareDenyWrite, False);
    Sub_005A6A00(L);
    FFileName := AFileName;
  finally
    L.Free;
  end;
end;

{ 0x5A6A00 }
procedure TXCursorsCollection.Sub_005A6A00(Stream: TStream);
var
  X: TOSWParserEx;
  P: TOSWParserStruct;
  I: Integer;
  C: TXCursorItem;
begin
  Clear;
  if Stream <> nil then
  begin
    X := TOSWParserEx.Create;
    X.Sub_0089917C(Stream);
    P := X.Sub_008990A4(0);
    if P <> nil then
    begin
      P.Sub_00895DFC(FUseIconCursors, 'UseIconCursors');
      P := P.Sub_008959F8('Cursors');
      if P <> nil then
        for I := 0 to P.Sub_008959B0 - 1 do
        begin
          C := Sub_005A672C;
          C.Sub_005A65DC(P.Sub_00895D5C(I));
          C.Sub_005A62F0;
        end;
    end;
    X.Free;
  end;
end;

{ TXCursorLayer }

{ 0x5A6ADC }
constructor TXCursorLayer.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FCursorIndex := -1;
  FCursors := nil;
  FViewer := nil;
  FEnabled := True;
  FObjectStyle := FObjectStyle + [osDirectDraw, osNoVisibilityCulling];   { byte $09 at 0x5A6B40 }
end;

{ 0x5A6B44: raw write of Position.X / Position.Y (no change notification) }
procedure TXCursorLayer.Sub_005A6B44(X, Y: Integer);
begin
  FPosition.FCoords[0] := X;
  FPosition.FCoords[1] := Y;
end;

{ 0x5A6B60 }
procedure TXCursorLayer.Sub_005A6B60(Value: Integer);
begin
  if Value <> FCursorIndex then
  begin
    FCursorIndex := Value;
    Sub_005A6BA0;
  end;
end;

{ 0x5A6B74 }
procedure TXCursorLayer.Sub_005A6B74(Value: TXCursorsCollection);
begin
  FCursors := Value;
  Sub_005A6BA0;
end;

{ 0x5A6B80 }
procedure TXCursorLayer.Sub_005A6B80(Value: Boolean);
begin
  if Value <> FEnabled then
  begin
    FEnabled := Value;
    Sub_005A6BA0;
  end;
end;

{ 0x5A6B94 }
procedure TXCursorLayer.Sub_005A6B94(Value: TObject);
begin
  FViewer := Value;
  Sub_005A6BA0;
end;

{ 0x5A6BA0 }
procedure TXCursorLayer.Sub_005A6BA0;
var
  Item: TXCursorItem;
begin
  if (FViewer = nil) or (FCursors = nil) then Exit;
  if FCursors.FUseIconCursors then
  begin
    if FEnabled then
      TXViewer(FViewer).SetCursor(TCursor(SmallInt(FCursorIndex)))
    else
      TXViewer(FViewer).SetCursor(TCursor(-1));
    SetVisible(False);
  end
  else
  begin
    TXViewer(FViewer).SetCursor(TCursor(-1));
    if FEnabled then
    begin
      Item := FCursors.Sub_005A68C0(FCursorIndex);
      SetVisible(Item <> nil);
      { PORT: like the original, Item is dereferenced when visible even if it is nil (Visible was just set
        from Item <> nil, so this only differs if SetVisible is overridden) }
      if FVisible and (Item.FMaterial <> nil) then
      begin
        Material := Item.FMaterial.FMaterial;
        Width := Item.FCursorWidth;
        Height := Item.FCursorHeight;
      end
      else
        Material := nil;
    end
    else
      SetVisible(False);
  end;
end;

{ 0x5A6CAC / 0x5A6C7C: the unit's init counter (0x903F8C) only }

end.
