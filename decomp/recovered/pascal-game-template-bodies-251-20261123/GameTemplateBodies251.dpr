library GameTemplateBodies251;
uses
  GB00408F4C_V1,
  GB00408F5C_V1,
  GB00408F78_V1,
  GB00421930_V1,
  GB0042418C_V1,
  GB00424C50_V1,
  GB004264CC_V1,
  GB004294D4_V1,
  GB0042B928_V1,
  GB004D2FAC_V1;
var Keep: array[0..11] of Pointer;
begin
  Keep[0] := @GB00408F4C_V1.GlobalAllocPtr;
  Keep[1] := @GB00408F5C_V1.GlobalReAllocPtr;
  Keep[2] := @GB00408F78_V1.GlobalFreePtr;
  Keep[3] := @GB00421930_V1.SetMethodProp;
  Keep[4] := @GB0042418C_V1.GetFieldClassTable;
  Keep[5] := @GB00424C50_V1.TList.Add;
  Keep[6] := @GB004264CC_V1.TStringList.ClassName;
  Keep[7] := @GB004294D4_V1.TReader.Read;
  Keep[8] := @GB0042B928_V1.TWriter.Write;
  Keep[9] := @GB004D2FAC_V1.__ftol;
  Keep[10] := Pointer(GB00424C50_V1.TList);
  Keep[11] := Pointer(GB004264CC_V1.TStringList);
end.
