unit OSWGraphics;

interface

uses Classes, Graphics, Types, OSWMisc, OSWContext;

type
  TOSWPixel24 = packed record // @size $03
    R: Byte; // @offset $00
    G: Byte; // @offset $01
    B: Byte; // @offset $02
  end;

  TOSWPixel32 = packed record // @size $4
    R: Byte; // @offset $0
    G: Byte; // @offset $1
    B: Byte; // @offset $2
    A: Byte; // @offset $3
  end;
  POSWPixel32 = ^TOSWPixel32;
  TOSWPixel32Array = array[0..536870910] of TOSWPixel32;
  POSWPixel32Array = ^TOSWPixel32Array;

  TOSWBitmap32 = class(TPersistent) // @size $18
  public
    FData: Pointer; // @offset $04
    FWidth: Integer; // @offset $08
    FHeight: Integer; // @offset $0C
    FDataSize: Integer; // @offset $10
    FReadBottomUp: Boolean; // @offset $14
    constructor Create; // @addr $4C2214
    destructor Destroy; override; // @addr $4C224C
    procedure Assign(Source: TPersistent); override; // @addr $4C2284 @slot $08
    procedure AssignFromBitmap24WithoutRGBSwap(Bitmap: TBitmap); // @unbound
    procedure AssignFromTexture2D(Texture: Cardinal); overload; // @unbound
    procedure AssignFromTexture2D(Texture: TOSWTextureHandle); overload; // @unbound @identity AssignFromTextureHandle
    procedure AssignFrom24BitsBitmap(Bitmap: TBitmap); // @addr $4C2458
    procedure AssignFrom32BitsBitmap(Bitmap: TBitmap); // @addr $4C2528
    function Create32BitsBitmap(Bitmap: TBitmap = nil): TBitmap; // @addr $4C25FC
    procedure SetSize(Width, Height: Integer); // @unbound
    procedure SetWidth(Value: Integer); // @addr $4C26F8
    procedure SetHeight(Value: Integer); // @addr $4C272C
    function GetScanLine(Index: Integer): POSWPixel32Array; // @addr $4C2750
    property ScanLine[Index: Integer]: POSWPixel32Array read GetScanLine;
    function IsEmpty: Boolean; // @addr $4C26E4
    procedure SetAlphaFromIntensity; // @addr $4C275C
    procedure SetAlphaTransparentForColor(Value: TColor); overload; // @addr $4C27A4
    procedure SetAlphaTransparentForColor(Value: TOSWPixel32); overload; // @identity SetAlphaTransparentForPixel @addr $4C27E4
    procedure SetAlphaTransparentForColor(Value: TOSWPixel24); overload; // @identity SetAlphaTransparentForRGB @addr $4C2818 @ida "void __userpurge $name(void *Self@<eax>, unsigned int Value@<^0>);"
    procedure ReadDepth(const Bounds: TRect); // @unbound
    procedure DepthToLinearized(Near, Far: Single); // @unbound
    procedure LinearizedDepthToMask; // @unbound
    procedure DepthToNonLinearized; // @unbound
    procedure DrawPixels(X, Y: Single); // @unbound
    procedure DownSampleByFactor2; // @unbound
    procedure NormalizeNormalMap; // @unbound
    procedure ReadPixels(const Bounds: TRect); // @addr $4C2B68
    procedure SetAlphaToFloatValue(Value: Single); // @unbound
    procedure SetAlphaToValue(const Value: Byte); // @addr $4C2868
    procedure InvertAlpha; // @addr $4C2890
    procedure SqrtAlpha; // @addr $4C28BC
    procedure BrightnessCorrection(const Factor: Single); // @addr $4C2910
    procedure GammaCorrection(const Gamma: Single); // @addr $4C2938
    procedure RegisterAsOpenGLTexture(Target: Cardinal; MinFilter: TGLMinFilter; InternalFormat: Integer); overload; // @addr $4C2960
    procedure RegisterAsOpenGLTexture(Target: Cardinal; MinFilter: TGLMinFilter; InternalFormat: Integer; var Width, Height: Integer); overload; // @addr $4C29A4 @identity UploadTexture
    procedure GrayScaleToNormalMap(Scale: Single; WrapS, WrapT: Boolean); // @addr $4C2BB8
  end;

procedure BGR24ToRGB24(Source, Destination: Pointer; PixelCount: Integer); // @unbound
procedure RGB24ToRGBA32(Source, Destination: Pointer; PixelCount: Integer); // @unbound
procedure GammaCorrectRGBArray(Data: Pointer; Count: Integer; Gamma: Single); // @unbound
procedure BrightenRGBArray(Data: Pointer; Count: Integer; Factor: Single); // @unbound
procedure BGRA32ToRGBA32(Source, Destination: Pointer; PixelCount: Integer); register; // @addr $4C21F4 @ida "void __usercall $name(void *Source@<eax>, void *Destination@<edx>, int PixelCount@<ecx>);"

procedure BGR24ToRGBA32(Source, Destination: Pointer; PixelCount: Integer); // @addr $4C21B8

procedure BrightenRGBAArray(Data: Pointer; Count: Integer; Factor: Single); // @addr $4C2128
procedure GammaCorrectRGBAArray(Data: Pointer; Count: Integer; Gamma: Single); // @addr $4C2040

implementation

uses OSWCrossPlatform, SysUtils, OSWUtils, OSWGeometry, OSWOpenGL{$IFDEF LINUX}, FPImage, IntfGraphics, GraphType{$ENDIF};



procedure GammaCorrectRGBArray(Data: Pointer; Count: Integer; Gamma: Single);
type
  TLookupTable = array[Byte] of Byte;
var
  Table: TLookupTable;
  I: Integer;
  Exponent: Single;
  Channel: PByte;
begin
  if Count < 1 then Exit;
  if Gamma < 0.1 then Exponent := 10 else Exponent := 1 / Gamma;
  for I := Low(Table) to High(Table) do
    Table[I] := OSWGeometry.Round(OSWGeometry.Power(I * (1 / 255), Exponent) * 255);
  Channel := Data;
  for I := 0 to Count * 3 - 1 do
  begin
    Channel^ := Table[Channel^];
    Inc(Channel);
  end;
end;

{ @routine $4C2040 GammaCorrectRGBAArray }
procedure GammaCorrectRGBAArray(Data: Pointer; Count: Integer; Gamma: Single);
type
  TLookupTable = array[Byte] of Byte;
