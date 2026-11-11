unit TextureDefinitions88;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils,C3MaterialNative,MaterialDefinitions88,MaterialResourceCache88,TextureDefinitionData88,DDSBuffers88;
type
 TCubeImageView=class(TObject)
  Reserved004:array[0..67]of Byte;Names:array[0..5]of AnsiString;
  function GetBitmap(Index:Integer):Pointer;
 end;
 TGraphicFormatFactoryTag=class(TObject)
  class procedure LoadImage(const Name:AnsiString;Bitmap:Pointer;Flag:Boolean);
 end;
 TTextureDefinitionView=class(TObject)
  Reserved004:array[0..19]of Byte;Handle:Pointer;
  TextureMode,TextureWrap,Target,TextureFormat,MinFilter,MagFilter,Changes:Byte;Disabled:Boolean;
  Image:TTextureImageFileView;ImageAlpha:Byte;Reserved029:array[0..2]of Byte;Brightness,Gamma:Single;
  MappingMode:Byte;Reserved035:array[0..2]of Byte;SCoord,TCoord,RCoord,QCoord:Pointer;
  Reserved048:array[0..7]of Byte;Compression:TTextureCompressionMode;Reserved051:array[0..6]of Byte;
  FilteringQuality:Byte;Reserved059:array[0..122]of Byte;EnvColor:Pointer;NormalMapScale:Single;Mipmap:Pointer;
  function ReadNode(Node:TDefinitionNode):Boolean;
  procedure SetBrightness(Value:Single);procedure SetGamma(Value:Single);procedure SetDisabled(Value:Boolean);
  procedure SetCompression(Value:TTextureCompressionMode);procedure SetQuality(Value:Byte);procedure SetMapping(Value:Byte);
  procedure SetImageClassName(const Name:AnsiString);function GetImageClassName:AnsiString;
  procedure SetAlpha(Value:Byte);procedure SetMag(Value:Byte);procedure SetMin(Value:Byte);
  procedure SetFormat(Value:Byte);procedure SetMode(Value:Byte);procedure SetWrap(Value:Byte);
  function GetS:Pointer;function GetT:Pointer;
  procedure SetMipmapEnabled(Value:Boolean);
  function GetBaseLevel:Integer;function GetMaxLevel:Integer;function GetMinLOD:Single;function GetMaxLOD:Single;
  procedure SetBaseLevel(Value:Integer);procedure SetMaxLevel(Value:Integer);procedure SetMinLOD(Value:Single);procedure SetMaxLOD(Value:Single);
 end;
function ImageFileExists(const Name:AnsiString):Boolean;
procedure AssignMappingCoordinate(Coordinate:Pointer;const Value:TVector);
var CompressionNames:array[0..4]of AnsiString;QualityNames:array[0..5]of AnsiString;
 MappingNames,AlphaNames:array[0..8]of AnsiString;FormatNames:array[0..14]of AnsiString;
 ModeNames,WrapNames:array[0..3]of AnsiString;
