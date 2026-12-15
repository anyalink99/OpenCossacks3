unit XCursor;

interface

uses {$IFDEF LINUX}LCLType, {$ENDIF}Classes, OSWHUDObjects, OSWTexture, OSWSerializer, XViewer;

type
  TXCursorItem = class(TCollectionItem) // @size $34
  public
    FCursorIndex: Integer; // @offset $0C
    FName: AnsiString; // @offset $10
    FIconFileName: AnsiString; // @offset $14
    FTextureFileName: AnsiString; // @offset $18
    FImageMaterial: TOSWLibMaterial; // @offset $1C
    FWidth: Integer; // @offset $20
    FHeight: Integer; // @offset $24
    FHotspotX: Integer; // @offset $28
    FHotspotY: Integer; // @offset $2C
    FIconCursor: {$IFDEF CPUX86_64}THandle{$ELSE}Cardinal{$ENDIF}; // @offset $30
    procedure Assign(Source: TPersistent); override; // @addr $5A61DC @slot $08
    constructor Create(Collection: TCollection); override; // @addr $5A623C @slot $1C
    destructor Destroy; override; // @addr $5A62B8
    procedure ReloadCursor; // @addr $5A62F0
{$IFDEF LINUX}
    function LoadCursorFromFile(const FileName: AnsiString): HIcon;
{$ENDIF}
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $5A65DC
    procedure SaveToStuct(Node: TOSWParserStruct); // @unbound
  published
    property Name: AnsiString read FName write FName;
    property FileIcon: AnsiString read FIconFileName write FIconFileName;
    property FileTexture: AnsiString read FTextureFileName write FTextureFileName;
    property Cursor: Integer read FCursorIndex write FCursorIndex;
    property Material: TOSWLibMaterial read FImageMaterial;
    property CursorWidth: Integer read FWidth write FWidth;
    property CursorHeight: Integer read FHeight write FHeight;
    property SpotX: Integer read FHotspotX write FHotspotX;
    property SpotY: Integer read FHotspotY write FHotspotY;
  end;

  TXCursorsCollection = class(TCollection) // @size $24
  public
    FFileName: AnsiString; // @offset $18
    FUseSystemCursors: Boolean; // @offset $1C
    FMaterialLibrary: TOSWMaterialLibrary; // @offset $20
    function AddCursorItem: TXCursorItem; // @addr $5A672C
    procedure Assign(Source: TPersistent); override; // @addr $5A67EC @slot $08
    destructor Destroy; override; // @addr $5A6874
    procedure SetUseIconCursors(Value: Boolean); // @addr $5A68BC
    function GetCursorItem(Index: Integer): TXCursorItem; // @addr $5A68A8
    function GetItemByCursor(Index: Integer): TXCursorItem; // @addr $5A68C0
    function GetItemByName(Name: AnsiString): TXCursorItem; // @addr $5A6908
    procedure LoadFromFile(const FileName: AnsiString); // @addr $5A6994
    procedure SaveToFile(const FileName: AnsiString); // @unbound
    procedure SaveToStream(Stream: TStream); // @unbound
    procedure LoadFromStream(Stream: TStream); // @addr $5A6A00
    constructor Create; // @addr $5A681C
  published
    property FileName: AnsiString read FFileName write FFileName;
    property UseIconCursors: Boolean read FUseSystemCursors write SetUseIconCursors;
  end;

type
  TXCursorLayer = class(TOSWHUDSprite) // @size $198
  public
    FCursorIndex: Integer; // @offset $188
    FViewer: TXViewer; // @offset $18C
    FCursorEnabled: Boolean; // @offset $190
    FCursors: TXCursorsCollection; // @offset $194
    constructor Create(AOwner: TComponent); override; // @addr $5A6ADC @slot $2C
    procedure SetCursor(Value: Integer); // @addr $5A6B60
    procedure UpdateCursor; // @addr $5A6BA0
    procedure SetShowCursor(Value: Boolean); // @addr $5A6B80
    procedure MouseMove(X, Y: Integer); // @addr $5A6B44
    procedure SetViewer(Value: TXViewer); // @addr $5A6B94
    procedure SetCursorCollection(Value: TXCursorsCollection); // @addr $5A6B74
  end;

