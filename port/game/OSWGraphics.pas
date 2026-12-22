unit OSWGraphics;
{$I oc3.inc}

{ Ported from this repository's decomp/ recovery and the game binary (0x4C2040..0x4C2EB8).
  TOSWBitmap32 (native VMT 0x4C1FF8, parent TPersistent, InstanceSize 0x18): FData +04, FWidth +08,
  FHeight +0C, FDataSize +10, FVerticalReverseOnAssignFromBitmap +14 (fields evidenced by the code).
  Every body was written from the disassembly; i386 asm pixel converters became Pascal. }

interface

uses Windows, Classes, SysUtils, Graphics, OSWOpenGL, OSWMisc;

type
  TOSWPixel24 = packed record
    r, g, b: Byte;
  end;
  POSWPixel24 = ^TOSWPixel24;

  TOSWPixel32 = packed record
    r, g, b, a: Byte;
  end;
  POSWPixel32 = ^TOSWPixel32;

  TOSWPixel32Array = array[0..MaxInt shr 3] of TOSWPixel32;
  POSWPixel32Array = ^TOSWPixel32Array;

  TOSWBitmap32 = class(TPersistent)
  public
    FData: POSWPixel32Array;                        { 04 }
    FWidth: Integer;                                { 08 }
    FHeight: Integer;                               { 0C }
    FDataSize: Integer;                             { 10 }
    FVerticalReverseOnAssignFromBitmap: Boolean;    { 14 }
  public
    constructor Create;                                              { 0x4C2214 }
    destructor Destroy; override;                                    { 0x4C224C }
    procedure Assign(Source: TPersistent); override;                 { 0x4C2284 }
    procedure Sub_004C2458(ABitmap: TBitmap);                        { AssignFrom24BitsBitmap }
    procedure Sub_004C2528(ABitmap: TBitmap);                        { AssignFrom32BitsBitmap }
    function Sub_004C25FC(ABitmap: TBitmap = nil): TBitmap;          { Create32BitsBitmap }
    function Sub_004C26E4: Boolean;                                  { IsEmpty }
    procedure Sub_004C26F8(Value: Integer);                          { SetWidth }
    procedure Sub_004C272C(Value: Integer);                          { SetHeight }
    function Sub_004C2750(Index: Integer): POSWPixel32Array;         { GetScanLine }
    procedure Sub_004C275C;                                          { SetAlphaFromIntensity }
    procedure Sub_004C27A4(const AColor: TColor);                    { SetAlphaTransparentForColor (TColor) }
    procedure Sub_004C27E4(const AColor: TOSWPixel32);               { SetAlphaTransparentForColor (pixel32) }
    procedure Sub_004C2818(const AColor: TOSWPixel24);               { SetAlphaTransparentForColor (pixel24) }
    procedure Sub_004C2868(const AValue: Byte);                      { SetAlphaToValue }
    procedure Sub_004C2890;                                          { InvertAlpha }
    procedure Sub_004C28BC;                                          { SqrtAlpha }
    procedure Sub_004C2910(const Factor: Single);                    { BrightnessCorrection }
    procedure Sub_004C2938(const Gamma: Single);                     { GammaCorrection }
    procedure Sub_004C2960(Target: Cardinal; MinFilter: TGLMinFilter; TexFormat: Integer); { RegisterAsOpenGLTexture }
    procedure Sub_004C29A4(Target: Cardinal; MinFilter: TGLMinFilter; TexFormat: Integer;
      out Width, Height: Integer);                                   { RegisterAsOpenGLTexture (size) }
    procedure Sub_004C2B68(const Area: TRect);                       { ReadPixels }
    procedure Sub_004C2BB8(const Scale: Single; WrapX: Boolean = True; WrapY: Boolean = True); { GrayScaleToNormalMap }
    property Data: POSWPixel32Array read FData;
    property DataSize: Integer read FDataSize;
    property Width: Integer read FWidth write Sub_004C26F8;
    property Height: Integer read FHeight write Sub_004C272C;
    property ScanLine[Index: Integer]: POSWPixel32Array read Sub_004C2750;
    property VerticalReverseOnAssignFromBitmap: Boolean read FVerticalReverseOnAssignFromBitmap
      write FVerticalReverseOnAssignFromBitmap;
  end;

