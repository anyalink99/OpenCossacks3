library RenderSettingsProbe;
uses ShaderResources,HDRParameters,ScenePropertySchemas;
var Bank:TPostprocessShaderBankView;HDR:THDRParametersView;River:TRiverTransitionView;
 Keep:array[0..5]of Pointer;
begin
 Keep[0]:=Pointer(TGaussianShaderFilesView);Keep[1]:=Pointer(TFilterShaderFilesView);
 Keep[2]:=Pointer(TToneShaderFilesView);Keep[3]:=Pointer(TPostprocessShaderBankView);
 Keep[4]:=Pointer(THDRParametersView);Keep[5]:=Pointer(TRiverTransitionView);
 if ParamCount=-1 then begin Bank.LoadDefinitionFile('owned.shader');HDR.LoadFromValues(nil);River.LoadFromValues(nil);end;
end.
