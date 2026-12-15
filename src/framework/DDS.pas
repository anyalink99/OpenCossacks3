unit dds;

interface

uses Classes, SysUtils, Graphics;

type
  TFourCC = array[0..3] of Char;

  TDDPixelFormat = packed record // @size $20
    Size: Cardinal; // @offset $00
    Flags: Cardinal; // @offset $04
    FourCC: Cardinal; // @offset $08
    RGBBitCount: Cardinal; // @offset $0C
    RedMask: Cardinal; // @offset $10
    GreenMask: Cardinal; // @offset $14
    BlueMask: Cardinal; // @offset $18
    AlphaMask: Cardinal; // @offset $1C
  end;

  TDDCaps2 = packed record // @size $10
    Caps: Cardinal; // @offset $00
    Caps2: Cardinal; // @offset $04
    Reserved: array[0..1] of Cardinal; // @offset $08
  end;

  TDDSurfaceDesc2 = packed record // @size $7C
    Size: Cardinal; // @offset $00
    Flags: Cardinal; // @offset $04
    Height: Cardinal; // @offset $08
    Width: Cardinal; // @offset $0C
    PitchOrLinearSize: Cardinal; // @offset $10
    Depth: Cardinal; // @offset $14
    MipmapCount: Cardinal; // @offset $18
    Reserved: array[0..10] of Cardinal; // @offset $1C
    PixelFormat: TDDPixelFormat; // @offset $48
    Caps: TDDCaps2; // @offset $68
    Reserved2: Cardinal; // @offset $78
  end;

  TDDSHeader = packed record // @size $80
    Magic: Cardinal; // @offset $00
    Surface: TDDSurfaceDesc2; // @offset $04
  end;

  TDDSImage32 = class(TObject) // @size $A0
  public
    Owner: TObject; // @offset $04
    InternalFormat: Cardinal; // @offset $08
    Header: TDDSHeader; // @offset $0C
    Components: Integer; // @offset $8C
    Height: Integer; // @offset $90
    Width: Integer; // @offset $94
    MipmapCount: Integer; // @offset $98
    Data: Pointer; // @offset $9C
    constructor Create(AOwner: TObject); // @addr $88E3F8
    destructor Destroy; override; // @addr $88E448
    procedure SaveToStream(Stream: TStream; Bitmap: TBitmap); // @unbound
    procedure RegisterAsOpenGLTexture(Target: Cardinal); // @addr $88E474
    procedure ReleasePixels; // @addr $88E770
    procedure LoadFromFile(const FileName: AnsiString; IgnoreDetailLevel: Boolean); // @addr $88E78C
    procedure LoadFromStream(Stream: TStream; IgnoreDetailLevel: Boolean); // @addr $88E7E0
    function GetOrAlloc(Size: Integer): PByteArray; // @addr $88EC6C
    function GetBuffer: PByteArray; // @addr $88ECA4
  end;

  EDDSException = class(Exception) // @size $0C
  end;

  TDDSDetailLevels = (ddsHighDet, ddsMediumDet, ddsLowDet); // @size $01

function GetDDSDetailLevel: TDDSDetailLevels; // @addr $88D8F0

procedure SetDDSDetailLevel(Level: TDDSDetailLevels); // @addr $88D8E8

function GetEXTDDSBuffEnable: Boolean; // @addr $88D8F8
procedure SetEXTDDSBuffEnable(Value: Boolean); // @addr $88D900
procedure FreeEXTDDSBuff; // @addr $88D908
function GetEXTDDSBuff: PByteArray; // @addr $88D92C
function GetOrAllocEXTDDSBuff(Size: Integer): PByteArray; // @addr $88D934

function IsDDSFileName(const FileName: AnsiString): Boolean; // @addr $88D984

procedure DecodeColor565(col: Word; out r, g, b: Byte); // @addr $88D9EC
procedure DecodeDXT1ToBitmap32(Source, Destination: PByteArray; Width, Height: Integer); // @addr $88DA14
procedure DecodeDXT3ToBitmap32(Source, Destination: PByteArray; Width, Height: Integer); // @addr $88DCC8
procedure DecodeDXT5ToBitmap32(Source, Destination: PByteArray; Width, Height: Integer); // @addr $88DF98

