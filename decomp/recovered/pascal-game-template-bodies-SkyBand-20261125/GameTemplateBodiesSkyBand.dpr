library GameTemplateBodiesSkyBand;
uses
  SkyDomeBands;
var Keep: array[0..3] of Pointer;
begin
  Keep[0] := @SkyDomeBands.TSkyBand.Draw;
  Keep[1] := @SkyDomeBands.TSkyBand.Draw;
  Keep[2] := @SkyDomeBands.TSkyBand.DrawWithAlpha;
  Keep[3] := @SkyDomeBands.TSkyBand.DrawWithAlpha;
end.
