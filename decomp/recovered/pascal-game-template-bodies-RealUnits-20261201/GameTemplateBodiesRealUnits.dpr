library GameTemplateBodiesRealUnits;
uses
  XWideTable,
  XCollisionMask,
  OSWGui;
var Keep: array[0..2] of Pointer;
begin
  Keep[0] := @XWideTable.TXWideStack.sub_005DEA50;
  Keep[1] := @XCollisionMask.TXCollisionMask.Create;
  Keep[2] := @OSWGui.TOSWGuiHitMask.Create;
end.
