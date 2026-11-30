library GameTemplateBodies286;
uses
  GB0040673C_V1x,
  GB004067B8_V1x;
var Keep: array[0..1] of Pointer;
begin
  Keep[0] := @GB0040673C_V1x.__lldiv;
  Keep[1] := @GB004067B8_V1x.__llmod;
end.
