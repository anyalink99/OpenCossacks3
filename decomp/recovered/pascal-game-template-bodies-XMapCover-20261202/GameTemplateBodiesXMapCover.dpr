library GameTemplateBodiesXMapCover;
uses
  XMapCover;
var Keep: array[0..0] of Pointer;
begin
  Keep[0] := Pointer(XMapCover.TXTerrainLocalParamsCollection);  { links the class and its virtual Notify }
end.
