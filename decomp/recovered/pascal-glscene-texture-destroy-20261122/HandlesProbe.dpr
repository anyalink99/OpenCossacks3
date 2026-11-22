library HandlesProbe;

uses GLContext, GLScene, TextureHandleState;

type
  TSceneHandleAccess = class(TGLBaseSceneObject);

function TextureClass: TClass;
begin
  Result := TTextureHandleView;
end;

function MaterialClass: TClass;
begin
  Result := TMaterialHandleView;
end;

function SceneClass: TClass;
begin
  Result := TSceneMaterialHandleView;
end;

function NativeHandleClass: TClass;
begin
  Result := TGLTextureHandle;
end;

procedure RetainVirtualDestroyHandle(Instance: TGLBaseSceneObject);
begin
  TSceneHandleAccess(Instance).DestroyHandle;
end;

exports TextureClass, MaterialClass, SceneClass, NativeHandleClass,
  RetainVirtualDestroyHandle;

begin
end.