implementation

// @unit-initialization $88ECF4
// @unit-finalization $88ECBC

uses XMisc, OSWXOpenGL, OSWMisc, OSWGraphics, OSWOpenGL, OSWTexture, OSWApplicationFileIO{$IFDEF LINUX}, IntfGraphics{$ENDIF};

var
  DDSDetailLevel: TDDSDetailLevels = ddsHighDet; // @addr $8FB058
  DDSDecodeBuffer: Pointer = nil; // @addr $8FB05C
  DDSDecodeBufferSize: Integer = 0; // @addr $8FB060
  UseSharedDDSDecodeBuffer: Boolean = False; // @addr $8FB064

const
  DDSTextureFormats: array[1..14] of Integer = (
    $8051, $8058, $8050, $8056, $803C, $8040, $8045, $804B, $1902, $81A5, $81A6, $8051, $881A, $8814); // @addr $8FB068
  DDSCompressedTextureFormats: array[1..14] of Integer = (
    $84ED, $84EE, $84ED, $84EE, $84E9, $84EA, $84EB, $84EC, $1902, $81A5, $81A6, $84ED, 0, 0); // @addr $8FB0A0

{ @routine $88D8E8 SetDDSDetailLevel }
procedure SetDDSDetailLevel(Level: TDDSDetailLevels);
begin
  DDSDetailLevel := Level;
end;
{ @end $88D8E8 }

{ @routine $88D8F0 GetDDSDetailLevel }
function GetDDSDetailLevel: TDDSDetailLevels;
begin
  Result := DDSDetailLevel;
end;
{ @end $88D8F0 }

{ @routine $88D8F8 GetEXTDDSBuffEnable }
function GetEXTDDSBuffEnable: Boolean;
begin
  Result := UseSharedDDSDecodeBuffer;
end;
{ @end $88D8F8 }

{ @routine $88D900 SetEXTDDSBuffEnable }
procedure SetEXTDDSBuffEnable(Value: Boolean);
begin
  UseSharedDDSDecodeBuffer := Value;
end;
{ @end $88D900 }

{ @routine $88D908 FreeEXTDDSBuff }
procedure FreeEXTDDSBuff;
begin
  if DDSDecodeBuffer <> nil then
  begin
    FreeMem(DDSDecodeBuffer);
    DDSDecodeBuffer := nil;
    DDSDecodeBufferSize := 0;
  end;
end;
{ @end $88D908 }

{ @routine $88D92C GetEXTDDSBuff }
function GetEXTDDSBuff: PByteArray;
begin
  Result := DDSDecodeBuffer;
end;
{ @end $88D92C }

{ @routine $88D934 GetOrAllocEXTDDSBuff }
function GetOrAllocEXTDDSBuff(Size: Integer): PByteArray;
begin
  if (DDSDecodeBuffer = nil) and (Size > 0) then
  begin
    GetMem(DDSDecodeBuffer, Size);
    DDSDecodeBufferSize := Size;
  end
  else if Size > DDSDecodeBufferSize then
  begin
    ReallocMem(DDSDecodeBuffer, Size);
    DDSDecodeBufferSize := Size;
  end
  else if Size = 0 then
    FreeEXTDDSBuff;
  Result := DDSDecodeBuffer;
end;
{ @end $88D934 }

{ @routine $88D984 IsDDSFileName }
function IsDDSFileName(const FileName: AnsiString): Boolean;
begin
  if SameText(ExtFromFileName(FileName), 'DDS') then
    Result := True
  else
    Result := False;
end;
{ @end $88D984 }

{ The block decoders follow the historical GLScene DXTC unit. }
{ @routine $88D9EC DecodeColor565 }
procedure DecodeColor565(col : Word; out r,g,b : Byte);
begin
   r:=col and $1F;
   g:=(col shr 5) and $3F;
   b:=(col shr 11) and $1F;
