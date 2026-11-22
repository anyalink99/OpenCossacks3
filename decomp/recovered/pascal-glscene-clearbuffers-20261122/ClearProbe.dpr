library ClearProbe;

uses GLScene, SceneBufferClear;

function BufferClass: TClass;
begin
  Result := TSceneBufferClearView;
end;

procedure ProbeClear(Buffer: TSceneBufferClearView);
begin
  Buffer.ClearBuffers;
end;

procedure ProbeStockRender(Buffer: TGLSceneBuffer; Root: TGLBaseSceneObject);
begin
  Buffer.Render(Root);
end;

exports BufferClass, ProbeClear, ProbeStockRender;

begin
end.
