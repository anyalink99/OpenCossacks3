library GameTemplateBodies228;
uses
  GB005A3E18_P1,
  GB005161D0_P2,
  GB00547228_P2,
  GB00547454_P2,
  GB008831F8_P2,
  GB00578C44_P4a,
  GB007B3958_P4,
  GB0088F088_P5,
  GB0088FACC_P5,
  GB0088F244_P5,
  GB008891AC_P5,
  GB0056F480_P5,
  GB004A1174_P6,
  GB0081ADF8_P6a,
  GB0042EBE4_P7,
  GB007EE0FC_P7;
var Keep: array[0..16] of Pointer;
begin
  Keep[0] := @GB005A3E18_P1.dep_00903DD8;
  Keep[1] := @GB005161D0_P2.TOSWSoundManager.dep_005161D0;
  Keep[2] := @GB00547228_P2.TXRenderShaderLOD.dep_00547228;
  Keep[3] := @GB00547454_P2.TXRenderShaderLOD.dep_00547454;
  Keep[4] := @GB008831F8_P2.TXTracerFXManager.dep_008831F8;
  Keep[5] := @GB00578C44_P4a.TOSWWin32Context.SetPBufferTarget;
  Keep[6] := @GB007B3958_P4.TXGroup.UpdateDirection;
  Keep[7] := @GB0088F088_P5.TOSWStateCache.ForceUnSetGLState;
  Keep[8] := @GB0088FACC_P5.TOSWStateCache.SetBC;
  Keep[9] := @GB0088F244_P5.TOSWStateCache.UnApplyShader;
  Keep[10] := @GB008891AC_P5.TOSWParticleFXManager.UnapplyBlendingMode;
  Keep[11] := @GB0056F480_P5.alutInit;
  Keep[12] := @GB004A1174_P6.TZipFile.AddFile;
  Keep[13] := @GB0081ADF8_P6a.TXHeightFieldCache.sub_0081ADF8;
  Keep[14] := @GB0042EBE4_P7.TComponent.IntfGetComponent;
  Keep[15] := @GB007EE0FC_P7.TOSWAnimatedSprite.BuildList;
  Keep[16] := Pointer(GB008831F8_P2.TC00881584);
end.