var
  Table: TLookupTable;
  Lookup: ^TLookupTable;
  I: Integer;
  Exponent: Single;
  Channel: PByte;
begin
  if Count < 1 then Exit;
  if Gamma < 0.1 then Exponent := 10 else Exponent := 1 / Gamma;
  for I := Low(Table) to High(Table) do
    Table[I] := OSWGeometry.Round(OSWGeometry.Power(I * (1 / 255), Exponent) * 255);
  Channel := Data;
  Lookup := @Table[0];
  for I := 0 to Count - 1 do
  begin
    Channel^ := Lookup^[Channel^];
    Inc(Channel);
    Channel^ := Lookup^[Channel^];
    Inc(Channel);
    Channel^ := Lookup^[Channel^];
    Inc(Channel, 2);
  end;
end;
{ @end $4C2040 }

procedure BrightenRGBArray(Data: Pointer; Count: Integer; Factor: Single);
type
  TLookupTable = array[Byte] of Byte;
var
  Table: TLookupTable;
  I, Value: Integer;
  Channel: PByte;
begin
  if Count < 1 then Exit;
  for I := Low(Table) to High(Table) do
  begin
    Value := OSWGeometry.Round(I * Factor);
    if Value > 255 then Value := 255;
    Table[I] := Value;
  end;
  Channel := Data;
  for I := 0 to Count * 3 - 1 do
  begin
    Channel^ := Table[Channel^];
    Inc(Channel);
  end;
end;

{ @routine $4C2128 BrightenRGBAArray }
procedure BrightenRGBAArray(Data: Pointer; Count: Integer; Factor: Single);
type
  TLookupTable = array[Byte] of Byte;
var
  Table: TLookupTable;
  Lookup: ^TLookupTable;
  I, Value: Integer;
  Channel: PByte;
begin
  if Count < 1 then Exit;
  for I := Low(Table) to High(Table) do
  begin
    Value := OSWGeometry.Round(I * Factor);
    if Value > 255 then Value := 255;
    Table[I] := Value;
  end;
  Channel := Data;
  Lookup := @Table[0];
  for I := 0 to Count - 1 do
  begin
    Channel^ := Lookup^[Channel^];
    Inc(Channel);
    Channel^ := Lookup^[Channel^];
    Inc(Channel);
    Channel^ := Lookup^[Channel^];
    Inc(Channel, 2);
  end;
end;
{ @end $4C2128 }

procedure BGR24ToRGB24(Source, Destination: Pointer; PixelCount: Integer);
begin
  while PixelCount > 0 do
  begin
    PChar(Destination)[0] := PChar(Source)[2];
    PChar(Destination)[1] := PChar(Source)[1];
    PChar(Destination)[2] := PChar(Source)[0];
    Inc(PByte(Destination), 3);
    Inc(PByte(Source), 3);
    Dec(PixelCount);
  end;
end;

{ @routine $4C21B8 BGR24ToRGBA32 }
procedure BGR24ToRGBA32(Source, Destination: Pointer; PixelCount: Integer);
{$IFDEF CPUX86_64}
var
  Src: PByte;
  Dst: PCardinal;
  V: Cardinal;
begin
  if PixelCount <= 0 then Exit;
  Src := PByte(Source);
  Dst := PCardinal(Destination);
  while PixelCount > 1 do
  begin
    V := PCardinal(Src)^;
    Dst^ := SwapEndian(Cardinal((V shl 8) or $FF));
    Inc(Src, 3);
    Inc(Dst);
    Dec(PixelCount);
  end;
  Dst^ := Cardinal(PByteArray(Src)^[2]) or
          (Cardinal(PByteArray(Src)^[1]) shl 8) or
          (Cardinal(PByteArray(Src)^[0]) shl 16) or
          $FF000000;
end;
{$ELSE}
asm
  push edi
  cmp ecx, 0
  jle @@Done
  mov edi, eax
  dec ecx
  jz @@LastPixel
@@Convert:
  mov eax, [edi]
  shl eax, 8
  or eax, $FF
  bswap eax
  mov [edx], eax
  add edi, 3
  add edx, 4
  dec ecx
  jnz @@Convert
@@LastPixel:
  // Read only three bytes at the end of the source buffer.
  mov cx, [edi + 1]
  shl ecx, 16
  mov ah, [edi]
  mov al, $FF
  and eax, $FFFF
  or eax, ecx
  bswap eax
  mov [edx], eax
@@Done:
  pop edi
end;
{$ENDIF}
{ @end $4C21B8 }

procedure RGB24ToRGBA32(Source, Destination: Pointer; PixelCount: Integer);
{$IFDEF CPUX86_64}
var
  Src: PByte;
  Dst: PCardinal;
begin
  if PixelCount <= 0 then Exit;
  Src := PByte(Source);
  Dst := PCardinal(Destination);
  while PixelCount > 1 do
  begin
    Dst^ := PCardinal(Src)^ or $FF000000;
    Inc(Src, 3);
    Inc(Dst);
    Dec(PixelCount);
  end;
  Dst^ := Cardinal(PByteArray(Src)^[0]) or
          (Cardinal(PByteArray(Src)^[1]) shl 8) or
          (Cardinal(PByteArray(Src)^[2]) shl 16) or
          $FF000000;
end;
{$ELSE}
asm
  push edi
  cmp ecx, 0
  jle @@Done
  mov edi, eax
  dec ecx
  jz @@LastPixel
@@Convert:
  mov eax, [edi]
  or eax, $FF000000
  mov [edx], eax
  add edi, 3
  add edx, 4
  dec ecx
  jnz @@Convert
@@LastPixel:
  mov ax, [edi + 1]
  shl eax, 8
  mov al, [edi]
  or eax, $FF000000
  mov [edx], eax
@@Done:
  pop edi
end;
{$ENDIF}

{ @routine $4C21F4 BGRA32ToRGBA32 }
procedure BGRA32ToRGBA32(Source, Destination: Pointer; PixelCount: Integer);
{$IFDEF CPUX86_64}
var
  Src64, Dst64: PQWord;
  Src32, Dst32: PCardinal;
  Q: QWord;
  V: Cardinal;
  Pairs: Integer;
