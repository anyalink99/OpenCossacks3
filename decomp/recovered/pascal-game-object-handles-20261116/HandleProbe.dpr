library HandleProbe;
uses GameObjectHandles, ScriptObjectNative65;
var Keep: array[0..3] of Pointer;
begin
  Keep[0] := @GameObjectHandles.GetGameObjectUseCameraCollisionByHandle;
  Keep[1] := @GameObjectHandles.SetGameObjectUseCameraCollisionByHandle;
  Keep[2] := Pointer(TGameObjectCollisionView);
  Keep[3] := Pointer(TXSpaceChildView);
end.
