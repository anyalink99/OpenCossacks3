unit OSWGraphicsFormats;

interface

uses Classes, Graphics;

type
  TOSWGraphicFormatItem = class(TCollectionItem) // @size $18
  public
    GraphicClass: TGraphicClass; // @offset $0C
    Extension: AnsiString; // @offset $10
    Description: AnsiString; // @offset $14
  end;

  TOSWGraphicFormats = class(TCollection) // @size $18
  public
    constructor Create; virtual; // @addr $4E636C @slot $28
    class function GetGraphicClassByFormat(const Extension: AnsiString): TGraphicClass; // @addr $4E6450
    class procedure RegisterFileFormat(const Extension, Description: AnsiString; GraphicClass: TGraphicClass); // @addr $4E64FC
    class procedure UnregisterGraphicClass(GraphicClass: TGraphicClass); // @addr $4E6558
    class function GetGraphicClassByFileName(const FileName: AnsiString): TGraphicClass; // @addr $4E6494
    class function LoadPictureFromFileStream(const FileName: AnsiString; Picture: TPicture; Stream: TStream): Boolean; // @addr $4E659C
    class function LoadGraphicsFromFileStream(const FileName: AnsiString; const Graphic: TGraphic; Stream: TStream): Boolean; // @addr $4E6624
  end;


implementation

uses SysUtils, {$IFDEF FPC}XOC3LogoArt, {$ELSE}JPEG, {$ENDIF}OSWApplicationFileIO;

// @unit-initialization $4E66D4
// @unit-finalization $4E6698

var
  GraphicFormats: TOSWGraphicFormats; // @addr $902EB0

{ @routine $4E636C TOSWGraphicFormats_Create }
constructor TOSWGraphicFormats.Create;
begin
  inherited Create(TOSWGraphicFormatItem);
  GraphicFormats := Self;
  {$IFNDEF FPC}
  Self.RegisterFileFormat('wmf', '', TMetafile);
  Self.RegisterFileFormat('emf', '', TMetafile);
  {$ENDIF}
  Self.RegisterFileFormat('bmp', '', TBitmap);
  Self.RegisterFileFormat('ico', '', TIcon);
  Self.RegisterFileFormat('jpg', '', TJPEGImage);
end;
{ @end $4E636C }

{ @routine $4E6450 TOSWGraphicFormats_GetGraphicClassByFormat }
class function TOSWGraphicFormats.GetGraphicClassByFormat(const Extension: AnsiString): TGraphicClass;
var
  Index: Integer;
  Entry: TOSWGraphicFormatItem;
begin
  for Index := GraphicFormats.Count - 1 downto 0 do
  begin
    Entry := TOSWGraphicFormatItem(GraphicFormats.Items[Index]);
    if SameText(Entry.Extension, Extension) then
    begin
      Result := Entry.GraphicClass;
      Exit;
    end;
  end;
  Result := nil;
end;
{ @end $4E6450 }

{ @routine $4E6494 TOSWGraphicFormats_GetGraphicClassByFileName }
class function TOSWGraphicFormats.GetGraphicClassByFileName(const FileName: AnsiString): TGraphicClass;
var
  Extension: AnsiString;
begin
  Extension := ExtractFileExt(FileName);
  System.Delete(Extension, 1, 1);
  Result := GetGraphicClassByFormat(Extension);
end;
{ @end $4E6494 }

{ @routine $4E64FC TOSWGraphicFormats_RegisterFileFormat }
class procedure TOSWGraphicFormats.RegisterFileFormat(const Extension, Description: AnsiString; GraphicClass: TGraphicClass);
var
  Entry: TOSWGraphicFormatItem;
begin
  if not Assigned(GraphicFormats.GetGraphicClassByFormat(Extension)) then
  begin
    Entry := TOSWGraphicFormatItem(GraphicFormats.Add);
    Entry.Extension := Extension;
    Entry.Description := Description;
    Entry.GraphicClass := GraphicClass;
    TPicture.RegisterFileFormat(Extension, Description, GraphicClass);
  end;
end;
{ @end $4E64FC }

{ @routine $4E6558 TOSWGraphicFormats_UnregisterGraphicClass }
class procedure TOSWGraphicFormats.UnregisterGraphicClass(GraphicClass: TGraphicClass);
var
  Index: Integer;
  Entry: TOSWGraphicFormatItem;
begin
  for Index := GraphicFormats.Count - 1 downto 0 do
  begin
    Entry := TOSWGraphicFormatItem(GraphicFormats.Items[Index]);
    if GraphicClass = Entry.GraphicClass then Entry.Free;
  end;
  TPicture.UnregisterGraphicClass(GraphicClass);
