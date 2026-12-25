unit OSWWindowsFont;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWBitmapFont, OSWVectorTypes;

type
  TOSWWindowsBitmapFont = class;

  { InstanceSize 88 }
  TOSWWindowsBitmapFont = class(TOSWCustomBitmapFont)
  public
    FBitmap: TBitmap; // +54
    constructor Create(AOwner: TComponent); override; // @00554358
    procedure NotifyChange(Sender: TObject); override; // @005543B8
    destructor Destroy; override; // @00554390
    procedure LoadWindowsFont(AFont: TFont; const AChars: string; Width, Height, XOffset, YOffset: Integer); // @00554CE0
    procedure BeginGen; // @00554F50
    procedure EndGen; // @00554FE4
  end;


implementation

uses
  Math, OSWGeometry, OSWUtils, OSWTexture, OSWGraphics, OSWOpenGL;

const
  MaxBitmapSize = 1024;


constructor TOSWWindowsBitmapFont.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
end;

destructor TOSWWindowsBitmapFont.Destroy;
begin
  inherited Destroy;
end;

procedure TOSWWindowsBitmapFont.NotifyChange(Sender: TObject);
begin
  InvalidateUsers;
  inherited NotifyChange(Sender);
end;

procedure TOSWWindowsBitmapFont.LoadWindowsFont(AFont: TFont; const AChars: string; Width, Height, XOffset, YOffset: Integer);

  function ComputeCharRects(var CharInfo: TOSWCharInfo; Ch: Char): Boolean;
  var
    X, Y, I, J, MaxX, MaxY: Integer;
    Found: Boolean;
    Left, Top, CellWidth, CellHeight, CharWidth, CharHeight: Integer;
    NewSize: Integer;
  begin
    Result := False;
    Left := 0;
    Top := 0;
    CharWidth := CharInfo.Field2;
    CharHeight := CharInfo.Field3;
    if Width > CharWidth then
      CellWidth := Width
    else
      CellWidth := CharWidth;
    if Height > CharHeight then
      CellHeight := Height
    else
      CellHeight := CharHeight;
    if (Width = 0) and (Height = 0) then
    begin
      Inc(CellWidth, 2);
      Inc(CellHeight, 2);
      MaxX := FBitmap.Width - CellWidth - 1;
      MaxY := FBitmap.Height - CellHeight - 1;
    end
    else
    begin
      Inc(CellWidth, 0);
      Inc(CellHeight, 0);
      MaxX := FBitmap.Width - CellWidth;
      MaxY := FBitmap.Height - CellHeight;
    end;
    Found := False;
    for X := 0 to MaxX do
    begin
      for Y := 0 to MaxY do
      begin
        Found := True;
        for I := 0 to CellWidth - 1 do
        begin
          for J := 0 to CellHeight - 1 do
            if FBitmap.Canvas.Pixels[X + I, Y + J] <> 0 then
            begin
              Found := False;
              Break;
            end;
          if not Found then
            Break;
        end;
        if Found then
        begin
          Top := Y;
          Break;
        end;
      end;
      if Found then
      begin
        Left := X;
        Break;
      end;
    end;
    if not Found then
    begin
      if FBitmap.Width > FBitmap.Height then
      begin
        NewSize := RoundUpToPowerOf2(FBitmap.Height + 1);
        if NewSize <= MaxBitmapSize then
        begin
          J := FBitmap.Height;
          FBitmap.Height := NewSize;
          with FBitmap.Canvas do
          begin
            Brush.Style := bsSolid;
            Brush.Color := clBlack;
            FillRect(Rect(0, J, FBitmap.Width, FBitmap.Height));
          end;
          Result := ComputeCharRects(CharInfo, Ch);
        end;
      end
      else
      begin
        NewSize := RoundUpToPowerOf2(FBitmap.Width + 1);
        if NewSize <= MaxBitmapSize then
        begin
          I := FBitmap.Width;
          FBitmap.Width := NewSize;
          with FBitmap.Canvas do
          begin
            Brush.Style := bsSolid;
            Brush.Color := clBlack;
            FillRect(Rect(I, 0, FBitmap.Width, FBitmap.Height));
          end;
          Result := ComputeCharRects(CharInfo, Ch);
        end;
      end;
    end
    else
    begin
      if Width > CharWidth then
      begin
        I := Round((Width - CharWidth) / 2);
        CharWidth := Width;
      end
      else
        I := 0;
      if Height > CharHeight then
      begin
        J := Round((Height - CharHeight) / 2);
        CharHeight := Height;
      end
      else
        J := 0;
      with FBitmap.Canvas do
      begin
        Brush.Style := bsSolid;
        Brush.Color := clGreen;
        Pen.Color := clRed;
        Rectangle(Rect(Left, Top, Left + CellWidth, Top + CellHeight));
        Brush.Style := bsClear;
        Pen.Color := clBlue;
        if (Width = 0) and (Height = 0) then
          TextOut(XOffset + Left + I + 1 - CharInfo.Field4, YOffset + Top + J + 1 - CharInfo.Field5, Ch)
        else
          TextOut(XOffset + Left, YOffset + Top, Ch);
      end;
      CharInfo.Field2 := CharWidth;
      CharInfo.Field3 := CharHeight;
      if (Width = 0) and (Height = 0) then
      begin
        CharInfo.Field4 := XOffset + CharInfo.Field4 - I;
        CharInfo.Field5 := YOffset + CharInfo.Field5 - J;
        CharInfo.Field1[0] := Left + 1;
        CharInfo.Field1[1] := Top + 1;
        CharInfo.Field1[2] := CharInfo.Field2 + Left + 1;
        CharInfo.Field1[3] := CharInfo.Field3 + Top + 1;
      end
      else
      begin
        CharInfo.Field4 := XOffset;
        CharInfo.Field5 := YOffset;
        CharInfo.Field1[0] := Left;
        CharInfo.Field1[1] := Top;
        CharInfo.Field1[2] := CharInfo.Field2 + Left;
        CharInfo.Field1[3] := CharInfo.Field3 + Top;
      end;
      Result := True;
    end;
  end;

  procedure PrintChar(var CharInfo: TOSWCharInfo; Bitmap: TBitmap; Ch: Char);
  var
    X, Y, MinX, MinY, MaxX, MaxY: Integer;
  begin
    CharInfo.Field1 := NullHmgVector;
    CharInfo.Field4 := 0;
    CharInfo.Field5 := 0;
    CharInfo.Field0 := Bitmap.Canvas.TextWidth(Ch);
    FCharHeight := Max(FCharHeight, Bitmap.Canvas.TextHeight(Ch));
    MinX := -1;
    MinY := -1;
    MaxX := -1;
    MaxY := -1;
    Bitmap.Width := 128;
    Bitmap.Height := 128;
    with Bitmap.Canvas do
    begin
      Brush.Style := bsSolid;
      Brush.Color := clBlack;
      FillRect(Rect(0, 0, 128, 128));
      TextOut(0, 0, Ch);
    end;
    for X := Bitmap.Width - 1 downto 0 do
    begin
      for Y := Bitmap.Height - 1 downto 0 do
        if Bitmap.Canvas.Pixels[X, Y] <> 0 then
        begin
          MaxX := X;
          Break;
        end;
      if MaxX <> -1 then
        Break;
    end;
    for Y := Bitmap.Height - 1 downto 0 do
    begin
      for X := Bitmap.Width - 1 downto 0 do
        if Bitmap.Canvas.Pixels[X, Y] <> 0 then
        begin
          MaxY := Y;
          Break;
        end;
      if MaxY <> -1 then
        Break;
    end;
    if (MaxX = -1) or (MaxY = -1) then
    begin
      CharInfo.Field4 := 0;
      CharInfo.Field5 := 0;
      CharInfo.Field1[0] := 0;
      CharInfo.Field1[1] := 0;
      CharInfo.Field1[2] := 0;
      CharInfo.Field1[3] := 0;
    end
    else
    begin
      for X := 0 to MaxX do
      begin
        for Y := 0 to MaxY do
          if Bitmap.Canvas.Pixels[X, Y] <> 0 then
          begin
            MinX := X;
            Break;
          end;
        if MinX <> -1 then
          Break;
      end;
      for Y := 0 to MaxY do
      begin
        for X := 0 to MaxX do
          if Bitmap.Canvas.Pixels[X, Y] <> 0 then
          begin
            MinY := Y;
            Break;
          end;
        if MinY <> -1 then
          Break;
      end;
      CharInfo.Field1[0] := 0;
      CharInfo.Field1[2] := MaxX - MinX;
      CharInfo.Field4 := MinX;
      CharInfo.Field1[1] := 0;
      CharInfo.Field1[3] := MaxY - MinY;
      CharInfo.Field5 := MinY;
      if (Width = 0) and (Height = 0) then
      begin
        CharInfo.Field2 := MaxX - MinX + 1;
        CharInfo.Field3 := MaxY - MinY + 1;
      end
      else
      begin
        CharInfo.Field2 := MaxX - MinX;
        CharInfo.Field3 := MaxY - MinY;
      end;
    end;
  end;

