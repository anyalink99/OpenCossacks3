library GameObjectRaycastProbe;
uses GameObjectRaycast;
var Keep: array[0..7] of Pointer;
begin
  Keep[0]:=@GameObjectRaycast.SetGameObjectRayCastNormalizeFrameChangedByHandle;
  Keep[1]:=@GameObjectRaycast.SetGameObjectMyRayCastNormalizeFrameChanged;
  Keep[2]:=@GameObjectRaycast.GetGameObjectMyIsVolumeClipped;
  Keep[3]:=@GameObjectRaycast.GetGameObjectIsVolumeClippedByHandle;
  Keep[4]:=@GameObjectRaycast.SetGameObjectRayCastUsingTLFByHandle;
  Keep[5]:=Pointer(TGameObjectView);
  Keep[6]:=Pointer(TClipWorldView);
  Keep[7]:=Pointer(TSyncWrapperView);
end.
