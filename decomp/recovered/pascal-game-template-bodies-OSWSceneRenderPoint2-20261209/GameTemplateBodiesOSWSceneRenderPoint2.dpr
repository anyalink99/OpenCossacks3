library GameTemplateBodiesOSWSceneRenderPoint2;
uses
  OSWScene;
var Keep: array[0..5] of Pointer;
begin
  Keep[0] := @OSWScene.TOSWRenderPoint.RegisterCallBack;
  Keep[1] := @OSWScene.TOSWRenderPoint.UnRegisterCallBack;
  Keep[2] := @OSWScene.TOSWRenderPoint.Clear;
  Keep[3] := @OSWScene.TOSWSceneBuffer.PopModelViewMatrix;
  Keep[4] := @OSWScene.TOSWSceneBuffer.PushProjectionMatrix;
  Keep[5] := @OSWScene.TOSWSceneBuffer.PopProjectionMatrix;
end.