var
  Glyph: POSWCharInfo;
  Ch: Char;
  I: Integer;
  Bitmap: TBitmap;
  CharInfo: TOSWCharInfo;
begin
  Bitmap := nil;
  if AFont <> nil then
  begin
    if Width < 0 then
      Width := 0;
    if Height < 0 then
      Height := 0;
    try
      FBitmap.Canvas.Font := AFont;
      FBitmap.Canvas.Font.Color := clWhite;
      FBitmap.Canvas.Brush.Style := bsSolid;
      FBitmap.Canvas.Brush.Color := clBlack;
      Bitmap := TBitmap.Create;
      Bitmap.PixelFormat := pf32bit;
      Bitmap.Canvas.Font := AFont;
      Bitmap.Canvas.Font.Color := clWhite;
      Bitmap.Canvas.Brush.Style := bsSolid;
      Bitmap.Canvas.Brush.Color := clBlack;
      for I := 0 to Length(AChars) do
      begin
        Ch := AChars[I];
        Glyph := GetCharInfo(Ord(Ch));
        if (Glyph <> nil) and (Glyph.Field0 <= 0) then
        begin
          FillChar(CharInfo, SizeOf(CharInfo), 0);
          PrintChar(CharInfo, Bitmap, Ch);
          if ComputeCharRects(CharInfo, Ch) then
            Glyph^ := CharInfo;
        end;
      end;
      if (Width <> 0) and (Height <> 0) then
      begin
        with FBitmap.Canvas do
        begin
          Brush.Style := bsSolid;
          Brush.Color := clBlack;
          FillRect(Rect(0, 0, FBitmap.Width, FBitmap.Height));
        end;
        for I := 0 to Length(AChars) do
        begin
          Ch := AChars[I];
          Glyph := GetCharInfo(Ord(Ch));
          if Glyph <> nil then
          begin
            FillChar(CharInfo, SizeOf(CharInfo), 0);
            PrintChar(CharInfo, Bitmap, Ch);
            if ComputeCharRects(CharInfo, Ch) then
              Glyph^ := CharInfo;
          end;
        end;
      end;
    finally
      Bitmap.Free;
    end;
  end;
