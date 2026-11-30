library GameTemplateBodies321;
uses
  GB004C3A4C_X5,
  GB00738134_IDX6;
var Keep: array[0..1] of Pointer;
begin
  Keep[0] := @GB004C3A4C_X5.TOSWApplicationFileIO.ScanPaks;
  Keep[1] := @GB00738134_IDX6.TMapProfileCatalogView.RefreshMaps;
end.