end;
{ @end $88D9EC }

{ @routine $88DA14 DecodeDXT1ToBitmap32 }
procedure DecodeDXT1ToBitmap32(Source, Destination: PByteArray; Width, Height: Integer);
var
   Transparent : Boolean;
   temp : PByte;
   bitmask : Cardinal;
   r0,g0,b0,r1,g1,b1 : Byte;
   x,y,i,j,k,select : Integer;
   col0, col1 : Word;
   colors : array[0..3] of array[0..3] of Byte;
begin
   Transparent := False;
   if not (Assigned(Source) and Assigned(Destination)) then exit;

   temp:=PByte(Source);
   for y:=0 to (Height div 4)-1 do begin
      for x:=0 to (Width div 4)-1 do begin
         col0:=PWord(temp)^;        Inc(temp, 2);
         col1:=PWord(temp)^;        Inc(temp, 2);
         bitmask:=PCardinal(temp)^; Inc(temp, 4);

         DecodeColor565(col0,r0,g0,b0);
         DecodeColor565(col1,r1,g1,b1);

         colors[0][0]:=r0 shl 3;
         colors[0][1]:=g0 shl 2;
         colors[0][2]:=b0 shl 3;
         colors[0][3]:=$FF;
         colors[1][0]:=r1 shl 3;
         colors[1][1]:=g1 shl 2;
         colors[1][2]:=b1 shl 3;
         colors[1][3]:=$FF;

         if col0>col1 then begin
            colors[2][0]:=(2*colors[0][0]+colors[1][0]+1) div 3;
            colors[2][1]:=(2*colors[0][1]+colors[1][1]+1) div 3;
            colors[2][2]:=(2*colors[0][2]+colors[1][2]+1) div 3;
            colors[2][3]:=$FF;
            colors[3][0]:=(colors[0][0]+2*colors[1][0]+1) div 3;
            colors[3][1]:=(colors[0][1]+2*colors[1][1]+1) div 3;
            colors[3][2]:=(colors[0][2]+2*colors[1][2]+1) div 3;
            colors[3][3]:=$FF;
         end else begin
            Transparent := True;
            colors[2][0]:=(colors[0][0]+colors[1][0]) div 2;
            colors[2][1]:=(colors[0][1]+colors[1][1]) div 2;
            colors[2][2]:=(colors[0][2]+colors[1][2]) div 2;
            colors[2][3]:=$FF;
            colors[3][0]:=(colors[0][0]+2*colors[1][0]+1) div 3;
            colors[3][1]:=(colors[0][1]+2*colors[1][1]+1) div 3;
            colors[3][2]:=(colors[0][2]+2*colors[1][2]+1) div 3;
            colors[3][3]:=0;
         end;

         k:=0;
         for j:=0 to 3 do begin
            for i:=0 to 3 do begin
               select:=(bitmask and (3 shl (k*2))) shr (k*2);
               if ((4*x+i)<Width) and ((4*y+j)<Height) then
                  PCardinal(@Destination[((4*y+j)*Width+(4*x+i))*4])^:=Cardinal(colors[select]);
               Inc(k);
            end;
         end;

      end;
   end;
end;
{ @end $88DA14 }

{ @routine $88DCC8 DecodeDXT3ToBitmap32 }
procedure DecodeDXT3ToBitmap32(Source, Destination: PByteArray; Width, Height: Integer);
var
   temp : PByte;
   wrd : Word;
   bitmask, offset : Cardinal;
   alpha : array[0..3] of Word;
   r0,g0,b0,r1,g1,b1 : Byte;
   x,y,i,j,k,select : Integer;
   col0, col1 : Word;
   colors : array[0..3] of array[0..3] of Byte;
