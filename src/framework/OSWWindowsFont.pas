unit OSWWindowsFont;

interface

{$IFDEF LINUX}{$DEFINE WINDOWS_FONT_GENERATOR}{$ENDIF}
{$IFDEF EDITOR}{$DEFINE WINDOWS_FONT_GENERATOR}{$ENDIF}

uses Graphics, OSWBitmapFont{$IFDEF WINDOWS_FONT_GENERATOR}, Classes{$ENDIF};

type
  TOSWWindowsBitmapFont = class(TOSWCustomBitmapFont) // @size $58
  private
    FBitmap: TBitmap; // @offset $54
{$IFDEF WINDOWS_FONT_GENERATOR}
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function FontTextureWidth: Integer;
    function FontTextureHeight: Integer;
    procedure NotifyChange(Sender: TObject); override;
    procedure BeginGen;
    procedure LoadWindowsFont(AFont: TFont; const Characters: AnsiString;
      MinWidth, MinHeight, OffsetX, OffsetY: Integer);
    procedure EndGen;
    property Bitmap: TBitmap read FBitmap;
{$ENDIF}
  end;

implementation

{$IFDEF WINDOWS_FONT_GENERATOR}
uses {$IFDEF FPC}IntfGraphics, {$ENDIF}{$IFNDEF LINUX}SysUtils, {$ENDIF}Math, OSWOpenGL, OSWGeometry, OSWGraphics, OSWUtils;

{$IFDEF FPC}
{$IFNDEF LINUX}
const
  CP_ACP = 0;

function OSWWinFontMultiByteToWideChar(CodePage: Cardinal; dwFlags: Cardinal;
  lpMultiByteStr: PAnsiChar; cchMultiByte: Integer; lpWideCharStr: PWideChar;
  cchWideChar: Integer): Integer; stdcall;
  external 'kernel32.dll' name 'MultiByteToWideChar';

function AnsiCharToLCLUTF8(Ch: Char): AnsiString;
var
  WCh: WideChar;
  WLen: Integer;
begin
  if Ord(Ch) < 128 then
  begin
    Result := Ch;
    Exit;
  end;
  WLen := OSWWinFontMultiByteToWideChar(CP_ACP, 0, @Ch, 1, @WCh, 1);
  if WLen = 1 then
    Result := UTF8Encode(WideString(WCh))
  else
    Result := Ch;
end;
{$ENDIF}
{$ENDIF}

constructor TOSWWindowsBitmapFont.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
end;

destructor TOSWWindowsBitmapFont.Destroy;
begin
  if FBitmap <> nil then
  begin
    FBitmap.Free;
    FBitmap := nil;
  end;
  inherited Destroy;
end;

function TOSWWindowsBitmapFont.FontTextureWidth: Integer;
begin
  Result := FMaterial.Texture.Image.GetWidth;
end;

function TOSWWindowsBitmapFont.FontTextureHeight: Integer;
begin
  Result := FMaterial.Texture.Image.GetHeight;
end;

procedure TOSWWindowsBitmapFont.NotifyChange(Sender: TObject);
begin
  InvalidateUsers;
  inherited NotifyChange(Sender);
end;

procedure TOSWWindowsBitmapFont.LoadWindowsFont(AFont: TFont;
  const Characters: AnsiString; MinWidth, MinHeight, OffsetX, OffsetY: Integer);
