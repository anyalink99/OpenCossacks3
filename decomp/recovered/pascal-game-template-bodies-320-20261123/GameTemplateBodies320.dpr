library GameTemplateBodies320;
uses
  GB0040937C_S,
  GB00422B84_S,
  GB00422B8C_S,
  GB004C98B8_X5,
  GB0050E43C_X5,
  GB00738390_X5,
  GB00738544_X5,
  GB007B436C_X5,
  GB007B4414_IDX6;
var Keep: array[0..10] of Pointer;
begin
  Keep[0] := @GB0040937C_S.Move20;
  Keep[1] := @GB00422B84_S.TStream.Read;
  Keep[2] := @GB00422B8C_S.TStream.Write;
  Keep[3] := @GB004C98B8_X5.TOSWBaseSceneObject.GetHandle;
  Keep[4] := @GB0050E43C_X5.LineIntersection;
  Keep[5] := @GB00738390_X5.TMapProfileCatalogView.RefreshSecondaryMaps;
  Keep[6] := @GB00738544_X5.TMapProfileCatalogView.RefreshProfiles;
  Keep[7] := @GB007B436C_X5.TXGroup.RightSidePoint;
  Keep[8] := @GB007B4414_IDX6.TXGroup.GetCenterLastCol;
  Keep[9] := Pointer(GB00422B84_S.TStream);
  Keep[10] := Pointer(GB00422B8C_S.TStream);
end.