begin
   if not (Assigned(Source) and Assigned(Destination)) then exit;

   temp:=PByte(Source);
   for y:=0 to (Height div 4)-1 do begin
      for x:=0 to (Width div 4)-1 do begin
         alpha[0]:=PWord(temp)^;    Inc(temp, 2);
         alpha[1]:=PWord(temp)^;    Inc(temp, 2);
         alpha[2]:=PWord(temp)^;    Inc(temp, 2);
         alpha[3]:=PWord(temp)^;    Inc(temp, 2);
         col0:=PWord(temp)^;        Inc(temp, 2);
         col1:=PWord(temp)^;        Inc(temp, 2);
         bitmask:=PCardinal(temp)^; Inc(temp, 4);

         DecodeColor565(col0,r0,g0,b0);
         DecodeColor565(col1,r1,g1,b1);

         colors[0][0]:=r0 shl 3;
         colors[0][1]:=g0 shl 2;
         colors[0][2]:=b0 shl 3;
         colors[0][3]:=$FF;
         colors[1][0]:=r1 shl 3;
         colors[1][1]:=g1 shl 2;
         colors[1][2]:=b1 shl 3;
         colors[1][3]:=$FF;
         colors[2][0]:=(2*colors[0][0]+colors[1][0]+1) div 3;
         colors[2][1]:=(2*colors[0][1]+colors[1][1]+1) div 3;
         colors[2][2]:=(2*colors[0][2]+colors[1][2]+1) div 3;
         colors[2][3]:=$FF;
         colors[3][0]:=(colors[0][0]+2*colors[1][0]+1) div 3;
         colors[3][1]:=(colors[0][1]+2*colors[1][1]+1) div 3;
         colors[3][2]:=(colors[0][2]+2*colors[1][2]+1) div 3;
         colors[3][3]:=$FF;

         k:=0;
         for j:=0 to 3 do begin
            for i:=0 to 3 do begin
               select:=(bitmask and (3 shl (k*2))) shr (k*2);
               if ((4*x+i)<Width) and ((4*y+j)<Height) then
                  PCardinal(@Destination[((4*y+j)*Width+(4*x+i))*4])^:=Cardinal(colors[select]);
               Inc(k);
            end;
         end;

         for j:=0 to 3 do begin
            wrd:=alpha[j];
            for i:=0 to 3 do begin
               if (((4*x+i)<Width) and ((4*y+j)<Height)) then begin
                  offset:=((4*y+j)*Width+(4*x+i))*4+3;
                  Destination[offset]:=wrd and $0F;
                  Destination[offset]:=Destination[offset] or (Destination[offset] shl 4);
               end;
               wrd:=wrd shr 4;
            end;
         end;

      end;
   end;
end;
{ @end $88DCC8 }

{ @routine $88DF98 DecodeDXT5ToBitmap32 }
procedure DecodeDXT5ToBitmap32(Source, Destination: PByteArray; Width, Height: Integer);
var
   temp, alphamask : PByte;
   alphas : array[0..7] of Byte;
   r0,g0,b0,r1,g1,b1 : Byte;
   x,y,i,j,k,select : Integer;
   col0, col1 : Word;
   bits, bitmask, offset : Cardinal;
   colors : array[0..3] of array[0..3] of Byte;
