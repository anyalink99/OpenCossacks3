library GameTemplateBodiesXCollisionMask;
uses
  XCollisionMask;
var Keep: array[0..0] of Pointer;
begin
  Keep[0] := @XCollisionMask.TXCollisionInterface.Create;
end.
