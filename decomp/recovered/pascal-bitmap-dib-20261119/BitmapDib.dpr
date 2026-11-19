library BitmapDib;

uses
  Graphics;

function KeepBitmapScanLine(Bitmap: TBitmap; Row: Integer): Pointer;
begin
  Result := Bitmap.ScanLine[Row];
end;

procedure KeepBitmapResource(Bitmap: TBitmap; Instance: THandle; const Name: string);
begin
  Bitmap.LoadFromResourceName(Instance, Name);
end;

exports
  KeepBitmapScanLine,
  KeepBitmapResource;

begin
end.