begin
   if not (Assigned(Source) and Assigned(Destination)) then exit;

   temp:=PByte(Source);
   for y:=0 to (Height div 4)-1 do begin
      for x:=0 to (Width div 4)-1 do begin
         alphas[0]:=temp^; Inc(temp);
         alphas[1]:=temp^; Inc(temp);
         alphamask:=temp; Inc(temp, 6);
         col0:=PWord(temp)^;        Inc(temp, 2);
         col1:=PWord(temp)^;        Inc(temp, 2);
         bitmask:=PCardinal(temp)^; Inc(temp, 4);

         DecodeColor565(col0,r0,g0,b0);
         DecodeColor565(col1,r1,g1,b1);

         colors[0][0]:=r0 shl 3;
         colors[0][1]:=g0 shl 2;
         colors[0][2]:=b0 shl 3;
         colors[0][3]:=$FF;
         colors[1][0]:=r1 shl 3;
         colors[1][1]:=g1 shl 2;
         colors[1][2]:=b1 shl 3;
         colors[1][3]:=$FF;
         colors[2][0]:=(2*colors[0][0]+colors[1][0]+1) div 3;
         colors[2][1]:=(2*colors[0][1]+colors[1][1]+1) div 3;
         colors[2][2]:=(2*colors[0][2]+colors[1][2]+1) div 3;
         colors[2][3]:=$FF;
         colors[3][0]:=(colors[0][0]+2*colors[1][0]+1) div 3;
         colors[3][1]:=(colors[0][1]+2*colors[1][1]+1) div 3;
         colors[3][2]:=(colors[0][2]+2*colors[1][2]+1) div 3;
         colors[3][3]:=$FF;

         k:=0;
         for j:=0 to 3 do begin
            for i:=0 to 3 do begin
               select:=(bitmask and (3 shl (k*2))) shr (k*2);
               if ((4*x+i)<Width) and ((4*y+j)<Height) then
                  PCardinal(@Destination[((4*y+j)*Width+(4*x+i))*4])^:=Cardinal(colors[select]);
               Inc(k);
            end;
         end;

         if (alphas[0] > alphas[1]) then begin
            alphas[2]:=(6*alphas[0]+1*alphas[1]+3) div 7;
            alphas[3]:=(5*alphas[0]+2*alphas[1]+3) div 7;
            alphas[4]:=(4*alphas[0]+3*alphas[1]+3) div 7;
            alphas[5]:=(3*alphas[0]+4*alphas[1]+3) div 7;
            alphas[6]:=(2*alphas[0]+5*alphas[1]+3) div 7;
            alphas[7]:=(1*alphas[0]+6*alphas[1]+3) div 7;
         end else begin
            alphas[2]:=(4*alphas[0]+1*alphas[1]+2) div 5;
            alphas[3]:=(3*alphas[0]+2*alphas[1]+2) div 5;
            alphas[4]:=(2*alphas[0]+3*alphas[1]+2) div 5;
            alphas[5]:=(1*alphas[0]+4*alphas[1]+2) div 5;
            alphas[6]:=0;
            alphas[7]:=$FF;
         end;

         bits:=PCardinal(alphamask)^;
         for j:=0 to 1 do begin
            for i:=0 to 3 do begin
               if (((4*x+i)<Width) and ((4*y+j)<Height)) then begin
                  offset:=((4*y+j)*Width+(4*x+i))*4+3;
                  Destination[Offset]:=alphas[bits and 7];
               end;
               bits:=bits shr 3;
            end;
         end;

         Inc(alphamask, 3);
         bits:=PCardinal(alphamask)^;
         for j:=2 to 3 do begin
            for i:=0 to 3 do begin
               if (((4*x+i)<Width) and ((4*y+j)<Height)) then begin
                  offset:=((4*y+j)*Width+(4*x+i))*4+3;
                  Destination[offset]:=alphas[bits and 7];
               end;
               bits:=bits shr 3;
            end;
         end;

      end;
   end;
end;
{ @end $88DF98 }

{ @routine $88E3F8 TDDSImage32_Create }
constructor TDDSImage32.Create(AOwner: TObject);
begin
  Owner := AOwner;
  Width := 0;
  Height := 0;
  InternalFormat := 0;
  Components := 0;
  MipmapCount := 0;
  Data := nil;
end;
{ @end $88E3F8 }

{ @routine $88E448 TDDSImage32_Destroy }
destructor TDDSImage32.Destroy;
begin
  ReleasePixels;
  inherited Destroy;
end;
{ @end $88E448 }

{ @routine $88E474 TDDSImage32_RegisterAsOpenGLTexture }
procedure TDDSImage32.RegisterAsOpenGLTexture(Target: Cardinal);
const
  GL_COMPRESSED_RGBA_S3TC_DXT1_EXT = $83F1;
  GL_COMPRESSED_RGBA_S3TC_DXT3_EXT = $83F2;
  GL_COMPRESSED_RGBA_S3TC_DXT5_EXT = $83F3;
  GL_TEXTURE_COMPRESSION_HINT = $84EF;
  GL_DONT_CARE = $1100;
  GL_FASTEST = $1101;
  GL_NICEST = $1102;
