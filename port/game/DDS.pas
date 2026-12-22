unit DDS;
{$I oc3.inc}

{ The DDS (DXT1/DXT3/DXT5) image of the game (native unit DDS): loading of compressed DDS files, software
  decompression into 32-bit bitmaps and the upload to OpenGL. Translated from this repository's decomp/ recovery and
  the game binary (decomp/game-g/cossacks.exe). }

interface

uses Classes, SysUtils;

type
  EDDSException = class(Exception);              { VMT 0x88D8D8 }

  { the 128 bytes at the start of a DDS file: 'DDS ' and the surface description }
  TDDSFileHeader = packed record
    Magic: array[0..3] of AnsiChar;              { 00 }
    dwSize: LongWord;                            { 04 }
    dwFlags: LongWord;                           { 08 }
    dwHeight: LongWord;                          { 0C }
    dwWidth: LongWord;                           { 10 }
    dwPitchOrLinearSize: LongWord;               { 14 }
    dwDepth: LongWord;                           { 18 }
    dwMipMapCount: LongWord;                     { 1C }
    dwReserved1: array[0..10] of LongWord;       { 20 }
    ddpfSize: LongWord;                          { 4C }
    ddpfFlags: LongWord;                         { 50 }
    ddpfFourCC: LongWord;                        { 54 }
    ddpfRGBBitCount: LongWord;                   { 58 }
    ddpfRBitMask, ddpfGBitMask, ddpfBBitMask, ddpfAlphaBitMask: LongWord;   { 5C }
    dwCaps1: LongWord;                           { 6C }
    dwCaps2: LongWord;                           { 70 }
    dwReserved2: array[0..2] of LongWord;        { 74 }
  end;

  TDDSImage32 = class(TObject)
  public
    FOwner: TPersistent;                         { 04 (the TOSWDDSImage) }
    FFormat: Cardinal;                           { 08 GL compressed format }
    FHeader: TDDSFileHeader;                     { 0C }
    FComponents: Integer;                        { 8C }
    FHeight: Integer;                            { 90 }
    FWidth: Integer;                             { 94 }
    FMipLevels: Integer;                         { 98 }
    FData: Pointer;                              { 9C }
  public
    constructor Create(AOwner: TPersistent);                                     { 0x88E3F8 }
    destructor Destroy; override;                                                { 0x88E448 }
    procedure Sub_0088E474(Target: Cardinal);                                    { RegisterAsOpenGLTexture }
    procedure Sub_0088E770;                                                      { release the local data }
    procedure Sub_0088E78C(const FileName: AnsiString; IgnoreDetailLevel: Boolean);  { LoadFromFile }
    procedure Sub_0088E7E0(Stream: TStream; IgnoreDetailLevel: Boolean);         { LoadFromStream }
    function Sub_0088EC6C(Size: Integer): Pointer;                               { data buffer of Size bytes }
    function Sub_0088ECA4: Pointer;                                              { Data }
    property Format: Cardinal read FFormat;
    property Width: Integer read FWidth;
    property Height: Integer read FHeight;
    property MipLevels: Integer read FMipLevels;
    property Data: Pointer read Sub_0088ECA4;
  end;

procedure Sub_0088D8E8(Value: Byte);                                     { set the detail level }
function Sub_0088D8F0: Byte;                                             { detail level }
function Sub_0088D8F8: Boolean;                                          { shared buffer enabled }
procedure Sub_0088D900(Value: Boolean);                                  { enable the shared buffer }
procedure Sub_0088D908;                                                  { release the shared buffer }
function Sub_0088D92C: Pointer;                                          { shared buffer }
function Sub_0088D934(Size: Integer): Pointer;                           { resize the shared buffer }
function Sub_0088D984(const FileName: AnsiString): Boolean;              { IsDDSFile }
procedure Sub_0088D9EC(col: Word; var r, g, b: Byte);                    { DecodeColor565 }
procedure Sub_0088DA14(encData, decData: Pointer; w, h: Integer);        { DecodeDXT1toBitmap32 }
procedure Sub_0088DCC8(encData, decData: Pointer; w, h: Integer);        { DecodeDXT3toBitmap32 }
procedure Sub_0088DF98(encData, decData: Pointer; w, h: Integer);        { DecodeDXT5toBitmap32 }
{ PORT: the bytes the compressed upload (0x88E474) reads: at least one block for every mip level }
function DDSUploadBytes(W, H, MipLevels, BlockSize: Integer): Integer;

