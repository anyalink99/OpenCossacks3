library GameTemplateBodiesXCover;
uses
  CoverDistances;
var Keep: array[0..4] of Pointer;
begin
  Keep[0] := @CoverDistances.TCoverPair.SetFirst;
  Keep[1] := @CoverDistances.TCoverPair.SetSecond;
  Keep[2] := @CoverDistances.TCoverLimits.SetFirst;
  Keep[3] := @CoverDistances.TCoverLimits.SetSecond;
  Keep[4] := @CoverDistances.TCoverManager.SetDepthMax;
end.