implementation

uses OSWScene, SysUtils, {$IFDEF LINUX}LCLIntf, OSWFileStream{$ELSE}Windows{$IFDEF FPC}, IntfGraphics, FPImage{$ENDIF}{$ENDIF}, Graphics, Forms, OSWGraphicsFormats, OSWApplicationFileIO;

{$IFNDEF FPC}
type
  PtrInt = Integer;
{$ENDIF}

{ @routine $5A61DC TXCursorItem_Assign }
procedure TXCursorItem.Assign(Source: TPersistent);
begin
  if Source is TXCursorItem then
  begin
    with TXCursorItem(Source) do
    begin
      Self.FName := FName;
      Self.FIconFileName := FIconFileName;
      Self.FTextureFileName := FTextureFileName;
      Self.FHotspotX := FHotspotX;
      Self.FHotspotY := FHotspotY;
      Self.FWidth := FWidth;
      Self.FHeight := FHeight;
    end;
    ReloadCursor;
  end;
end;
{ @end $5A61DC }

{ @routine $5A623C TXCursorItem_Create }
constructor TXCursorItem.Create(Collection: TCollection);
begin
  inherited Create(Collection);
  FCursorIndex := 0;
  FName := '<noname>';
  FIconFileName := '';
  FTextureFileName := '';
  FImageMaterial := nil;
  FWidth := 0;
  FHeight := 0;
end;
{ @end $5A623C }

{ @routine $5A62B8 TXCursorItem_Destroy }
destructor TXCursorItem.Destroy;
begin
  if FIconCursor <> 0 then
  begin
    {$IFDEF FPC}
    if (Screen <> nil) and (FCursorIndex > 0) and (Screen.Cursors[FCursorIndex] = FIconCursor) then
      Screen.Cursors[FCursorIndex] := 0
    else
      {$IFDEF LINUX}DestroyIcon(FIconCursor){$ELSE}DestroyCursor(FIconCursor){$ENDIF};
    {$ELSE}
    {$IFNDEF LINUX}DestroyCursor(FIconCursor);{$ENDIF}
    {$ENDIF}
    FIconCursor := 0;
  end;
  inherited Destroy;
end;
{ @end $5A62B8 }

{$IFDEF LINUX}
function TXCursorItem.LoadCursorFromFile(const FileName: AnsiString): HIcon;
var
  Image: TCursorImage;
begin
  Image := TCursorImage.Create;
  Image.LoadFromFile(FileName);
  Result := Image.ReleaseHandle;
  Image.Free;
end;
{$ENDIF}