end;

procedure TOSWWindowsBitmapFont.BeginGen;
begin
  if FBitmap = nil then
    FBitmap := TBitmap.Create;
  FBitmap.PixelFormat := pf32bit;
  FBitmap.Width := 1;
  FBitmap.Height := 1;
  FCharHeight := 0;
  with FBitmap.Canvas do
  begin
    Brush.Style := bsSolid;
    Brush.Color := clBlack;
    FillRect(Rect(0, 0, FBitmap.Width, FBitmap.Height));
  end;
end;

procedure TOSWWindowsBitmapFont.EndGen;
var
  I, X, Y: Integer;
  Line: PByteArray;
  Image: TOSWBitmap32;
begin
  if FBitmap <> nil then
  begin
    try
      for I := 0 to FGlyphCount - 1 do
      begin
        with GetCharInfo(I)^ do
        if Field0 <= 0 then
        begin
          Field0 := 0;
          Field1 := NullHmgVector;
          Field4 := 0;
          Field5 := 0;
        end
        else
        begin
          Field1[0] := Field1[0] / FBitmap.Width;
          Field1[1] := (FBitmap.Height - Field1[1]) / FBitmap.Height;
          Field1[2] := Field1[2] / FBitmap.Width;
          Field1[3] := (FBitmap.Height - Field1[3]) / FBitmap.Height;
        end;
      end;
      for Y := 0 to FBitmap.Height - 1 do
      begin
        Line := FBitmap.ScanLine[Y];
        for X := 0 to FBitmap.Width - 1 do
          if Line[X * 4] <> 0 then
            Line[X * 4 + 3] := Cardinal(Line[X * 4] + Line[X * 4 + 1] + Line[X * 4 + 2]) div 3;
      end;
      Image := FMaterial.Texture.Image.GetBitmap32(GL_TEXTURE_2D);
      if Image = nil then
        Exit;
      FMaterial.Texture.DestroyHandles;
      Image.Assign(FBitmap);
    finally
      FBitmap.Free;
      FBitmap := nil;
      InvalidateUsers;
    end;
  end;
end;

end.
