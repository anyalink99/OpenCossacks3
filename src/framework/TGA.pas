//
// This unit is part of the GLScene Project, http://glscene.org
//
{
   Simple TGA formats supports for Delphi.
   Currently supports only 24 and 32 bits RGB formats (uncompressed
   and RLE compressed).
   Based on David McDuffee's document from www.wotsit.org
}
unit tga;

interface

uses Classes, SysUtils, Graphics;


type
  PByte = ^Byte;

 {TGA image load/save capable class for Delphi.
      TGA formats supported : 24 and 32 bits uncompressed or RLE compressed,
      saves only to uncompressed TGA. }
  // Delphi rounds the inherited TBitmap layout to the native 64-byte instance size.
  TTGAImage = class(TBitmap) // @partial
  public
    constructor Create; override; // @addr $542CCC
    destructor Destroy; override; // @addr $542D04
    procedure LoadFromFile(const FileName: AnsiString); override; // @addr $542D2C @slot $4C
    procedure LoadFromStream(stream: TStream); override; // @addr $542D94 @slot $54
    procedure SaveToStream(stream: TStream); override; // @addr $5430E8 @slot $58
  end;

   ETGAException = class (Exception) // @size $0C
   end;


procedure ReadAndUnPackRLETGA24(Stream: TStream; DestBuf: PChar; TotalSize: Integer); // @addr $542BA4
procedure ReadAndUnPackRLETGA32(Stream: TStream; DestBuf: PChar; TotalSize: Integer); // @addr $542C3C

implementation

// @unit-initialization $543224
// @unit-finalization $5431E4
// ------------------------------------------------------------------

uses OSWGraphicsFormats, OSWApplicationFileIO{$IFDEF LINUX}, GraphType{$ENDIF};

type

   TTGAHeader = packed record
      IDLength          : Byte;
      ColorMapType      : Byte;
      ImageType         : Byte;
      ColorMapOrigin    : Word;
      ColorMapLength    : Word;
      ColorMapEntrySize : Byte;
      XOrigin           : Word;
      YOrigin           : Word;
      Width             : Word;
      Height            : Word;
      PixelSize         : Byte;
      ImageDescriptor   : Byte;
  end;

{ @routine $542BA4 ReadAndUnPackRLETGA24 }
procedure ReadAndUnPackRLETGA24(stream : TStream; destBuf : PChar; totalSize : Integer);
type
   TRGB24 = packed record
      r, g, b : Byte;
   end;
   PRGB24 = ^TRGB24;
var
   n : Integer;
   color : TRGB24;
   bufEnd : PChar;
   b : Byte;
begin
   bufEnd:=@destBuf[totalSize];
   while destBuf<bufEnd do begin
      stream.Read(b, 1);
      if b>=128 then begin
         // repetition packet
         stream.Read(color, 3);
         b:=(b and 127)+1;
         while b>0 do begin
            PRGB24(destBuf)^:=color;
            Inc(destBuf, 3);
            Dec(b);
         end;
      end else begin
         n:=((b and 127)+1)*3;
         stream.Read(destBuf^, n);
         Inc(destBuf, n);
      end;
   end;
end;
{ @end $542BA4 }

{ @routine $542C3C ReadAndUnPackRLETGA32 }
procedure ReadAndUnPackRLETGA32(stream : TStream; destBuf : PChar; totalSize : Integer);
type
   TRGB32 = packed record
      r, g, b, a : Byte;
   end;
   PRGB32 = ^TRGB32;
var
   n : Integer;
   color : TRGB32;
   bufEnd : PChar;
   b : Byte;
begin
   bufEnd:=@destBuf[totalSize];
   while destBuf<bufEnd do begin
      stream.Read(b, 1);
      if b>=128 then begin
         // repetition packet
         stream.Read(color, 4);
         b:=(b and 127)+1;
         while b>0 do begin
            PRGB32(destBuf)^:=color;
            Inc(destBuf, 4);
            Dec(b);
         end;
      end else begin
         n:=((b and 127)+1)*4;
         stream.Read(destBuf^, n);
         Inc(destBuf, n);
      end;
   end;
end;
{ @end $542C3C }

// ------------------
// ------------------ TTGAImage ------------------
// ------------------

{ @routine $542CCC TTGAImage_Create }
constructor TTGAImage.Create;
begin
	inherited Create;
end;
{ @end $542CCC }

{ @routine $542D04 TTGAImage_Destroy }
destructor TTGAImage.Destroy;
begin
	inherited Destroy;
end;
{ @end $542D04 }

{ @routine $542D2C TTGAImage_LoadFromFile }
procedure TTGAImage.LoadFromFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(FileName, 0, False);
  try
    LoadFromStream(Stream);
  finally
    Stream.Free;
  end;
end;
{ @end $542D2C }