{ @routine $5A62F0 TXCursorItem_ReloadCursor }
procedure TXCursorItem.ReloadCursor;
var
  Icon: TIconInfo;
  Bitmap: TBitmap;
  UnreferencedCursorLocal: array[0..3] of Byte;
{$IFNDEF LINUX}
  {$IFDEF FPC}
  IntfImg: TLazIntfImage;
  Bmi: TBitmapInfo;
  ColorBmp, MaskBmp: HBITMAP;
  ColorBits: Pointer;
  ColorRow: PByte;
  MaskBuf: array of Byte;
  MaskStride, W, H, X, Y: Integer;
  PxColor: TFPColor;
  R, G, B, A: Byte;
  {$ELSE}
  Mask, Color: TBitmap;
  Row: PByteArray;
  X, Y: Integer;
  Red, Green, Blue, GetMaskValue: Byte;
  {$ENDIF}
{$ENDIF}
begin
  if FIconCursor <> 0 then
  begin
    {$IFDEF FPC}
    if (Screen <> nil) and (FCursorIndex > 0) and (Screen.Cursors[FCursorIndex] = FIconCursor) then
      Screen.Cursors[FCursorIndex] := 0
    else
      {$IFDEF LINUX}DestroyIcon(FIconCursor){$ELSE}DestroyCursor(FIconCursor){$ENDIF};
    {$ELSE}
    {$IFDEF LINUX}DestroyIcon(FIconCursor);{$ELSE}DestroyCursor(FIconCursor);{$ENDIF}
    {$ENDIF}
    FIconCursor := 0;
  end;
  if FileStreamExists(FIconFileName) and (FCursorIndex > 0) then
  begin
    if SameText(ExtractFileExt(FIconFileName), '.cur') then
      FIconCursor := LoadCursorFromFile({$IFDEF LINUX}OSWDirSeparators(FIconFileName){$ELSE}PChar(FIconFileName){$ENDIF})
    else
    begin
      Bitmap := nil;
      {$IFNDEF LINUX}
        {$IFDEF FPC}
        IntfImg := nil;
        ColorBmp := 0;
        MaskBmp := 0;
        {$ELSE}
        Mask := nil;
        Color := nil;
        {$ENDIF}
      {$ENDIF}
      try
        Bitmap := TBitmap.Create;
{$IFDEF LINUX}
        TOSWGraphicFormats.LoadGraphicsFromFileStream(OSWDirSeparators(FIconFileName), Bitmap, nil);
        FillChar(Icon, SizeOf(Icon), 0);
        Icon.fIcon := False;
        Icon.xHotspot := FHotspotX;
        Icon.yHotspot := FHotspotY;
        Icon.hbmMask := Bitmap.MaskHandle;
        Icon.hbmColor := Bitmap.Handle;
        FIconCursor := CreateIconIndirect(@Icon);
{$ELSE}
  {$IFDEF FPC}
        { On Lazarus LCL, setting TBitmap.PixelFormat after loading calls FreeImage and
          wipes the loaded bitmap. Read pixels via TLazIntfImage and build a clean 32-bit
          BGRA DIB + 1-bpp AND mask directly for Win32/Win64 CreateIconIndirect. }
        TOSWGraphicFormats.LoadGraphicsFromFileStream(FIconFileName, Bitmap, nil);
        W := Bitmap.Width;
        H := Bitmap.Height;
        if (W > 0) and (H > 0) then
        begin
          IntfImg := Bitmap.CreateIntfImage;
          FillChar(Bmi, SizeOf(Bmi), 0);
          Bmi.bmiHeader.biSize := SizeOf(TBitmapInfoHeader);
          Bmi.bmiHeader.biWidth := W;
          Bmi.bmiHeader.biHeight := -H;
          Bmi.bmiHeader.biPlanes := 1;
          Bmi.bmiHeader.biBitCount := 32;
          Bmi.bmiHeader.biCompression := BI_RGB;
          ColorBits := nil;
          ColorBmp := CreateDIBSection(0, Bmi, DIB_RGB_COLORS, ColorBits, 0, 0);
          if (ColorBmp <> 0) and (ColorBits <> nil) then
          begin
            MaskStride := ((W + 15) div 16) * 2;
            SetLength(MaskBuf, MaskStride * H);
            FillChar(MaskBuf[0], Length(MaskBuf), 0);
            for Y := 0 to H - 1 do
            begin
              ColorRow := PByte(ColorBits) + PtrInt(Y) * PtrInt(W) * 4;
              for X := 0 to W - 1 do
              begin
                PxColor := IntfImg.Colors[X, Y];
                R := PxColor.Red shr 8;
                G := PxColor.Green shr 8;
                B := PxColor.Blue shr 8;
                A := PxColor.Alpha shr 8;
                if A = 0 then
                begin
                  ColorRow[0] := 0;
                  ColorRow[1] := 0;
                  ColorRow[2] := 0;
                  ColorRow[3] := 0;
                  MaskBuf[Y * MaskStride + (X shr 3)] :=
                    MaskBuf[Y * MaskStride + (X shr 3)] or ($80 shr (X and 7));
                end
                else
                begin
                  ColorRow[0] := B;
                  ColorRow[1] := G;
                  ColorRow[2] := R;
                  ColorRow[3] := A;
                end;
                Inc(ColorRow, 4);
              end;
            end;
            MaskBmp := CreateBitmap(W, H, 1, 1, @MaskBuf[0]);
            if MaskBmp <> 0 then
            begin
              FillChar(Icon, SizeOf(Icon), 0);
              Icon.fIcon := False;
              Icon.xHotspot := DWORD(FHotspotX);
              Icon.yHotspot := DWORD(FHotspotY);
              Icon.hbmMask := MaskBmp;
              Icon.hbmColor := ColorBmp;
              FIconCursor := CreateIconIndirect(Icon);
            end;
          end;
        end;
  {$ELSE}
        Mask := TBitmap.Create;
        Color := TBitmap.Create;
        TOSWGraphicFormats.LoadGraphicsFromFileStream(FIconFileName, Bitmap, nil);
        Bitmap.PixelFormat := pf32bit;
        Mask.Width := Bitmap.Width;
        Mask.Height := Bitmap.Height;
        Mask.PixelFormat := pf24bit;
        Color.Width := Bitmap.Width;
        Color.Height := Bitmap.Height;
        Color.PixelFormat := pf24bit;
        for Y := 0 to Bitmap.Height - 1 do
        begin
          Row := Bitmap.ScanLine[Y];
          for X := 0 to Bitmap.Width - 1 do
          begin
            Blue := Row^[X * 4];
            Green := Row^[X * 4 + 1];
            Red := Row^[X * 4 + 2];
            GetMaskValue := not Row^[X * 4 + 3];
            Mask.Canvas.Pixels[X, Y] := RGB(GetMaskValue, GetMaskValue, GetMaskValue);
            Color.Canvas.Pixels[X, Y] := RGB(Red, Green, Blue);
          end;
        end;
        FillChar(Icon, SizeOf(Icon), 0);
        Icon.fIcon := False;
        Icon.xHotspot := FHotspotX;
        Icon.yHotspot := FHotspotY;
        Icon.hbmMask := Mask.Handle;
        Icon.hbmColor := Color.Handle;
        FIconCursor := CreateIconIndirect(Icon);
  {$ENDIF}
{$ENDIF}
      finally
        Bitmap.Free;
{$IFNDEF LINUX}
  {$IFDEF FPC}
        IntfImg.Free;
        if MaskBmp <> 0 then DeleteObject(MaskBmp);
        if ColorBmp <> 0 then DeleteObject(ColorBmp);
  {$ELSE}
        Mask.Free;
        Color.Free;
  {$ENDIF}
{$ENDIF}
      end;
    end;
    if (Screen <> nil) and (FIconCursor <> 0) then
      Screen.Cursors[FCursorIndex] := FIconCursor;
  end;
  if (FImageMaterial <> nil) and FileStreamExists(FTextureFileName) then
  begin
    FImageMaterial.Material.GetTexture.SetDisabled(False);
    FImageMaterial.Material.GetTexture.Image.LoadFromFile(FTextureFileName);
  end;