var
  vDDSDetailLevel: Byte = 0;                     { 0x8FB058 }
  vDDSSharedData: Pointer = nil;                 { 0x8FB05C }
  vDDSSharedCapacity: Integer = 0;               { 0x8FB060 }
  vDDSUseSharedBuffer: Boolean = False;          { 0x8FB064 }

implementation

uses OSWOpenGL, OSWMisc, OSWGraphics, OSWApplicationFileIO, ValueReader, OSWTexture, OC3Diag;

var
  ShortDataLogged: Boolean = False;

const
  { the copies of the texture format tables of OSWTexture (0x8FB068 / 0x8FB0A0, indexed from 1) }
  cDDSTextureFormatToOpenGL: array[1..14] of Integer = (
    $8051, $8058, $8050, $8056, $803C, $8040, $8045, $804B, $1902, $81A5, $81A6, $8051, $881A, $8814);
  cDDSCompressedTextureFormatToOpenGL: array[1..14] of Integer = (
    $84ED, $84EE, $84ED, $84EE, $84E9, $84EA, $84EB, $84EC, $1902, $81A5, $81A6, $84ED, 0, 0);

var
  G009052E0: Integer = 0;                        { 0x9052E0 (unit init counter) }

type
  TColorBlock = array[0..3] of array[0..3] of Byte;

{ 0x88D8E8 }
procedure Sub_0088D8E8(Value: Byte);
begin
  vDDSDetailLevel := Value;
end;

{ 0x88D8F0 }
function Sub_0088D8F0: Byte;
begin
  Result := vDDSDetailLevel;
end;

{ 0x88D8F8 }
function Sub_0088D8F8: Boolean;
begin
  Result := vDDSUseSharedBuffer;
end;

{ 0x88D900 }
procedure Sub_0088D900(Value: Boolean);
begin
  vDDSUseSharedBuffer := Value;
end;

{ 0x88D908 }
procedure Sub_0088D908;
begin
  if vDDSSharedData <> nil then
  begin
    FreeMem(vDDSSharedData);
    vDDSSharedData := nil;
    vDDSSharedCapacity := 0;
  end;
end;

{ 0x88D92C }
function Sub_0088D92C: Pointer;
begin
  Result := vDDSSharedData;
end;

{ 0x88D934 }
function Sub_0088D934(Size: Integer): Pointer;
begin
  if (vDDSSharedData = nil) and (Size > 0) then
  begin
    GetMem(vDDSSharedData, Size);
    vDDSSharedCapacity := Size;
  end
  else if Size > vDDSSharedCapacity then
  begin
    ReallocMem(vDDSSharedData, Size);
    vDDSSharedCapacity := Size;
  end
  else if Size = 0 then
    Sub_0088D908;
  Result := vDDSSharedData;
end;

function DDSUploadBytes(W, H, MipLevels, BlockSize: Integer): Integer;
var
  Lvl: Integer;
begin
  if MipLevels = 0 then
    Exit(((W + 3) div 4) * ((H + 3) div 4) * BlockSize);
  Result := 0;
  for Lvl := 0 to MipLevels - 1 do
  begin
    if W = 0 then W := 1;
    if H = 0 then H := 1;
    Inc(Result, ((W + 3) div 4) * ((H + 3) div 4) * BlockSize);
    W := W div 2;
    H := H div 2;
  end;
