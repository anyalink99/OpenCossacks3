unit tga;
{$I oc3.inc}

{ Port of the TGA bitmap unit linked into the game (native unit "tga", 0x00542BA4..0x00543224): TTGAImage is a
  TBitmap that reads uncompressed and RLE true-colour TGA (24/32 bit) and writes uncompressed TGA. Bodies follow
  the recovered routines; files are byte-identical to the original's output. }

interface

uses SysUtils, Classes, Graphics;

type
  ETGAError = class(Exception);

  TTGAHeader = packed record
    IDLength: Byte;
    ColorMapType: Byte;
    ImageType: Byte;
    ColorMapStart: Word;
    ColorMapLength: Word;
    ColorMapDepth: Byte;
    XOrigin: Word;
    YOrigin: Word;
    ImageWidth: Word;
    ImageHeight: Word;
    PixelSize: Byte;
    ImageDescriptor: Byte;
  end;

  TTGAImage = class(TBitmap)
  public
    constructor Create; override;                               { 0x00542CCC }
    destructor Destroy; override;                               { 0x00542D04 }
    procedure LoadFromFile(const Filename: string); override;   { 0x00542D2C }
    procedure LoadFromStream(Stream: TStream); override;        { 0x00542D94 }
    procedure SaveToStream(Stream: TStream); override;          { 0x005430E8 }
  end;

procedure ReadAndUnPackRLE24(Stream: TStream; Dest: PAnsiChar; Size: Integer);  { 0x00542BA4 }
procedure ReadAndUnPackRLE32(Stream: TStream; Dest: PAnsiChar; Size: Integer);  { 0x00542C3C }

implementation

uses OSWApplicationFileIO, OSWGraphicsFormats;

type
  TPixel24 = packed record
    W: Word;
    B: Byte;
  end;

procedure ReadAndUnPackRLE24(Stream: TStream; Dest: PAnsiChar; Size: Integer);
var
  Pix: TPixel24;
  EndP: PAnsiChar;
  H: Byte;
  N: Integer;
begin
  EndP := @Dest[Size];
  while Dest < EndP do
  begin
    Stream.Read(H, 1);
    if H >= $80 then
    begin
      Stream.Read(Pix, 3);
      H := (H and $7F) + 1;
      while H > 0 do
      begin
        PWord(Dest)^ := Pix.W;
        Dest[2] := AnsiChar(Pix.B);
        Inc(Dest, 3);
        Dec(H);
      end;
    end
    else
    begin
      N := ((H and $7F) + 1) * 3;
      Stream.Read(Dest^, N);
      Inc(Dest, N);
    end;
  end;
end;

procedure ReadAndUnPackRLE32(Stream: TStream; Dest: PAnsiChar; Size: Integer);
var
  Pixel: LongInt;
  EndP: PAnsiChar;
  Hdr: Byte;
  N: Integer;
begin
  EndP := @Dest[Size];
  while Dest < EndP do
  begin
    Stream.Read(Hdr, 1);
    if Hdr >= $80 then
    begin
      Stream.Read(Pixel, 4);
      Hdr := (Hdr and $7F) + 1;
      while Hdr > 0 do
      begin
        PLongInt(Dest)^ := Pixel;
        Inc(Dest, 4);
        Dec(Hdr);
      end;
    end
    else
    begin
      N := ((Hdr and $7F) + 1) * 4;
      Stream.Read(Dest^, N);
      Inc(Dest, N);
    end;
  end;
end;

constructor TTGAImage.Create;
begin
  inherited Create;
end;

destructor TTGAImage.Destroy;
begin
  inherited Destroy;
end;

procedure TTGAImage.LoadFromFile(const Filename: string);
var
  Stream: TStream;
begin
  Stream := Sub_004C32FC(AnsiString(Filename), 0, False);
  try
    LoadFromStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TTGAImage.LoadFromStream(Stream: TStream);
var
  UnpackBuf: PAnsiChar;
  RowSize: Integer;
  Header: TTGAHeader;
  Y, BufSize: Integer;
  VerticalFlip: Boolean;
begin
  Stream.Read(Header, SizeOf(TTGAHeader));
  if Header.ColorMapType <> 0 then
    raise ETGAError.Create('ColorMapped TGA unsupported');
  case Header.PixelSize of
    24: PixelFormat := pf24bit;
    32: PixelFormat := pf32bit;
  else
    raise ETGAError.Create('Unsupported TGA ImageType');
  end;
  Width := Header.ImageWidth;
  Height := Header.ImageHeight;
  RowSize := (Width * Header.PixelSize) div 8;
  VerticalFlip := (Header.ImageDescriptor and $20) = 0;
  if Header.IDLength > 0 then
    Stream.Seek(Header.IDLength, soCurrent);
  BeginUpdate;
  try
    case Header.ImageType of
      0:
        begin
          Width := 0;
          Height := 0;
          Exit;
        end;
      2:
        if VerticalFlip then
          for Y := 0 to Height - 1 do
            Stream.Read(ScanLine[Height - Y - 1]^, RowSize)
        else
          for Y := 0 to Height - 1 do
            Stream.Read(ScanLine[Y]^, RowSize);
      10:
        begin
          BufSize := Height * RowSize;
          GetMem(UnpackBuf, BufSize);
          try
            if Header.PixelSize = 24 then
              ReadAndUnPackRLE24(Stream, UnpackBuf, BufSize)
            else
              ReadAndUnPackRLE32(Stream, UnpackBuf, BufSize);
            if VerticalFlip then
              for Y := 0 to Height - 1 do
                Move(UnpackBuf[Y * RowSize], ScanLine[Height - Y - 1]^, RowSize)
            else
              for Y := 0 to Height - 1 do
                Move(UnpackBuf[Y * RowSize], ScanLine[Y]^, RowSize);
          finally
            FreeMem(UnpackBuf);
          end;
        end;
    else
      raise ETGAError.Create('Unsupported TGA ImageType ' + IntToStr(Header.ImageType));
    end;
  finally
    EndUpdate;
  end;
end;

procedure TTGAImage.SaveToStream(Stream: TStream);
var
  LineSize: Integer;
  H: TTGAHeader;
  I: Integer;
begin
  FillChar(H, SizeOf(H), 0);
  H.ImageType := 2;
  H.ImageWidth := Width;
  H.ImageHeight := Height;
  case PixelFormat of
    pf24bit: H.PixelSize := 24;
    pf32bit: H.PixelSize := 32;
  else
    raise ETGAError.Create('Unsupported TGA format');
  end;
  Stream.Write(H, SizeOf(H));
  LineSize := Width * H.PixelSize div 8;
  for I := 0 to Height - 1 do
    Stream.Write(ScanLine[Height - I - 1]^, LineSize);
end;

initialization
  { 0x543224 }
  TOSWGraphicFormats.Sub_004E64FC('tga', 'Targa', TTGAImage);

end.
