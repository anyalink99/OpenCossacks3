library GameTemplateBodiesXMapGenerator;
uses
  XMapGenerator;
var Keep: array[0..0] of Pointer;
begin
  Keep[0] := @XMapGenerator.TXMapGenerator.Destroy;
end.
