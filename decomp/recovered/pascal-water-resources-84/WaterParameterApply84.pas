unit WaterParameterApply84;
{$C-}{$R-}{$Q-}{$B-}
interface
uses WaterParameters,WaterMaterialCaches84;
type TEditableWaterParameterView=class(TWaterParameterView)
 procedure ApplyTo(Runtime:TEditableWaterRuntimeView);
end;
procedure KeepWaterParameterApply84;
implementation
uses WaterUniformNames,WaterUniformEdits84;
procedure TEditableWaterParameterView.ApplyTo(Runtime:TEditableWaterRuntimeView);
begin if Runtime<>nil then begin
 Runtime.MaxDepth:=MaxDepth;
 Runtime.MinDepth:=MinDepth;
 Runtime.MaxAlpha:=MaxAlpha;
 Runtime.MinAlpha:=MinAlpha;
 Runtime.DeepColor:=DeepColor;
 Runtime.ShallowColor:=ShallowColor;
 Runtime.ReflectionAmount:=ReflectionAmount;
 Runtime.WaterAmount:=WaterAmount;
 Runtime.FresnelPower:=FresnelPower;
 Runtime.FresnelBias:=FresnelBias;
 Runtime.HDRMultiplier:=HDRMultiplier;
 Runtime.WaveFreq:=WaveFreq;
 Runtime.WaveAmp:=WaveAmp;
 Runtime.DistFactor:=DistFactor;
 Runtime.BumpFactor:=BumpFactor;
 Runtime.TexScaleS:=TexScaleS;
 Runtime.TexScaleT:=TexScaleT;
 Runtime.WaveDir0:=WaveDir0;
 Runtime.WaveDir1:=WaveDir1;
 Runtime.TimeFactor:=Speed;
 Runtime.SetNormalMapName(NormalMapLibMaterialName);Runtime.SetDiffuseMapName(DiffuseMapLibMaterialName);
 Runtime.CustomEnable:=CustomEnable;Runtime.CustomShaderID:=CustomShaderID;Runtime.CustomUniforms.AssignData(CustomUniforms);
 Runtime.CustomReflection:=CustomReflection;Runtime.CustomReflectionUnit:=CustomReflectionUnit;Runtime.SetCustomMaterialName(CustomLibMaterialName);
 Runtime.CustomTexCoord:=CustomTexCoord;Runtime.CustomTexCoordScale:=CustomTexCoordScale;Runtime.CustomTexReflectMatrix:=CustomTexReflectMatrix;Runtime.CustomTexReflectMatrixUnit:=CustomTexReflectMatrixUnit;
 Runtime.CustomUseUniforms:=CustomUseUniforms;Runtime.HeightMapTexUnit:=HeightMapTexUnit;
 TEditableWaterUniformNamesView(Runtime.UniformNames).AssignNames(TWaterUniformNamesView(ShaderUniforms));
 Runtime.ReflectionTexUnit:=MirrorTexUnit;Runtime.NormalTexUnit:=NormalTexUnit;Runtime.DiffuseTexUnit:=DiffuseTexUnit;Runtime.BlendingMode:=BlendingMode;
 Runtime.DiffuseTexScale0:=DiffuseTexScale0;Runtime.DiffuseTexScale1:=DiffuseTexScale1;Runtime.TextureCombiners:=TextureCombiners;
end;end;
var Parameters:TEditableWaterParameterView;Runtime:TEditableWaterRuntimeView;
procedure KeepWaterParameterApply84;begin Parameters.ApplyTo(Runtime);end;end.