end;
{ @end $4E6558 }

{ @routine $4E659C TOSWGraphicFormats_LoadPictureFromFileStream }
class function TOSWGraphicFormats.LoadPictureFromFileStream(const FileName: AnsiString; Picture: TPicture; Stream: TStream): Boolean;
var
  Graphic: TGraphic;
  GraphicClass: TGraphicClass;
begin
  Result := False;
  if Picture = nil then Exit;
  GraphicClass := GetGraphicClassByFileName(FileName);
  if GraphicClass <> nil then
  begin
    Graphic := GraphicClass.Create;
    try
      if LoadGraphicsFromFileStream(FileName, Graphic, Stream) then
      begin
        Picture.Graphic := Graphic;
        Result := True;
      end;
    finally
      Graphic.Free;
    end;
  end;
end;
{ @end $4E659C }

{ @routine $4E6624 TOSWGraphicFormats_LoadGraphicsFromFileStream }
class function TOSWGraphicFormats.LoadGraphicsFromFileStream(const FileName: AnsiString; const Graphic: TGraphic; Stream: TStream): Boolean;
{$IFNDEF FPC}
type
  TBMPHeader54 = packed record
    bfType: Word;
    bfSize: LongWord;
    bfReserved1: Word;
    bfReserved2: Word;
    bfOffBits: LongWord;
    biSize: LongWord;
    biWidth: LongInt;
    biHeight: LongInt;
    biPlanes: Word;
    biBitCount: Word;
    biCompression: LongWord;
    biSizeImage: LongWord;
    biXPelsPerMeter: LongInt;
    biYPelsPerMeter: LongInt;
    biClrUsed: LongWord;
    biClrImportant: LongWord;
  end;
  PBMPHeader54 = ^TBMPHeader54;
{$ENDIF}
var
  OwnedStream: TStream;
  {$IFNDEF FPC}
  StartPos, Remaining, RowBytes, ExpectedImageSize: Int64;
  Hdr: TBMPHeader54;
  Sanitized: TMemoryStream;
  {$ENDIF}
begin
  Result := False;
  if Graphic = nil then Exit;
  if Stream = nil then
  begin
    {$IFDEF FPC}
    OwnedStream := TryOpenOC3MainMenuLogoStream(FileName);
    if OwnedStream = nil then
    {$ENDIF}
      OwnedStream := CreateFileStream(FileName, fmOpenRead, False);
    Stream := OwnedStream;
  end
  else
    OwnedStream := nil;
  try
    {$IFNDEF FPC}
    { Fallback guard against stock Delphi 7.1 TBitmap.ReadDIB bug on uncompressed BI_RGB
      BMPs whose header biSizeImage includes trailing padding beyond the page-aligned DIB
      section buffer (e.g. retail cursors/fonts with 4098 vs 4096 or 262146 vs 262144). }
    if (Stream <> nil) and (Graphic is TBitmap) then
    begin
      StartPos := Stream.Position;
      Remaining := Stream.Size - StartPos;
      if Remaining >= SizeOf(TBMPHeader54) then
      begin
        Stream.Read(Hdr, SizeOf(Hdr));
        Stream.Position := StartPos;
        if (Hdr.bfType = $4D42) and (Hdr.biSize >= 40) and
           (Hdr.biCompression = 0) and (Hdr.biSizeImage <> 0) and
           (Hdr.biWidth > 0) and (Hdr.biHeight <> 0) and (Hdr.biBitCount > 0) then
        begin
          RowBytes := ((Int64(Hdr.biWidth) * Hdr.biBitCount + 31) div 32) * 4;
          ExpectedImageSize := RowBytes * Abs(Hdr.biHeight);
          if Int64(Hdr.biSizeImage) <> ExpectedImageSize then
          begin
            Sanitized := TMemoryStream.Create;
            try
              Sanitized.Size := Remaining;
              if Remaining > 0 then
                Stream.ReadBuffer(Sanitized.Memory^, Remaining);
              PBMPHeader54(Sanitized.Memory)^.biSizeImage := LongWord(ExpectedImageSize);
              Sanitized.Position := 0;
              Graphic.LoadFromStream(Sanitized);
              Result := True;
              Exit;
            finally
              Sanitized.Free;
            end;
          end;
        end;
      end;
    end;
    {$ENDIF}
    Graphic.LoadFromStream(Stream);
    Result := True;
  finally
    OwnedStream.Free;
  end;
end;
{ @end $4E6624 }

initialization
  TOSWGraphicFormats.Create;

finalization
  GraphicFormats.Free;

end.