procedure Sub_004C2040(Base: Pointer; PixelCount: Integer; Gamma: Single);      { GammaCorrectRGBAArray }
procedure Sub_004C2128(Base: Pointer; PixelCount: Integer; Factor: Single);     { BrightenRGBAArray }
procedure Sub_004C21B8(Src, Dest: Pointer; PixelCount: Integer);               { BGR24ToRGBA32 }
procedure Sub_004C21F4(Src, Dest: Pointer; PixelCount: Integer);               { BGRA32ToRGBA32 }
function Sub_004C2980(TexFormat: Integer): Boolean;                            { IsFloatFormat }

implementation

uses OSWGeometry, OSWUtils, OSWCrossPlatform, OC3Diag;

var
  NormalMapEdgeLogged: Boolean = False;

const
  { 0x4C2108 / 0x4C2118 (Extended) }
  cGammaMin: Extended = 0.1;
  cInv255: Extended = 1 / 255;

{ 0x4C2040 }
procedure Sub_004C2040(Base: Pointer; PixelCount: Integer; Gamma: Single);
var
  VGamma, F: Single;
  I: Integer;
  GammaLut: array[0..255] of Byte;
  P: PByte;
begin
  if PixelCount < 1 then Exit;
  if cGammaMin > Gamma then
    VGamma := 10
  else
    VGamma := 1 / Gamma;
  for I := 0 to 255 do
  begin
    F := I * cInv255;
    F := Sub_004A6410(F, VGamma) * 255;
    GammaLut[I] := Byte(Sub_004A6A5C(F));
  end;
  P := Base;
  for I := 0 to PixelCount - 1 do
  begin
    P^ := GammaLut[P^];
    Inc(P);
    P^ := GammaLut[P^];
    Inc(P);
    P^ := GammaLut[P^];
    Inc(P, 2);
  end;
end;

{ 0x4C2128 }
procedure Sub_004C2128(Base: Pointer; PixelCount: Integer; Factor: Single);
var
  Lut: array[0..255] of Byte;
  I, V: Integer;
  F: Single;
  P: PByte;
begin
  if PixelCount < 1 then Exit;
  for I := 0 to 255 do
  begin
    F := I * Factor;
    V := Sub_004A6A5C(F);
    if V > 255 then V := 255;
    Lut[I] := Byte(V);
  end;
  P := Base;
  for I := 0 to PixelCount - 1 do
  begin
    P^ := Lut[P^];
    Inc(P);
    P^ := Lut[P^];
    Inc(P);
    P^ := Lut[P^];
    Inc(P, 2);
  end;
end;

{ 0x4C21B8 (BSWAP asm): BGR -> RGBA, alpha 255; the last pixel reads only 3 bytes }
procedure Sub_004C21B8(Src, Dest: Pointer; PixelCount: Integer);
var
  S, D: PByte;
  I: Integer;
begin
  S := Src;
  D := Dest;
  for I := 1 to PixelCount do
  begin
    D[0] := S[2];
    D[1] := S[1];
    D[2] := S[0];
    D[3] := $FF;
    Inc(S, 3);
    Inc(D, 4);
  end;
end;

{ 0x4C21F4 (BSWAP asm): BGRA -> RGBA }
procedure Sub_004C21F4(Src, Dest: Pointer; PixelCount: Integer);
var
  S, D: PByte;
  I: Integer;
begin
  S := Src;
  D := Dest;
  for I := 1 to PixelCount do
  begin
    D[0] := S[2];
    D[1] := S[1];
    D[2] := S[0];
    D[3] := S[3];
    Inc(S, 4);
    Inc(D, 4);
  end;
end;

{ 0x4C2980 }
function Sub_004C2980(TexFormat: Integer): Boolean;
begin
  Result := (TexFormat = $888A) or (TexFormat = $888B) or (TexFormat = $881A) or (TexFormat = $8814);
