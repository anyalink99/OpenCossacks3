library GameTemplateBodies234;
uses
  GB0086E910_P12,
  GB007692DC_P12,
  GB0060FAA0_P12,
  GB004BF03C_P13,
  GB004FC528_Q1,
  GB0050057C_Q1,
  GB004FF680_Q1,
  GB004FCAB0_Q1,
  GB00500B58_Q1,
  GB004FFC78_Q1,
  GB004FF2F0_Q1,
  GB00505828_Q1,
  GB00505458_Q1,
  GB0082F4D0_Q2;
var Keep: array[0..13] of Pointer;
begin
  Keep[0] := @GB0086E910_P12.TXAnimationCyclesList.AddCycles;
  Keep[1] := @GB007692DC_P12.TXAIRegionManager.SetSpacePartition;
  Keep[2] := @GB0060FAA0_P12.CopyFileStream;
  Keep[3] := @GB004BF03C_P13.GB004BF03C_P13;
  Keep[4] := @GB004FC528_Q1.TSkeletonMeshObject.sub_004FC528;
  Keep[5] := @GB0050057C_Q1.TSkeletonMeshObject.sub_0050057C;
  Keep[6] := @GB004FF680_Q1.TSkeletonMeshObject.sub_004FF680;
  Keep[7] := @GB004FCAB0_Q1.TSkeletonMeshObject.sub_004FCAB0;
  Keep[8] := @GB00500B58_Q1.TSkeletonMeshObject.sub_00500B58;
  Keep[9] := @GB004FFC78_Q1.TSkeletonMeshObject.sub_004FFC78;
  Keep[10] := @GB004FF2F0_Q1.TSkeletonMeshObject.sub_004FF2F0;
  Keep[11] := @GB00505828_Q1.TSkeletonMeshObject.sub_00505828;
  Keep[12] := @GB00505458_Q1.TSkeletonMeshObject.sub_00505458;
  Keep[13] := @GB0082F4D0_Q2.TXTerrainData.SetSize;
end.