begin
  if PixelCount <= 0 then Exit;
  Src64 := PQWord(Source);
  Dst64 := PQWord(Destination);
  Pairs := PixelCount shr 1;
  while Pairs > 0 do
  begin
    Q := Src64^;
    Dst64^ := (Q and QWord($FF00FF00FF00FF00)) or
              ((Q and QWord($00FF000000FF0000)) shr 16) or
              ((Q and QWord($000000FF000000FF)) shl 16);
    Inc(Src64);
    Inc(Dst64);
    Dec(Pairs);
  end;
  if (PixelCount and 1) <> 0 then
  begin
    Src32 := PCardinal(Src64);
    Dst32 := PCardinal(Dst64);
    V := Src32^;
    Dst32^ := (V and $FF00FF00) or ((V and $00FF0000) shr 16) or ((V and $000000FF) shl 16);
  end;
end;
{$ELSE}
asm
  push edi
  cmp ecx, 0
  jle @@Done
  mov edi, eax
@@Convert:
  mov eax, [edi]
  shl eax, 8
  mov al, [edi + 3]
  bswap eax
  mov [edx], eax
  add edi, 4
  add edx, 4
  dec ecx
  jnz @@Convert
@@Done:
  pop edi
end;
{$ENDIF}
{ @end $4C21F4 }

{ @routine $4C2214 TOSWBitmap32_Create }
constructor TOSWBitmap32.Create;
begin
  inherited;
end;
{ @end $4C2214 }

{ @routine $4C224C TOSWBitmap32_Destroy }
destructor TOSWBitmap32.Destroy;
begin
  if Assigned(FData) then
  begin
    FreeMem(FData);
    FData := nil;
  end;
  inherited;
end;
{ @end $4C224C }

procedure TOSWBitmap32.SetSize(Width, Height: Integer);
begin
  if (Width <> FWidth) or (Height <> FHeight) then
  begin
    FWidth := Width;
    FHeight := Height;
    FDataSize := FWidth * FHeight * 4;
    ReallocMem(FData, FDataSize);
  end;
end;

{ @routine $4C2284 TOSWBitmap32_Assign }
procedure TOSWBitmap32.Assign(Source: TPersistent);
var
  Bitmap: TBitmap;
  GraphicSource: TGraphic;
begin
  if Source = nil then
  begin
    FDataSize := 0;
    FWidth := 0;
    FHeight := 0;
    if FData <> nil then
    begin
      FreeMem(FData);
      FData := nil;
    end;
  end
  else if Source is TOSWBitmap32 then
  begin
    with TOSWBitmap32(Source) do
    begin
      Self.FDataSize := FDataSize;
      Self.FWidth := FWidth;
      Self.FHeight := FHeight;
      ReallocMem(Self.FData, Self.FDataSize);
      if Self.FDataSize > 0 then
        Move(FData^, Self.FData^, Self.FDataSize);
    end;
  end
  else if Source is TGraphic then
  begin
    if (Source is TBitmap) and (TBitmap(Source).PixelFormat in [pf24bit, pf32bit]) and
       ((TBitmap(Source).Width and 3) = 0) then
    begin
      if TBitmap(Source).PixelFormat = pf24bit then AssignFrom24BitsBitmap(TBitmap(Source))
      else AssignFrom32BitsBitmap(TBitmap(Source));
    end
    else
    begin
      GraphicSource := TGraphic(Source);
      Bitmap := TBitmap.Create;
      try
        Bitmap.PixelFormat := pf24bit;
        Bitmap.Height := GraphicSource.Height;
        if (GraphicSource.Width and 3) = 0 then
        begin
          Bitmap.Width := GraphicSource.Width;
          Bitmap.Canvas.Draw(0, 0, GraphicSource);
        end
        else
        begin
          Bitmap.Width := (GraphicSource.Width and (not 3)) + 4;
          Bitmap.Canvas.StretchDraw(Classes.Rect(0, 0, Bitmap.Width, Bitmap.Height), GraphicSource);
        end;
        AssignFrom24BitsBitmap(Bitmap);
      finally
        Bitmap.Free;
      end;
    end;
  end
  else
    inherited Assign(Source);
end;
{ @end $4C2284 }

{$IFDEF FPC}
{$IFNDEF LINUX}
procedure BGRX32ToRGBA32(Source, Destination: Pointer; PixelCount: Integer);
var
  Src, Dst: PCardinal;
  V: Cardinal;
begin
  Src := PCardinal(Source);
  Dst := PCardinal(Destination);
  while PixelCount > 0 do
  begin
    V := Src^;
    Dst^ := (V and $0000FF00) or ((V and $00FF0000) shr 16) or ((V and $000000FF) shl 16) or $FF000000;
    Inc(Src);
    Inc(Dst);
    Dec(PixelCount);
  end;
end;

procedure RGBX32ToRGBA32(Source, Destination: Pointer; PixelCount: Integer);
var
  Src, Dst: PCardinal;
begin
  Src := PCardinal(Source);
  Dst := PCardinal(Destination);
  while PixelCount > 0 do
  begin
    Dst^ := Src^ or $FF000000;
    Inc(Src);
    Inc(Dst);
    Dec(PixelCount);
  end;
end;
{$ENDIF}
{$ENDIF}

