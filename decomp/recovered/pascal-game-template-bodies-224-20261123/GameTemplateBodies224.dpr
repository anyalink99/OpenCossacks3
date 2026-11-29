library GameTemplateBodies224;
uses
  GB0050B828_P2,
  GB0075FB60_P2,
  GB00555258_P3,
  GB00606EB0_P3,
  GB006079C0_P3,
  GB00607A04_P3,
  GB0070EA30_P4,
  GB00707DDC_P4a,
  GB0057E11C_P6,
  GB0057E9D8_P6a,
  GB00404964_P7,
  GB00404A2C_P7,
  GB00406710_P7,
  GB00410DB0_P7,
  GB0042F43C_P7;
var Keep: array[0..14] of Pointer;
begin
  Keep[0] := @GB0050B828_P2.dep_00902EF4;
  Keep[1] := @GB0075FB60_P2.TXPFXItem.Destroy;
  Keep[2] := @GB00555258_P3.ReverseByteOrder;
  Keep[3] := @GB00606EB0_P3.GetIDsOfNames;
  Keep[4] := @GB006079C0_P3.GetLogicalProcessorCount;
  Keep[5] := @GB00607A04_P3.GetCPUFeatures;
  Keep[6] := @GB0070EA30_P4.TXScriptCaller.CallFunc;
  Keep[7] := @GB00707DDC_P4a.TXDMScript.RunScriptFile;
  Keep[8] := @GB0057E11C_P6.TXButton.DoRender;
  Keep[9] := @GB0057E9D8_P6a.TXButton.InternalMouseDown;
  Keep[10] := @GB00404964_P7.NotifyReRaise;
  Keep[11] := @GB00404A2C_P7.NotifyTerminate;
  Keep[12] := @GB00406710_P7._DispCallByIDError;
  Keep[13] := @GB00410DB0_P7.ReturnAddr;
  Keep[14] := @GB0042F43C_P7.StdWndProc;
end.
