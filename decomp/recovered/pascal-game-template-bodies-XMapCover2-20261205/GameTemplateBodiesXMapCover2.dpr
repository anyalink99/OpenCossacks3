library GameTemplateBodiesXMapCover2;
uses
  XMapCover;
var Keep: array[0..1] of Pointer;
begin
  Keep[0] := @XMapCover.TXTileCoverCollection.Create;
  Keep[1] := @XMapCover.TXAngleTileZonesCollection.Create;
end.
