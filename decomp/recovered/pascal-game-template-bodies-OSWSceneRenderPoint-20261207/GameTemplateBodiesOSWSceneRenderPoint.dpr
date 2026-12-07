library GameTemplateBodiesOSWSceneRenderPoint;
uses
  OSWScene;
var Keep: array[0..6] of Pointer;
begin
  Keep[0] := @OSWScene.TOSWRenderPoint.RegisterCallBack;
  Keep[1] := @OSWScene.TOSWRenderPoint.UnRegisterCallBack;
  Keep[2] := @OSWScene.TOSWRenderPoint.Clear;
  Keep[3] := @OSWScene.TOSWSceneBuffer.PushModelViewMatrix;
  Keep[4] := @OSWScene.TOSWSceneBuffer.PopModelViewMatrix;
  Keep[5] := @OSWScene.TOSWSceneBuffer.PushProjectionMatrix;
  Keep[6] := @OSWScene.TOSWSceneBuffer.PopProjectionMatrix;
end.
