library GameTemplateBodiesSteamDispatch;
uses
  SteamDispatch;
var Keep: array[0..2] of Pointer;
begin
  Keep[0] := @SteamDispatch.ResolveExport;
  Keep[1] := @SteamDispatch.UnloadWrapper;
  Keep[2] := @SteamDispatch.LoadWrapper;
end.
