library GameTemplateBodies247;
uses
  GB00401808_U71,
  GB00403144_U71,
  GB00406950_U71,
  GB00406F64_U71,
  GB00406FAC_U71,
  GB004074A4_U71,
  GB004125EC_U71,
  GB004127F0_U71,
  GB0040E418_U71,
  GB0040EB9C_U71,
  GB004059A8_U71;
var Keep: array[0..10] of Pointer;
begin
  Keep[0] := @GB00401808_U71.FreeSpace;
  Keep[1] := @GB00403144_U71.GetParamStr;
  Keep[2] := @GB00406950_U71._ValInt64;
  Keep[3] := @GB00406F64_U71.FindResourceHInstance;
  Keep[4] := @GB00406FAC_U71.LoadResourceModule;
  Keep[5] := @GB004074A4_U71.RemoveModuleUnloadProc;
  Keep[6] := @GB004125EC_U71.CallTerminateProcs;
  Keep[7] := @GB004127F0_U71.TThreadLocalCounter.Open;
  Keep[8] := @GB0040E418_U71.PutExponent;
  Keep[9] := @GB0040EB9C_U71.DateTimeToTimeStamp;
  Keep[10] := @GB004059A8_U71._LStrInsert;
end.