end;

{ TOSWBitmap32 }

{ 0x4C2214 }
constructor TOSWBitmap32.Create;
begin
  inherited Create;
end;

{ 0x4C224C }
destructor TOSWBitmap32.Destroy;
begin
  if FData <> nil then
  begin
    FreeMem(FData);
    FData := nil;
  end;
  inherited Destroy;
end;

{ 0x4C2284 }
procedure TOSWBitmap32.Assign(Source: TPersistent);
var
  Bmp: TBitmap;
  Graphic: TGraphic;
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
    FDataSize := TOSWBitmap32(Source).FDataSize;
    FWidth := TOSWBitmap32(Source).FWidth;
    FHeight := TOSWBitmap32(Source).FHeight;
    ReallocMem(FData, FDataSize);
    Move(TOSWBitmap32(Source).FData^, FData^, FDataSize);
  end
  else if Source is TGraphic then
  begin
    Graphic := TGraphic(Source);
    if (Source is TBitmap) and (TBitmap(Source).PixelFormat in [pf24bit, pf32bit])
      and ((Graphic.Width and 3) = 0) then
    begin
      if TBitmap(Source).PixelFormat = pf24bit then
        Sub_004C2458(TBitmap(Source))
      else
        Sub_004C2528(TBitmap(Source));
    end
    else
    begin
      Bmp := TBitmap.Create;
      try
        Bmp.PixelFormat := pf24bit;
        Bmp.Height := Graphic.Height;
        if (Graphic.Width and 3) = 0 then
        begin
          Bmp.Width := Graphic.Width;
          Bmp.Canvas.Draw(0, 0, Graphic);
        end
        else
        begin
          Bmp.Width := (Graphic.Width and $FFFC) + 4;
          Bmp.Canvas.StretchDraw(Bounds(0, 0, Bmp.Width, Bmp.Height), Graphic);
        end;
        Sub_004C2458(Bmp);
      finally
        Bmp.Free;
      end;
    end;
  end
  else
    inherited;
end;

{ 0x4C2458 }
procedure TOSWBitmap32.Sub_004C2458(ABitmap: TBitmap);
var
  Y: Integer;
  RowOffset: PtrInt;
  RowStart: PByte;
  PDest: PByte;
begin
  FWidth := ABitmap.Width;
  FHeight := ABitmap.Height;
  FDataSize := FWidth * FHeight * 4;
  ReallocMem(FData, FDataSize);
  if FHeight > 0 then
  begin
    PDest := PByte(FData) + FWidth * 4 * (FHeight - 1);
    if FHeight = 1 then
      Sub_004C21B8(Sub_00891620(ABitmap, 0), PDest, FWidth)
    else
    begin
      if FVerticalReverseOnAssignFromBitmap then
      begin
        RowStart := Sub_00891620(ABitmap, FHeight - 1);
        RowOffset := PByte(Sub_00891620(ABitmap, FHeight - 2)) - RowStart;
      end
      else
      begin
        RowStart := Sub_00891620(ABitmap, 0);
        RowOffset := PByte(Sub_00891620(ABitmap, 1)) - RowStart;
      end;
      for Y := 0 to FHeight - 1 do
      begin
        Sub_004C21B8(RowStart, PDest, FWidth);
        Dec(PDest, FWidth * 4);
        Inc(RowStart, RowOffset);
      end;
    end;
  end;
end;

{ 0x4C2528 }
procedure TOSWBitmap32.Sub_004C2528(ABitmap: TBitmap);
var
  Y: Integer;
  RowOffset: PtrInt;
  RowStart: PByte;
  PDest: PByte;
