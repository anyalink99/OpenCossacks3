library GameTemplateBodiesXObjectEffect;
uses
  XObjectEffect;
var Keep: array[0..0] of Pointer;
begin
  Keep[0] := @XObjectEffect.TXLifeColorEffect.AddCallback;
end.