end;

{ 0x88D984 }
function Sub_0088D984(const FileName: AnsiString): Boolean;
begin
  if SameText(Sub_008467EC(FileName), 'DDS') then
    Result := True
  else
    Result := False;
end;

{ 0x88D9EC: the game names the low five bits r }
procedure Sub_0088D9EC(col: Word; var r, g, b: Byte);
begin
  r := col and $1F;
  g := (col shr 5) and $3F;
  b := (col shr 11) and $1F;
end;

procedure BuildColorBlock(col0, col1: Word; var colors: TColorBlock);
var
  r0, g0, b0, r1, g1, b1: Byte;
begin
  Sub_0088D9EC(col0, r0, g0, b0);
  Sub_0088D9EC(col1, r1, g1, b1);
  colors[0][0] := r0 shl 3;
  colors[0][1] := g0 shl 2;
  colors[0][2] := b0 shl 3;
  colors[0][3] := $FF;
  colors[1][0] := r1 shl 3;
  colors[1][1] := g1 shl 2;
  colors[1][2] := b1 shl 3;
  colors[1][3] := $FF;
end;

procedure StoreColorBlock(decData: PByteArray; x, y, w, h: Integer; bitmask: Cardinal; const colors: TColorBlock);
var
  i, j, k, select: Integer;
begin
  k := 0;
  for j := 0 to 3 do
    for i := 0 to 3 do
    begin
      select := (bitmask and (3 shl (k * 2))) shr (k * 2);
      if ((4 * x + i) < w) and ((4 * y + j) < h) then
        PCardinal(@decData^[((4 * y + j) * w + (4 * x + i)) * 4])^ := PCardinal(@colors[select])^;
      Inc(k);
    end;
end;

{ 0x88DA14 }
procedure Sub_0088DA14(encData, decData: Pointer; w, h: Integer);
var
  temp: PByte;
  bitmask: Cardinal;
  x, y: Integer;
  col0, col1: Word;
  colors: TColorBlock;
begin
  if not (Assigned(encData) and Assigned(decData)) then Exit;
  temp := PByte(encData);
  for y := 0 to (h div 4) - 1 do
    for x := 0 to (w div 4) - 1 do
    begin
      col0 := PWord(temp)^;
      Inc(temp, 2);
      col1 := PWord(temp)^;
      Inc(temp, 2);
      bitmask := PCardinal(temp)^;
      Inc(temp, 4);
      BuildColorBlock(col0, col1, colors);
      if col0 > col1 then
      begin
        colors[2][0] := (2 * colors[0][0] + colors[1][0] + 1) div 3;
        colors[2][1] := (2 * colors[0][1] + colors[1][1] + 1) div 3;
        colors[2][2] := (2 * colors[0][2] + colors[1][2] + 1) div 3;
        colors[2][3] := $FF;
        colors[3][0] := (colors[0][0] + 2 * colors[1][0] + 1) div 3;
        colors[3][1] := (colors[0][1] + 2 * colors[1][1] + 1) div 3;
        colors[3][2] := (colors[0][2] + 2 * colors[1][2] + 1) div 3;
        colors[3][3] := $FF;
      end
      else
      begin
        colors[2][0] := (colors[0][0] + colors[1][0]) div 2;
        colors[2][1] := (colors[0][1] + colors[1][1]) div 2;
        colors[2][2] := (colors[0][2] + colors[1][2]) div 2;
        colors[2][3] := $FF;
        colors[3][0] := (colors[0][0] + 2 * colors[1][0] + 1) div 3;
        colors[3][1] := (colors[0][1] + 2 * colors[1][1] + 1) div 3;
        colors[3][2] := (colors[0][2] + 2 * colors[1][2] + 1) div 3;
        colors[3][3] := 0;
      end;
      StoreColorBlock(PByteArray(decData), x, y, w, h, bitmask, colors);
    end;
