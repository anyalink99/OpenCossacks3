program JpegCoreSmoke;

{$APPTYPE CONSOLE}

uses Windows, SysUtils, Classes, Graphics, jpeg;

const
  ImageWidth = 97;
  ImageHeight = 65;

procedure Check(Test: Boolean; const Message: string);
begin
  if not Test then
    raise Exception.Create(Message);
end;

procedure RoundTrip(Source: TBitmap; Mode, Quality: Integer);
var
  Encoded, Decoded: TJPEGImage;
  Destination: TBitmap;
  Stream: TMemoryStream;
begin
  Encoded := TJPEGImage.Create;
  try
    Decoded := TJPEGImage.Create;
    try
      Destination := TBitmap.Create;
      try
        Stream := TMemoryStream.Create;
        try
          Encoded.CompressionQuality := Quality;
          Encoded.ProgressiveEncoding := Mode = 1;
          { SetGrayscale invalidates the existing bitmap. Assign the fixture next. }
          Encoded.Grayscale := Mode = 2;
          Encoded.Assign(Source);
          Encoded.SaveToStream(Stream);
          Check(Stream.Size > 0, Format('empty stream for mode %d at quality %d', [Mode, Quality]));
          Stream.SaveToFile(Format('image-%d-%d.jpg', [Mode, Quality]));
          Stream.Position := 0;
          Decoded.LoadFromStream(Stream);
          Check((Decoded.Width = ImageWidth) and (Decoded.Height = ImageHeight), 'JPEG dimensions');
          Destination.Assign(Decoded);
          Check((Destination.Width = ImageWidth) and (Destination.Height = ImageHeight), 'bitmap dimensions');
          Check(Destination.Canvas.Pixels[11, 7] <> Destination.Canvas.Pixels[69, 37], 'bitmap lacks contrast');
        finally
          Stream.Free;
        end;
      finally
        Destination.Free;
      end;
    finally
      Decoded.Free;
    end;
  finally
    Encoded.Free;
  end;
end;

procedure Run;
var
  Source: TBitmap;
  X, Y, Mode: Integer;
begin
  Source := TBitmap.Create;
  try
    Source.PixelFormat := pf24bit;
    Source.Width := ImageWidth;
    Source.Height := ImageHeight;
    for Y := 0 to ImageHeight - 1 do
      for X := 0 to ImageWidth - 1 do
        Source.Canvas.Pixels[X, Y] := RGB((3 * X + 7 * Y) and $FF,
          (19 * X + 2 * Y) and $FF, (X + 5 * Y + X * Y) and $FF);
    for Mode := 0 to 2 do
    begin
      RoundTrip(Source, Mode, 25);
      RoundTrip(Source, Mode, 85);
    end;
  finally
    Source.Free;
  end;
end;

begin
  try
    Run;
  except
    on E: Exception do
    begin
      Writeln(E.ClassName, ': ', E.Message);
      Halt(1);
    end;
  end;
end.