begin
  FWidth := ABitmap.Width;
  FHeight := ABitmap.Height;
  FDataSize := FWidth * FHeight * 4;
  ReallocMem(FData, FDataSize);
  if FHeight > 0 then
  begin
    PDest := PByte(FData) + FWidth * 4 * (FHeight - 1);
    if FVerticalReverseOnAssignFromBitmap then
    begin
      RowStart := Sub_00891620(ABitmap, FHeight - 1);
      if FHeight > 1 then
        RowOffset := PByte(Sub_00891620(ABitmap, FHeight - 2)) - RowStart
      else
        RowOffset := 0;
    end
    else
    begin
      RowStart := Sub_00891620(ABitmap, 0);
      if FHeight > 1 then
        RowOffset := PByte(Sub_00891620(ABitmap, 1)) - RowStart
      else
        RowOffset := 0;
    end;
    for Y := 0 to FHeight - 1 do
    begin
      Sub_004C21F4(RowStart, PDest, FWidth);
      Dec(PDest, FWidth * 4);
      Inc(RowStart, RowOffset);
    end;
  end;
end;

{ 0x4C25FC }
function TOSWBitmap32.Sub_004C25FC(ABitmap: TBitmap): TBitmap;
var
  Y, X: Integer;
  Src, Dst: PByte;
begin
  if ABitmap = nil then
    Result := TBitmap.Create
  else
    Result := ABitmap;
  Result.PixelFormat := pf32bit;
  Result.Width := FWidth;
  Result.Height := FHeight;
  if FHeight > 0 then
  begin
    Src := PByte(FData) + FWidth * 4 * (FHeight - 1);
    for Y := 0 to FHeight - 1 do
    begin
      Dst := Sub_00891620(Result, Y);
      for X := 0 to FWidth - 1 do
      begin
        Dst[X * 4] := Src[X * 4 + 2];
        Dst[X * 4 + 1] := Src[X * 4 + 1];
        Dst[X * 4 + 2] := Src[X * 4];
        Dst[X * 4 + 3] := Src[X * 4 + 3];
      end;
      Dec(Src, FWidth * 4);
    end;
  end;
end;

{ 0x4C26E4 }
function TOSWBitmap32.Sub_004C26E4: Boolean;
begin
  Result := (FWidth = 0) or (FHeight = 0);
end;

{ 0x4C26F8: the rounding mask is 16-bit ($FFFC) as in the original }
procedure TOSWBitmap32.Sub_004C26F8(Value: Integer);
begin
  if (Value and 3) > 0 then
    Value := (Value and $FFFC) + 4;
  if Value <> FWidth then
  begin
    FWidth := Value;
    FDataSize := FWidth * FHeight * 4;
    ReallocMem(FData, FDataSize);
  end;
end;

{ 0x4C272C }
procedure TOSWBitmap32.Sub_004C272C(Value: Integer);
begin
  if Value <> FHeight then
  begin
    FHeight := Value;
    FDataSize := FWidth * FHeight * 4;
    ReallocMem(FData, FDataSize);
  end;
end;

{ 0x4C2750 }
function TOSWBitmap32.Sub_004C2750(Index: Integer): POSWPixel32Array;
begin
  Result := POSWPixel32Array(PByte(FData) + Index * FWidth * 4);
end;

{ 0x4C275C }
procedure TOSWBitmap32.Sub_004C275C;
var
  I: Integer;
begin
  for I := 0 to (FDataSize div 4) - 1 do
    with FData^[I] do
      a := Byte((Integer(r) + Integer(g) + Integer(b)) div 3);
end;

{ 0x4C27A4: R/G/B through OSWCrossPlatform 0x891324 (returns the low byte) / 0x891328 / 0x89132C }
procedure TOSWBitmap32.Sub_004C27A4(const AColor: TColor);
var
  C: TOSWPixel24;
begin
  C.r := Byte(AColor);
  C.g := Sub_00891328(LongWord(AColor));
  C.b := Sub_0089132C(LongWord(AColor));
  Sub_004C2818(C);
end;

{ 0x4C27E4 }
procedure TOSWBitmap32.Sub_004C27E4(const AColor: TOSWPixel32);
var
  C: TOSWPixel24;
begin
  C.r := AColor.r;
  C.g := AColor.g;
  C.b := AColor.b;
  Sub_004C2818(C);
end;

{ 0x4C2818 }
procedure TOSWBitmap32.Sub_004C2818(const AColor: TOSWPixel24);
var
  I: Integer;
  Ref: LongWord;
