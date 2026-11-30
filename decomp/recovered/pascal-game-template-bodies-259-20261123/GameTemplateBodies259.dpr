library GameTemplateBodies259;
uses
  GB0089DF38_G2,
  GB0088C508_G2,
  GB0050C0E4_G2a,
  GB00593A10_G2,
  GB0053E038_G4i,
  GB004F5594_G4,
  GB00607134_G4,
  GB00623F84_G4,
  GB00553610_G4;
var Keep: array[0..11] of Pointer;
begin
  Keep[0] := @GB0089DF38_G2.TPersistentObjectList.IndexOf;
  Keep[1] := @GB0088C508_G2.TOSWLifeColoredPFXManager.Create;
  Keep[2] := @GB0050C0E4_G2a.TOSWPerlinPFXManager.SetTexMapSize;
  Keep[3] := @GB00593A10_G2.TOSWProcTextureNoise.UpdateNoise;
  Keep[4] := @GB0053E038_G4i.WidePosEx;
  Keep[5] := @GB004F5594_G4.TOSWBaseMeshConnectivity.SetGLBaseMesh;
  Keep[6] := @GB00607134_G4.DispCall;
  Keep[7] := @GB00623F84_G4.TX.sub_0062404C;
  Keep[8] := @GB00553610_G4.TXBaseActor.sub_00553610;
  Keep[9] := Pointer(GB0088C508_G2.TC008883DC);
  Keep[10] := Pointer(GB0088C508_G2.TC004E6CA4);
  Keep[11] := Pointer(GB004F5594_G4.TC004F5130);
end.