var
  DataSize: Integer;
  Source: PByteArray;
  MinFilter, Format, Compression: Byte;
  Bitmap: TOSWBitmap32;
  Texture: TOSWTexture;
  UploadFormat: Integer;
  BlockSize, Offset, Level, LevelWidth, LevelHeight: Integer;
begin
  Source := GetBuffer;
  if Source <> nil then
  begin
    if not (GL_ARB_multisample and GL_EXT_texture_compression_s3tc) then
    begin
      Bitmap := TOSWBitmap32.Create;
      Bitmap.SetWidth(Width);
      Bitmap.SetHeight(Height);
      case InternalFormat of
        GL_COMPRESSED_RGBA_S3TC_DXT1_EXT: DecodeDXT1ToBitmap32(Source, Bitmap.FData, Width, Height);
        GL_COMPRESSED_RGBA_S3TC_DXT3_EXT: DecodeDXT3ToBitmap32(Source, Bitmap.FData, Width, Height);
        GL_COMPRESSED_RGBA_S3TC_DXT5_EXT: DecodeDXT5ToBitmap32(Source, Bitmap.FData, Width, Height);
      end;
      BGRA32ToRGBA32(Bitmap.FData, Bitmap.FData, Bitmap.FWidth * Bitmap.FHeight);
      if Owner is TOSWTextureImage then
        Texture := TOSWTextureImage(Owner).OwnerTexture
      else
        Texture := nil;
      if Texture <> nil then
      begin
        MinFilter := Ord(Texture.MinFilter);
        UploadFormat := Texture.OpenGLTextureFormat;
      end
      else
      begin
        if MipmapCount = 0 then
          MinFilter := 1
        else
          MinFilter := 5;
        if vDefaultTextureFormat = 0 then
          Format := 2
        else
          Format := vDefaultTextureFormat;
        if GL_ARB_texture_compression then
        begin
          if vDefaultTextureCompression = 0 then
            Compression := 1
          else
            Compression := vDefaultTextureCompression;
        end
        else
          Compression := 1;
        if Compression <> 1 then
        begin
          case Compression of
            2: glHint(GL_TEXTURE_COMPRESSION_HINT, GL_DONT_CARE);
            3: glHint(GL_TEXTURE_COMPRESSION_HINT, GL_NICEST);
            4: glHint(GL_TEXTURE_COMPRESSION_HINT, GL_FASTEST);
          end;
          UploadFormat := DDSCompressedTextureFormats[Format];
        end
        else
          UploadFormat := DDSTextureFormats[Format];
      end;
      Bitmap.RegisterAsOpenGLTexture(Target, TGLMinFilter(MinFilter), UploadFormat, Width, Height);
      Bitmap.Free;
      ReleasePixels;
    end
    else
    begin
      if InternalFormat = GL_COMPRESSED_RGBA_S3TC_DXT1_EXT then
        BlockSize := 8
      else
        BlockSize := 16;
      Offset := 0;
      LevelHeight := Height;
      LevelWidth := Width;
      if MipmapCount = 0 then
      begin
        DataSize := ((LevelWidth + 3) div 4) * ((LevelHeight + 3) div 4);
        DataSize := DataSize * BlockSize;
        glCompressedTexImage2DARB(Target, 0, InternalFormat, LevelWidth, LevelHeight,
          0, DataSize, Source);
      end
      else
        for Level := 0 to MipmapCount - 1 do
        begin
          if LevelWidth = 0 then LevelWidth := 1;
          if LevelHeight = 0 then LevelHeight := 1;
          DataSize := ((LevelWidth + 3) div 4) * ((LevelHeight + 3) div 4);
          DataSize := DataSize * BlockSize;
          glCompressedTexImage2DARB(Target, Level, InternalFormat, LevelWidth, LevelHeight,
            0, DataSize, Pointer(PAnsiChar(Source) + Offset));
          Inc(Offset, DataSize);
          LevelWidth := LevelWidth div 2;
          LevelHeight := LevelHeight div 2;
        end;
      ReleasePixels;
    end;
  end;
