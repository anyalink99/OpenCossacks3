library BitmapFormat;

uses
  Graphics;

function KeepBitmapPixelFormat(Bitmap: TBitmap): TPixelFormat;
begin
  Result := Bitmap.PixelFormat;
end;

exports
  KeepBitmapPixelFormat;

begin
end.
