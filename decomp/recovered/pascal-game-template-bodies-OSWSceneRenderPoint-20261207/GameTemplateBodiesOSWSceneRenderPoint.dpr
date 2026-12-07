library GameTemplateBodiesOSWSceneRenderPoint;
uses
  OSWScene;
var Keep: array[0..2] of Pointer;
begin
  Keep[0] := @OSWScene.TOSWRenderPoint.RegisterCallBack;
  Keep[1] := @OSWScene.TOSWRenderPoint.UnRegisterCallBack;
  Keep[2] := @OSWScene.TOSWRenderPoint.Clear;
end.
