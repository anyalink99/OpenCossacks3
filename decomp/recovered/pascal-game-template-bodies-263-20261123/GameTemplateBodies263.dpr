library GameTemplateBodies263;
uses
  GB0040962C_G6,
  GB0040966C_G6;
var Keep: array[0..1] of Pointer;
begin
  Keep[0] := @GB0040962C_G6.RemoveMediumFreeBlock;
  Keep[1] := @GB0040966C_G6.InsertMediumBlockIntoBin;
end.