end;

{ 0x88DCC8 }
procedure Sub_0088DCC8(encData, decData: Pointer; w, h: Integer);
var
  temp: PByte;
  col0, col1, wrd: Word;
  bitmask, offset: Cardinal;
  alpha: array[0..3] of Word;
  x, y, i, j: Integer;
  colors: TColorBlock;
  dec: PByteArray;
begin
  if not (Assigned(encData) and Assigned(decData)) then Exit;
  dec := PByteArray(decData);
  temp := PByte(encData);
  for y := 0 to (h div 4) - 1 do
    for x := 0 to (w div 4) - 1 do
    begin
      alpha[0] := PWord(temp)^;
      Inc(temp, 2);
      alpha[1] := PWord(temp)^;
      Inc(temp, 2);
      alpha[2] := PWord(temp)^;
      Inc(temp, 2);
      alpha[3] := PWord(temp)^;
      Inc(temp, 2);
      col0 := PWord(temp)^;
      Inc(temp, 2);
      col1 := PWord(temp)^;
      Inc(temp, 2);
      bitmask := PCardinal(temp)^;
      Inc(temp, 4);
      BuildColorBlock(col0, col1, colors);
      colors[2][0] := (2 * colors[0][0] + colors[1][0] + 1) div 3;
      colors[2][1] := (2 * colors[0][1] + colors[1][1] + 1) div 3;
      colors[2][2] := (2 * colors[0][2] + colors[1][2] + 1) div 3;
      colors[2][3] := $FF;
      colors[3][0] := (colors[0][0] + 2 * colors[1][0] + 1) div 3;
      colors[3][1] := (colors[0][1] + 2 * colors[1][1] + 1) div 3;
      colors[3][2] := (colors[0][2] + 2 * colors[1][2] + 1) div 3;
      colors[3][3] := $FF;
      StoreColorBlock(dec, x, y, w, h, bitmask, colors);
      for j := 0 to 3 do
      begin
        wrd := alpha[j];
        for i := 0 to 3 do
        begin
          if ((4 * x + i) < w) and ((4 * y + j) < h) then
          begin
            offset := ((4 * y + j) * w + (4 * x + i)) * 4 + 3;
            dec^[offset] := wrd and $0F;
            dec^[offset] := dec^[offset] or (dec^[offset] shl 4);
          end;
          wrd := wrd shr 4;
        end;
      end;
    end;
end;

{ 0x88DF98 }
procedure Sub_0088DF98(encData, decData: Pointer; w, h: Integer);
var
  temp: PByte;
  col0, col1: Word;
  alphamask: PByte;
  alphas: array[0..7] of Byte;
  x, y, i, j: Integer;
  bits, bitmask, offset: Cardinal;
  colors: TColorBlock;
  dec: PByteArray;
