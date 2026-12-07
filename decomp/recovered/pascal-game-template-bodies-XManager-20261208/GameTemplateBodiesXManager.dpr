library GameTemplateBodiesXManager;
uses
  XManager;
var Keep: array[0..1] of Pointer;
begin
  Keep[0] := @XManager.TXEditManager.Destroy;
  Keep[1] := Pointer(XManager.TXEditManager);
end.
