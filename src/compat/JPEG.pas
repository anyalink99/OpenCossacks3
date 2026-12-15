unit JPEG;

{$IFDEF FPC}
{$MODE DELPHI}
{$ENDIF}

interface

uses
  Classes, SysUtils, Graphics, FPReadJpeg, FPWriteJpeg;

type
  TJPEGQualityRange = Graphics.TJPEGQualityRange;
  TJPEGPerformance = Graphics.TJPEGPerformance;
  TJPEGScale = FPReadJpeg.TJPEGScale;
  TJPEGPixelFormat = (jf24Bit, jf8Bit);

  TJPEGDefaults = record
    CompressionQuality: TJPEGQualityRange;
    Grayscale: Boolean;
    Performance: TJPEGPerformance;
    PixelFormat: TJPEGPixelFormat;
    ProgressiveDisplay: Boolean;
    ProgressiveEncoding: Boolean;
    Scale: TJPEGScale;
    Smoothing: Boolean;
  end;

  TJPEGImage = Graphics.TJPEGImage;

const
  jpBestQuality = FPReadJpeg.jpBestQuality;
  jpBestSpeed = FPReadJpeg.jpBestSpeed;

  jsFullSize = FPReadJpeg.jsFullSize;
  jsHalf = FPReadJpeg.jsHalf;
  jsQuarter = FPReadJpeg.jsQuarter;
  jsEighth = FPReadJpeg.jsEighth;

var
  JPEGDefaults: TJPEGDefaults = (
    CompressionQuality: 90;
    Grayscale: False;
    Performance: jpBestQuality;
    PixelFormat: jf24Bit;
    ProgressiveDisplay: False;
    ProgressiveEncoding: False;
    Scale: jsFullSize;
    Smoothing: True;
  );

implementation

end.