begin
  if not (Assigned(encData) and Assigned(decData)) then Exit;
  dec := PByteArray(decData);
  temp := PByte(encData);
  for y := 0 to (h div 4) - 1 do
    for x := 0 to (w div 4) - 1 do
    begin
      alphas[0] := temp^;
      Inc(temp);
      alphas[1] := temp^;
      Inc(temp);
      alphamask := temp;
      Inc(temp, 6);
      col0 := PWord(temp)^;
      Inc(temp, 2);
      col1 := PWord(temp)^;
      Inc(temp, 2);
      bitmask := PCardinal(temp)^;
      Inc(temp, 4);
      BuildColorBlock(col0, col1, colors);
      colors[2][0] := (2 * colors[0][0] + colors[1][0] + 1) div 3;
      colors[2][1] := (2 * colors[0][1] + colors[1][1] + 1) div 3;
      colors[2][2] := (2 * colors[0][2] + colors[1][2] + 1) div 3;
      colors[2][3] := $FF;
      colors[3][0] := (colors[0][0] + 2 * colors[1][0] + 1) div 3;
      colors[3][1] := (colors[0][1] + 2 * colors[1][1] + 1) div 3;
      colors[3][2] := (colors[0][2] + 2 * colors[1][2] + 1) div 3;
      colors[3][3] := $FF;
      StoreColorBlock(dec, x, y, w, h, bitmask, colors);
      if alphas[0] > alphas[1] then
      begin
        alphas[2] := (6 * alphas[0] + 1 * alphas[1] + 3) div 7;
        alphas[3] := (5 * alphas[0] + 2 * alphas[1] + 3) div 7;
        alphas[4] := (4 * alphas[0] + 3 * alphas[1] + 3) div 7;
        alphas[5] := (3 * alphas[0] + 4 * alphas[1] + 3) div 7;
        alphas[6] := (2 * alphas[0] + 5 * alphas[1] + 3) div 7;
        alphas[7] := (1 * alphas[0] + 6 * alphas[1] + 3) div 7;
      end
      else
      begin
        alphas[2] := (4 * alphas[0] + 1 * alphas[1] + 2) div 5;
        alphas[3] := (3 * alphas[0] + 2 * alphas[1] + 2) div 5;
        alphas[4] := (2 * alphas[0] + 3 * alphas[1] + 2) div 5;
        alphas[5] := (1 * alphas[0] + 4 * alphas[1] + 2) div 5;
        alphas[6] := 0;
        alphas[7] := $FF;
      end;
      bits := PCardinal(alphamask)^;
      for j := 0 to 1 do
        for i := 0 to 3 do
        begin
          if ((4 * x + i) < w) and ((4 * y + j) < h) then
          begin
            offset := ((4 * y + j) * w + (4 * x + i)) * 4 + 3;
            dec^[offset] := alphas[bits and 7];
          end;
          bits := bits shr 3;
        end;
      Inc(alphamask, 3);
      bits := PCardinal(alphamask)^;
      for j := 2 to 3 do
        for i := 0 to 3 do
        begin
          if ((4 * x + i) < w) and ((4 * y + j) < h) then
          begin
            offset := ((4 * y + j) * w + (4 * x + i)) * 4 + 3;
            dec^[offset] := alphas[bits and 7];
          end;
          bits := bits shr 3;
        end;
    end;
end;

{ ---------------------------------------------------------------------------------------------- TDDSImage32 }

{ 0x88E3F8 }
constructor TDDSImage32.Create(AOwner: TPersistent);
begin
  inherited Create;
  FOwner := AOwner;
  FWidth := 0;
  FHeight := 0;
  FFormat := 0;
  FComponents := 0;
  FMipLevels := 0;
  FData := nil;
end;

{ 0x88E448 }
destructor TDDSImage32.Destroy;
begin
  Sub_0088E770;
  inherited Destroy;
end;

{ 0x88E474: the game tests GL_ARB_multisample where the compressed upload needs texture compression support }
procedure TDDSImage32.Sub_0088E474(Target: Cardinal);
var
  data: Pointer;
  bmp: TOSWBitmap32;
  tex: TOSWTexture;
  minFilter: TGLMinFilter;
  texForm: Byte;
  texComp: Byte;
  glFormat: Integer;
  blockSize, offset, lvl, size, w, h: Integer;