var
  Ch: Char;
  Index: Integer;
  Info: POSWCharInfo;
  Glyph: TOSWCharInfo;
  Sample: TBitmap;

  function ComputeCharRects(var Info: TOSWCharInfo; Ch: Char): Boolean;
  var
    X, Y, Col, Row, LastX, LastY: Integer;
    Found: Boolean;
    AtlasX, AtlasY, CellW, CellH, GlyphW, GlyphH, NewSize: Integer;
    CharText: AnsiString;
  begin
    Result := False;
    AtlasX := 0;
    AtlasY := 0;
    GlyphW := Info.PixelW;
    GlyphH := Info.PixelH;
    if MinWidth > GlyphW then CellW := MinWidth else CellW := GlyphW;
    if MinHeight > GlyphH then CellH := MinHeight else CellH := GlyphH;
    if (MinWidth = 0) and (MinHeight = 0) then
    begin
      CellW := CellW + 2;
      CellH := CellH + 2;
      LastX := FBitmap.Width - CellW - 1;
      LastY := FBitmap.Height - CellH - 1;
    end
    else
    begin
      { The editor explicitly adds zero padding to both dimensions here. }
      CellW := CellW + 0;
      CellH := CellH + 0;
      LastX := FBitmap.Width - CellW;
      LastY := FBitmap.Height - CellH;
    end;
    Found := False;
    for X := 0 to LastX do
    begin
      for Y := 0 to LastY do
      begin
        Found := True;
        for Col := 0 to CellW - 1 do
        begin
          for Row := 0 to CellH - 1 do
            if FBitmap.Canvas.Pixels[X + Col, Y + Row] <> clBlack then
            begin
              Found := False;
              Break;
            end;
          if not Found then Break;
        end;
        if Found then
        begin
          AtlasY := Y;
          Break;
        end;
      end;
      if Found then
      begin
        AtlasX := X;
        Break;
      end;
    end;

    if not Found then
    begin
      if FBitmap.Width > FBitmap.Height then
      begin
        NewSize := RoundUpToPowerOf2(FBitmap.Height + 1);
        if NewSize > 1024 then Exit;
        Row := FBitmap.Height;
        FBitmap.Height := NewSize;
        with FBitmap.Canvas do
        begin
          Brush.Style := bsSolid;
          Brush.Color := clBlack;
          FillRect(Classes.Rect(0, Row, FBitmap.Width, FBitmap.Height));
        end;
        Result := ComputeCharRects(Info, Ch);
      end
      else
      begin
        NewSize := RoundUpToPowerOf2(FBitmap.Width + 1);
        if NewSize > 1024 then Exit;
        Col := FBitmap.Width;
        FBitmap.Width := NewSize;
        with FBitmap.Canvas do
        begin
          Brush.Style := bsSolid;
          Brush.Color := clBlack;
          FillRect(Classes.Rect(Col, 0, FBitmap.Width, FBitmap.Height));
        end;
        Result := ComputeCharRects(Info, Ch);
      end;
      Exit;
    end;

    if MinWidth > GlyphW then
    begin
      Col := OSWGeometry.Round((MinWidth - GlyphW) / 2);
      GlyphW := MinWidth;
    end
    else Col := 0;
    if MinHeight > GlyphH then
    begin
      Row := OSWGeometry.Round((MinHeight - GlyphH) / 2);
      GlyphH := MinHeight;
    end
    else Row := 0;
    with FBitmap.Canvas do
    begin
      Brush.Style := bsSolid;
      Brush.Color := clGreen;
      Pen.Color := clRed;
      Rectangle(Classes.Rect(AtlasX, AtlasY, AtlasX + CellW, AtlasY + CellH));
      Brush.Style := bsClear;
      Pen.Color := clBlue;
      {$IFDEF FPC}{$IFNDEF LINUX}
      CharText := AnsiCharToLCLUTF8(Ch);
      {$ELSE}
      CharText := Ch;
      {$ENDIF}{$ELSE}
      CharText := Ch;
      {$ENDIF}
      if (MinWidth = 0) and (MinHeight = 0) then
        TextOut(OffsetX + AtlasX + Col + 1 - Info.OffsX,
          OffsetY + AtlasY + Row + 1 - Info.OffsY, CharText)
      else
        TextOut(OffsetX + AtlasX, OffsetY + AtlasY, CharText);
    end;
    Info.PixelW := GlyphW;
    Info.PixelH := GlyphH;
    if (MinWidth = 0) and (MinHeight = 0) then
    begin
      Info.OffsX := OffsetX + Info.OffsX - Col;
      Info.OffsY := OffsetY + Info.OffsY - Row;
      Info.Rect[0] := AtlasX + 1;
      Info.Rect[1] := AtlasY + 1;
      Info.Rect[2] := Info.PixelW + AtlasX + 1;
      Info.Rect[3] := Info.PixelH + AtlasY + 1;
    end
    else
    begin
      Info.OffsX := OffsetX;
      Info.OffsY := OffsetY;
      Info.Rect[0] := AtlasX;
      Info.Rect[1] := AtlasY;
      Info.Rect[2] := Info.PixelW + AtlasX;
      Info.Rect[3] := Info.PixelH + AtlasY;
    end;
    Result := True;
  end;

  procedure PrintChar(var Info: TOSWCharInfo; Bitmap: TBitmap; Ch: Char);
  var
    X, Y, Left, Top, Right, Bottom: Integer;
    CharText: AnsiString;
  begin
    Info.Rect := NullHmgVector;
    Info.OffsX := 0;
    Info.OffsY := 0;
    {$IFDEF FPC}{$IFNDEF LINUX}
    CharText := AnsiCharToLCLUTF8(Ch);
    {$ELSE}
    CharText := Ch;
    {$ENDIF}{$ELSE}
    CharText := Ch;
    {$ENDIF}
    Info.Width := Bitmap.Canvas.TextWidth(CharText);
    FFontHeight := Max(FFontHeight, Bitmap.Canvas.TextHeight(CharText));
    Left := -1;
    Top := -1;
    Right := -1;
    Bottom := -1;
    Bitmap.Width := 128;
    Bitmap.Height := 128;
    with Bitmap.Canvas do
    begin
      Brush.Style := bsSolid;
      Brush.Color := clBlack;
      FillRect(Classes.Rect(0, 0, 128, 128));
      TextOut(0, 0, CharText);
    end;

    for X := Bitmap.Width - 1 downto 0 do
    begin
      for Y := Bitmap.Height - 1 downto 0 do
        if Bitmap.Canvas.Pixels[X, Y] <> clBlack then
        begin
          Right := X;
          Break;
        end;
      if Right <> -1 then Break;
    end;
    for Y := Bitmap.Height - 1 downto 0 do
    begin
      for X := Bitmap.Width - 1 downto 0 do
        if Bitmap.Canvas.Pixels[X, Y] <> clBlack then
        begin
          Bottom := Y;
          Break;
        end;
      if Bottom <> -1 then Break;
    end;
    if (Right = -1) or (Bottom = -1) then
    begin
      Info.OffsX := 0;
      Info.OffsY := 0;
      Info.Rect[0] := 0;
      Info.Rect[1] := 0;
      Info.Rect[2] := 0;
      Info.Rect[3] := 0;
    end
    else
    begin
      for X := 0 to Right do
      begin
        for Y := 0 to Bottom do
          if Bitmap.Canvas.Pixels[X, Y] <> clBlack then
          begin
            Left := X;
            Break;
          end;
        if Left <> -1 then Break;
      end;
      for Y := 0 to Bottom do
      begin
        for X := 0 to Right do
          if Bitmap.Canvas.Pixels[X, Y] <> clBlack then
          begin
            Top := Y;
            Break;
          end;
        if Top <> -1 then Break;
      end;
      Info.Rect[0] := 0;
      Info.Rect[2] := Right - Left;
      Info.OffsX := Left;
      Info.Rect[1] := 0;
      Info.Rect[3] := Bottom - Top;
      Info.OffsY := Top;
      if (MinWidth = 0) and (MinHeight = 0) then
      begin
        Info.PixelW := Right - Left + 1;
        Info.PixelH := Bottom - Top + 1;
      end
      else
      begin
        Info.PixelW := Right - Left;
        Info.PixelH := Bottom - Top;
      end;
    end;
  end;

