library GameTemplateBodiesXTileSmooth;
uses
  XTileSmooth;
var Keep: array[0..0] of Pointer;
begin
  Keep[0] := @XTileSmooth.TXTileSmooth.Create;
end.
