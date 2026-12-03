library GameTemplateBodiesXHeightField;
uses
  XHeightField;
var Keep: array[0..1] of Pointer;
begin
  Keep[0] := @XHeightField.TXHeightField.Destroy;
  Keep[1] := @XHeightField.TXHeightFieldCacheInfo.Destroy;
end.
