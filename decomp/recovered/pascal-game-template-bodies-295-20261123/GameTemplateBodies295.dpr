library GameTemplateBodies295;
uses
  GB00416DE8_FC,
  GB00415244_IDX1;
var Keep: array[0..1] of Pointer;
begin
  Keep[0] := @GB00416DE8_FC.FillChar_SSE2;
  Keep[1] := @GB00415244_IDX1.FastPos;
end.