begin
  Sample := nil;
  if AFont = nil then Exit;
  if MinWidth < 0 then MinWidth := 0;
  if MinHeight < 0 then MinHeight := 0;
  try
    FBitmap.Canvas.Font := AFont;
    FBitmap.Canvas.Font.Color := clWhite;
    FBitmap.Canvas.Brush.Style := bsSolid;
    FBitmap.Canvas.Brush.Color := clBlack;
    Sample := TBitmap.Create;
    Sample.PixelFormat := pf32bit;
    Sample.Canvas.Font := AFont;
    Sample.Canvas.Font.Color := clWhite;
    Sample.Canvas.Brush.Style := bsSolid;
    Sample.Canvas.Brush.Color := clBlack;
    for Index := 1 to Length(Characters) do
    begin
      Ch := Characters[Index];
      Info := GetCharInfo(Ord(Ch));
      if (Info <> nil) and (Info^.Width <= 0) then
      begin
        FillChar(Glyph, SizeOf(Glyph), 0);
        PrintChar(Glyph, Sample, Ch);
        if ComputeCharRects(Glyph, Ch) then Info^ := Glyph;
      end;
    end;
    if (MinWidth <> 0) and (MinHeight <> 0) then
    begin
      with FBitmap.Canvas do
      begin
        Brush.Style := bsSolid;
        Brush.Color := clBlack;
        FillRect(Classes.Rect(0, 0, FBitmap.Width, FBitmap.Height));
      end;
      for Index := 1 to Length(Characters) do
      begin
        Ch := Characters[Index];
        Info := GetCharInfo(Ord(Ch));
        if Info <> nil then
        begin
          FillChar(Glyph, SizeOf(Glyph), 0);
          PrintChar(Glyph, Sample, Ch);
          if ComputeCharRects(Glyph, Ch) then Info^ := Glyph;
        end;
      end;
    end;
  finally
    Sample.Free;
  end;
