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

implementation

uses OSWApplicationFileIO, OSWGraphicsFormats, XViewer;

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
  B1, B2, B3: TBitmap;
  I, J: Integer;
  R, G, B, A: Byte;
  P: PByteArray;
  II: TIconInfo;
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
      B1 := nil;
      B2 := nil;
      B3 := nil;
      try
        B1 := TBitmap.Create;
        B2 := TBitmap.Create;
        B3 := TBitmap.Create;
        TOSWGraphicFormats.Sub_004E6624(FFileIcon, B1, nil);
        B1.PixelFormat := pf32bit;
        B2.Width := B1.Width;
        B2.Height := B1.Height;
        B2.PixelFormat := pf24bit;
        B3.Width := B1.Width;
        B3.Height := B1.Height;
        B3.PixelFormat := pf24bit;
        for I := 0 to B1.Height - 1 do
        begin
          P := PByteArray(B1.ScanLine[I]);
          for J := 0 to B1.Width - 1 do
          begin
            B := P^[J * 4];
            G := P^[J * 4 + 1];
            R := P^[J * 4 + 2];
            A := not P^[J * 4 + 3];
            B2.Canvas.Pixels[J, I] := Windows.RGB(A, A, A);
            B3.Canvas.Pixels[J, I] := Windows.RGB(R, G, B);
          end;
        end;
        II.fIcon := False;
        II.xHotspot := DWORD(FSpotX);
        II.yHotspot := DWORD(FSpotY);
        II.hbmMask := B2.Handle;
        II.hbmColor := B3.Handle;
        FHandle := CreateIconIndirect(II);
      finally
        B1.Free;
        B2.Free;
        B3.Free;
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
        SetMaterial(Item.FMaterial.FMaterial);
        SetWidth(Item.FCursorWidth);
        SetHeight(Item.FCursorHeight);
      end
      else
        SetMaterial(nil);
    end
    else
      SetVisible(False);
  end;
end;

{ 0x5A6CAC / 0x5A6C7C: the unit's init counter (0x903F8C) only }

end.
