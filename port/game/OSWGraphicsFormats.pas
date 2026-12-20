unit OSWGraphicsFormats;
{$I oc3.inc}

{ The graphic file format registry of the game (native unit OSWGraphicsFormats): a collection of extension ->
  graphic class entries, also registered with TPicture, and the picture loader used by the texture images and the
  GUI. Translated from this repository's decomp/ recovery and the game binary (decomp/game-g/cossacks.exe). }

interface

uses Classes, SysUtils, Graphics;

type
  TOSWGraphicFormats = class(TCollection)
  public
    constructor Create;                                                                  { 0x4E636C }
    class function Sub_004E6450(const Ext: String): TGraphicClass;                       { FindExt }
    class function Sub_004E6494(const FileName: String): TGraphicClass;                  { FileFormat by file name }
    class procedure Sub_004E64FC(const Ext, Desc: String; AClass: TGraphicClass);        { RegisterFileFormat }
    class procedure Sub_004E6558(AClass: TGraphicClass);                                 { UnregisterGraphicClass }
    class function Sub_004E659C(const FileName: String; Pic: TPicture; X: Integer): Boolean;  { LoadImage }
    class function Sub_004E6624(const FileName: String; Graphic: TGraphic; Stream: TStream): Boolean; { LoadGraphic }
  end;

  { one registered graphic file format (InstanceSize $18) }
  TOSWGraphicFormatItem = class(TCollectionItem)
  public
    FGraphicClass: TGraphicClass;   { 0C }
    FExtension: String;             { 10 }
    FDescription: String;           { 14 }
  end;

var
  vGraphicFormats: TOSWGraphicFormats = nil;     { 0x902EB0 }

implementation

uses OSWApplicationFileIO;

var
  G00902EAC: Integer = 0;                        { 0x902EAC (unit init counter) }

{ 0x4E636C }
constructor TOSWGraphicFormats.Create;
begin
  inherited Create(TOSWGraphicFormatItem);
  vGraphicFormats := Self;
  { PORT: the game registers 'wmf' and 'emf' with TMetafile here; FPC/LCL has no metafile graphic class }
  Sub_004E64FC('bmp', '', TBitmap);
  Sub_004E64FC('ico', '', TIcon);
  Sub_004E64FC('jpg', '', TJPEGImage);
end;

{ 0x4E6450 }
class function TOSWGraphicFormats.Sub_004E6450(const Ext: String): TGraphicClass;
var
  i: Integer;
  item: TOSWGraphicFormatItem;
begin
  for i := vGraphicFormats.Count - 1 downto 0 do
  begin
    item := TOSWGraphicFormatItem(vGraphicFormats.Items[i]);
    if SameText(item.FExtension, Ext) then
    begin
      Result := item.FGraphicClass;
      Exit;
    end;
  end;
  Result := nil;
end;

{ 0x4E6494 }
class function TOSWGraphicFormats.Sub_004E6494(const FileName: String): TGraphicClass;
var
  ext: String;
begin
  ext := ExtractFileExt(FileName);
  System.Delete(ext, 1, 1);
  Result := Sub_004E6450(ext);
end;

{ 0x4E64FC }
class procedure TOSWGraphicFormats.Sub_004E64FC(const Ext, Desc: String; AClass: TGraphicClass);
var
  item: TOSWGraphicFormatItem;
begin
  if Sub_004E6450(Ext) = nil then
  begin
    item := TOSWGraphicFormatItem(vGraphicFormats.Add);
    item.FExtension := Ext;
    item.FDescription := Desc;
    item.FGraphicClass := AClass;
    TPicture.RegisterFileFormat(Ext, Desc, AClass);
  end;
end;

{ 0x4E6558 }
class procedure TOSWGraphicFormats.Sub_004E6558(AClass: TGraphicClass);
var
  i: Integer;
begin
  for i := vGraphicFormats.Count - 1 downto 0 do
    if TOSWGraphicFormatItem(vGraphicFormats.Items[i]).FGraphicClass = AClass then
      vGraphicFormats.Items[i].Free;
  TPicture.UnregisterGraphicClass(AClass);
end;

{ 0x4E659C: X is passed on as the source stream (all callers give 0 = read the file) }
class function TOSWGraphicFormats.Sub_004E659C(const FileName: String; Pic: TPicture; X: Integer): Boolean;
var
  graphicClass: TGraphicClass;
  graphic: TGraphic;
begin
  Result := False;
  if Pic = nil then Exit;
  graphicClass := Sub_004E6494(FileName);
  if graphicClass = nil then Exit;
  graphic := graphicClass.Create;
  try
    if Sub_004E6624(FileName, graphic, TStream(Pointer(PtrInt(X)))) then
    begin
      Pic.Graphic := graphic;
      Result := True;
    end;
  finally
    graphic.Free;
  end;
end;

{ 0x4E6624 }
class function TOSWGraphicFormats.Sub_004E6624(const FileName: String; Graphic: TGraphic; Stream: TStream): Boolean;
var
  tmp: TStream;
begin
  Result := False;
  if Graphic = nil then Exit;
  if Stream = nil then
  begin
    tmp := Sub_004C32FC(FileName, 0, False);
    Stream := tmp;
  end
  else
    tmp := nil;
  try
    Graphic.LoadFromStream(Stream);
    Result := True;
  finally
    tmp.Free;
  end;
end;

initialization
  { 0x4E66D4 }
  Dec(G00902EAC);
  if G00902EAC = -1 then
    TOSWGraphicFormats.Create;

finalization
  { 0x4E6698 }
  Inc(G00902EAC);
  if G00902EAC = 0 then
    vGraphicFormats.Free;

end.