end;
{ @end $5A62F0 }

{ @routine $5A65DC TXCursorItem_LoadFromStruct }
procedure TXCursorItem.LoadFromStruct(Node: TOSWParserStruct);
begin
  if Node = nil then Exit;
  Node.DoAsString(FName, 'Name');
  Node.DoAsInteger(FCursorIndex, 'Index');
  Node.DoAsInteger(FWidth, 'CurWidth');
  Node.DoAsInteger(FHeight, 'CurHeight');
  Node.DoAsString(FIconFileName, 'FileIcon');
  Node.DoAsString(FTextureFileName, 'FileTexture');
  FHotspotX := Node.ReadAsInteger('SpotX', 0);
  FHotspotY := Node.ReadAsInteger('SpotY', 0);
  FImageMaterial.Material.LoadFromStruct(Node.GetChild('TextureMaterial'));
end;
{ @end $5A65DC }

procedure TXCursorItem.SaveToStuct(Node: TOSWParserStruct);
begin
  if Node = nil then Exit;
  Node.DoAsString(FName, 'Name');
  Node.DoAsInteger(FCursorIndex, 'Index');
  Node.DoAsInteger(FWidth, 'CurWidth');
  Node.DoAsInteger(FHeight, 'CurHeight');
  Node.DoAsString(FIconFileName, 'FileIcon');
  Node.DoAsString(FTextureFileName, 'FileTexture');
  Node.WriteAsInteger('SpotX', FHotspotX);
  Node.WriteAsInteger('SpotY', FHotspotY);
  FImageMaterial.Material.SaveToStruct(Node.AddChild('TextureMaterial'));