begin
  data := Sub_0088ECA4;
  if data = nil then Exit;
  if not GL_ARB_multisample or not GL_EXT_texture_compression_s3tc then
  begin
    bmp := TOSWBitmap32.Create;
    bmp.Sub_004C26F8(FWidth);
    bmp.Sub_004C272C(FHeight);
    case FFormat of
      $83F1: Sub_0088DA14(data, bmp.Data, FWidth, FHeight);
      $83F2: Sub_0088DCC8(data, bmp.Data, FWidth, FHeight);
      $83F3: Sub_0088DF98(data, bmp.Data, FWidth, FHeight);
    end;
    Sub_004C21F4(bmp.Data, bmp.Data, bmp.Width * bmp.Height);
    if FOwner is TOSWDDSImage then
      tex := TOSWDDSImage(FOwner).FOwnerTexture
    else
      tex := nil;
    if tex <> nil then
    begin
      minFilter := tex.FMinFilter;
      glFormat := tex.Sub_004ED28C;
    end
    else
    begin
      if FMipLevels = 0 then
        minFilter := miLinear
      else
        minFilter := miLinearMipmapLinear;
      if Var_008F5AA4 = tfDefault then
        texForm := 2
      else
        texForm := Ord(Var_008F5AA4);
      if GL_ARB_texture_compression then
      begin
        if Var_008F5AA8 = tcDefault then
          texComp := 1
        else
          texComp := Ord(Var_008F5AA8);
      end
      else
        texComp := 1;
      if texComp <> 1 then
      begin
        case texComp of
          2: glHint($84EF, $1100);
          3: glHint($84EF, $1102);
          4: glHint($84EF, $1101);
        end;
        glFormat := cDDSCompressedTextureFormatToOpenGL[texForm];
      end
      else
        glFormat := cDDSTextureFormatToOpenGL[texForm];
    end;
    bmp.Sub_004C29A4(Target, minFilter, glFormat, FWidth, FHeight);
    bmp.Free;
    Sub_0088E770;
  end
  else
  begin
    if FFormat = $83F1 then
      blockSize := 8
    else
      blockSize := 16;
    offset := 0;
    h := FHeight;
    w := FWidth;
    if FMipLevels = 0 then
    begin
      size := ((w + 3) div 4) * ((h + 3) div 4) * blockSize;
      glCompressedTexImage2DARB(Target, 0, FFormat, w, h, 0, size, data);
    end
    else
      for lvl := 0 to FMipLevels - 1 do
      begin
        if w = 0 then w := 1;
        if h = 0 then h := 1;
        size := ((w + 3) div 4) * ((h + 3) div 4) * blockSize;
        glCompressedTexImage2DARB(Target, lvl, FFormat, w, h, 0, size, PByte(data) + offset);
        Inc(offset, size);
        w := w div 2;
        h := h div 2;
      end;
    Sub_0088E770;
  end;
end;

{ 0x88E770 }
procedure TDDSImage32.Sub_0088E770;
begin
  if FData <> nil then
  begin
    FreeMem(FData);
    FData := nil;
  end;
end;

{ 0x88E78C }
procedure TDDSImage32.Sub_0088E78C(const FileName: AnsiString; IgnoreDetailLevel: Boolean);
var
  fs: TStream;
begin
  fs := Sub_004C32FC(FileName, 0, False);
  try
    Sub_0088E7E0(fs, IgnoreDetailLevel);
  finally
    fs.Free;
  end;
end;

{ 0x88E7E0 }
procedure TDDSImage32.Sub_0088E7E0(Stream: TStream; IgnoreDetailLevel: Boolean);
var
  factor, blockSize, skip, size, w, h, need: Integer;
  magic: AnsiString;
  buf: PByte;