{ @routine $4C2458 TOSWBitmap32_AssignFrom24BitsBitmap }
procedure TOSWBitmap32.AssignFrom24BitsBitmap(Bitmap: TBitmap);
var
{$IFDEF LINUX}
  YIndex, X: Integer;
  Pixel: PByte;
  Color: TFPColor;
  Image: TLazIntfImage;
{$ELSE}
  Source, Destination: PChar;
  I: Integer;
  SourceStride, DestinationOffset: {$IFDEF CPUX86_64}PtrInt{$ELSE}Integer{$ENDIF};
{$IFDEF FPC}
  Is32Bpp: Boolean;
{$ENDIF}
{$ENDIF}
begin
  FWidth := Bitmap.Width;
  FHeight := Bitmap.Height;
  FDataSize := FWidth * FHeight * 4;
  ReallocMem(FData, FDataSize);
{$IFDEF LINUX}
  Image := Bitmap.CreateIntfImage;
  try
    Pixel := FData;
    if not FReadBottomUp then
      for YIndex := FHeight - 1 downto 0 do
        for X := 0 to FWidth - 1 do
        begin
          Color := Image.Colors[X, YIndex];
          Pixel^ := Color.Red shr 8; Inc(Pixel);
          Pixel^ := Color.Green shr 8; Inc(Pixel);
          Pixel^ := Color.Blue shr 8; Inc(Pixel);
          Pixel^ := Color.Alpha shr 8; Inc(Pixel);
        end
    else
      for YIndex := 0 to FHeight - 1 do
        for X := 0 to FWidth - 1 do
        begin
          Color := Image.Colors[X, YIndex];
          Pixel^ := Color.Red shr 8; Inc(Pixel);
          Pixel^ := Color.Green shr 8; Inc(Pixel);
          Pixel^ := Color.Blue shr 8; Inc(Pixel);
          Pixel^ := Color.Alpha shr 8; Inc(Pixel);
        end;
  finally
    Image.Free;
  end;
{$ELSE}
  if (FWidth > 0) and (FHeight > 0) then
  begin
{$IFDEF FPC}
    Is32Bpp := Bitmap.RawImage.Description.BitsPerPixel = 32;
{$ENDIF}
    DestinationOffset := {$IFDEF CPUX86_64}PtrInt(FWidth){$ELSE}FWidth{$ENDIF} * 4 * (FHeight - 1);
    Destination := FData;
    Inc(Destination, DestinationOffset);
    if FHeight = 1 then
    begin
{$IFDEF FPC}
      if Is32Bpp then
        BGRX32ToRGBA32(BitmapScanline(Bitmap, 0), Destination, FWidth)
      else
{$ENDIF}
        BGR24ToRGBA32(BitmapScanline(Bitmap, 0), Destination, FWidth);
    end
    else
    begin
      if FReadBottomUp then
      begin
        Source := BitmapScanline(Bitmap, FHeight - 1);
        SourceStride := PChar(BitmapScanline(Bitmap, FHeight - 2)) - Source;
      end
      else
      begin
        Source := BitmapScanline(Bitmap, 0);
        SourceStride := PChar(BitmapScanline(Bitmap, 1)) - Source;
      end;
      for I := 0 to FHeight - 1 do
      begin
{$IFDEF FPC}
        if Is32Bpp then
          BGRX32ToRGBA32(Source, Destination, FWidth)
        else
{$ENDIF}
          BGR24ToRGBA32(Source, Destination, FWidth);
        Dec(Destination, FWidth * 4);
        Inc(Source, SourceStride);
      end;
    end;
  end;
{$ENDIF}
end;
{ @end $4C2458 }

procedure TOSWBitmap32.AssignFromBitmap24WithoutRGBSwap(Bitmap: TBitmap);
var
{$IFDEF LINUX}
  YIndex, X: Integer;
  Pixel: PByte;
  Color: TFPColor;
  Image: TLazIntfImage;
{$ELSE}
  Source, Destination: PChar;
  I: Integer;
  SourceStride, DestinationOffset: {$IFDEF CPUX86_64}PtrInt{$ELSE}Integer{$ENDIF};
{$IFDEF FPC}
  Is32Bpp: Boolean;
{$ENDIF}
{$ENDIF}
begin
  FWidth := Bitmap.Width;
  FHeight := Bitmap.Height;
  FDataSize := FWidth * FHeight * 4;
  ReallocMem(FData, FDataSize);
{$IFDEF LINUX}
  Image := Bitmap.CreateIntfImage;
  try
    Pixel := FData;
    if not FReadBottomUp then
      for YIndex := FHeight - 1 downto 0 do
        for X := 0 to FWidth - 1 do
        begin
          Color := Image.Colors[X, YIndex];
          Pixel^ := Byte(Color.Red); Inc(Pixel);
          Pixel^ := Byte(Color.Green); Inc(Pixel);
          Pixel^ := Byte(Color.Blue); Inc(Pixel);
          Pixel^ := 255; Inc(Pixel);
        end
    else
      for YIndex := 0 to FHeight - 1 do
        for X := 0 to FWidth - 1 do
        begin
          Color := Image.Colors[X, YIndex];
          Pixel^ := Byte(Color.Red); Inc(Pixel);
          Pixel^ := Byte(Color.Green); Inc(Pixel);
          Pixel^ := Byte(Color.Blue); Inc(Pixel);
          Pixel^ := 255; Inc(Pixel);
        end;
  finally
    Image.Free;
  end;
{$ELSE}
  if (FWidth > 0) and (FHeight > 0) then
  begin
{$IFDEF FPC}
    Is32Bpp := Bitmap.RawImage.Description.BitsPerPixel = 32;
{$ENDIF}
    DestinationOffset := {$IFDEF CPUX86_64}PtrInt(FWidth){$ELSE}FWidth{$ENDIF} * 4 * (FHeight - 1);
    Destination := FData;
    Inc(Destination, DestinationOffset);
    if FHeight = 1 then
    begin
{$IFDEF FPC}
      if Is32Bpp then
        RGBX32ToRGBA32(BitmapScanline(Bitmap, 0), Destination, FWidth)
      else
{$ENDIF}
        RGB24ToRGBA32(BitmapScanline(Bitmap, 0), Destination, FWidth);
    end
    else
    begin
      if FReadBottomUp then
      begin
        Source := BitmapScanline(Bitmap, FHeight - 1);
        SourceStride := PChar(BitmapScanline(Bitmap, FHeight - 2)) - Source;
      end
      else
      begin
        Source := BitmapScanline(Bitmap, 0);
        SourceStride := PChar(BitmapScanline(Bitmap, 1)) - Source;
      end;
      for I := 0 to FHeight - 1 do
      begin
{$IFDEF FPC}
        if Is32Bpp then
          RGBX32ToRGBA32(Source, Destination, FWidth)
        else
{$ENDIF}
          RGB24ToRGBA32(Source, Destination, FWidth);
        Dec(Destination, FWidth * 4);
        Inc(Source, SourceStride);
      end;
    end;
  end;
{$ENDIF}
end;

