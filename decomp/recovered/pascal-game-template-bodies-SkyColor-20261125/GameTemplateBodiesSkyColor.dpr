library GameTemplateBodiesSkyColor;
uses
  SkyColorTables;
var Keep: array[0..7] of Pointer;
begin
  Keep[0] := @SkyColorTables.TTable.SampleChannel08;
  Keep[1] := @SkyColorTables.TTable.SampleChannel10;
  Keep[2] := @SkyColorTables.TTable.SampleChannel18;
  Keep[3] := @SkyColorTables.TTable.SampleChannel1C;
  Keep[4] := @SkyColorTables.TTable.SampleChannel28;
  Keep[5] := @SkyColorTables.TTable.SampleChannel30;
  Keep[6] := @SkyColorTables.TTable.SampleChannel34;
  Keep[7] := @SkyColorTables.TTable.SampleChannel41;
end.
