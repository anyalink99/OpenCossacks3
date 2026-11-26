library GameTemplateBodiesMiniMapRender;
uses
  MiniMapTexture,
  MiniMapRefresh;
var Keep: array[0..1] of Pointer;
begin
  Keep[0] := @MiniMapTexture.TX.RenderToTexture;
  Keep[1] := @MiniMapRefresh.TX.Refresh;
end.
