library GameTemplateBodies281;
uses
  GB004040C4_V1x,
  GB004058C0_V1x,
  GB00405D74_V1x,
  GB0040E730_G1;
var Keep: array[0..3] of Pointer;
begin
  Keep[0] := @GB004040C4_V1x._Pow10;
  Keep[1] := @GB004058C0_V1x._LStrToPChar;
  Keep[2] := @GB00405D74_V1x._WStrToPWChar;
  Keep[3] := @GB0040E730_G1.FloatToDecimal;
end.
