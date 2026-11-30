library GameTemplateBodies250;
uses
  GB004044B8_AR,
  GB0040453C_AR,
  GB004047C0_AR,
  GB004047D8_AR,
  GB0040480C_AR,
  GB0040489C_AR,
  GB00405ADC_AR,
  GB0040D6BC_AR,
  GB0040E330_AR,
  GB0042035C_AR,
  GB00402B7C_AR,
  GB00403E68_AR,
  GB004047D0_AR,
  GB004047DC_AR,
  GB0040485C_AR,
  GB00405F70_AR,
  GB0040DE0C_AR;
var Keep: array[0..16] of Pointer;
begin
  Keep[0] := @GB004044B8_AR.TObject.ClassType;
  Keep[1] := @GB0040453C_AR.TObject.InstanceSize;
  Keep[2] := @GB004047C0_AR.TObject.ClassInfo;
  Keep[3] := @GB004047D8_AR.TObject.DefaultHandler;
  Keep[4] := @GB0040480C_AR.TObject.MethodAddress;
  Keep[5] := @GB0040489C_AR.TObject.FieldAddress;
  Keep[6] := @GB00405ADC_AR._Write0LString;
  Keep[7] := @GB0040D6BC_AR.StrMove;
  Keep[8] := @GB0040E330_AR.WideFmtStr;
  Keep[9] := @GB0042035C_AR.FindVarData;
  Keep[10] := @GB00402B7C_AR.BlockSum;
  Keep[11] := @GB00403E68_AR._WriteLn;
  Keep[12] := @GB004047D0_AR.TObject.SafeCallException;
  Keep[13] := @GB004047DC_AR.TObject.AfterConstruction;
  Keep[14] := @GB0040485C_AR.TObject.MethodName;
  Keep[15] := @GB00405F70_AR._WStrDelete;
  Keep[16] := @GB0040DE0C_AR.FmtStr;
end.