{ @routine $4C2528 TOSWBitmap32_AssignFrom32BitsBitmap }
procedure TOSWBitmap32.AssignFrom32BitsBitmap(Bitmap: TBitmap);
var
{$IFDEF LINUX}
  YIndex, X: Integer;
  Pixel: PByte;
  Color: TFPColor;
  Image: TLazIntfImage;
{$ELSE}
  Source, Destination: PChar;
  I: Integer;
  SourceStride: {$IFDEF CPUX86_64}PtrInt{$ELSE}Integer{$ENDIF};
{$IFDEF FPC}
  Is24Bpp: Boolean;
{$ENDIF}
{$ENDIF}
begin
  FWidth := Bitmap.Width;
  FHeight := Bitmap.Height;
  FDataSize := FWidth * FHeight * 4;
  ReallocMem(FData, FDataSize);
{$IFDEF LINUX}
  Image := Bitmap.CreateIntfImage;
  try
    Pixel := FData;
    if not FReadBottomUp then
      for YIndex := FHeight - 1 downto 0 do
        for X := 0 to FWidth - 1 do
        begin
          Color := Image.Colors[X, YIndex];
          Pixel^ := Color.Red shr 8; Inc(Pixel);
          Pixel^ := Color.Green shr 8; Inc(Pixel);
          Pixel^ := Color.Blue shr 8; Inc(Pixel);
          Pixel^ := Color.Alpha shr 8; Inc(Pixel);
        end
    else
      for YIndex := 0 to FHeight - 1 do
        for X := 0 to FWidth - 1 do
        begin
          Color := Image.Colors[X, YIndex];
          Pixel^ := Color.Red shr 8; Inc(Pixel);
          Pixel^ := Color.Green shr 8; Inc(Pixel);
          Pixel^ := Color.Blue shr 8; Inc(Pixel);
          Pixel^ := Color.Alpha shr 8; Inc(Pixel);
        end;
  finally
    Image.Free;
  end;
{$ELSE}
  if (FWidth > 0) and (FHeight > 0) then
  begin
{$IFDEF FPC}
    Is24Bpp := Bitmap.RawImage.Description.BitsPerPixel = 24;
{$ENDIF}
    Destination := PChar(FData) + {$IFDEF CPUX86_64}PtrInt(FWidth){$ELSE}FWidth{$ENDIF} * 4 * (FHeight - 1);
    if FReadBottomUp then
    begin
      Source := BitmapScanline(Bitmap, FHeight - 1);
      if FHeight > 1 then SourceStride := PChar(BitmapScanline(Bitmap, FHeight - 2)) - Source
      else SourceStride := 0;
    end
    else
    begin
      Source := BitmapScanline(Bitmap, 0);
      if FHeight > 1 then SourceStride := PChar(BitmapScanline(Bitmap, 1)) - Source
      else SourceStride := 0;
    end;
    for I := 0 to FHeight - 1 do
    begin
{$IFDEF FPC}
      if Is24Bpp then
        BGR24ToRGBA32(Source, Destination, FWidth)
      else
{$ENDIF}
        BGRA32ToRGBA32(Source, Destination, FWidth);
      Dec(Destination, FWidth * 4);
      Inc(Source, SourceStride);
    end;
  end;
{$ENDIF}
end;
{ @end $4C2528 }

procedure TOSWBitmap32.AssignFromTexture2D(Texture: Cardinal);
var
  OldTexture: Cardinal;
  Width, Height: Integer;
begin
  glGetIntegerv($8069, @OldTexture);
  glBindTexture($0DE1, Texture);
  glGetTexLevelParameteriv($0DE1, 0, $1000, Width);
  glGetTexLevelParameteriv($0DE1, 0, $1001, Height);
  SetSize(Width, Height);
  glGetTexImage($0DE1, 0, $1908, $1401, FData);
  glBindTexture($0DE1, OldTexture);
end;

procedure TOSWBitmap32.AssignFromTexture2D(Texture: TOSWTextureHandle); // @identity AssignFromTextureHandle
var
  OldContext: TOSWContext;
  SwitchContext: Boolean;
begin
  if Assigned(Texture) and (Texture.Handle <> 0) then
  begin
    OldContext := CurrentOSWContext;
    SwitchContext := OldContext <> Texture.RenderingContext;
    if SwitchContext then
    begin
      if Assigned(OldContext) then OldContext.Deactivate;
      Texture.RenderingContext.Activate;
    end;
    try
      AssignFromTexture2D(Cardinal(Texture.Handle));
    finally
      if SwitchContext then
      begin
        Texture.RenderingContext.Deactivate;
        if Assigned(OldContext) then OldContext.Activate;
      end;
    end;
  end
  else SetSize(0, 0);
end;

{ @routine $4C25FC TOSWBitmap32_Create32BitsBitmap }
function TOSWBitmap32.Create32BitsBitmap(Bitmap: TBitmap): TBitmap;
var
{$IFDEF LINUX}
  Raw: TRawImage;
{$ELSE}
  Source, Destination: PChar;
  Y: Integer;
  DestStride: {$IFDEF CPUX86_64}PtrInt{$ELSE}Integer{$ENDIF};
{$ENDIF}
begin
  if Bitmap = nil then Result := TBitmap.Create else Result := Bitmap;
  Result.PixelFormat := pf32bit;
  {$IFDEF FPC}
  Result.SetSize(FWidth, FHeight);
  {$ELSE}
  Result.Width := FWidth;
  Result.Height := FHeight;
  {$ENDIF}
  if (FWidth > 0) and (FHeight > 0) then
  begin
{$IFDEF LINUX}
    Raw.Init;
    Raw.Description.Init_BPP32_B8G8R8A8_BIO_TTB(FWidth, FHeight);
    Raw.Description.RedShift := 0;
    Raw.Description.BlueShift := 16;
    Raw.Description.LineOrder := riloBottomToTop;
    Raw.DataSize := FDataSize;
    Raw.Data := FData;
    Result.LoadFromRawImage(Raw, False);
{$ELSE}
    {$IFDEF FPC}
    Result.BeginUpdate(False);
    try
    {$ENDIF}
      Source := PChar(FData) + {$IFDEF CPUX86_64}PtrInt(FWidth){$ELSE}FWidth{$ENDIF} * 4 * (FHeight - 1);
      Destination := BitmapScanline(Result, 0);
      if FHeight > 1 then
        DestStride := PChar(BitmapScanline(Result, 1)) - Destination
      else
        DestStride := 0;
      for Y := 0 to FHeight - 1 do
      begin
        BGRA32ToRGBA32(Source, Destination, FWidth);
        Dec(Source, FWidth * 4);
        Inc(Destination, DestStride);
      end;
    {$IFDEF FPC}
    finally
      Result.EndUpdate(False);
    end;
    {$ENDIF}
{$ENDIF}
  end;
end;
{ @end $4C25FC }

{ @routine $4C26E4 TOSWBitmap32_IsEmpty }
function TOSWBitmap32.IsEmpty: Boolean;
begin
  Result := (FWidth = 0) or (FHeight = 0);
