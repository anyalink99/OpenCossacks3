library GameTemplateBodies244;
uses
  GB00401FDC_Q3,
  GB004030A0_Q3,
  GB00403104_Q3,
  GB004044C4_Q3,
  GB00404500_Q3,
  GB0040453C_Q3,
  GB00404580_Q3,
  GB004045D8_Q3,
  GB004046C8_Q3,
  GB004047D0_Q3,
  GB004047D8_Q3,
  GB004047DC_Q3,
  GB0040480C_Q3,
  GB0040485C_Q3,
  GB00404D1C_Q3,
  GB004050E4_Q3,
  GB0040555C_Q3,
  GB0040569C_Q3,
  GB004056C0_Q3,
  GB0040580C_Q3,
  GB00405920_Q3,
  GB00405A04_Q3,
  GB00405A4C_Q3,
  GB00405F24_Q3;
var Keep: array[0..23] of Pointer;
begin
  Keep[0] := @GB00401FDC_Q3.FillAfterGap;
  Keep[1] := @GB004030A0_Q3._Copy;
  Keep[2] := @GB00403104_Q3.Move;
  Keep[3] := @GB004044C4_Q3.TObject.ClassName;
  Keep[4] := @GB00404500_Q3.TObject.ClassParent;
  Keep[5] := @GB0040453C_Q3.TObject.InstanceSize;
  Keep[6] := @GB00404580_Q3.TObject.InitInstance;
  Keep[7] := @GB004045D8_Q3.TObject.CleanupInstance;
  Keep[8] := @GB004046C8_Q3.TObject.GetInterfaceEntry;
  Keep[9] := @GB004047D0_Q3.TObject.SafeCallException;
  Keep[10] := @GB004047D8_Q3.TObject.DefaultHandler;
  Keep[11] := @GB004047DC_Q3.TObject.AfterConstruction;
  Keep[12] := @GB0040480C_Q3.TObject.MethodAddress;
  Keep[13] := @GB0040485C_Q3.TObject.MethodName;
  Keep[14] := @GB00404D1C_Q3._HandleFinally;
  Keep[15] := @GB004050E4_Q3._InitResStringImports;
  Keep[16] := @GB0040555C_Q3._LStrFromPWCharLen;
  Keep[17] := @GB0040569C_Q3._LStrToString;
  Keep[18] := @GB004056C0_Q3._LStrLen;
  Keep[19] := @GB0040580C_Q3._LStrCmp;
  Keep[20] := @GB00405920_Q3._LStrCopy;
  Keep[21] := @GB00405A04_Q3._LStrPos;
  Keep[22] := @GB00405A4C_Q3._LStrSetLength;
  Keep[23] := @GB00405F24_Q3._WStrCopy;
end.
