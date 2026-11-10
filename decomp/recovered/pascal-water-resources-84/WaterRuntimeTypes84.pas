unit WaterRuntimeTypes84;
{$C-}{$R-}{$Q-}{$B-}
interface
uses VectorParameterNative,WaterParameterNative,WaterUniformNames;
type
 TWaterMatrix=packed array[0..3,0..3]of Single;
 TWaterUniformProgramView=class(TObject)
  procedure SetSingle(const Name:AnsiString;Value:Single);
  procedure SetInteger(const Name:AnsiString;Value:Integer);
  procedure SetVector2(const Name:AnsiString;const Value:TFloat2);
  procedure SetVector4(const Name:AnsiString;const Value:TFloat4);
  procedure SetMatrix(const Name:AnsiString;const Value:TWaterMatrix);
 end;
 TMaterialLookupView=class(TObject)function Find(const Name:AnsiString):Pointer;end;
 TCustomUniformSetView=class(TObject)procedure AssignData(Source:Pointer);end;
 TUniformColorView=class(TObject)Reserved004:array[0..19]of Byte;Color:TFloat4;end;
 TWaterShadowView=class(TObject)
  Reserved004:array[0..$AF]of Byte;Size:Integer;
  Reserved0B8:array[0..$27]of Byte;Color:TUniformColorView;
  function Enabled:Boolean;function TextureID:Cardinal;function TextureUnit:Integer;
 end;
 TUniformMatrixView=class(TObject)Reserved004:array[0..31]of Byte;Matrix:TWaterMatrix;end;
 TWaterFrameView=class(TObject)Reserved004:array[0..$BB]of Byte;CameraMatrix:TUniformMatrixView;end;
 TWaterHeightMapView=class(TObject)Native004,Native008:Cardinal;end;
 TWaterFogView=class(TObject)Reserved004:array[0..$23]of Byte;Mode:Byte;end;
 TWaterBufferView=class(TObject)Reserved004:array[0..$127]of Byte;Fog:TWaterFogView;end;
 TWaterStateView=class(TObject)Reserved004:array[0..$87]of Byte;Flags:Byte;end;
 TWaterRenderContextView=packed record
  Scene:Pointer;Buffer:TWaterBufferView;EyePosition:TFloat4;
  Reserved018:array[0..$4B]of Byte;State:TWaterStateView;
 end;
 TWaterRuntimeView=class(TObject)
  Reserved004:array[0..$4B]of Byte;ProgramObject:TWaterUniformProgramView;Native054:Cardinal;
  MaxDepth,MinDepth,MaxAlpha,MinAlpha:Single;DeepColor,ShallowColor:TFloat4;
  ReflectionAmount,WaterAmount,FresnelPower,FresnelBias,HDRMultiplier,WaveFreq,WaveAmp,DistFactor,BumpFactor,TexScaleS,TexScaleT:Single;
  WaveDir0,WaveDir1:TFloat2;TimeFactor:Single;Time:Double;
  HeightMapWidth,HeightMapHeight:Integer;Native0D8:Cardinal;HeightMapTexUnit:Integer;
  HeightMap:TWaterHeightMapView;HeightMapMinimum,HeightMapMaximum:Single;
  Shadow:TWaterShadowView;Frame:TWaterFrameView;UniformNames:TWaterUniformNamesView;
  ReflectionTexUnit,NormalTexUnit,DiffuseTexUnit:Integer;
  BlendingMode:Byte;Reserved105:array[0..2]of Byte;DiffuseTexScale0,DiffuseTexScale1:TFloat4;
  Reserved128:array[0..$37]of Byte;NormalMapMaterial,DiffuseMapMaterial:Pointer;MaterialLibrary:TMaterialLookupView;
  Reserved16C:array[0..$13]of Byte;TextureCombiners:AnsiString;
  CustomEnable:Boolean;Reserved185:array[0..2]of Byte;CustomShaderID:Integer;CustomUniforms:TCustomUniformSetView;
  CustomUseUniforms,CustomReflection:Boolean;Reserved192:array[0..1]of Byte;CustomReflectionUnit:Integer;
  CustomMaterial:Pointer;CustomTexCoord:Boolean;Reserved19D:array[0..2]of Byte;CustomTexCoordScale:Single;
  CustomTexReflectMatrix:Boolean;Reserved1A5:array[0..2]of Byte;CustomTexReflectMatrixUnit:Integer;
  procedure SetNormalMapName(const Value:AnsiString);
  procedure SetDiffuseMapName(const Value:AnsiString);
  procedure SetCustomMaterialName(const Value:AnsiString);
  procedure SetMaterialLibrary(Value:TMaterialLookupView);
 end;
implementation
uses SysUtils;
procedure TWaterUniformProgramView.SetSingle(const Name:AnsiString;Value:Single);begin raise Exception.Create('Retained native GLSL boundary');end;
procedure TWaterUniformProgramView.SetInteger(const Name:AnsiString;Value:Integer);begin raise Exception.Create('Retained native GLSL boundary');end;
procedure TWaterUniformProgramView.SetVector2(const Name:AnsiString;const Value:TFloat2);begin raise Exception.Create('Retained native GLSL boundary');end;
procedure TWaterUniformProgramView.SetVector4(const Name:AnsiString;const Value:TFloat4);begin raise Exception.Create('Retained native GLSL boundary');end;
procedure TWaterUniformProgramView.SetMatrix(const Name:AnsiString;const Value:TWaterMatrix);begin raise Exception.Create('Retained native GLSL boundary');end;
function TMaterialLookupView.Find(const Name:AnsiString):Pointer;begin raise Exception.Create('Retained native material lookup');end;
procedure TCustomUniformSetView.AssignData(Source:Pointer);begin raise Exception.Create('Retained native custom uniform assignment');end;
function TWaterShadowView.Enabled:Boolean;begin raise Exception.Create('Retained native shadow state');end;
function TWaterShadowView.TextureID:Cardinal;begin raise Exception.Create('Retained native shadow texture');end;
function TWaterShadowView.TextureUnit:Integer;begin raise Exception.Create('Retained native shadow texture');end;

procedure TWaterRuntimeView.SetNormalMapName(const Value:AnsiString);
var LibraryView:TMaterialLookupView;begin LibraryView:=MaterialLibrary;if LibraryView<>nil then NormalMapMaterial:=LibraryView.Find(Value)else NormalMapMaterial:=nil;end;
procedure TWaterRuntimeView.SetDiffuseMapName(const Value:AnsiString);
var LibraryView:TMaterialLookupView;begin LibraryView:=MaterialLibrary;if LibraryView<>nil then DiffuseMapMaterial:=LibraryView.Find(Value)else DiffuseMapMaterial:=nil;end;
procedure TWaterRuntimeView.SetCustomMaterialName(const Value:AnsiString);
var LibraryView:TMaterialLookupView;begin LibraryView:=MaterialLibrary;if LibraryView<>nil then CustomMaterial:=LibraryView.Find(Value)else CustomMaterial:=nil;end;
procedure TWaterRuntimeView.SetMaterialLibrary(Value:TMaterialLookupView);
begin MaterialLibrary:=Value;NormalMapMaterial:=nil;DiffuseMapMaterial:=nil;CustomMaterial:=nil;end;
end.
