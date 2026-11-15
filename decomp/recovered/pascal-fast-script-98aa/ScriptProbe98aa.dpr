library ScriptProbe98aa;

uses
  Classes,
  Graphics,
  jpeg;

procedure KeepJPEG(Image: TJPEGImage; Bitmap: TBitmap; Stream: TStream; Canvas: TCanvas);
begin
  Image.Assign(Bitmap);
  Image.LoadFromStream(Stream);
  Image.SaveToStream(Stream);
  Canvas.Draw(0, 0, Image);
end;

exports KeepJPEG;

begin
end.
