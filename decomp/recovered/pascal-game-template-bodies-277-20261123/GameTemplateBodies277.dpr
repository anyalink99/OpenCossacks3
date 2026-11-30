library GameTemplateBodies277;
uses
  GB00577DA8_G5,
  GB00705024_CL2,
  GB0074B1A8_CL2,
  GB00875304_P13L,
  GB0088F7BC_P14L,
  GB00892270_G6,
  GB008C4C7C_VCL1;
var Keep: array[0..7] of Pointer;
begin
  Keep[0] := @GB00577DA8_G5.CreateUtilWindow;
  Keep[1] := @GB00705024_CL2.TSteamCallbacksManager.sub_00705024;
  Keep[2] := @GB0074B1A8_CL2.TXCastleWall.sub_0074B1A8;
  Keep[3] := @GB00875304_P13L.DodecahedronBuildList;
  Keep[4] := @GB0088F7BC_P14L.TOSWStateCache.ResetGLMaterialColors;
  Keep[5] := @GB00892270_G6.dep_008916C4;
  Keep[6] := @GB008C4C7C_VCL1.TAIXEditor.ACDownExecute;
  Keep[7] := Pointer(GB0074B1A8_CL2.TC00748FBC);
end.