end;
{ @end $4C26E4 }

{ @routine $4C26F8 TOSWBitmap32_SetWidth }
procedure TOSWBitmap32.SetWidth(Value: Integer);
var
  AlignedWidth: Integer;
begin
  if (Value and 3) > 0 then
    AlignedWidth := (Value and (not 3)) + 4
  else
    AlignedWidth := Value;
  if AlignedWidth <> FWidth then
  begin
    FWidth := AlignedWidth;
    FDataSize := FWidth * FHeight * 4;
    ReallocMem(FData, FDataSize);
  end;
end;
{ @end $4C26F8 }

{ @routine $4C272C TOSWBitmap32_SetHeight }
procedure TOSWBitmap32.SetHeight(Value: Integer);
begin
  if Value <> FHeight then
  begin
    FHeight := Value;
    FDataSize := FWidth * FHeight * 4;
    ReallocMem(FData, FDataSize);
  end;
end;
{ @end $4C272C }

{ @routine $4C2750 TOSWBitmap32_GetScanLine }
function TOSWBitmap32.GetScanLine(Index: Integer): POSWPixel32Array;
begin
  Result := @POSWPixel32Array(FData)^[Index * FWidth];
end;
{ @end $4C2750 }

{ @routine $4C275C TOSWBitmap32_SetAlphaFromIntensity }
procedure TOSWBitmap32.SetAlphaFromIntensity;
var
  Index: Integer;
begin
  for Index := 0 to FDataSize div 4 - 1 do
    with POSWPixel32Array(FData)^[Index] do
      A := (Integer(R) + Integer(G) + Integer(B)) div 3;
end;
{ @end $4C275C }

{ @routine $4C27A4 TOSWBitmap32_SetAlphaTransparentForColor }
procedure TOSWBitmap32.SetAlphaTransparentForColor(Value: TColor);
var
  Color: TOSWPixel24;
begin
  Color.R := OSWCrossPlatform.GetRValue(Value);
  Color.G := OSWCrossPlatform.GetGValue(Value);
  Color.B := OSWCrossPlatform.GetBValue(Value);
  SetAlphaTransparentForColor(Color);
end;
{ @end $4C27A4 }

{ @routine $4C27E4 TOSWBitmap32_SetAlphaTransparentForPixel }
procedure TOSWBitmap32.SetAlphaTransparentForColor(Value: TOSWPixel32); // @identity SetAlphaTransparentForPixel
var
  Color: TOSWPixel24;
begin
  Color.R := Value.R;
  Color.G := Value.G;
  Color.B := Value.B;
  SetAlphaTransparentForColor(Color);
end;
{ @end $4C27E4 }

{ @routine $4C2818 TOSWBitmap32_SetAlphaTransparentForRGB }
procedure TOSWBitmap32.SetAlphaTransparentForColor(Value: TOSWPixel24); // @identity SetAlphaTransparentForRGB
var
  Color: Cardinal;
  I: Integer;
begin
  Color := Cardinal(Value.R) or (Cardinal(Value.G) shl 8) or (Cardinal(Value.B) shl 16);
  for I := 0 to FDataSize div 4 - 1 do
    if (PCardinal(@POSWPixel32Array(FData)^[I])^ and $FFFFFF) = Color then
      POSWPixel32Array(FData)^[I].A := 0
    else
      POSWPixel32Array(FData)^[I].A := 255;
end;
{ @end $4C2818 }

{ @routine $4C2868 TOSWBitmap32_SetAlphaToValue }
procedure TOSWBitmap32.SetAlphaToValue(const Value: Byte);
var
  Index: Integer;
begin
  for Index := 0 to FDataSize div 4 - 1 do
    POSWPixel32Array(FData)^[Index].A := Value;
end;
{ @end $4C2868 }

procedure TOSWBitmap32.SetAlphaToFloatValue(Value: Single);
begin
  SetAlphaToValue(OSWGeometry.Trunc(Value * 255) and $FF);
end;



{ @routine $4C2890 TOSWBitmap32_InvertAlpha }
procedure TOSWBitmap32.InvertAlpha;
var
  Index: Integer;
begin
  for Index := 0 to FDataSize div 4 - 1 do
    POSWPixel32Array(FData)^[Index].A := 255 - POSWPixel32Array(FData)^[Index].A;
end;
{ @end $4C2890 }

{ @routine $4C28BC TOSWBitmap32_SqrtAlpha }
procedure TOSWBitmap32.SqrtAlpha;
var
  Index: Integer;
  SqrtTable: PSqrt255Array;
begin
  SqrtTable := GetSqrt255Array;
  for Index := 0 to FDataSize div 4 - 1 do
    with POSWPixel32Array(FData)^[Index] do
      A := SqrtTable^[(Integer(R) + Integer(G) + Integer(B)) div 3];
end;
{ @end $4C28BC }

{ @routine $4C2910 TOSWBitmap32_BrightnessCorrection }
procedure TOSWBitmap32.BrightnessCorrection(const Factor: Single);
begin
  if Assigned(FData) then BrightenRGBAArray(FData, FDataSize div 4, Factor);
end;
{ @end $4C2910 }

{ @routine $4C2938 TOSWBitmap32_GammaCorrection }
procedure TOSWBitmap32.GammaCorrection(const Gamma: Single);
begin
  if Assigned(FData) then GammaCorrectRGBAArray(FData, FDataSize div 4, Gamma);
end;
{ @end $4C2938 }

procedure TOSWBitmap32.DownSampleByFactor2;
type
  T2Pixel32 = packed array[0..1] of TOSWPixel32;
  P2Pixel32 = ^T2Pixel32;

  procedure ProcessRowPascal(Dest: POSWPixel32; A, B: P2Pixel32; Count: Integer);
  var
    I: Integer;
  begin
    for I := 0 to Count - 1 do
    begin
      Dest^.R := (A^[0].R + A^[1].R + B^[0].R + B^[1].R) shr 2;
      Dest^.G := (A^[0].G + A^[1].G + B^[0].G + B^[1].G) shr 2;
      Dest^.B := (A^[0].B + A^[1].B + B^[0].B + B^[1].B) shr 2;
      Dest^.A := (A^[0].A + A^[1].A + B^[0].A + B^[1].A) shr 2;
      Inc(A);
      Inc(B);
      Inc(Dest);
    end;
  end;

  procedure ProcessRow3DNow(Dest: POSWPixel32; A, B: P2Pixel32; Count: Integer);
  {$IFDEF CPUX86_64}
  begin
    ProcessRowPascal(Dest, A, B, Count);
  end;
  {$ELSE}
  asm
    db $0F,$EF,$C0  // pxor mm0, mm0