end;

procedure TOSWWindowsBitmapFont.BeginGen;
begin
  if FBitmap = nil then FBitmap := TBitmap.Create;
  FBitmap.PixelFormat := pf32bit;
  FBitmap.Width := 1;
  FBitmap.Height := 1;
  FFontHeight := 0;
  with FBitmap.Canvas do
  begin
    Brush.Style := bsSolid;
    Brush.Color := clBlack;
    FillRect(Classes.Rect(0, 0, FBitmap.Width, FBitmap.Height));
  end;
end;

procedure TOSWWindowsBitmapFont.EndGen;
var
  Bitmap32: TOSWBitmap32;
  Info: POSWCharInfo;
{$IFDEF FPC}
  Image: TLazIntfImage;
  Pixels: POSWPixel32Array;
{$ELSE}
  Pixels: PByteArray;
{$ENDIF}
  I, X, Y: Integer;
begin
  if FBitmap = nil then Exit;
  try
    for I := 0 to FCharCount - 1 do
    begin
      Info := GetCharInfo(I);
      if Info^.Width <= 0 then
      begin
        Info^.Width := 0;
        Info^.Rect := NullHmgVector;
        Info^.OffsX := 0;
        Info^.OffsY := 0;
      end
      else
      begin
        Info^.Rect[0] := Info^.Rect[0] / FBitmap.Width;
        Info^.Rect[1] := (FBitmap.Height - Info^.Rect[1]) / FBitmap.Height;
        Info^.Rect[2] := Info^.Rect[2] / FBitmap.Width;
        Info^.Rect[3] := (FBitmap.Height - Info^.Rect[3]) / FBitmap.Height;
      end;
    end;
{$IFDEF FPC}
    Image := FBitmap.CreateIntfImage;
    try
{$ENDIF}
      for Y := 0 to FBitmap.Height - 1 do
      begin
{$IFDEF FPC}
        if Image.DataDescription.BitsPerPixel = 32 then
        begin
          Pixels := Image.GetDataLineStart(Y);
          if Pixels <> nil then
            for X := 0 to FBitmap.Width - 1 do
              with Pixels^[X] do
                if R <> 0 then A := (Integer(R) + G + B) div 3;
        end;
{$ELSE}
        Pixels := FBitmap.ScanLine[Y];
        for X := 0 to FBitmap.Width - 1 do
          if Pixels^[X shl 2] <> 0 then
            Pixels^[(X shl 2) + 3] := (Cardinal(Pixels^[X shl 2]) +
              Pixels^[(X shl 2) + 1] + Pixels^[(X shl 2) + 2]) div 3;
{$ENDIF}
      end;
{$IFDEF FPC}
      FBitmap.LoadFromIntfImage(Image);
    finally
      Image.Free;
    end;
{$ENDIF}
    Bitmap32 := FMaterial.Texture.Image.GetBitmap32(GL_TEXTURE_2D);
    if Bitmap32 = nil then Exit;
    FMaterial.Texture.DestroyHandles;
    Bitmap32.Assign(FBitmap);
  finally
    FBitmap.Free;
    FBitmap := nil;
    InvalidateUsers;
  end;
end;
{$ENDIF}

// @unit-initialization $541474
// @unit-finalization $541444
initialization
finalization
end.
