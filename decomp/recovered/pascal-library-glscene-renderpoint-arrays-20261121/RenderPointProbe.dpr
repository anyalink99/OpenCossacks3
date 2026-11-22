library RenderPointProbe;
uses RenderPointCallbacks in 'RenderPointCallbacks.pas', GLLensFlare, GLScene, Classes;
function KeepGradient: TClass; begin Result := TGLFlareGradient; end;
function KeepFlare: TClass; begin Result := TGLLensFlare; end;
procedure ProbeCallbacks(Instance: TRenderPointView;
  RenderEvent: GLScene.TDirectRenderEvent; DestroyEvent: Classes.TNotifyEvent);
begin
  Instance.RegisterCallBack(RenderEvent, DestroyEvent);
  Instance.UnRegisterCallBack(RenderEvent);
  Instance.Clear;
end;

function LinkedRenderPointClass: TClass;
begin
  Result := TRenderPointView;
end;

exports LinkedRenderPointClass, ProbeCallbacks, KeepGradient, KeepFlare;
begin end.
