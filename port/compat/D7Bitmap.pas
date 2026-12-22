unit D7Bitmap;
{$I oc3.inc}

{ TBitmap.SaveToStream with the bytes of Delphi 7. The LCL writes a resolution of 100 pixels per metre
  (biXPelsPerMeter, biYPelsPerMeter) into the BMP header where Delphi leaves 0; saves and replays hold such a
  picture (GameMapSnapShotBegin). The pixels and the other fields are the same for the 24-bit pictures of the game. }

interface

uses
  Classes, Graphics;

procedure SaveBitmapD7(Bitmap: TBitmap; Stream: TStream);

implementation

const
  cResolutionOffset = 14 + 24;   { file header, then biXPelsPerMeter in the BITMAPINFOHEADER }

procedure SaveBitmapD7(Bitmap: TBitmap; Stream: TStream);
var
  M: TMemoryStream;
begin
  M := TMemoryStream.Create;
  try
    Bitmap.SaveToStream(M);
    if M.Size >= cResolutionOffset + 8 then
      FillChar((PByte(M.Memory) + cResolutionOffset)^, 8, 0);
    Stream.WriteBuffer(M.Memory^, M.Size);
  finally
    M.Free;
  end;
end;

end.
