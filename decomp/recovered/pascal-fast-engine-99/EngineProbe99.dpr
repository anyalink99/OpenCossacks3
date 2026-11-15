library EngineProbe99;
uses SpatialDispatch99;
var Child:TChild;Collision:TCollisionChild;Context:TContext;Value:Boolean;
procedure Keep;
begin Child.PassA(Context);Child.PassB(Context);Child.PassSimple(Context);Child.PassActor(Context);Collision.SetEnabled(Value);end;
exports Keep;
begin end.