@@Loop:
    db $0F,$0D,$81,$00,$01,$00,$00  // prefetch [ecx+256]

    db $0F,$6F,$0A  // movq mm1, [edx]
    db $0F,$6F,$11  // movq mm2, [ecx]

    db $0F,$6F,$D9  // movq mm3, mm1
    db $0F,$6F,$E2  // movq mm4, mm2

    db $0F,$60,$C8  // punpcklbw mm1, mm0
    db $0F,$68,$D8  // punpckhbw mm3, mm0
    db $0F,$FD,$CB  // paddw mm1, mm3

    db $0F,$60,$D0  // punpcklbw mm2, mm0
    db $0F,$68,$E0  // punpckhbw mm4, mm0
    db $0F,$FD,$D4  // paddw mm2, mm4

    db $0F,$FD,$CA  // paddw mm1, mm2

    db $0F,$71,$D1,$02  // psrlw mm1, 2
    db $0F,$67,$C9  // packuswb mm1, mm1
    db $0F,$7E,$08  // movd [eax], mm1

    add edx, 8
    add ecx, 8
    add eax, 4

    dec [Count]
    jnz @@Loop

    db $0F,$0E  // femms
  end;
  {$ENDIF}

var
  Y, HalfWidth, HalfHeight: Integer;
  Dest: POSWPixel32;
  A, B: P2Pixel32;
begin
  if (FWidth <= 1) or (FHeight <= 1) then Exit;
  HalfWidth := FWidth shr 1;
  HalfHeight := FHeight shr 1;
  Dest := @POSWPixel32Array(FData)^[0];
  A := @POSWPixel32Array(FData)^[0];
  B := @POSWPixel32Array(FData)^[FWidth];
  if vSIMD = 1 then
    for Y := 0 to HalfHeight - 1 do
    begin
      ProcessRow3DNow(Dest, A, B, HalfWidth);
      Inc(Dest, HalfWidth);
      Inc(A, FWidth);
      Inc(B, FWidth);
    end
  else
    for Y := 0 to HalfHeight - 1 do
    begin
      ProcessRowPascal(Dest, A, B, HalfWidth);
      Inc(Dest, HalfWidth);
      Inc(A, FWidth);
      Inc(B, FWidth);
    end;
  FWidth := HalfWidth;
  FHeight := HalfHeight;
  FDataSize := FWidth * FHeight * 4;
  ReallocMem(FData, FDataSize);
end;

{ @routine $4C2960 TOSWBitmap32_RegisterAsOpenGLTexture }
procedure TOSWBitmap32.RegisterAsOpenGLTexture(Target: Cardinal; MinFilter: TGLMinFilter;
  InternalFormat: Integer);
var
  Width, Height: Integer;
begin
  RegisterAsOpenGLTexture(Target, MinFilter, InternalFormat, Width, Height);
end;
{ @end $4C2960 }

{ @routine $4C29A4 TOSWBitmap32_UploadTexture }
procedure TOSWBitmap32.RegisterAsOpenGLTexture(Target: Cardinal; MinFilter: TGLMinFilter; InternalFormat: Integer; var Width, Height: Integer); // @identity UploadTexture

  // @nested $4C2980 IsFloat
  function IsFloat(InternalFormat: Integer): Boolean; // @addr $4C2980
  begin
    Result := (InternalFormat = $888A) or (InternalFormat = $888B) or
              (InternalFormat = $881A) or (InternalFormat = $8814);
  end;

var
  TextureWidth, TextureHeight, Maximum: Integer;
  Pixels: Pointer;
begin
  if FDataSize > 0 then
  begin
    TextureWidth := RoundUpToPowerOf2(FWidth);
    TextureHeight := RoundUpToPowerOf2(FHeight);
    glGetIntegerv($0D33, @Maximum);
    if TextureWidth > Maximum then TextureWidth := Maximum;
    if TextureHeight > Maximum then TextureHeight := Maximum;
    Width := TextureWidth;
    Height := TextureHeight;
    if not IsFloat(InternalFormat) then
    begin
      if (TextureWidth <> FWidth) or (TextureHeight <> FHeight) then
      begin
        GetMem(Pixels, TextureWidth * TextureHeight * 4);
        gluScaleImage($1908, FWidth, FHeight, $1401, FData,
          TextureWidth, TextureHeight, $1401, Pixels);
      end
      else
        Pixels := FData;
    end
    else
      Pixels := FData;
    try
      if IsFloat(InternalFormat) then
        glTexImage2D(Target, 0, InternalFormat, TextureWidth, TextureHeight, 0, $1908, $1406, nil)
      else
        case MinFilter of
          miNearest, miLinear:
            glTexImage2D(Target, 0, InternalFormat, TextureWidth, TextureHeight, 0, $1908, $1401, Pixels);
        else
          if GL_SGIS_generate_mipmap and (Target = $0DE1) then
          begin
            glTexParameteri(Target, $8191, 1);
            glTexImage2D(Target, 0, InternalFormat, TextureWidth, TextureHeight, 0, $1908, $1401, Pixels);
          end
          else
            gluBuild2DMipmaps(Target, InternalFormat, TextureWidth, TextureHeight, $1908, $1401, Pixels);
        end;
    finally
      if Pixels <> FData then FreeMem(Pixels);
    end;
  end;
end;
{ @end $4C29A4 }

{ @routine $4C2B68 TOSWBitmap32_ReadPixels }
procedure TOSWBitmap32.ReadPixels(const Bounds: TRect);
begin
  FWidth := (Bounds.Right - Bounds.Left) and $FFFC;
  FHeight := Bounds.Bottom - Bounds.Top;
  FDataSize := FWidth * FHeight * 4;
  ReallocMem(FData, FDataSize);
  glReadPixels(0, 0, FWidth, FHeight, $1908, $1401, FData);
end;
{ @end $4C2B68 }

procedure TOSWBitmap32.ReadDepth(const Bounds: TRect);
begin
  FWidth := (Bounds.Right - Bounds.Left) and $FFFC;
  FHeight := Bounds.Bottom - Bounds.Top;
  FDataSize := FWidth * FHeight * 4;
  ReallocMem(FData, FDataSize);
  glReadPixels(0, 0, FWidth, FHeight, $1902, $1406, FData);
