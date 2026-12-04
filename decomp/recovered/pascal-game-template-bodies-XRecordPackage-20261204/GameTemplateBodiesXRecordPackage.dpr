library GameTemplateBodiesXRecordPackage;
uses
  XRecordPackage;
var Keep: array[0..0] of Pointer;
begin
  Keep[0] := @XRecordPackage.TXPackage.Destroy;
end.