begin
  if Stream = nil then Exit;
  Sub_0088E770;
  Stream.Read(FHeader, $80);
  SetString(magic, PAnsiChar(@FHeader.Magic[0]), 4);
  if magic <> 'DDS ' then
    raise EDDSException.Create('Invalid DDS file');
  if (FHeader.dwCaps1 and $1000) = 0 then
    raise EDDSException.Create('Unsupported DDSCAPS settings');
  if (FHeader.ddpfFlags and 4) = 0 then
    raise EDDSException.Create('dds loader supports the loading of compressed formats DXT1, DXT3 and DXT5');
  case FHeader.ddpfFourCC of
    $31545844: begin FFormat := $83F1; factor := 2; end;
    $33545844: begin FFormat := $83F2; factor := 4; end;
    $35545844: begin FFormat := $83F3; factor := 4; end;
  else
    { PORT: the game passes a PChar to the fourCC field (not zero-terminated in the header) }
    raise EDDSException.CreateFmt('Unsupported compression type: %s', [PAnsiChar(@FHeader.ddpfFourCC)]);
  end;
  if FHeader.dwPitchOrLinearSize = 0 then
    raise EDDSException.Create('Invalid DDS file: dwPitchOrLinearSize is null');
  FWidth := Integer(FHeader.dwWidth);
  FHeight := Integer(FHeader.dwHeight);
  FMipLevels := Integer(FHeader.dwMipMapCount);
  if FFormat = $83F1 then
    blockSize := 8
  else
    blockSize := 16;
  skip := 0;
  if not IgnoreDetailLevel then
  begin
    h := FHeight;
    w := FWidth;
    case vDDSDetailLevel of
      1:
        if (FMipLevels > 1) and (FWidth >= 2) and (FHeight >= 2) then
        begin
          skip := ((w + 3) div 4) * ((h + 3) div 4) * blockSize;
          FWidth := FWidth div 2;
          FHeight := FHeight div 2;
          Dec(FMipLevels);
        end;
      2:
        if (FMipLevels > 2) and (FWidth >= 4) and (FHeight >= 4) then
        begin
          skip := ((w + 3) div 4) * ((h + 3) div 4) * blockSize;
          w := w div 2;
          h := h div 2;
          Inc(skip, ((w + 3) div 4) * ((h + 3) div 4) * blockSize);
          FWidth := FWidth div 4;
          FHeight := FHeight div 4;
          Dec(FMipLevels, 2);
        end;
    end;
  end;
  if FHeader.dwMipMapCount > 1 then
    size := Integer(FHeader.dwPitchOrLinearSize) * factor
  else
    size := Integer(FHeader.dwPitchOrLinearSize);
  if skip > 0 then
  begin
    Stream.Seek(Int64(skip), soCurrent);
    Dec(size, skip);
  end;
  { PORT: the native buffer holds the bytes of the file (linear size x factor); the upload of the mip levels reads
    at least one block for each, which is more for a texture with many levels of 1 x 1 blocks
    (pfx/textures/firepalette.dds: 1032 against 1024): the original reads past its buffer there. The buffer
    holds what the upload reads, the bytes past the file's are zeros. }
  need := DDSUploadBytes(FWidth, FHeight, FMipLevels, blockSize);
  if need > size then
  begin
    buf := Sub_0088EC6C(need);
    FillChar(buf[size], need - size, 0);
    if not ShortDataLogged then
    begin
      ShortDataLogged := True;
      DiagSessionWrite(SysUtils.Format('graphics: a DDS image holds %d bytes, its mip levels are uploaded from %d ' +
        '(%d x %d, %d levels): the rest are zeros', [size, need, FWidth, FHeight, FMipLevels]));
    end;
  end
  else
    buf := Sub_0088EC6C(size);
  Stream.Read(buf^, size);
  if FHeader.ddpfFourCC = $31545844 then
    FComponents := 3
  else
    FComponents := 4;
end;

{ 0x88EC6C }
function TDDSImage32.Sub_0088EC6C(Size: Integer): Pointer;
begin
  if vDDSUseSharedBuffer then
    Result := Sub_0088D934(Size)
  else
  begin
    Result := FData;
    if Result = nil then
    begin
      GetMem(FData, Size);
      Result := FData;
    end;
  end;
end;

{ 0x88ECA4 }
function TDDSImage32.Sub_0088ECA4: Pointer;
begin
  if vDDSUseSharedBuffer then
    Result := Sub_0088D92C
  else
    Result := FData;
end;

initialization
  { 0x88ECF4 }
  Dec(G009052E0);

finalization
  { 0x88ECBC }
  Inc(G009052E0);
  if G009052E0 = 0 then
    Sub_0088D908;

end.