end;

{ @routine $5A672C TXCursorsCollection_AddCursorItem }
function TXCursorsCollection.AddCursorItem: TXCursorItem;
begin
  Result := TXCursorItem(Add);
  Result.Name := 'DefaultName' + IntToStr(Count - 1);
  Result.FImageMaterial := FMaterialLibrary.AddTextureMaterial('mat_' + IntToStr(PtrInt(Result)), '', False);
end;
{ @end $5A672C }

{ @routine $5A67EC TXCursorsCollection_Assign }
procedure TXCursorsCollection.Assign(Source: TPersistent);
begin
  if Source is TXCursorsCollection then
  begin
    FFileName := TXCursorsCollection(Source).FFileName;
    inherited Assign(Source);
  end;
end;
{ @end $5A67EC }

{ @routine $5A681C TXCursorsCollection_Create }
constructor TXCursorsCollection.Create;
begin
  FFileName := '';
  FUseSystemCursors := True;
  inherited Create(TXCursorItem);
  FMaterialLibrary := TOSWMaterialLibrary.Create(nil);
end;
{ @end $5A681C }

{ @routine $5A6874 TXCursorsCollection_Destroy }
destructor TXCursorsCollection.Destroy;
begin
  FMaterialLibrary.Free;
  FMaterialLibrary := nil;
  inherited Destroy;
end;
{ @end $5A6874 }

{ @routine $5A68A8 TXCursorsCollection_GetCursorItem }
function TXCursorsCollection.GetCursorItem(Index: Integer): TXCursorItem;
begin
  Result := TXCursorItem(inherited GetItem(Index));
end;
{ @end $5A68A8 }

{ @routine $5A68BC TXCursorsCollection_SetUseIconCursors }
procedure TXCursorsCollection.SetUseIconCursors(Value: Boolean);
begin
  FUseSystemCursors := Value;
end;
{ @end $5A68BC }

{ @routine $5A68C0 TXCursorsCollection_GetItemByCursor }
function TXCursorsCollection.GetItemByCursor(Index: Integer): TXCursorItem;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if GetCursorItem(I).FCursorIndex = Index then
    begin
      Result := GetCursorItem(I);
      Break;
    end;
end;
{ @end $5A68C0 }

{ @routine $5A6908 TXCursorsCollection_GetItemByName }
function TXCursorsCollection.GetItemByName(Name: AnsiString): TXCursorItem;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if CompareText(GetCursorItem(I).FName, Name) = 0 then
    begin
      Result := GetCursorItem(I);
      Break;
    end;
end;
{ @end $5A6908 }

{ @routine $5A6994 TXCursorsCollection_LoadFromFile }
procedure TXCursorsCollection.LoadFromFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileStreamExists(FileName) then
  begin
    Stream := nil;
    try
      Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
      LoadFromStream(Stream);
      FFileName := FileName;
    finally
      Stream.Free;
    end;
  end;
end;
{ @end $5A6994 }

{ @routine $5A6A00 TXCursorsCollection_LoadFromStream }
procedure TXCursorsCollection.LoadFromStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
  Item: TXCursorItem;
  I: Integer;