end;
{ @end $88E474 }

{ @routine $88E770 TDDSImage32_ReleasePixels }
procedure TDDSImage32.ReleasePixels;
begin
  if Data <> nil then
  begin
    FreeMem(Data);
    Data := nil;
  end;
end;
{ @end $88E770 }

{ @routine $88E78C TDDSImage32_LoadFromFile }
procedure TDDSImage32.LoadFromFile(const FileName: AnsiString; IgnoreDetailLevel: Boolean);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(FileName, 0, False);
  try
    LoadFromStream(Stream, IgnoreDetailLevel);
  finally
    Stream.Free;
  end;
end;
{ @end $88E78C }

{ @routine $88E7E0 TDDSImage32_LoadFromStream }
procedure TDDSImage32.LoadFromStream(Stream: TStream; IgnoreDetailLevel: Boolean);
const
  DDSCAPS_TEXTURE = $1000;
  DDPF_FOURCC = $4;
  FOURCC_DXT1 = $31545844;
  FOURCC_DXT3 = $33545844;
  FOURCC_DXT5 = $35545844;
  GL_COMPRESSED_RGBA_S3TC_DXT1_EXT = $83F1;
  GL_COMPRESSED_RGBA_S3TC_DXT3_EXT = $83F2;
  GL_COMPRESSED_RGBA_S3TC_DXT5_EXT = $83F3;
var
  DataSize, SkipSize, LevelWidth, LevelHeight: Integer;
  BlockSize, MipmapFactor: Integer;
begin
  if Stream <> nil then
  begin
    ReleasePixels;
    Stream.Read(Header, SizeOf(Header));
    if string(TFourCC(Header.Magic)) <> 'DDS ' then
      raise EDDSException.Create('Invalid DDS file');

    with Header.Surface do
    begin
      if (Caps.Caps and DDSCAPS_TEXTURE) = 0 then
        raise EDDSException.Create('Unsupported DDSCAPS settings');
      if (PixelFormat.Flags and DDPF_FOURCC) > 0 then
      begin
        case PixelFormat.FourCC of
          FOURCC_DXT1:
            begin
              InternalFormat := GL_COMPRESSED_RGBA_S3TC_DXT1_EXT;
              MipmapFactor := 2;
            end;
          FOURCC_DXT3:
            begin
              InternalFormat := GL_COMPRESSED_RGBA_S3TC_DXT3_EXT;
              MipmapFactor := 4;
            end;
          FOURCC_DXT5:
            begin
              InternalFormat := GL_COMPRESSED_RGBA_S3TC_DXT5_EXT;
              MipmapFactor := 4;
            end;
        else
          raise EDDSException.CreateFmt('Unsupported compression type: %s',
            [PAnsiChar(@PixelFormat.FourCC)]);
        end;

        if PitchOrLinearSize = 0 then
          raise EDDSException.Create('Invalid DDS file: dwPitchOrLinearSize is null');
        Self.Width := Width;
        Self.Height := Height;
        Self.MipmapCount := MipmapCount;
        if InternalFormat = GL_COMPRESSED_RGBA_S3TC_DXT1_EXT then
          BlockSize := 8
        else
          BlockSize := 16;
        SkipSize := 0;
        if not IgnoreDetailLevel then
        begin
          LevelHeight := Self.Height;
          LevelWidth := Self.Width;
          case DDSDetailLevel of
            ddsMediumDet:
              if (Self.MipmapCount > 1) and (Self.Width >= 2) and (Self.Height >= 2) then
              begin
                SkipSize := ((LevelWidth + 3) div 4) * ((LevelHeight + 3) div 4) * BlockSize;
                Self.Width := Self.Width div 2;
                Self.Height := Self.Height div 2;
                Dec(Self.MipmapCount);
              end;
            ddsLowDet:
              if (Self.MipmapCount > 2) and (Self.Width >= 4) and (Self.Height >= 4) then
              begin
                SkipSize := ((LevelWidth + 3) div 4) * ((LevelHeight + 3) div 4) * BlockSize;
                LevelWidth := LevelWidth div 2;
                LevelHeight := LevelHeight div 2;
                Inc(SkipSize, ((LevelWidth + 3) div 4) * ((LevelHeight + 3) div 4) * BlockSize);
                Self.Width := Self.Width div 4;
                Self.Height := Self.Height div 4;
                Dec(Self.MipmapCount, 2);
              end;
          end;
        end;
        if MipmapCount > 1 then
          DataSize := Integer(PitchOrLinearSize) * MipmapFactor
        else
        begin
          MipmapFactor := PitchOrLinearSize;
          DataSize := MipmapFactor;
        end;
        if SkipSize > 0 then
        begin
          Stream.Seek(Int64(SkipSize), soCurrent);
          Dec(DataSize, SkipSize);
        end;
        Stream.Read(GetOrAlloc(DataSize)^, DataSize);
        if PixelFormat.FourCC = FOURCC_DXT1 then
          Components := 3
        else
          Components := 4;
      end
      else
        raise EDDSException.Create('dds loader supports the loading of compressed formats DXT1, DXT3 and DXT5');
    end;
  end;