end;

procedure TOSWBitmap32.DepthToLinearized(Near, Far: Single);
var
  I: Integer;
  PixelDepth: PSingle;
  Z: Single;
  Shade: Byte;
  Depth: Single;
begin
  for I := 0 to FDataSize div 4 - 1 do
  begin
    PixelDepth := @POSWPixel32Array(FData)^[I];
    Z := PixelDepth^;
    Depth := 2 * Near / (Far + Near - (Far - Near) * Z);
    Shade := OSWGeometry.Round(ClampValue(Depth * 255, 0, 255));
    POSWPixel32Array(FData)^[I].R := Shade;
    POSWPixel32Array(FData)^[I].G := Shade;
    POSWPixel32Array(FData)^[I].B := Shade;
    POSWPixel32Array(FData)^[I].A := 255;
  end;
end;

procedure TOSWBitmap32.LinearizedDepthToMask;
var
  I: Integer;
begin
  for I := 0 to FDataSize div 4 - 1 do
    if (POSWPixel32Array(FData)^[I].R <> 255) or (POSWPixel32Array(FData)^[I].G <> 255) or
       (POSWPixel32Array(FData)^[I].B <> 255) then
    begin
      POSWPixel32Array(FData)^[I].R := 255;
      POSWPixel32Array(FData)^[I].G := 255;
      POSWPixel32Array(FData)^[I].B := 255;
    end
    else
    begin
      POSWPixel32Array(FData)^[I].R := 0;
      POSWPixel32Array(FData)^[I].G := 0;
      POSWPixel32Array(FData)^[I].B := 0;
    end;
end;

procedure TOSWBitmap32.DepthToNonLinearized;
var
  I: Integer;
  PixelDepth: PSingle;
  Z: Single;
  Shade: Byte;
begin
  for I := 0 to FDataSize div 4 - 1 do
  begin
    PixelDepth := @POSWPixel32Array(FData)^[I];
    Z := PixelDepth^;
    Shade := OSWGeometry.Round(ClampValue(Z * 255, 0, 255));
    POSWPixel32Array(FData)^[I].R := Shade;
    POSWPixel32Array(FData)^[I].G := Shade;
    POSWPixel32Array(FData)^[I].B := Shade;
    POSWPixel32Array(FData)^[I].A := 255;
  end;
end;

procedure TOSWBitmap32.DrawPixels(X, Y: Single);
begin
  glRasterPos2f(X, Y);
  glDrawPixels(FWidth, FHeight, $1908, $1401, FData);
end;

{ @routine $4C2BB8 TOSWBitmap32_GrayScaleToNormalMap }
procedure TOSWBitmap32.GrayScaleToNormalMap(Scale: Single; WrapS, WrapT: Boolean);
var
  X, Y: Integer;
  Horizontal, Vertical, ComponentScale: Single;
  MaxX, MaxY: Integer;
  Row, Below, Above: POSWPixel32Array;
  Pixels: POSWPixel32Array;
  Dest: POSWPixel32;
begin
  if FData <> nil then
  begin
    Pixels := AllocMem(FDataSize);
    try
      MaxX := FWidth - 1;
      MaxY := FHeight - 1;
      Dest := @Pixels^[0];
      for Y := 0 to FHeight - 1 do
      begin
        Row := ScanLine[Y];
        if WrapT then
        begin
          Above := ScanLine[(Y - 1) and MaxY];
          Below := ScanLine[(Y + 1) and MaxY];
        end
        else
        begin
          if Y > 0 then Above := ScanLine[Y - 1] else Above := Row;
          if Y < FHeight - 1 then Below := ScanLine[Y + 1] else Below := Row;
        end;
        for X := 0 to FWidth - 1 do
        begin
          if WrapS then
            Horizontal := (Integer(Row^[(X - 1) and MaxX].G) - Integer(Row^[(X + 1) and MaxX].G)) * Scale
          else if FWidth <= 1 then
            Horizontal := 0
          else if X = 0 then
            Horizontal := (Integer(Row^[X].G) - Integer(Row^[X + 1].G)) * Scale
          else if X < FWidth - 1 then
            Horizontal := (Integer(Row^[X - 1].G) - Integer(Row^[X + 1].G)) * Scale
          else
            Horizontal := (Integer(Row^[X - 1].G) - Integer(Row^[X].G)) * Scale;
          Vertical := (Integer(Above^[X].G) - Integer(Below^[X].G)) * Scale;
          ComponentScale := RSqrt(Horizontal * Horizontal + Vertical * Vertical + 1) * 127;
          with Dest^ do
          begin
            R := OSWGeometry.Round(128 + ClampValue(Horizontal * ComponentScale, -128, 127));
            G := OSWGeometry.Round(128 + ClampValue(Vertical * ComponentScale, -128, 127));
            B := OSWGeometry.Round(128 + ClampValue(ComponentScale, -128, 127));
            A := 255;
          end;
          Inc(Dest);
        end;
      end;
      Move(Pixels^, FData^, FDataSize);
    finally
      FreeMem(Pixels);
    end;
  end;
end;
{ @end $4C2BB8 }

procedure TOSWBitmap32.NormalizeNormalMap;
const
  cInv128: Single = 1 / 128;
var
  X, Y: Integer;
  R, G, B, InvLength: Single;
  Row: POSWPixel32Array;
  Pixel: POSWPixel32;
begin
  if Assigned(FData) then
    for Y := 0 to FHeight - 1 do
    begin
      Row := @POSWPixel32Array(FData)^[Y * FWidth];
      for X := 0 to FWidth - 1 do
      begin
        Pixel := @Row^[X];
        R := (Pixel^.R - 128) * cInv128;
        G := (Pixel^.G - 128) * cInv128;
        B := (Pixel^.B - 128) * cInv128;
        InvLength := RSqrt(R * R + G * G + B * B);
        Pixel^.R := OSWGeometry.Round(128 + 127 * ClampValue(R * InvLength, -1, 1));
        Pixel^.G := OSWGeometry.Round(128 + 127 * ClampValue(G * InvLength, -1, 1));
        Pixel^.B := OSWGeometry.Round(128 + 127 * ClampValue(B * InvLength, -1, 1));
      end;
    end;
end;

// @unit-initialization $4C2EB8
// @unit-finalization $4C2E88
initialization

end.
