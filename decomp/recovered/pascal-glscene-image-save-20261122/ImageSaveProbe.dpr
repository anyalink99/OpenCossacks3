library ImageSaveProbe;

uses GLTexture, TextureImageSave;

function ViewClass: TClass;
begin
  Result := TTextureImageSaveView;
end;

function BlankClass: TClass;
begin
  Result := TGLBlankImage;
end;

function FloatDataClass: TClass;
begin
  Result := TGLFloatDataImage;
end;

procedure ProbeBlank(Image: TTextureImageSaveView; const FileName: String);
begin
  Image.SaveBlankToFile(FileName);
end;

procedure ProbeFloatData(Image: TTextureImageSaveView; const FileName: String);
begin
  Image.SaveFloatDataToFile(FileName);
end;

procedure ProbeStockSave(Image: TGLTextureImage; const FileName: String);
begin
  Image.SaveToFile(FileName);
end;

exports ViewClass, BlankClass, FloatDataClass, ProbeBlank, ProbeFloatData,
  ProbeStockSave;

begin
end.
