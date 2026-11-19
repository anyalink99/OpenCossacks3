library BitmapSetFormat;

uses
  Graphics;

procedure KeepBitmapSetFormat(Bitmap: TBitmap; Format: TPixelFormat);
begin
  Bitmap.PixelFormat := Format;
end;

function KeepBitmapClass: TClass;
begin
  Result := TBitmap;
end;

exports
  KeepBitmapSetFormat,
  KeepBitmapClass;

begin
end.