{ @routine $542D94 TTGAImage_LoadFromStream }
procedure TTGAImage.LoadFromStream(stream : TStream);
var
{$IFDEF LINUX}
   raw : TRawImage;
{$ENDIF}
   unpackBuf : PChar;
   header : TTGAHeader;
   verticalFlip : Boolean;
   y, rowSize, bufSize : Integer;

   // @nested $542D7C GetLineAddress
   function GetLineAddress(ALine: Integer): PByte; // @addr $542D7C
   begin
{$IFDEF LINUX}
     Result := raw.GetLineStart(ALine);
{$ELSE}
     Result := PByte(ScanLine[ALine]);
{$ENDIF}
   end;

begin
   stream.Read(header, Sizeof(TTGAHeader));

   if header.ColorMapType<>0 then
      raise ETGAException.Create('ColorMapped TGA unsupported');

   case header.PixelSize of
      24 : PixelFormat:=pf24bit;
      32 : PixelFormat:=pf32bit;
   else
      raise ETGAException.Create('Unsupported TGA ImageType');
   end;

   Width:=header.Width;
   Height:=header.Height;
   rowSize:=(Width*header.PixelSize) div 8;
   verticalFlip:=((header.ImageDescriptor and $20)=0);
   if header.IDLength>0 then
      stream.Seek(header.IDLength, soFromCurrent);
{$IFDEF LINUX}
   raw.Init;
   if PixelFormat = pf24bit then begin
      raw.Description.Init_BPP24_B8G8R8_BIO_TTB(Width, Height);
      raw.DataSize := Width * Height * 3;
   end else begin
      raw.Description.Init_BPP32_B8G8R8A8_BIO_TTB(Width, Height);
      raw.DataSize := Width * Height * 4;
   end;
   if verticalFlip then raw.Description.LineOrder := riloTopToBottom
   else raw.Description.LineOrder := riloBottomToTop;
   GetMem(raw.Data, raw.DataSize);
{$ENDIF}
   try
     case header.ImageType of
        0 : begin // empty image, support is useless but easy ;)
           Width:=0;
           Height:=0;
           Exit;
        end;
        2 : begin // uncompressed RGB/RGBA
           if verticalFlip then begin
              for y:=0 to Height-1 do
                 stream.Read(GetLineAddress(Height-y-1)^, rowSize);
           end else begin
              for y:=0 to Height-1 do
                 stream.Read(GetLineAddress(y)^, rowSize);
           end;
        end;
        10 : begin // RLE encoded RGB/RGBA
           bufSize:=Height*rowSize;
           GetMem(unpackBuf, bufSize);
           try
              // read & unpack everything
              if header.PixelSize=24 then
                 ReadAndUnPackRLETGA24(stream, unpackBuf, bufSize)
              else ReadAndUnPackRLETGA32(stream, unpackBuf, bufSize);
              // fillup bitmap
              if verticalFlip then begin
                 for y:=0 to Height-1 do begin
                    Move(unPackBuf[y*rowSize], GetLineAddress(Height-y-1)^, rowSize);
                 end;
              end else begin
                 for y:=0 to Height-1 do
                    Move(unPackBuf[y*rowSize], GetLineAddress(y)^, rowSize);
              end;
           finally
              FreeMem(unpackBuf);
           end;
        end;
     else
        raise ETGAException.Create('Unsupported TGA ImageType '+IntToStr(header.ImageType));
     end;
{$IFDEF LINUX}
     LoadFromRawImage(raw, False);
{$ENDIF}
   finally
{$IFDEF LINUX}
     FreeMem(raw.Data);
{$ENDIF}
   end;
end;
{ @end $542D94 }

{ @routine $5430E8 TTGAImage_SaveToStream }
procedure TTGAImage.SaveToStream(stream : TStream);
var
{$IFNDEF LINUX}
   y, rowSize : Integer;
{$ENDIF}
   header : TTGAHeader;
begin
   // prepare the header, essentially made up from zeroes
   FillChar(header, SizeOf(TTGAHeader), 0);
   header.ImageType:=2;
   header.Width:=Width;
   header.Height:=Height;
   case PixelFormat of
      pf24bit : header.PixelSize:=24;
      pf32bit : header.PixelSize:=32;
   else
      raise ETGAException.Create('Unsupported TGA format');
   end;

   stream.Write(header, SizeOf(TTGAHeader));

{$IFDEF LINUX}
   stream.Write(RawImage.Data^, RawImage.DataSize);
{$ELSE}
   rowSize:=(Width*header.PixelSize) div 8;
   for y:=0 to Height-1 do
      stream.Write(ScanLine[Height-y-1]^, rowSize);
{$ENDIF}
end;
{ @end $5430E8 }

// ------------------------------------------------------------------

initialization
// ------------------------------------------------------------------

   TOSWGraphicFormats.RegisterFileFormat('tga', 'Targa', TTGAImage);

finalization

   TOSWGraphicFormats.UnregisterGraphicClass(TTGAImage);
end.
