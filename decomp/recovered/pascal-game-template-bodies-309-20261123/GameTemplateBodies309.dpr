library GameTemplateBodies309;
uses
  GB00409A38_IDX1,
  GB00409EFC_O1B,
  GB00413E24_OUT2;
var Keep: array[0..2] of Pointer;
begin
  Keep[0] := @GB00409A38_IDX1.FastGetMem;
  Keep[1] := @GB00409EFC_O1B.FastReallocMem;
  Keep[2] := @GB00413E24_OUT2.Forwards_MMX;
end.