begin
  Ref := LongWord(AColor.r) or (LongWord(AColor.g) shl 8) or (LongWord(AColor.b) shl 16);
  for I := 0 to (FDataSize div 4) - 1 do
    if (PLongWord(@FData^[I])^ and $FFFFFF) = Ref then
      FData^[I].a := 0
    else
      FData^[I].a := 255;
end;

{ 0x4C2868 }
procedure TOSWBitmap32.Sub_004C2868(const AValue: Byte);
var
  I: Integer;
begin
  for I := 0 to (FDataSize div 4) - 1 do
    FData^[I].a := AValue;
end;

{ 0x4C2890 }
procedure TOSWBitmap32.Sub_004C2890;
var
  I: Integer;
begin
  for I := 0 to (FDataSize div 4) - 1 do
    FData^[I].a := 255 - FData^[I].a;
end;

{ 0x4C28BC }
procedure TOSWBitmap32.Sub_004C28BC;
var
  I: Integer;
  SqrtTable: PSqrt255Array;
begin
  SqrtTable := Sub_0089A6B8;
  for I := 0 to (FDataSize div 4) - 1 do
    with FData^[I] do
      a := SqrtTable^[(Integer(r) + Integer(g) + Integer(b)) div 3];
end;

{ 0x4C2910 }
procedure TOSWBitmap32.Sub_004C2910(const Factor: Single);
begin
  if FData <> nil then
    Sub_004C2128(FData, FDataSize div 4, Factor);
end;

{ 0x4C2938 }
procedure TOSWBitmap32.Sub_004C2938(const Gamma: Single);
begin
  if FData <> nil then
    Sub_004C2040(FData, FDataSize div 4, Gamma);
end;

{ 0x4C2960 }
procedure TOSWBitmap32.Sub_004C2960(Target: Cardinal; MinFilter: TGLMinFilter; TexFormat: Integer);
var
  W, H: Integer;
begin
  Sub_004C29A4(Target, MinFilter, TexFormat, W, H);
end;

{ 0x4C29A4 }
procedure TOSWBitmap32.Sub_004C29A4(Target: Cardinal; MinFilter: TGLMinFilter; TexFormat: Integer;
  out Width, Height: Integer);
var
  W2, H2, MaxSize: Integer;
  Buffer: Pointer;
begin
  if FDataSize <= 0 then Exit;
  W2 := Sub_0089A218(FWidth);
  H2 := Sub_0089A218(FHeight);
  glGetIntegerv(GL_MAX_TEXTURE_SIZE, @MaxSize);
  if W2 > MaxSize then W2 := MaxSize;
  if H2 > MaxSize then H2 := MaxSize;
  Width := W2;
  Height := H2;
  if not Sub_004C2980(TexFormat) then
  begin
    if (W2 <> FWidth) or (H2 <> FHeight) then
    begin
      GetMem(Buffer, W2 * H2 * 4);
      gluScaleImage(GL_RGBA, FWidth, FHeight, GL_UNSIGNED_BYTE, FData, W2, H2, GL_UNSIGNED_BYTE, Buffer);
    end
    else
      Buffer := FData;
  end
  else
    Buffer := FData;
  try
    if Sub_004C2980(TexFormat) then
      glTexImage2D(Target, 0, TexFormat, W2, H2, 0, GL_RGBA, GL_FLOAT, nil)
    else if Ord(MinFilter) < 2 then
      glTexImage2D(Target, 0, TexFormat, W2, H2, 0, GL_RGBA, GL_UNSIGNED_BYTE, Buffer)
    else if GL_SGIS_generate_mipmap and (Target = GL_TEXTURE_2D) then
    begin
      glTexParameteri(Target, GL_GENERATE_MIPMAP_SGIS, 1);
      glTexImage2D(Target, 0, TexFormat, W2, H2, 0, GL_RGBA, GL_UNSIGNED_BYTE, Buffer);
    end
    else
      gluBuild2DMipmaps(Target, TexFormat, W2, H2, GL_RGBA, GL_UNSIGNED_BYTE, Buffer);
  finally
    if Pointer(FData) <> Buffer then
      FreeMem(Buffer);
  end;