end;
{ @end $88E7E0 }

procedure TDDSImage32.SaveToStream(Stream: TStream; Bitmap: TBitmap);
const
  DDSMagic: TFourCC = 'DDS ';
var
  FileHeader: TDDSHeader;
  Y, RowSize: Integer;
{$IFDEF LINUX}
  Image: TLazIntfImage;
{$ENDIF}
begin
  FillChar(FileHeader, SizeOf(FileHeader), 0);
  FileHeader.Magic := Cardinal(DDSMagic);
  with FileHeader.Surface do
  begin
    Size := SizeOf(TDDSurfaceDesc2);
    Flags := $100F;
    Width := Self.Width;
    Height := Self.Height;
    case Bitmap.PixelFormat of
      pf32bit:
        begin
          PixelFormat.Flags := $40;
          PixelFormat.RGBBitCount := 32;
          PixelFormat.RedMask := $FF0000;
          PixelFormat.GreenMask := $FF00;
          PixelFormat.BlueMask := $FF;
          if Bitmap.Transparent then
          begin
            Inc(PixelFormat.Flags);
            PixelFormat.AlphaMask := $FF000000;
          end;
        end;
    else
      raise EDDSException.Create('Unsupported pixel format format');
    end;
    RowSize := Width * (PixelFormat.RGBBitCount div 8);
    PitchOrLinearSize := RowSize * Height;
    Caps.Caps := $1000;
  end;
  Stream.Write(FileHeader, SizeOf(FileHeader));
{$IFDEF LINUX}
  Image := Bitmap.CreateIntfImage;
  for Y := 0 to Height - 1 do
    Stream.Write(Image.GetDataLineStart(Y)^, RowSize);
  Image.Free;
{$ELSE}
  for Y := 0 to Height - 1 do
    Stream.Write(Bitmap.ScanLine[Y]^, RowSize);
{$ENDIF}
end;

{ @routine $88EC6C TDDSImage32_GetOrAlloc }
function TDDSImage32.GetOrAlloc(Size: Integer): PByteArray;
begin
  if UseSharedDDSDecodeBuffer then
    Result := GetOrAllocEXTDDSBuff(Size)
  else if Data = nil then
  begin
    GetMem(Data, Size);
    Result := Data;
  end
  else Result := Data;
end;
{ @end $88EC6C }

{ @routine $88ECA4 TDDSImage32_GetBuffer }
function TDDSImage32.GetBuffer: PByteArray;
begin
  if UseSharedDDSDecodeBuffer then
    Result := GetEXTDDSBuff
  else
    Result := Data;
end;
{ @end $88ECA4 }

initialization

finalization
  FreeEXTDDSBuff;
end.
