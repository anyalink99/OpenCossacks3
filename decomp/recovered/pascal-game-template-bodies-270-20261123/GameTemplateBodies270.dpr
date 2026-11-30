library GameTemplateBodies270;
uses
  GB004D10C8_CL2,
  GB006109B4_G1,
  GB0070444C_CL2,
  GB00892750_G6;
var Keep: array[0..4] of Pointer;
begin
  Keep[0] := @GB004D10C8_CL2.TOSWSceneBuffer.sub_004D10C8;
  Keep[1] := @GB006109B4_G1.GetVideoControllers;
  Keep[2] := @GB0070444C_CL2.TSteamCallbacksManager.sub_0070444C;
  Keep[3] := @GB00892750_G6.CountFiles;
  Keep[4] := Pointer(GB004D10C8_CL2.TC004C9368);
end.