end;

{ 0x4C2B68 }
procedure TOSWBitmap32.Sub_004C2B68(const Area: TRect);
begin
  FWidth := (Area.Right - Area.Left) and $FFFC;
  FHeight := Area.Bottom - Area.Top;
  FDataSize := FWidth * FHeight * 4;
  ReallocMem(FData, FDataSize);
  glReadPixels(0, 0, FWidth, FHeight, GL_RGBA, GL_UNSIGNED_BYTE, FData);
end;

{ 0x4C2BB8 }
procedure TOSWBitmap32.Sub_004C2BB8(const Scale: Single; WrapX, WrapY: Boolean);
var
  X, Y, WMask, HMask: Integer;
  NewData, P: PByte;
  CurRow, PrevRow, NextRow: PByte;
  DX, DY, InvLen, T, F: Single;

  function G(Row: PByte; Index: Integer): Integer; inline;   { green byte of pixel Index }
  begin
    Result := (Row + Index * 4 + 1)^;
  end;

  function Clamp(V: Single): Byte;
  var
    C: Single;
  begin
    C := Sub_004A6E64(V, -128, 127) + 128;
    Result := Byte(Sub_004A6A5C(C));
  end;

begin
  if FData = nil then Exit;
  NewData := AllocMem(FDataSize);
  try
    WMask := FWidth - 1;
    HMask := FHeight - 1;
    P := NewData;
    for Y := 0 to FHeight - 1 do
    begin
      CurRow := PByte(Sub_004C2750(Y));
      if WrapY then
      begin
        PrevRow := PByte(Sub_004C2750((Y - 1) and HMask));
        NextRow := PByte(Sub_004C2750((Y + 1) and HMask));
      end
      else
      begin
        if Y > 0 then
          PrevRow := PByte(Sub_004C2750(Y - 1))
        else
          PrevRow := CurRow;
        if Y < FHeight - 1 then
          NextRow := PByte(Sub_004C2750(Y + 1))
        else
          NextRow := CurRow;
      end;
      for X := 0 to FWidth - 1 do
      begin
        if WrapX then
          DX := (G(CurRow, (X - 1) and WMask) - G(CurRow, (X + 1) and WMask)) * Scale
        else if (X = 0) and ((FWidth > 1) or (Y < FHeight - 1)) then
          DX := (G(CurRow, X) - G(CurRow, X + 1)) * Scale   // (one pixel wide: X + 1 is the next row's first pixel, as the original)
        else if X = 0 then
          DX := 0   // PORT: one pixel wide, the last row: the original reads past the image
        else if X < FWidth - 1 then
          DX := (G(CurRow, X - 1) - G(CurRow, X)) * Scale
        else if Y < FHeight - 1 then
          DX := (G(CurRow, X - 1) - G(CurRow, X + 1)) * Scale   // the first pixel of the next row, as the original
        else
        begin
          { PORT: the last pixel of the last row: the original reads one pixel past the image (the heap behind it);
            the port takes the pixel itself }
          DX := (G(CurRow, X - 1) - G(CurRow, X)) * Scale;
          if not NormalMapEdgeLogged then
          begin
            NormalMapEdgeLogged := True;
            DiagSessionWrite(Format('graphics: a normal map (%d x %d, no wrap) read its last pixel past the image ' +
              'in the original; the port uses the pixel itself', [FWidth, FHeight]));
          end;
        end;
        DY := (G(PrevRow, X) - G(NextRow, X)) * Scale;
        T := DX * DX + DY * DY + 1;
        InvLen := Sub_004A6934(T) * 127;
        F := DX * InvLen;
        P[0] := Clamp(F);
        F := DY * InvLen;
        P[1] := Clamp(F);
        P[2] := Clamp(InvLen);
        P[3] := 255;
        Inc(P, 4);
      end;
    end;
    Move(NewData^, FData^, FDataSize);
  finally
    FreeMem(NewData);
  end;
end;

end.