implementation
procedure TTextureDefinitionView.SetBrightness(Value:Single);begin raise Exception.Create('Retained native texture property');end;
procedure TTextureDefinitionView.SetGamma(Value:Single);begin raise Exception.Create('Retained native texture property');end;
procedure TTextureDefinitionView.SetDisabled(Value:Boolean);begin raise Exception.Create('Retained native texture property');end;
procedure TTextureDefinitionView.SetCompression(Value:TTextureCompressionMode);begin raise Exception.Create('Retained native texture property');end;
procedure TTextureDefinitionView.SetQuality(Value:Byte);begin raise Exception.Create('Retained native texture property');end;
procedure TTextureDefinitionView.SetMapping(Value:Byte);begin raise Exception.Create('Retained native texture property');end;
procedure TTextureDefinitionView.SetImageClassName(const Name:AnsiString);begin raise Exception.Create('Retained native texture property');end;
function TTextureDefinitionView.GetImageClassName:AnsiString;begin raise Exception.Create('Retained native texture property');end;
procedure TTextureDefinitionView.SetAlpha(Value:Byte);begin raise Exception.Create('Retained native texture property');end;
procedure TTextureDefinitionView.SetMag(Value:Byte);begin raise Exception.Create('Retained native texture property');end;
procedure TTextureDefinitionView.SetMin(Value:Byte);begin raise Exception.Create('Retained native texture property');end;
procedure TTextureDefinitionView.SetFormat(Value:Byte);begin raise Exception.Create('Retained native texture property');end;
procedure TTextureDefinitionView.SetMode(Value:Byte);begin raise Exception.Create('Retained native texture property');end;
procedure TTextureDefinitionView.SetWrap(Value:Byte);begin raise Exception.Create('Retained native texture property');end;
function TTextureDefinitionView.GetS:Pointer;begin raise Exception.Create('Retained native texture property');end;
function TTextureDefinitionView.GetT:Pointer;begin raise Exception.Create('Retained native texture property');end;
procedure TTextureDefinitionView.SetMipmapEnabled(Value:Boolean);begin raise Exception.Create('Retained native texture property');end;
function TTextureDefinitionView.GetBaseLevel:Integer;begin raise Exception.Create('Retained native texture property');end;
function TTextureDefinitionView.GetMaxLevel:Integer;begin raise Exception.Create('Retained native texture property');end;
function TTextureDefinitionView.GetMinLOD:Single;begin raise Exception.Create('Retained native texture property');end;
function TTextureDefinitionView.GetMaxLOD:Single;begin raise Exception.Create('Retained native texture property');end;
procedure TTextureDefinitionView.SetBaseLevel(Value:Integer);begin raise Exception.Create('Retained native texture property');end;
procedure TTextureDefinitionView.SetMaxLevel(Value:Integer);begin raise Exception.Create('Retained native texture property');end;
procedure TTextureDefinitionView.SetMinLOD(Value:Single);begin raise Exception.Create('Retained native texture property');end;
procedure TTextureDefinitionView.SetMaxLOD(Value:Single);begin raise Exception.Create('Retained native texture property');end;
function TCubeImageView.GetBitmap(Index:Integer):Pointer;begin raise Exception.Create('Native cube-face bitmap');end;
class procedure TGraphicFormatFactoryTag.LoadImage(const Name:AnsiString;Bitmap:Pointer;Flag:Boolean);begin raise Exception.Create('Native graphic-format registry/IO');end;
function ImageFileExists(const Name:AnsiString):Boolean;begin raise Exception.Create('Native image filesystem');end;
procedure AssignMappingCoordinate(Coordinate:Pointer;const Value:TVector);begin raise Exception.Create('Native coordinate observer');end;
function TTextureDefinitionView.ReadNode(Node:TDefinitionNode):Boolean;
var F:Single;Text:AnsiString;Enabled:Boolean;V:TVector;
begin
 Result:=False;
 if Node=nil then begin SetDisabled(True);Exit;end;
 F:=1;Node.ReadParamFloat(F,'ImageBrightness');SetBrightness(F);
 F:=1;Node.ReadParamFloat(F,'ImageGamma');SetGamma(F);
 Enabled:=Disabled;Node.ReadParamBoolean(Enabled,'Disabled');SetDisabled(Enabled);
 Text:='';Node.ReadParamString(Text,'Compression');SetCompression(TTextureCompressionMode(FindEnum(CompressionNames,Text,Ord(Compression))));
 Text:='';Node.ReadParamString(Text,'FilteringQuality');SetQuality(Byte(FindEnum(QualityNames,Text,FilteringQuality)));
 Text:='';Node.ReadParamString(Text,'MappingMode');SetMapping(Byte(FindEnum(MappingNames,Text,MappingMode)));
 if(MappingMode=4)or(MappingMode=5)or(MappingMode=6)or(MappingMode=8)then begin
  SetImageClassName(TCubeImageView.ClassName);
  Text:='';Node.ReadParamString(Text,'PicturePX');if ImageFileExists(Text)then begin TGraphicFormatFactoryTag.LoadImage(Text,TCubeImageView(Image).GetBitmap(0),False);end;TCubeImageView(Image).Names[0]:=Text;
  Text:='';Node.ReadParamString(Text,'PictureNX');if ImageFileExists(Text)then begin TGraphicFormatFactoryTag.LoadImage(Text,TCubeImageView(Image).GetBitmap(1),False);end;TCubeImageView(Image).Names[1]:=Text;
  Text:='';Node.ReadParamString(Text,'PicturePY');if ImageFileExists(Text)then begin TGraphicFormatFactoryTag.LoadImage(Text,TCubeImageView(Image).GetBitmap(2),False);end;TCubeImageView(Image).Names[2]:=Text;
  Text:='';Node.ReadParamString(Text,'PictureNY');if ImageFileExists(Text)then begin TGraphicFormatFactoryTag.LoadImage(Text,TCubeImageView(Image).GetBitmap(3),False);end;TCubeImageView(Image).Names[3]:=Text;
  Text:='';Node.ReadParamString(Text,'PicturePZ');if ImageFileExists(Text)then begin TGraphicFormatFactoryTag.LoadImage(Text,TCubeImageView(Image).GetBitmap(4),False);end;TCubeImageView(Image).Names[4]:=Text;
  Text:='';Node.ReadParamString(Text,'PictureNZ');if ImageFileExists(Text)then begin TGraphicFormatFactoryTag.LoadImage(Text,TCubeImageView(Image).GetBitmap(5),False);end;TCubeImageView(Image).Names[5]:=Text;
 end else begin
  Text:='';Node.ReadParamString(Text,'Image');
  if IsDDSFile(Text)then begin
   if GetImageClassName<>TDDSTextureImageView.ClassName then SetImageClassName(TDDSTextureImageView.ClassName);
   TDDSTextureImageView(Image).IgnoreDDSDetailLevel:=Node.ReadBoolean('IgnoreDDSDetailLevel',False);
  end;
  if ImageFileExists(Text)then begin
   if GetImageClassName=TPersistentTextureImageTag.ClassName then SetImageClassName(TFileTextureImageTag.ClassName);
   Image.LoadFromFile(Text);
  end else SetDisabled(True);
 end;
 Text:='';Node.ReadParamString(Text,'ImageAlpha');SetAlpha(Byte(FindEnum(AlphaNames,Text,ImageAlpha)));
 Text:='';Node.ReadParamString(Text,'MagFilter');SetMag(Byte(FindEnum(MagNames,Text,MagFilter)));
 Text:='';Node.ReadParamString(Text,'MinFilter');SetMin(Byte(FindEnum(MinNames,Text,MinFilter)));
 Text:='';Node.ReadParamString(Text,'TextureFormat');SetFormat(Byte(FindEnum(FormatNames,Text,TextureFormat)));
 Text:='';Node.ReadParamString(Text,'TextureMode');SetMode(Byte(FindEnum(ModeNames,Text,TextureMode)));
 Text:='';Node.ReadParamString(Text,'TextureWrap');SetWrap(Byte(FindEnum(WrapNames,Text,TextureWrap)));
 V:=DefaultMappingVector;Node.ReadVector(V,'MappingSCoordinates',4);AssignMappingCoordinate(GetS,V);
 V:=DefaultMappingVector;Node.ReadVector(V,'MappingTCoordinates',4);AssignMappingCoordinate(GetT,V);
 if Node.HasChild('MipmapControl')then begin
  Node:=Node.FindChild('MipmapControl');SetMipmapEnabled(True);
  SetBaseLevel(Node.ReadInteger('BaseLevel',GetBaseLevel));SetMaxLevel(Node.ReadInteger('MaxLevel',GetMaxLevel));
  SetMinLOD(Node.ReadFloat('MinLOD',GetMinLOD));SetMaxLOD(Node.ReadFloat('MaxLOD',GetMaxLOD));
 end else SetMipmapEnabled(False);
 Result:=True;
end;
end.