begin
  Clear;
  if Stream = nil then Exit;
  Parser := TOSWParserEx.Create;
  Parser.LoadFromStream(Stream);
  Node := Parser.GetSection(0);
  if Assigned(Node) then
  begin
    Node.DoAsBoolean(FUseSystemCursors, 'UseIconCursors');
    Node := Node.GetChild('Cursors');
    if Assigned(Node) then
      for I := 0 to Node.GetCount - 1 do
      begin
        Item := AddCursorItem;
        Item.LoadFromStruct(Node.GetChildByIndex(I));
        Item.ReloadCursor;
      end;
  end;
  Parser.Free;
end;
{ @end $5A6A00 }

procedure TXCursorsCollection.SaveToFile(const FileName: AnsiString);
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

procedure TXCursorsCollection.SaveToStream(Stream: TStream);
var
  I: Integer;
  Parser: TOSWParserEx;
  Section: TOSWParserStruct;
begin
  Parser := TOSWParserEx.Create;
  Section := Parser.AddSection(nil, '', '', '');
  Section.DoAsBoolean(FUseSystemCursors, 'UseIconCursors');
  Section := Section.AddChild('Cursors');
  for I := 0 to Count - 1 do
    GetCursorItem(I).SaveToStuct(Section.AddChild('*'));
  Parser.SaveToStream(Stream);
  Parser.Free;
end;

{ @routine $5A6ADC TXCursorLayer_Create }
constructor TXCursorLayer.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FCursorIndex := -1;
  FCursors := nil;
  FViewer := nil;
  FCursorEnabled := True;
  ObjectStyle := ObjectStyle + [osDirectDraw, osNoVisibilityCulling];
end;
{ @end $5A6ADC }

{ @routine $5A6B44 TXCursorLayer_MouseMove }
procedure TXCursorLayer.MouseMove(X, Y: Integer);
begin
  FPosition.FCoords[0] := X;
  FPosition.FCoords[1] := Y;
end;
{ @end $5A6B44 }

{ @routine $5A6B60 TXCursorLayer_SetCursor }
procedure TXCursorLayer.SetCursor(Value: Integer);
begin
  if FCursorIndex <> Value then
  begin
    FCursorIndex := Value;
    UpdateCursor;
  end;
end;
{ @end $5A6B60 }

{ @routine $5A6B74 TXCursorLayer_SetCursorCollection }
procedure TXCursorLayer.SetCursorCollection(Value: TXCursorsCollection);
begin
  FCursors := Value;
  UpdateCursor;
end;
{ @end $5A6B74 }

{ @routine $5A6B80 TXCursorLayer_SetShowCursor }
procedure TXCursorLayer.SetShowCursor(Value: Boolean);
begin
  if FCursorEnabled <> Value then
  begin
    FCursorEnabled := Value;
    UpdateCursor;
  end;
end;
{ @end $5A6B80 }

{ @routine $5A6B94 TXCursorLayer_SetViewer }
procedure TXCursorLayer.SetViewer(Value: TXViewer);
begin
  FViewer := Value;
  UpdateCursor;
end;
{ @end $5A6B94 }

{ @routine $5A6BA0 TXCursorLayer_UpdateCursor }
procedure TXCursorLayer.UpdateCursor;
var
  Item: TXCursorItem;
begin
  if (FViewer <> nil) and (FCursors <> nil) then
  begin
    if FCursors.FUseSystemCursors then
    begin
      if FCursorEnabled then FViewer.SetCursor(FCursorIndex)
      else FViewer.SetCursor(-1);
      SetVisible(False);
    end
    else
    begin
      FViewer.SetCursor(-1);
      if FCursorEnabled then
      begin
        Item := FCursors.GetItemByCursor(FCursorIndex);
        SetVisible(Item <> nil);
        if FVisible and (Item.FImageMaterial <> nil) then
        begin
          SetMaterial(Item.FImageMaterial.Material);
          SetWidth(Item.FWidth);
          SetHeight(Item.FHeight);
        end
        else SetMaterial(nil);
      end
      else SetVisible(False);
    end;
  end;
end;
{ @end $5A6BA0 }

// @unit-initialization $5A6CAC
// @unit-finalization $5A6C7C
initialization
end.
