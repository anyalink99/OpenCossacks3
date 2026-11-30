library GameTemplateBodies278;
uses
  GB0040570C_V1x,
  GB00405B20_U71,
  GB00405C3C_U71,
  GB00406134_U71,
  GB00407660_U71;
var Keep: array[0..4] of Pointer;
begin
  Keep[0] := @GB0040570C_V1x._LStrCat3;
  Keep[1] := @GB00405B20_U71._NewWideString;
  Keep[2] := @GB00405C3C_U71._WStrFromPWCharLen;
  Keep[3] := @GB00406134_U71._WStrAddRef;
  Keep[4] := @GB00407660_U71._IntfCast;
end.
