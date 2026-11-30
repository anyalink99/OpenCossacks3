library GameTemplateBodies279;
uses
  GB004045F8_V1x,
  GB0040477C_V1x,
  GB00404D54_V1x,
  GB00405780_V1x,
  GB00405E58_V1x;
var Keep: array[0..4] of Pointer;
begin
  Keep[0] := @GB004045F8_V1x.InvokeImplGetter;
  Keep[1] := @GB0040477C_V1x._CallDynaInst;
  Keep[2] := @GB00404D54_V1x._RaiseExcept;
  Keep[3] := @GB00405780_V1x._LStrCatN;
  Keep[4] := @GB00405E58_V1x._WStrCatN;
end.
